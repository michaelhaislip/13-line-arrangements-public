#!/usr/bin/env python3
"""Re-derive every formula used in the hand proofs of the manuscript (Section 6), with plain Python
integer polynomials in one variable t (lists of coefficients, constant term first).
Checks: each displayed point is the stated intersection (up to the stated scalar), each displayed
determinant equals the stated polynomial, and the two key integer identities.
Scope: exact equality "==" of raw polynomial vectors is checked by comparing coefficients; "prop" checks
projective equality (the cross product of the two polynomial vectors vanishes identically). The formulas are
hard-coded here, not parsed from the manuscript.
Usage: check_hand_proofs.py layouts13_24.txt
"""
import sys

def norm(p):
    p = list(p)
    while p and p[-1] == 0: p.pop()
    return p
def add(p, q): n = max(len(p), len(q)); return norm([(p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0) for i in range(n)])
def neg(p): return [-c for c in p]
def sub(p, q): return add(p, neg(q))
def mul(p, q):
    if not p or not q: return []
    r = [0]*(len(p)+len(q)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(q): r[i+j] += a*b
    return norm(r)
def c(n): return norm([n])
T = [0, 1]
def P(*cs): return norm(list(cs))          # P(a0,a1,a2) = a0 + a1 t + a2 t^2
def cross(u, v): return (sub(mul(u[1], v[2]), mul(u[2], v[1])), sub(mul(u[2], v[0]), mul(u[0], v[2])), sub(mul(u[0], v[1]), mul(u[1], v[0])))
def det(u, v, w): x = cross(v, w); return add(add(mul(u[0], x[0]), mul(u[1], x[1])), mul(u[2], x[2]))
def meet(a, b, cc, d): return cross(cross(a, b), cross(cc, d))
def prop(u, v):
    """u = lambda * v for a polynomial lambda? Check u x v == 0 (proportional as polynomial vectors)."""
    return all(not x for x in cross(u, v))
def vec(*xs): return tuple(norm(x) if isinstance(x, list) else c(x) for x in xs)

CHECKS = []
def need(cond, msg, code="HAND_PROOF_FORMULA_MISMATCH"):
    """Every check has a fixed name and a reason code. Results are collected; nothing is printed until the end."""
    CHECKS.append((msg, bool(cond), code))

lay = [l for l in open(sys.argv[1], encoding="utf-8") if l.strip()]
def blocks(i): return set(tuple(sorted(map(int, t.split()))) for t in lay[i].split(":")[1].split(","))

# ---------- Layout A = line 184 ----------
BA = blocks(184)
used = [(0,6,10),(1,2,10),(0,2,11),(1,6,11),(0,1,12),(2,6,12),(7,11,12),(1,7,8),(8,10,11),(0,8,9),(2,7,9),(1,3,9),(3,6,7),(0,4,7),(3,4,10),(4,9,11),(3,8,12)]
need(all(b in BA for b in used), "Layout A: every block used in the proof is a block of layout 184", "HAND_PROOF_LAYOUT_BINDING")
need(all(b not in BA for b in [(10,11,12),(0,1,7),(0,3,7)]), "Layout A: (10,11,12), (0,1,7), (0,3,7) are non-blocks", "HAND_PROOF_LAYOUT_BINDING")
p = {0: vec(1,0,0), 1: vec(0,1,0), 2: vec(0,0,1), 6: vec(1,1,1)}
p[10] = vec(0,1,1); p[11] = vec(1,0,1); p[12] = vec(1,1,0)
need(prop(meet(p[0],p[6],p[1],p[2]), p[10]) and prop(meet(p[0],p[2],p[1],p[6]), p[11]) and prop(meet(p[0],p[1],p[2],p[6]), p[12]), "A: P10, P11, P12 as stated (projective equality)")
need(det(p[10],p[11],p[12]) in (c(2), c(-2)), "A: det(P10,P11,P12) = +-2")
p[7] = vec(P(1,1), 1, T)                       # (t+1 : 1 : t) on line P11 P12
need(not det(p[7],p[11],p[12]), "A: P7 = (t+1:1:t) lies on P11P12")
need(det(p[0],p[1],p[7]) in ([0,1], [0,-1]), "A: det(P0,P1,P7) = +-t")
p[8] = meet(p[1],p[7],p[10],p[11]); need(p[8] == vec(P(1,1), -1, T), "A: raw meet P1P7 x P10P11 equals exactly (t+1, -1, t) (coefficient equality)")
p[9] = meet(p[0],p[8],p[2],p[7]);  need(prop(p[9], vec(P(1,1), 1, neg(T))), "A: P9 ~ (t+1 : 1 : -t)")
p[3] = meet(p[1],p[9],p[6],p[7]);  need(prop(p[3], vec(P(1,1), P(1,0,-2), neg(T))), "A: P3 ~ (t+1 : 1-2t^2 : -t)")
p4raw = meet(p[0],p[7],p[3],p[10])
q4 = vec(P(1,1), P(1,2), P(0,1,2))            # (t+1 : 2t+1 : t(2t+1))
need(p4raw == tuple(mul(P(1,-1), x) for x in q4), "A: raw P0P7 x P3P10 equals exactly -(t-1)*(t+1 : 2t+1 : t(2t+1)) (as printed in Prop. 6.1)")
d037 = det(p[0],p[3],p[7]); need(d037 in (mul(mul(P(0,2),P(-1,1)),P(1,1)), neg(mul(mul(P(0,2),P(-1,1)),P(1,1)))), "A: det(P0,P3,P7) = +-2t(t-1)(t+1)")
p[4] = q4
d = det(p[4],p[9],p[11]); need(d in (mul(P(0,2),P(2,3)), neg(mul(P(0,2),P(2,3)))), "A: det(P4,P9,P11) = +-2t(3t+2)")
d = det(p[3],p[8],p[12]); need(d in (mul(P(0,2),P(1,1,1)), neg(mul(P(0,2),P(1,1,1)))), "A: det(P3,P8,P12) = +-2t(t^2+t+1)")
need((lambda u: u*u + 3*u + 9)(-2) == 7 and mul(c(9), P(1,1,1)) == P(9,9,9), "A: 9(t^2+t+1) = (3t)^2+3(3t)+9, which is 7 when 3t = -2 (integers only)")

# ---------- Layout B = line 192 ----------
BB = blocks(192)
used = [(0,3,10),(4,6,10),(0,6,7),(3,6,8),(4,7,8),(0,4,9),(3,7,9),(0,8,11),(3,4,11),(6,9,12),(7,11,12),(0,1,12),(1,7,10),(8,10,12),(1,9,11)]
need(all(b in BB for b in used), "Layout B: every block used in the proof is a block of layout 192", "HAND_PROOF_LAYOUT_BINDING")
need(all(b not in BB for b in [(3,6,7)]), "Layout B: (3,6,7) is a non-block", "HAND_PROOF_LAYOUT_BINDING")
p = {0: vec(1,0,0), 3: vec(0,1,0), 4: vec(0,0,1), 6: vec(1,1,1)}
p[10] = vec(1,1,0); need(prop(meet(p[0],p[3],p[4],p[6]), p[10]), "B: P10 ~ (1:1:0) (projective equality)")
p[7] = vec(P(1,1), 1, 1); need(not det(p[0],p[6],p[7]), "B: P7 = (t+1:1:1) lies on P0P6")
need(det(p[3],p[6],p[7]) in ([0,1],[0,-1]), "B: det(P3,P6,P7) = +-t")
p[8] = meet(p[3],p[6],p[4],p[7]);  need(prop(p[8], vec(P(1,1), 1, P(1,1))), "B: P8 ~ (t+1 : 1 : t+1)")
p[9] = meet(p[0],p[4],p[3],p[7]);  need(prop(p[9], vec(P(1,1), 0, 1)), "B: P9 ~ (t+1 : 0 : 1)")
p[11] = meet(p[0],p[8],p[3],p[4]); need(prop(p[11], vec(0, 1, P(1,1))), "B: P11 ~ (0 : 1 : t+1)")
p[12] = meet(p[6],p[9],p[7],p[11])
q12 = vec(mul(P(1,1),P(1,1,1)), mul(P(1,1),P(1,1)), P(1,2,2)); need(prop(p[12], q12), "B: P12 ~ ((t+1)(t^2+t+1) : (t+1)^2 : 2t^2+2t+1)")
p[1] = meet(p[0],p[12],p[7],p[10])
q1 = vec(mul(P(1,2),P(1,1,1)), mul(P(1,1),P(1,1)), P(1,2,2)); need(prop(p[1], q1), "B: P1 ~ ((2t+1)(t^2+t+1) : (t+1)^2 : 2t^2+2t+1)")
d = det(p[8],p[10],p[12]); f = mul(T, [-1,-1,0,1]); need(d in (f, neg(f)), "B: det(P8,P10,P12) = +-t(t^3-t-1)")
d = det(p[1],p[9],p[11]); f = mul(P(1,1,1), P(1,3,1)); need(d in (f, neg(f)), "B: det(P1,P9,P11) = +-(t^2+t+1)(t^2+3t+1)")
# t^3 - (8t+3) is divisible by t^2+3t+1 :  t^3 - 8t - 3 = (t - 3)(t^2 + 3t + 1)
need(mul(P(-3,1), P(1,3,1)) == P(-3,-8,0,1), "B: t^3 - 8t - 3 = (t-3)(t^2+3t+1)")
need(mul(P(-1,1), P(1,1,1)) == P(-1,0,0,1), "B: t^3 - 1 = (t-1)(t^2+t+1)")
need((lambda u: u*u + 21*u + 49)(-2) == 11 and mul(c(49), P(1,3,1)) == P(49,147,49), "B: 49(t^2+3t+1) = (7t)^2+21(7t)+49, which is 11 when 7t = -2 (integers only)")

# ---------- Normalised vectors never vanish (so dividing a raw intersection vector by a scalar is harmless) ----------
from fractions import Fraction
def resultant(f, g):
    """Sylvester resultant of two integer polynomials (coefficient lists, constant first), exact."""
    f, g = norm(f), norm(g); m, n = len(f)-1, len(g)-1
    if m == 0 and n == 0: return 1
    size = m + n; S = []
    for i in range(n): S.append([0]*i + list(reversed(f)) + [0]*(size-m-1-i))
    for i in range(m): S.append([0]*i + list(reversed(g)) + [0]*(size-n-1-i))
    A = [[Fraction(x) for x in r] for r in S]; d = Fraction(1)
    for col in range(size):
        piv = next((r for r in range(col, size) if A[r][col]), None)
        if piv is None: return 0
        if piv != col: A[col], A[piv] = A[piv], A[col]; d = -d
        d *= A[col][col]
        for r in range(col+1, size):
            fac = A[r][col]/A[col][col]
            A[r] = [a - fac*b for a, b in zip(A[r], A[col])]
    return int(d)
def never_zero(v):
    """True if the coordinates of v have no common zero in any field: some coordinate is a nonzero
    constant +-1, or two coordinates have resultant +-1 (so they share no root in any characteristic)."""
    if any(x in ([1], [-1]) for x in v): return True
    return any(resultant(v[i], v[j]) in (1, -1) for i in range(3) for j in range(i+1, 3) if len(v[i]) > 1 and len(v[j]) > 1)
NA = {"P8": vec(P(1,1), -1, T), "P9": vec(P(1,1), 1, neg(T)), "P3": vec(P(1,1), P(1,0,-2), neg(T)), "P4": vec(P(1,1), P(1,2), P(0,1,2))}
for k, v in NA.items(): need(never_zero(v), f"A: normalised {k} has no common zero of its coordinates in any field")
NB = {"P8": vec(P(1,1), 1, P(1,1)), "P9": vec(P(1,1), 0, 1), "P11": vec(0, 1, P(1,1)),
      "P12": vec(mul(P(1,1),P(1,1,1)), mul(P(1,1),P(1,1)), P(1,2,2)), "P1": vec(mul(P(1,2),P(1,1,1)), mul(P(1,1),P(1,1)), P(1,2,2))}
for k, v in NB.items(): need(never_zero(v), f"B: normalised {k} has no common zero of its coordinates in any field")

# ---------- Once t is fixed, every point is an intersection of two block lines (uniqueness) ----------
def determined(i, start):
    B = sorted(blocks(i)); placed = list(start); changed = True
    while changed:
        changed = False
        for q in range(13):
            if q not in placed and sum(1 for b in B if q in b and all(x in placed for x in b if x != q)) >= 2:
                placed.append(q); changed = True
    return sorted(placed) == list(range(13))
need(determined(184, [0,1,2,6,7]), "A: frame + P7 determine all 13 points by successive intersections")
need(determined(192, [0,3,4,6,7]), "B: frame + P7 determine all 13 points by successive intersections")

# Output contract (checks/validate_outputs.py): success = exit 0 and one JSON line listing every check by
# number and name; failure = exit 2 and only "REJECT CODE: name" lines for the failed checks.
failed = [(m, c) for m, ok_, c in CHECKS if not ok_]
if failed:
    for m, c in failed: print(f"REJECT {c}: {m}")
    sys.exit(2)
import json
print(json.dumps({"checker": "hand_proofs", "checks": [{"id": i + 1, "name": m, "result": "PASS"} for i, (m, _, _) in enumerate(CHECKS)],
                  "n_checks": len(CHECKS), "ALL_OK": True}, ensure_ascii=False))
sys.exit(0)
