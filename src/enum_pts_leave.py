#!/usr/bin/env python3
"""Enumerate partial Steiner triple systems PTS(13,24) up to isomorphism, by leave type.

A PTS(13,24) has a 6-edge leave L with all degrees even (doc 13), so L is C6, 2C3 or a bowtie.
For each L we enumerate the triangle decompositions of K13 - L (exact cover of the 72 remaining
pairs by triangles of K13 - L) with Algorithm X, fixing the row of one leave-free vertex
(vertex 0) to {0,1,2},{0,3,4},...,{0,11,12}; the leave then ranges over all graphs of the given type
on the labels 1..12 (see below).
Fixing vertex 0's row is WLOG: vertex 0 is any leave-free vertex, and its 6 blocks partition the
other 12 points, which a relabelling fixing L's vertex set setwise maps to the standard row,
provided the relabelling is allowed to move leave vertices among themselves. To keep this sound we
do NOT fix L's labels: we fix vertex 0's row and then let L be any 6-edge graph of the given type
on vertices 1..12. Every solution is canonicalised (igraph BLISS on the point-block incidence
graph) and classes are counted.

Usage: enum_pts_leave.py [time_limit_seconds] [output_path]
Output: JSON summary on stdout; classes to output_path (default data/pts13_24_classes.txt), written
only if the search completed (exit 1 and no write on timeout).
"""
import sys, os, time, itertools, json
import igraph as ig

N = 13
ROW0 = [(0, 2*i+1, 2*i+2) for i in range(6)]

def canon(blocks):
    """Canonical form of a block system (BLISS via igraph on the coloured incidence graph),
    read back as blocks on points 0..12. Tested invariant under point and block relabelling."""
    g = ig.Graph(n=N+len(blocks))
    g.add_edges([(p, N+j) for j, b in enumerate(blocks) for p in b])
    col = [0]*N + [1]*len(blocks)
    perm = g.canonical_permutation(color=col)
    h = g.permute_vertices(perm)
    newcol = [None]*len(col)
    for i, c in enumerate(col): newcol[perm[i]] = c
    pts = sorted(i for i in range(h.vcount()) if newcol[i] == 0); r = {p: k for k, p in enumerate(pts)}
    bls = [i for i in range(h.vcount()) if newcol[i] == 1]
    return tuple(sorted(tuple(sorted(r[q] for q in h.neighbors(b))) for b in bls))

def leave_of(blocks):
    cov = set()
    for b in blocks:
        for x, y in itertools.combinations(b, 2): cov.add((x, y))
    return [p for p in itertools.combinations(range(N), 2) if p not in cov]

def leave_type(blocks):
    L = leave_of(blocks)
    deg = [0]*N
    for x, y in L: deg[x] += 1; deg[y] += 1
    ds = sorted(d for d in deg if d)
    if ds == [2]*6:
        g = ig.Graph(n=N, edges=L)
        comps = [c for c in g.connected_components() if len(c) > 1]
        return "C6" if len(comps) == 1 else "2C3"
    if ds == [2, 2, 2, 2, 4]: return "bowtie"
    return "other:" + str(ds)

V = list(range(1, N))
ROW0P = {(2*i+1, 2*i+2) for i in range(6)}

def leave_graphs():
    """All 6-edge graphs on 1..12 of type C6, 2C3, bowtie avoiding row-0 pairs."""
    out = set()
    for S in itertools.combinations(V, 6):           # C6 and 2C3 on 6 vertices
        a = S[0]
        for perm in itertools.permutations(S[1:]):
            if perm[0] > perm[-1]: continue
            cyc = (a,) + perm
            E = tuple(sorted(tuple(sorted((cyc[i], cyc[(i+1) % 6]))) for i in range(6)))
            out.add(E)
        for T in itertools.combinations(S[1:], 2):
            A = (a,) + T; B = tuple(x for x in S if x not in A)
            E = tuple(sorted([tuple(sorted(p)) for p in itertools.combinations(A, 2)] +
                             [tuple(sorted(p)) for p in itertools.combinations(B, 2)]))
            out.add(E)
    for c in V:                                       # bowtie centred at c
        rest = [x for x in V if x != c]
        for Q in itertools.combinations(rest, 4):
            q0 = Q[0]
            for j in range(1, 4):
                A = (c, q0, Q[j]); B = (c,) + tuple(x for x in Q[1:] if x != Q[j])
                E = tuple(sorted([tuple(sorted(p)) for p in itertools.combinations(A, 2)] +
                                 [tuple(sorted(p)) for p in itertools.combinations(B, 2)]))
                out.add(E)
    return [E for E in out if not any(p in ROW0P for p in E)]

def leave_orbit_reps(Ls):
    """Reduce leave graphs modulo the stabiliser of vertex 0's row (Z2 wr S6)."""
    reps = {}
    for E in Ls:
        g = ig.Graph(n=12 + 12)   # 12 points (1..12 -> 0..11) + one vertex per edge (6 row0 + 6 leave)
        ed = []; col = [0]*12
        k = 12
        for (x, y) in sorted(ROW0P):
            ed += [(x-1, k), (y-1, k)]; col.append(1); k += 1
        for (x, y) in E:
            ed += [(x-1, k), (y-1, k)]; col.append(2); k += 1
        g.add_edges(ed)
        cf = g.permute_vertices(g.canonical_permutation(color=col))
        key = tuple(sorted(cf.get_edgelist()))
        if key not in reps: reps[key] = E
    return list(reps.values())

def exact_cover(E, classes, t0, t_limit, stats):
    forb = set(E) | ROW0P
    pairs = [p for p in itertools.combinations(V, 2) if p not in forb]
    tris = [t for t in itertools.combinations(V, 3)
            if all(q not in forb for q in itertools.combinations(t, 2))]
    by_pair = {p: [] for p in pairs}
    for t in tris:
        for q in itertools.combinations(t, 2): by_pair[q].append(t)
    covered = set(); chosen = []
    def rec():
        if time.time() - t0 > t_limit: stats["timeout"] = True; return
        best = None; bc = None
        for p in pairs:
            if p in covered: continue
            opts = [t for t in by_pair[p] if not any(q in covered for q in itertools.combinations(t, 2))]
            if best is None or len(opts) < len(bc):
                best, bc = p, opts
                if len(opts) <= 1: break
        if best is None:
            stats["labelled"] += 1
            bl = ROW0 + list(chosen)
            c = canon(bl)
            if c not in classes: classes[c] = leave_type(bl)
            return
        for t in bc:
            tp = list(itertools.combinations(t, 2))
            covered.update(tp); chosen.append(t)
            rec()
            chosen.pop(); covered.difference_update(tp)
    rec()

def solve(t_limit):
    t0 = time.time()
    Ls = leave_graphs()
    reps = leave_orbit_reps(Ls)
    print(f"  leave graphs={len(Ls)} orbit reps={len(reps)} t={time.time()-t0:.0f}s", file=sys.stderr, flush=True)
    classes = {}; stats = {"labelled": 0, "timeout": False}
    for i, E in enumerate(reps):
        exact_cover(E, classes, t0, t_limit, stats)
        if stats["timeout"]: break
        if i % 20 == 0:
            print(f"  rep {i+1}/{len(reps)} labelled={stats['labelled']} classes={len(classes)} t={time.time()-t0:.0f}s", file=sys.stderr, flush=True)
    return stats["labelled"], classes, time.time()-t0, stats["timeout"]

if __name__ == "__main__":
    # R3: a timed-out run must not look complete. The output is written only after a COMPLETE search,
    # first to a temporary file and then atomically renamed; a timeout leaves the previous list intact
    # and exits with status 1. The class order follows the sort below; it can differ from the order of
    # data/layouts13_24.txt in principle (the shipped run happened to reproduce it). Only the census check
    # (checks/check_layouts.py) is order-independent: certificates, constructions, hand proofs and the paper
    # refer to layouts by their index in data/layouts13_24.txt, so a list in another order must not replace it.
    tl = float(sys.argv[1]) if len(sys.argv) > 1 else 1800
    out = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "data", "pts13_24_classes.txt")
    nsol, classes, el, timed_out = solve(tl)
    from collections import Counter
    cnt = Counter(classes.values())
    summary = {"labelled_over_leave_reps": nsol, "classes": len(classes), "by_leave_type": dict(cnt),
               "seconds": round(el, 1), "complete": not timed_out}
    if timed_out:
        print(json.dumps(summary)); print("INCOMPLETE: time limit reached; nothing written", file=sys.stderr); sys.exit(1)
    tmp = out + ".tmp"
    with open(tmp, "w", encoding="utf-8", newline="\n") as f:
        for c, typ in sorted(classes.items(), key=lambda kv: (kv[1], kv[0])):
            f.write(typ + " : " + " , ".join(" ".join(map(str, b)) for b in c) + "\n")
    os.replace(tmp, out)
    print(json.dumps(summary))
