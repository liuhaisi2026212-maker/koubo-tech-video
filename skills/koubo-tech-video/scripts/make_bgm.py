"""Original background music for a part of the film with no voice (a sample reel, an ending).

Usage:
    uv run --with numpy --with soundfile python make_bgm.py <out.wav> [--len 13.2] [--bpm 120]

Bright electronic loop written from scratch with numpy (kick, hats, claps, off-beat chord
stabs, eighth-note bass, an arpeggio), so there is no licence to clear. It opens on a hit at
second 0 (put it on the cut that opens the reel), ducks under every kick and fades out over
the last 1.4 s. Peak is normalised to 0.7; match its loudness to the voice afterwards, e.g.
    ffmpeg -i out.wav -af loudnorm=I=-15:TP=-2 -ar 48000 out_n.wav
"""
import argparse
import numpy as np, soundfile as sf

ap = argparse.ArgumentParser()
ap.add_argument("out"); ap.add_argument("--len", type=float, default=13.2); ap.add_argument("--bpm", type=float, default=120.0)
args = ap.parse_args()
SR, BPM, LEN = 48000, args.bpm, args.len
beat = 60 / BPM
n = int(SR * LEN)
t = np.arange(n) / SR
out = np.zeros((n, 2))

def put(sig, at, pan=0.0, gain=1.0):
    i = int(at * SR); j = min(n, i + len(sig))
    if i >= n: return
    s = sig[: j - i] * gain
    out[i:j, 0] += s * (1 - pan) / 2 * 2 ** 0.5
    out[i:j, 1] += s * (1 + pan) / 2 * 2 ** 0.5

def env(d, a=0.002, r=None):
    m = int(d * SR); e = np.ones(m)
    ai = max(1, int(a * SR)); e[:ai] = np.linspace(0, 1, ai)
    k = np.arange(m) / SR
    return e * (np.exp(-k / r) if r else 1)

def kick():
    d = 0.35; k = np.arange(int(d * SR)) / SR
    f = 45 + 110 * np.exp(-k / 0.04)
    return np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-k / 0.12)

rng = np.random.default_rng(7)
def hat(d=0.05):
    m = int(d * SR); x = rng.standard_normal(m)
    x = np.diff(np.concatenate([[0], x]))          # tilt to the top end
    return x * np.exp(-np.arange(m) / SR / 0.015) * 0.35

def clap():
    m = int(0.2 * SR); x = rng.standard_normal(m) * np.exp(-np.arange(m) / SR / 0.05)
    return np.convolve(x, np.ones(6) / 6, "same") * 0.6

def saw(freq, d, cutoff=0.6):
    k = np.arange(int(d * SR)) / SR
    x = sum(np.sin(2 * np.pi * freq * h * k) / h * cutoff ** (h - 1) for h in range(1, 9))
    return x

def note(f): return 440 * 2 ** ((f - 69) / 12)

# chord loop (2 bars each): A minor-ish, bright: Am  F  C  G
chords = [[57, 60, 64, 69], [53, 57, 60, 65], [48, 55, 60, 64], [55, 59, 62, 67]]
bass = [45, 41, 48, 43]
bars = int(LEN / (4 * beat)) + 1

# opening hit on 0 (the reel opens on 70.16)
hit = saw(note(45), 1.6, 0.7) * env(1.6, 0.001, 0.5) * 0.5
put(hit, 0.0, 0, 0.9)
for b in range(bars):
    t0 = b * 4 * beat; ch = chords[b % 4]
    for q in range(4):
        put(kick(), t0 + q * beat, 0, 0.9)
        put(hat(), t0 + q * beat + beat / 2, 0.3)
        put(hat(0.03), t0 + q * beat + beat * 0.75, -0.3, 0.6)
        if q in (1, 3): put(clap(), t0 + q * beat, 0, 0.55)
    # off-beat chord stabs
    for e in range(8):
        if e % 2 == 1:
            stab = sum(saw(note(m + 12), beat * 0.4, 0.5) for m in ch) * env(beat * 0.4, 0.003, 0.08) * 0.08
            put(stab, t0 + e * beat / 2, (-0.4 if e % 4 == 1 else 0.4))
    # bass, 8ths
    for e in range(8):
        bs = saw(note(bass[b % 4] - 12 + (12 if e % 4 == 3 else 0)), beat / 2 * 0.9, 0.35) * env(beat / 2 * 0.9, 0.003, 0.12) * 0.32
        put(bs, t0 + e * beat / 2)
    # arp on top
    for s in range(16):
        f = note(ch[s % 4] + 24)
        k = np.arange(int(beat / 4 * SR)) / SR
        ar = np.sin(2 * np.pi * f * k) * np.exp(-k / 0.05) * 0.06
        put(ar, t0 + s * beat / 4, 0.5 if s % 2 else -0.5)

# gentle sidechain from the kicks, fade the end card out
duck = np.ones(n)
for b in range(int(LEN / beat) + 1):
    i = int(b * beat * SR); m = min(n - i, int(0.18 * SR))
    if m > 0: duck[i:i + m] *= np.linspace(0.55, 1, m)
out[:, 0] *= duck; out[:, 1] *= duck
fade = int(1.4 * SR); out[-fade:] *= np.linspace(1, 0, fade)[:, None]
out /= np.abs(out).max() / 0.7
sf.write(args.out, out, SR)
print("wrote", args.out, LEN, "s")
