"""Craft certificate files that checks/check_certs.py should reject but may accept.
Usage: python3 -I attack.py PKGDIR OUTDIR"""
import json, sys, copy, os
pkg, out = sys.argv[1], sys.argv[2]
R = [json.loads(l) for l in open(os.path.join(pkg, 'certificates/elim_certs.jsonl'))]
def write(name, recs):
    p = os.path.join(out, name + '.jsonl')
    open(p, 'w').write('\n'.join(json.dumps(r) for r in recs) + '\n'); print(p)
# Attack 1: denominator_lcm = 0 for layouts 184 and 192, drop mod-p certs and uncovered primes
A = copy.deepcopy(R)
for i in (184, 192):
    A[i]['certificates'] = [c for c in A[i]['certificates'] if c['char'] == 0]
    A[i]['certificates'][0]['denominator_lcm'] = 0
    A[i]['uncovered_primes'] = []
write('attack1_D_zero', A)
# Attack 2: negative denominator_lcm
A = copy.deepcopy(R)
for i in (184, 192):
    A[i]['certificates'] = [c for c in A[i]['certificates'] if c['char'] == 0]
    A[i]['certificates'][0]['denominator_lcm'] = -A[i]['certificates'][0]['denominator_lcm']
    A[i]['uncovered_primes'] = []
write('attack2_D_negative', A)
# Attack 3: "mod-p" certificate = the char-0 cofactors themselves (denominators divisible by p)
A = copy.deepcopy(R)
for i in (184, 192):
    c0 = [c for c in A[i]['certificates'] if c['char'] == 0][0]
    for p in A[i]['uncovered_primes']:
        A[i]['certificates'].append({'char': p, 'cofactors': list(c0['cofactors'])})
    A[i]['uncovered_primes'] = []
write('attack3_modp_with_p_denominators', A)
