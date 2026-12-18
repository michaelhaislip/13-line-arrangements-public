"""Minimal exact multivariate polynomial arithmetic over Z or Q (Python ints / Fractions only).
A polynomial is a dict {exponent tuple over VARS: coefficient}. Variables are fixed: s, t, w."""
from fractions import Fraction
import re

VARS = ("s", "t", "w")
ZERO = {}
ONE = {(0, 0, 0): 1}

def const(c): return {(0, 0, 0): c} if c else {}
def var(name):
    e = [0, 0, 0]; e[VARS.index(name)] = 1; return {tuple(e): 1}

def add(p, q, sign=1):
    r = dict(p)
    for m, c in q.items():
        v = r.get(m, 0) + sign*c
        if v: r[m] = v
        else: r.pop(m, None)
    return r

def mul(p, q):
    r = {}
    for m1, c1 in p.items():
        for m2, c2 in q.items():
            m = (m1[0]+m2[0], m1[1]+m2[1], m1[2]+m2[2])
            v = r.get(m, 0) + c1*c2
            if v: r[m] = v
            else: r.pop(m, None)
    return r

def scal(c, p): return {m: c*v for m, v in p.items()} if c else {}

def cross(u, v):
    return (add(mul(u[1], v[2]), mul(u[2], v[1]), -1),
            add(mul(u[2], v[0]), mul(u[0], v[2]), -1),
            add(mul(u[0], v[1]), mul(u[1], v[0]), -1))

def det(u, v, w):
    c = cross(v, w)
    return add(add(mul(u[0], c[0]), mul(u[1], c[1])), mul(u[2], c[2]))

def is_zero(p): return not p

def mod(p, q):
    """Reduce coefficients mod prime q (Fractions allowed if denominators are prime to q)."""
    r = {}
    for m, c in p.items():
        if isinstance(c, Fraction):
            assert c.denominator % q, "denominator divisible by p"
            v = c.numerator * pow(c.denominator, q-2, q) % q
        else: v = c % q
        if v: r[m] = v
    return r

def to_str(p):
    """Singular-compatible string."""
    if not p: return "0"
    out = []
    for m, c in sorted(p.items(), reverse=True):
        c = Fraction(c)
        mag = abs(c)
        f = [str(mag.numerator) if mag.denominator == 1 else f"{mag.numerator}/{mag.denominator}"]
        sign = "-" if c < 0 else "+"
        for v, e in zip(VARS, m):
            if e: f.append(v if e == 1 else f"{v}^{e}")
        out.append(sign + "*".join(f))
    r = "".join(out)
    return r[1:] if r.startswith("+") else r

def parse(s):
    """Parse Singular output such as -1/6*s*t^2+3*w-2 into a polynomial with Fraction coefficients."""
    s = s.replace(" ", "").replace("\n", "")
    if s in ("", "0"): return {}
    p = {}
    for term in re.findall(r"[+-]?[^+-]+", s):
        sign = -1 if term[0] == "-" else 1
        term = term.lstrip("+-")
        coef = Fraction(1); e = [0, 0, 0]
        for f in term.split("*"):
            if re.fullmatch(r"\d+(/\d+)?", f): coef *= Fraction(f)
            else:
                m = re.fullmatch(r"([stw])(\^(\d+))?", f)
                if not m: raise ValueError("bad factor " + f)
                e[VARS.index(m.group(1))] += int(m.group(3) or 1)
        p = add(p, {tuple(e): sign*coef})
    return p
