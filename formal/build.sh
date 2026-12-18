#!/usr/bin/env bash
# Rebuild and kernel-check the whole formalization from scratch.
# Requires: Lean v4.37.0 on PATH and a built Mathlib (commit 6766d27c57404d1449a7a0d5e1da2e2ed0dace05)
# whose .olean files are on LEAN_PATH, e.g.
#   M=/path/to/mathlib4/.lake; LP=$M/build/lib/lean
#   for p in $M/packages/*; do LP=$LP:$p/.lake/build/lib/lean; done
#   export LEAN_PATH=$LP:$(pwd)/.build
# Peak memory of a single search-chunk file is about 12 GB; JOBS controls parallelism.
set -euo pipefail
cd "$(dirname "$0")"
JOBS=${JOBS:-2}
mk() { mkdir -p ".build/$(dirname "$1")"; lean -o ".build/${1%.lean}.olean" "$1"; }
export -f mk
for f in TL/Poly TL/Plan TL/Realize TL/Cert; do mk $f.lean; done
ls TL/Certs/*.lean | xargs -P "$JOBS" -n 1 bash -c 'mk "$0"'
for f in TL/Search TL/SearchSound; do mk $f.lean; done
ls TL/SData/*.lean | xargs -P "$JOBS" -n 1 bash -c 'mk "$0"'
mk TL/STree.lean
ls TL/SChk/*.lean | xargs -P "$JOBS" -n 1 bash -c 'mk "$0"'
for f in TL/CAll TL/SAll TL/Bridge TL/Geo TL/Main TL/Uniq TL/UData TL/UMat TL/Unique; do mk $f.lean; done
cat > .build/Axioms.lean <<'X'
import TL.Unique
#print axioms TL.main_theorem
#print axioms TL.uniqueness
#print axioms TL.structure_facts
#print axioms TL.prime_field_model
X
lean .build/Axioms.lean
