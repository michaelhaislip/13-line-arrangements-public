#!/usr/bin/env python3
"""Adversarial check that the numbers and data printed in manuscript/main.tex agree with the artifacts.
Plain Python 3. Usage: check_manuscript_consistency.py main.tex layouts13_24.txt constructions.json certs.jsonl N_C6 N_2C3 N_bowtie AUT_JSON
Checks: (1) the block lists of Layouts A and B printed in the paper equal layouts 184 and 192;
(2) the printed coordinates equal the normalised constructions char7_normal / char11_normal;
(3) the census table (classes, N(X), c(X), masses) equals what the data and the supplied counts give;
(4) the certificate statistics quoted in the paper equal those recomputed from the certificate file;
(5) the automorphism orders printed for Layouts A and B equal the orders computed by check_layouts.py
    (AUT_JSON, written by its --aut-json option).
Scope: only the TeX fields named above are parsed. Prose, the hand-proof formulas (checked separately and
hard-coded in check_hand_proofs.py), the bibliography and the compiled PDF are NOT compared.
validate_outputs.py additionally requires every reported value to equal the value derived from the data files.
Output contract (checks/validate_outputs.py): exit 0 with one JSON line listing every named comparison with
the printed and the computed value; or exit 2 with only "REJECT MANUSCRIPT_MISMATCH: ..." lines."""
import sys, re, json, math, collections
tex, layf, consf, certf = sys.argv[1:5]; NC = list(map(int, sys.argv[5:8])); AUT = json.load(open(sys.argv[8], encoding="utf-8"))
T = open(tex, encoding='utf-8').read(); lay = [l for l in open(layf, encoding='utf-8') if l.strip()]; C = json.load(open(consf, encoding='utf-8'))
R = [json.loads(l) for l in open(certf, encoding='utf-8')]
CMP = []
def cmp(name, printed, computed):
    """One named comparison of a value parsed from the TeX with the value computed from the data."""
    CMP.append({"id": name, "printed": printed, "computed": computed, "result": "PASS" if printed == computed else "FAIL"})
def blocks(i): return sorted(tuple(sorted(map(int, t.split()))) for t in lay[i].split(":")[1].split(","))
def norm(v, p):
    v = [x % p for x in v]; k = next(i for i in range(3) if v[i]); inv = pow(v[k], p-2, p); return [x*inv % p for x in v]
def section(start, end): a = T.index(start); return T[a:T.index(end, a)]
for name, idx, key, p, nxt in (("A", 184, "char7_normal", 7, "\\noindent\\textbf{Layout B}"), ("B", 192, "char11_normal", 11, "\\begin{proposition}")):
    sec = section("\\textbf{Layout %s}" % name, nxt)
    tab = sec[sec.index("\\begin{tabular}{l}"):sec.index("\\end{tabular}")]
    bl = sorted(tuple(sorted(map(int, re.findall(r"\d+", b)))) for b in re.findall(r"\d+\\,\d+\\,\d+", tab))
    cmp(f"{name}.blocks", [list(b) for b in bl], [list(b) for b in blocks(idx)])
    pts = {int(i): tuple(map(int, (a, b, c))) for i, a, b, c in re.findall(r"P_\{?(\d+)\}?=\((\d+):(\d+):(\d+)\)", sec)}
    cmp(f"{name}.point_labels", sorted(pts), list(range(13)))
    cmp(f"{name}.coordinates", [norm(pts[i], p) if i in pts else None for i in range(13)], [norm(C[key]["points"][i], p) for i in range(13)])
    m = re.search(r"\(\\#%d, leave \$C_6\$: \$([0-9\\!\-]+)\$, \$\|\\Aut\|=(\d+)\$\)" % idx, sec)
    covered = {tuple(sorted(e)) for b in blocks(idx) for e in ((b[0], b[1]), (b[0], b[2]), (b[1], b[2]))}
    leave = sorted(e for e in ((i, j) for i in range(13) for j in range(i+1, 13)) if e not in covered)
    if m:
        cyc = list(map(int, re.findall(r"\d+", m.group(1))))
        edges = sorted(tuple(sorted((cyc[k], cyc[k+1]))) for k in range(len(cyc)-1)) if cyc[0] == cyc[-1] else None
        cmp(f"{name}.leave_cycle", [list(e) for e in edges] if edges else None, [list(e) for e in leave])
        cmp(f"{name}.aut_order", int(m.group(2)), AUT[str(idx)])
    else:
        cmp(f"{name}.leave_cycle", None, [list(e) for e in leave]); cmp(f"{name}.aut_order", None, AUT[str(idx)])
# census table
cnt = collections.Counter(l.split(":")[0].strip() for l in lay)
cX = {"C6": math.factorial(13)//(math.factorial(7)*12), "2C3": math.comb(13, 6)*10, "bowtie": 13*math.comb(12, 4)*3}
rows = {"C6": r"\$C_6\$", "2C3": r"\$2C_3\$", "bowtie": "bowtie"}
tab = section("\\begin{tabular}{lrrrrr}", "\\end{tabular}")
for X, N in zip(("C6", "2C3", "bowtie"), NC):
    line = next((l for l in tab.splitlines() if re.match(r"\s*" + rows[X] + r"\s*&", l)), None)
    nums = [int(x.replace("\\,", "")) for x in re.findall(r"\d[\d\\,]*\d|\d", line.split("&", 1)[1])] if line else None
    cmp(f"census_row.{X}", nums, [cnt[X], N, cX[X], cX[X]*N, cX[X]*N])
cmp("census.proposition_4_1", f"${cnt['C6']}$ with leave $C_6$, ${cnt['2C3']}$ with leave $2C_3$ and ${cnt['bowtie']}$ with leave a bowtie" in T, True)
# certificate statistics
kinds = collections.Counter((lay[r["idx"]].split(":")[0].strip(), r["kind"]) for r in R)
fc = [kinds[("C6", "forced_collinear")], kinds[("2C3", "forced_collinear")], kinds[("bowtie", "forced_collinear")]]
lf = [kinds[("C6", "lift")], kinds[("2C3", "lift")], kinds[("bowtie", "lift")]]
def row(label):
    m = re.search(re.escape(label) + r" & (\d+) & (\d+) & (\d+)", T); return [int(x) for x in m.groups()] if m else None
cmp("certs.table_row_forced", row("Thm.~\\ref{thm:cert}(a)"), fc)
cmp("certs.table_row_lift", row("Thm.~\\ref{thm:cert}(b)"), lf)
D1 = sum(1 for r in R if r["kind"] == "lift" and next(c for c in r["certificates"] if c["char"] == 0)["denominator_lcm"] == 1)
primes = sorted({c["char"] for r in R for c in r.get("certificates", []) if c["char"]})
npar = collections.Counter(sum(1 for s in r["plan"] if s[0] == "param") for r in R)
m = re.search(r"\$(\d+)\$ certificates of kind \(b\), \$(\d+)\$ have \$D=1\$", T)
cmp("certs.lift_and_D1_counts", [int(x) for x in m.groups()] if m else None, [sum(lf), D1])
m = re.search(r"\$(\d+)\$ distinct primes in total, between \$(\d+)\$ and \$([\d\\,]+)\$", T)
cmp("certs.prime_range", [int(m.group(1)), int(m.group(2)), int(m.group(3).replace("\\,", ""))] if m else None, [len(primes), primes[0], primes[-1]])
m = re.search(r"\$(\d+)\$ plans use two parameters and \$(\d+)\$ use one", T)
cmp("certs.parameter_counts", [int(x) for x in m.groups()] if m else None, [npar[2], npar[1]])
cmp("certs.forced_total", (f"exactly ${sum(fc)}$ layouts" in T or f"The ${sum(fc)}$ layouts of kind (a)" in T), True)
bad = [c for c in CMP if c["result"] != "PASS"]
if bad:
    for c in bad: print(f"REJECT MANUSCRIPT_MISMATCH: {c['id']}: printed {c['printed']!r}, computed {c['computed']!r}")
    sys.exit(2)
print(json.dumps({"checker": "manuscript", "comparisons": CMP, "n_comparisons": len(CMP), "ALL_OK": True}))
sys.exit(0)
