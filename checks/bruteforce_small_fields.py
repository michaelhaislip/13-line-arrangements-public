#!/usr/bin/env python3
"""Adversarial cross-check, independent of all certificates and of the elimination plans:
exhaustive search for realizations of every layout over the finite fields F_q, q in a given list
(prime powers allowed). Plain Python 3.

Method: fix the first frame (4 points, no three forming a block) at e1,e2,e3,e4 (standard projective
normalisation, valid over every field), then place the other 9 points by backtracking over all points
of PG(2,q), requiring after each placement: points distinct, block triples collinear, non-block triples
not collinear (among placed points). Reports the number of complete realizations (with the frame fixed).
Expected from the theorem: zero everywhere, except layout 184 when char = 7 and layout 192 when char = 11.
Usage: bruteforce_small_fields.py layouts.txt q1,q2,...
"""
import sys, itertools, json, time

def gf(q):
    """Return (elements, add, mul, char) for F_q with elements 0..q-1 (prime power q <= 128)."""
    p = next(d for d in range(2, q+1) if q % d == 0); k = 0; t = q
    while t > 1: t //= p; k += 1
    if k == 1:
        return list(range(q)), (lambda a, b: (a+b) % p), (lambda a, b: a*b % p), p
    # find an irreducible monic polynomial of degree k over F_p (brute force)
    def polymulmod(a, b, mod):
        res = [0]*(2*k)
        for i, x in enumerate(a):
            for j, y in enumerate(b): res[i+j] = (res[i+j] + x*y) % p
        for i in range(2*k-1, k-1, -1):
            c = res[i]
            if c:
                for j in range(k+1): res[i-k+j] = (res[i-k+j] - c*mod[j]) % p
        return res[:k]
    def digits(n): return [(n // p**i) % p for i in range(k)]
    def num(d): return sum(x*p**i for i, x in enumerate(d))
    for cand in range(p**k):
        mod = digits(cand) + [1]
        # irreducible iff no root-free factorisation: test that x^(p^k) = x and x^(p^(k/r)) != x ... use brute force: no element of lower field generates? simpler: check that the multiplication table is a field
        elems = [digits(n) for n in range(q)]
        ok = True
        for a in range(1, q):
            if all(num(polymulmod(elems[a], elems[b], mod)) != 1 for b in range(1, q)): ok = False; break
        if ok: break
    table = [[num(polymulmod(digits(a), digits(b), mod)) for b in range(q)] for a in range(q)]
    add = lambda a, b: num([(x+y) % p for x, y in zip(digits(a), digits(b))])
    addt = [[add(a, b) for b in range(q)] for a in range(q)]
    return list(range(q)), (lambda a, b: addt[a][b]), (lambda a, b: table[a][b]), p

def main():
    lay = [l for l in open(sys.argv[1]) if l.strip()]
    qs = [int(x) for x in sys.argv[2].split(",")]
    out = {}
    for q in qs:
        t0 = time.time()
        F, add, mul, p = gf(q)
        neg = {a: next(b for b in F if add(a, b) == 0) for a in F}
        sub = lambda a, b: add(a, neg[b])
        # points of PG(2,q), normalised (first nonzero coordinate = 1)
        pts = [(1, a, b) for a in F for b in F] + [(0, 1, b) for b in F] + [(0, 0, 1)]
        def det(u, v, w):
            t1 = mul(u[0], sub(mul(v[1], w[2]), mul(v[2], w[1])))
            t2 = mul(u[1], sub(mul(v[0], w[2]), mul(v[2], w[0])))
            t3 = mul(u[2], sub(mul(v[0], w[1]), mul(v[1], w[0])))
            return add(sub(t1, t2), t3)
        frame_pts = [(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 1)]
        found = {}
        for idx, line in enumerate(lay):
            B = set(tuple(sorted(map(int, t.split()))) for t in line.split(":")[1].split(","))
            fr = next(f for f in itertools.combinations(range(13), 4) if not any(t in B for t in itertools.combinations(f, 3)))
            assign = {fr[i]: frame_pts[i] for i in range(4)}
            rest = [x for x in range(13) if x not in fr]
            # order: greedily choose the point with most blocks into already-ordered points
            order = []; S = set(fr)
            while rest:
                x = max(rest, key=lambda y: sum(1 for b in B if y in b and sum(z in S for z in b) == 2))
                order.append(x); S.add(x); rest.remove(x)
            count = 0
            def ok(x):
                P = assign[x]
                for y, Q in assign.items():
                    if y != x and Q == P: return False
                for y, z in itertools.combinations([k for k in assign if k != x], 2):
                    col = det(P, assign[y], assign[z]) == 0
                    if col != (tuple(sorted((x, y, z))) in B): return False
                return True
            def rec(i):
                nonlocal count
                if i == len(order): count += 1; return
                x = order[i]
                for P in pts:
                    assign[x] = P
                    if ok(x): rec(i+1)
                del assign[x]
            rec(0)
            if count: found[idx] = count
        out[q] = {"char": p, "layouts_realizable": found, "seconds": round(time.time()-t0, 1)}
        print(q, out[q], flush=True)
    expected = {q: ({184: None} if out[q]["char"] == 7 else {192: None} if out[q]["char"] == 11 else {}) for q in qs}
    ok = all(set(out[q]["layouts_realizable"]) == set(expected[q]) for q in qs)
    print(json.dumps({"results": out, "MATCHES_THEOREM": ok}))
    return 0 if ok else 1

if __name__ == "__main__":
    sys.exit(main())
