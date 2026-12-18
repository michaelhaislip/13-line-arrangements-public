# Buchberger over GF(p) with cofactor tracking. Monomials: tuples (s,t,w).
def key(m): return (sum(m), tuple(-x for x in reversed(m)))  # grevlex
class GB:
    def __init__(s, p, gens):
        s.p=p; s.n=len(gens)
        s.G=[]
        for i,g in enumerate(gens):
            g={m:c%p for m,c in g.items() if c%p}
            if g: s.G.append((g,{i:{(0,0,0):1}}))
    def lt(s,f): return max(f,key=key)
    def addp(s,f,g,c=1,mono=(0,0,0)):
        p=s.p; r=dict(f)
        for m,v in g.items():
            mm=(m[0]+mono[0],m[1]+mono[1],m[2]+mono[2])
            x=(r.get(mm,0)+c*v)%p
            if x: r[mm]=x
            else: r.pop(mm,None)
        return r
    def addc(s,F,Gc,c,mono):
        r={k:dict(v) for k,v in F.items()}
        for i,q in Gc.items():
            r[i]=s.addp(r.get(i,{}),q,c,mono)
        return r
    def reduce(s,f,fc):
        p=s.p; rem={}; remc={}
        f=dict(f); fc={k:dict(v) for k,v in fc.items()}
        while f:
            m=s.lt(f); c=f[m]
            for g,gc in s.G:
                gm=s.lt(g)
                if all(m[i]>=gm[i] for i in range(3)):
                    mono=tuple(m[i]-gm[i] for i in range(3))
                    cc=(-c*pow(g[gm],p-2,p))%p
                    f=s.addp(f,g,cc,mono); fc=s.addc(fc,gc,cc,mono)
                    break
            else:
                rem[m]=c; del f[m]
        return rem,fc
    def run(s):
        pairs=[(i,j) for i in range(len(s.G)) for j in range(i)]
        while pairs:
            pairs.sort(key=lambda ij: key(tuple(max(a,b) for a,b in zip(s.lt(s.G[ij[0]][0]),s.lt(s.G[ij[1]][0])))))
            i,j=pairs.pop(0)
            (f,fc),(g,gc)=s.G[i],s.G[j]
            a,b=s.lt(f),s.lt(g)
            l=tuple(max(x,y) for x,y in zip(a,b))
            if all(min(x,y)==0 for x,y in zip(a,b)): continue  # coprime criterion
            ma=tuple(l[k]-a[k] for k in range(3)); mb=tuple(l[k]-b[k] for k in range(3))
            ia=pow(f[a],s.p-2,s.p); ib=pow(g[b],s.p-2,s.p)
            h=s.addp({},f,ia,ma); h=s.addp(h,g,-ib,mb)
            hc=s.addc({},fc,ia,ma); hc=s.addc(hc,gc,-ib,mb)
            h,hc=s.reduce(h,hc)
            if h:
                s.G.append((h,hc))
                k=len(s.G)-1
                pairs+= [(k,j2) for j2 in range(k)]
        return s
