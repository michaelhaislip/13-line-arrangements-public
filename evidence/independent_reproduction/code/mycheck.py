#!/usr/bin/env python3
"""Independent certificate checker (written without reading checks/check_certs.py code).
Usage: python3 -I mycheck.py layouts13_24.txt elim_certs.jsonl
Polynomials: dict {(i,j,k): coeff} for s^i t^j w^k.
"""
import sys, json, re
from fractions import Fraction
from itertools import combinations

def padd(a, b, sign=1):
    r = dict(a)
    for k, v in b.items():
        r[k] = r.get(k, 0) + sign * v
        if r[k] == 0:
            del r[k]
    return r

def pmul(a, b):
    r = {}
    for k1, v1 in a.items():
        for k2, v2 in b.items():
            k = (k1[0]+k2[0], k1[1]+k2[1], k1[2]+k2[2])
            r[k] = r.get(k, 0) + v1*v2
    return {k: v for k, v in r.items() if v != 0}

def pscal(a, c):
    return {k: v*c for k, v in a.items() if v*c != 0}

ONE = {(0,0,0): 1}
S = {(1,0,0): 1}
T = {(0,1,0): 1}
W = {(0,0,1): 1}

def parse(sx):
    sx = sx.replace(' ', '')
    if sx in ('0', ''):
        return {}
    terms = re.findall(r'[+-]?[^+-]+', sx)
    if ''.join(terms) != sx:
        raise ValueError('bad poly')
    r = {}
    for tm in terms:
        sign = -1 if tm[0] == '-' else 1
        body = tm[1:] if tm[0] in '+-' else tm
        factors = body.split('*')
        c = Fraction(1); e = [0, 0, 0]
        for k, f in enumerate(factors):
            m = re.fullmatch(r'(\d+)(?:/(\d+))?', f)
            if m and k == 0:
                c = Fraction(int(m.group(1)), int(m.group(2)) if m.group(2) else 1)
                continue
            m = re.fullmatch(r'([stw])(?:\^(\d+))?', f)
            if not m:
                raise ValueError('bad factor %r in %r' % (f, tm))
            e['stw'.index(m.group(1))] += int(m.group(2)) if m.group(2) else 1
        c *= sign
        key = tuple(e)
        r[key] = r.get(key, 0) + c
        if r[key] == 0:
            del r[key]
    return r

def cross(u, v):
    return [padd(pmul(u[1], v[2]), pmul(u[2], v[1]), -1),
            padd(pmul(u[2], v[0]), pmul(u[0], v[2]), -1),
            padd(pmul(u[0], v[1]), pmul(u[1], v[0]), -1)]

def dot(u, v):
    r = {}
    for i in range(3):
        r = padd(r, pmul(u[i], v[i]))
    return r

def det(a, b, c):
    return dot(a, cross(b, c))

def is_int_poly(p):
    return all(Fraction(v).denominator == 1 for v in p.values())

def poly_divide_exact(n, d):
    """Exact division over Q in Q[s,t] (no w). Returns quotient or None."""
    # lex order on (s,t)
    if not d:
        return None
    lead = max(d)
    q = {}
    r = dict(n)
    while r:
        lm = max(r)
        if lm[0] < lead[0] or lm[1] < lead[1]:
            return None
        c = Fraction(r[lm]) / Fraction(d[lead])
        mono = {(lm[0]-lead[0], lm[1]-lead[1], 0): c}
        q = padd(q, mono)
        r = padd(r, pmul(mono, d), -1)
    return q

def primes_of(n):
    n = abs(n); ps = []; p = 2
    while p*p <= n:
        if n % p == 0:
            ps.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        ps.append(n)
    return ps

def isprime(n):
    return n >= 2 and primes_of(n) == [n]

def modp(poly, p):
    r = {}
    for k, v in poly.items():
        v = Fraction(v)
        if v.denominator % p == 0:
            raise ValueError('denominator divisible by p')
        x = v.numerator * pow(v.denominator, -1, p) % p
        if x:
            r[k] = x
    return r

def padd_p(a, b, p):
    r = dict(a)
    for k, v in b.items():
        r[k] = (r.get(k, 0) + v) % p
        if r[k] == 0:
            del r[k]
    return r

def pmul_p(a, b, p):
    r = {}
    for k1, v1 in a.items():
        for k2, v2 in b.items():
            k = (k1[0]+k2[0], k1[1]+k2[1], k1[2]+k2[2])
            r[k] = (r.get(k, 0) + v1*v2) % p
    return {k: v for k, v in r.items() if v}

def parse_layout(line):
    typ, rest = line.split(':')
    blocks = [frozenset(int(x) for x in b.split()) for b in rest.split(',')]
    return typ.strip(), blocks

def check_layout_valid(blocks):
    assert len(blocks) == 24
    assert all(len(b) == 3 and b <= set(range(13)) for b in blocks)
    pairs = set()
    for b in blocks:
        for pr in combinations(sorted(b), 2):
            assert pr not in pairs
            pairs.add(pr)

def build(plan, blocks):
    bset = set(blocks)
    V = {}
    used_vars = set()
    assert plan[0][0] == 'frame', 'first step not frame'
    for i, st in enumerate(plan):
        op = st[0]
        if op == 'frame':
            assert i == 0
            assert len(st) == 5
            a, b, c, d = st[1:]
            labs = [a, b, c, d]
            assert all(isinstance(x, int) and 0 <= x < 13 for x in labs)
            assert len(set(labs)) == 4
            for tr in combinations(labs, 3):
                assert frozenset(tr) not in bset, 'frame triple is a block'
            V[a] = [ONE, {}, {}]; V[b] = [{}, ONE, {}]; V[c] = [{}, {}, ONE]; V[d] = [ONE, ONE, ONE]
        elif op == 'meet':
            assert len(st) == 4
            q, B1, B2 = st[1], frozenset(st[2]), frozenset(st[3])
            assert isinstance(q, int) and 0 <= q < 13 and q not in V
            assert len(st[2]) == 3 and len(st[3]) == 3
            assert B1 in bset and B2 in bset and B1 != B2 and q in B1 and q in B2
            x1, y1 = sorted(B1 - {q}); x2, y2 = sorted(B2 - {q})
            assert all(z in V for z in (x1, y1, x2, y2))
            V[q] = cross(cross(V[x1], V[y1]), cross(V[x2], V[y2]))
        elif op == 'param':
            assert len(st) == 6
            q, B, x, y, u = st[1], frozenset(st[2]), st[3], st[4], st[5]
            assert isinstance(q, int) and 0 <= q < 13 and q not in V
            assert len(st[2]) == 3 and B in bset and B == frozenset({q, x, y}) and len({q, x, y}) == 3
            assert x in V and y in V
            assert u in ('s', 't') and u not in used_vars
            used_vars.add(u)
            uv = S if u == 's' else T
            V[q] = [padd(pmul(uv, V[x][i]), V[y][i]) for i in range(3)]
        else:
            raise AssertionError('unknown op')
    assert sorted(V) == list(range(13)), 'not all placed'
    return V

def check_record(rec, layout_line, idx):
    typ, blocks = parse_layout(layout_line)
    check_layout_valid(blocks)
    assert rec['layout'].strip() == layout_line.strip(), 'layout mismatch'
    assert rec['idx'] == idx
    bset = set(blocks)
    V = build(rec['plan'], blocks)
    D = {}
    for tr in combinations(range(13), 3):
        D[frozenset(tr)] = det(V[tr[0]], V[tr[1]], V[tr[2]])
    if rec['kind'] == 'forced_collinear':
        wt = rec['witness']
        assert len(set(wt)) == 3 and all(isinstance(x, int) and 0 <= x < 13 for x in wt)
        wt = frozenset(wt)
        assert wt not in bset
        assert D[wt] == {}, 'witness not identically 0'
        return 'all', set()
    assert rec['kind'] == 'lift'
    # sanity: also check no non-block identically zero is needed; we just use factors
    M = ONE
    for f in rec['factors']:
        nb = frozenset(f['nonblock'])
        assert len(nb) == 3 and len(f['nonblock']) == 3 and nb not in bset
        phi = parse(f['phi'])
        assert '*w' not in f['phi'] and is_int_poly(phi) and phi
        assert all(k[2] == 0 for k in phi)
        q = poly_divide_exact(D[nb], phi)
        assert q is not None, 'phi does not divide N'
        assert is_int_poly(q), 'quotient not integral'  # needed? see report
        # also check given cofactor if present
        if 'cofactor' in f:
            assert pmul(phi, parse(f['cofactor'])) == D[nb]
        M = pmul(M, phi)
    Fs = []
    for b in rec['block_order']:
        bb = frozenset(b)
        assert len(b) == 3 and bb in bset
        Fs.append(D[bb])
    one_minus_wM = padd(ONE, pmul(W, M), -1)
    gens = Fs + [one_minus_wM]
    excluded_by_char0 = None
    modp_primes = set()
    char0_seen = False
    for c in rec['certificates']:
        ch = c['char']
        cofs = [parse(x) for x in c['cofactors']]
        assert len(cofs) == len(gens)
        if ch == 0:
            assert not char0_seen
            char0_seen = True
            Dl = c['denominator_lcm']
            # compute actual lcm of denominators ourselves
            from math import lcm
            Dreal = 1
            for cf in cofs:
                for v in cf.values():
                    Dreal = lcm(Dreal, Fraction(v).denominator)
            assert Dl % Dreal == 0, 'declared D not multiple of actual D'
            tot = {}
            for a, g in zip(cofs, gens):
                tot = padd(tot, pmul(a, g))
            assert tot == ONE, 'char0 identity fails'
            excluded_by_char0 = Dreal
        else:
            assert isprime(ch)
            p = ch
            tot = {}
            for a, g in zip(cofs, gens):
                tot = padd_p(tot, pmul_p(modp(a, p), modp(g, p), p), p)
            assert tot == {(0, 0, 0): 1}, 'mod %d identity fails' % p
            modp_primes.add(p)
    assert char0_seen
    notexc = set(q for q in primes_of(excluded_by_char0) if q not in modp_primes)
    return excluded_by_char0, notexc

def main():
    lay = [l.rstrip('\n') for l in open(sys.argv[1]) if l.strip()]
    recs = [json.loads(l) for l in open(sys.argv[2]) if l.strip()]
    assert len(lay) == 267
    byidx = {}
    for r in recs:
        assert r['idx'] not in byidx
        byidx[r['idx']] = r
    errors = {}; notexc = {}; Ds = {}
    for i in range(len(lay)):
        if i not in byidx:
            errors[i] = 'missing'; continue
        try:
            Dv, ne = check_record(byidx[i], lay[i], i)
            Ds[i] = Dv
            if ne:
                notexc[i] = sorted(ne)
        except Exception as e:
            errors[i] = repr(e)
    print(json.dumps({'n': len(lay), 'errors': errors, 'not_excluded': notexc,
                      'n_D1': sum(1 for v in Ds.values() if v == 1),
                      'n_forced': sum(1 for v in Ds.values() if v == 'all')}))

if __name__ == '__main__':
    main()
