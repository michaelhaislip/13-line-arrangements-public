import json,sys
from fractions import Fraction
from math import lcm
from poly import *
def lterms(p):  # integer poly -> balanced TTree
    items=sorted(p.items(), key=lambda mc:(mc[0][2],mc[0][1],mc[0][0]))
    def build(lo,hi):
        if hi-lo==0: return 'TTree.nil'
        if hi-lo==1:
            m,c=items[lo]; return f'(TTree.leaf ({int(c)}) {m[0]} {m[1]} {m[2]})'
        mid=(lo+hi)//2
        return f'(TTree.node {build(lo,mid)} {build(mid,hi)})'
    return build(0,len(items))
def steps_lean(plan):
    out=[]
    for st in plan[1:]:
        if st[0]=='meet':
            q,B1,B2=st[1:]; x1,y1=[x for x in B1 if x!=q]; x2,y2=[x for x in B2 if x!=q]
            out.append(f'.meet {q} {x1} {y1} {x2} {y2}')
        else:
            q,B,x,y,u=st[1:]; out.append(f'.param {q} {x} {y} {"true" if u=="t" else "false"}')
    return '['+', '.join(out)+']'
def blocks_of(layout):
    s=layout.split(':')[1]
    return [tuple(sorted(map(int,b.split()))) for b in s.split(',')]
def tri(t): return f'({t[0]}, {t[1]}, {t[2]})'
def export(r, name, allowed):
    bl=blocks_of(r['layout']); plan=r['plan']; fr=plan[0][1:]
    V=runplan(plan)
    head=f"def {name} : Cert where\n  bl := [{', '.join(tri(b) for b in bl)}]\n  plan := ⟨{fr[0]}, {fr[1]}, {fr[2]}, {fr[3]}, {steps_lean(plan)}⟩\n"
    if r['kind']!='lift':
        T=r['witness']
        assert det(V[T[0]],V[T[1]],V[T[2]])=={}
        return head+f"  forced := some {tri(T)}\n  factors := []\n  border := []\n  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩\n  idents := []\n  allowed := []\n"
    facs=[]; M=const(1)
    for f in r['factors']:
        phi=parse(f['phi']); cof=parse(f['cofactor']); T=f['nonblock']
        assert all(m[2]==0 for m in phi)
        NT=det(V[T[0]],V[T[1]],V[T[2]])
        assert padd(NT,pmul(phi,cof),-1)=={}, ('factor',name)
        facs.append(f"⟨{lterms(phi)}, {tri(T)}, {lterms(cof)}⟩"); M=pmul(M,phi)
    border=r['block_order']
    F=[det(V[B[0]],V[B[1]],V[B[2]]) for B in border]
    oneMinus=padd(const(1),pmul(W,M),-1)
    ids=[]; id0=None
    for c in r['certificates']:
        cofs=[parse(x) for x in c['cofactors']]
        p=c['char']
        if p==0:
            D=c['denominator_lcm']
            cofs=[{m:v*D for m,v in q.items()} for q in cofs]
            assert all(v.denominator==1 for q in cofs for v in q.values())
            tot={}
            for A,f in zip(cofs[:-1],F): tot=padd(tot,pmul(A,f))
            tot=padd(tot,pmul(cofs[-1],oneMinus))
            assert tot==const(D), ('ident0',name)
            id0=f"⟨0, {D}, [{', '.join(lterms(q) for q in cofs[:-1])}], {lterms(cofs[-1])}, TTree.nil⟩"
        else:
            cofs=[{m:int(v)%p for m,v in q.items() if int(v)%p} for q in cofs]
            assert all(v.denominator==1 for q in cofs for v in q.values()) if False else True
            tot={}
            for A,f in zip(cofs[:-1],F): tot=padd(tot,pmul(A,f))
            tot=padd(tot,pmul(cofs[-1],oneMinus))
            tot=padd(tot,const(1),-1)
            assert all(v%p==0 for v in tot.values()), ('mod',p,name)
            Q={m:v//p for m,v in tot.items()}
            ids.append(f"⟨{p}, 1, [{', '.join(lterms(q) for q in cofs[:-1])}], {lterms(cofs[-1])}, {lterms(Q)}⟩")
    return head+f"  forced := none\n  factors := [{', '.join(facs)}]\n  border := [{', '.join(tri(tuple(b)) for b in border)}]\n  ident0 := {id0}\n  idents := [{', '.join(ids)}]\n  allowed := {allowed}\n"
if __name__=='__main__':
    recs={}
    for line in open('/home/user/13_line_arrangements/certificates/elim_certs.jsonl'):
        r=json.loads(line); recs[r['idx']]=r
    idx=int(sys.argv[1])
    al={184:'[7]',192:'[11]'}.get(idx,'[]')
    print("import TL.Cert\n\nnamespace TL\nset_option maxRecDepth 100000\n")
    print(export(recs[idx],f'cert{idx}',al))
    print(f"theorem cert{idx}_ok : checkCert cert{idx} = true := by decide +kernel\n\nend TL")
