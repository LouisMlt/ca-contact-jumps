"""Exact finite identity checks for CP88. Python 3 and SymPy."""
from itertools import combinations, product
from math import factorial
import sympy as sp

z = sp.Symbol("z")
jets = branches = norms = moments = 0

def vand(nodes):
    return sp.prod(y-x for x,y in combinations(nodes,2))

def schur(nodes, k):
    return sp.Matrix([[x**i for i in k] for x in nodes]).det()/vand(nodes)

for u0 in range(1,5):
    for d in range(1,5):
        for u in range(u0+1):
            q=sp.prod(((z-w)/(u-w))**(d+1) for w in range(u0+1) if w!=u)
            a=sp.Symbol("a")
            inv=sp.series(1/q.subs(z,u+a),a,0,d+1).removeO()
            for v in range(d+1):
                poly=sp.Poly(q*(z-u)**v*sum(inv.coeff(a,j)*(z-u)**j for j in range(d-v+1))/factorial(v),z)
                assert poly.degree() < (u0+1)*(d+1)
                for j in range(d+1):
                    for w in range(u0+1):
                        assert poly.eval(w)==int((w,j)==(u,v))
                        jets+=1
                    poly=poly.diff()

for m in range(2,6):
    nodes=[sp.Integer(j) for j in range(2,m+1)]
    for k in combinations(range(m+3),m):
        for s in (sp.Integer(0),sp.Integer(-1),sp.Integer(m+2)):
            assert schur(nodes+[s],k)==sum(
               s**(sum(k)-sum(h)-m+1)*schur(nodes,h)
               for h in product(*(range(i,j) for i,j in zip(k,k[1:]))))
            branches+=1

p,y=sp.symbols('p y')
for d in range(3,8):
    for r in range(d):
        for deg in range(1,4):
            f=sum((p+2*i)**deg*z**i for i in range(deg+1))
            poly=sp.Poly(sp.resultant(p**r*z**d-(p-1)*y, f,z),p,y)
            assert not poly.is_zero and poly.degree(p)<=2*d*deg and poly.degree(y)<=deg
            norms+=1

for ell in (sp.Integer(5),sp.Integer(23),sp.Integer(130)):
    # Expand exp(v) as powers v^k/k!, v=z/(1-z/ell).
    g=[sp.Integer(1)]+[sum(sp.binomial(j-1,k-1)/ell**(j-k)/factorial(k) for k in range(1,j+1)) for j in range(1,26)]
    for j in range(1,len(g)-1):
        assert (j+1)*g[j+1]==(1+2*j/ell)*g[j]-(j-1)*g[j-1]/ell**2
        moments+=1
print(dict(jets=jets,branching=branches,resultants=norms,recurrences=moments))

x = sp.Symbol("x",positive=True)
f = sp.Function("f")(x)
assert sp.simplify(sp.wronskian([sp.Integer(1),x,f,x*f],x)
                   -3*f.diff(x,2)**2+2*f.diff(x)*f.diff(x,3))==0
# u=1/x, v=1/log x.  Form x^j f^(j)/f by the Euler derivative.
# At infinity u decays faster than any power of v.
u,v = sp.symbols("u v")
for r in range(3):
    a=sp.Rational(1-r,3)
    h=(1/(1-u)-r-v)/3
    terms=[sp.Integer(1)]
    for j in range(3):
        q=terms[-1]
        terms.append(sp.cancel(-u*q.diff(u)-v**2*q.diff(v)+(h-j)*q))
    b,c,e=[sp.cancel(t.subs(u,0)) for t in terms[1:]]
    assert c != 0
    ratio=sp.cancel(3-2*b*e/c**2)
    expected=(a+1)/(a-1)
    assert sp.limit(ratio,v,0)==expected
    print("r =",r,"pivot limit",expected)
