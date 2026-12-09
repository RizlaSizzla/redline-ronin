# Original music for Redline Ronin, synthesized from scratch (no samples, no third-party material).
import numpy as np
from scipy.signal import butter, sosfilt
SR = 44100
rng = np.random.default_rng(7)

def lp(x, f, o=2): return sosfilt(butter(o, min(f, SR*0.45), 'low', fs=SR, output='sos'), x)
def hp(x, f, o=2): return sosfilt(butter(o, f, 'high', fs=SR, output='sos'), x)
def bp(x, a, b): return sosfilt(butter(2, [a, b], 'band', fs=SR, output='sos'), x)
def env(n, a, d):
    t = np.arange(n) / SR
    e = np.exp(-t / max(d, 1e-4))
    na = int(a * SR)
    if na > 0: e[:na] *= np.linspace(0, 1, na)
    return e
def note(m): return 440.0 * 2 ** ((m - 69) / 12)
def saw(f, n, ph=0.0):
    p = (np.arange(n) * f / SR + ph) % 1.0
    return 2 * p - 1
def sq(f, n): return np.sign(np.sin(2 * np.pi * f * np.arange(n) / SR))

def kick(n=0.45, f0=160, f1=45, punch=1.0):
    N = int(n * SR); t = np.arange(N) / SR
    f = f1 + (f0 - f1) * np.exp(-t / 0.035)
    x = np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t / 0.16)
    click = hp(rng.standard_normal(N), 2000) * np.exp(-t / 0.004) * 0.3
    return np.tanh((x + click) * 1.6 * punch)
def snare(n=0.25, tone=190):
    N = int(n * SR); t = np.arange(N) / SR
    nz = bp(rng.standard_normal(N), 1200, 7000) * np.exp(-t / 0.07)
    return nz * 0.9 + np.sin(2 * np.pi * tone * t) * np.exp(-t / 0.05) * 0.5
def clap(n=0.3):
    N = int(n * SR); t = np.arange(N) / SR
    e = np.zeros(N)
    for d in (0, 0.011, 0.022): e += np.exp(-np.clip(t - d, 0, None) / 0.012) * (t >= d)
    e += np.exp(-t / 0.12) * 0.5
    return bp(rng.standard_normal(N), 900, 5000) * e * 0.8
def hat(n=0.06, open_=False):
    N = int((0.28 if open_ else n) * SR); t = np.arange(N) / SR
    return hp(rng.standard_normal(N), 7000) * np.exp(-t / (0.09 if open_ else 0.018)) * 0.5
def b808(m, n, glide_from=None):
    N = int(n * SR); t = np.arange(N) / SR
    f = np.full(N, note(m))
    if glide_from is not None: f = note(m) + (note(glide_from) - note(m)) * np.exp(-t / 0.06)
    x = np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t / max(n * 0.7, 0.2))
    return np.tanh(x * 2.2) * 0.8
def supersaw(m, n, cut=5000, voices=7, det=0.18):
    N = int(n * SR); x = np.zeros(N)
    for v in range(voices):
        cents = (v - (voices - 1) / 2) / ((voices - 1) / 2) * det * 100
        x += saw(note(m) * 2 ** (cents / 1200), N, rng.random())
    return lp(x / voices, cut)
def pluck(m, n, cut=4000, dec=0.18):
    N = int(n * SR)
    x = saw(note(m), N) * 0.6 + sq(note(m) * 0.5, N) * 0.25
    lo = lp(x, 900); hi = x - lo
    return (lo + hi * np.exp(-np.arange(N) / SR / 0.05)) * env(N, 0.002, dec)
def bell(m, n):
    N = int(n * SR); t = np.arange(N) / SR; f = note(m)
    return (np.sin(2*np.pi*f*t) + 0.5*np.sin(2*np.pi*f*2.76*t)*np.exp(-t/0.3) + 0.25*np.sin(2*np.pi*f*5.4*t)*np.exp(-t/0.12)) * np.exp(-t / 0.9) * 0.5
def keys(m, n):
    N = int(n * SR); t = np.arange(N) / SR; f = note(m)
    x = np.sin(2*np.pi*f*t + 0.8*np.sin(2*np.pi*f*t)*np.exp(-t/0.4)) + 0.3*np.sin(4*np.pi*f*t)
    return x * env(N, 0.004, 0.8) * (1 + 0.15*np.sin(2*np.pi*4.5*t)) * 0.35

class Song:
    def __init__(s, bpm, bars):
        s.bpm = bpm; s.beat = 60.0 / bpm; s.N = int(bars * 4 * s.beat * SR) + SR * 2
        s.bus = {k: np.zeros((s.N, 2)) for k in ("drums", "bass", "music", "lead")}
    def put(s, bus, x, beat_pos, gain=1.0, pan=0.0):
        i = int(beat_pos * s.beat * SR)
        if i >= s.N: return
        x = x[: s.N - i] * gain
        l, r = np.cos((pan + 1) * np.pi / 4), np.sin((pan + 1) * np.pi / 4)
        s.bus[bus][i:i + len(x), 0] += x * l * 1.41; s.bus[bus][i:i + len(x), 1] += x * r * 1.41
    def render(s, name, duck_beats=None, duck=0.55):
        m = s.bus["music"] + s.bus["lead"] + s.bus["bass"]
        if duck_beats is not None:   # sidechain pump from the kick
            g = np.ones(s.N)
            for b in duck_beats:
                i = int(b * s.beat * SR); k = min(int(s.beat * SR), s.N - i)
                if k > 0: g[i:i + k] = np.minimum(g[i:i + k], 1 - duck * np.exp(-np.arange(k) / SR / (s.beat * 0.35)))
            m = m * g[:, None]
        # short stereo room on the music bus
        d = int(0.021 * SR); w = m.copy(); w[d:, 0] += m[:-d, 1] * 0.25; w[2*d:, 1] += m[:-2*d, 0] * 0.25
        mix = s.bus["drums"] + w
        mix = np.stack([hp(mix[:, c], 28) for c in range(2)], 1)
        mix = np.tanh(mix / np.max(np.abs(mix)) * 1.6) 
        mix = mix / np.max(np.abs(mix)) * 0.89
        fade = int(1.5 * SR); mix[-fade:] *= np.linspace(1, 0, fade)[:, None]
        import wave
        with wave.open(name, "wb") as f:
            f.setnchannels(2); f.setsampwidth(2); f.setframerate(SR)
            f.writeframes((mix * 32767).astype(np.int16).tobytes())

# ---------------------------------------------------------------- 1. eurobeat / eurodance, 156 BPM
def eurobeat():
    s = Song(156, 72); prog = [57, 53, 55, 52]   # Am F G Em (roots)
    chords = {57: [57, 60, 64], 53: [53, 57, 60], 55: [55, 59, 62], 52: [52, 55, 59]}
    lead = [81, 79, 76, 79, 81, 84, 83, 79,  77, 76, 72, 76, 77, 79, 77, 76,  79, 76, 74, 76, 79, 81, 79, 74,  76, 74, 71, 74, 76, 79, 76, 71]
    K = kick(f0=170, punch=1.2); C = clap(); H = hat(); HO = hat(open_=True); kicks = []
    for bar in range(72):
        sec = 0 if bar < 8 else 1 if bar < 24 else 2 if bar < 40 else 3 if bar < 48 else 2 if bar < 64 else 4
        r = prog[bar % 4]; b0 = bar * 4
        if sec != 3:
            for q in range(4): s.put("drums", K, b0 + q, 0.95); kicks.append(b0 + q)
            for q in (1, 3): s.put("drums", C, b0 + q, 0.55 if sec else 0.0)
            for q in range(4): s.put("drums", HO, b0 + q + 0.5, 0.35, 0.3)
            if sec in (2, 4):
                for e in range(16): s.put("drums", H, b0 + e * 0.25, 0.18, -0.3)
            for e in range(8):   # octave bass, classic eurobeat
                mm = r - 24 + (12 if e % 2 else 0)
                s.put("bass", lp(saw(note(mm), int(s.beat * 0.45 * SR)), 900) * env(int(s.beat * 0.45 * SR), 0.003, 0.15), b0 + e * 0.5, 0.55)
        if sec >= 1:
            for st in (0, 1.5, 2.5, 3.5) if sec != 3 else (0,):
                ln = 0.5 if sec != 3 else 4.0
                ch = sum(supersaw(n, s.beat * ln, cut=3500 if sec == 1 else 6000) for n in chords[r]) / 3 * env(int(s.beat * ln * SR), 0.005, 0.25 if sec != 3 else 2.5)
                s.put("music", ch, b0 + st, 0.4, 0.0)
        if sec in (2, 4):
            ph = lead[(bar % 4) * 8:(bar % 4) * 8 + 8]
            for e, n in enumerate(ph):
                x = supersaw(n, s.beat * 0.45, cut=7000, voices=5, det=0.1) * env(int(s.beat * 0.45 * SR), 0.003, 0.2)
                s.put("lead", x, b0 + e * 0.5, 0.42, 0.15)
                s.put("lead", x, b0 + e * 0.5 + 0.75, 0.12, -0.5)   # dotted echo
        if sec == 3 and bar >= 44:   # build: snare roll + riser
            for e in range((bar - 43) * 4): s.put("drums", snare(), b0 + e * 4 / ((bar - 43) * 4), 0.25 + 0.1 * (bar - 44))
            nz = hp(rng.standard_normal(int(s.beat * 4 * SR)), 2000) * np.linspace(0, 0.25, int(s.beat * 4 * SR))
            s.put("music", nz, b0, 0.6)
    s.render("redline_rush.wav", kicks, 0.6)

# ---------------------------------------------------------------- 2. trap, 140 BPM half-time
def trap():
    s = Song(140, 64); prog = [48, 44, 46, 43]   # Cm Ab Bb G
    pads = {48: [60, 63, 67], 44: [56, 60, 63], 46: [58, 62, 65], 43: [55, 59, 62]}
    mel = [72, 75, 79, 75, 77, 75, 72, 70,  68, 72, 75, 72, 74, 72, 68, 67,  70, 74, 77, 74, 75, 74, 70, 69,  67, 71, 74, 71, 72, 71, 67, 74]
    K = kick(0.5, 140, 42); SN = clap(); H = hat(0.04)
    for bar in range(64):
        sec = 0 if bar < 8 else 1 if bar < 24 else 2 if bar < 40 else 3 if bar < 44 else 2 if bar < 60 else 4
        r = prog[(bar // 2) % 4]; b0 = bar * 4
        if sec in (1, 2, 4):
            for kb in (0, 1.75, 2.5) if bar % 2 == 0 else (0, 0.75, 2.75):
                s.put("drums", K, b0 + kb, 0.8)
            s.put("drums", SN, b0 + 2, 0.75); s.put("drums", snare(), b0 + 2, 0.3)
            for e in range(8):
                if sec == 2 and bar % 4 == 3 and e >= 6:
                    for t in range(4): s.put("drums", H, b0 + e * 0.5 + t * 0.125, 0.22, 0.2)   # 32nd roll
                elif sec == 2 and e == 5 and bar % 2:
                    for t in range(3): s.put("drums", H, b0 + e * 0.5 + t / 6, 0.22, 0.2)      # triplet
                else: s.put("drums", H, b0 + e * 0.5, 0.25 if e % 2 == 0 else 0.16, 0.2)
            pat = [(0, 1.5), (1.75, 0.6), (2.5, 1.4)] if bar % 2 == 0 else [(0, 0.7), (0.75, 1.9), (2.75, 1.2)]
            for k, (bt, ln) in enumerate(pat):
                s.put("bass", b808(r - 12 + (7 if k == 2 and bar % 4 == 3 else 0), s.beat * ln, glide_from=(r - 5 if k == 1 else None)), b0 + bt, 0.75)
        if bar % 2 == 0:
            pd = sum(lp(saw(note(n), int(s.beat * 8 * SR), rng.random()) + saw(note(n) * 1.004, int(s.beat * 8 * SR)), 1500) for n in pads[r])
            s.put("music", pd * env(int(s.beat * 8 * SR), 0.6, 3.5) * 0.12, b0, 0.5)
        if sec >= 1:
            ph = mel[((bar // 2) % 4) * 8:((bar // 2) % 4) * 8 + 8]
            for e, n in enumerate(ph):
                if bar % 2 == 1 and e % 2: continue
                s.put("lead", bell(n, s.beat * 1.2) if sec != 3 else pluck(n, s.beat, dec=0.3), b0 + e * 0.5, 0.33, -0.2 + 0.4 * (e % 2))
    s.render("neon_toll.wav", None)

# ---------------------------------------------------------------- 3. hip-hop, 94 BPM, swung
def hiphop():
    s = Song(94, 40); prog = [[50, 53, 57, 60], [55, 58, 62, 65], [48, 52, 55, 59], [45, 48, 52, 55]]   # Dm9-ish, Gm7, Cmaj7, Am7
    K = kick(0.4, 120, 48, 0.9); SN = snare(0.3, 180); H = hat(0.05); sw = 0.08
    for bar in range(40):
        sec = 0 if bar < 4 else 1 if bar < 36 else 2
        ch = prog[(bar // 2) % 4] if bar % 2 == 0 else prog[(bar // 2) % 4]; b0 = bar * 4
        if sec == 1:
            for kb in (0, 0.75 + sw, 2.5, 3.25 + sw): s.put("drums", K, b0 + kb, 0.85)
            for q in (1, 3): s.put("drums", SN, b0 + q, 0.6)
            for e in range(8): s.put("drums", H, b0 + e * 0.5 + (sw if e % 2 else 0), 0.22 if e % 2 == 0 else 0.13, 0.25)
            for bt, ln in ((0, 1.4), (1.5 + sw, 0.4), (2.5, 1.2)):
                x = np.sin(2 * np.pi * note(ch[0] - 12) * np.arange(int(s.beat * ln * SR)) / SR)
                s.put("bass", np.tanh(x * 1.5) * env(len(x), 0.005, 0.6), b0 + bt, 0.55)
        if bar % 2 == 0 or sec == 1:
            for j, n in enumerate(ch): s.put("music", keys(n, s.beat * 3.5), b0 + j * 0.02, 0.55, -0.3 + 0.2 * j)
        if sec == 1 and bar >= 12 and bar % 4 in (1, 3):
            for e, n in enumerate([ch[3] + 12, ch[2] + 12, ch[3] + 12, ch[1] + 24]):
                s.put("lead", bell(n, s.beat), b0 + 1 + e * 0.75, 0.22, 0.3)
    s.render("touge_dawn.wav", None)

eurobeat(); trap(); hiphop()
