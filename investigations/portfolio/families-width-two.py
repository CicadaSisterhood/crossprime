"""Exact checks for the width-two family in agent_work_product/portfolio/families.md."""
from fractions import Fraction as Q

A = ((-6, -6), (-3, -6))
R = ((Q(-3), Q(-6)), (Q(-3, 2), Q(-6)))


def mm(X, Y):
    return tuple(tuple(sum(X[i][k] * Y[k][j] for k in range(2))
                       for j in range(2)) for i in range(2))


def mv(X, v):
    return tuple(sum(X[i][k] * v[k] for k in range(2)) for i in range(2))


def cramer(A, t, x):
    d = A[0][0] * A[1][1] - A[0][1] * A[1][0]
    v = (x[0] - t[0], x[1] - t[1])
    n = (v[0] * A[1][1] - A[0][1] * v[1],
         A[0][0] * v[1] - v[0] * A[1][0])
    return d, n, all(z % d == 0 for z in n)


R2 = mm(R, R)
assert R2 == ((18, 54), (Q(27, 2), 45))

for m in (-5, -3, -1, 1, 3, 5):
    x = (-3 * m, -3 * m)
    c = (Q(213 * m), Q(345 * m, 2))
    t1 = (c[0] + R[0][0], c[1] + R[1][0])
    assert all(z.denominator == 1 for z in t1)
    assert mv(R2, x) == tuple(Q(x[i]) - c[i] for i in range(2))
    assert mv(R, x) == (27 * m, Q(45 * m, 2))
    assert (x[0] - t1[0]) % 6 == 3
    assert x[0] % 6 == 3

# Backlog controls: full image membership checks.
A_task = ((0, 6), (3, 3))
assert not cramer(A_task, (0, 0), (-9, -18))[2]
assert not cramer(A_task, (0, 18), (-9, -18))[2]
assert not cramer(A_task, (26, 23), (-1, -1))[2]
A_e06_0 = ((0, 3), (3, 0))
A_e06_1 = ((3, 0), (0, 6))
assert not cramer(A_e06_0, (0, 0), (1, 1))[2]
assert not cramer(A_e06_1, (-2, -8), (1, 1))[2]

# Forward control: the zero-label branches map (0,1) <-> (0,-1).
A_forward_0 = ((1, 0), (0, -1))
assert mv(A_forward_0, (0, -1)) == (0, 1)
assert mv(A_forward_0, (0, 1)) == (0, -1)

print("exact width-two checks passed")
