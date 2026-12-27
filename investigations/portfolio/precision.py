"""Finite checks for the parameter law and the C05 coding metric."""
from itertools import product
from fractions import Fraction

for modulus in (2, 4, 8):
    pairs = list(product(range(modulus), repeat=2))
    total = count = 0
    for a, b, c, d in product(range(modulus), repeat=4):
        if not (a % 2 or c % 2):
            continue
        total += len({((a*x+b*y) % modulus, (c*x+d*y) % modulus) for x,y in pairs})
        count += modulus**2
    law = Fraction(total, count)
    assert law == Fraction(2, 3) + Fraction(1, 3*modulus**2)
    print("image probability mod", modulus, law)

for k in range(1, 10):
    m = 3**(k+1)
    half = pow(2, -1, m)
    cells = set()
    for word in product(range(2), repeat=k):
        a = b = 0
        for j in reversed(word):
            a, b = 6*b % m, ((3*a+33*j)*half + 3*b) % m
        cells.add((a,b))
    assert len(cells) == 2**k
print("distinct seeded cells through width 9")
