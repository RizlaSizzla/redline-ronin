# Redline Ronin relay server

This is a small matchmaking and relay server with no dependencies (Node 22+). It handles quick match, 4-letter private rooms, the lobby timer, host migration, and passing race messages between players.

## Run locally
    node relay.js            # listens on :8080
    node test.js             # smoke test: 10 checks

In the game, go to Online and set Server to `ws://<this PC's IP>:8080`.

## Host it on Render (free)
1. Put this repository (or just the `server` folder) on GitHub.
2. On Render, choose New, then Web Service, pick the repo, and set Root Directory to `server`, Build to `true` and Start to `node relay.js`.
3. Render gives you `https://<name>.onrender.com`. In the game, set Server to `wss://<name>.onrender.com`.

On the free plan the server sleeps after about 15 minutes idle. The first player to connect after that waits roughly 30–60 seconds while it wakes, and the game shows a message during the wait.

## Protocol (JSON over WebSocket)
- **Client to server:**
  - `hello {name, car}`
  - `quick {mode}`
  - `create {mode}`
  - `join {code}`
  - `leave`
  - `open` (host only: reopens the room after a race)
- **Server to client:**
  - `welcome {id}`
  - `lobby {code, mode, host, players[], left}`
  - `peer_left {id, host}`
  - `go` (sent to the host when the lobby timer ends)
  - `err {msg}`
- **Relayed:** anything with a `t` starting `g_` goes to the rest of the room, with `from` added. `g_begin` is accepted from the host only.
