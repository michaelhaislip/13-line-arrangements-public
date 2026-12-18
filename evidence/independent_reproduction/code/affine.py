import json
from itertools import combinations, product
P='/mnt/project-files/project-time-capsule/TC01-F/'
d=json.load(open(P+'data/constructions.json'))
lay=[l for l in open(P+'data/layouts13_24.txt')]
for k in ['char7_normal','char11_normal']:
    e=d[k]; p=e['p']; pts=e['points']
    bl=[tuple(map(int,b.split())) for b in lay[e['layout_idx']].split(':')[1].split(',')]
    def cross(a,b): return tuple((a[(i+1)%3]*b[(i+2)%3]-a[(i+2)%3]*b[(i+1)%3])%p for i in range(3))
    lines=[cross(pts[a],pts[b]) for a,b,c in bl]
    allpts=[(1,y,z) for y in range(p) for z in range(p)]+[(0,1,z) for z in range(p)]+[(0,0,1)]
    def same(a,b): return all(x==0 for x in cross(a,b))
    good=[q for q in allpts if not any(same(q,x) for x in pts) and all(sum(q[i]*L[i] for i in range(3))%p for L in lines)]
    print(k,'admissible points for line at infinity:',len(good))
