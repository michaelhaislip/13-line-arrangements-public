#!/usr/bin/env python3
"""Standalone check of the layout list (exhaustiveness and pairwise non-isomorphism).

Plain Python 3, no third-party packages. Reads data/layouts13_24.txt and the three labelled counts
produced by count_decomp.c, and verifies:
  1. every line is a PTS(13,24) (24 triples, no pair twice) whose leave (6 uncovered pairs) has all
     degrees even, and the stated leave type (C6, 2C3, bowtie) is correct;
  2. the orbit-counting (mass) formula, separately for each leave type T:
        sum over listed layouts of type T of 13!/|Aut(layout)|  ==  c(T) * N(T)
     where N(T) is the number of labelled PTS(13,24) with one fixed leave of type T (count_decomp.c)
     and c(T) is the number of labelled copies of T in K13.
Why this proves the list is complete and free of duplicates: the labelled PTS(13,24) with leave type
T are partitioned into isomorphism classes, the class of X has exactly 13!/|Aut(X)| members, so the sum
over ALL classes equals the right-hand side. If a class were missing the left side would be smaller;
if a class were listed twice it would be larger. (Both at once could cancel only if a missing class
had exactly the same orbit size as a duplicated one; item 3 excludes duplicates directly.)
  3. pairwise non-isomorphism by an invariant-refined isomorphism test (own backtracking).
Input validation uses explicit checks (no `assert`), so it also runs under `python -O`.
Every failure prints "REJECT CODE: detail"; codes: LAYOUT_FILE_INVALID, BLOCK_INVALID, PAIR_REPEATED,
LEAVE_TYPE_MISMATCH, COUNT_ARG_INVALID, LAYOUT_DUPLICATE (identical lines), LAYOUT_ISOMORPHIC_DUPLICATE,
MASS_MISMATCH_C6 / MASS_MISMATCH_2C3 / MASS_MISMATCH_BOWTIE (a class missing or extra, or a wrong count N).
Output contract (shared by all checkers, see checks/validate_outputs.py): exit 0 with exactly one JSON
line on stdout (the complete structured result, including every layout's type and automorphism order)
and nothing on stderr; or exit 2 with only "REJECT CODE: detail" lines on stdout; anything else = crash.
With --aut-json PATH the automorphism order of every layout is written to PATH (used by the
manuscript consistency check to compare the printed orders of layouts 184 and 192).
Usage: check_layouts.py layouts.txt N_C6 N_2C3 N_bowtie [--aut-json PATH]
"""
import sys, itertools, json, os, re
from math import factorial, comb

class Reject(Exception):
    pass

def parse(line, k):
    if line.count(":") != 1: raise Reject(f"LAYOUT_FILE_INVALID: line {k} has no single ':'")
    typ, rest = line.split(":", 1)
    typ = typ.strip()
    if typ not in ("C6", "2C3", "bowtie"): raise Reject(f"LAYOUT_FILE_INVALID: line {k} unknown leave type {typ!r}")
    blocks = []
    for t in rest.split(","):
        if not re.fullmatch(r"\s*\d+\s+\d+\s+\d+\s*", t): raise Reject(f"BLOCK_INVALID: line {k} block {t.strip()!r}")
        b = tuple(sorted(int(x) for x in t.split()))
        if len(set(b)) != 3 or not all(0 <= x <= 12 for x in b): raise Reject(f"BLOCK_INVALID: line {k} block {b}")
        blocks.append(b)
    if len(blocks) != 24 or len(set(blocks)) != 24: raise Reject(f"BLOCK_INVALID: line {k} has {len(set(blocks))} distinct blocks, expected 24")
    return typ, blocks

def leave_of(blocks, k=None):
    cov = set()
    for b in blocks:
        for p in itertools.combinations(b, 2):
            if p in cov: raise Reject(f"PAIR_REPEATED: line {k} pair {p} lies in two blocks")
            cov.add(p)
    return [p for p in itertools.combinations(range(13), 2) if p not in cov]

def leave_type(L):
    deg = [0]*13
    for a, b in L: deg[a] += 1; deg[b] += 1
    if any(d % 2 for d in deg): return "odd"
    ds = sorted(d for d in deg if d)
    if ds == [2, 2, 2, 2, 4]: return "bowtie"
    if ds == [2]*6:
        # connected 6-cycle or two triangles
        adj = {v: [] for v in range(13)}
        for a, b in L: adj[a].append(b); adj[b].append(a)
        start = L[0][0]; seen = {start}; stack = [start]
        while stack:
            v = stack.pop()
            for u in adj[v]:
                if u not in seen: seen.add(u); stack.append(u)
        return "C6" if len(seen) == 6 else "2C3"
    return "other"

def isomorphisms(b1, b2, count_only_first=False):
    """Count bijections f of {0..12} with f(b1) = b2 (as block sets). Backtracking with pair checks."""
    S2 = set(b2)
    third2 = {}
    for b in b2:
        for i in range(3):
            x, y = sorted(b[:i] + b[i+1:]); third2[(x, y)] = b[i]
    third1 = {}
    for b in b1:
        for i in range(3):
            x, y = sorted(b[:i] + b[i+1:]); third1[(x, y)] = b[i]
    # degree-in-leave invariant
    def ldeg(bl):
        d = [0]*13
        for a, c in leave_of(bl): d[a] += 1; d[c] += 1
        return d
    d1, d2 = ldeg(b1), ldeg(b2)
    f = [-1]*13; used = [False]*13; total = 0
    def consistent(i):
        for j in range(13):
            if j == i or f[j] < 0: continue
            a = (min(i, j), max(i, j)); fa = (min(f[i], f[j]), max(f[i], f[j]))
            t1 = third1.get(a); t2 = third2.get(fa)
            if (t1 is None) != (t2 is None): return False
            if t1 is not None and f[t1] >= 0 and f[t1] != t2: return False
        return True
    def rec(i):
        nonlocal total
        if i == 13:
            if set(tuple(sorted(f[x] for x in b)) for b in b1) != S2:
                raise RuntimeError("internal error: isomorphism search produced a non-isomorphism")
            total += 1; return count_only_first
        for y in range(13):
            if used[y] or d1[i] != d2[y]: continue
            f[i] = y; used[y] = True
            if consistent(i) and rec(i+1): return True
            f[i] = -1; used[y] = False
        return False
    rec(0)
    return total

def main():
    args = sys.argv[1:]; aut_json = None
    if "--aut-json" in args:
        i = args.index("--aut-json"); aut_json = args[i+1]; del args[i:i+2]
    path = args[0]
    try:
        try: N = {"C6": int(args[1]), "2C3": int(args[2]), "bowtie": int(args[3])}
        except (ValueError, IndexError): raise Reject("COUNT_ARG_INVALID: need three integer counts")
        copies = {"C6": comb(13, 6)*factorial(5)//2,             # 6-cycles in K13
                  "2C3": comb(13, 3)*comb(10, 3)//2,              # two disjoint triangles
                  "bowtie": 13*(comb(12, 2)*comb(10, 2)//2)}      # centre + two disjoint pairs
        L = [parse(l, k) for k, l in enumerate(l for l in open(path, encoding="utf-8") if l.strip())]
        mass = {"C6": 0, "2C3": 0, "bowtie": 0}; count = {"C6": 0, "2C3": 0, "bowtie": 0}
        auts = []; errs = []
        seen = {}
        for k, (typ, bl) in enumerate(L):
            key = tuple(sorted(bl))
            if key in seen: errs.append(f"LAYOUT_DUPLICATE: lines {seen[key]} and {k} are identical")
            seen.setdefault(key, k)
            lv = leave_of(bl, k); t = leave_type(lv)
            if len(lv) != 6 or t != typ: errs.append(f"LEAVE_TYPE_MISMATCH: line {k} labelled {typ}, actual leave {t}")
            a = isomorphisms(bl, bl); auts.append(a)
            mass[t] = mass.get(t, 0) + factorial(13)//a; count[t] = count.get(t, 0) + 1
        res = {t: {"layouts": count[t], "mass_from_list": mass[t], "labelled_count": copies[t]*N[t],
                   "equal": mass[t] == copies[t]*N[t]} for t in ("C6", "2C3", "bowtie")}
        for t, r in res.items():
            if not r["equal"]:
                errs.append(f"MASS_MISMATCH_{t.upper()}: {r['layouts']} classes give mass {r['mass_from_list']} "
                            f"but c*N = {r['labelled_count']} (a class is missing or extra, or N is wrong)")
        dup = []
        for i, j in itertools.combinations(range(len(L)), 2):
            if L[i][0] != L[j][0] or auts[i] != auts[j] or tuple(sorted(L[i][1])) == tuple(sorted(L[j][1])): continue
            if isomorphisms(L[i][1], L[j][1], count_only_first=True): dup.append((i, j))
        if dup: errs.append(f"LAYOUT_ISOMORPHIC_DUPLICATE: pairs {dup}")
        if errs: raise Reject("\n".join(errs))
    except Reject as e:
        for line in str(e).splitlines(): print("REJECT " + line)
        return 2
    if aut_json:
        tmp = aut_json + ".tmp"
        with open(tmp, "w", encoding="utf-8", newline="\n") as f: json.dump({str(i): a for i, a in enumerate(auts)}, f)
        os.replace(tmp, aut_json)
    hist = {str(a): auts.count(a) for a in sorted(set(auts))}
    per_type = {t: {"layouts": count[t], "copies": copies[t], "N": N[t], "mass_from_list": mass[t],
                    "labelled_count": copies[t]*N[t]} for t in ("C6", "2C3", "bowtie")}
    print(json.dumps({"checker": "layouts", "layouts": len(L),
                      "per_layout": [{"idx": k, "type": L[k][0], "aut": auts[k]} for k in range(len(L))],
                      "per_type": per_type, "aut_histogram": hist, "isomorphic_duplicates": [], "ALL_OK": True}))
    return 0

if __name__ == "__main__":
    sys.exit(main())
