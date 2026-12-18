#!/usr/bin/env python3
"""Sequential-elimination proofs ("rigidity proofs") for 13-point / 24-line layouts.

Only Python integers are used.

Setting. A layout is a list of 24 triples (blocks) on {0..12}. A realization over a field K is a map
i -> P_i in P^2(K), injective, such that a triple is collinear iff it is a block.

Proof object (for one layout):
  frame  = (a,b,c,d): four points, no three of which form a block. In any realization they are in
           general position, so a projective transformation sends them to
           e1=(1,0,0), e2=(0,1,0), e3=(0,0,1), e4=(1,1,1). (Valid over every field.)
  steps  = list of (q, B1, B2): point q is the intersection of the lines of blocks B1 != B2, both
           containing q, whose other two points are already placed.

Integer semantics. Every placed point carries an integer vector v_i. Lines: L_B = v_x X v_y for the
other two points x,y of B. New point: v_q = L_B1 X L_B2. Over a field K of characteristic p (p = 0
allowed), if a realization exists then, by induction, every v_i is nonzero in K^3 and represents P_i:
  - v_x, v_y represent distinct points, so v_x X v_y is nonzero and represents line xy;
  - L_B1, L_B2 represent distinct lines (two blocks share at most one point), so their cross
    product is nonzero and represents their unique common point, which is P_q.
Hence a realization in characteristic p forces:
  (N) every v_i and every line vector used is nonzero mod p;
  (Z) det(v_x,v_y,v_z) = 0 mod p for every block {x,y,z};
  (D) det(v_x,v_y,v_z) != 0 mod p for every non-block triple.
Conversely if (N),(Z),(D) hold mod p, the vectors give a realization over F_p (and over every field of
characteristic p). So the set of admissible characteristics is EXACTLY determined by integers:
  char 0 admissible  iff every block determinant is 0 and every (N),(D) quantity is nonzero;
  char p admissible  iff p | every block determinant, and p divides no (D) determinant and no
                         (N) vector (i.e. p does not divide the gcd of the vector's entries).
The script computes these sets. It also proves uniqueness: in an admissible characteristic every
realization is projectively equivalent to the integer vectors reduced mod p (they were forced).
"""
import itertools, json, sys
from math import gcd

def cross(u, v):
    return (u[1]*v[2]-u[2]*v[1], u[2]*v[0]-u[0]*v[2], u[0]*v[1]-u[1]*v[0])

def det(u, v, w):
    return (u[0]*(v[1]*w[2]-v[2]*w[1]) - u[1]*(v[0]*w[2]-v[2]*w[0]) + u[2]*(v[0]*w[1]-v[1]*w[0]))

def vgcd(v):
    return gcd(gcd(abs(v[0]), abs(v[1])), abs(v[2]))

def prim(v):
    g = vgcd(v)
    if g == 0: return v
    v = tuple(x//g for x in v)
    for x in v:            # sign normalisation (cosmetic)
        if x: return v if x > 0 else tuple(-y for y in v)
    return v

E = [(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 1)]

def find_proof(blocks, frame):
    """Greedy propagation. Returns steps list if all 13 points get placed, else None."""
    B = [tuple(sorted(b)) for b in blocks]
    placed = set(frame)
    steps = []
    progress = True
    while progress and len(placed) < 13:
        progress = False
        for q in range(13):
            if q in placed: continue
            usable = [b for b in B if q in b and all(x in placed for x in b if x != q)]
            if len(usable) >= 2:
                steps.append((q, usable[0], usable[1])); placed.add(q); progress = True
    return steps if len(placed) == 13 else None

def evaluate(blocks, frame, steps):
    """Integer evaluation. Returns dict with vectors and the three families of integers."""
    B = set(tuple(sorted(b)) for b in blocks)
    v = {frame[i]: E[i] for i in range(4)}
    nonzero_vectors = []           # (label, vector) that must be nonzero mod p
    for q, b1, b2 in steps:
        assert q in b1 and q in b2 and b1 != b2 and tuple(sorted(b1)) in B and tuple(sorted(b2)) in B
        ls = []
        for b in (b1, b2):
            x, y = [t for t in b if t != q]
            assert x in v and y in v, "step uses an unplaced point"
            L = cross(v[x], v[y]); nonzero_vectors.append((f"line{tuple(b)}", L)); ls.append(L)
        w = cross(ls[0], ls[1]); nonzero_vectors.append((f"point{q}", w))
        v[q] = prim(w)
    assert len(v) == 13
    block_dets = {t: det(v[t[0]], v[t[1]], v[t[2]]) for t in sorted(B)}
    nonblock_dets = {t: det(v[t[0]], v[t[1]], v[t[2]]) for t in itertools.combinations(range(13), 3) if t not in B}
    return v, block_dets, nonblock_dets, nonzero_vectors

def primes_of(n):
    n = abs(n); ps = []; q = 2
    while q*q <= n:
        if n % q == 0:
            ps.append(q)
            while n % q == 0: n //= q
        q += 1
    if n > 1: ps.append(n)
    return ps

def admissible(blocks, frame, steps):
    v, bd, nd, nz = evaluate(blocks, frame, steps)
    G = 0
    for x in bd.values(): G = gcd(G, abs(x))
    forbidden_zero = [x for x in nd.values()] + [vgcd(w) for _, w in nz]
    char0 = (G == 0) and all(x != 0 for x in forbidden_zero)
    if G == 0:
        cand = None   # every prime would need checking; does not occur for these layouts
    else:
        cand = [p for p in primes_of(G) if all(x % p != 0 for x in forbidden_zero)]
    return {"char0_admissible": char0, "block_det_gcd": G, "admissible_primes": cand,
            "vectors": {k: list(x) for k, x in sorted(v.items())}}

def best_proof(blocks):
    """Try every frame (4-set with no block among its triples, all 24 orderings not needed: we use
    increasing order); return the first frame giving a complete propagation with fewest steps."""
    B = set(tuple(sorted(b)) for b in blocks)
    best = None
    for fr in itertools.combinations(range(13), 4):
        if any(t in B for t in itertools.combinations(fr, 3)): continue
        st = find_proof(blocks, fr)
        if st is not None:
            res = admissible(blocks, fr, st)
            maxbits = max(abs(c).bit_length() for vec in res["vectors"].values() for c in vec)
            key = (maxbits, fr)
            if best is None or key < best[0]: best = (key, fr, st, res)
    return best

if __name__ == "__main__":
    path, out = sys.argv[1], sys.argv[2]
    lines = [l for l in open(path) if l.strip()]
    rigid = 0
    with open(out, "w") as fo:
        for idx, l in enumerate(lines):
            typ, rest = l.split(":", 1)
            blocks = [tuple(map(int, t.split())) for t in rest.split(",")]
            b = best_proof(blocks)
            rec = {"idx": idx, "leave": typ.strip(), "blocks": blocks}
            if b is None: rec["rigid"] = False
            else:
                rigid += 1
                _, fr, st, res = b
                rec.update({"rigid": True, "frame": list(fr), "steps": [[q, list(b1), list(b2)] for q, b1, b2 in st]})
                rec.update({k: res[k] for k in ("char0_admissible", "block_det_gcd", "admissible_primes")})
            fo.write(json.dumps(rec) + "\n")
    print("rigid", rigid, "of", len(lines))
