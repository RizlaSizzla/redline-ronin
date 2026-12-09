// Redline Ronin matchmaking + relay server. No dependencies: `node relay.js`.
// Clients speak JSON over WebSocket. Lobby/matchmaking messages are handled
// here; every message whose type starts with "g_" is relayed to the rest of
// the sender's room (with "from" set to the sender id).
const http = require("http");
const crypto = require("crypto");

const PORT = process.env.PORT || 8080;
const ROOM_MAX = 6;           // drivers per room
const QUICK_WAIT = 10;        // seconds a quick-match room waits before starting
const QUICK_FULL_WAIT = 3;    // ...once it has 2+ people, starts sooner when full
const MODES = ["Score Attack", "Tandem", "Touge Battle"];

let nextId = 2;
const clients = new Map();    // id -> {id, sock, name, car, room}
const rooms = new Map();      // code -> {code, mode, pub, host, members:Set, started, timer, startAt}

function code() {
  const abc = "ABCDEFGHJKLMNPQRSTUVWXYZ";
  let c;
  do { c = Array.from({ length: 4 }, () => abc[Math.floor(Math.random() * abc.length)]).join(""); } while (rooms.has(c));
  return c;
}

// ---- minimal RFC 6455 framing
function frame(str) {
  const p = Buffer.from(str);
  let h;
  if (p.length < 126) h = Buffer.from([0x81, p.length]);
  else if (p.length < 65536) { h = Buffer.alloc(4); h[0] = 0x81; h[1] = 126; h.writeUInt16BE(p.length, 2); }
  else { h = Buffer.alloc(10); h[0] = 0x81; h[1] = 127; h.writeBigUInt64BE(BigInt(p.length), 2); }
  return Buffer.concat([h, p]);
}
function send(c, obj) { if (c && !c.sock.destroyed) c.sock.write(frame(JSON.stringify(obj))); }

function parse(c, chunk) {
  c.buf = Buffer.concat([c.buf, chunk]);
  while (c.buf.length >= 2) {
    const op = c.buf[0] & 0x0f, masked = c.buf[1] & 0x80;
    let len = c.buf[1] & 0x7f, off = 2;
    if (len === 126) { if (c.buf.length < 4) return; len = c.buf.readUInt16BE(2); off = 4; }
    else if (len === 127) { if (c.buf.length < 10) return; len = Number(c.buf.readBigUInt64BE(2)); off = 10; }
    if (len > 16384) return c.sock.destroy();
    const need = off + (masked ? 4 : 0) + len;
    if (c.buf.length < need) return;
    let data = c.buf.subarray(off + (masked ? 4 : 0), need);
    if (masked) { const m = c.buf.subarray(off, off + 4); data = Buffer.from(data.map((b, i) => b ^ m[i % 4])); }
    c.buf = c.buf.subarray(need);
    if (op === 0x8) return c.sock.end();
    if (op === 0x9) { c.sock.write(Buffer.concat([Buffer.from([0x8a, data.length]), data])); continue; }
    if (op === 0x1) { try { onMsg(c, JSON.parse(data.toString())); } catch (e) { /* ignore bad json */ } }
  }
}

// ---- rooms
function lobby(r) {
  const players = [...r.members].map(id => { const m = clients.get(id); return { id, name: m.name, car: m.car }; });
  const left = r.startAt ? Math.max(0, Math.ceil((r.startAt - Date.now()) / 1000)) : -1;
  for (const id of r.members) send(clients.get(id), { t: "lobby", code: r.code, mode: r.mode, pub: r.pub, host: r.host, players, started: r.started, left });
}
function schedule(r) {
  if (!r.pub || r.started) return;
  const wait = r.members.size >= ROOM_MAX ? 1 : r.members.size >= 2 ? Math.max(QUICK_FULL_WAIT, QUICK_WAIT - 4) : QUICK_WAIT;
  const at = Date.now() + wait * 1000;
  if (!r.startAt || at < r.startAt) r.startAt = at;
  clearTimeout(r.timer);
  r.timer = setTimeout(() => { if (!r.started && r.members.size) send(clients.get(r.host), { t: "go" }); }, r.startAt - Date.now());
}
function join(c, r) {
  leave(c);
  r.members.add(c.id); c.room = r.code;
  if (!clients.has(r.host) || !r.members.has(r.host)) r.host = c.id;
  for (const id of r.members) if (id !== c.id) send(clients.get(id), { t: "peer_join", id: c.id, name: c.name, car: c.car });
  schedule(r); lobby(r);
}
function leave(c) {
  const r = rooms.get(c.room); c.room = null;
  if (!r) return;
  r.members.delete(c.id);
  if (!r.members.size) { clearTimeout(r.timer); rooms.delete(r.code); return; }
  if (r.host === c.id) r.host = [...r.members][0];          // host migration
  for (const id of r.members) send(clients.get(id), { t: "peer_left", id: c.id, host: r.host });
  lobby(r);
}
function newRoom(mode, pub) {
  const r = { code: code(), mode: MODES.includes(mode) ? mode : MODES[0], pub, host: 0, members: new Set(), started: false, timer: null, startAt: 0 };
  rooms.set(r.code, r); return r;
}

function onMsg(c, m) {
  if (!m || typeof m.t !== "string") return;
  if (m.t === "hello") { c.name = String(m.name || "Driver").replace(/[^\w \-]/g, "").slice(0, 16) || "Driver"; c.car = m.car | 0; return; }
  if (m.t === "quick") {
    const mode = MODES.includes(m.mode) ? m.mode : MODES[0];
    let r = [...rooms.values()].find(x => x.pub && !x.started && x.mode === mode && x.members.size < ROOM_MAX);
    return join(c, r || newRoom(mode, true));
  }
  if (m.t === "create") return join(c, newRoom(m.mode, false));
  if (m.t === "join") {
    const r = rooms.get(String(m.code || "").toUpperCase());
    if (!r) return send(c, { t: "err", msg: "No room with that code." });
    if (r.members.size >= ROOM_MAX) return send(c, { t: "err", msg: "That room is full." });
    return join(c, r);
  }
  if (m.t === "leave") return leave(c);
  const r = rooms.get(c.room); if (!r) return;
  if (m.t === "open" && r.host === c.id) { r.started = false; r.startAt = 0; schedule(r); return lobby(r); }
  if (m.t.startsWith("g_")) {
    if (m.t === "g_begin") { if (r.host !== c.id) return; r.started = true; clearTimeout(r.timer); r.startAt = 0; }
    m.from = c.id;
    const out = frame(JSON.stringify(m));
    for (const id of r.members) if (id !== c.id) { const o = clients.get(id); if (o && !o.sock.destroyed) o.sock.write(out); }
  }
}

const server = http.createServer((req, res) => {
  res.writeHead(200, { "content-type": "text/plain" });
  res.end(`redline-ronin relay ok · ${clients.size} online · ${rooms.size} rooms\n`);
});
server.on("upgrade", (req, sock) => {
  const key = req.headers["sec-websocket-key"];
  if (!key) return sock.destroy();
  const acc = crypto.createHash("sha1").update(key + "258EAFA5-E914-47DA-95CA-C5AB0DC85B11").digest("base64");
  sock.write(`HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\nConnection: Upgrade\r\nSec-WebSocket-Accept: ${acc}\r\n\r\n`);
  sock.setNoDelay(true);
  const c = { id: nextId++, sock, name: "Driver", car: 0, room: null, buf: Buffer.alloc(0), alive: true };
  clients.set(c.id, c);
  send(c, { t: "welcome", id: c.id });
  sock.on("data", d => { c.alive = true; parse(c, d); });
  const bye = () => { if (clients.delete(c.id)) leave(c); };
  sock.on("close", bye); sock.on("error", bye);
});
setInterval(() => {                     // keep-alive ping, drop dead sockets
  for (const c of clients.values()) {
    if (!c.alive) { c.sock.destroy(); continue; }
    c.alive = false; c.sock.write(Buffer.from([0x89, 0]));
  }
}, 25000);
server.listen(PORT, () => console.log("relay listening on", PORT));
