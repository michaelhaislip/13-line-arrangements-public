import itertools, sympy as sp, sys
lines=[l for l in open('data/layouts13_24.txt') if l.strip()]
t=sp.Symbol('t')
def run(idx, fr, q0, b0):
    typ,rest=lines[idx].split(":",1); B=[tuple(sorted(map(int,x.split()))) for x in rest.split(",")]; Bs=set(B)
    E=[(1,0,0),(0,1,0),(0,0,1),(1,1,1)]
    v={fr[i]:sp.Matrix(E[i]) for i in range(4)}; log=[]
    def prop():
        ch=True
        while ch:
            ch=False
            for q in range(13):
                if q in v: continue
                us=[b for b in B if q in b and all(x in v for x in b if x!=q)]
                if len(us)>=2:
                    Ls=[]
                    for b in us[:2]:
                        x,y=[z for z in b if z!=q]; Ls.append(v[x].cross(v[y]).applyfunc(sp.factor))
                    w=Ls[0].cross(Ls[1]).applyfunc(sp.expand)
                    g=sp.gcd(list(w)); w=(w/g).applyfunc(sp.factor) if g!=0 else w
                    v[q]=w; log.append((q,us[0],us[1],[sp.factor(c) for c in Ls[0]],[sp.factor(c) for c in Ls[1]],list(w),g)); ch=True
    prop()
    x,y=[z for z in b0 if z!=q0]; v[q0]=(t*v[x]+v[y]).applyfunc(sp.expand); log.append((q0,'param',b0,x,y))
    prop()
    print("layout",idx,"blocks",B); print("frame",fr)
    for L in log: print("  ",L)
    print("vectors:"); [print("  ",k,list(v[k])) for k in sorted(v)]
    print("block dets:")
    for b in B:
        d=sp.factor(sp.Matrix.hstack(*[v[i] for i in b]).det())
        if d!=0: print("  ",b,d)
    print("nonblock dets with roots:")
    for tr in itertools.combinations(range(13),3):
        if tr in Bs: continue
        d=sp.factor(sp.Matrix.hstack(*[v[i] for i in tr]).det())
        print("  ",tr,d)
run(int(sys.argv[1]), tuple(map(int,sys.argv[2].split(','))), int(sys.argv[3]), tuple(map(int,sys.argv[4].split(','))))
