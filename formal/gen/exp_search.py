import json, os
d=json.load(open('/root/work/gen/search.json'))
N=len(d)
census={}
for line in open('/home/user/13_line_arrangements/certificates/elim_certs.jsonl'):
    r=json.loads(line)
    census[r['idx']]=[tuple(sorted(map(int,b.split()))) for b in r['layout'].split(':')[1].split(',')]
assert sorted(census)==list(range(267))
def T(t): return "(%d,%d,%d)"%tuple(t)
def P(p): return "(%d,%d)"%tuple(p)
def L(xs,f): return "["+",".join(f(x) for x in xs)+"]"
def node(n):
    S,Lv,c=n
    if c[0]=='leaf': cs=".leaf %d %s"%(c[1],L(c[2],str))
    else: cs=".inner "+L(c[1],lambda l:"(%d,%s)"%(l[0],L(l[1],str)))
    return "⟨%s, %s, %s⟩"%(L(S,T),L(Lv,P),cs)
CH=400
out='/root/work/f/TL/SData'
nf=(N+CH-1)//CH
for k in range(nf):
    with open(f'{out}/D{k:02d}.lean','w') as fh:
        fh.write("import TL.Search\nnamespace TL\n")
        for j in range(k*CH,min(N,(k+1)*CH)):
            fh.write(f"def nd{j} : Node := {node(d[j])}\n")
        fh.write("end TL\n")
def build(idx):
    if not idx: return ".nil"
    return "(.node nd%d %s %s)"%(idx[0],build(idx[1::2]),build(idx[2::2]))
import sys; sys.setrecursionlimit(100000)
with open('/root/work/f/TL/STree.lean','w') as fh:
    for k in range(nf): fh.write(f"import TL.SData.D{k:02d}\n")
    fh.write("namespace TL\n")
    fh.write("def stree : BT := "+build(list(range(N)))+"\n")
    fh.write("def censusL : List (List (ℕ × ℕ × ℕ)) := ["+",\n ".join(L(census[i],T) for i in range(267))+"]\n")
    fh.write("def census (i : ℕ) : List (ℕ × ℕ × ℕ) := censusL.getD i []\n")
    fh.write(f"def NN : ℕ := {N}\n")
    fh.write("theorem stree_root : (stree.get 0).S = [] ∧ (stree.get 0).L = [] := by decide +kernel\nend TL\n")
print(N,nf)
