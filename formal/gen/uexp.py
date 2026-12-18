import json,sys
sys.path.insert(0,'/root/work/gen')
from poly import *
from gbtrack import GB
from gen import lterms
out=[]
for idx,pr,(a,b) in [(184,7,(-1,2)),(192,11,(3,4))]:
    r=[json.loads(l) for l in open('/home/user/13_line_arrangements/certificates/elim_certs.jsonl') if json.loads(l)['idx']==idx][0]
    V=runplan(r['plan'])
    F=[det(V[B[0]],V[B[1]],V[B[2]]) for B in r['block_order']]
    M=const(1)
    for f in r['factors']: M=pmul(M,parse(f['phi']))
    gens=F+[padd(const(1),pmul(W,M),-1)]
    gens=[{m:int(c) for m,c in g.items()} for g in gens]
    gb=GB(pr,gens).run()
    for nm,tg in [('S',{(1,0,0):1,(0,0,0):a}),('T',{(0,1,0):1,(0,0,0):b})]:
        rem,fc=gb.reduce(tg,{})
        assert rem=={}
        cofs=[{m:(-v)%pr for m,v in fc.get(i,{}).items() if (-v)%pr} for i in range(len(gens))]
        tot={}
        for A,g in zip(cofs,gens): tot=padd(tot,pmul(A,g))
        diff=padd(tot,tg,-1)
        assert all(v%pr==0 for v in diff.values())
        Q={m:v//pr for m,v in diff.items()}
        cs=', '.join(lterms(c) for c in cofs[:-1])
        out.append(f"def u{idx}{nm} : Ident := ⟨{pr}, 0, [{cs}], {lterms(cofs[-1])}, {lterms(Q)}⟩\n")
        out.append(f"def t{idx}{nm} : TTree := {lterms(tg)}\n")
open('/root/work/gen/udata.lean','w').write(''.join(out))
print(len(''.join(out)))
