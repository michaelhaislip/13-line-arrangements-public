# Lean formalization

Kernel-checked Lean 4 proof (v4.37.0, Mathlib 6766d27c) of the main theorem. No `sorry`, no
`native_decide`, no project axioms. `#print axioms` gives only `propext`, `Classical.choice`
and `Quot.sound` for every statement below. Run `build.sh` to rebuild everything from scratch;
the log of the from-scratch build for release v1.0.0 is in `../logs/lean_build/`.

Lines are points of the dual plane `ℙ K (Fin 3 → K)`. A point `p` is on line `ℓ i` iff
`p.orthogonal (ℓ i)`.

* `TL.main_theorem` (in `TL/Main.lean`), for any field `K`: there is an injective
  `ℓ : Fin 13 → ℙ K (Fin 3 → K)` with
  `{p | {i | p.orthogonal (ℓ i)}.ncard = 3}.encard = 24` iff `ringChar K = 7 ∨ ringChar K = 11`.
* `TL.uniqueness` (in `TL/Unique.lean`): in characteristic 7 or 11, any two such arrangements
  are related by a permutation of labels and a linear automorphism of `K³`, acting on line
  coordinates: `ℓ' (σ i) = G • ℓ i`.
* `TL.structure_facts`: every such arrangement has no point on 4 or more lines, and exactly 6
  points on exactly 2 lines.
* `TL.prime_field_model`: in characteristic 7 or 11, every such arrangement is equivalent, in
  the same sense, to one with integer line coordinates.

## Proof chain

1. `Bridge`: incidence counting turns an arrangement into an abstract configuration (`Config`).
   It also proves there are no 4-fold points (by a parity argument) and that there are exactly
   6 uncovered pairs.
2. `Search`, `SearchSound`, `SData`, `STree`, `SChk`, `SAll`: a checked isomorphism-merged
   search tree of 10,201 nodes. It proves that every `Config` is isomorphic to one of the 267
   census layouts.
3. `Poly`, `Plan`, `Realize`, `Cert`, `Certs`, `CAll`: plan soundness and the elimination
   certificates (checked by Kronecker substitution). Each layout either has no realization or
   forces `7 = 0` (layout 184) or `11 = 0` (layout 192).
4. `Geo`, `Main`: explicit integer constructions mod 7 and mod 11, and the count of exactly 24
   triple points.
5. `Uniq`, `UData`, `UMat`, `Unique`: new mod-p ideal-membership certificates. They force the
   plan parameters to `(s,t) = (1,-2)` in characteristic 7 and `(-3,-4)` in characteristic 11.
   This gives uniqueness after frame normalization.

## What is not formalized, and differences in form

* The corollary T₃(13) = 24 (it also needs the upper bound of Kühne–Szemberg–Tutaj-Gasińska) and the
  affine variant (manuscript Remark 3.2).
* That the 267 census layouts are pairwise non-isomorphic, their counts by leave type and their
  automorphism orders; the proof only needs that every configuration is isomorphic to one of them.
* `TL.uniqueness` gives a linear automorphism `G` of `K³` acting on the dual coordinates of the
  lines. The induced projective transformation of the plane (the inverse transpose of `G`) is not
  formalized.
* `K : Type`: fields in higher universes are not covered.
* The census and the two realizable layouts are handled by other certified computations than in
  the written proof (the search tree, and the mod-p certificates of `Uniq`/`UData`); the written
  §§4 and 6 are corroborated, not literally formalized.
* The explicit coordinates in `Main.lean` differ from those printed in manuscript §3; both realize
  layouts 184 and 192.

Trusted: the Lean kernel and elaborator, and the Mathlib definitions used in the statements
(`Projectivization`, `orthogonal`, `ringChar`, `Set.ncard`, `Set.encard`,
`LinearMap.GeneralLinearGroup` and its action).

## Building

1. Lean v4.37.0 (`lean-4.37.0-linux.tar.zst` from the Lean 4 GitHub releases, or via `elan`).
2. Mathlib at commit `6766d27c57404d1449a7a0d5e1da2e2ed0dace05`. Either fetch the prebuilt cache
   (`lake exe cache get`) or build only the modules this proof imports:
   ```
   git clone https://github.com/leanprover-community/mathlib4.git && cd mathlib4
   git checkout 6766d27c57404d1449a7a0d5e1da2e2ed0dace05
   lake build $(grep -h '^import Mathlib' -r /path/to/formal/TL | sort -u | cut -d' ' -f2)
   ```
   (4,249 build jobs including dependencies; about 1 to 1.5 hours on 4 cores).
3. Set `LEAN_PATH` as described at the top of `build.sh`, then `JOBS=2 bash build.sh`. The
   formalization itself took 56 minutes on one core in the v1.0.0 build. Search-chunk files can
   need several GB of memory each (up to about 12 GB was observed during development), so keep
   `JOBS` small. The last step prints the axioms of the four theorems.

## Provenance of the data

`gen/` holds the Python scripts that generated the certificate and search data (provenance
only, with hard-coded paths). The data's correctness is checked in Lean.
