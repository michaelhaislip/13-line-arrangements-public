# Independent verification report: TC01-F

Verifier: an independent agent session (Claude Opus 5.5). It did not produce the claim and did not read `checks/check_certs.py` code or `records/ADVERSARIAL_AUDIT.md` until its own checker and conclusions were done. It made no external communication and published nothing. All scratch work is in `/tmp/indep/`. The important scripts are copied to `handoff/independent_code/`. No existing package file was modified. `verify_all.sh` was run on a copy in `/tmp/indep/pkg/`, because it writes into `logs/`.

## Overall verdict

**The mathematics: no error found.** The proof skeleton, the hand proofs, the census, the certificates and the constructions all held up under independent re-implementation.

**The checker: error found.** `checks/check_certs.py` is unsound as a checker. It accepts three kinds of crafted certificate files, and with them it "proves" the false statement that layouts 184 and 192 are excluded in every characteristic (task 7). The shipped certificate file is not affected: my own checker, which closes these holes, accepts it with exactly the claimed result. Even so, this contradicts the audit's claim that coverage is "checked both ways". It should be fixed before anyone relies on `check_certs.py` alone.

| Task | Status |
|---|---|
| 1. Proof skeleton (§2, §5) | PASS (cosmetic remarks only) |
| 2. Hand proofs (§6), own sympy | PASS (one sign remark) |
| 3. Own certificate checker | PASS |
| 4. Own decomposition counter, census, Aut, orbit identity | PASS |
| 5. Constructions, own code | PASS |
| 6. `bash verify_all.sh` | PASS (Lean step skipped: lean not installed) |
| 7. Attack `check_certs.py` | FAIL for the checker: 3 wrongly accepted inputs found |
| 8. Novelty | PARTIAL: two web searches only; no prior answer found |

---

## Task 1: Proof skeleton. PASS

I read §2 (Lemma 2.1 Duality, Lemma 2.2 Reduction), §4 (orbit counting) and §5 (Lemma 5.1 Frame, Definition 5.2, Lemma 5.3 Sequential determination, Theorem 5.4, Remark 5.5), plus the proof of the Main Theorem.

**Lemma 2.2.**
- The count sum C(k,2)τ_k = 78 is correct.
- The τ4 = 1 parity argument is correct: τ2 = 0, so every line through P other than the 4-point line is a 3-point line, and 9 is odd.
- The leave analysis is correct. Each point has leave degree 12 − 2r, which is even. A 6-edge even graph is C6, 2C3 or a bowtie, since a 4-cycle would leave 2 edges.
- The converse is correct: blocks share at most one point, so two blocks on one line would put at least 5 points on it.

**Lemma 5.3.**
- The meet step is correct. Two distinct blocks through q share only q, so {x1,y1} and {x2,y2} are disjoint. One common line would then hold 5 points.
- The param step is correct: P_x ≠ P_y, so the representative αV_x + βV_y has β ≠ 0.
- Evaluation commutes with the cross product (a ring homomorphism).
- Parameters are fresh, so each param step can assign its value.

**Theorem 5.4.**
- Part (a) is fine.
- Part (b) is fine *provided* Q_i ∈ Z[s,t]. Integrality of Q_i matters. With N = φ·Q and Q having denominator d, φ could vanish in characteristic p | d while N does not. Example: N = s, φ = 2s. Both checkers enforce integrality, so this is not a gap.
- Constant φ is harmless.
- When some N ≡ 0, any φ with Q = 0 is allowed, but such a layout is excluded anyway by (a).

**Fields.** No step uses perfectness, cardinality or characteristic beyond what is stated. F2, F3 and imperfect fields need no special treatment.

**§4 copy counts.**
- c(C6) = 13·12·11·10·9·8/12 = 102960.
- c(2C3) = 1716·10 = 17160.
- c(bowtie) = 13·495·3 = 19305.

All three agree with `check_layouts.py`'s formulas. The orbit-stabiliser inequality and the equality criterion are correct.

**STS(13) remark.** Each block meets 15 others and is disjoint from 10, giving 130 disjoint pairs and 195 intersecting pairs. Both numbers are correct.

**Main Theorem.**
- The uniqueness up to relabelling is valid. Relabel to layout A or B, then apply the uniqueness of the labelled realization.
- t2 = 6 and "no point of multiplicity ≥ 4" follow from Lemma 2.2.
- KST's t3 counts points of *exactly* three lines, and KST's upper bound "no 25 or 26" (their Thm B(ii)) gives ≤ 24. I checked this on arXiv:2401.14766, reading only.

**Remark 3.2 (affine).** The bound 24q + 37 < q² + q + 1 holds for q ≥ 25, so q ≥ 49 is fine. My own search found no admissible point over F7 or F11 (`affine.py`), matching the remark.

Cosmetic remarks (not errors):
- `manuscript/main.tex:201` says count_decomp.c is "about 80 lines of C", and `README.md:20` says "80 lines". The file has **44** lines.
- `checks/count_decomp.c:6` has a garbled comment: "z > ... any".
- `data/constructions.json:215` and `:287` both say "normal form of manuscript Section 7 with t=3" and "…Section 7 with t=6". The hand proofs are in **Section 6**, and the char-7 proof uses **t = 4**. The point set itself is correct: with t = 4, P7 = (5:1:4) ~ (1:3:5).

## Task 2: Hand proofs, re-derived in sympy. PASS

Code: `independent_code/hand.py`. I recomputed every displayed vector by cross products from the frame, and every determinant.

**Layout A.**
- P10, P11 and P12 come out as stated, and det(P10,P11,P12) = 2.
- P7 = (t+1, 1, t), and det(P0,P1,P7) = t.
- P8, P9 and P3 match.
- det(0,3,7) = −2t(t−1)(t+1).
- det(4,9,11) = −2t(3t+2).
- det(3,8,12) = −2t(t²+t+1).
- 9(t²+t+1) = 7 when 3t = −2.
- With t = 4 over F7, the zero set of all 286 determinants equals the block set exactly.

**Layout B.**
- P10, P7, P8, P9, P11, P12 and P1 all match up to scalars.
- det(8,10,12) = −t(t³−t−1).
- det(1,9,11) = −(t²+t+1)(t²+3t+1).
- (t−3)(t²+3t+1) = t³ − 8t − 3.
- 49(…) = 11.
- With t = 6 over F11, the blocks are exact.

**Normalized vectors.** Each normalized vector has a ±1 coordinate or a coordinate pair with resultant ±1:
- P3 and P4 have resultant ±1.
- P12 has resultant 1 between coordinates 0 and 2.
- P1 has resultant 1 for pairs (0,1) and (1,2).

Every block used is a block of the layout, every frame is valid, and the uniqueness chains place all 13 points.

Sign remark: `manuscript/main.tex:315` writes P0P7 ∩ P3P10 "= (t−1)(t+1 : 2t+1 : t(2t+1))". With the convention of Definition 5.2, the raw vector is **−**(t−1)(…). This is harmless projectively, but "=" should be "∼" or the sign should be fixed. Likewise P12 at line 306 is computed as (−1,−1,0); that one is projective notation and fine.

## Task 3: Own certificate checker. PASS

Code: `independent_code/mycheck.py`. I wrote it from the docstring format only. It uses its own parser and polynomial arithmetic, and computes D as the actual lcm of the denominators rather than trusting `denominator_lcm`. It reduces every mod-p cofactor mod p *before* multiplying and rejects any denominator divisible by p. It requires integral quotients N/φ, rejects any non-block in block_order, and rejects a non-prime "char".

```
python3 -I mycheck.py data/layouts13_24.txt certificates/elim_certs.jsonl
{"n": 267, "errors": {}, "not_excluded": {"184": [7], "192": [11]}, "n_D1": 65, "n_forced": 27}   (6 s)
```

Mutation sanity tests:
- An altered cofactor is rejected.
- A non-block in block_order is rejected.
- Dropping the mod-p certificates exposes the primes of D: 184 → {3,7}, 192 → {2,3,11}.

The statistics in Table 2 all match:
- Forced/lift counts per leave type: C6 19/172, 2C3 6/26, bowtie 2/42.
- 65 records with D = 1.
- 41 primes, from 2 to 2,035,756,033.
- 261 two-parameter plans and 6 one-parameter plans.

## Task 4: Census. PASS

**Counter.** `independent_code/mycount.c` uses a *different* branching rule from `count_decomp.c`: at each node it covers the uncovered edge with the fewest completing triangles, and it represents state as adjacency bitmasks. It reproduces the known values for K7 (30) and K9 (840).
```
./mycount 0 1 1 2 2 3 3 4 4 5 5 0  -> 10442880   (C6)
./mycount 0 1 1 2 2 0 3 4 4 5 5 3  -> 9072000    (2C3, 12 s)
./mycount 0 1 1 2 2 0 0 3 3 4 4 0  -> 12096000   (bowtie)
```
This independently confirms the C6 count, which the audit's residual risk H.2 lists as confirmed only through the orbit identity.

**Census check.** `independent_code/census.py` does its own:
- validity and leave-type classification;
- isomorphism search, with propagation through third points and a point invariant made of leave degree and the number of Pasch configurations through the point;
- automorphism counts.

Results:
- Aut sizes: {1: 208, 2: 47, 3: 10, 6: 2}. |Aut(184)| = 3 and |Aut(192)| = 6.
- Leave cycles of 184 and 192 are as printed in §3.
- 217 invariant buckets, with no isomorphic pairs inside any bucket.
- The mass identity holds for all three types: 1,075,198,924,800; 155,675,520,000; 233,513,280,000.

A run of the full STS(13) count (expected 1,197,504,000) was started as an extra check. It had not finished when this report was written, so its result is not reported.

## Task 5: Constructions. PASS

Code: `independent_code/constr.py`. All four point sets in `constructions.json`, plus the coordinates parsed from §3 of `main.tex`, satisfy the following:
- The points are pairwise distinct.
- The collinear triples are exactly the blocks of layouts 184 and 192.
- The line multiplicities are {3: 24, 2: 6}.

The §3 coordinates equal `char*_normal` up to scalars, and the §3 block lists equal the data lines.

## Task 6: `verify_all.sh`. PASS

I ran it on a copy (`/tmp/indep/pkg`) in 7 min 25 s.
- The hashes match.
- The counts and every key line match `README.md`.
- 35 negative controls were rejected and the positive controls were accepted.
- The final output is "ALL CHECKS PASSED".
- Lean is not installed, so step 7 was skipped and the Lean proof was not checked.

## Task 7: Attacking `checks/check_certs.py`. FAIL (three unsound acceptances)

Code: `independent_code/attack.py` writes the crafted files to `/tmp/indep/attack/`. Each attack edits only records 184 and 192. On every attack file, `check_certs.py` prints
`{"layouts": 267, "records": 267, "missing": [], "errors": {}, "not_excluded": {}, "ALL_OK": true}`.
That claims both layouts are unrealizable in every characteristic, which is false, since the constructions exist.

1. **`denominator_lcm = 0`** (and the mod-p certificates and `uncovered_primes` removed).
   - Line 154 tests `D % c.denominator`, which is 0 for D = 0.
   - Line 163 compares against `prime_divisors(0)`, which returns `[]`.
   - Coverage is therefore vacuous.
2. **Negative `denominator_lcm`** (−21, −594). `prime_divisors` of a negative number returns `[]`, and `-21 % 7 == 0`, so the same hole opens.
3. **Mod-p certificate whose cofactors have p in their denominators.** I simply copied the char-0 cofactors into `{"char": 7}` and `{"char": 11}`.
   - Line 159 reduces `diff = S − 1` mod p *after* the identity is evaluated over Q.
   - For an exact Q-identity, diff = 0, so `pmod` never sees the p-denominators of the cofactors.
   - A mod-p certificate must have cofactors in F_p[s,t,w], i.e. no denominator divisible by p. This is not checked.

My checker rejects attack 3 with "denominator divisible by p". For attacks 1 and 2 it recomputes D itself and reports the true open primes.

**Fix.** Require D to be a positive int (ideally the actual lcm), and reduce each cofactor mod p, rejecting p | denominator, before multiplying.

None of the 35 negative controls covers these cases. The only D control is "understated D". The audit's statement in §D, "checked both ways", is therefore inaccurate.

I also tried the following, and none was wrongly accepted:
- out-of-range or duplicate labels;
- a frame that is not first;
- a reused parameter;
- witnesses of the wrong length;
- a φ that involves w;
- a non-prime or boolean "char";
- a malformed parse, which crashes and is not accepted.

## Task 8: Novelty. PARTIAL

I ran two web searches and read KST (arXiv:2401.14766), which confirms that the question is stated as open and that t3 means "exactly three". I found no prior answer. This is not an exhaustive search: I did not check Google Scholar citations or GitHub.

## Comparison with the producer's audit (read last)

- The audit agrees with my findings on the mathematics.
- It does not detect the three checker holes. Its §D "Exceptional characteristics" and §E "Vacuous acceptance" overstate the robustness of the checker.
- My independent C6 count addresses its residual risk H.2.
