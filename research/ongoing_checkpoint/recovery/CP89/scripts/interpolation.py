"""Finite checks for the binomial estimates of Checkpoint 89.

All assertions use integer or rational arithmetic. No test assumes the existence
of exceptional hits or verifies a uniform collision assertion.
"""
from fractions import Fraction
from math import factorial, comb


def newton(s, x):
    c = y = Fraction(1)
    for k in range(s):
        c = c * (x - k) / (k + 1)
        y += c
    return y


def ilog3(x):
    j = 0
    while x >= 3:
        x //= 3
        j += 1
    return j


def residue(x, modulus):
    return x.numerator * pow(x.denominator, -1, modulus) % modulus


interpolations = congruences = shifted = errors = differences = 0
for s in (5, 8, 13, 23, 41, 79):
    for k in range(s + 1):
        assert newton(s, k) == 2**k
        interpolations += 1
    for p, q in ((5, 7), (5, 11), (7, 11)):
        a = 6
        h = Fraction(p - 1, p**5) + Fraction(q - 1, q**6)
        D = factorial(s) * (p**5 * q**6)**s
        for ell in (1, 5, 13, 22):
            y = newton(s, s // 2 + 3**a * ell * h)
            assert (D * y).denominator == 1
            r = y - 2**(s // 2)
            assert residue(r, 3**(a - ilog3(s))) == 0
            congruences += 1
        N = 10 * s
        h = Fraction(p - 1, p**5)
        for tau in (2**N, 2**N + 1, 2**N + 37):
            x = s // 2 + tau * h
            for label in (0, 1, s // 2, s):
                r = residue((label - x) * 2**N, 3**s)
                y = newton(s, x + Fraction(r, 2**N))
                assert (factorial(s) * (2**N * p**5)**s * y).denominator == 1
                assert residue(y - 2**label, 3**(s - ilog3(s))) == 0
                shifted += 1

for s in (15, 30, 60, 90):
    for x3 in range(s, 2 * s + 1):
        x = Fraction(x3, 3)
        y = newton(s, x)
        b = Fraction(1, 2**(s // 2))
        assert (y - b)**3 <= 2**x3 <= (y + b)**3
        errors += 1

# High differences at one prime inevitably have zero label sum.
for s in (5, 8, 13, 23):
    coeff = [(-1)**j * comb(s + 1, j) for j in range(s + 2)]
    vals = [newton(s, s // 2 + Fraction((j + 1) * 3**s, 2**(3*s)))
            for j in range(s + 2)]
    assert sum(c * y for c, y in zip(coeff, vals)) == sum(coeff) == 0
    assert sum(map(abs, coeff)) == 2**(s + 1)
    differences += 1

print(f"{interpolations} interpolation, {congruences} congruence, "
      f"{shifted} shifted, {errors} tail, {differences} difference checks")


# Derivative and denominator identities in Proposition 171.
from math import lcm

derivatives = 0
for s in range(1, 81):
    L = lcm(*range(1, s + 1))
    half = (s + 1) // 2
    assert (lcm(*range(1, half + 1)) * comb(s, s // 2)) % L == 0
    for x in range(s + 1):
        a, b, derivative = Fraction(1), Fraction(0), Fraction(0)
        prefix = [1]
        for j in range(1, s + 1):
            a, b = a * (x - j + 1) / j, (b * (x - j + 1) + a) / j
            derivative += b
            prefix.append(prefix[-1] + comb(x, j))
        assert L * derivative == sum((-1)**(j - 1) * (L // j) * prefix[s - j]
                                     for j in range(1, s + 1))
        derivatives += 1
print(f"{derivatives} derivative and 80 lcm checks")
