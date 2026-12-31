"""Finite check of CP87 pressure against independent prefix hulls. Requires mpmath."""
import mpmath as mp
from itertools import accumulate
mp.mp.dps = 65

def events():
    out = []
    for p in range(2, 200):
        if any(p % d == 0 for d in range(2, p)):
            continue
        w = mp.log(p)
        S = 0
        for a in range(1, 12):
            S += p**a
            u = mp.log1p(1 / mp.mpf(S))
            out.append((w/u, w, u))
    return sorted(out)[:60]

def upper_hull(k, data):
    d = list(accumulate((w for _, w, _ in data), initial=mp.mpf(0)))
    u = list(accumulate((v for _, _, v in data), initial=mp.mpf(0)))
    v = [mp.exp(k*x) for x in u]
    def slope(i, j):
        return (v[j]-v[i])/(d[j]-d[i])
    keep = []
    for j in range(len(v)):
        while len(keep)>1 and slope(*keep[-2:]) < slope(keep[-1], j):
            keep.pop()
        keep.append(j)
    return [(k*v[i]/slope(i,j), k*v[j]/slope(i,j), i, j)
            for i,j in zip(keep,keep[1:])]

def violation(k, data, y):
    # Max tangent excess over s in each smooth piece on both sides of y.
    if any(t == y for t,_,_ in data):
        return True
    largest = mp.mpf(0)
    for sign in (-1, 1):
        ordered = [a for a in data if sign*(a[0]-y)>0]
        if sign < 0:
            ordered.reverse()
        U = mp.mpf(0)
        D = mp.mpf(0)
        for j,(t,w,u) in enumerate(ordered):
            U += u
            D += w
            next_t = (ordered[j+1][0] if j+1<len(ordered)
                      else (mp.inf if sign>0 else mp.mpf(0)))
            s = min(max(t,next_t),max(min(t,next_t), y*mp.exp(sign*k*U)))
            excess = sign*k*(s*U-D) - (s*mp.log(s/y)-s+y)
            largest = max(largest,excess)
    return largest>mp.mpf("1e-49")

if __name__ == "__main__":
    data = events()
    for k in (1, 2, 3, 5, 11):
        blocks = upper_hull(k,data)
        mesh = [p for a,b,i,j in blocks for p in (a,b,(a+b)/2)]
        mesh += [(b+c)/2 for (_,b,_,_),(c,_,_,_) in zip(blocks,blocks[1:])]
        mesh += [(a[0]+b[0])/2 for a,b in zip(data,data[1:])]
        for y in mesh:
            expected = any(a<y<b for a,b,i,j in blocks)
            if violation(k,data,y)!=expected:
                raise ArithmeticError((k,y))
        for a,b,i,j in blocks:
            assert abs((b-a)-k*sum(w for _,w,_ in data[i:j])) < mp.mpf("1e-50")
            assert abs(mp.log(b/a)-k*sum(u for _,_,u in data[i:j])) < mp.mpf("1e-50")
        print("k", k, "blocks", len(blocks), "tests", len(mesh))

