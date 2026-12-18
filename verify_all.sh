#!/usr/bin/env bash
# One-command verification of: "13 lines with exactly 24 triple points exist over a field K
# iff char K is 7 or 11" (manuscript/main.tex).
#
# Requirements: bash >= 4, python3 >= 3.9 (standard library only), a C99 compiler (cc/gcc/clang),
# GNU-compatible sha256sum, cmp, mktemp, and a writable logs/ directory plus an executable
# temporary directory ($TMPDIR). Lean 4 is optional (LEAN=/path/to/lean).
# Runtime: about 2 minutes for the checks plus about 3 minutes for the controls (4 cores).
#
# Every stage runs into a NEW per-run directory logs/verify_all/run-<UTC time>-<pid>/; nothing from an
# earlier run is read. Every command's exit status is checked, and its structured output is validated
# by checks/validate_outputs.py (exact expected values, not a text search). The final banner is
# printed only if every REQUIRED stage ran and passed. Optional/skipped stages are listed explicitly.
# Exit 0 means that every required stage passed; it does NOT say whether the optional Lean stage ran.
# Read "Lean stage:" in the banner or "7-lean" in SUMMARY.json for that.
#   SKIP_NEGATIVE=1  skip the control harness  -> result is "PASSED WITH SKIPPED STAGES" (not a full pass)
#   SKIP_HASH=1      skip the manifest check (for failure-injection tests only) -> also qualified
#   no Lean found    the Lean stage is optional and reported as skipped
# Exit status: 0 = all required stages passed (Lean may be PASSED or SKIPPED); 3 = passed with skipped
# required-by-default stages (hashes or controls; not a full verification); 1 = failure.
# Every checker follows one output contract (one JSON result line + exit 0, or only REJECT lines + exit 2,
# stderr empty); checks/validate_outputs.py defines and enforces it, and a final validation of the whole run
# directory (stage 9) must pass before any success banner is printed.
# If the run directory itself cannot be created, the script stops before any stage with a shell error and
# a nonzero exit; no SUMMARY.json exists in that case.
set -euo pipefail
cd "$(dirname "$0")"
PY="${PYTHON:-python3}"
CC="${CC:-cc}"
LEAN="${LEAN:-lean}"
export PYTHONIOENCODING=utf-8 PYTHONUTF8=1 LC_ALL=C

mkdir -p logs/verify_all
RUN="logs/verify_all/run-$(date -u +%Y%m%dT%H%M%SZ)-$$"
mkdir "$RUN"                                  # fails if it already exists: never reuse a directory
declare -a STAGE_NAMES=() STAGE_STATUS=()
FAILED=0; SKIPPED_REQUIRED=()

record() { STAGE_NAMES+=("$1"); STAGE_STATUS+=("$2"); echo "   -> $1: $2"; }
fail_now() {
  record "$1" "FAILED ($2)"; FAILED=1
  summary; echo; echo "VERIFICATION FAILED at stage '$1': $2"; echo "THEOREM NOT CONFIRMED"; exit 1
}
summary() {
  {
    echo "{"
    echo "  \"run_dir\": \"$RUN\","
    echo "  \"stages\": {"
    local n=${#STAGE_NAMES[@]}
    for ((i=0; i<n; i++)); do
      sep=","; [ $((i+1)) -eq "$n" ] && sep=""
      echo "    \"${STAGE_NAMES[$i]}\": \"${STAGE_STATUS[$i]}\"$sep"
    done
    echo "  }"
    echo "}"
  } > "$RUN/SUMMARY.json.tmp" && mv "$RUN/SUMMARY.json.tmp" "$RUN/SUMMARY.json"
}
# run_stage NAME VALIDATOR_STAGE CMD... : stdout -> $RUN/NAME.out, stderr -> $RUN/NAME.err
run_stage() {
  local name="$1" vstage="$2"; shift 2
  echo; echo "== $name"
  local rc=0
  "$@" > "$RUN/$name.out" 2> "$RUN/$name.err" || rc=$?
  [ "$rc" -eq 0 ] || { tail -n 5 "$RUN/$name.out" "$RUN/$name.err" || true; fail_now "$name" "exit status $rc"; }
  if [ -n "$vstage" ]; then
    local vrc=0
    "$PY" -I checks/validate_outputs.py stage "$vstage" "$RUN" > "$RUN/$name.validation" || vrc=$?
    cat "$RUN/$name.validation"
    [ "$vrc" -eq 0 ] || fail_now "$name" "invalid structured output"
  fi
  record "$name" "PASSED"
}

echo "Run directory: $RUN"

# 0. manifest
if [ "${SKIP_HASH:-0}" = "1" ]; then
  echo; echo "== 0-hashes"; record "0-hashes" "SKIPPED (SKIP_HASH=1)"; SKIPPED_REQUIRED+=("hashes")
else
  run_stage "0-hashes" "" sha256sum -c --strict --quiet SHA256SUMS
fi

# 1. decomposition counts (binary built outside the package: some mounts forbid executing files)
BIN=$(mktemp -d)
trap 'rm -rf "$BIN"' EXIT
echo; echo "== 1-counts"
"$CC" -O2 -std=c99 -o "$BIN/count_decomp" checks/count_decomp.c > "$RUN/1-compile.out" 2>&1 || fail_now "1-counts" "compile failed"
N_C6=$("$BIN/count_decomp" 0 1 1 2 2 3 3 4 4 5 5 0)  || fail_now "1-counts" "count C6 failed"
N_2C3=$("$BIN/count_decomp" 0 1 1 2 2 0 3 4 4 5 5 3) || fail_now "1-counts" "count 2C3 failed"
N_BOW=$("$BIN/count_decomp" 0 1 1 2 2 0 0 3 3 4 4 0) || fail_now "1-counts" "count bowtie failed"
echo "$N_C6 $N_2C3 $N_BOW" > "$RUN/1-counts.out"; : > "$RUN/1-counts.err"
"$PY" -I checks/validate_outputs.py stage counts "$RUN" > "$RUN/1-counts.validation" || { cat "$RUN/1-counts.validation"; fail_now "1-counts" "unexpected counts"; }
echo "N(C6)=$N_C6  N(2C3)=$N_2C3  N(bowtie)=$N_BOW"; record "1-counts" "PASSED"

run_stage "2-layouts" layouts "$PY" -I checks/check_layouts.py data/layouts13_24.txt "$N_C6" "$N_2C3" "$N_BOW" --aut-json "$RUN/aut.json"
[ -s "$RUN/aut.json" ] || fail_now "2-layouts" "automorphism file not written"
run_stage "3-certificates" certs "$PY" -I checks/check_certs.py data/layouts13_24.txt certificates/elim_certs.jsonl
run_stage "4-constructions" constructions "$PY" -I checks/check_constructions.py data/layouts13_24.txt data/constructions.json
run_stage "5-hand-proofs" hand "$PY" -I checks/check_hand_proofs.py data/layouts13_24.txt
run_stage "5b-manuscript" manuscript "$PY" -I checks/check_manuscript_consistency.py manuscript/main.tex data/layouts13_24.txt \
  data/constructions.json certificates/elim_certs.jsonl "$N_C6" "$N_2C3" "$N_BOW" "$RUN/aut.json"

echo; echo "== 5c-lean-regeneration"
grc=0; "$PY" -I src/gen_lean.py data/layouts13_24.txt data/constructions.json > "$RUN/Constructions.regenerated.lean" || grc=$?
[ "$grc" -eq 0 ] || fail_now "5c-lean-regeneration" "generator exit status $grc"
[ -s "$RUN/Constructions.regenerated.lean" ] || fail_now "5c-lean-regeneration" "generator wrote nothing"
cmp -s "$RUN/Constructions.regenerated.lean" lean/Constructions.lean || fail_now "5c-lean-regeneration" "lean/Constructions.lean differs from the data"
echo "identical"; record "5c-lean-regeneration" "PASSED"

if [ "${SKIP_NEGATIVE:-0}" = "1" ]; then
  echo; echo "== 6-controls"; record "6-controls" "SKIPPED (SKIP_NEGATIVE=1)"; SKIPPED_REQUIRED+=("controls")
else
  run_stage "6-controls" controls "$PY" -I checks/negative_controls.py "$RUN/controls_per_test.jsonl"
  [ -s "$RUN/controls_per_test.jsonl" ] || fail_now "6-controls" "per-test log not written"
fi

if command -v "$LEAN" >/dev/null 2>&1; then
  run_stage "7-lean" lean "$LEAN" lean/Constructions.lean; LEAN_STATUS="PASSED"
else
  echo; echo "== 7-lean"; record "7-lean" "SKIPPED (optional; Lean not found)"; LEAN_STATUS="SKIPPED (optional; Lean not found)"
fi

# The package must be unchanged by the run itself
if [ "${SKIP_HASH:-0}" != "1" ]; then
  run_stage "8-hashes-after" "" sha256sum -c --strict --quiet SHA256SUMS
fi

# Final validation: completeness of every required artifact, then every stage again, then cross-stage consistency.
echo; echo "== 9-final-validation"
CTRL=ran; [ "${SKIP_NEGATIVE:-0}" = "1" ] && CTRL=skipped
LRAN=ran; [ "$LEAN_STATUS" = "PASSED" ] || LRAN=skipped
HRAN=ran; [ "${SKIP_HASH:-0}" = "1" ] && HRAN=skipped
frc=0; "$PY" -I checks/validate_outputs.py final "$RUN" "$CTRL" "$LRAN" "$HRAN" > "$RUN/9-final-validation.out" 2>&1 || frc=$?
cat "$RUN/9-final-validation.out"
[ "$frc" -eq 0 ] || fail_now "9-final-validation" "the evidence of the run is incomplete or inconsistent"
record "9-final-validation" "PASSED"

summary
echo
if [ "${#SKIPPED_REQUIRED[@]}" -gt 0 ]; then
  echo "PASSED WITH SKIPPED STAGES: ${SKIPPED_REQUIRED[*]}  (this is NOT a full verification)"
  echo "Summary: $RUN/SUMMARY.json"
  exit 3
fi
echo "ALL REQUIRED CHECKS PASSED.  (Lean stage: $LEAN_STATUS)"
if [ "$LEAN_STATUS" != "PASSED" ]; then
  echo "NOTE: the optional Lean stage did not run, so the kernel check of the four explicit constructions is not part of this result."
fi
echo "Theorem: an arrangement of 13 lines with exactly 24 triple points exists over a field K"
echo "if and only if char K = 7 (layout 184) or char K = 11 (layout 192)."
echo "(The computations above support the theorem together with the written arguments of manuscript"
echo " Sections 2, 5 and 6, which are not machine-checked.)"
echo "Summary: $RUN/SUMMARY.json"
