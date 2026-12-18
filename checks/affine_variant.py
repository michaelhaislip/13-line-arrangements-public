#!/usr/bin/env python3
"""Side question (manuscript Remark 3.2): for the two arrangements, is there a line of P^2(F_q), q = p^k,
that is not one of the 13 lines and avoids all 24 triple points? (Then the arrangement fits in the
affine plane K^2 with all 24 triple points affine.) Dually: a point Q of P^2(F_q), not one of the 13
dual points, on none of the 24 block lines. Counts such Q for q = p (prime field). For q = p^k with
k >= 2 existence follows from counting: 13 + 24(q+1) < q^2 + q + 1. Plain Python 3.
Usage: affine_variant.py constructions.json layouts13_24.txt"""
import sys, json, itertools
C = json.load(open(sys.argv[1])); lay = [l for l in open(sys.argv[2]) if l.strip()]
for key in ("char7_normal", "char11_normal"):
    p, idx = C[key]["p"], C[key]["layout_idx"]; P = [tuple(x % p for x in v) for v in C[key]["points"]]
    B = [tuple(map(int, t.split())) for t in lay[idx].split(":")[1].split(",")]
    def cross(a, b): return ((a[1]*b[2]-a[2]*b[1]) % p, (a[2]*b[0]-a[0]*b[2]) % p, (a[0]*b[1]-a[1]*b[0]) % p)
    def nrm(v):
        k = next(i for i in range(3) if v[i] % p); inv = pow(v[k], p-2, p); return tuple(x*inv % p for x in v)
    L = {nrm(cross(P[b[0]], P[b[1]])) for b in B}
    pts = {nrm(v) for v in itertools.product(range(p), repeat=3) if any(v)}
    good = [q for q in pts if q not in {nrm(v) for v in P} and all(sum(q[i]*l[i] for i in range(3)) % p for l in L)]
    q2 = p*p
    print(key, "p =", p, "block lines:", len(L), "admissible lines at infinity over F_p:", len(good),
          "| counting bound holds for q = p^2:", 13 + 24*(q2+1) < q2*q2 + q2 + 1)
