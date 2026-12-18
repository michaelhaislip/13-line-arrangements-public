import igraph, json, sys, time
def sort3(a,b,c): return tuple(sorted((a,b,c)))
def sortP(a,b): return (a,b) if a<=b else (b,a)
ALLP=[(a,b) for a in range(13) for b in range(a+1,13)]
def canon(S,L):
    nb=len(S); nl=len(L)
    edges=[]; colors=[0]*13+[1]*nb+[2]*nl
    for i,B in enumerate(S):
        for x in B: edges.append((x,13+i))
    for j,(a,b) in enumerate(L):
        edges.append((a,13+nb+j)); edges.append((b,13+nb+j))
    g=igraph.Graph(n=13+nb+nl,edges=edges)
    perm=g.canonical_permutation(color=colors)
    inv=[0]*len(perm)
    for i,x in enumerate(perm): inv[x]=i
    pm=inv[:13]; order=sorted(range(13),key=lambda x:pm[x]); m=[0]*13
    for r,x in enumerate(order): m[x]=r
    kb=tuple(sorted(sort3(*(m[x] for x in B)) for B in S))
    kl=tuple(sorted(sortP(m[a],m[b]) for a,b in L))
    return (kb,kl), m   # m: state label -> canonical label
def covS(S,a,b): return any(a in B and b in B for B in S) and a!=b
def und(S,L,a,b): return a!=b and a<13 and b<13 and not covS(S,a,b) and sortP(a,b) not in L
def rowexp(S,L,v):
    x=next((x for x in range(13) if und(S,L,v,x)),None)
    if x is None: return [S]
    out=[]
    for c in range(13):
        if c!=v and c!=x and und(S,L,v,c) and und(S,L,x,c):
            out+=rowexp(S+[sort3(v,x,c)],L,v)
    return out
def children(S,L):
    if len(L)<6:
        return [(S,L+[p]) for p in ALLP if p not in L], 'L'
    v=None
    for a in range(13):
        if sum(1 for x in range(13) if und(S,L,a,x))%2==1: v=a;break
    if v is None:
        for a in range(13):
            if any(und(S,L,a,x) for x in range(13)): v=a;break
    if v is None: return None,'leaf'
    return [(S2,L) for S2 in rowexp(S,L,v)], 'B'
# census
census={}
for line in open('/home/user/13_line_arrangements/certificates/elim_certs.jsonl'):
    r=json.loads(line)
    bl=[tuple(sorted(map(int,b.split()))) for b in r['layout'].split(':')[1].split(',')]
    census[r['idx']]=bl
ccanon={}
for i,bl in census.items():
    k,m=canon(bl,[]); assert k not in ccanon; ccanon[k]=(i,m)
nodes={}  # canon key -> (S,L)
order=[]
key0,_=canon([],[]); nodes[key0]=([],[]); 
frontier=[key0]; links={}; leafc={}
t=time.time()
while frontier:
    nf=[]
    for key in frontier:
        S,L=nodes[key]
        ch,kind=children(S,L)
        if kind=='leaf':
            # S complete: find census
            k,m=canon(S,[])
            i,mc=ccanon[k]
            # sigma: census label -> state label: state x has canonical m[x]; census y canonical mc[y]
            inv={m[x]:x for x in range(13)}
            sigma=[inv[mc[y]] for y in range(13)]
            leafc[key]=(i,sigma)
            continue
        lk=[]
        for (S2,L2) in ch:
            k2,m2=canon(S2,L2)
            if k2 not in nodes:
                nodes[k2]=(S2,L2); nf.append(k2)
            T,TL=nodes[k2]
            _,mT=canon(T,TL)
            inv2={m2[x]:x for x in range(13)}
            pi=[inv2[mT[y]] for y in range(13)]   # target label -> child label
            assert all(sort3(*(pi[x] for x in B)) in S2 for B in T)
            assert all(sortP(pi[a],pi[b]) in L2 for a,b in TL)
            lk.append((k2,pi))
        links[key]=lk
    frontier=nf
    print(len(nodes),len(nf),round(time.time()-t),flush=True)
keys=sorted(nodes,key=lambda k:(len(nodes[k][1]),len(nodes[k][0])))
# root must be index 0
idx={k:i for i,k in enumerate(keys)}
assert idx[key0]==0
out=[]
for k in keys:
    S,L=nodes[k]
    if k in leafc: cert=('leaf',)+leafc[k]
    else: cert=('inner',[(idx[k2],pi) for k2,pi in links[k]])
    if cert[0]=='inner': assert all(idx[k2]>idx[k] for k2,pi in links[k])
    out.append((S,L,cert))
json.dump(out,open('/root/work/gen/search.json','w'))
print('nodes',len(out),'links',sum(len(c[2][1]) for c in out if c[2][0]=='inner'),'leaves',len(leafc), 'census hit',len(set(v[0] for v in leafc.values())))
