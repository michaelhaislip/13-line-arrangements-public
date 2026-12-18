#!/usr/bin/env python3
"""Strict validation of the evidence produced by every verify_all.sh stage. Plain Python 3.

This is the single place where the output contracts are defined. verify_all.sh calls it after each stage
and once more at the end ("final"); checks/negative_controls.py imports it to judge its positive controls.

Output contract shared by all checkers:
  success  = exit 0, stderr empty, stdout exactly ONE line holding ONE JSON object (no duplicate keys, no
             NaN/Infinity), with exactly the documented keys and types;
  rejection = exit 2, stderr empty, stdout only lines "REJECT CODE: detail" (CODE = [A-Z][A-Z0-9_]*).
Anything else is a crash. A validator never searches for a success substring: it parses the complete
result, checks completeness (every record present exactly once, identities and cardinalities) before
consistency (values, invariants), recomputes every summary from the underlying records and compares it
with the reported summary, and cross-checks values between stages and against the input files.

Usage:
  validate_outputs.py stage STAGE RUN_DIR      validate one stage (reads RUN_DIR/<file>.out and .err)
  validate_outputs.py final RUN_DIR CONTROLS LEAN HASHES
        CONTROLS, LEAN, HASHES in {ran, skipped}: completeness of the whole run, then every stage again, then
        cross-stage consistency. Exit 0 = valid; 1 = invalid (one line "INVALID ...: reason").
Stages: counts layouts certs constructions hand manuscript controls lean
"""
import sys, os, re, json, math, itertools
from collections import Counter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
N_LAYOUTS = 267
EXPECTED_N = {"C6": 10442880, "2C3": 9072000, "bowtie": 12096000}         # documented outputs of count_decomp.c
EXPECTED_CLASSES = {"C6": 191, "2C3": 32, "bowtie": 44}
EXPECTED_AUT_HIST = {"1": 208, "2": 47, "3": 10, "6": 2}
EXPECTED_RESIDUAL = {"184": [7], "192": [11]}
EXPECTED_KINDS = {"forced_collinear": 27, "lift": 240}
CONSTRUCTIONS = {"char7": (7, 184), "char7_normal": (7, 184), "char11": (11, 192), "char11_normal": (11, 192)}
LEAN_LINES = ["'char7_ok' does not depend on any axioms", "'char11_ok' does not depend on any axioms",
              "'char7_normal_ok' does not depend on any axioms", "'char11_normal_ok' does not depend on any axioms"]
HAND_CHECKS = [
    "Layout A: every block used in the proof is a block of layout 184",
    "Layout A: (10,11,12), (0,1,7), (0,3,7) are non-blocks",
    "A: P10, P11, P12 as stated (projective equality)",
    "A: det(P10,P11,P12) = +-2",
    "A: P7 = (t+1:1:t) lies on P11P12",
    "A: det(P0,P1,P7) = +-t",
    "A: raw meet P1P7 x P10P11 equals exactly (t+1, -1, t) (coefficient equality)",
    "A: P9 ~ (t+1 : 1 : -t)",
    "A: P3 ~ (t+1 : 1-2t^2 : -t)",
    "A: raw P0P7 x P3P10 equals exactly -(t-1)*(t+1 : 2t+1 : t(2t+1)) (as printed in Prop. 6.1)",
    "A: det(P0,P3,P7) = +-2t(t-1)(t+1)",
    "A: det(P4,P9,P11) = +-2t(3t+2)",
    "A: det(P3,P8,P12) = +-2t(t^2+t+1)",
    "A: 9(t^2+t+1) = (3t)^2+3(3t)+9, which is 7 when 3t = -2 (integers only)",
    "Layout B: every block used in the proof is a block of layout 192",
    "Layout B: (3,6,7) is a non-block",
    "B: P10 ~ (1:1:0) (projective equality)",
    "B: P7 = (t+1:1:1) lies on P0P6",
    "B: det(P3,P6,P7) = +-t",
    "B: P8 ~ (t+1 : 1 : t+1)",
    "B: P9 ~ (t+1 : 0 : 1)",
    "B: P11 ~ (0 : 1 : t+1)",
    "B: P12 ~ ((t+1)(t^2+t+1) : (t+1)^2 : 2t^2+2t+1)",
    "B: P1 ~ ((2t+1)(t^2+t+1) : (t+1)^2 : 2t^2+2t+1)",
    "B: det(P8,P10,P12) = +-t(t^3-t-1)",
    "B: det(P1,P9,P11) = +-(t^2+t+1)(t^2+3t+1)",
    "B: t^3 - 8t - 3 = (t-3)(t^2+3t+1)",
    "B: t^3 - 1 = (t-1)(t^2+t+1)",
    "B: 49(t^2+3t+1) = (7t)^2+21(7t)+49, which is 11 when 7t = -2 (integers only)",
    "A: normalised P8 has no common zero of its coordinates in any field",
    "A: normalised P9 has no common zero of its coordinates in any field",
    "A: normalised P3 has no common zero of its coordinates in any field",
    "A: normalised P4 has no common zero of its coordinates in any field",
    "B: normalised P8 has no common zero of its coordinates in any field",
    "B: normalised P9 has no common zero of its coordinates in any field",
    "B: normalised P11 has no common zero of its coordinates in any field",
    "B: normalised P12 has no common zero of its coordinates in any field",
    "B: normalised P1 has no common zero of its coordinates in any field",
    "A: frame + P7 determine all 13 points by successive intersections",
    "B: frame + P7 determine all 13 points by successive intersections"]
MANUSCRIPT_COMPARISONS = [f"{x}.{y}" for x in "AB" for y in ("blocks", "point_labels", "coordinates", "leave_cycle", "aut_order")] + \
    ["census_row.C6", "census_row.2C3", "census_row.bowtie", "census.proposition_4_1", "certs.table_row_forced",
     "certs.table_row_lift", "certs.lift_and_D1_counts", "certs.prime_range", "certs.parameter_counts", "certs.forced_total"]
# controls stage: the reviewed expectation of every control is checks/control_spec.json (load_spec); the
# evidence rows of a run are judged against that file, never against expectations stored in the rows.
N_NEGATIVE = 89
N_POSITIVE = 5
N_SELF_TESTS = 28
SPEC_FILE = os.path.join(ROOT, "checks", "control_spec.json")
TB = "Traceback (most recent call last)"
STAGE_FILES = {"counts": "1-counts", "layouts": "2-layouts", "certs": "3-certificates", "constructions": "4-constructions",
               "hand": "5-hand-proofs", "manuscript": "5b-manuscript", "controls": "6-controls", "lean": "7-lean"}
REJECT_RE = re.compile(r"REJECT ([A-Z][A-Z0-9_]*): (.*)")

class Invalid(Exception):
    pass

def need(cond, msg):
    if not cond: raise Invalid(msg)

# ------------------------------------------------------------------ strict parsing helpers
def _pairs(pairs):
    keys = [k for k, _ in pairs]
    if len(keys) != len(set(keys)): raise Invalid(f"duplicate JSON key(s) {sorted({k for k in keys if keys.count(k) > 1})}")
    return dict(pairs)
def _const(name): raise Invalid(f"JSON constant {name} not allowed")
def strict_json(text):
    try: return json.loads(text, object_pairs_hook=_pairs, parse_constant=_const)
    except json.JSONDecodeError as e: raise Invalid(f"malformed JSON: {e}")
def single_json(out, err):
    """The complete stdout must be exactly one line holding one JSON object; stderr must be empty."""
    need(err == "", f"stderr is not empty: {err[:120]!r}")
    need(out.endswith("\n") and out.count("\n") == 1, f"stdout must be exactly one line, got {out.count(chr(10))} lines")
    d = strict_json(out)
    need(isinstance(d, dict), "stdout is not a JSON object")
    return d
def keys(d, ks, where):
    need(isinstance(d, dict), f"{where}: not an object")
    need(set(d) == set(ks), f"{where}: keys {sorted(d)} != {sorted(ks)}")
def is_int(x): return type(x) is int
def same(a, b):
    """Equality that also requires identical JSON types at every level (True != 1, 1.0 != 1)."""
    if type(a) is not type(b): return False
    if isinstance(a, dict): return a.keys() == b.keys() and all(same(a[k], b[k]) for k in a)
    if isinstance(a, list): return len(a) == len(b) and all(same(x, y) for x, y in zip(a, b))
    return a == b
def int_list(x): return isinstance(x, list) and all(is_int(v) for v in x)
def is_prime(n):
    if not is_int(n) or n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):      # deterministic for n < 3.3e24
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def layout_file():
    L = [l for l in open(os.path.join(ROOT, "data", "layouts13_24.txt"), encoding="utf-8") if l.strip()]
    need(len(L) == N_LAYOUTS, f"layout file has {len(L)} lines")
    return [l.split(":", 1)[0].strip() for l in L]

def cert_file():
    R = [strict_json(l) for l in open(os.path.join(ROOT, "certificates", "elim_certs.jsonl"), encoding="utf-8") if l.strip()]
    need(len(R) == N_LAYOUTS, f"certificate file has {len(R)} records")
    by = {r["idx"]: r for r in R}
    need(sorted(by) == list(range(N_LAYOUTS)), "certificate file indices are not 0..266")
    return by

# ------------------------------------------------------------------ stage validators: (out, err, ctx) -> parsed
def v_counts(out, err, ctx):
    need(err == "", "stderr is not empty")
    need(re.fullmatch(r"\d+ \d+ \d+\n", out) is not None, f"expected one line with three integers, got {out!r}")
    got = dict(zip(("C6", "2C3", "bowtie"), map(int, out.split())))
    need(got == EXPECTED_N, f"counts {got} differ from the documented {EXPECTED_N}")
    return got

def copies():
    """Labelled copies of each leave graph in K13, computed independently of check_layouts.py."""
    return {"C6": math.comb(13, 6) * math.factorial(6) // 12,       # 6-cycles: 6!/(6*2) per 6-set
            "2C3": math.comb(13, 6) * math.comb(6, 3) // 2,          # two disjoint triangles
            "bowtie": 13 * math.comb(12, 4) * 3}                     # centre, 4 other vertices, pairing

def v_layouts(out, err, ctx):
    d = single_json(out, err)
    keys(d, ["checker", "layouts", "per_layout", "per_type", "aut_histogram", "isomorphic_duplicates", "ALL_OK"], "layouts")
    need(d["checker"] == "layouts" and d["ALL_OK"] is True, "checker/ALL_OK")
    types = layout_file()
    P = d["per_layout"]
    # completeness first: every layout exactly once, in order
    need(isinstance(P, list) and len(P) == N_LAYOUTS, f"per_layout has {len(P) if isinstance(P, list) else '?'} entries")
    for k, r in enumerate(P):
        keys(r, ["idx", "type", "aut"], f"per_layout[{k}]")
        need(r["idx"] == k and is_int(r["idx"]), f"per_layout[{k}] idx {r['idx']!r}")
        need(r["type"] == types[k], f"layout {k}: type {r['type']!r} but the layout file says {types[k]}")
        need(is_int(r["aut"]) and r["aut"] >= 1 and math.factorial(13) % r["aut"] == 0, f"layout {k}: invalid |Aut| {r['aut']!r}")
    need(is_int(d["layouts"]) and d["layouts"] == N_LAYOUTS, "layouts count")
    need(d["isomorphic_duplicates"] == [], "isomorphic duplicates reported")
    # consistency: recompute class counts, masses and histogram from the records
    N = ctx["counts"]; cp = copies()
    keys(d["per_type"], list(EXPECTED_N), "per_type")
    for t in EXPECTED_N:
        pt = d["per_type"][t]; keys(pt, ["layouts", "copies", "N", "mass_from_list", "labelled_count"], f"per_type.{t}")
        mine = [r for r in P if r["type"] == t]
        mass = sum(math.factorial(13) // r["aut"] for r in mine)
        need(len(mine) == EXPECTED_CLASSES[t] == pt["layouts"], f"{t}: {len(mine)} classes, reported {pt['layouts']}")
        need(pt["copies"] == cp[t], f"{t}: copies {pt['copies']} != {cp[t]}")
        need(pt["N"] == N[t], f"{t}: N {pt['N']} != validated count {N[t]}")
        need(mass == cp[t] * N[t], f"{t}: mass recomputed from the automorphism orders {mass} != copies*N {cp[t] * N[t]}")
        need(pt["mass_from_list"] == mass and pt["labelled_count"] == cp[t] * N[t], f"{t}: reported mass fields differ from the recomputed values")
    hist = Counter(str(r["aut"]) for r in P)
    need(d["aut_histogram"] == dict(hist), "reported automorphism histogram differs from the per-layout orders")
    need(dict(hist) == EXPECTED_AUT_HIST, f"automorphism histogram {dict(hist)}")
    if ctx.get("aut_json"):     # the file used by the manuscript stage must agree with this output
        a = strict_json(open(ctx["aut_json"], encoding="utf-8").read())
        need(a == {str(r["idx"]): r["aut"] for r in P}, "aut.json differs from the per-layout automorphism orders")
    return d

def prime_support(D, primes):
    """True iff `primes` is exactly the set of prime divisors of D (checked by division, primes by Miller-Rabin)."""
    if not int_list(primes) or primes != sorted(set(primes)) or not all(is_prime(p) for p in primes): return False
    n = D
    for p in primes:
        if n % p: return False
        while n % p == 0: n //= p
    return n == 1

def v_certs(out, err, ctx):
    d = single_json(out, err)
    keys(d, ["checker", "layouts", "records", "per_record", "missing", "errors", "not_excluded", "ALL_OK"], "certs")
    need(d["checker"] == "certificates" and d["ALL_OK"] is True, "checker/ALL_OK")
    need(d["layouts"] == N_LAYOUTS and d["records"] == N_LAYOUTS and is_int(d["records"]), "layouts/records counts")
    need(d["missing"] == [] and d["errors"] == {}, "missing/errors not empty")
    P = d["per_record"]; F = cert_file()
    need(isinstance(P, list) and len(P) == N_LAYOUTS, "per_record cardinality")
    residual = {}
    for k, r in enumerate(P):
        need(isinstance(r, dict) and r.get("idx") == k and is_int(r.get("idx")), f"per_record[{k}] idx")
        f = F[k]
        need(r.get("kind") == f["kind"], f"record {k}: kind {r.get('kind')!r} but the certificate file says {f['kind']}")
        if r["kind"] == "forced_collinear":
            keys(r, ["idx", "kind", "witness"], f"per_record[{k}]")
            need(r["witness"] == sorted(f["witness"]), f"record {k}: witness differs from the file")
            continue
        need(r["kind"] == "lift", f"record {k}: unknown kind")
        keys(r, ["idx", "kind", "D", "D_primes", "modular_primes", "residual"], f"per_record[{k}]")
        c0 = [c for c in f["certificates"] if c["char"] == 0]
        need(len(c0) == 1 and is_int(r["D"]) and r["D"] >= 1 and r["D"] == c0[0]["denominator_lcm"], f"record {k}: D differs from the file")
        need(prime_support(r["D"], r["D_primes"]), f"record {k}: D_primes is not the prime support of D={r['D']}")
        mods = sorted(c["char"] for c in f["certificates"] if c["char"] != 0)
        need(r["modular_primes"] == mods and set(mods) <= set(r["D_primes"]), f"record {k}: modular primes differ from the file or do not divide D")
        R = sorted(set(r["D_primes"]) - set(mods))
        need(r["residual"] == R, f"record {k}: reported residual {r['residual']} != derived {R}")
        need(sorted(f["uncovered_primes"]) == R, f"record {k}: declared uncovered_primes differ from the derived residual")
        if R: residual[str(k)] = R
    kinds = Counter(r["kind"] for r in P)
    need(dict(kinds) == EXPECTED_KINDS, f"kinds {dict(kinds)}")
    need(residual == EXPECTED_RESIDUAL, f"derived residual {residual} != {EXPECTED_RESIDUAL}")
    need(d["not_excluded"] == residual, "reported not_excluded differs from the residual derived from the records")
    return d

def v_constructions(out, err, ctx):
    d = single_json(out, err)
    keys(d, ["checker", "constructions", "ALL_OK"], "constructions")
    need(d["checker"] == "constructions" and d["ALL_OK"] is True, "checker/ALL_OK")
    keys(d["constructions"], list(CONSTRUCTIONS), "constructions map")
    src = strict_json(open(ctx.get("cons_file") or os.path.join(ROOT, "data", "constructions.json"), encoding="utf-8").read())
    for k, (p, idx) in CONSTRUCTIONS.items():
        r = d["constructions"][k]
        need(same(r, {"p": p, "layout_idx": idx, "n_points": 13, "pairs_distinct": 78, "triples_checked": 286,
                   "zero_determinants": 24, "t_k": {"2": 6, "3": 24}, "OK": True}), f"{k}: {r}")
        need(src[k]["p"] == p and src[k]["layout_idx"] == idx and len(src[k]["points"]) == 13, f"{k}: the input file binding differs")
    return d

def v_hand(out, err, ctx):
    d = single_json(out, err)
    keys(d, ["checker", "checks", "n_checks", "ALL_OK"], "hand")
    need(d["checker"] == "hand_proofs" and d["ALL_OK"] is True, "checker/ALL_OK")
    C = d["checks"]
    need(isinstance(C, list) and len(C) == len(HAND_CHECKS), f"{len(C) if isinstance(C, list) else '?'} checks, expected {len(HAND_CHECKS)}")
    for i, c in enumerate(C):
        keys(c, ["id", "name", "result"], f"check {i + 1}")
        need(same(c, {"id": i + 1, "name": HAND_CHECKS[i], "result": "PASS"}), f"check {i + 1}: {c}")
    need(len({c["name"] for c in C}) == len(C) and same(d["n_checks"], len(C)), "duplicate checks or wrong n_checks")
    return d

def layout_blocks(idx):
    """Blocks of layout `idx` as sorted triples, read from the frozen layout file."""
    L = [l for l in open(os.path.join(ROOT, "data", "layouts13_24.txt"), encoding="utf-8") if l.strip()]
    return sorted(sorted(map(int, t.split())) for t in L[idx].split(":", 1)[1].split(","))

def leave_edges(blocks):
    covered = {(b[i], b[j]) for b in blocks for i, j in ((0, 1), (0, 2), (1, 2))}
    return [[i, j] for i in range(13) for j in range(i + 1, 13) if (i, j) not in covered]

def normalised(v, p):
    """Representative of the projective point v over F_p whose first nonzero coordinate is 1."""
    v = [x % p for x in v]; k = next(i for i in range(3) if v[i]); inv = pow(v[k], p - 2, p)
    return [x * inv % p for x in v]

def manuscript_expectations(ctx):
    """The value every named manuscript comparison must have, derived from the frozen mathematical inputs and
    the validated census and certificate stages, never from the manuscript stage's own output (finding B).
    Each value is also checked for its meaning (shape, cardinality, domain) before it is used."""
    need(ctx.get("layouts") and ctx.get("certs"), "manuscript stage needs the validated layouts and certificates stages")
    lay, cer = ctx["layouts"], ctx["certs"]
    cons = strict_json(open(os.path.join(ROOT, "data", "constructions.json"), encoding="utf-8").read())
    aut = {r["idx"]: r["aut"] for r in lay["per_layout"]}
    E = {}
    for name, idx, key, p in (("A", 184, "char7_normal", 7), ("B", 192, "char11_normal", 11)):
        bl = layout_blocks(idx)
        need(len(bl) == 24 and all(len(b) == 3 and len(set(b)) == 3 and all(0 <= x < 13 for x in b) for b in bl), f"{name}: layout {idx} blocks malformed")
        pairs = [(b[i], b[j]) for b in bl for i, j in ((0, 1), (0, 2), (1, 2))]
        need(len(set(pairs)) == 72, f"{name}: layout {idx} repeats a pair")
        lv = leave_edges(bl)
        deg = Counter(x for e in lv for x in e)
        need(len(lv) == 6 and len(deg) == 6 and set(deg.values()) == {2}, f"{name}: leave of layout {idx} is not a 6-cycle")
        c = cons[key]
        need(same(c["p"], p) and same(c["layout_idx"], idx) and len(c["points"]) == 13, f"{name}: {key} is not bound to layout {idx} over F_{p}")
        pts = [normalised(v, p) for v in c["points"]]
        need(len({tuple(v) for v in pts}) == 13 and all(len(v) == 3 and all(is_int(x) and 0 <= x < p for x in v) for v in pts),
             f"{name}: normalised coordinates are not 13 distinct points of P^2(F_{p})")
        E[f"{name}.blocks"] = bl
        E[f"{name}.point_labels"] = list(range(13))
        E[f"{name}.coordinates"] = pts
        E[f"{name}.leave_cycle"] = lv
        E[f"{name}.aut_order"] = aut[idx]
    for t in EXPECTED_N:
        pt = lay["per_type"][t]
        E[f"census_row.{t}"] = [pt["layouts"], pt["N"], pt["copies"], pt["labelled_count"], pt["mass_from_list"]]
    E["census.proposition_4_1"] = True                # a text-presence predicate: must hold
    types = {r["idx"]: r["type"] for r in lay["per_layout"]}
    cnt = Counter((types[r["idx"]], r["kind"]) for r in cer["per_record"])
    E["certs.table_row_forced"] = [cnt[(t, "forced_collinear")] for t in ("C6", "2C3", "bowtie")]
    E["certs.table_row_lift"] = [cnt[(t, "lift")] for t in ("C6", "2C3", "bowtie")]
    need(sum(E["certs.table_row_forced"]) == EXPECTED_KINDS["forced_collinear"] and sum(E["certs.table_row_lift"]) == EXPECTED_KINDS["lift"], "certificate kinds")
    lifts = [r for r in cer["per_record"] if r["kind"] == "lift"]
    E["certs.lift_and_D1_counts"] = [len(lifts), sum(1 for r in lifts if r["D"] == 1)]
    pr = sorted({q for r in lifts for q in r["modular_primes"]})
    E["certs.prime_range"] = [len(pr), pr[0], pr[-1]]
    npar = Counter(sum(1 for st in r["plan"] if st[0] == "param") for r in cert_file().values())
    need(set(npar) <= {1, 2} and npar[1] + npar[2] == N_LAYOUTS, f"parameter counts of the plans {dict(npar)}")
    E["certs.parameter_counts"] = [npar[2], npar[1]]
    E["certs.forced_total"] = True                    # a text-presence predicate: must hold
    return E

def v_manuscript(out, err, ctx):
    d = single_json(out, err)
    keys(d, ["checker", "comparisons", "n_comparisons", "ALL_OK"], "manuscript")
    need(d["checker"] == "manuscript" and d["ALL_OK"] is True, "checker/ALL_OK")
    C = d["comparisons"]
    need(isinstance(C, list) and all(isinstance(c, dict) for c in C) and [c.get("id") for c in C] == MANUSCRIPT_COMPARISONS
         and same(d["n_comparisons"], len(C)), "the list of named comparisons is incomplete, duplicated or reordered")
    E = manuscript_expectations(ctx)
    for c in C:
        keys(c, ["id", "printed", "computed", "result"], c["id"])
        need(c["result"] == "PASS", f"{c['id']}: result {c['result']!r}")
        # both reported sides must equal the independently derived value, with identical JSON types: agreement
        # of two empty, default, false or copied values is not enough
        need(same(c["computed"], E[c["id"]]), f"{c['id']}: computed {c['computed']!r} but the inputs give {E[c['id']]!r}")
        need(same(c["printed"], E[c["id"]]), f"{c['id']}: printed {c['printed']!r} but the inputs give {E[c['id']]!r}")
    return d

CODE_RE = re.compile(r"[A-Z][A-Z0-9_]*")
def load_spec(path=SPEC_FILE):
    """The reviewed expectation of every control (finding A). Structural checks only; the content is reviewed."""
    S = strict_json(open(path, encoding="utf-8").read())
    keys(S, ["spec", "version", "note", "negative", "positive", "self_test"], "control spec")
    N, P, T = S["negative"], S["positive"], S["self_test"]
    need(isinstance(N, list) and [c.get("id") for c in N] == list(range(1, N_NEGATIVE + 1)), f"spec: negative ids are not exactly 1..{N_NEGATIVE}")
    for c in N:
        keys(c, ["id", "name", "argv", "codes", "target"], f"spec negative {c['id']}")
        need(is_int(c["id"]) and isinstance(c["name"], str) and c["name"].strip(), f"spec negative {c['id']}: name")
        need(isinstance(c["argv"], list) and c["argv"] and all(isinstance(x, str) and x.strip() and "/" not in x and "\\" not in x for x in c["argv"]),
             f"spec negative {c['id']}: argv must be non-blank base names")
        need(isinstance(c["target"], str) and c["target"].strip(), f"spec negative {c['id']}: blank target")
        re.compile(c["target"])
        need(isinstance(c["codes"], list) and c["codes"], f"spec negative {c['id']}: no expected code")
        for e in c["codes"]:
            keys(e, ["code", "detail_patterns"], f"spec negative {c['id']} code")
            need(isinstance(e["code"], str) and CODE_RE.fullmatch(e["code"]), f"spec negative {c['id']}: code {e['code']!r}")
            need(isinstance(e["detail_patterns"], list) and all(isinstance(x, str) and x.strip() for x in e["detail_patterns"]), f"spec negative {c['id']}: details")
            for x in e["detail_patterns"]: re.compile(x)
        need(len({e["code"] for e in c["codes"]}) == len(c["codes"]), f"spec negative {c['id']}: repeated code")
    need(len({c["name"] for c in N}) == N_NEGATIVE and len({tuple(c["argv"]) for c in N}) == N_NEGATIVE, "spec: negative names or argv not unique")
    need(isinstance(P, list) and len(P) == N_POSITIVE, "spec: positive count")
    for c in P:
        keys(c, ["name", "stage", "argv"], "spec positive")
        need(c["stage"] in ("certs", "layouts", "constructions", "hand"), f"spec positive {c['name']}: stage {c['stage']!r}")
    need(len({c["name"] for c in P}) == N_POSITIVE, "spec: positive names not unique")
    need(isinstance(T, list) and len(T) == N_SELF_TESTS, "spec: self-test count")
    for c in T:
        keys(c, ["name", "classification_prefix"], "spec self-test")
        need(isinstance(c["classification_prefix"], str) and c["classification_prefix"].strip() and c["classification_prefix"] != "OK",
             f"spec self-test {c['name']}: classification")
    need(len({c["name"] for c in T}) == N_SELF_TESTS, "spec: self-test names not unique")
    return S

def judge_control(spec, argv, exit_code, lines, stderr, changed_paths):
    """THE rejection contract, used unchanged by the live harness and by the archived-evidence validator.
    `spec` is the reviewed entry of checks/control_spec.json for this control; everything else is evidence.
    Returns (passed, classification)."""
    if not spec.get("codes"): return False, "NO_EXPECTED_CODE"
    if not (isinstance(spec.get("target"), str) and spec["target"].strip()): return False, "SPEC_INVALID"
    if argv != spec["argv"]: return False, "ARGV_MISMATCH"
    if not isinstance(lines, list) or not all(isinstance(l, str) for l in lines) or not isinstance(stderr, str):
        return False, "MALFORMED_OUTPUT"
    if any(TB in l for l in lines) or TB in stderr: return False, "CRASH (traceback)"
    if exit_code == 0 and is_int(exit_code): return False, "ACCEPTED"
    if not (is_int(exit_code) and exit_code == 2): return False, f"CRASH (exit {exit_code})"
    if stderr != "": return False, "STDERR_NOT_EMPTY"
    if not lines or not all(REJECT_RE.fullmatch(l) for l in lines): return False, "MALFORMED_OUTPUT"
    parsed = [REJECT_RE.fullmatch(l).groups() for l in lines]
    seen = {c for c, _ in parsed}
    for e in spec["codes"]:
        if e["code"] not in seen: return False, "WRONG_REASON missing " + e["code"]
        for pat in e["detail_patterns"]:
            if not any(c == e["code"] and re.search(pat, dt) for c, dt in parsed): return False, f"DETAIL_NOT_BOUND {e['code']} {pat!r}"
    extra = seen - {e["code"] for e in spec["codes"]}
    if extra: return False, "UNEXPECTED_CODE " + ",".join(sorted(extra))
    if not isinstance(changed_paths, list) or not changed_paths: return False, "MUTATION_NOOP"
    if not all(isinstance(q, str) and q.strip() for q in changed_paths): return False, "MUTATION_PATH_INVALID"
    if not all(re.fullmatch(spec["target"], q) for q in changed_paths): return False, "MUTATION_OUTSIDE_TARGET"
    return True, "OK"

def judge_positive_output(exit_code, out, err, stage, ctx):
    """Acceptance contract: exit 0 and the COMPLETE structured result accepted by the stage validator."""
    if not isinstance(out, str) or not isinstance(err, str): return False, "MALFORMED_OUTPUT"
    if TB in out or TB in err: return False, "CRASH (traceback)"
    if not (is_int(exit_code) and exit_code == 0): return False, f"NOT_ACCEPTED (exit {exit_code})"
    try: STAGES[stage](out, err, ctx)
    except Exception as e: return False, f"INVALID_RESULT {type(e).__name__}: {e}"[:300]
    return True, "OK"

def judge_positive_row(spec, argv, stage, exit_code, out, err, ctx):
    """A positive control bound to its reviewed checker invocation and validator stage."""
    if argv != spec["argv"]: return False, "ARGV_MISMATCH"
    if stage != spec["stage"]: return False, "STAGE_MISMATCH"
    return judge_positive_output(exit_code, out, err, spec["stage"], ctx)

def v_controls(out, err, ctx):
    d = single_json(out, err)
    S = load_spec()
    path = ctx["controls_log"]
    need(os.path.isfile(path), "per-test log missing")
    rows = [strict_json(l) for l in open(path, encoding="utf-8").read().splitlines()]
    need(rows and all(isinstance(r, dict) for r in rows), "a per-test row is not an object")
    need([r.get("type") for r in rows] == ["negative"] * N_NEGATIVE + ["positive"] * N_POSITIVE + ["self_test"] * N_SELF_TESTS + ["summary"],
         "per-test log must hold exactly the negative, positive and self-test rows of the spec, in order, then one summary")
    neg, pos, st = rows[:N_NEGATIVE], rows[N_NEGATIVE:N_NEGATIVE + N_POSITIVE], rows[N_NEGATIVE + N_POSITIVE:-1]
    neg_ok = []
    for r, s in zip(neg, S["negative"]):        # row k is bound to spec entry k: id, name, argv, codes, target
        where = f"negative row {s['id']}"
        keys(r, ["type", "id", "control", "argv", "expected", "exit_code", "stderr", "reject_lines", "observed_codes",
                 "changed_paths", "expected_paths", "classification", "passed"], where)
        need(same(r["id"], s["id"]) and r["control"] == s["name"], f"{where}: id/name {r['id']!r} {r['control']!r} differ from the spec")
        need(same(r["expected"], s["codes"]) and r["expected_paths"] == s["target"], f"{where}: recorded expectation differs from the spec")
        ok, cls = judge_control(s, r["argv"], r["exit_code"], r["reject_lines"], r["stderr"], r["changed_paths"])
        codes = sorted({REJECT_RE.fullmatch(l).group(1) for l in r["reject_lines"] if isinstance(l, str) and REJECT_RE.fullmatch(l)}) if isinstance(r["reject_lines"], list) else None
        need(same(r["observed_codes"], codes), f"{where}: observed_codes do not match the REJECT lines")
        need(r["classification"] == cls and r["passed"] is ok, f"{where}: recorded verdict {r['classification']!r}/{r['passed']!r} but the evidence gives {cls!r}/{ok!r}")
        neg_ok.append(ok)
    pos_ok = []
    pctx = {"layouts": {"counts": dict(EXPECTED_N)}, "constructions": {}, "certs": {}, "hand": {}}
    for r, s in zip(pos, S["positive"]):
        where = f"positive {s['name']!r}"
        keys(r, ["type", "name", "argv", "exit_code", "stdout", "stderr", "validated_as", "classification", "passed"], where)
        need(r["name"] == s["name"], f"{where}: row name {r['name']!r}")
        ok, cls = judge_positive_row(s, r["argv"], r["validated_as"], r["exit_code"], r["stdout"], r["stderr"], pctx[s["stage"]])
        need(r["classification"] == cls and r["passed"] is ok, f"{where}: recorded verdict {r['classification']!r} but the evidence gives {cls!r}")
        pos_ok.append(ok)
    st_ok = []
    for r, s in zip(st, S["self_test"]):
        where = f"self-test {s['name']!r}"
        keys(r, ["type", "name", "classification", "harness_flagged_failure"], where)
        need(r["name"] == s["name"], f"{where}: row name {r['name']!r}")
        good = isinstance(r["classification"], str) and r["classification"].startswith(s["classification_prefix"])
        need(r["harness_flagged_failure"] is good, f"{where}: classification {r['classification']!r} vs required {s['classification_prefix']!r}")
        st_ok.append(good)
    derived = {"type": "summary", "n_negative": len(neg), "n_positive": len(pos), "n_self_tests": len(st),
               "ALL_REJECTED_FOR_STATED_REASON": all(neg_ok), "ALL_POSITIVES_ACCEPTED": all(pos_ok),
               "HARNESS_SELF_TESTS_OK": all(st_ok), "ALL_OK": all(neg_ok) and all(pos_ok) and all(st_ok)}
    need(same(rows[-1], derived), f"summary row {rows[-1]} differs from the summary derived from the records {derived}")
    need(same(d, derived), "stdout summary differs from the derived summary")
    need(derived["ALL_OK"] is True, "some control failed")
    return d

def v_lean(out, err, ctx):
    need(err == "", "stderr is not empty")
    need(out.splitlines() == LEAN_LINES and out.endswith("\n"), f"Lean output is not exactly the four axiom-free reports: {out[:200]!r}")
    return True

STAGES = {"counts": v_counts, "layouts": v_layouts, "certs": v_certs, "constructions": v_constructions,
          "hand": v_hand, "manuscript": v_manuscript, "controls": v_controls, "lean": v_lean}
ORDER = ["counts", "layouts", "certs", "constructions", "hand", "manuscript", "controls", "lean"]

def read(run, stage):
    base = os.path.join(run, STAGE_FILES[stage])
    for ext in (".out", ".err"): need(os.path.isfile(base + ext), f"{STAGE_FILES[stage]}{ext} missing")
    return open(base + ".out", encoding="utf-8").read(), open(base + ".err", encoding="utf-8").read()

def context(run, upto):
    """Validated results of the earlier stages that a later validator cross-checks against."""
    ctx = {"aut_json": os.path.join(run, "aut.json"), "controls_log": os.path.join(run, "controls_per_test.jsonl")}
    for s, key in (("counts", "counts"), ("layouts", "layouts"), ("certs", "certs")):
        if ORDER.index(s) < ORDER.index(upto):
            ctx[key] = STAGES[s](*read(run, s), ctx)
    return ctx

def main():
    try:
        if len(sys.argv) == 4 and sys.argv[1] == "stage":
            stage, run = sys.argv[2], sys.argv[3]
            need(stage in STAGES, f"unknown stage {stage}")
            STAGES[stage](*read(run, stage), context(run, stage))
            print(f"VALID {stage}"); return 0
        if len(sys.argv) == 6 and sys.argv[1] == "final":
            run, controls, lean, hashes = sys.argv[2:6]
            need(all(x in ("ran", "skipped") for x in (controls, lean, hashes)), "usage")
            stages = [s for s in ORDER if not (s == "controls" and controls == "skipped") and not (s == "lean" and lean == "skipped")]
            # completeness first: every artifact of every required stage must exist
            hf = ["0-hashes.out", "0-hashes.err", "8-hashes-after.out", "8-hashes-after.err"] if hashes == "ran" else []
            required = [STAGE_FILES[s] + e for s in stages for e in (".out", ".err")] + hf + ["aut.json", "Constructions.regenerated.lean"]
            if controls == "ran": required.append("controls_per_test.jsonl")
            missing = [f for f in required if not os.path.isfile(os.path.join(run, f))]
            need(not missing, f"missing artifacts {missing}")
            for f in hf:
                need(os.path.getsize(os.path.join(run, f)) == 0, f"{f} is not empty")
            need(open(os.path.join(run, "Constructions.regenerated.lean"), "rb").read() ==
                 open(os.path.join(ROOT, "lean", "Constructions.lean"), "rb").read(), "regenerated Lean file differs")
            for s in stages: STAGES[s](*read(run, s), context(run, s))
            print("VALID final: " + " ".join(stages)); return 0
        raise Invalid("usage: validate_outputs.py stage STAGE RUN_DIR | final RUN_DIR CONTROLS LEAN HASHES")
    except Invalid as e:
        print(f"INVALID {' '.join(sys.argv[1:3])}: {e}"); return 1
    except Exception as e:      # any unexpected problem is an invalid result, never success
        print(f"INVALID {' '.join(sys.argv[1:3])}: {type(e).__name__}: {e}"); return 1

if __name__ == "__main__":
    sys.exit(main())
