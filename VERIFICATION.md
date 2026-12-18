# Verifying the computational package

This describes `verify_all.sh`, the route to the theorem that does not use the Lean formalization: written lemmas (paper §§2, 5, 6) plus finite computations checked by standalone programs. The formal proof is described in manuscript §8 and `formal/README.md`.

## What you have to trust on this route

| Part of the proof | How it is checked | Trust needed |
|---|---|---|
| Duality, pair-count reduction, frame lemma, sequential determination, certificate soundness (paper §§2, 5) | Short written proofs, reviewed by independent AI agents, not by a human expert. Not checked by these programs; formalized in Lean (`formal/`) | Read the paper |
| Census: exactly 267 layouts (paper §4) | `checks/count_decomp.c` counts labelled systems (C99, 44 lines); `checks/check_layouts.py` checks validity, non-isomorphism, automorphisms and the orbit-counting identity. Two of the three counts also agree with the classical STS(13) census | Two small programs |
| 265 layouts are not realizable over any field (paper §§5, 7) | `checks/check_certs.py`: standard library only, exact int/Fraction arithmetic. It validates the record schema, recomputes every polynomial from the plan, derives the uncovered primes itself and rejects any mismatch with the declared exceptions | One small program |
| Layouts 184 and 192 only in characteristic 7 and 11 respectively (paper §6) | Hand proofs; every formula is re-derived by `checks/check_hand_proofs.py`. `check_certs.py` gives the same answer independently | Read the paper, or one small program |
| Existence (paper §3) | `checks/check_constructions.py` (286 determinants mod p); also kernel-checked in Lean 4.26.0 core with no axioms (`lean/Constructions.lean`) | Any one of: hand check, Python, Lean |


## Requirements

- **Verification:**
  - Bash ≥ 4, GNU coreutils (`sha256sum`, `mktemp`) and `cmp` (usually from diffutils);
  - Python ≥ 3.9 (standard library only). `verify_all.sh` sets `PYTHONUTF8=1` and runs every Python program in isolated mode (`-I`), which ignores `PYTHONPATH` and the other `PYTHON*` environment variables; select the interpreter with `PYTHON=/path/to/python3`. The Lean file is written as bytes, so its regeneration does not depend on the locale;
  - a C99 compiler (set `CC` to override `cc`);
  - a writable `logs/` directory and a `TMPDIR` that allows executing binaries (the counting program is compiled there).
  - Optional: Lean 4.26.0, core only, no Mathlib. The stage requires the four theorems to depend on no axioms, which holds with Lean 4.26.0; newer versions (for example 4.37.0) report the standard axioms for these `decide` proofs, and the stage then fails by design.
- **Line endings:** files must have LF line endings, which `.gitattributes` enforces on checkout. Our runs are on Linux. The Codex re-audit of rc3 ran it on Windows (Git Bash, `core.autocrlf=true`) with all hashes matching; macOS has not been tested.
- **Regenerating the certificates** (not needed for verification):
  - SymPy 1.14;
  - Singular 4.3.2.
- **Regenerating the census:**
  - python-igraph 1.0.0;
  - python-sat 1.9.dev27 (CaDiCaL 1.9.5) for the cross-check.
- **Tested on:** Ubuntu 24.04, Python 3.13, gcc 13.3.0, Lean 4.26.0 (Lean 4.37.0 for `formal/`).

## How to run

```
bash verify_all.sh                 # about 2 minutes, plus about 3 minutes of negative controls (4 cores)
SKIP_NEGATIVE=1 bash verify_all.sh # without the negative controls (exit 3, not a full pass)
LEAN=/path/to/lean bash verify_all.sh
python3 -I checks/test_verify_all.py logs/verify_all/<archived run> LOG.json  # 42 failure injections + 15 final-validator substitutions (about 12 minutes)
```

Exit codes: **0** means that every *required* stage passed. Lean is optional: exit 0 does not say whether it ran, so read the line `ALL REQUIRED CHECKS PASSED.  (Lean stage: PASSED)` or `7-lean` in `SUMMARY.json`. If Lean is absent the banner says `SKIPPED` and adds a note that the kernel check of the constructions is not part of the result. **3** means that the hash or control stage was deliberately skipped (`SKIP_HASH`, `SKIP_NEGATIVE`); this is not a full verification and no theorem banner is printed. **1** means that a stage failed: the script prints `VERIFICATION FAILED at stage '…'` and `THEOREM NOT CONFIRMED`. If the run directory itself cannot be created, the script stops earlier with a shell error and a nonzero exit, and no stage summary exists.

**Output contract.** Every checker either exits 0 and prints exactly one JSON line (its complete result: every layout, record, construction, check or comparison) with nothing on stderr, or exits 2 and prints only `REJECT CODE: detail` lines. `checks/validate_outputs.py` enforces this after every stage: it rejects duplicate JSON keys, unknown or missing fields, missing or repeated records, and contradictory output; it recomputes the census masses from the 267 automorphism orders and the copy counts, the residual primes from each record's D and modular primes, and the control summary from the per-test records; it requires every compared manuscript value to equal the value derived from the data files; it judges every control row against the reviewed expectations in `checks/control_spec.json`; and it cross-checks stages against each other and against the input files. After the last stage a final validation re-checks the whole run directory (every required artifact present, every stage valid, stages mutually consistent); the success banner is printed only after it passes. Each run writes to a new directory `logs/verify_all/run-<UTC time>-<pid>/`; an existing directory is never reused. The data hashes are checked before and after the run.

## Expected output (key lines)

```
N(C6)=10442880  N(2C3)=9072000  N(bowtie)=12096000
VALID layouts
VALID certs
VALID constructions
VALID hand
VALID manuscript
VALID controls            (89 negative, 5 positive, 28 harness self-tests)
VALID lean
VALID final: counts layouts certs constructions hand manuscript controls lean
ALL REQUIRED CHECKS PASSED.  (Lean stage: PASSED)
```

The complete results are in the run directory (for example `3-certificates.out` lists every record). Each negative control has a fixed, reviewed expectation in `checks/control_spec.json`: the checker invocation, the exact set of reason codes, required diagnostic details (for example the record number) and the part of the input it must change; it passes only if the checker exits 2, prints only rejection lines with exactly those codes, and the harness confirms that the intended part changed. A crash, a timeout, output on stderr, a merely similar code or an extra code counts as a failure of the control.

## Limits of the verification software

- The checkers use exact arithmetic but are not formally verified. (The theorem itself is formalized separately in `formal/`; that proof does not use these programs.)
- The validator, the controls and the failure-injection tests guard against the specific failure modes they name. They are not a general guarantee that the driver detects every malformed or substituted output.
- The live control harness and the archived-evidence validator share one judging function (`validate_outputs.judge_control`), so a defect there would affect both. The fault-injection tests in `checks/test_verify_all.py` have fixed expected outcomes that do not come from that function.
- The archived positive controls keep their raw output and are re-validated; archived negative controls keep their complete rejection output and changed paths, but the mutated temporary inputs themselves are not archived.
- The manuscript comparison covers only named TeX fields; prose, displayed derivations and the PDF are not compared automatically. The PDF is rebuilt from `main.tex` for each release.
- `SUMMARY.json`, the `.validation` sidecars and the console capture are written after or beside the validated data; the final validator does not certify them.
- Tested on Linux; Windows was exercised by the Codex audits; macOS has not been tested.

## Archived evidence

- `logs/verify_all/run-*/`: the complete run of `verify_all.sh` for release v1.0.0, with Lean (every stage's output, validation sidecars, `SUMMARY.json`).
- `logs/test_verify_all_rc5.json`: the failure-injection results of the driver (42 scenarios and 15 substitutions, all with the expected outcome), recorded on the final revision of the checkers, which are unchanged in this release.
- `logs/regenerate_census_rc3.log`, `logs/crosscheck_rc3.log`, `logs/regenerate_certs_rc3.log`, `logs/gen_certs.log`, `logs/bruteforce_small_fields_rc3.log`: regeneration of the census and the certificates from scratch, the first generation pass, and the small-field search (paper §9); see `REPRODUCING.md` and `evidence/CHAR2_RECONCILIATION.md`.

Labels: `TC01-F` is the internal project code of this work and appears in some file headers. Before v1.0.0 the package went through release candidates rc2–rc5, and some log file names and comments keep those labels. The mathematical inputs (layouts, constructions, certificates, counter) are byte-identical across rc2–rc5 and v1.0.0.
