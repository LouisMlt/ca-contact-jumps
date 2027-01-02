"""Finite consistency checks for CP90. Run with Python 3, SymPy and mpmath."""
from itertools import combinations
import sympy as sp
from mpmath import iv, mp


def grid():
    p, v, t = sp.symbols("p v t")
    f = (1 + v*t)**2 * sp.exp(-p*v*t)
    deriv = -p*t**3 * sp.exp(-p*v*t) * ((p*(1+v*t))**2 - 6*p*(1+v*t) + 6)
    assert sp.simplify(sp.diff(f, v, 3) - deriv) == 0
    Z = sp.symbols("Z")
    good = 0
    for M in range(3, 10):
        for m, n in combinations(range(1, M), 2):
            for z in [sp.Rational(1, 2), sp.Rational(2, 3)]:
                t = sp.Rational(1, 101)
                b = [101 * int(z.p)**M * (1+j*t) / z**j for j in range(M+1)]
                assert all(x.is_Integer for x in b)
                F, G = [M*b[j]*Z**j - j*b[M]*Z**M - (M-j)*b[0] for j in (m, n)]
                assert sp.resultant(F, G, Z) == 0
                assert sp.resultant(F, G + M*Z**n, Z) != 0
                assert z*sp.diff(F, Z).subs(Z, z) == -M*m*b[0]*(M-m)*t
                alpha, xi = b[0]*(M-m)*z**(-m), b[M]*m*z**(M-m)
                assert alpha + xi == M*b[m]
                assert alpha**(M-m)*xi**m == (b[0]*(M-m))**(M-m)*(b[M]*m)**m
                assert b[m]*(M-m) - alpha == b[m]*m*(M-m)*t/(1+m*t)
                good += 1
    print("Third derivative and", good, "paired resultant and norm identity tests passed.")


def signs():
    # Test the full geometric sum, including the two small logarithms.
    mp.dps, iv.dps = 110, 90
    def residual(ctx, x, b, X):
        return (x + ctx.log(x/b) + ctx.log(1-ctx.exp(-x))
                - ctx.log(1-ctx.exp(-x/b)) - X)

    def root_interval(b, c, base):
        X = mp.mpf(c)*base*mp.sqrt(base)/10
        x = mp.findroot(lambda x: residual(mp, x, b, X), X, verify=False)
        lower = mp.nstr(x-mp.mpf("1e-55"), 95)
        upper = mp.nstr(x+mp.mpf("1e-55"), 95)
        Xiv = iv.mpf(c)*base*iv.sqrt(base)/10
        assert residual(iv, iv.mpf(lower), b, Xiv) < 0
        assert residual(iv, iv.mpf(upper), b, Xiv) > 0
        return iv.mpf([lower, upper])

    r, s = 3, 1
    for j in range(1, 33):
        r, s = 7*r+24*s, 2*r+7*s
        b1 = (r-1)//2
        b3 = 3*(b1-1)
        assert r*r-12*s*s == -3 and r % 2 == 1
        assert b1**3-s*s*b3 == 1
        if 3 <= j <= 7:
            for c, sign in ((7, 1), (13, -1)):
                x0, x1, x3 = [root_interval(b, c, b1) for b in (s, b1, b3)]
                # Retain the pre-asymptotic exception at (3, 0.7).
                expected = -1 if (j, c) == (3, 7) else sign
                assert expected*(2*x0-3*x1+x3) > 0
    print("32 exact Pell cases and 10 numerical sign tests passed (30 interval brackets).")


def quadrature():
    # Tang–Wu–Xu, Hexagon 2612.01271v1, Lemma 2.1, recomputed over Q.
    t = sp.symbols("t")
    nodes = [0, sp.Rational(3,20), sp.Rational(1,4), sp.Rational(5,8), sp.Rational(11,12), 1]
    P = sp.prod(t-y for y in nodes)
    def L(g):
        return sum(a*(sp.Rational(1,4)**k-1)/(2*k+1)
                   for (k,), a in sp.Poly(g, t).terms())
    assert [L(P*t**k) for k in range(3)] == [0, 0, -sp.Rational(23,921600)]
    print("Three quadrature identities passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    grid()
    signs()
    quadrature()
