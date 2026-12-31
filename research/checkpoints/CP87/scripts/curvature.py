"""Finite checks for (383) and the inverse curvature argument. Requires mpmath."""
import mpmath as mp
mp.mp.dps = 80
M = 1/mp.log(2)

def f(z):
    return z*mp.log(z*(-mp.expm1(-1/z))) if z else mp.mpf(0)

def curvature(z):
    L = 1/z
    return L*(1-(L/(2*mp.sinh(L/2)))**2)

if __name__ == "__main__":
    for i in range(1, 257):
        z = M*i/256
        assert mp.almosteq(mp.diff(f,z,2), curvature(z))
        assert curvature(z) > 0
    for j in (1, 2):
        bound = j*f(M)-3*f(j*M/3)
        print("triple spread at", j, mp.nstr(bound, 12))
        assert bound < 1
    assert f(M)-4*f(M/4) > 1
    assert f(M)/(3*M)-f(mp.mpf(1)/3) > mp.mpf(1)/4
    for q,b in ((2,100),(3,50),(5,30),(19,15),(101,9),(10007,5),(1000000007,2)):
        S = sum(q**i for i in range(1,b+1))
        z = 1/mp.log(q)
        X = mp.log(S/z)
        assert abs(b-X*z-f(z)+z*mp.log1p(-mp.mpf(q)**(-b))) < mp.mpf("1e-74")
    for X in (50,100,200):
        inv = [mp.findroot(lambda z: X*z+f(z)-b, mp.mpf(b)/X)
               for b in range(2, int(X*M)-1)]
        assert all(mp.im(y)==0 for y in inv)
        minimum = min(X**3*(2*y-x-z) for x,y,z in zip(inv,inv[1:],inv[2:]))
        assert minimum>0
        print("X", X, "scaled minimum second difference", mp.nstr(minimum, 12))
