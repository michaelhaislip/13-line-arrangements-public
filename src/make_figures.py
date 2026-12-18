#!/usr/bin/env python3
"""Figures for the manuscript: incidence matrices of layouts 184 and 192 (blocks x points, leave marked)
and the characteristic-7 point set in the affine chart z = 1 of PG(2,7)."""
import json, itertools, matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
lay = [l for l in open("data/layouts13_24.txt") if l.strip()]
C = json.load(open("data/constructions.json"))
def blocks(i): return [tuple(sorted(map(int, t.split()))) for t in lay[i].split(":")[1].split(",")]
fig, axes = plt.subplots(1, 2, figsize=(7.2, 5.2))
for ax, idx, title in zip(axes, (184, 192), ("Layout A (characteristic 7)", "Layout B (characteristic 11)")):
    B = blocks(idx)
    for j, b in enumerate(B):
        for x in b: ax.add_patch(plt.Rectangle((x, j), 1, 1, color="#2b4c7e"))
    ax.set_xlim(0, 13); ax.set_ylim(24, 0); ax.set_aspect("equal")
    ax.set_xticks([x + .5 for x in range(13)]); ax.set_xticklabels([f"$P_{{{x}}}$" for x in range(13)], fontsize=6)
    ax.set_yticks([j + .5 for j in range(24)]); ax.set_yticklabels([" ".join(map(str, b)) for b in B], fontsize=5.5)
    for x in range(14): ax.axvline(x, color="#cccccc", lw=.4)
    for y in range(25): ax.axhline(y, color="#cccccc", lw=.4)
    cov = {p for b in B for p in itertools.combinations(b, 2)}
    leave = [p for p in itertools.combinations(range(13), 2) if p not in cov]
    ax.set_title(title + "\nleave (6 ordinary lines): " + ", ".join(f"{a}-{b}" for a, b in leave), fontsize=8)
plt.tight_layout(); plt.savefig("manuscript/figures/incidence.pdf"); plt.savefig("manuscript/figures/incidence.png", dpi=160)

# characteristic-7 points in the normal form; affine chart z=1 plus points at infinity
c = C["char7_normal"]; p = 7
fig, ax = plt.subplots(figsize=(4.6, 4.8))
for a in range(p):
    for b in range(p): ax.plot(a, b, "o", color="#dddddd", ms=4)
inf = []
for i, (x, y, z) in enumerate(c["points"]):
    if z % p:
        iz = pow(z, p - 2, p); X, Y = x * iz % p, y * iz % p
        ax.plot(X, Y, "o", color="#2b4c7e", ms=9); ax.annotate(str(i), (X, Y), color="white", ha="center", va="center", fontsize=7)
    else:
        f = x if x % p else y; inv = pow(f, p - 2, p); inf.append((i, (x * inv % p, y * inv % p)))
ax.set_xticks(range(p)); ax.set_yticks(range(p)); ax.set_xlabel("x/z"); ax.set_ylabel("y/z")
ax.set_title("Layout A over $\\mathbb{F}_7$, chart $z\\neq0$\nat infinity: " + ", ".join(f"$P_{{{i}}}=({x}:{y}:0)$" for i, (x, y) in inf), fontsize=8)
ax.set_aspect("equal"); plt.tight_layout(); plt.savefig("manuscript/figures/char7_points.pdf"); plt.savefig("manuscript/figures/char7_points.png", dpi=160)
print("ok")
