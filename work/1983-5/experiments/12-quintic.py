"""Exact certificates for the reflection-symmetric quintics. Python 3, no dependencies."""
from fractions import Fraction as R

examples = [
    (1, (1, -39, 57, 63), (1495, -9690, -8096, 24738, 18045),
     (-138332, -71189, 14531, 57899), (6, 2)),
    (3, (1, -30, -11, 16), (738, 334, -5618, -5398, -520),
     (-920077, -110091, -41594, 33686), (6, 1)),
    (5, (1, -54, -71, -19), (2634, 14210, 18178, 6802, 5),
     (-135772382, -125266, -115544, -26807), (5, 1)),
]


def value(p, x):
    return sum(v * x**i for i, v in enumerate(p))


def check(directions, b, c, centers, expected):
    # f = x y^4 + b y^2 + integral(c/4)
    # Leading is x(y^4 + b3 x^2 y^2 + c4 x^4/20).
    assert c[4] and 5 * b[3]**2 > c[4]
    assert directions == (3 if c[4] < 0 else 5 if b[3] < 0 else 1)
    maxima = minima = 0
    last = None
    for center in centers:
        m = R(center, 100000)
        h = R(1, 10000)
        lo, hi = m - h, m + h
        assert last is None or lo > last
        last = hi
        assert value(c, lo) * value(c, hi) < 0
        radius = abs(m) + h
        assert abs(value(b, m)) > h * sum(
            i * abs(b[i]) * radius**(i-1) for i in (1, 2, 3))
        maxima += value(b, m) < 0 and value(c, hi) < 0
        minima += value(b, m) > 0 and value(c, hi) > 0
    r = [0, 0, *c]
    for i, u in enumerate(b):
        for j, v in enumerate(b):
            r[i+j] += (1-i-j) * u * v
    for q in (1, 2, 3, 4, 5, -15):
        x = -R(1, q)
        assert value(r, x) == 0 and x * value(b, x) < 0
        horizontal = sum(i * r[i] * x**(i-1) for i in range(1, 7))
        assert horizontal
        maxima += 2 * (x < 0 and horizontal < 0)
        minima += 2 * (x > 0 and horizontal > 0)
    assert (maxima, minima) == expected
    print(directions, "real directions:", maxima, "maxima,", minima,
          "minima,", 16-maxima-minima, "saddles")


if __name__ == "__main__":
    for row in examples:
        check(*row)
