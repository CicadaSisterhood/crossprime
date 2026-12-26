#!/usr/bin/env python3
"""Finite exact audit of scalar accelerated words and inverse congruences.

Uses only Python integers and exhaustive enumeration on declared finite ranges.
It checks signed states, negative offsets, and a composite selector p. This is
finite evidence for these instances, not a proof of the general word claim.
"""
from itertools import product
from math import gcd


def vp_p(n, p):
    """Exponent of the full (possibly composite) integer p dividing n; n != 0."""
    assert n != 0 and p >= 2
    a = 0
    while n % p == 0:
        n //= p
        a += 1
    return a


def step(z, p, q, bs):
    """One accelerated step; None is the absorbing zero-numerator outcome."""
    assert z % p != 0
    j = z % p
    numerator = q * z + bs[j - 1]
    assert numerator % p == 0, (z, j, numerator)
    if numerator == 0:
        return None, (j, "zero")
    a = vp_p(numerator, p)
    out = numerator // (p**a)
    assert out % p != 0
    return out, (j, a)


def run(z, r, p, q, bs):
    word = []
    for _ in range(r):
        if z == 0:
            return 0, tuple(word), True
        z, pair = step(z, p, q, bs)
        word.append(pair)
        if z is None:
            return 0, tuple(word), True
    return z, tuple(word), False


def affine(word, p, q, bs):
    """Return s,T with composition (q^r*w+T)/p^s exactly."""
    s, T = 0, 0
    for j, a in word:
        assert isinstance(a, int) and a >= 1
        T = q * T + bs[j - 1] * p**s
        s += a
    return s, T


def inverse_from_final(M, word, p, q, bs):
    """Exact reverse steps, or None if a required q-division is not integral."""
    z = M
    for j, a in reversed(word):
        if z % p == 0:  # exact acceleration depth requires a nonmultiple output
            return None
        num = p**a * z - bs[j - 1]
        if num % q:
            return None
        z = num // q
        if z % p != j:
            return None
        # The reconstructed numerator is p^a times the prior output; since
        # that output is not divisible by p, its full-p divisibility depth is exactly a.
        if (q * z + bs[j - 1]) % (p ** (a + 1)) == 0:
            return None
    return z


def congruence_preimage(M, word, p, q, bs):
    """Return the affine inverse if the single q^r congruence holds."""
    s, T = affine(word, p, q, bs)
    if (p**s * M - T) % (q ** len(word)):
        return None
    numerator = p**s * M - T
    assert numerator % (q ** len(word)) == 0
    return numerator // (q ** len(word))


def audit_case(p, q, bs, start_lo=-30, start_hi=30, rmax=3, amax=3,
               final_lo=-15, final_hi=15):
    assert len(bs) == p - 1 and gcd(p, q) == 1
    assert all((q * j + bs[j - 1]) % p == 0 for j in range(1, p))
    checked_actual = checked_converse = zero_inputs = tested = 0

    # Actual signed dynamics: every start outside pZ has a word whose
    # affine composition agrees exactly, and its final state passes the
    # congruence test when the word has length r.
    for r in range(1, rmax + 1):
        for initial in range(start_lo, start_hi + 1):
            if initial % p == 0:
                continue
            final, word, terminated = run(initial, r, p, q, bs)
            if terminated:
                assert final == 0
                zero_inputs += 1
                continue
            s, T = affine(word, p, q, bs)
            assert p**s * final == q**r * initial + T
            assert (p**s * final - T) % q**r == 0
            assert congruence_preimage(final, word, p, q, bs) == initial
            assert inverse_from_final(final, word, p, q, bs) == initial
            checked_actual += 1

    # Independent bounded enumeration of signed words and nonmultiple final
    # states: the one congruence predicts a unique integral predecessor, and
    # explicit reversed branches must recover it and replay the exact word.
    for r in range(1, rmax + 1):
        for labels in product(range(1, p), repeat=r):
            for depths in product(range(1, amax + 1), repeat=r):
                word = tuple(zip(labels, depths))
                for M in range(final_lo, final_hi + 1):
                    if M % p == 0:
                        continue
                    tested += 1
                    predicted = congruence_preimage(M, word, p, q, bs)
                    reversed_value = inverse_from_final(M, word, p, q, bs)
                    assert (predicted is None) == (reversed_value is None), (p, q, word, M)
                    assert predicted == reversed_value
                    if predicted is None:
                        continue
                    assert predicted % p != 0
                    got, actual_word, terminated = run(predicted, r, p, q, bs)
                    assert not terminated and got == M and actual_word == word, (
                        p, q, word, M, predicted, got, actual_word)
                    checked_converse += 1

    return checked_actual, checked_converse, zero_inputs, tested


def pair_phase(p, q, b, n, xi):
    """Compare the two exact character arguments for a pair of total length 3.

    Label 1 is fixed on the first gap. The second shift cancels. Arithmetic
    below is in the original finite cyclic group, including for nonunits xi.
    """
    assert xi % q and 0 < xi < q**n
    d = xi * b[0] * (p-1)
    k = vp_p(d, q)
    if k >= n:
        assert d % q**n == 0
        return k
    c, modulus, reduced = d // q**k, q**n, q**(n-k)
    assert c % q
    for i in range(n // 2):
        # Use two possible preceding totals (only the empty prefix for i=0).
        for previous in sorted({2*i, 5*i}):
            for second in b:
                def phase(a):
                    u = b[0] * pow(p, -previous-a, modulus)
                    v = q * second * pow(p, -previous-3, modulus)
                    return xi * q**(2*i) * (u+v)
                raw = (phase(1) - phase(2)) % modulus
                phase_low = c * q**(2*i) * pow(p, 1-previous-3, reduced)
                assert raw == q**k * (phase_low % reduced)
    return k


def main():
    cases = [
        (2, 3, [3], "binary, positive offset; includes zero numerator at z=-1"),
        (3, 4, [-1, 1], "signed offsets; q composite"),
        (4, 3, [-3, -6, -9], "composite p; all selector congruences exact"),
        (5, 6, [-96, 3, 2, 6], "neither half-line satisfies the positivity hypothesis"),
    ]
    for p, q, bs, description in cases:
        actual, converse, zeros, tested = audit_case(p, q, bs)
        print(f"PASS p={p} q={q} b={bs}: {description}")
        print("  ranges: starts [-30,30], final states [-15,15]; lengths 1..3;")
        print("          inverse test uses all labels and depths 1..3; p-nonmultiples only")
        print(f"  checked actual prefixes={actual}, admissible word/final pairs={converse}/{tested},")
        print(f"  zero-terminated actual prefixes={zeros}")
        if p < q:
            losses = [pair_phase(p, q, bs, n, xi) for n in range(2, 5)
                      for xi in range(1, q**n) if xi % q]
            print(f"  pair phase at levels 2..4: {len(losses)} new characters,"
                  f" maximum full-q loss={max(losses)}")
    # Full-q divisibility cannot be inferred by treating q as prime.
    assert pair_phase(5, 6, [-96, 3, 2, 6], 9, 3**6) == 7
    print("PASS composite q=6 at n=9, xi=729: exact loss 7")
    # The zero case explicitly includes a negative starting state. For p=2,
    # q=3, b_1=3, z=-1 has numerator exactly zero and must terminate at 0.
    z, pair = step(-1, 2, 3, [3])
    assert z is None and pair == (1, "zero")
    print("PASS explicit signed zero numerator: p=2 q=3 b=[3], z=-1 -> absorbing 0")


if __name__ == "__main__":
    main()
