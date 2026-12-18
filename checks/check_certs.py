#!/usr/bin/env python3
"""Standalone checker of the non-realizability certificates. Plain Python 3 (ints, Fractions).
It does not import anything from src/ and trusts nothing in the certificate file except as data.

Input validation (strict; every failure is reported as "REJECT CODE: detail"):
  * every line is a JSON object without duplicate keys (CERT_JSON_INVALID, JSON_DUPLICATE_KEY) with
    exactly the fields of its kind (RECORD_SCHEMA_INVALID, KIND_INVALID);
  * idx is an integer (not a bool) in 0..266, every layout has exactly one record
    (CERTIFICATE_INDEX_INVALID, CERTIFICATE_DUPLICATE, CERTIFICATE_MISSING);
  * the record's layout string and leave label equal the layout file (CERTIFICATE_LAYOUT_MISMATCH,
    LEAVE_METADATA_MISMATCH);
  * plan steps have exact arity and labels in 0..12 (PLAN_STEP_MALFORMED);
  * polynomials must match the whole-string grammar term (+|-) term ... (POLY_PARSE_ERROR).

For each record it checks:
  (b) the construction plan is valid:
        - "frame a b c d": first step, four distinct labels, no three forming a block
          (FRAME_NOT_FIRST, FRAME_INVALID, FRAME_COLLINEAR);
        - "meet q B1 B2": q not yet placed, B1 != B2 blocks containing q, other points placed
          (PLAN_POINT_REPLACED, MEET_BLOCK_INVALID, PLAN_DEPENDENCY_UNPLACED);
        - "param q B x y v": B = {q,x,y} a block, x,y placed, v in {s,t}, each used at most once
          (PARAM_BLOCK_INVALID, PARAMETER_NAME_INVALID, PARAMETER_REUSED);
        - every label placed exactly once (PLAN_INCOMPLETE);
  (c) recomputes all coordinate vectors from the plan (e1,e2,e3,e4 for the frame;
      meet: (v_x1 X v_y1) X (v_x2 X v_y2); param: v*v_x + v_y), then every block determinant F
      and every non-block determinant N. Nothing is read from the record except the plan;
  (d) kind "forced_collinear": the named triple is a non-block (FORCED_WITNESS_IS_BLOCK) whose
      determinant is identically 0 in Z[s,t] (FORCED_WITNESS_NONZERO);
      kind "lift": block_order lists exactly the blocks whose determinant is not identically 0
        (BLOCK_ORDER_INVALID); each factor phi_i with its non-block triple satisfies N = phi_i * Q_i
        with integer coefficients and phi_i non-constant (FACTOR_WITNESS_IS_BLOCK, FACTOR_NOT_INTEGER,
        FACTOR_CONSTANT, FACTOR_IDENTITY_INVALID); M := product of the phi_i;
        exactly one rational certificate (RATIONAL_CERTIFICATE_MISSING, RATIONAL_CERTIFICATE_DUPLICATE):
            sum_j A_j F_j + B (1 - w M) == 1 exactly over Q (RATIONAL_IDENTITY_INVALID), where
            denominator_lcm is a positive integer EQUAL to the lcm of all cofactor denominators
            (DENOMINATOR_NONPOSITIVE, DENOMINATOR_LCM_MISMATCH);
        modular certificates, one per prime (MODULAR_CERTIFICATE_DUPLICATE), for primes dividing D only
            (MODULAR_CHAR_NOT_PRIME, MODULAR_PRIME_NOT_IN_DENOMINATOR): every cofactor is reduced mod p
            BEFORE multiplying, a denominator divisible by p is an error
            (MODULAR_DENOMINATOR_NOT_INVERTIBLE), and the identity must hold in F_p[s,t,w]
            (MODULAR_IDENTITY_INVALID);
  (e) residual characteristics: the checker DERIVES the set R = {primes dividing D} minus {primes with a
      verified modular certificate}. The record's declared field uncovered_primes must equal R exactly
      (EXCEPTION_NOT_PRIME, EXCEPTION_OUTSIDE_DENOMINATOR, EXCEPTION_ALSO_COVERED,
      PRIME_COVERAGE_INCOMPLETE). The reported not_excluded sets are the derived sets R.
Why the identities exclude characteristics (manuscript, Theorem 5.4): in a realization over a field K
all F_j vanish at the parameter values and every N_k is nonzero, hence every phi_i and M are nonzero.
If char K does not divide D, the natural ring map Z[1/D] -> K applies to the rational identity
(all coefficients have denominators dividing D); substituting w = 1/M gives 0 = 1 in K.
A modular identity applies in characteristic p via F_p -> K.
Release contract: the layout file must contain exactly 267 layouts matching the layout grammar
(LAYOUT_FILE_INVALID, LAYOUT_COUNT_INVALID); a truncated pair of files is rejected, never certified.
Malformed nested data (wrong types inside records, zero or malformed fraction denominators) is rejected with
a code; any structure not anticipated by the explicit checks is rejected as RECORD_SCHEMA_INVALID (fail closed).
Output contract (see checks/validate_outputs.py): exit 0 with exactly one JSON line on stdout listing, for
every layout, its kind and (for lifts) D, the prime divisors of D, the primes with a verified modular
identity and the derived residual set; or exit 2 with only "REJECT CODE: detail" lines. Anything else = crash.
Usage: check_certs.py layouts13_24.txt certs.jsonl
"""
import sys, json, re, itertools, math
from fractions import Fraction

class Reject(Exception):
    pass

V = ("s", "t", "w")
def C(c): return {(0, 0, 0): Fraction(c)} if c else {}
def X(name): e = [0, 0, 0]; e[V.index(name)] = 1; return {tuple(e): Fraction(1)}
def padd(p, q, k=1):
    r = dict(p)
    for m, c in q.items():
        v = r.get(m, 0) + k*c
        if v: r[m] = v
        else: r.pop(m, None)
    return r
def pmul(p, q):
    r = {}
    for (a, b, c), x in p.items():
        for (d, e, f), y in q.items():
            m = (a+d, b+e, c+f); v = r.get(m, 0) + x*y
            if v: r[m] = v
            else: r.pop(m, None)
    return r
def vcross(u, v):
    return (padd(pmul(u[1], v[2]), pmul(u[2], v[1]), -1), padd(pmul(u[2], v[0]), pmul(u[0], v[2]), -1),
            padd(pmul(u[0], v[1]), pmul(u[1], v[0]), -1))
def vdet(u, v, w):
    c = vcross(v, w)
    return padd(padd(pmul(u[0], c[0]), pmul(u[1], c[1])), pmul(u[2], c[2]))

NUM = r"(?:\d+(?:/\d+)?|\(\d+(?:/\d+)?\))"
FAC = r"(?:" + NUM + r"|[stw](?:\^\d+)?)"
TERM = FAC + r"(?:\*" + FAC + r")*"
POLY_RE = re.compile(r"[+-]?" + TERM + r"(?:[+-]" + TERM + r")*")

def pparse(s):
    if not isinstance(s, str): raise Reject(f"POLY_PARSE_ERROR: not a string: {s!r}")
    s = s.replace(" ", "")
    if s == "0": return {}
    if not POLY_RE.fullmatch(s): raise Reject(f"POLY_PARSE_ERROR: {s[:80]!r}")
    p = {}
    for term in re.findall(r"[+-]?[^+-]+", s):
        sg = -1 if term[0] == "-" else 1; term = term.lstrip("+-")
        co = Fraction(1); e = [0, 0, 0]
        for f in term.split("*"):
            if re.fullmatch(NUM, f):
                num, _, den = f.strip("()").partition("/")
                if den and int(den) == 0: raise Reject(f"POLY_PARSE_ERROR: zero denominator in {f!r}")
                co *= Fraction(int(num), int(den) if den else 1)
            else:
                m = re.fullmatch(r"([stw])(\^(\d+))?", f)
                e[V.index(m.group(1))] += int(m.group(3) or 1)
        p = padd(p, {tuple(e): sg*co})
    return p

def pmod(p, q):
    r = {}
    for m, c in p.items():
        if c.denominator % q == 0: raise Reject("MODULAR_DENOMINATOR_NOT_INVERTIBLE")
        v = c.numerator * pow(c.denominator, q-2, q) % q
        if v: r[m] = v
    return r

def is_prime(n): return type(n) is int and n > 1 and all(n % d for d in range(2, math.isqrt(n)+1))
def prime_divisors(n):
    out, d = [], 2
    while d*d <= n:
        if n % d == 0:
            out.append(d)
            while n % d == 0: n //= d
        d += 1
    if n > 1: out.append(n)
    return out

def bad_constant(name): raise Reject(f"CERT_JSON_INVALID: constant {name} is not allowed")
def no_dup_keys(pairs):
    keys = [k for k, _ in pairs]
    if len(keys) != len(set(keys)): raise Reject("JSON_DUPLICATE_KEY: " + ", ".join(sorted({k for k in keys if keys.count(k) > 1})))
    return dict(pairs)

def is_int(x): return type(x) is int
def is_label(x): return is_int(x) and 0 <= x <= 12
def is_triple(b): return isinstance(b, list) and len(b) == 3 and all(is_label(x) for x in b) and len(set(b)) == 3

E4 = [(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 1)]
FIELDS = {"lift": {"layout", "leave", "plan", "kind", "block_order", "factors", "certificates", "uncovered_primes", "idx", "seconds"},
          "forced_collinear": {"layout", "leave", "plan", "kind", "witness", "idx", "seconds"}}

def step_ok(st):
    if not isinstance(st, list) or not st: return False
    if st[0] == "frame": return len(st) == 5 and all(is_label(x) for x in st[1:])
    if st[0] == "meet": return len(st) == 4 and is_label(st[1]) and is_triple(st[2]) and is_triple(st[3])
    if st[0] == "param": return len(st) == 6 and is_label(st[1]) and is_triple(st[2]) and is_label(st[3]) and is_label(st[4]) and isinstance(st[5], str)
    return False

def check_record(rec, layout_line, k):
    """Returns the derived residual set (list of primes). Raises Reject listing all errors found."""
    errs = []
    if not isinstance(rec.get("kind"), str) or rec.get("kind") not in FIELDS: raise Reject(f"KIND_INVALID: record {k} kind {rec.get('kind')!r}")
    if set(rec) != FIELDS[rec["kind"]]: raise Reject(f"RECORD_SCHEMA_INVALID: record {k} fields {sorted(rec)}")
    if not isinstance(rec["leave"], str): raise Reject(f"RECORD_SCHEMA_INVALID: record {k} leave {rec['leave']!r}")
    if not isinstance(rec["layout"], str) or rec["layout"].strip() != layout_line.strip():
        raise Reject(f"CERTIFICATE_LAYOUT_MISMATCH: record {k}")
    typ, rest = layout_line.split(":", 1)
    if rec["leave"] != typ.strip(): errs.append(f"LEAVE_METADATA_MISMATCH: record {k} says {rec['leave']!r}, layout is {typ.strip()}")
    B = [tuple(sorted(map(int, t.split()))) for t in rest.split(",")]
    Bs = set(B)
    if not isinstance(rec["plan"], list) or not all(step_ok(st) for st in rec["plan"]):
        raise Reject(f"PLAN_STEP_MALFORMED: record {k}")
    v = {}; used_params = set()
    for j, st in enumerate(rec["plan"]):
        if st[0] == "frame":
            if j != 0: errs.append(f"FRAME_NOT_FIRST: record {k} step {j}"); continue
            fr = st[1:]
            if len(set(fr)) != 4: errs.append(f"FRAME_INVALID: record {k} labels {fr}"); continue
            if any(tuple(sorted(t)) in Bs for t in itertools.combinations(fr, 3)): errs.append(f"FRAME_COLLINEAR: record {k} frame {fr} contains a block")
            for i, a in enumerate(fr): v[a] = tuple(C(c) for c in E4[i])
            continue
        if j == 0: errs.append(f"FRAME_NOT_FIRST: record {k}")
        q = st[1]
        if q in v: errs.append(f"PLAN_POINT_REPLACED: record {k} step {j} places {q} again"); continue
        if st[0] == "meet":
            b1, b2 = tuple(sorted(st[2])), tuple(sorted(st[3]))
            if b1 == b2 or b1 not in Bs or b2 not in Bs or q not in b1 or q not in b2:
                errs.append(f"MEET_BLOCK_INVALID: record {k} step {st}"); continue
            Ls = []
            for b in (b1, b2):
                x, y = [z for z in b if z != q]
                if x not in v or y not in v: errs.append(f"PLAN_DEPENDENCY_UNPLACED: record {k} step {st}"); break
                Ls.append(vcross(v[x], v[y]))
            else:
                v[q] = vcross(Ls[0], Ls[1])
        else:
            b, x, y, nm = tuple(sorted(st[2])), st[3], st[4], st[5]
            if b not in Bs or set(b) != {q, x, y}: errs.append(f"PARAM_BLOCK_INVALID: record {k} step {st}"); continue
            if nm not in ("s", "t"): errs.append(f"PARAMETER_NAME_INVALID: record {k} step {st}"); continue
            if nm in used_params: errs.append(f"PARAMETER_REUSED: record {k} parameter {nm}"); continue
            if x not in v or y not in v: errs.append(f"PLAN_DEPENDENCY_UNPLACED: record {k} step {st}"); continue
            used_params.add(nm)
            v[q] = tuple(padd(pmul(X(nm), v[x][i]), v[y][i]) for i in range(3))
    if sorted(v) != list(range(13)): errs.append(f"PLAN_INCOMPLETE: record {k} places {sorted(v)}")
    if errs: raise Reject("\n".join(errs))
    F = {b: vdet(*(v[i] for i in b)) for b in B}
    N = {t: vdet(*(v[i] for i in t)) for t in itertools.combinations(range(13), 3) if t not in Bs}
    if rec["kind"] == "forced_collinear":
        if not is_triple(rec["witness"]): raise Reject(f"RECORD_SCHEMA_INVALID: record {k} witness")
        t = tuple(sorted(rec["witness"]))
        if t in Bs: raise Reject(f"FORCED_WITNESS_IS_BLOCK: record {k} witness {t}")
        if N[t] != {}: raise Reject(f"FORCED_WITNESS_NONZERO: record {k} witness {t}")
        return {"idx": rec["idx"], "kind": "forced_collinear", "witness": list(t)}   # excluded in every characteristic
    if not isinstance(rec["block_order"], list) or not all(is_triple(b) for b in rec["block_order"]):
        raise Reject(f"RECORD_SCHEMA_INVALID: record {k} block_order")
    order = [tuple(sorted(b)) for b in rec["block_order"]]
    if sorted(order) != sorted(b for b in B if F[b]): errs.append(f"BLOCK_ORDER_INVALID: record {k}")
    Fl = [F[b] for b in order if b in F]
    M = C(1)
    if not isinstance(rec["factors"], list): raise Reject(f"RECORD_SCHEMA_INVALID: record {k} factors")
    for fac in rec["factors"]:
        if not isinstance(fac, dict) or set(fac) != {"phi", "nonblock", "cofactor"} or not is_triple(fac["nonblock"]):
            raise Reject(f"RECORD_SCHEMA_INVALID: record {k} factor {fac!r}")
        phi = pparse(fac["phi"]); Q = pparse(fac["cofactor"]); t = tuple(sorted(fac["nonblock"]))
        if t in Bs: errs.append(f"FACTOR_WITNESS_IS_BLOCK: record {k} {t}"); continue
        if not phi or all(m == (0, 0, 0) for m in phi): errs.append(f"FACTOR_CONSTANT: record {k}")
        if any(c.denominator != 1 for c in list(phi.values()) + list(Q.values())): errs.append(f"FACTOR_NOT_INTEGER: record {k}")
        if padd(N[t], pmul(phi, Q), -1): errs.append(f"FACTOR_IDENTITY_INVALID: record {k} N{t} != phi*Q")
        M = pmul(M, phi)
    if errs: raise Reject("\n".join(errs))
    gens = Fl + [padd(C(1), pmul(X("w"), M), -1)]
    certs = rec["certificates"]
    if not isinstance(certs, list) or not all(isinstance(c, dict) and "char" in c and "cofactors" in c and type(c["char"]) is int for c in certs):
        raise Reject(f"RECORD_SCHEMA_INVALID: record {k} certificates")
    rational = [c for c in certs if c["char"] == 0 and type(c["char"]) is int]
    if len(rational) == 0: raise Reject(f"RATIONAL_CERTIFICATE_MISSING: record {k}")
    if len(rational) > 1: raise Reject(f"RATIONAL_CERTIFICATE_DUPLICATE: record {k}")
    D = None; covered = set()
    for cert in certs:
        is0 = cert["char"] == 0 and type(cert["char"]) is int
        if set(cert) != ({"char", "cofactors", "denominator_lcm"} if is0 else {"char", "cofactors"}):
            errs.append(f"RECORD_SCHEMA_INVALID: record {k} certificate fields {sorted(cert)}"); continue
        if not isinstance(cert["cofactors"], list): errs.append(f"RECORD_SCHEMA_INVALID: record {k} cofactors"); continue
        H = [pparse(h) for h in cert["cofactors"]]
        if len(H) != len(gens): errs.append(f"COFACTOR_COUNT_INVALID: record {k} char {cert['char']}"); continue
        if is0:
            D = cert["denominator_lcm"]
            if type(D) is not int or D < 1: errs.append(f"DENOMINATOR_NONPOSITIVE: record {k} denominator_lcm={D!r}"); D = None; continue
            true_lcm = 1
            for h in H:
                for c in h.values(): true_lcm = true_lcm * c.denominator // math.gcd(true_lcm, c.denominator)
            if D != true_lcm: errs.append(f"DENOMINATOR_LCM_MISMATCH: record {k} declared {D}, actual {true_lcm}"); D = None; continue
            S = {}
            for h, g in zip(H, gens): S = padd(S, pmul(h, g))
            if padd(S, C(1), -1): errs.append(f"RATIONAL_IDENTITY_INVALID: record {k}")
        else:
            p = cert["char"]
            if not is_prime(p): errs.append(f"MODULAR_CHAR_NOT_PRIME: record {k} char {p!r}"); continue
            if p in covered: errs.append(f"MODULAR_CERTIFICATE_DUPLICATE: record {k} p={p}"); continue
            try: Hp = [pmod(h, p) for h in H]
            except Reject: errs.append(f"MODULAR_DENOMINATOR_NOT_INVERTIBLE: record {k} p={p}: a cofactor denominator is divisible by p"); continue
            S = {}
            for h, g in zip(Hp, gens): S = padd(S, pmul({m: Fraction(c) for m, c in h.items()}, g))
            if pmod(padd(S, C(1), -1), p): errs.append(f"MODULAR_IDENTITY_INVALID: record {k} p={p}"); continue
            covered.add(p)
    if errs: raise Reject("\n".join(errs))
    Dp = set(prime_divisors(D))
    for p in covered - Dp: errs.append(f"MODULAR_PRIME_NOT_IN_DENOMINATOR: record {k} p={p} does not divide D={D}")
    residual = Dp - covered
    unc = rec["uncovered_primes"]
    if not isinstance(unc, list) or not all(is_int(q) for q in unc):
        raise Reject(f"RECORD_SCHEMA_INVALID: record {k} uncovered_primes must be a list of integers, got {unc!r}")
    for q in unc:
        if not is_prime(q): errs.append(f"EXCEPTION_NOT_PRIME: record {k} entry {q!r}")
        elif q not in Dp: errs.append(f"EXCEPTION_OUTSIDE_DENOMINATOR: record {k} prime {q} does not divide D={D}")
        elif q in covered: errs.append(f"EXCEPTION_ALSO_COVERED: record {k} prime {q} has a modular certificate")
    if len(unc) != len(set(unc)): errs.append(f"RECORD_SCHEMA_INVALID: record {k} repeated uncovered entry")
    missing = residual - set(x for x in unc if is_int(x))
    if missing: errs.append(f"PRIME_COVERAGE_INCOMPLETE: record {k} (layout {rec['idx']}) primes {sorted(missing)} divide D but are neither covered nor declared")
    if errs: raise Reject("\n".join(errs))
    return {"idx": rec["idx"], "kind": "lift", "D": D, "D_primes": sorted(Dp), "modular_primes": sorted(covered),
            "residual": sorted(residual)}

LAYOUT_RE = re.compile(r"(C6|2C3|bowtie) :( \d+ \d+ \d+ ,){23} \d+ \d+ \d+")
N_LAYOUTS = 267     # release contract: the checker certifies the complete census, never a subset

def main():
    errors = []; recs = []
    if len(sys.argv) != 3: print("REJECT USAGE_INVALID: check_certs.py layouts13_24.txt certs.jsonl"); return 2
    lay = [l for l in open(sys.argv[1], encoding="utf-8") if l.strip()]
    bad = [n for n, l in enumerate(lay) if not LAYOUT_RE.fullmatch(l.strip())]
    if bad: print(f"REJECT LAYOUT_FILE_INVALID: lines {bad[:10]} do not match the layout grammar"); return 2
    if len(lay) != N_LAYOUTS:
        print(f"REJECT LAYOUT_COUNT_INVALID: {len(lay)} layouts, the release contract requires {N_LAYOUTS}"); return 2
    for n, line in enumerate(open(sys.argv[2], encoding="utf-8")):
        if not line.strip(): continue
        try: recs.append(json.loads(line, object_pairs_hook=no_dup_keys, parse_constant=bad_constant))
        except json.JSONDecodeError as e: errors.append(f"CERT_JSON_INVALID: line {n}: {e}")
        except Reject as e: errors.append(f"{e} (line {n})")
    seen = {}; result = {}
    for k, r in enumerate(recs):
        if not isinstance(r, dict) or "idx" not in r: errors.append(f"RECORD_SCHEMA_INVALID: record {k} has no idx"); continue
        i = r["idx"]
        if not is_int(i) or not 0 <= i < len(lay): errors.append(f"CERTIFICATE_INDEX_INVALID: record {k} idx {i!r}"); continue
        if i in seen: errors.append(f"CERTIFICATE_DUPLICATE: layout {i} has records {seen[i]} and {k}"); continue
        seen[i] = k
        try:
            result[i] = check_record(r, lay[i], k)
        except Reject as e:
            errors.extend(str(e).splitlines())
        except (TypeError, ValueError, KeyError, AttributeError, ZeroDivisionError) as e:
            # fail closed: a structure the explicit checks above did not anticipate is a rejection, never a crash
            errors.append(f"RECORD_SCHEMA_INVALID: record {k} unexpected structure ({type(e).__name__})")
    missing = [i for i in range(len(lay)) if i not in seen]
    if missing: errors.append(f"CERTIFICATE_MISSING: layouts {missing}")
    if errors:
        for e in errors: print("REJECT " + e)
        return 2
    per = [result[i] for i in range(len(lay))]
    print(json.dumps({"checker": "certificates", "layouts": len(lay), "records": len(recs), "per_record": per,
                      "missing": [], "errors": {},
                      "not_excluded": {str(r["idx"]): r["residual"] for r in per if r["kind"] == "lift" and r["residual"]},
                      "ALL_OK": True}))
    return 0

if __name__ == "__main__":
    sys.exit(main())
