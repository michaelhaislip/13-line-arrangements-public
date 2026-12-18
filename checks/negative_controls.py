#!/usr/bin/env python3
"""Negative and positive controls for every checker, and self-tests of this harness. Plain Python 3.

Each NEGATIVE control mutates one feature of a valid input in a temporary directory, runs one checker as a
subprocess and passes only if ALL of the following hold (judge_negative):
  * the checker exists (else MISSING) and finished in time (else TIMEOUT);
  * no traceback marker on stdout or stderr, and exit status exactly 2 (else CRASH / ACCEPTED);
  * stderr is empty (else STDERR_NOT_EMPTY) and every stdout line is "REJECT CODE: detail" (else MALFORMED_OUTPUT);
  * the SET of reason codes equals the expected set exactly, compared as whole tokens (else WRONG_REASON /
    UNEXPECTED_CODE), and every required detail occurs in a line carrying its own code (else DETAIL_NOT_BOUND);
  * the harness itself computed which parts of the input changed (JSON paths, line numbers or argv positions,
    compared with the unmodified invocation) and every changed path lies in the control's declared target
    (else MUTATION_NOOP / MUTATION_PATH_INVALID / MUTATION_OUTSIDE_TARGET).
rc5: every expectation (name, checker argv, reason codes, required details as regular expressions, mutation target)
comes from the reviewed file checks/control_spec.json, never from the builder or the evidence; a builder whose
codes or name disagree with the spec fails as SPEC_MISMATCH. The judgment itself is
validate_outputs.judge_control, which the archived-evidence validator applies unchanged to the stored rows.
Each POSITIVE control requires exit 0 and a complete structured result accepted by the same validator that
verify_all.sh uses (checks/validate_outputs.py): all records present once, recomputed summaries, coverage.
HARNESS SELF-TESTS feed both judges deliberately bad behaviour or inadequate evidence (including the
counterexamples of the rc3 re-audit); each must be flagged with its stated classification.
Controls 1-40 follow the original control list; 41-74 were added in rc3 and 75-89 in rc4; self-tests 23-28 in rc5.
Usage (from the package root): python3 -I checks/negative_controls.py [PER_TEST_LOG.jsonl]
The per-test log has one JSON row per control and self-test with the complete evidence used for the verdict,
then a summary row. Stdout is exactly that summary row; failures are described on stderr.
Exit status 0 only if every negative control, positive control and self-test passes.
"""
import json, os, re, subprocess, sys, tempfile, random, itertools, copy, shutil, difflib, importlib.util
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LAY = os.path.join(ROOT, "data", "layouts13_24.txt")
CERT = os.path.join(ROOT, "certificates", "elim_certs.jsonl")
CONS = os.path.join(ROOT, "data", "constructions.json")
TEX = os.path.join(ROOT, "manuscript", "main.tex")
COUNTS = ["10442880", "9072000", "12096000"]
CC = os.path.join(ROOT, "checks", "check_certs.py")
CL = os.path.join(ROOT, "checks", "check_layouts.py")
CK = os.path.join(ROOT, "checks", "check_constructions.py")
HP = os.path.join(ROOT, "checks", "check_hand_proofs.py")
MC = os.path.join(ROOT, "checks", "check_manuscript_consistency.py")
TIMEOUT = 900
random.seed(20261217)

def run(args, timeout=TIMEOUT, flags=("-I",)):
    """Run a checker. Returns the raw facts; judging is done separately."""
    if not os.path.exists(args[0]): return {"status": "MISSING", "rc": None, "out": "", "err": ""}
    try:
        p = subprocess.run([sys.executable, *flags] + args, capture_output=True, text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return {"status": "TIMEOUT", "rc": None, "out": "", "err": ""}
    return {"status": "RAN", "rc": p.returncode, "out": p.stdout, "err": p.stderr}

REJECT_RE = re.compile(r"REJECT ([A-Z][A-Z0-9_]*): (.*)")
TB = "Traceback (most recent call last)"

def parse_expected(codes):
    """["CODE", "detail", "CODE2"] -> [{"code": "CODE", "details": ["detail"]}, {"code": "CODE2", "details": []}]."""
    out = []
    for c in codes:
        if re.fullmatch(r"[A-Z][A-Z0-9_]*", c): out.append({"code": c, "details": []})
        else: out[-1]["details"].append(c)
    return out

VO = None
def validator():
    global VO
    if VO is None:
        spec = importlib.util.spec_from_file_location("validate_outputs", os.path.join(ROOT, "checks", "validate_outputs.py"))
        VO = importlib.util.module_from_spec(spec); spec.loader.exec_module(VO)
    return VO

def judge_negative(r, spec, argv, changed_paths):
    """Live judgment of a rejection: the run facts, then the single contract validate_outputs.judge_control,
    which the archived-evidence validator applies unchanged to the stored row. Returns (passed, classification)."""
    if r["status"] in ("MISSING", "TIMEOUT"): return False, r["status"]
    return validator().judge_control(spec, argv, r["rc"], r["out"].splitlines(), r["err"], changed_paths)

def judge_positive(r, spec, argv, stage, ctx):
    """Live judgment of an acceptance, bound to the reviewed invocation and validator stage of the spec."""
    if r["status"] in ("MISSING", "TIMEOUT"): return False, r["status"]
    return validator().judge_positive_row(spec, argv, stage, r["rc"], r["out"], r["err"], ctx)

# ------------------------------------------------- what did a mutation actually change?
def jdiff(a, b, path):
    if type(a) != type(b): return [path]
    if isinstance(a, dict):
        return [q for k in sorted(set(a) | set(b), key=str) for q in
                ([f"{path}.{k}"] if (k in a) != (k in b) else jdiff(a[k], b[k], f"{path}.{k}"))]
    if isinstance(a, list):
        out = [q for i in range(min(len(a), len(b))) for q in jdiff(a[i], b[i], f"{path}[{i}]")]
        return out + [f"{path}[{i}]" for i in range(min(len(a), len(b)), max(len(a), len(b)))]
    return [] if a == b else [path]

def line_diff(orig, new, tag, as_json):
    A, B = open(orig, encoding="utf-8").read().splitlines(), open(new, encoding="utf-8").read().splitlines()
    out = []
    for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, A, B, autojunk=False).get_opcodes():
        if op == "equal": continue
        if op == "replace" and i2 - i1 == j2 - j1:
            for i, j in zip(range(i1, i2), range(j1, j2)):
                try:
                    if not as_json: raise ValueError
                    pa, pb = json.loads(A[i]), json.loads(B[j]); d = jdiff(pa, pb, f"{tag}:rec[{i}]")
                    out += d or [f"{tag}:rec[{i}]:text"]
                except ValueError: out.append(f"{tag}:line[{i}]")
        else:
            out += [f"{tag}:delete[{i}]" for i in range(i1, i2)] + [f"{tag}:insert@{i1}" for _ in range(j1, j2)]
    return out

ORIG = {".jsonl": (CERT, "cert", True), ".txt": (LAY, "layouts", False), ".tex": (TEX, "tex", False), ".py": (HP, "script", False)}
def changed_paths(args, base):
    """Paths of the inputs that differ from the unmodified invocation `base` of the same checker."""
    out = []
    if len(args) != len(base): out.append(f"argv:len {len(base)}->{len(args)}")
    for k, (a, b) in enumerate(zip(args, base)):
        if a == b: continue
        ext = os.path.splitext(a)[1]
        if os.path.isfile(a) and ext == ".json":
            out += jdiff(json.load(open(CONS, encoding="utf-8")), json.load(open(a, encoding="utf-8")), "cons")
        elif os.path.isfile(a) and ext in ORIG and os.path.isfile(b):
            o, tag, js = ORIG[ext]; out += line_diff(b if ext != ".py" else o, a, tag, js)
        else: out.append(f"argv[{k}]")
    return out

# ---------------------------------------------------------------- helpers to build mutations
def certs(): return [json.loads(l) for l in open(CERT, encoding="utf-8")]
def layouts(): return [l for l in open(LAY, encoding="utf-8") if l.strip()]
def cons(): return json.load(open(CONS, encoding="utf-8"))
def wj(path, recs): open(path, "w", encoding="utf-8", newline="\n").write("\n".join(json.dumps(r) for r in recs) + "\n")
def differs(path, orig): return open(path, "rb").read() != open(orig, "rb").read()
def blocks_of(line): return set(tuple(sorted(map(int, t.split()))) for t in line.split(":")[1].split(","))

NEG = []   # (id, name, builder) ; builder(d) -> (args, codes, mutated)
def neg(i, name):
    def deco(f): NEG.append((i, name, f)); return f
    return deco

R0 = certs()
LIFT = [i for i, r in enumerate(R0) if r["kind"] == "lift"]
FC = [i for i, r in enumerate(R0) if r["kind"] == "forced_collinear"]

def cert_mut(d, tag, fn):
    R = certs(); fn(R); f = os.path.join(d, tag + ".jsonl"); wj(f, R); return f, differs(f, CERT)

@neg(1, "corrupted cofactor (extra term) in a rational certificate")
def _(d):
    j = random.Random(1).choice(LIFT)
    def m(R):
        h = R[j]["certificates"][0]["cofactors"]; k = max(range(len(h)), key=lambda x: len(h[x])); h[k] += "+1*t"
    f, ch = cert_mut(d, "n1", m); return [CC, LAY, f], ["RATIONAL_IDENTITY_INVALID"], ch

@neg(2, "missing certificate record")
def _(d):
    f = os.path.join(d, "n2.jsonl"); wj(f, certs()[:-1]); return [CC, LAY, f], ["CERTIFICATE_MISSING", "[266]"], differs(f, CERT)

@neg(3, "duplicated certificate record")
def _(d):
    R = certs(); f = os.path.join(d, "n3.jsonl"); wj(f, R + [R[0]]); return [CC, LAY, f], ["CERTIFICATE_DUPLICATE"], differs(f, CERT)

@neg(4, "mod-p certificate relabelled to a different characteristic")
def _(d):
    def m(R):
        j = next(i for i in LIFT if any(c["char"] == 3 for c in R[i]["certificates"]))
        for c in R[j]["certificates"]:
            if c["char"] == 3: c["char"] = 5; break
    f, ch = cert_mut(d, "n4", m); return [CC, LAY, f], ["MODULAR_IDENTITY_INVALID"], ch

@neg(5, "mod-p certificate removed (prime left uncovered silently)")
def _(d):
    def m(R):
        j = next(i for i in LIFT if any(c["char"] != 0 for c in R[i]["certificates"]))
        R[j]["certificates"] = [c for c in R[j]["certificates"] if c["char"] == 0]
    f, ch = cert_mut(d, "n5", m); return [CC, LAY, f], ["PRIME_COVERAGE_INCOMPLETE"], ch

@neg(6, "claims char 7 excluded for the realizable layout 184")
def _(d):
    f, ch = cert_mut(d, "n6", lambda R: R[184].__setitem__("uncovered_primes", []))
    return [CC, LAY, f], ["PRIME_COVERAGE_INCOMPLETE", "layout 184) primes [7]"], ch

@neg(7, "understated denominator lcm")
def _(d):
    def m(R):
        j = random.Random(7).choice([i for i in LIFT if R[i]["certificates"][0]["denominator_lcm"] > 1])
        R[j]["certificates"][0]["denominator_lcm"] = 1
    f, ch = cert_mut(d, "n7", m); return [CC, LAY, f], ["DENOMINATOR_LCM_MISMATCH"], ch

@neg(8, "frame containing a block (three collinear frame points)")
def _(d):
    def m(R):
        j = random.Random(8).choice(LIFT); B = sorted(blocks_of(R[j]["layout"]))
        fr = list(B[0]); fr.append(next(x for x in range(13) if x not in B[0])); R[j]["plan"][0] = ["frame"] + fr
    f, ch = cert_mut(d, "n8", m); return [CC, LAY, f], ["FRAME_COLLINEAR", "PLAN_DEPENDENCY_UNPLACED", "PLAN_INCOMPLETE", "PLAN_POINT_REPLACED"], ch

@neg(9, "plan step using a not-yet-placed point")
def _(d):
    def m(R):
        j = random.Random(9).choice(LIFT); st = R[j]["plan"]; st.insert(1, st.pop(len(st) - 1))
    f, ch = cert_mut(d, "n9", m); return [CC, LAY, f], ["PLAN_DEPENDENCY_UNPLACED", "PLAN_INCOMPLETE"], ch

@neg(10, "broken factor identity N_k = phi * Q")
def _(d):
    def m(R):
        j = next(i for i in LIFT if R[i]["factors"]); R[j]["factors"][0]["cofactor"] += "+1"
    f, ch = cert_mut(d, "n10", m); return [CC, LAY, f], ["FACTOR_IDENTITY_INVALID"], ch

@neg(11, "forced-collinear witness that is actually a block")
def _(d):
    def m(R):
        j = FC[0]; R[j]["witness"] = list(sorted(blocks_of(R[j]["layout"]))[0])
    f, ch = cert_mut(d, "n11", m); return [CC, LAY, f], ["FORCED_WITNESS_IS_BLOCK"], ch

@neg(12, "certificate attached to the wrong layout")
def _(d):
    def m(R):
        j = random.Random(12).choice(LIFT); R[j]["layout"] = R[(j + 1) % len(R)]["layout"]
    f, ch = cert_mut(d, "n12", m); return [CC, LAY, f], ["CERTIFICATE_LAYOUT_MISMATCH"], ch

def lay_mut(d, tag, lines):
    f = os.path.join(d, tag + ".txt"); open(f, "w", encoding="utf-8", newline="\n").write("".join(lines)); return f, differs(f, LAY)

@neg(13, "layout list with one layout missing")
def _(d):
    f, ch = lay_mut(d, "n13", layouts()[:-1]); return [CL, f] + COUNTS, ["MASS_MISMATCH_BOWTIE", "43 classes"], ch

@neg(14, "layout list with a duplicated layout")
def _(d):
    L = layouts(); f, ch = lay_mut(d, "n14", L + [L[5]]); return [CL, f] + COUNTS, ["LAYOUT_DUPLICATE", "MASS_MISMATCH_2C3"], ch

@neg(15, "isomorphic (relabelled) duplicate replacing another layout")
def _(d):
    L = layouts(); rnd = random.Random(15)
    typ, rest = L[10].split(":", 1); perm = list(range(13)); rnd.shuffle(perm)
    bl = sorted(tuple(sorted(perm[int(x)] for x in t.split())) for t in rest.split(","))
    j = next(k for k in range(len(L)) if k != 10 and L[k].split(":")[0] == L[10].split(":")[0])
    L[j] = typ + ": " + " , ".join(" ".join(map(str, b)) for b in bl) + "\n"
    f, ch = lay_mut(d, "n15", L); return [CL, f] + COUNTS, ["LAYOUT_ISOMORPHIC_DUPLICATE", "MASS_MISMATCH_2C3"], ch

@neg(16, "wrong labelled count for C6")
def _(d): return [CL, LAY, str(int(COUNTS[0]) + 1), COUNTS[1], COUNTS[2]], ["MASS_MISMATCH_C6"], True

@neg(17, "wrong leave-type label")
def _(d):
    L = layouts(); L[0] = "C6 :" + L[0].split(":", 1)[1]; f, ch = lay_mut(d, "n17", L)
    return [CL, f] + COUNTS, ["LEAVE_TYPE_MISMATCH"], ch

def con_mut(d, tag, fn):
    C = cons(); fn(C); f = os.path.join(d, tag + ".json")
    open(f, "w", encoding="utf-8", newline="\n").write(json.dumps(C)); return f, (C != cons())

@neg(18, "perturbed point in the characteristic-7 construction")
def _(d):
    f, ch = con_mut(d, "n18", lambda C: C["char7"]["points"].__setitem__(5, [6, 3, 1]))
    return [CK, LAY, f], ["CONSTRUCTION_INCIDENCE_MISMATCH", "CONSTRUCTION_MULTIPLICITY_MISMATCH"], ch

@neg(19, "characteristic-11 points read modulo 13")
def _(d):
    f, ch = con_mut(d, "n19", lambda C: C["char11"].__setitem__("p", 13)); return [CK, LAY, f], ["CONSTRUCTION_PRIME_MISMATCH"], ch

@neg(20, "two coincident points")
def _(d):
    f, ch = con_mut(d, "n20", lambda C: C["char7"]["points"].__setitem__(12, list(C["char7"]["points"][11])))
    return [CK, LAY, f], ["POINTS_PROPORTIONAL"], ch

@neg(21, "construction attributed to the wrong layout")
def _(d):
    f, ch = con_mut(d, "n21", lambda C: C["char7"].__setitem__("layout_idx", 183)); return [CK, LAY, f], ["CONSTRUCTION_LAYOUT_MISMATCH"], ch

@neg(22, "point that is the zero vector mod p")
def _(d):
    f, ch = con_mut(d, "n22", lambda C: C["char7"]["points"].__setitem__(3, [0, 7, 0])); return [CK, LAY, f], ["POINT_ZERO_MOD_P"], ch

@neg(23, "malformed JSON line in the certificate file")
def _(d):
    R = certs(); f = os.path.join(d, "n23.jsonl")
    open(f, "w", encoding="utf-8", newline="\n").write("\n".join(json.dumps(r) for r in R[:100]) + "\n{this is not json\n" + "\n".join(json.dumps(r) for r in R[100:]) + "\n")
    return [CC, LAY, f], ["CERT_JSON_INVALID"], differs(f, CERT)

@neg(24, "same parameter used for two different points")
def _(d):
    def m(R):
        j = next(i for i in LIFT if sum(1 for s in R[i]["plan"] if s[0] == "param") == 2)
        for s in R[j]["plan"]:
            if s[0] == "param": s[5] = "t"
    f, ch = cert_mut(d, "n24", m); return [CC, LAY, f], ["PARAMETER_REUSED", "PLAN_DEPENDENCY_UNPLACED", "PLAN_INCOMPLETE"], ch

@neg(25, "plan that never places one point")
def _(d):
    def m(R):
        j = random.Random(25).choice(LIFT); R[j]["plan"] = R[j]["plan"][:-1]
    f, ch = cert_mut(d, "n25", m); return [CC, LAY, f], ["PLAN_INCOMPLETE"], ch

@neg(26, "constant factor phi = 1 (would make w*M trivial)")
def _(d):
    def m(R):
        j = next(i for i in LIFT if R[i]["factors"]); R[j]["factors"][0]["phi"] = "1"
    f, ch = cert_mut(d, "n26", m); return [CC, LAY, f], ["FACTOR_CONSTANT", "FACTOR_IDENTITY_INVALID"], ch

@neg(27, "spurious uncovered prime not dividing D")
def _(d):
    def m(R):
        j = random.Random(27).choice(LIFT); R[j]["uncovered_primes"] = sorted(set(R[j]["uncovered_primes"]) | {1000003})
    f, ch = cert_mut(d, "n27", m); return [CC, LAY, f], ["EXCEPTION_OUTSIDE_DENOMINATOR"], ch

@neg(28, "forced-collinear witness replaced by a non-block whose determinant is not zero")
def _(d):
    def m(R):
        j = FC[0]; B = blocks_of(R[j]["layout"])
        R[j]["witness"] = list(next(t for t in itertools.combinations(range(13), 3) if t not in B and list(t) != sorted(R[j]["witness"])))
    f, ch = cert_mut(d, "n28", m); return [CC, LAY, f], ["FORCED_WITNESS_NONZERO"], ch

@neg(29, "layout 192 claims characteristic 7 instead of 11")
def _(d):
    f, ch = cert_mut(d, "n29", lambda R: R[192].__setitem__("uncovered_primes", [7]))
    return [CC, LAY, f], ["EXCEPTION_OUTSIDE_DENOMINATOR", "PRIME_COVERAGE_INCOMPLETE"], ch

@neg(30, "layout in which two blocks share a pair (not a PTS)")
def _(d):
    L = layouts(); typ, rest = L[40].split(":", 1); bl = [t.split() for t in rest.split(",")]
    bl[1] = [bl[0][0], bl[0][1], bl[1][2]]
    L[40] = typ + ": " + " , ".join(" ".join(b) for b in bl) + "\n"; f, ch = lay_mut(d, "n30", L)
    return [CL, f] + COUNTS, ["PAIR_REPEATED"], ch

@neg(31, "wrong labelled count for 2C3")
def _(d): return [CL, LAY, COUNTS[0], str(int(COUNTS[1]) - 1), COUNTS[2]], ["MASS_MISMATCH_2C3"], True

@neg(32, "wrong labelled count for bowtie")
def _(d): return [CL, LAY, COUNTS[0], COUNTS[1], str(int(COUNTS[2]) * 2)], ["MASS_MISMATCH_BOWTIE"], True

@neg(33, "construction with only 12 points")
def _(d):
    f, ch = con_mut(d, "n33", lambda C: C["char11"].__setitem__("points", C["char11"]["points"][:-1])); return [CK, LAY, f], ["POINT_COUNT_INVALID"], ch

@neg(34, "characteristic-11 points read modulo 7 (wrong characteristic)")
def _(d):
    f, ch = con_mut(d, "n34", lambda C: C["char11"].__setitem__("p", 7)); return [CK, LAY, f], ["CONSTRUCTION_PRIME_MISMATCH"], ch

@neg(35, "hand-proof checker run on a layout file with layouts 184 and 192 swapped")
def _(d):
    L = layouts(); L[184], L[192] = L[192], L[184]; f, ch = lay_mut(d, "n35", L); return [HP, f], ["HAND_PROOF_LAYOUT_BINDING", "HAND_PROOF_FORMULA_MISMATCH"], ch

def strip_modular_184_192(R, fn):
    for i in (184, 192):
        R[i]["certificates"] = [c for c in R[i]["certificates"] if c["char"] == 0]
        fn(R[i]["certificates"][0]); R[i]["uncovered_primes"] = []

@neg(36, "denominator_lcm = 0 hides the primes of the char-0 denominators")
def _(d):
    f, ch = cert_mut(d, "n36", lambda R: strip_modular_184_192(R, lambda c: c.__setitem__("denominator_lcm", 0)))
    return [CC, LAY, f], ["DENOMINATOR_NONPOSITIVE"], ch

@neg(37, "negative denominator_lcm hides the primes of the char-0 denominators")
def _(d):
    f, ch = cert_mut(d, "n37", lambda R: strip_modular_184_192(R, lambda c: c.__setitem__("denominator_lcm", -c["denominator_lcm"])))
    return [CC, LAY, f], ["DENOMINATOR_NONPOSITIVE"], ch

@neg(38, "mod-p certificate copied from the char-0 cofactors (denominators divisible by p)")
def _(d):
    def m(R):
        for i in (184, 192):
            c0 = [c for c in R[i]["certificates"] if c["char"] == 0][0]
            for p in R[i]["uncovered_primes"]: R[i]["certificates"].append({"char": p, "cofactors": list(c0["cofactors"])})
            R[i]["uncovered_primes"] = []
    f, ch = cert_mut(d, "n38", m); return [CC, LAY, f], ["MODULAR_DENOMINATOR_NOT_INVERTIBLE"], ch

@neg(39, "two char-0 certificates in one record")
def _(d):
    def m(R):
        j = random.Random(39).choice(LIFT); R[j]["certificates"].append(copy.deepcopy(R[j]["certificates"][0]))
    f, ch = cert_mut(d, "n39", m); return [CC, LAY, f], ["RATIONAL_CERTIFICATE_DUPLICATE"], ch

@neg(40, "non-prime listed as uncovered characteristic")
def _(d):
    f, ch = cert_mut(d, "n40", lambda R: R[184].__setitem__("uncovered_primes", [7, 9])); return [CC, LAY, f], ["EXCEPTION_NOT_PRIME"], ch

# ----------------------------------------------------- successor controls (V1, O1, M2, M3)
for k, (nm, fn, code) in enumerate([
        ("empty construction object", lambda C: C.clear(), "CONSTRUCTION_KEYS_INVALID"),
        ("note-only construction object", lambda C: [C.pop(x) for x in list(C) if x != "note"], "CONSTRUCTION_KEYS_INVALID"),
        ("construction key char7 missing", lambda C: C.pop("char7"), "CONSTRUCTION_KEYS_INVALID"),
        ("construction key char7_normal missing", lambda C: C.pop("char7_normal"), "CONSTRUCTION_KEYS_INVALID"),
        ("construction key char11 missing", lambda C: C.pop("char11"), "CONSTRUCTION_KEYS_INVALID"),
        ("construction key char11_normal missing", lambda C: C.pop("char11_normal"), "CONSTRUCTION_KEYS_INVALID"),
        ("unknown extra construction key", lambda C: C.__setitem__("char13", copy.deepcopy(C["char7"])), "CONSTRUCTION_KEYS_INVALID"),
        ("renamed construction key", lambda C: C.__setitem__("char7x", C.pop("char7")), "CONSTRUCTION_KEYS_INVALID"),
        ("composite modulus 9 for char7", lambda C: C["char7"].__setitem__("p", 9), "CONSTRUCTION_PRIME_MISMATCH"),
        ("layouts of char7 and char11 swapped", lambda C: (C["char7"].__setitem__("layout_idx", 192), C["char11"].__setitem__("layout_idx", 184)), "CONSTRUCTION_LAYOUT_MISMATCH"),
        ("14 vectors (duplicate 14th)", lambda C: C["char7"]["points"].append(list(C["char7"]["points"][0])), "POINT_COUNT_INVALID"),
        ("12 vectors", lambda C: C["char7_normal"]["points"].pop(), "POINT_COUNT_INVALID"),
        ("malformed triple (two components)", lambda C: C["char7"]["points"].__setitem__(4, [1, 2]), "POINT_MALFORMED"),
        ("non-integer component", lambda C: C["char7"]["points"][4].__setitem__(0, 1.5), "POINT_MALFORMED"),
        ("boolean component", lambda C: C["char11"]["points"][4].__setitem__(0, True), "POINT_MALFORMED"),
        ("proportional pair (point 12 = 3 * point 11)", lambda C: C["char7_normal"]["points"].__setitem__(12, [3*x for x in C["char7_normal"]["points"][11]]), "POINTS_PROPORTIONAL"),
        ("p stored as a string", lambda C: C["char11_normal"].__setitem__("p", "11"), "CONSTRUCTION_PRIME_MISMATCH"),
        ("extra field in a construction record", lambda C: C["char7"].__setitem__("comment", "x"), "CONSTRUCTION_RECORD_INVALID")]):
    def _mk(nm=nm, fn=fn, code=code, tag=f"v1_{k}"):
        def b(d):
            f, ch = con_mut(d, tag, fn); return [CK, LAY, f], [code], ch
        return b
    NEG.append((41 + k, "V1: " + nm, _mk()))

nxt = 41 + 18
def add(name, builder):
    global nxt; NEG.append((nxt, name, builder)); nxt += 1

def _b(d):
    R = certs(); r = copy.deepcopy(R[-1]); r["idx"] = -1; f = os.path.join(d, "o1a.jsonl"); wj(f, R + [r])
    return [CC, LAY, f], ["CERTIFICATE_INDEX_INVALID"], differs(f, CERT)
add("O1: extra record with idx -1", _b)
def _b(d):
    f, ch = cert_mut(d, "o1b", lambda R: R[0].__setitem__("idx", True)); return [CC, LAY, f], ["CERTIFICATE_INDEX_INVALID", "CERTIFICATE_MISSING", "[0]"], ch
add("O1: boolean idx", _b)
def _b(d):
    def m(R):
        j = next(i for i in LIFT if R[i]["factors"]); R[j]["factors"][0]["phi"] += "+"
    f, ch = cert_mut(d, "o1c", m); return [CC, LAY, f], ["POLY_PARSE_ERROR"], ch
add("O1: polynomial with a trailing plus", _b)
def _b(d):
    def m(R):
        j = LIFT[0]; R[j]["plan"][1] = R[j]["plan"][1] + ["junk"]
    f, ch = cert_mut(d, "o1d", m); return [CC, LAY, f], ["PLAN_STEP_MALFORMED"], ch
add("O1: plan step with a surplus argument", _b)
def _b(d):
    def m(R):
        j = LIFT[0]; R[j]["leave"] = "bowtie" if R[j]["leave"] != "bowtie" else "C6"
    f, ch = cert_mut(d, "o1e", m); return [CC, LAY, f], ["LEAVE_METADATA_MISMATCH"], ch
add("O1: wrong leave metadata", _b)
def _b(d):
    R = certs(); f = os.path.join(d, "o1f.jsonl"); lines = [json.dumps(r) for r in R]
    lines[3] = lines[3][:-1] + ', "kind": "lift"}'
    open(f, "w", encoding="utf-8", newline="\n").write("\n".join(lines) + "\n"); return [CC, LAY, f], ["JSON_DUPLICATE_KEY", "CERTIFICATE_MISSING", "[3]"], differs(f, CERT)
add("O1: duplicate JSON key", _b)
def _b(d):
    f, ch = cert_mut(d, "o1g", lambda R: R[LIFT[1]].__setitem__("extra", 1)); return [CC, LAY, f], ["RECORD_SCHEMA_INVALID"], ch
add("O1: extra record field", _b)
def _b(d):
    def m(R):
        j = LIFT[2]; R[j]["plan"][0] = ["frame", 0, 1, 2, 13]
    f, ch = cert_mut(d, "o1h", m); return [CC, LAY, f], ["PLAN_STEP_MALFORMED"], ch
add("O1: label 13 out of range in a plan", _b)
def _b(d):
    L = layouts(); L[7] = L[7].replace(" ,", " 13 ,", 1); f, ch = lay_mut(d, "o1i", L); return [CL, f] + COUNTS, ["BLOCK_INVALID"], ch
add("O1: layout block with four labels", _b)
def _b(d):
    L = layouts(); typ, rest = L[40].split(":", 1); bl = [t.split() for t in rest.split(",")]
    bl[1] = [bl[0][0], bl[0][1], bl[1][2]]; L[40] = typ + ": " + " , ".join(" ".join(b) for b in bl) + "\n"
    f, ch = lay_mut(d, "o1j", L); return [CL, f] + COUNTS, ["PAIR_REPEATED"], ch
add("O1: repeated pair detected under python -O (no assert dependence)", _b)
OPT_ID = nxt - 1
def _b(d):
    def m(R):
        j = next(i for i in LIFT if any(c["char"] != 0 for c in R[i]["certificates"]))
        p = next(c["char"] for c in R[j]["certificates"] if c["char"] != 0); R[j]["uncovered_primes"] = sorted(set(R[j]["uncovered_primes"]) | {p})
    f, ch = cert_mut(d, "m2a", m); return [CC, LAY, f], ["EXCEPTION_ALSO_COVERED"], ch
add("M2: fabricated exception at a prime that has a modular certificate", _b)
def _b(d):
    def m(R):
        R[184]["certificates"].append({"char": 7, "cofactors": list(R[184]["certificates"][0]["cofactors"])}); R[184]["uncovered_primes"] = []
    f, ch = cert_mut(d, "m2b", m); return [CC, LAY, f], ["MODULAR_DENOMINATOR_NOT_INVERTIBLE"], ch
add("M2: rational identity copied to the forbidden prime 7 for layout 184", _b)
def _b(d):
    src = open(HP, encoding="utf-8").read(); f = os.path.join(d, "check_hand_proofs_m3a.py")
    mut = src.replace("tuple(mul(P(1,-1), x) for x in q4)", "tuple(mul(P(0,1), x) for x in q4)")
    open(f, "w", encoding="utf-8", newline="\n").write(mut); return [f, LAY], ["HAND_PROOF_FORMULA_MISMATCH"], mut != src
add("M3: wrong nonconstant multiplier (t instead of -(t-1)) for raw P4", _b)
def _b(d):
    src = open(HP, encoding="utf-8").read(); f = os.path.join(d, "check_hand_proofs_m3b.py")
    mut = src.replace("tuple(mul(P(1,-1), x) for x in q4)", "tuple(mul(P(-1,1), x) for x in q4)")
    open(f, "w", encoding="utf-8", newline="\n").write(mut); return [f, LAY], ["HAND_PROOF_FORMULA_MISMATCH"], mut != src
add("M3: multiplier with the wrong sign (t-1) for raw P4", _b)
def _tex(d, tag, old, new, code="aut_order"):
    src = open(TEX, encoding="utf-8").read(); f = os.path.join(d, tag + ".tex"); mut = src.replace(old, new, 1)
    open(f, "w", encoding="utf-8", newline="\n").write(mut)
    return [MC, f, LAY, CONS, CERT] + COUNTS + [os.path.join(d, "aut.json")], ["MANUSCRIPT_MISMATCH", code], mut != src
add("M3: printed |Aut| of layout 184 changed to 1", lambda d: _tex(d, "m3c", r"$|\Aut|=3$", r"$|\Aut|=1$"))
add("M3: printed |Aut| of layout 192 changed to 2", lambda d: _tex(d, "m3d", r"$|\Aut|=6$", r"$|\Aut|=2$"))

# --------------------------------------------- rc4 controls (O1 hardening, re-audit counterexamples)
def _b(d):
    def m(R):
        j = LIFT[3]; h = R[j]["certificates"][0]["cofactors"]; k = max(range(len(h)), key=lambda x: len(h[x])); h[k] += "+1/0*t"
    f, _ = cert_mut(d, "r4a", m); return [CC, LAY, f], ["POLY_PARSE_ERROR", "zero denominator"], True
add("O1: zero denominator in a cofactor coefficient", _b)
def _b(d):
    def m(R):
        j = LIFT[4]; h = R[j]["certificates"][0]["cofactors"]; k = max(range(len(h)), key=lambda x: len(h[x])); h[k] += "+1//2*t"
    f, _ = cert_mut(d, "r4b", m); return [CC, LAY, f], ["POLY_PARSE_ERROR"], True
add("O1: malformed fraction 1//2 in a cofactor", _b)
def _b(d):
    f, _ = cert_mut(d, "r4c", lambda R: R[LIFT[5]].__setitem__("kind", ["lift"])); return [CC, LAY, f], ["KIND_INVALID"], True
add("O1: list-valued kind", _b)
def _b(d):
    f, _ = cert_mut(d, "r4d", lambda R: R[184].__setitem__("uncovered_primes", [[7]])); return [CC, LAY, f], ["RECORD_SCHEMA_INVALID", "uncovered_primes"], True
add("O1: list inside the exception list", _b)
def _b(d):
    def m(R):
        j = next(i for i in LIFT if any(c["char"] != 0 for c in R[i]["certificates"]))
        c = next(c for c in R[j]["certificates"] if c["char"] != 0); c["char"] = [c["char"]]
    f, _ = cert_mut(d, "r4e", m); return [CC, LAY, f], ["RECORD_SCHEMA_INVALID", "certificates"], True
add("O1: list-valued characteristic in a modular certificate", _b)
def _b(d):
    f, _ = cert_mut(d, "r4f", lambda R: R[LIFT[6]].__setitem__("leave", {"type": "C6"})); return [CC, LAY, f], ["RECORD_SCHEMA_INVALID", "leave"], True
add("O1: object-valued leave label", _b)
def _b(d):
    lf, _ = lay_mut(d, "r4g", layouts()[:1]); f = os.path.join(d, "r4g.jsonl"); wj(f, certs()[:1])
    return [CC, lf, f], ["LAYOUT_COUNT_INVALID"], True
add("O1: paired truncation of both input files to one row", _b)
def _b(d):
    lf, _ = lay_mut(d, "r4h", []); f = os.path.join(d, "r4h.jsonl"); open(f, "w").write("")
    return [CC, lf, f], ["LAYOUT_COUNT_INVALID"], True
add("O1: paired truncation of both input files to zero rows", _b)
def _b(d):
    R = certs(); f = os.path.join(d, "r4i.jsonl"); lines = [json.dumps(r) for r in R]
    lines[7] = lines[7][:-1] + ', "nan_field": NaN}'
    open(f, "w", encoding="utf-8", newline="\n").write("\n".join(lines) + "\n"); return [CC, LAY, f], ["CERT_JSON_INVALID", "CERTIFICATE_MISSING", "[7]"], True
add("O1: NaN constant in a certificate record", _b)
def _b(d):
    f, _ = con_mut(d, "r4j", lambda C: C["char11"]["points"][2].__setitem__(1, None)); return [CK, LAY, f], ["POINT_MALFORMED"], True
add("V1: null point component", _b)
def _b(d):
    f, _ = con_mut(d, "r4k", lambda C: C["char7"].__setitem__("p", True)); return [CK, LAY, f], ["CONSTRUCTION_PRIME_MISMATCH"], True
add("V1: boolean prime", _b)
def _b(d):
    src = open(HP, encoding="utf-8").read(); f = os.path.join(d, "check_hand_proofs_r4l.py")
    mut = src.replace("tuple(mul(P(1,-1), x) for x in q4)", "tuple(mul(P(1,0,1), x) for x in q4)")
    open(f, "w", encoding="utf-8", newline="\n").write(mut); return [f, LAY], ["HAND_PROOF_FORMULA_MISMATCH"], True
add("M3: wrong multiplier 1+t^2 for raw P4", _b)
add("M3: printed census N(C6) changed", lambda d: _tex(d, "r4m", "10\\,442\\,880", "10\\,442\\,881", code="census_row.C6"))
def _b(d): return [CL, LAY, "1e7", COUNTS[1], COUNTS[2]], ["COUNT_ARG_INVALID"], True
add("O1: non-integer labelled count argument", _b)
def _b(d):
    L = layouts(); L[3] = L[3].replace(" , ", " ,, ", 1); f, _ = lay_mut(d, "r4o", L); return [CL, f] + COUNTS, ["BLOCK_INVALID"], True
add("O1: empty block in a layout line", _b)

# --------------------------------------------------------------------------- positives
def positives(d):
    aut = os.path.join(d, "aut.json")
    C = cons(); C["char7"]["points"][4] = [3*x for x in C["char7"]["points"][4]]
    C["char11_normal"]["points"] = [[-3*x for x in v] for v in C["char11_normal"]["points"]]
    f = os.path.join(d, "rescaled.json"); open(f, "w", encoding="utf-8", newline="\n").write(json.dumps(C))
    N = dict(zip(("C6", "2C3", "bowtie"), map(int, COUNTS)))
    return [("certificates", [CC, LAY, CERT], "certs", {}),
            ("layout census", [CL, LAY] + COUNTS + ["--aut-json", aut], "layouts", {"counts": N, "aut_json": aut}),
            ("constructions", [CK, LAY, CONS], "constructions", {}),
            ("hand proofs", [HP, LAY], "hand", {}),
            ("valid rescaling of a char-7 point stays valid", [CK, LAY, f], "constructions", {"cons_file": f})]

# ------------------------------------------------------------------------ harness self-tests
def self_tests(d, SPEC):
    """Deliberately bad checker behaviour and deliberately inadequate evidence. Each must be classified as a
    FAILED control with the classification fixed for it in checks/control_spec.json; otherwise the harness
    (and the shared contract used by the archived-evidence validator) is unsound."""
    def script(name, body):
        f = os.path.join(d, name); open(f, "w", encoding="utf-8").write(body); return f
    def fake(out, rc=2, err=""): return {"status": "RAN", "rc": rc, "out": out, "err": err}
    # a synthetic control specification used only by these self-tests
    SP = {"argv": ["x.py"], "codes": [{"code": "PAIR_REPEATED", "detail_patterns": []}], "target": r"layouts:line\[40\]"}
    P = ["layouts:line[40]"]; A = ["x.py"]
    def jn(r, spec=SP, paths=P, argv=A): return judge_negative(r, spec, argv, paths)
    def jr(r, argv): return judge_negative(r, SP, argv, P)
    S1, S2 = SPEC["negative"][0], SPEC["negative"][1]
    good = {k: open(os.path.join(d, f"pos_{k}.out"), encoding="utf-8").read() for k in ("certs", "layouts", "constructions", "hand")}
    certs_bad = json.loads(good["certs"]); certs_bad["missing"] = [5]; certs_bad["errors"] = {"5": "x"}
    cons_one = json.loads(good["constructions"]); cons_one["constructions"] = {"char7": cons_one["constructions"]["char7"]}
    hand_rep = json.loads(good["hand"]); hand_rep["checks"] = [dict(hand_rep["checks"][0], id=i + 1) for i in range(40)]
    dup = good["certs"].replace('"records": 267', '"records": 0, "records": 267', 1)
    N = dict(zip(("C6", "2C3", "bowtie"), map(int, COUNTS)))
    PC = {"argv": ["c.py"], "stage": "certs"}
    def jp(r, stage, ctx): return judge_positive(r, dict(PC, stage=stage), ["c.py"], stage, ctx)
    T = {
     "unrelated exception": jn(run([script("st_exc.py", "raise ValueError('boom')\n")])),
     "wrong reason": jn(run([script("st_wrong.py", "print('REJECT OTHER_CODE: x')\nimport sys; sys.exit(2)\n")])),
     "missing checker": jn(run([os.path.join(d, "does_not_exist.py")])),
     "timeout": jn(run([script("st_sleep.py", "import time; time.sleep(30)\n")], timeout=2)),
     "success exit with a failure message": jn(run([script("st_ok.py", "print('REJECT PAIR_REPEATED: x')\n")])),
     "non-mutating control": jn(fake("REJECT PAIR_REPEATED: x\n"), paths=[]),
     "control without a required code": jn(fake("REJECT PAIR_REPEATED: x\n"), spec=dict(SP, codes=[])),
     "expected code only as a suffix (NOT_PAIR_REPEATED)": jn(fake("REJECT NOT_PAIR_REPEATED: x\n")),
     "expected code only inside the detail (REJECT OTHER: got PAIR_REPEATED)": jn(fake("REJECT OTHER: got PAIR_REPEATED\n")),
     "traceback marker on stdout": jn(fake("REJECT PAIR_REPEATED: x\nTraceback (most recent call last):\n")),
     "unexpected text on stderr": jn(fake("REJECT PAIR_REPEATED: x\n", err="warning: something\n")),
     "success line together with a rejection": jn(fake('REJECT PAIR_REPEATED: x\n{"ALL_OK": true}\n')),
     "required detail bound to another code": jn(fake("REJECT CERTIFICATE_MISSING: layouts [5]\nREJECT OTHER: layouts [266]\n"),
        spec=dict(SP, codes=[{"code": "CERTIFICATE_MISSING", "detail_patterns": [r"^layouts \[266\]$"]}], target=r"cert:delete\[266\]"), paths=["cert:delete[266]"]),
     "rejection with no REJECT line": jn(fake("error: bad input\n")),
     "positive: certificate result listing a missing layout and errors": jp(fake(json.dumps(certs_bad) + "\n", 0), "certs", {}),
     "positive: layout result with the success fields inside a string":
        jp(fake(json.dumps({"note": "'layouts': 267 'equal': True 'aut_histogram': {1: 208, 2: 47, 3: 10, 6: 2} 'ALL_OK': True"}) + "\n", 0), "layouts", {"counts": N}),
     "positive: a single construction record": jp(fake(json.dumps(cons_one) + "\n", 0), "constructions", {}),
     "positive: bare ALL_OK for the hand proofs": jp(fake("ALL_OK\n", 0), "hand", {}),
     "positive: empty construction map": jp(fake('{"checker": "constructions", "constructions": {}, "ALL_OK": true}\n', 0), "constructions", {}),
     "positive: success with a REJECT line": jp(fake("REJECT X: y\n" + good["hand"], 0), "hand", {}),
     "positive: duplicate JSON key with conflicting record counts": jp(fake(dup, 0), "certs", {}),
     "positive: 40 identical hand-proof checks": jp(fake(json.dumps(hand_rep) + "\n", 0), "hand", {}),
     # rc5 (finding A): failure classes the rc4 re-audit found accepted by the archived-evidence validator
     "traceback marker inside a rejection detail": jn(fake("REJECT PAIR_REPEATED: x Traceback (most recent call last) y\n")),
     "blank changed path matched by a blank target": jn(fake("REJECT PAIR_REPEATED: x\n"), spec=dict(SP, target=""), paths=[""]),
     "diagnostic naming another record than the mutated one": judge_negative(fake("REJECT RATIONAL_IDENTITY_INVALID: record 192\n"), S1, S1["argv"],
        ["cert:rec[40].certificates[0].cofactors[0]"]),
     "blank changed path under a valid target": jn(fake("REJECT PAIR_REPEATED: x\n"), paths=[" "]),
     "evidence from another control (argv of control 2 under control 1)": judge_negative(fake("REJECT CERTIFICATE_MISSING: layouts [266]\n"), S1, S2["argv"], ["cert:delete[266]"]),
     "positive: result validated as the wrong stage": judge_positive(fake(good["certs"], 0), SPEC["positive"][0], SPEC["positive"][0]["argv"], "hand", {}),
    }
    out = []
    for e in SPEC["self_test"]:
        ok, cls = T.pop(e["name"])
        out.append({"type": "self_test", "name": e["name"], "classification": cls,
                    "harness_flagged_failure": (not ok) and cls.startswith(e["classification_prefix"])})
    if T: raise SystemExit(f"self-tests missing from the spec: {sorted(T)}")
    return out

BASE = None
def base_argv(args, aut):
    b = {CC: [CC, LAY, CERT], CL: [CL, LAY] + COUNTS, CK: [CK, LAY, CONS], HP: [HP, LAY],
         MC: [MC, TEX, LAY, CONS, CERT] + COUNTS + [aut]}
    if args[0] in b: return b[args[0]]
    if os.path.basename(args[0]).startswith("check_hand_proofs"): return [HP, LAY]
    raise SystemExit(f"no baseline invocation for {args[0]}")

def main():
    log_path = sys.argv[1] if len(sys.argv) > 1 else None
    SPEC = validator().load_spec()
    NS = {c["id"]: c for c in SPEC["negative"]}
    with tempfile.TemporaryDirectory() as d:
        aut = os.path.join(d, "aut.json")
        pos = positives(d)
        # the census positive writes aut.json that the manuscript controls need: run it first
        pres = {n: run(a) for n, a, _, _ in pos[:2]}
        builds = []
        for i, name, b in NEG:
            args, codes, _ = b(d)
            sp = NS[i]
            # the builder's own intent must agree with the reviewed spec; the spec alone decides the verdict
            agree = name == sp["name"] and sorted(e["code"] for e in parse_expected(codes)) == sorted(e["code"] for e in sp["codes"])
            builds.append((i, sp, args, agree, changed_paths(args, base_argv(args, aut))))
        def job(item):
            i, sp, args, agree, paths = item
            r = run(args, flags=("-I", "-O") if i == OPT_ID else ("-I",))
            argv = [os.path.basename(a) for a in args]
            ok, why = judge_negative(r, sp, argv, paths)
            if not agree: ok, why = False, "SPEC_MISMATCH (builder and control_spec.json disagree)"
            lines = r["out"].splitlines()
            codes = sorted({REJECT_RE.fullmatch(l).group(1) for l in lines if REJECT_RE.fullmatch(l)})
            return {"type": "negative", "id": i, "control": sp["name"], "argv": argv,
                    "expected": sp["codes"], "exit_code": r["rc"], "stderr": r["err"], "reject_lines": lines,
                    "observed_codes": codes, "changed_paths": paths, "expected_paths": sp["target"],
                    "classification": why, "passed": ok}
        with ThreadPoolExecutor(max_workers=3) as ex:
            results = sorted(ex.map(job, builds), key=lambda r: r["id"])
            for (n, a, _, _), r in zip(pos[2:], ex.map(lambda x: run(x[1]), pos[2:])): pres[n] = r
        PB = {n: (a, stage, ctx) for n, a, stage, ctx in pos}
        positive = []
        for sp in SPEC["positive"]:
            a, stage, ctx = PB[sp["name"]]; argv = [os.path.basename(x) for x in a]
            ok, why = judge_positive(pres[sp["name"]], sp, argv, stage, ctx)
            positive.append({"type": "positive", "name": sp["name"], "argv": argv, "exit_code": pres[sp["name"]]["rc"],
                             "stdout": pres[sp["name"]]["out"], "stderr": pres[sp["name"]]["err"], "validated_as": stage,
                             "classification": why, "passed": ok})
        for k, n in (("certs", "certificates"), ("layouts", "layout census"), ("constructions", "constructions"), ("hand", "hand proofs")):
            open(os.path.join(d, f"pos_{k}.out"), "w", encoding="utf-8").write(pres[n]["out"])
        st = self_tests(d, SPEC)
    all_neg = len(results) == len(SPEC["negative"]) and all(r["passed"] for r in results)
    all_pos = all(p["passed"] for p in positive)
    all_st = all(t["harness_flagged_failure"] for t in st)
    summary = {"type": "summary", "n_negative": len(results), "n_positive": len(positive), "n_self_tests": len(st),
               "ALL_REJECTED_FOR_STATED_REASON": all_neg, "ALL_POSITIVES_ACCEPTED": all_pos,
               "HARNESS_SELF_TESTS_OK": all_st, "ALL_OK": all_neg and all_pos and all_st}
    if log_path:
        tmp = log_path + ".tmp"
        with open(tmp, "w", encoding="utf-8", newline="\n") as f:
            for r in results + positive + st: f.write(json.dumps(r) + "\n")
            f.write(json.dumps(summary) + "\n")
        os.replace(tmp, log_path)
    # diagnostics go to stderr only when something failed; stdout carries exactly the summary line
    for r in results:
        if not r["passed"]: print("FAILED CONTROL", json.dumps(r)[:600], file=sys.stderr)
    for p in positive:
        if not p["passed"]: print("FAILED POSITIVE", json.dumps({k: v for k, v in p.items() if k != "stdout"}), file=sys.stderr)
    for t in st:
        if not t["harness_flagged_failure"]: print("HARNESS SELF-TEST NOT FLAGGED", json.dumps(t), file=sys.stderr)
    print(json.dumps(summary))
    return 0 if summary["ALL_OK"] else 1

if __name__ == "__main__":
    sys.exit(main())
