#!/usr/bin/env python3
"""Standalone verifier of the explicit arrangements. Plain Python 3, integers only.

Input validation (before any incidence is computed; every failure has a reason code):
  * the JSON object has exactly the keys note, char7, char7_normal, char11, char11_normal
    (CONSTRUCTION_KEYS_INVALID), with no duplicate keys (JSON_DUPLICATE_KEY);
  * char7 and char7_normal have p = 7 and layout_idx = 184; char11 and char11_normal have p = 11 and
    layout_idx = 192 (CONSTRUCTION_PRIME_MISMATCH, CONSTRUCTION_LAYOUT_MISMATCH);
  * each record has exactly the fields p, layout_idx, points (and optionally source)
    (CONSTRUCTION_RECORD_INVALID);
  * points is a list of exactly 13 triples (POINT_COUNT_INVALID) of integers, booleans excluded
    (POINT_MALFORMED).
Geometric checks, per construction (prime p, 13 points of PG(2,p), layout index):
  1. every point is nonzero mod p (POINT_ZERO_MOD_P) and all 78 pairs are projectively distinct
     (POINTS_PROPORTIONAL); zero coordinates are allowed;
  2. all 286 determinants mod p are computed; the collinear triples must be exactly the 24 blocks
     of the named layout (CONSTRUCTION_INCIDENCE_MISMATCH);
  3. the lines spanned by the points have multiplicities exactly {2: 6, 3: 24}
     (CONSTRUCTION_MULTIPLICITY_MISMATCH).
Dual statement (manuscript, Section 2): the 13 lines with these coordinates as coefficient vectors form
an arrangement in PG(2,p) with exactly 24 triple points, 6 double points and nothing else.
Because F_p is contained in every field of characteristic p and determinants of F_p-vectors are
computed inside F_p, the same incidences hold over every field of characteristic p.
Exit status: 0 = all valid; 2 = input rejected (lines "REJECT CODE: detail"); anything else = crash.
Usage: check_constructions.py layouts13_24.txt constructions.json
"""
import sys, json, itertools
from collections import Counter

EXPECTED = {"char7": (7, 184), "char7_normal": (7, 184), "char11": (11, 192), "char11_normal": (11, 192)}

class Reject(Exception):
    pass

def det(a, b, c, p):
    return (a[0]*(b[1]*c[2]-b[2]*c[1]) - a[1]*(b[0]*c[2]-b[2]*c[0]) + a[2]*(b[0]*c[1]-b[1]*c[0])) % p

def normalise(v, p):
    for x in v:
        if x % p:
            inv = pow(x, p-2, p); return tuple(y*inv % p for y in v)
    return None

def no_dup_keys(pairs):
    keys = [k for k, _ in pairs]
    if len(keys) != len(set(keys)): raise Reject("JSON_DUPLICATE_KEY: " + str(sorted(k for k, c in Counter(keys).items() if c > 1)))
    return dict(pairs)

def is_int(x): return type(x) is int          # excludes bool (type(True) is bool)

def blocks_of(layout_line):
    typ, rest = layout_line.split(":", 1)
    B = set()
    for t in rest.split(","):
        b = tuple(sorted(int(x) for x in t.split()))
        if len(b) != 3 or len(set(b)) != 3 or not all(0 <= x <= 12 for x in b): raise Reject("LAYOUT_FILE_INVALID: bad block " + t)
        B.add(b)
    if len(B) != 24: raise Reject("LAYOUT_FILE_INVALID: not 24 distinct blocks")
    return B

def validate(data):
    errs = []
    if not isinstance(data, dict): raise Reject("CONSTRUCTION_KEYS_INVALID: top level is not an object")
    if set(data) != set(EXPECTED) | {"note"}:
        raise Reject(f"CONSTRUCTION_KEYS_INVALID: keys {sorted(data)} != {sorted(set(EXPECTED) | {'note'})}")
    for k, (p, idx) in EXPECTED.items():
        c = data[k]
        if not isinstance(c, dict) or not {"p", "layout_idx", "points"} <= set(c) or not set(c) <= {"p", "layout_idx", "points", "source"}:
            errs.append(f"CONSTRUCTION_RECORD_INVALID: {k} fields {sorted(c) if isinstance(c, dict) else type(c).__name__}"); continue
        if not is_int(c["p"]) or c["p"] != p: errs.append(f"CONSTRUCTION_PRIME_MISMATCH: {k} has p={c['p']!r}, expected {p}")
        if not is_int(c["layout_idx"]) or c["layout_idx"] != idx: errs.append(f"CONSTRUCTION_LAYOUT_MISMATCH: {k} has layout_idx={c['layout_idx']!r}, expected {idx}")
        pts = c["points"]
        if not isinstance(pts, list) or len(pts) != 13:
            errs.append(f"POINT_COUNT_INVALID: {k} has {len(pts) if isinstance(pts, list) else 'no list of'} points, expected 13"); continue
        for i, v in enumerate(pts):
            if not isinstance(v, list) or len(v) != 3 or not all(is_int(x) for x in v):
                errs.append(f"POINT_MALFORMED: {k} point {i} = {v!r} is not a triple of integers")
    if errs: raise Reject("\n".join(errs))

def check(name, B, pts, p):
    errs = []
    P = [tuple(x % p for x in v) for v in pts]
    zero = [i for i, v in enumerate(P) if normalise(v, p) is None]
    if zero: raise Reject(f"POINT_ZERO_MOD_P: {name} points {zero}")
    prop = [(i, j) for i, j in itertools.combinations(range(13), 2) if normalise(P[i], p) == normalise(P[j], p)]
    if prop: raise Reject(f"POINTS_PROPORTIONAL: {name} pairs {prop}")
    triples = list(itertools.combinations(range(13), 3))
    coll = {t for t in triples if det(*(P[i] for i in t), p) == 0}
    npairs = sum(1 for i, j in itertools.combinations(range(13), 2) if normalise(P[i], p) != normalise(P[j], p))
    if coll != B:
        errs.append(f"CONSTRUCTION_INCIDENCE_MISMATCH: {name} unintended {sorted(coll - B)} missing {sorted(B - coll)}")
    lines = {}
    for i, j in itertools.combinations(range(13), 2):
        a, b = P[i], P[j]
        L = normalise((a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0]), p)
        lines.setdefault(L, set()).update((i, j))
    tk = dict(sorted(Counter(len(s) for s in lines.values()).items()))
    if tk != {2: 6, 3: 24}: errs.append(f"CONSTRUCTION_MULTIPLICITY_MISMATCH: {name} t_k = {tk}")
    if errs: raise Reject("\n".join(errs))
    return {"p": p, "layout_idx": EXPECTED[name][1], "n_points": len(P), "pairs_distinct": npairs, "triples_checked": len(triples),
            "zero_determinants": len(coll), "t_k": {str(k): v for k, v in tk.items()}, "OK": True}

def main():
    try:
        lay = [l for l in open(sys.argv[1], encoding="utf-8") if l.strip()]
        try: data = json.load(open(sys.argv[2], encoding="utf-8"), object_pairs_hook=no_dup_keys)
        except json.JSONDecodeError as e: raise Reject(f"CONSTRUCTION_JSON_INVALID: {e}")
        validate(data)
        out = {}
        for k, (p, idx) in EXPECTED.items():
            if idx >= len(lay): raise Reject(f"LAYOUT_FILE_INVALID: no layout {idx}")
            out[k] = check(k, blocks_of(lay[idx]), data[k]["points"], p)
    except Reject as e:
        for line in str(e).splitlines(): print("REJECT " + line)
        return 2
    print(json.dumps({"checker": "constructions", "constructions": out, "ALL_OK": True}))
    return 0

if __name__ == "__main__":
    sys.exit(main())
