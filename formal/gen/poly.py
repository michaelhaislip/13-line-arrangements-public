from fractions import Fraction
import re
# polys: dict (a,b,c)->Fraction/int over vars s,t,w
def padd(p,q,sgn=1):
    r=dict(p)
    for m,c in q.items():
        v=r.get(m,0)+sgn*c
        if v: r[m]=v
        else: r.pop(m,None)
    return r
def pmul(p,q):
    r={}
    for m1,c1 in p.items():
        for m2,c2 in q.items():
            m=(m1[0]+m2[0],m1[1]+m2[1],m1[2]+m2[2]); v=r.get(m,0)+c1*c2
            if v: r[m]=v
            else: r.pop(m,None)
    return r
def const(c): return {(0,0,0):c} if c else {}
S={(1,0,0):1}; T={(0,1,0):1}; W={(0,0,1):1}
def parse(s):
    s=s.replace(' ','')
    if s in ('0',''): return {}
    terms=re.findall(r'[+-]?[^+-]+',s)
    r={}
    for t in terms:
        sign=1
        if t[0] in '+-':
            if t[0]=='-': sign=-1
            t=t[1:]
        c=Fraction(1); e=[0,0,0]
        for f in t.split('*'):
            if f[0].isdigit():
                c*=Fraction(f)
            else:
                v,_,ex=f.partition('^'); ex=int(ex) if ex else 1
                e['stw'.index(v)]+=ex
        r=padd(r,{tuple(e):sign*c})
    return r
def cross(u,v):
    return [padd(pmul(u[1],v[2]),pmul(u[2],v[1]),-1), padd(pmul(u[2],v[0]),pmul(u[0],v[2]),-1), padd(pmul(u[0],v[1]),pmul(u[1],v[0]),-1)]
def dot(u,v): return padd(padd(pmul(u[0],v[0]),pmul(u[1],v[1])),pmul(u[2],v[2]))
def det(u,v,x): return dot(u,cross(v,x))
def runplan(plan):
    V={}
    for st in plan:
        if st[0]=='frame':
            a,b,c,d=st[1:]; V[a]=[const(1),{}, {}]; V[b]=[{},const(1),{}]; V[c]=[{},{},const(1)]; V[d]=[const(1)]*3
        elif st[0]=='meet':
            q,B1,B2=st[1:]; x1,y1=[x for x in B1 if x!=q]; x2,y2=[x for x in B2 if x!=q]
            V[q]=cross(cross(V[x1],V[y1]),cross(V[x2],V[y2]))
        else:
            q,B,x,y,u=st[1:]; U=S if u=='s' else T
            V[q]=[padd(pmul(U,V[x][i]),V[y][i]) for i in range(3)]
    return V
