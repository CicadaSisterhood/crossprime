"""Deterministic finite cross-checks. Python 3 standard library only."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb

def gauss(x, y):
    a, b = (x-y) % 6, y % 3
    u, v = x-a-b, y-b
    if a % 2 == 0:
        c, d = 7*u + 9*v, 7*u - 7*v
    else:
        c, d = u+v, u-v
    assert c % 6 == d % 6 == 0
    return c//6, d//6

def label(z):
    x, y = z
    return (x-y) % 6, y % 3

# Λ² = (18i). Every residue modulo it occurs once.
edges = Counter((label(z), label(gauss(*z))) for z in product(range(18), repeat=2))
assert sum(edges.values()) == 324
assert not any(a%2 == 0 and c%2 == 1 for (a,b),(c,d) in edges)
print("Gaussian two-label frequencies (multiplicity: number of pairs)",
      sorted(Counter(edges[u,v] for u,v in product(product(range(6),range(3)), repeat=2)).items()))
for r in (30, 60, 120):
    total = Counter()
    for x,y in product(range(-r,r+1), repeat=2):
        s = x*x + y*y
        if not 0 < s <= r*r:
            continue
        total[(x-y)%2] += Fraction(1,s)
        if (x-y)%2 == 0 and s >= 900:
            u,v = gauss(x,y)
            assert (u-v)%2 == 0 and u*u+v*v > s
    print("disk",r,"even weight fraction (rounded)",round(float(total[0]/sum(total.values())),6))

def ternary(z):
    return (z+(0,5,1)[z%3])//3

for k in (2,3,5,8):
    q = 3**k
    n = sum(z%3 != ternary(z)%3 for z in range(1,q+1))
    assert 3*n == 2*q
    print("ternary",k,n,q,Fraction(n,q))

# Binary T3 under the intended run clock. Validate the z cylinder
# (1100)^(m/2)1. Check the first hit in the run clock, not H^m.
def shortened(z):
    return (3*z+1)//2 if z%2 else z//2

def run(z):
    j = z%2
    while z%2 == j:
        z = shortened(z)
    return z

for m in (2,4,6):
    x = 100000
    goal = [1,1,0,0]*(m//2)+[1]
    lo,hi = [Fraction(k,10)*x*Fraction(4,3)**m for k in (8,9)]
    hits = 0
    for z in range(-(-lo.numerator//lo.denominator),int(hi)+1):
        a = z
        for bit in goal:
            if a%2 != bit:
                break
            a = shortened(a)
        else:
            hits += 1
            w = z
            for _ in range(m):
                assert w > x
                w = run(w)
            assert 1 <= w <= x
    assert abs(hits - (hi-lo)/2**(2*m+1)) <= 1
    print("binary run cylinder",m,"hits",hits)
print("block growth base", comb(15,7)**2*Fraction(3,4)**16/4**8)
