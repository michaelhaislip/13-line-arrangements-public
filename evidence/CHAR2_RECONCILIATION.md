# Reconciliation: characteristic 2 in the first certificate-generation pass

Dated 2026-12-17, rc3 successor. Written in response to Codex finding R1.

**What the historical log shows.** `logs/gen_certs.log` is the console log of the first generation pass, kept unchanged. In that pass 16 layouts were left with prime 2 uncovered, because the non-degeneracy product M had been minimised:

> 6, 50, 69, 96, 97, 98, 128, 186, 189, 190, 191, 194, 207, 209, 245, 260

**What happened next.** Those 16 records were regenerated with the full product M (`src/gen_certs.py`, retry with `minimise=False`). The retry's console output was **not kept**. The closure below is therefore a **reconstruction from the final records**, not a historical log. Each row is re-verified by `checks/check_certs.py` on every run.

**Final status of prime 2 for these layouts** (final certificate file `certificates/elim_certs.jsonl`, SHA-256 `0134349be7289cb4624cee8fc6346a474c798230a846dbcdab6ab51c37a0a402`):

| Reason 2 is excluded in the final records | Layouts (0-based) |
|---|---|
| D is odd, so 2 does not divide the denominator and the rational identity applies in characteristic 2 | 6, 50, 69, 96, 97, 128, 186, 190, 191, 207 |
| A verified mod-2 identity | 98, 189, 194, 209, 245, 260 |

This agrees with the Codex audit's independent per-record verification (`identities.log` in its handoff).

**Fresh evidence (rc3).** `src/gen_certs.py` was re-run from scratch into an initially absent file. Its log is `logs/regenerate_certs_rc3.log`. In that single run every lift record except 184 and 192 came out with no uncovered prime (the current generator already falls back to the full product M where needed), and the same checker accepted the file with exit 0 and residual {184: [7], 192: [11]}. The shipped certificate file was not replaced. See `records/CHANGE_LEDGER.md`, row R1.
