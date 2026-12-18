import json, sys, re
from itertools import combinations
P='/mnt/project-files/project-time-capsule/TC01-F/'
lay=[l for l in open(P+'data/layouts13_24.txt')]
def blocks(i): return set(frozenset(map(int,b.split())) for b in lay[i].split(':')[1].split(','))
def det(a,b,c): return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def cross(a,b): return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def check(pts,p,B):
    n=len(pts); assert n==13
    for a,b in combinations(range(13),2):
        assert any(x%p for x in cross(pts[a],pts[b])), ('equal pts',a,b)
    assert all(any(x%p for x in v) for v in pts)
    col=set(frozenset(tr) for tr in combinations(range(13),3) if det(*[pts[i] for i in tr])%p==0)
    # line multiplicities: lines spanned by pairs
    def norm(v):
        v=[x%p for x in v]; i=next(k for k in range(3) if v[k]); inv=pow(v[i],-1,p); return tuple(x*inv%p for x in v)
    lines={}
    for a,b in combinations(range(13),2):
        L=norm(cross(pts[a],pts[b])); lines.setdefault(L,set()).update({a,b})
    from collections import Counter
    tk=Counter(len(s) for s in lines.values())
    return col==B, dict(tk), len(col)
d=json.load(open(P+'data/constructions.json'))
for k in ['char7','char11','char7_normal','char11_normal']:
    e=d[k]; print(k, e['p'], e['layout_idx'], check(e['points'],e['p'],blocks(e['layout_idx'])))
# manuscript Section 3 coordinates
tex=open(P+'manuscript/main.tex').read()
sec=tex[tex.index('\\section{The two arrangements}'):tex.index('\\begin{proposition}\\label{prop:exist}')]
parts=sec.split('A realization over')
for part,p,idx in [(parts[1],7,184),(parts[2],11,192)]:
    pts={int(m.group(1)):tuple(map(int,m.group(2).split(':'))) for m in re.finditer(r'P_\{?(\d+)\}?=\((\d+:\d+:\d+)\)',part)}
    pts=[pts[i] for i in range(13)]
    print('tex',p,idx,check(pts,p,blocks(idx)))
    nm=d['char7_normal' if p==7 else 'char11_normal']['points']
    print('  same as json normal up to scalar:',all(all(x%p==0 for x in cross(a,b)) for a,b in zip(pts,nm)))
# also check the block lists printed in the tex match the data file lines
for lab,idx in [('Layout A',184),('Layout B',192)]:
    s=sec[sec.index('\\textbf{'+lab):]; s=s[s.index('\\begin{tabular}{l}')+18:s.index('\\end{tabular}')]
    bl=set(frozenset(map(int,m)) for m in re.findall(r'(\d+)\\,(\d+)\\,(\d+)',s))
    print(lab,'tex blocks == data line',bl==blocks(idx),len(bl))
