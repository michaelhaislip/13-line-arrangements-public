#!/usr/bin/env python3
"""Independent cross-checks of the PTS(13,24) type census (enum_pts_leave.py).

(a) 2C3 and bowtie leaves: such a PTS plus its two leave triangles is an STS(13). So these types are
    exactly "STS(13) minus two blocks" (disjoint blocks -> 2C3, blocks sharing a point -> bowtie).
    We build all STS(13) labelled-free: the two STS(13) classes are found by exact cover from scratch
    (row of point 0 fixed), then remove every pair of blocks and count classes.
(b) C6 leaves: a different normal form. Point 0 is a leave vertex with leave neighbours 11, 12 and
    row {0,1,2},...,{0,9,10}; the rest of the cycle is a path 11-a-b-c-12 with a,b,c in 1..10.
    Enumerate all completions with pysat (CaDiCaL) model enumeration, canonicalise, count classes.
NOTE: this program imports canon() and leave_type() from enum_pts_leave.py, so it is NOT independent of
that program's canonicalisation; the independent completeness proof is the orbit-counting check in
checks/check_layouts.py with checks/count_decomp.c. The reference list is canonicalised before comparison.
LIMITATION: the comparison is between SETS of canonical codes. A duplicated class in the reference list is
collapsed, and the 2C3 and bowtie classes are compared together, not tag by tag. The mandatory layout checker
rejects duplicates and checks every leave type, so this auxiliary comparison is not relied on.
Exit status 0 only if both comparisons match.
Usage: crosscheck_pts13_24.py classes_file
"""
import sys, os, itertools, time, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from enum_pts_leave import canon, leave_type
from pysat.solvers import Cadical195

N = 13
ALLP = list(itertools.combinations(range(N), 2))
TRI = list(itertools.combinations(range(N), 3))

def sat_enum(fixed_blocks, leave_edges, nblocks):
    """All block sets of size nblocks with the given blocks, covering every pair except leave_edges once."""
    vid = {t: i+1 for i, t in enumerate(TRI)}
    L = set(tuple(sorted(e)) for e in leave_edges)
    cls = []
    for p in ALLP:
        ts = [vid[t] for t in TRI if p[0] in t and p[1] in t]
        if p in L: cls += [[-v] for v in ts]
        else:
            cls.append(ts)
            cls += [[-a, -b] for a, b in itertools.combinations(ts, 2)]
    cls += [[vid[tuple(sorted(b))]] for b in fixed_blocks]
    out = []
    with Cadical195(bootstrap_with=cls) as S:
        while S.solve():
            m = S.get_model()
            bl = [t for t in TRI if m[vid[t]-1] > 0]
            assert len(bl) == nblocks
            out.append(bl)
            S.add_clause([-vid[t] for t in bl])
    return out

def main(path):
    ref = {}
    for l in open(path):
        typ, rest = l.split(":", 1)
        bl = [tuple(sorted(map(int, t.split()))) for t in rest.split(",")]
        ref[canon(bl)] = typ.strip()     # canonicalise the reference, so any isomorphic relabelling of the input list compares correctly
    t0 = time.time()
    # (a) STS(13)
    row0 = [(0, 2*i+1, 2*i+2) for i in range(6)]
    sts = sat_enum(row0, [], 26)
    sts_classes = {canon(b): b for b in sts}
    a_classes = {}
    for b in sts_classes.values():
        for x, y in itertools.combinations(range(26), 2):
            rem = [t for k, t in enumerate(b) if k not in (x, y)]
            c = canon(rem); a_classes.setdefault(c, leave_type(rem))
    ref_a = {c: t for c, t in ref.items() if t in ("2C3", "bowtie")}
    res = {"sts13_labelled_row0": len(sts), "sts13_classes": len(sts_classes),
           "a_classes": len(a_classes), "a_by_type": {t: sum(1 for v in a_classes.values() if v == t) for t in ("2C3", "bowtie")},
           "a_matches_reference": set(a_classes) == set(ref_a)}
    # (b) C6 with point 0 on the cycle
    row0b = [(0, 2*i+1, 2*i+2) for i in range(5)]
    b_classes = {}; lab = 0
    for a, b_, c in itertools.permutations(range(1, 11), 3):
        leave = [(0, 11), (11, a), (a, b_), (b_, c), (c, 12), (0, 12)]
        for bl in sat_enum(row0b, leave, 24):
            lab += 1
            b_classes.setdefault(canon(bl), leave_type(bl))
    ref_b = {c for c, t in ref.items() if t == "C6"}
    res.update({"c6_labelled": lab, "c6_classes": len(b_classes),
                "c6_types_seen": sorted(set(b_classes.values())),
                "c6_matches_reference": set(b_classes) == ref_b,
                "seconds": round(time.time() - t0, 1)})
    print(json.dumps(res))
    # R3: a mismatch must fail the run, not just print false
    return 0 if (res["a_matches_reference"] and res["c6_matches_reference"]) else 1

if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
