import sys
from itertools import combinations, permutations
from math import factorial, comb
from collections import Counter, defaultdict
P='/mnt/project-files/project-time-capsule/TC01-F/'
lines=[l.strip() for l in open(P+'data/layouts13_24.txt') if l.strip()]
NX={'C6':int(sys.argv[1]),'2C3':int(sys.argv[2]),'bowtie':int(sys.argv[3])}
def parse(l):
    typ,rest=l.split(':'); return typ.strip(),[tuple(sorted(map(int,b.split()))) for b in rest.split(',')]
def leave_type(bl):
    assert len(bl)==24 and len(set(bl))==24
    cov=Counter()
    for b in bl:
        assert len(set(b))==3 and all(0<=x<13 for x in b)
        for pr in combinations(b,2): cov[pr]+=1
    assert max(cov.values())==1
    leave=[pr for pr in combinations(range(13),2) if pr not in cov]
    assert len(leave)==6
    deg=Counter(x for e in leave for x in e)
    assert all(d%2==0 for d in deg.values())
    if len(deg)==6: 
        # connected 2-regular on 6 vertices? check components
        adj=defaultdict(set)
        for a,b in leave: adj[a].add(b); adj[b].add(a)
        seen={leave[0][0]}; st=[leave[0][0]]
        while st:
            v=st.pop()
            for w in adj[v]:
                if w not in seen: seen.add(w); st.append(w)
        return ('C6' if len(seen)==6 else '2C3'), leave
    if len(deg)==5 and sorted(deg.values())==[2,2,2,2,4]: return 'bowtie', leave
    raise Exception('bad leave')
class L:
    def __init__(s,bl):
        s.bl=bl; s.bset=set(bl)
        s.third={}
        for a,b,c in bl:
            s.third[(a,b)]=s.third[(b,a)]=c; s.third[(a,c)]=s.third[(c,a)]=b; s.third[(b,c)]=s.third[(c,b)]=a
        s.leave=set()
        for pr in combinations(range(13),2):
            if pr not in s.third: s.leave.add(pr); s.leave.add(pr[::-1])
        # point invariant: leave degree, number of Pasch configs through point
        pasch=Counter()
        # Pasch: 4 blocks on 6 points, each point in exactly 2 blocks
        for q in combinations(range(24),4):
            bs=[bl[i] for i in q]; c=Counter(x for b in bs for x in b)
            if len(c)==6 and all(v==2 for v in c.values()):
                for x in c: pasch[x]+=1
        s.inv=[(sum(1 for y in range(13) if (x,y) in s.leave), pasch[x]) for x in range(13)]
        s.sig=tuple(sorted(s.inv))
def isos(A,B,count_all):
    """enumerate bijections f with f(blocks A)=blocks B; returns count (or 1 if found and not count_all)"""
    n=0
    f=[-1]*13; used=[False]*13
    order=list(range(13))
    def consistent_assign(x,y,stack):
        # assign f[x]=y and propagate
        work=[(x,y)]
        while work:
            x,y=work.pop()
            if f[x]!=-1:
                if f[x]!=y: return False
                continue
            if used[y] or A.inv[x]!=B.inv[y]: return False
            f[x]=y; used[y]=True; stack.append(x)
            for z in range(13):
                if z!=x and f[z]!=-1:
                    a_leave=(x,z) in A.leave; b_leave=(y,f[z]) in B.leave
                    if a_leave!=b_leave: return False
                    if not a_leave:
                        work.append((A.third[(x,z)],B.third[(y,f[z])]))
        return True
    def undo(stack):
        for x in stack: used[f[x]]=False; f[x]=-1
    def go():
        nonlocal n
        try: x=next(i for i in range(13) if f[i]==-1)
        except StopIteration:
            # verify fully
            assert set(tuple(sorted(f[v] for v in b)) for b in A.bl)==B.bset
            n+=1; return not count_all
        for y in range(13):
            if not used[y]:
                st=[]
                if consistent_assign(x,y,st):
                    if go(): return True
                undo(st)
        return False
    go(); return n
data=[]
for i,l in enumerate(lines):
    typ,bl=parse(l); lt,lv=leave_type(bl); assert lt==typ,(i,lt,typ)
    data.append((typ,L(bl)))
aut=[isos(x,x,True) for _,x in data]
print('aut sizes',Counter(aut))
print('layout184 aut',aut[184],'layout192 aut',aut[192], 'leaves', sorted(data[184][1].leave)[:12:2], sorted(data[192][1].leave)[::2])
# non-isomorphism
buckets=defaultdict(list)
for i,(t,x) in enumerate(data): buckets[(t,x.sig)].append(i)
dup=[]
for k,v in buckets.items():
    for a,b in combinations(v,2):
        if isos(data[a][1],data[b][1],False): dup.append((a,b))
print('buckets',len(buckets),'max bucket',max(len(v) for v in buckets.values()),'isomorphic pairs',dup)
c={'C6':factorial(13)//(factorial(7)*12),'2C3':comb(13,6)*10,'bowtie':13*comb(12,4)*3}
for t in ['C6','2C3','bowtie']:
    ids=[i for i in range(len(data)) if data[i][0]==t]
    mass=sum(factorial(13)//aut[i] for i in ids)
    assert all(factorial(13)%aut[i]==0 for i in ids)
    print(t,len(ids),'mass',mass,'c*N',c[t]*NX[t],mass==c[t]*NX[t])
