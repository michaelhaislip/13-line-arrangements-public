from sympy import *
t=symbols('t')
def M(*v): return Matrix(v)
def cr(a,b): return a.cross(b)
def meet(a,b,c,d): return cr(cr(a,b),cr(c,d)).applyfunc(expand)
def det3(a,b,c): return factor(Matrix.hstack(a,b,c).det())
def prop(u,v):  # u ~ v ?
    return all(expand(u[i]*v[j]-u[j]*v[i])==0 for i in range(3) for j in range(3))
print("=== Layout A ===")
P={0:M(1,0,0),1:M(0,1,0),2:M(0,0,1),6:M(1,1,1)}
P[10]=meet(P[0],P[6],P[1],P[2]); P[11]=meet(P[0],P[2],P[1],P[6]); P[12]=meet(P[0],P[1],P[2],P[6])
print('P10,P11,P12',P[10].T,P[11].T,P[12].T, prop(P[10],M(0,1,1)),prop(P[11],M(1,0,1)),prop(P[12],M(1,1,0)))
print('det(10,11,12)',det3(M(0,1,1),M(1,0,1),M(1,1,0)))
P[10],P[11],P[12]=M(0,1,1),M(1,0,1),M(1,1,0)
P[7]=t*P[11]+P[12]; print('P7',P[7].T, 'on block 7,11,12:',det3(P[7],P[11],P[12]))
print('det(0,1,7)',det3(P[0],P[1],P[7]))
r=meet(P[1],P[7],P[10],P[11]); print('P8 raw',r.T, prop(r,M(t+1,-1,t))); P[8]=M(t+1,-1,t)
r=meet(P[0],P[8],P[2],P[7]); print('P9 raw',factor(r).T, prop(r,M(t+1,1,-t))); P[9]=M(t+1,1,-t)
r=meet(P[1],P[9],P[6],P[7]); print('P3 raw',factor(r).T, prop(r,M(t+1,1-2*t**2,-t))); P[3]=M(t+1,1-2*t**2,-t)
r=meet(P[0],P[7],P[3],P[10]); print('P4 raw',factor(r).T, 'claimed (t-1)*(t+1,2t+1,t(2t+1)) exact:',expand(r-(t-1)*M(t+1,2*t+1,t*(2*t+1)))==zeros(3,1), 'up to sign:',expand(r+(t-1)*M(t+1,2*t+1,t*(2*t+1)))==zeros(3,1)); P[4]=M(t+1,2*t+1,t*(2*t+1))
print('det(0,3,7)',det3(P[0],P[3],P[7]))
print('det(4,9,11)',det3(P[4],P[9],P[11]))
print('det(3,8,12)',det3(P[3],P[8],P[12]))
print('9(t^2+t+1) at 3t=-2 -> ', expand(9*(t**2+t+1)).subs(t,Rational(-2,3))*9 if False else (lambda u: u**2+3*u+9)(-2))
# resultants of normalized vectors
for k,v in [(3,P[3]),(4,P[4])]:
    print('res',k,resultant(v[0],v[2],t),resultant(v[0],v[1],t))
P[5]=meet(P[2],P[8],P[3],P[11])
# full check in F7 with t=4
blocksA=[(0,1,12),(0,2,11),(0,4,7),(0,6,10),(0,8,9),(1,2,10),(1,3,9),(1,6,11),(1,7,8),(2,5,8),(2,6,12),(2,7,9),(3,4,10),(3,5,11),(3,6,7),(3,8,12),(4,5,12),(4,6,8),(4,9,11),(5,6,9),(5,7,10),(7,11,12),(8,10,11),(9,10,12)]
from itertools import combinations
def checkall(P,blocks,tv,p):
    Q={k:[int(expand(x).subs(t,tv))%p for x in v] for k,v in P.items()}
    bs=set(map(frozenset,blocks)); bad=[]
    for tr in combinations(range(13),3):
        d=Matrix([Q[i] for i in tr]).det()%p
        if (d==0)!=(frozenset(tr) in bs): bad.append(tr)
    return Q,bad
Q,bad=checkall(P,blocksA,4,7); print('A over F7 with t=4: mismatches',bad); print(Q)
# which blocks remain as conditions symbolically (all blocks)
print('block dets symbolic (nonzero ones):',[ (b,det3(*[P[i] for i in b])) for b in blocksA if det3(*[P[i] for i in b])!=0])

print("=== Layout B ===")
P={0:M(1,0,0),3:M(0,1,0),4:M(0,0,1),6:M(1,1,1)}
r=meet(P[0],P[3],P[4],P[6]); print('P10',r.T,prop(r,M(1,1,0))); P[10]=M(1,1,0)
P[7]=t*P[0]+P[6]; print('P7',P[7].T,'det(3,6,7)',det3(P[3],P[6],P[7]))
r=meet(P[3],P[6],P[4],P[7]); print('P8',factor(r).T,prop(r,M(t+1,1,t+1))); P[8]=M(t+1,1,t+1)
r=meet(P[0],P[4],P[3],P[7]); print('P9',factor(r).T,prop(r,M(t+1,0,1))); P[9]=M(t+1,0,1)
r=meet(P[0],P[8],P[3],P[4]); print('P11',factor(r).T,prop(r,M(0,1,t+1))); P[11]=M(0,1,t+1)
c12=M((t+1)*(t**2+t+1),(t+1)**2,2*t**2+2*t+1)
r=meet(P[6],P[9],P[7],P[11]); print('P12',factor(r).T,prop(r,c12)); P[12]=c12
c1=M((2*t+1)*(t**2+t+1),(t+1)**2,2*t**2+2*t+1)
r=meet(P[0],P[12],P[7],P[10]); print('P1',factor(r).T,prop(r,c1)); P[1]=c1
print('det(8,10,12)',det3(P[8],P[10],P[12]))
print('det(1,9,11)',det3(P[1],P[9],P[11]))
print('(t-3)(t^2+3t+1)',expand((t-3)*(t**2+3*t+1)))
print('49 identity',(lambda u:u**2+21*u+49)(-2))
for k in (12,1):
    v=P[k]; print('res pairs',k,[resultant(v[i],v[j],t) for i,j in [(0,1),(0,2),(1,2)]])
P[2]=meet(P[1],P[8],P[3],P[12]); P[5]=meet(P[1],P[6],P[2],P[7])
blocksB=[(0,1,12),(0,3,10),(0,4,9),(0,6,7),(0,8,11),(1,2,8),(1,5,6),(1,7,10),(1,9,11),(2,3,12),(2,5,7),(2,6,11),(2,9,10),(3,4,11),(3,6,8),(3,7,9),(4,5,12),(4,6,10),(4,7,8),(5,8,9),(5,10,11),(6,9,12),(7,11,12),(8,10,12)]
Q,bad=checkall(P,blocksB,6,11); print('B over F11 t=6 mismatches',bad); print(Q)
