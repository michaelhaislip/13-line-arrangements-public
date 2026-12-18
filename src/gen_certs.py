#!/usr/bin/env python3
"""Generate elimination certificates for all layouts (TC01-F). Uses sympy (factoring) and Singular
(lift) to FIND certificates; nothing here needs to be trusted: checks/check_certs.py re-verifies
everything with plain integer/fraction arithmetic.

Plan for one layout (all steps valid over every field, see manuscript Section 6):
  frame a,b,c,d           -> e1,e2,e3,e4
  meet  q, B1, B2         -> v_q = (v_x1 X v_y1) X (v_x2 X v_y2)   (B_i = {q,x_i,y_i})
  param q, B, x, y, var   -> v_q = var*v_x + v_y                  (B = {q,x,y}; covers all q != x)
Then F_j = det of each block (must vanish), N_k = det of each non-block triple (must not vanish).
Certificate: polynomials A_j, B over Q (or F_p) with  sum_j A_j F_j + B (1 - w M) = 1,
where M = product of distinct irreducible factors phi_i, each with an integer identity
N_k(i) = phi_i * Q_i. In a realization w = 1/M(params) gives 0 = 1.
Usage: gen_certs.py layouts.txt out.jsonl [lo hi]
"""
import sys, os, re, json, itertools, subprocess, time
from fractions import Fraction
from math import lcm
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import zpoly as Z
import sympy as sp

E = [(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 1)]
PARAMS = ("t", "s")

def parse_layout(line):
    typ, rest = line.split(":", 1)
    return typ.strip(), [tuple(sorted(map(int, x.split()))) for x in rest.split(",")]

def propagate(B, placed, plan):
    ch = True
    while ch:
        ch = False
        for q in range(13):
            if q in placed: continue
            us = [b for b in B if q in b and all(x in placed for x in b if x != q)]
            if len(us) >= 2:
                plan.append(["meet", q, list(us[0]), list(us[1])]); placed.add(q); ch = True

def find_plans(B, maxp=2, limit=40):
    Bs = set(B); plans = []
    for fr in itertools.combinations(range(13), 4):
        if any(x in Bs for x in itertools.combinations(fr, 3)): continue
        base = [["frame"] + list(fr)]; placed = set(fr); propagate(B, placed, base)
        def rec(plan, placed, k):
            if len(placed) == 13: plans.append(plan); return
            if k == maxp or len(plans) >= limit: return
            for q in range(13):
                if q in placed: continue
                for b in B:
                    if q in b and all(x in placed for x in b if x != q):
                        x, y = [z for z in b if z != q]
                        p2 = plan + [["param", q, list(b), x, y, PARAMS[k]]]; pl = set(placed) | {q}
                        propagate(B, pl, p2); rec(p2, pl, k+1)
                        break
        rec(base, placed, 0)
        if len(plans) >= limit: break
    return plans

def vectors(plan):
    v = {}
    for st in plan:
        if st[0] == "frame":
            for i, a in enumerate(st[1:]): v[a] = tuple(Z.const(c) for c in E[i])
        elif st[0] == "meet":
            q, b1, b2 = st[1], st[2], st[3]
            Ls = []
            for b in (b1, b2):
                x, y = [z for z in b if z != q]; Ls.append(Z.cross(v[x], v[y]))
            v[q] = Z.cross(Ls[0], Ls[1])
        elif st[0] == "param":
            q, b, x, y, nm = st[1:]
            v[q] = tuple(Z.add(Z.mul(Z.var(nm), v[x][i]), v[y][i]) for i in range(3))
    return v

def to_sympy(p):
    s, t, w = sp.symbols("s t w")
    return sum(sp.Integer(c) * s**m[0] * t**m[1] * w**m[2] for m, c in p.items())

def from_sympy(e):
    s, t, w = sp.symbols("s t w")
    P = sp.Poly(sp.expand(e), s, t, w); return {m: int(c) for m, c in P.terms()}

def singular_lift(F, M, char, nvars_used):
    vs = "s,t,w"
    gens = [Z.to_str(f) for f in F] + [f"1-w*({Z.to_str(M)})"]
    script = (f"ring r = {char}, ({vs}), dp; short=0;\nideal I = {','.join(gens)};\n"
              "ideal G = std(I);\nif (reduce(1, G) != 0) { print(\"NOTIN\"); quit; }\n"
              "matrix T = lift(I, 1);\nint k; for (k=1;k<=nrows(T);k++) { print(\"H\"); print(T[k,1]); }\nquit;\n")
    out = subprocess.run(["bash", "-c", "ulimit -v 4000000; Singular -q --no-rc"], input=script,
                         capture_output=True, text=True, timeout=900).stdout
    if "NOTIN" in out or "H" not in out: return None
    return [h.strip() for h in out.split("H\n")[1:]]

def primes_of(n):
    ps, q = [], 2
    while q*q <= n:
        if n % q == 0:
            ps.append(q)
            while n % q == 0: n //= q
        q += 1
    if n > 1: ps.append(n)
    return ps

def certify(line, minimise=True):
    typ, B = parse_layout(line); Bs = set(B)
    plans = find_plans(B)
    best = None
    for plan in plans:          # pick the plan with the smallest total size of block determinants
        v = vectors(plan)
        F = [Z.det(*(v[i] for i in b)) for b in B]
        size = sum(len(str(c)) for f in F for c in f.values())
        if best is None or size < best[0]: best = (size, plan, v, F)
    _, plan, v, F = best
    nonblock = [t for t in itertools.combinations(range(13), 3) if t not in Bs]
    N = {t: Z.det(*(v[i] for i in t)) for t in nonblock}
    rec = {"layout": line.strip(), "leave": typ, "plan": plan}
    zero_nb = [t for t, p in N.items() if not p]
    if zero_nb:
        rec["kind"] = "forced_collinear"; rec["witness"] = list(zero_nb[0]); return rec
    # distinct nonconstant irreducible factors of the non-block determinants
    factors = {}    # key: sympy expr str -> (phi poly, k, Q poly)
    for t, p in N.items():
        e = to_sympy(p)
        c, fl = sp.factor_list(e)
        for fac, mult in fl:
            if fac.is_number: continue
            fac = sp.Poly(fac, *sp.symbols("s t w")).primitive()[1].as_expr()
            key = str(sp.expand(fac))
            if key in factors or str(sp.expand(-fac)) in factors: continue
            Qe = sp.cancel(e / fac)
            factors[key] = (from_sympy(fac), list(t), from_sympy(Qe))
    phis = list(factors.values())
    M = Z.ONE
    for phi, _, _ in phis: M = Z.mul(M, phi)
    Fnz = [f for f in F if f]
    def member(Mx, char=0):
        gens = [Z.to_str(f) for f in Fnz] + [f"1-w*({Z.to_str(Mx)})"]
        sc = (f"ring r = {char}, (s,t,w), dp; short=0;\nideal I = {','.join(gens)};\n"
              "if (reduce(1, std(I)) == 0) { print(\"YES\"); } else { print(\"NO\"); }\nquit;\n")
        o = subprocess.run(["bash", "-c", "ulimit -v 4000000; Singular -q --no-rc"], input=sc,
                           capture_output=True, text=True, timeout=900).stdout
        return "YES" in o
    # greedy minimisation of the nondegeneracy product (smaller, more readable certificates)
    if minimise and member(M):
        keep = list(phis)
        for ph in list(phis):
            trial = [x for x in keep if x is not ph]
            Mt = Z.ONE
            for f_, _, _ in trial: Mt = Z.mul(Mt, f_)
            if member(Mt): keep = trial
        phis = keep
        M = Z.ONE
        for phi, _, _ in phis: M = Z.mul(M, phi)
    hq = singular_lift(Fnz, M, 0, None)
    if hq is None:
        rec["kind"] = "NO_Q_CERT"; return rec
    Hq = [Z.parse(h) for h in hq]
    D = 1
    for h in Hq:
        for c in h.values(): D = lcm(D, Fraction(c).denominator)
    certs = [{"char": 0, "cofactors": [Z.to_str(h) for h in Hq], "denominator_lcm": D}]
    uncovered = []
    for p in primes_of(D):
        hp = singular_lift(Fnz, M, p, None)
        if hp is None: uncovered.append(p)
        else: certs.append({"char": p, "cofactors": hp})
    rec.update({"kind": "lift", "block_order": [list(b) for b, f in zip(B, F) if f],
                "factors": [{"phi": Z.to_str(phi), "nonblock": k, "cofactor": Z.to_str(Q)} for phi, k, Q in phis],
                "certificates": certs, "uncovered_primes": uncovered})
    return rec

if __name__ == "__main__":
    path, out = sys.argv[1], sys.argv[2]
    lines = [l for l in open(path) if l.strip()]
    lo, hi = (int(sys.argv[3]), int(sys.argv[4])) if len(sys.argv) > 4 else (0, len(lines)-1)
    # R3: refuse to append to an existing file unless explicitly asked (a second accidental run would
    # otherwise silently produce duplicate records); the checker also rejects duplicates.
    if os.path.exists(out) and os.environ.get("GEN_CERTS_APPEND") != "1":
        sys.exit(f"refusing to write: {out} exists (set GEN_CERTS_APPEND=1 to append a range deliberately)")
    with open(out, "a", encoding="utf-8", newline="\n") as fo:
        for i in range(lo, hi+1):
            t0 = time.time(); rec = certify(lines[i])
            if rec.get("uncovered_primes"):        # retry without minimising the nondegeneracy product
                rec2 = certify(lines[i], minimise=False)
                if rec2.get("kind") == "lift" and len(rec2["uncovered_primes"]) < len(rec["uncovered_primes"]): rec = rec2
            rec["idx"] = i; rec["seconds"] = round(time.time()-t0, 1)
            fo.write(json.dumps(rec) + "\n"); fo.flush()
            print(i, rec["kind"], rec.get("uncovered_primes"), [c["char"] for c in rec.get("certificates", [])],
                  sum(len(c) for c in rec.get("certificates", [{}])[0].get("cofactors", [])), rec["seconds"], flush=True)
