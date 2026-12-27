#!/usr/bin/env python3
"""Exact-rational replay for width-two W03/C05 wrong-value diagnostics.

The finite box is only a sanity check.  The unrestricted statements are proved
in the accompanying report by parity in Z_2.
"""
from fractions import Fraction as Q

R = ((Q(0), Q(6)), (Q(3, 2), Q(3)))


def add(x, y):
    return tuple(x[i] + y[i] for i in range(2))


def mat(x):
    return tuple(sum(R[i][j] * x[j] for j in range(2)) for i in range(2))


def branch(z, j, c):
    return add(mat(z), tuple(j * t for t in c))


def actual(z, width, c):
    for _ in range(width):
        j = int(z[0]) % 2
        z = branch(z, j, c)
        assert all(t.denominator == 1 for t in z)
    return z


def formal(z, word, c):
    for j in reversed(word):
        z = branch(z, int(j), c)
    return z


def run(name, c):
    print(name)
    for word in ("0", "1", "00", "01", "10", "11"):
        counts = dict(A=0, I=0, F=0, W=0)
        for a in range(-16, 16):
            for b in range(-16, 16):
                z = (Q(a), Q(b))
                endpoint = formal(z, word, c)
                integral = all(t.denominator == 1 for t in endpoint)
                admissible = (a % 2 == int(word[-1]))
                if len(word) == 2:
                    middle = branch(z, int(word[-1]), c)
                    admissible = admissible and middle[0].denominator == 1 and int(middle[0]) % 2 == int(word[-2])
                if admissible:
                    counts["A"] += 1
                if integral:
                    counts["I"] += 1
                if integral and not admissible:
                    counts["F"] += 1
                if integral and actual(z, len(word), c) != endpoint:
                    counts["W"] += 1
        bad = len(word) == 2 and word[0] == "1"
        assert counts == dict(A=0 if bad else 512, I=512, F=512 if bad else 0, W=512 if bad else 0)
        print(f"  {word}: {counts}")


if __name__ == "__main__":
    run("C05 c=(0,33/2)", (Q(0), Q(33, 2)))
    run("W03 c=(26,43/2)", (Q(26), Q(43, 2)))
