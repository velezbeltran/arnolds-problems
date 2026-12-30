"""Exact integer Hermite calculations for Arnold 1983-4, sizes 1 through 5.

See ../proofs/23-hermite.md for the parameter reductions, integer scaling
and proof. No nonstandard libraries. Use --details for the partition data.
"""
from argparse import ArgumentParser
from collections import Counter, defaultdict
from fractions import Fraction
from functools import cache, reduce
from itertools import combinations, product as cartesian
from math import comb
from operator import add, mul


def partitions(n, upper):
    if n == 0:
        yield ()
    for i in range(min(upper, n), 0, -1):
        for tail in partitions(n-i, i):
            yield (i,) + tail


def intervals(roots):
    """One interior rational point from each component of the complement."""
    x = sorted(set(roots))
    if not x:
        yield Fraction(0)
        return
    yield x[0] - 1
    for a, b in zip(x, x[1:]):
        yield (a+b)/2
    yield x[-1] + 1


def det(m, b, i, j, k):
    return (m[k]-m[i])*(b[i]-b[j]) + (b[k]-b[i])*(m[j]-m[i])


def factors(m, b):
    for i, j in combinations(range(len(m)), 2):
        if m[i] == m[j]:
            yield b[i] - b[j]
    for i, j, k in combinations(range(len(m)), 3):
        if m[i] != m[k]:
            yield det(m, b, i, j, k)


def charts(part):
    """Fix slopes, three intercepts and (at n=5) a transverse slice."""
    n = sum(part)
    m = [i for i, count in enumerate(part) for _ in range(count)]
    if len(part) <= 2:
        yield m, list(range(n)), None
        return
    i, j, k = 0, part[0], part[0]+part[1]
    b = [0]*n
    b[k] = 1
    free = [s for s in range(n) if s not in (i, j, k)]
    if len(free) <= 1:
        yield m, b, free[0] if free else None
        return
    u, v = free
    # Each forbidden equation is c + a*u + d*v = 0. Split the u-line
    # wherever a vertical exclusion occurs or two v thresholds meet.
    du, dv = [int(i == u) for i in range(n)], [int(i == v) for i in range(n)]
    roots = set()
    graphs = set()
    for c, a, d in zip(factors(m, b), factors(m, du), factors(m, dv), strict=True):
        if d:
            graphs.add((Fraction(-c, d), Fraction(-a, d)))
        elif a:
            roots.add(Fraction(-c, a))
        else:
            assert c
    for (w, r), (x, s) in combinations(graphs, 2):
        if r != s:
            roots.add((w-x)/(s-r))
    for t in intervals(roots):
        # Clear denominators by a positive dilation of the whole plane.
        fixed = [a*t.denominator for a in b]
        fixed[u] = t.numerator
        yield m, fixed, v


# Integer polynomials in ascending order of powers.
def multiply(a, b):
    p = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            p[i+j] += x*y
    return p


def product(xs):
    return reduce(multiply, xs, [1])


def evaluate(p, x):
    y = 0
    for a in reversed(p):
        y = y*x + a
    return y


def polynomials(m, b, free):
    n = len(m)
    direction = [int(i == free) for i in range(n)]

    def linear(c, a):
        assert a or c
        return [c, a] if a else [c]

    terms = [linear(c, a) for c, a in zip(factors(m, b), factors(m, direction), strict=True)]
    # All between-class slope differences are nonzero constants.
    h = product(terms)
    roots = {Fraction(-c, a) for term in terms if len(term) == 2 for c, a in [term]}
    tests = list(intervals(roots))
    power = len(h)
    scale = 1 + max(int(abs(x**power/evaluate(h, x))) for x in tests)
    h = [scale*a for a in h]
    assert all(evaluate(h, x)**2 > x**(2*power) for x in tests)
    ps = []
    characters = []
    symbols = {x:1 << i for i, x in enumerate(sorted(roots))}
    for i, j in combinations(range(n), 2):
        if m[i] == m[j]:
            continue
        score = [-(m[j]-m[i])**(n-2)]
        key = 0
        for k in range(n):
            if k not in (i, j):
                c, a = det(m, b, i, j, k), det(m, direction, i, j, k)
                score = multiply(score, linear(c, a))
                if a:
                    key ^= symbols[Fraction(-c, a)]
        ps.append(score)
        characters.append((key, 1 if score[-1] > 0 else -1))
    return h, ps, tests, characters


def power_traces(h2, limit):
    """Trace of multiplication by x^e modulo x^D - (h²)' for 0 ≤ e ≤ limit."""
    D = len(h2)
    derivative = [i*h2[i] for i in range(1, D)] + [0]
    powers = []
    a = [1] + [0]*(D-1)
    for _ in range(limit + D):
        powers.append(a)
        a = [0] + a[:-1] if not a[-1] else [
            c + a[-1]*v for c, v in zip([0]+a[:-1], derivative, strict=True)]
    return [sum(powers[i+j][j] for j in range(D)) for i in range(limit+1)]


def characteristic(M):
    """Exact coefficients of det(tI−M), highest powers first, for symmetric M."""
    # For M = [a vᵀ; v B] use det(tI-B) times
    # t-a-sum_{k>=0}(vᵀ B^k v)t^(-k-1). Only nonnegative powers survive.
    if not M:
        return [1]
    B = [row[1:] for row in M[1:]]
    v = M[0][1:]
    w = v
    terms = [1, -M[0][0]]
    for _ in B:
        terms.append(-sum(map(mul, v, w)))
        w = [sum(map(mul, row, w)) for row in B]
    return multiply(characteristic(B), terms)[:len(M)+1]


def variation(sequence):
    signs = [v > 0 for v in sequence if v]
    return sum(x != y for x, y in zip(signs, signs[1:]))


def signature(w, D, traces):
    sums = [sum(map(mul, w, traces[i:])) for i in range(2*D-1)]
    assert len(traces) >= len(w)+2*D-2
    matrix = [sums[i:i+D] for i in range(D)]
    poly = characteristic(matrix)
    return variation(poly) - variation(x if not i % 2 else -x for i, x in enumerate(poly))


def signatures(h, ps, characters, literal):
    h2 = multiply(h, h)
    D = len(h2)
    traces = power_traces(h2, 3*(D-1) + sum(len(p)-1 for p in ps))
    # Two products with the same odd-multiplicity linear factors have
    # identical signs off h=0 up to the sign of the leading coefficient.
    memo = {}
    result = []
    for mask in range(1 << len(ps)):
        key, sign = 0, 1
        for i, (k, s) in enumerate(characters):
            if mask >> i & 1:
                key ^= k
                sign *= s
        if literal:
            key = mask
        if key not in memo:
            w = product([h2] + [p for i, p in enumerate(ps) if mask >> i & 1])
            memo[key] = sign*signature(w, D, traces)
        result.append(sign*memo[key])
    return result, len(memo)


def moment_coefficients(c, m, q):
    # Coefficients of (c + sum Y_e)^q modulo Y_e² = 1.
    # By symmetry the coefficient of a subset depends only on its size.
    a = [1] + [0]*m
    for _ in range(q):
        a = [c*v + (j*a[j-1] if j else 0) + ((m-j)*a[j+1] if j < m else 0)
             for j, v in enumerate(a)]
    return [a[i.bit_count()] for i in range(1 << m)]


def histogram(c, m, sig):
    # Independent inversion of the characters to recover nonnegative counts.
    a = sig.copy()
    for i in range(m):
        for j in range(1 << m):
            if j >> i & 1:
                k = j ^ (1 << i)
                a[k], a[j] = a[k]+a[j], a[k]-a[j]
    counts = Counter()
    for j, x in enumerate(a):
        assert x >= 0 and x % (1 << m) == 0
        if x:
            counts[c + m - 2*j.bit_count()] += x >> m
    return counts, {i for i, v in enumerate(a) if v}


def regions(m, b, free, t):
    """Count colors directly by listing region sign vectors on vertical strips."""
    n = len(m)
    bs = [Fraction(y) for y in b]
    if free is not None:
        bs[free] = t
    crossing = [(bs[i]-bs[j])/(m[j]-m[i])
                for i, j in combinations(range(n), 2) if m[i] != m[j]]
    masks = {0}
    for x in intervals(crossing):
        y = [m[i]*x + bs[i] for i in range(n)]
        assert len(set(y)) == n
        mask = 0
        for i in sorted(range(n), key=y.__getitem__):
            mask |= 1 << i
            masks.add(mask)
    assert len(masks) == n+1+len(crossing)
    return sum((-1)**mask.bit_count() for mask in masks)


def solve(n, details=False, literal=False):
    U = 1 + comb(n, 2)
    Dmax = 2*(comb(n, 2)+2*comb(n, 3))+1
    q = 2*U*(n+1+2*n*Dmax.bit_length())
    c = int(n % 2 == 0)
    P = 0
    count = matrices = 0
    coefficients = {}
    for part in partitions(n, n):
        profile = Counter()
        orders = []
        for m, b, free in charts(part):
            h, ps, tests, keys = polynomials(m, b, free)
            orders.append(2*len(h)-1)
            size = len(ps)
            if size not in coefficients:
                coefficients[size] = moment_coefficients(c, size, q)
            sig, queried = signatures(h, ps, keys, literal)
            matrices += queried
            p = sum(map(mul, coefficients[size], sig))
            scored, masks = histogram(c, size, sig)
            assert p == sum(v*k**q for k, v in scored.items())
            # The interval masks give a direct independent sign check.
            expected = set()
            for t in tests:
                signs = [evaluate(e, t) for e in ps]
                assert all(signs)
                mask = sum(1 << i for i, v in enumerate(signs) if v < 0)
                assert regions(m, b, free, t) == c + size - 2*mask.bit_count()
                expected.add(mask)
            assert masks == expected
            profile.update(scored)
            P += p
        count += sum(profile.values())
        if details:
            print(part, 'orders', orders, 'score counts', dict(sorted(profile.items())))
    assert 0 < count < 2**(q//(2*U))
    M = sum(j**q <= P for j in range(1, U+1))
    print(f'n={n}  matrices={matrices}  samples={count}  q={q}  M={M}')
    return M


def raw_bounds(n):
    """The bounds from MomentSize.lean, with all maps of n labels to n classes."""
    U = 1 + n*n
    D = 2*(comb(n, 2)+2*comb(n, 3)) + 1
    return U, D, 2*U*(n*n.bit_length()+1+2*n*D.bit_length())


def add_exp(a, b):
    return tuple(map(add, a, b))


def times(p, q):
    """Multiply two sparse integer polynomials with tuple exponent vectors."""
    r = defaultdict(int)
    for a, x in p.items():
        for b, y in q.items():
            r[add_exp(a, b)] += x*y
    return {t:v for t, v in r.items() if v}


def raw_system(c):
    """The polynomials of StationaryData.lean without any parameter elimination."""
    n = len(c)
    k = 2*n
    zero = (0,)*k
    one = {zero:1}
    unit = [tuple(int(i == j) for j in range(k)) for i in range(k)]

    def diff(i, j):
        return {} if i == j else {unit[i]:1, unit[j]:-1}

    def triple(i, j, l):
        p = times(diff(c[l], c[i]), diff(n+i, n+j))
        r = times(diff(n+l, n+i), diff(c[j], c[i]))
        return {a:v for a in p.keys() | r.keys() if (v := p.get(a, 0)+r.get(a, 0))}

    h = one
    ps = []
    for i, j in combinations(range(n), 2):
        if c[i] == c[j]:
            h = times(h, diff(n+j, n+i))
            continue
        slope = diff(c[j], c[i])
        h = times(h, slope)
        p = {zero:-1}
        for l in range(n):
            if l != i and l != j:
                p = times(times(p, slope), triple(i, j, l))
        ps.append(p)
    H = comb(n, 2)
    for i, j, l in combinations(range(n), 3):
        if len({c[i], c[j], c[l]}) == 3:
            h = times(h, triple(i, j, l))
            H += 2
    assert h and all(sum(a) == H for a in h)
    g = times(h, h)
    # Store derivative terms as shifts after replacing X_i^D.
    D = 2*H+1
    shifts = [dict() for _ in range(k)]
    for a, v in g.items():
        for i, power in enumerate(a):
            if power:
                s = a[:i]+(power-1-D,)+a[i+1:]
                assert sum(s) == -2
                shifts[i][s] = v*power
    return D, shifts, g, ps


def raw_signatures(c):
    """Direct quotient arithmetic for the stationary system on 2n coordinates."""
    D, shifts, g, ps = raw_system(c)
    box = list(cartesian(range(D), repeat=len(shifts)))

    @cache
    def normal(a):
        for i, exponent in enumerate(a):
            if exponent >= D:
                r = defaultdict(int)
                for shift, v in shifts[i].items():
                    for b, x in normal(add_exp(a, shift)).items():
                        r[b] += v*x
                return {b:x for b, x in r.items() if x}
        return {a:1}

    @cache
    def trace(a):
        return sum(normal(add_exp(a, b)).get(b, 0) for b in box)

    sig = []
    for mask in range(1 << len(ps)):
        w = reduce(times, (p for i, p in enumerate(ps) if mask >> i & 1), g)
        M = [[sum(v*trace(add_exp(add_exp(a, b), t)) for t, v in w.items())
              for b in box] for a in box]
        assert M == list(map(list, zip(*M)))
        poly = characteristic(M)
        sig.append(variation(poly)-variation((-1)**i*v for i, v in enumerate(poly)))
    normal.cache_clear()
    trace.cache_clear()
    return len(box), len(ps), sig


def raw(n, details):
    U, _, q = raw_bounds(n)
    c = int(n % 2 == 0)
    P = count = matrices = 0
    for labels in cartesian(range(n), repeat=n):
        order, m, sig = raw_signatures(labels)
        scores, _ = histogram(c, m, sig)
        moment = sum(map(mul, moment_coefficients(c, m, q), sig))
        assert moment == sum(v*k**q for k, v in scores.items())
        count += sig[0]
        matrices += len(sig)
        P += moment
        if details:
            print(labels, 'order', order, 'signatures', sig, 'score counts', dict(scores))
    assert 0 < count < 2**(q//(2*U))
    M = sum(j**q <= P for j in range(1, U+1))
    print(f'n={n}  matrices={matrices}  samples={count}  q={q}  P={P}  M={M}')
    return M


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--details', action='store_true')
    parser.add_argument('--through', type=int, choices=range(1,6))
    parser.add_argument('--literal', action='store_true',
                        help='compute every trace matrix including equivalent signs')
    parser.add_argument('--raw', action='store_true',
                        help='all parameters as in Lean, feasible for one and two lines')
    parser.add_argument('--sizes', type=int, metavar='N',
                        help='report full formula bounds without forming any matrices')
    args = parser.parse_args()
    if args.sizes is not None:
        n = args.sizes
        if n < 1:
            parser.error('positive N required')
        U, D, q = raw_bounds(n)
        print(f'n={n}  U={U}  Dmax={D}  q={q}  largest matrix order={D}^{2*n}')
    elif args.raw:
        if args.through and args.through > 2:
            parser.error('the order is already 1771561 for three lines. Try --sizes N.')
        through = args.through or 2
        answers = [raw(n, args.details) for n in range(1, through+1)]
        assert answers == [0, 1][:through]
    else:
        through = args.through or 5
        answers = [solve(n, args.details, args.literal) for n in range(1, through+1)]
        assert answers == [0, 1, 1, 2, 4][:through]
