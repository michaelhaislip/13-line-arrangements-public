# From-scratch build of the Lean formalization, release v1.0.0

- **Date:** 2026-12-18, 09:06:46Z to 10:02:50Z.
- **Command:** `JOBS=1 bash formal/build.sh`, starting with no `formal/.build/` directory. Every file of `formal/TL/` was compiled and kernel-checked in dependency order.
- **Toolchain:** Lean 4.37.0 (official release binary). Mathlib at commit `6766d27c57404d1449a7a0d5e1da2e2ed0dace05`, built from source in the same session (`lake build` of the imported modules; 4,249 build jobs).
- **Machine:** Linux x86_64, 4 cores, 15 GB RAM.
- **Result:** exit status 0. Wall time 56 min 4 s; 54 min 18 s user CPU time. The log has linter warnings only (unused simp arguments, deprecated names); it contains no errors.
- **Axioms** (`AXIOMS.txt`, the last step of `build.sh`):
  ```
  'TL.main_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
  'TL.uniqueness' depends on axioms: [propext, Classical.choice, Quot.sound]
  'TL.structure_facts' depends on axioms: [propext, Classical.choice, Quot.sound]
  'TL.prime_field_model' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
- `build.log` is the complete console output.
