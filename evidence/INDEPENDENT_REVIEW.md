# Independent AI review: summary

All reviews below were done by AI agents. No human expert has reviewed the proof. AI review is not equivalent to peer review. All reviews took place before the Lean formalization existed and did not review it.

| Date | Reviewer | Object | Verdict on the mathematics | Other findings | Resolution |
|---|---|---|---|---|---|
| 2026-12-17 | A fresh Claude agent, working without the producer's checker code until its own conclusions were done | A pre-release revision of the computational package (before rc2) | No error. Census, certificates, hand proofs and constructions re-derived with its own code (`independent_reproduction/`) | Three kinds of crafted certificate files were wrongly accepted by `checks/check_certs.py` (the shipped file was not affected) | Checker fixed; the three attacks are now negative controls |
| 2026-12-17 | Codex agent | rc2 | PASS WITH CONDITIONS; no mathematical error | Driver and harness soundness, evidence for the characteristic-2 records, manuscript wording | Corrected in rc3 (`CHAR2_RECONCILIATION.md` is one result) |
| 2026-12-17 | Codex agent | rc3 | PASS WITH CONDITIONS; mathematics agrees | Further driver and harness cases that could print success on malformed output; wording | Corrected in rc4 |
| 2026-12-17 | Codex agent | rc4 | PASS WITH CONDITIONS; "no critical mathematical deficiency or material reproducibility deficiency" | (A) bind each control to a fixed expectation; (B) make manuscript comparisons semantic; (C) align documentation and PDF with the software | Addressed in rc5, the basis of this release. rc5 was not re-audited |

In every review the mathematical inputs (layouts, constructions, certificates, counter) were byte-identical to those released here. The findings concerned the verification software and the wording, and they are reflected in the limits stated in `../VERIFICATION.md`.

The full audit reports, handoffs and change ledgers are kept in the authors' private research archive; this repository holds the final package and the independently written reproduction code.
