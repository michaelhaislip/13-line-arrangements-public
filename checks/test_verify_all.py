#!/usr/bin/env python3
"""Failure-injection tests for verify_all.sh (finding V2b). Plain Python 3 + bash.

Each scenario copies the package into a fresh temporary directory (the original is never touched),
injects one fault and runs verify_all.sh there. A scenario PASSES only if the driver behaves as
required: injected faults must give exit status 1, the line "VERIFICATION FAILED at stage '<stage>'"
for the expected stage, and NO success or theorem banner; qualified runs must say so.
To keep the tests fast, the C compiler is replaced (via CC=...) by a stub that produces a program
printing the documented counts; this does not modify any package file.
Usage (from the package root): python3 -I checks/test_verify_all.py BASELINE_RUN_DIR [LOG.json]
BASELINE_RUN_DIR is a logs/verify_all/run-* directory from a successful run (the archived one in the package
works); it is first re-validated in full, then its outputs supply the valid-looking results that the injected
faulty checkers print. rc4 adds the false-success states found by the rc3 re-audit: each injected result has
exit status 0 and must still be rejected by the validators, with no success banner.
rc5 adds the substitutions of the rc4 re-audit (findings A and B, plus a float alias for finding D): each is run
through the driver and, separately, substituted into a complete copy of the baseline run for the final validator.
The log records, for every scenario, the intended failure, the exit status, whether a success banner was
printed and the end of the actual output.
"""
import os, sys, shutil, subprocess, tempfile, json, stat

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = os.path.abspath(sys.argv[1])
LOG = sys.argv[2] if len(sys.argv) > 2 else None
LEAN = shutil.which("lean")

FAKECC = r'''#!/usr/bin/env bash
# fake compiler: writes a program that prints the documented count for each leave
out=""; while [ $# -gt 0 ]; do if [ "$1" = "-o" ]; then out="$2"; shift; fi; shift; done
cat > "$out" <<'EOS'
#!/usr/bin/env bash
case "$*" in
  "0 1 1 2 2 3 3 4 4 5 5 0") echo 10442880;;
  "0 1 1 2 2 0 3 4 4 5 5 3") echo 9072000;;
  "0 1 1 2 2 0 0 3 3 4 4 0") echo 12096000;;
  *) exit 1;;
esac
EOS
chmod +x "$out"
'''

def fake_checker(valid_out, rc):
    txt = open(valid_out, encoding="utf-8").read()
    return f"import sys\nsys.stdout.write({txt!r})\nsys.exit({rc})\n"

def copy_pkg(d):
    dst = os.path.join(d, "pkg")
    shutil.copytree(ROOT, dst, ignore=shutil.ignore_patterns(".git", "__pycache__", "verify_all"))
    return dst

def run(pkg, env_extra, d):
    cc = os.path.join(d, "fakecc"); open(cc, "w").write(FAKECC); os.chmod(cc, 0o755)
    env = dict(os.environ, CC=cc, **env_extra)
    p = subprocess.run(["bash", os.path.join(pkg, "verify_all.sh")], capture_output=True, text=True, env=env, timeout=3600)
    return p.returncode, p.stdout + p.stderr

def banner(out): return ("CHECKS PASSED" in out) or ("Theorem:" in out)

SCEN = []
def scen(name, expect):
    def deco(f): SCEN.append((name, expect, f)); return f
    return deco

def replace(pkg, rel, content):
    open(os.path.join(pkg, rel), "w", encoding="utf-8").write(content)

for stage, rel, base_out in [("2-layouts", "checks/check_layouts.py", "2-layouts.out"),
                             ("3-certificates", "checks/check_certs.py", "3-certificates.out"),
                             ("4-constructions", "checks/check_constructions.py", "4-constructions.out"),
                             ("5-hand-proofs", "checks/check_hand_proofs.py", "5-hand-proofs.out"),
                             ("5b-manuscript", "checks/check_manuscript_consistency.py", "5b-manuscript.out")]:
    def _f(pkg, d, rel=rel, base_out=base_out):
        replace(pkg, rel, fake_checker(os.path.join(BASE, base_out), 1))
        if rel == "checks/check_layouts.py":   # it must still write the aut file for later stages
            replace(pkg, rel, "import sys, json\n" + "a=sys.argv; i=a.index('--aut-json'); json.dump({'184':3,'192':6}, open(a[i+1],'w'))\n" + fake_checker(os.path.join(BASE, base_out), 1))
        return {"SKIP_HASH": "1", "SKIP_NEGATIVE": "1"}
    SCEN.append((f"{rel} prints valid success text, then exits 1", ("fail", stage), _f))

def _f(pkg, d):
    replace(pkg, "checks/negative_controls.py", fake_checker(os.path.join(BASE, "6-controls.out"), 1)); return {"SKIP_HASH": "1"}
SCEN.append(("control harness prints a valid summary, then exits 1", ("fail", "6-controls"), _f))

def _f(pkg, d):
    replace(pkg, "src/gen_lean.py", "import sys\nsys.stdout.buffer.write(open('lean/Constructions.lean','rb').read())\nsys.exit(1)\n")
    return {"SKIP_HASH": "1", "SKIP_NEGATIVE": "1"}
SCEN.append(("Lean generator writes the correct bytes, then exits 1", ("fail", "5c-lean-regeneration"), _f))

def _f(pkg, d):
    # stale successful logs from an earlier run must not be reused, and a failing checker must still fail
    shutil.copytree(BASE, os.path.join(pkg, "logs", "verify_all", "run-OLD-SUCCESS"))
    open(os.path.join(pkg, "logs", "verify_all_run.txt"), "w").write("ALL CHECKS PASSED.\n")
    replace(pkg, "checks/check_certs.py", "import sys\nsys.exit(1)\n")
    return {"SKIP_HASH": "1", "SKIP_NEGATIVE": "1"}
SCEN.append(("old success logs present and certificate checker silently fails", ("fail", "3-certificates"), _f))

def _f(pkg, d):
    os.makedirs(os.path.join(pkg, "logs"), exist_ok=True)
    open(os.path.join(pkg, "logs", "verify_all"), "w").write("not a directory\n")   # writes into logs/verify_all fail
    return {"SKIP_NEGATIVE": "1"}
SCEN.append(("output directory cannot be created (failed write)", ("fail_nostage", None), _f))

def _f(pkg, d):
    out = open(os.path.join(BASE, "3-certificates.out"), encoding="utf-8").read().replace('"192": [11]', '"192": [7, 11]')
    replace(pkg, "checks/check_certs.py", f"import sys\nsys.stdout.write({out!r})\n"); return {"SKIP_HASH": "1", "SKIP_NEGATIVE": "1"}
SCEN.append(("certificate checker exits 0 with a wrong residual set", ("fail", "3-certificates"), _f))

def _f(pkg, d):
    out = open(os.path.join(BASE, "3-certificates.out"), encoding="utf-8").read()[:-40]
    replace(pkg, "checks/check_certs.py", f"import sys\nsys.stdout.write({out!r})\n"); return {"SKIP_HASH": "1", "SKIP_NEGATIVE": "1"}
SCEN.append(("certificate checker exits 0 with incomplete JSON", ("fail", "3-certificates"), _f))

def _f(pkg, d):
    out = open(os.path.join(BASE, "4-constructions.out"), encoding="utf-8").read().replace('"zero_determinants": 24', '"zero_determinants": 23', 1)
    replace(pkg, "checks/check_constructions.py", f"import sys\nsys.stdout.write({out!r})\n"); return {"SKIP_HASH": "1", "SKIP_NEGATIVE": "1"}
SCEN.append(("construction checker exits 0 with a wrong incidence count", ("fail", "4-constructions"), _f))

def _f(pkg, d):
    p = os.path.join(pkg, "data", "layouts13_24.txt"); b = bytearray(open(p, "rb").read()); b[10] ^= 1; open(p, "wb").write(bytes(b))
    return {"SKIP_NEGATIVE": "1"}
SCEN.append(("one changed data byte (manifest check active)", ("fail", "0-hashes"), _f))

def _f(pkg, d): return {"SKIP_NEGATIVE": "1", "LEAN": "/nonexistent/lean"}
SCEN.append(("controls skipped on request and Lean missing: must be qualified, not a full pass", ("qualified", None), _f))

def _f(pkg, d): return {"LEAN": "/nonexistent/lean"}
SCEN.append(("explicit full run without Lean, from an empty output directory", ("full_pass_lean_skipped", None), _f))

# ------------------------------------------------ rc4: false-success states found by the rc3 re-audit
def base_json(name): return json.loads(open(os.path.join(BASE, name), encoding="utf-8").read())
def emit(text, rc=0, err="", extra=""):
    """A fake checker that prints exactly `text` (and optionally `err` on stderr) and exits with rc."""
    return f"import sys, json, shutil\n{extra}sys.stdout.write({text!r})\nsys.stderr.write({err!r})\nsys.exit({rc})\n"
AUTCOPY = "a=sys.argv; i=a.index('--aut-json'); shutil.copyfile({!r}, a[i+1])\n"
def fake_layouts(pkg, text, aut_src=None):
    replace(pkg, "checks/check_layouts.py", emit(text, extra=AUTCOPY.format(aut_src or os.path.join(BASE, "aut.json"))))
NOCTL = {"SKIP_HASH": "1", "SKIP_NEGATIVE": "1"}

def _f(pkg, d):
    o = base_json("2-layouts.out"); o["per_type"]["C6"]["mass_from_list"] = 0; o["per_type"]["C6"]["labelled_count"] = 0
    fake_layouts(pkg, json.dumps(o) + "\n"); return NOCTL
SCEN.append(("re-audit 1: both C6 mass fields set to zero, exit 0", ("fail", "2-layouts"), _f))
def _f(pkg, d):
    replace(pkg, "checks/check_manuscript_consistency.py", emit("ALL_OK\n")); return NOCTL
SCEN.append(("re-audit 2: manuscript output containing only ALL_OK, exit 0", ("fail", "5b-manuscript"), _f))
def _f(pkg, d):
    good = open(os.path.join(BASE, "5b-manuscript.out"), encoding="utf-8").read()
    replace(pkg, "checks/check_manuscript_consistency.py", emit("FAIL census mismatch\n" + good)); return NOCTL
SCEN.append(("re-audit 3: contradictory failure line followed by a valid result, exit 0", ("fail", "5b-manuscript"), _f))
def _f(pkg, d):
    good = open(os.path.join(BASE, "3-certificates.out"), encoding="utf-8").read()
    replace(pkg, "checks/check_certs.py", emit(good.replace('"records": 267', '"records": 0, "records": 267', 1))); return NOCTL
SCEN.append(("re-audit 4: duplicate JSON key with conflicting record counts, exit 0", ("fail", "3-certificates"), _f))
def _f(pkg, d):
    good = open(os.path.join(BASE, "6-controls.out"), encoding="utf-8").read()
    replace(pkg, "checks/negative_controls.py", emit(good, extra="open(sys.argv[1], 'w').write('{}\\n')\n")); return {"SKIP_HASH": "1"}
SCEN.append(("re-audit 5: per-test control log containing only an empty JSON object, exit 0", ("fail", "6-controls"), _f))
def _f(pkg, d):
    o = base_json("5-hand-proofs.out"); o["checks"] = [dict(o["checks"][0], id=k + 1) for k in range(40)]
    replace(pkg, "checks/check_hand_proofs.py", emit(json.dumps(o, ensure_ascii=False) + "\n")); return NOCTL
SCEN.append(("re-audit 6: forty identical hand-proof checks, exit 0", ("fail", "5-hand-proofs"), _f))
def _f(pkg, d):
    a = json.load(open(os.path.join(BASE, "aut.json"))); a["184"] = 1; f = os.path.join(d, "aut_bad.json"); json.dump(a, open(f, "w"))
    fake_layouts(pkg, open(os.path.join(BASE, "2-layouts.out"), encoding="utf-8").read(), f); return NOCTL
SCEN.append(("automorphism file disagrees with the census output, exit 0", ("fail", "2-layouts"), _f))
def _f(pkg, d):
    o = base_json("5b-manuscript.out")
    for c in o["comparisons"]:
        if c["id"] == "A.aut_order": c["printed"] = c["computed"] = 1
    replace(pkg, "checks/check_manuscript_consistency.py", emit(json.dumps(o) + "\n")); return NOCTL
SCEN.append(("manuscript result consistent with itself but not with the census stage, exit 0", ("fail", "5b-manuscript"), _f))
def _f(pkg, d):
    good = open(os.path.join(BASE, "4-constructions.out"), encoding="utf-8").read()
    replace(pkg, "checks/check_constructions.py", emit(good, err="Traceback (most recent call last):\n")); return NOCTL
SCEN.append(("valid result with a traceback on stderr, exit 0", ("fail", "4-constructions"), _f))
def _f(pkg, d):
    rows = open(os.path.join(BASE, "controls_per_test.jsonl"), encoding="utf-8").read().splitlines()
    r0 = json.loads(rows[0]); r0["passed"] = False; r0["classification"] = "WRONG_REASON"; rows[0] = json.dumps(r0)
    good = open(os.path.join(BASE, "6-controls.out"), encoding="utf-8").read()
    replace(pkg, "checks/negative_controls.py", emit(good, extra=f"open(sys.argv[1], 'w').write({chr(10).join(rows) + chr(10)!r})\n"))
    return {"SKIP_HASH": "1"}
SCEN.append(("control summary claims success while one per-test record failed, exit 0", ("fail", "6-controls"), _f))
def _f(pkg, d):
    o = base_json("3-certificates.out"); del o["per_record"][5]
    replace(pkg, "checks/check_certs.py", emit(json.dumps(o) + "\n")); return NOCTL
SCEN.append(("certificate result with one per-record entry missing, exit 0", ("fail", "3-certificates"), _f))
def _f(pkg, d): return {"SKIP_NEGATIVE": "1", "SKIP_HASH": "1"}
SCEN.append(("skipped hash stage is reported as qualified, never as a full pass", ("qualified_hash", None), _f))

# ------------------------------------------------ rc5: substitutions found by the rc4 re-audit (findings A and B)
# Each fixture is rebuilt here from the valid baseline output (current schema). The expected outcome is fixed in
# this file (driver exit 1 at the named stage, no banner; the standalone final validator rejects the same evidence
# substituted into a complete run); it is not derived from the validator under test.
def ctl_rows(): return [json.loads(l) for l in open(os.path.join(BASE, "controls_per_test.jsonl"), encoding="utf-8").read().splitlines()]
def neg_row(rows, i): return next(r for r in rows if r["type"] == "negative" and r["id"] == i)
EVID = ("argv", "exit_code", "stderr", "reject_lines", "observed_codes", "changed_paths", "classification", "passed")
def a_skipped(rows):          # control 1 keeps id and name but carries control 2's evidence
    r1, r2 = neg_row(rows, 1), neg_row(rows, 2)
    for k in EVID: r1[k] = r2[k]
def a_adjacent(rows):         # control 43 keeps id, name and expected code but carries control 44's evidence
    r43, r44 = neg_row(rows, 43), neg_row(rows, 44)
    for k in EVID: r43[k] = r44[k]
def a_validator(rows):
    next(r for r in rows if r["type"] == "positive" and r["name"] == "certificates")["validated_as"] = "hand"
def a_nullclass(rows):
    next(r for r in rows if r["type"] == "self_test")["classification"] = None
def a_traceback(rows):
    r = neg_row(rows, 30); r["reject_lines"] = [r["reject_lines"][0] + " Traceback (most recent call last)"]
def a_blank(rows):
    r = neg_row(rows, 30); r["expected_paths"] = ""; r["changed_paths"] = [""]
def a_record(rows):
    r = neg_row(rows, 1); r["reject_lines"] = ["REJECT RATIONAL_IDENTITY_INVALID: record 192"]
A_FIX = [("A: control 1 carries control 2's evidence (skipped negative)", a_skipped),
         ("A: control 43 carries control 44's evidence (adjacent keys)", a_adjacent),
         ("A: certificate positive validated as the hand-proof stage", a_validator),
         ("A: self-test classification null", a_nullclass),
         ("A: traceback marker inside a rejection detail", a_traceback),
         ("A: blank target pattern with a blank changed path", a_blank),
         ("A: diagnostic names record 192 for the mutation of record 40", a_record)]
def ms_set(o, cid, value):
    for c in o["comparisons"]:
        if c["id"] == cid: c["printed"] = c["computed"] = value
def b_fix(cid, value):
    def f(o): ms_set(o, cid, value)
    return f
def b_swap(o):
    v = {c["id"]: c["computed"] for c in o["comparisons"]}
    for k in ("blocks", "coordinates", "leave_cycle"): ms_set(o, "A." + k, v["B." + k]); ms_set(o, "B." + k, v["A." + k])
def b_wrongcoords(o):
    v = next(c["computed"] for c in o["comparisons"] if c["id"] == "B.coordinates")
    ms_set(o, "B.coordinates", [v[0]] * 13)
B_FIX = [("B: B.coordinates empty on both sides", b_fix("B.coordinates", [])),
         ("B: census.proposition_4_1 false on both sides", b_fix("census.proposition_4_1", False)),
         ("B: certs.forced_total 0 on both sides", b_fix("certs.forced_total", 0)),
         ("B: certs.parameter_counts [267, 0] on both sides", b_fix("certs.parameter_counts", [267, 0])),
         ("B: certs.forced_total false on both sides", b_fix("certs.forced_total", False)),
         ("B: correctly sized but wrong coordinate list for B", b_wrongcoords),
         ("B: layouts A and B swapped (blocks, coordinates, leave)", b_swap),
         ("D: A.aut_order given as the float 3.0 on both sides", b_fix("A.aut_order", 3.0))]

def controls_text(mutate):
    rows = ctl_rows(); mutate(rows); return "".join(json.dumps(r) + "\n" for r in rows)
def manuscript_text(mutate):
    o = base_json("5b-manuscript.out"); mutate(o); return json.dumps(o) + "\n"
for name, m in A_FIX:
    def _f(pkg, d, m=m):
        good = open(os.path.join(BASE, "6-controls.out"), encoding="utf-8").read()
        replace(pkg, "checks/negative_controls.py", emit(good, extra=f"open(sys.argv[1], 'w').write({controls_text(m)!r})\n")); return {"SKIP_HASH": "1"}
    SCEN.append((name + ", exit 0", ("fail", "6-controls"), _f))
for name, m in B_FIX:
    def _f(pkg, d, m=m):
        replace(pkg, "checks/check_manuscript_consistency.py", emit(manuscript_text(m))); return NOCTL
    SCEN.append((name + ", exit 0", ("fail", "5b-manuscript"), _f))
# the same evidence substituted into a complete copy of the baseline run must be rejected by the final validator
SUBST = [(n, "controls_per_test.jsonl", (lambda m: lambda: controls_text(m))(m)) for n, m in A_FIX] + \
        [(n, "5b-manuscript.out", (lambda m: lambda: manuscript_text(m))(m)) for n, m in B_FIX]

def judge(expect, rc, out):
    kind, stage = expect
    if kind == "fail":
        return rc == 1 and f"VERIFICATION FAILED at stage '{stage}'" in out and not banner(out)
    if kind == "fail_nostage":
        return rc != 0 and not banner(out)
    if kind == "qualified":
        return rc == 3 and "PASSED WITH SKIPPED STAGES: controls" in out and not banner(out) and "7-lean: SKIPPED" in out
    if kind == "qualified_hash":
        return rc == 3 and "PASSED WITH SKIPPED STAGES" in out and "hashes" in out and not banner(out)
    if kind == "full_pass_lean_skipped":
        return rc == 0 and "ALL REQUIRED CHECKS PASSED.  (Lean stage: SKIPPED" in out and "NOTE: the optional Lean stage did not run" in out and "6-controls: PASSED" in out and "9-final-validation: PASSED" in out
    return False

def main():
    # the replay uses only the archived baseline run: it must be complete and valid before any scenario runs
    need = ["1-counts.out", "2-layouts.out", "3-certificates.out", "4-constructions.out", "5-hand-proofs.out",
            "5b-manuscript.out", "6-controls.out", "aut.json", "controls_per_test.jsonl"]
    miss = [f for f in need if not os.path.isfile(os.path.join(BASE, f))]
    if miss: print(f"BASELINE INCOMPLETE: {BASE} lacks {miss}"); return 1
    v = subprocess.run([sys.executable, "-I", os.path.join(ROOT, "checks", "validate_outputs.py"), "final", BASE, "ran",
                        "ran" if os.path.isfile(os.path.join(BASE, "7-lean.out")) else "skipped", "ran"], capture_output=True, text=True)
    if v.returncode != 0: print("BASELINE INVALID: " + v.stdout.strip()); return 1
    print("baseline: " + v.stdout.strip(), flush=True)
    res = []
    for name, expect, f in SCEN:
        with tempfile.TemporaryDirectory() as d:
            pkg = copy_pkg(d); env = f(pkg, d); rc, out = run(pkg, env, d)
            ok = judge(expect, rc, out)
            res.append({"scenario": name, "intended": {"fail": "rejected at the named stage, exit 1, no success or theorem banner",
                        "fail_nostage": "nonzero exit, no banner", "qualified": "exit 3, qualified summary, no banner",
                        "qualified_hash": "exit 3, hashes listed as skipped, no banner",
                        "full_pass_lean_skipped": "exit 0, Lean reported as skipped, final validation passed"}[expect[0]],
                        "expected": list(expect), "exit_code": rc, "success_banner_printed": banner(out), "passed": ok,
                        "output_tail": out.strip().splitlines()[-8:]})
            print(("PASS " if ok else "FAIL ") + name + f"  (exit {rc})", flush=True)
    lean = "ran" if os.path.isfile(os.path.join(BASE, "7-lean.out")) else "skipped"
    sub = []
    for name, fname, text in SUBST:
        with tempfile.TemporaryDirectory() as d:
            run_dir = os.path.join(d, "run"); shutil.copytree(BASE, run_dir)
            open(os.path.join(run_dir, fname), "w", encoding="utf-8", newline="\n").write(text())
            v = subprocess.run([sys.executable, "-I", os.path.join(ROOT, "checks", "validate_outputs.py"), "final", run_dir, "ran", lean, "ran"],
                               capture_output=True, text=True)
            ok = v.returncode == 1 and v.stdout.startswith("INVALID final")
            sub.append({"substitution": name, "file": fname, "intended": "final validator exit 1 (INVALID)",
                        "exit_code": v.returncode, "validator_output": v.stdout.strip()[:300], "passed": ok})
            print(("PASS " if ok else "FAIL ") + "final-validator substitution: " + name, flush=True)
    summary = {"n_scenarios": len(res), "n_final_substitutions": len(sub),
               "ALL_OK": all(r["passed"] for r in res) and all(r["passed"] for r in sub)}
    if LOG:
        with open(LOG, "w", encoding="utf-8", newline="\n") as fh: json.dump({"scenarios": res, "final_validator_substitutions": sub, "summary": summary}, fh, indent=1)
    print(json.dumps(summary)); return 0 if summary["ALL_OK"] else 1

if __name__ == "__main__":
    sys.exit(main())
