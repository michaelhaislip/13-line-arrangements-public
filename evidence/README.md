# Evidence

| File | What it is |
|---|---|
| `NOVELTY_CHECK.md` | The dated novelty searches, including the publication-day repeat |
| `INDEPENDENT_REVIEW.md` | Summary of the independent AI reviews of the computational package and the written proof, their findings and how they were resolved |
| `independent_reproduction/REPORT.md` | Report of an independent Claude agent that re-derived the census, certificates, hand-proof formulas and constructions with its own code (2026-12-17, on a pre-release revision of the package; the checker defects it reports were fixed before rc2) |
| `independent_reproduction/code/` | That agent's own scripts, unchanged. Their hard-coded paths refer to the agent's working copy |
| `CHAR2_RECONCILIATION.md` | How characteristic 2 is excluded for 16 layouts whose first-pass certificates left it open |

The machine evidence is in `../logs/` (verification runs, the Lean build) and is described in `../VERIFICATION.md`.
