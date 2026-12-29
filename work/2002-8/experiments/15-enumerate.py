#!/usr/bin/env python3
"""Independent finite permutation checks for 2002-8. Python 3.11+, no dependencies.

Run from the repository root:
    python3 work/2002-8/experiments/15-enumerate.py
No random sampling. Positions and block labels in this program start at zero.
"""
from collections import Counter
from fractions import Fraction
from itertools import accumulate, combinations, permutations, product
from math import comb, gcd


def compositions(n, k):
    for cuts in combinations(range(1, n), k - 1):
        ends = (0, *cuts, n)
        yield tuple(y - x for x, y in zip(ends, ends[1:]))


def rearrange(parts, order):
    """Image at each old position, obtained by physically moving whole blocks."""
    ends = list(accumulate(parts, initial=0))
    blocks = [range(lo, hi) for lo, hi in zip(ends, ends[1:])]
    old_at_new = [old for j in order for old in blocks[j]]
    result = [None] * ends[-1]
    for new, old in enumerate(old_at_new):
        result[old] = new
    return tuple(result)


def diagram(p):
    seen = bytearray(len(p))
    lengths = []
    for start, used in enumerate(seen):
        if used:
            continue
        i = start
        length = 0
        while not seen[i]:
            seen[i] = 1
            length += 1
            i = p[i]
        assert i == start, "input is not bijective"
        lengths.append(length)
    return tuple(sorted(lengths, reverse=True))


def rotations(n):
    return {diagram(tuple((i + r) % n for i in range(n))) for r in range(n)}


def exact_counts(n_max):
    # Independent arithmetic oracle via elementary coprimality testing.
    phi = [0] + [sum(gcd(i, j) == 1 for i in range(1, j+1))
                 for j in range(1, n_max+1)]
    prefix = list(accumulate(phi))
    print("n total transitive cyclic cyclic-nontransitive distinct-diagrams floor(10^8*mean-height-over-width)")
    grand = 0
    for n in range(3, n_max + 1):
        rot = rotations(n)
        obs = Counter()
        for a, b, c in compositions(n, 3):
            p = rearrange((a, b, c), (2, 1, 0))
            t = diagram(p)
            obs[t] += 1
            d = gcd(a+b, b+c)
            q, r = divmod(n, d)
            assert t == (q+1,) * r + (q,) * (d-r), (n, a, b, c, t)
            assert (t in rot) == (r == 0) == (gcd(a, b, c) == d)
            assert (t == (n,)) == (d == 1)
            assert (p[0] - p[a] + a) % n != 0  # No literal rotation.
        frequencies = {len(t): freq for t, freq in obs.items()}
        assert len(obs) == len(frequencies)
        for d in range(1, n):
            predicted = prefix[(n-1)//d] - (phi[n//d] if n % d == 0 else 0)
            assert predicted == frequencies.get(d, 0), (n, d, predicted)
        cyc = sum(freq for t, freq in obs.items() if t in rot)
        trans = obs[(n,)]
        divisors = [d for d in range(1, n+1) if n % d == 0]
        assert trans == prefix[n] - 2*phi[n]
        assert cyc == sum(prefix[d] for d in divisors) - 2*n + 1
        assert obs.total() == comb(n-1, 2)
        grand += obs.total()
        if n == 11:
            assert (obs.total(), cyc, trans) == (45, 22, 22)
        if n in (3, 4, 5, 6, 7, 11, 12, 24, 30, 60, 97, 120, 127) or n == n_max:
            ratio = sum(Fraction(len(t)*freq, t[0]) for t, freq in obs.items()) / obs.total()
            print(n, obs.total(), trans, cyc, cyc - trans, len(obs), int(10**8 * ratio))
    print("Three-block cases checked:", grand)


def general_blocks(k, n_max):
    """All k! orders, every positive composition. Check implications, not converses."""
    checked = 0
    first = None
    for n in range(k, n_max+1):
        rot = rotations(n)
        for order in permutations(range(k)):
            identity = order == tuple(range(k))
            for parts in compositions(n, k):
                p = rearrange(parts, order)
                t = diagram(p)
                assert (p == tuple(range(n))) == identity
                h = gcd(*parts)
                small = rearrange(tuple(a // h for a in parts), order)
                lifted = tuple(h*x + j for x in small for j in range(h))
                assert lifted == p
                assert t == tuple(size for size in diagram(small) for _ in range(h))
                if n > 1 and all(n % d for d in range(2, n)) and not identity:
                    assert (t in rot) == (t == (n,))
                if order == tuple(reversed(range(k))) and t in rot and len(t) > h:
                    if first is None:
                        first = (n, parts, t, h)
                checked += 1
    print("k, n_max, cases, first reversed cyclic example with cycles > block gcd:",
          k, n_max, checked, first)


def translated(parts, order):
    before = 0
    out = [None] * len(parts)
    for i in order:
        out[i] = before
        before += parts[i]
    return tuple(y-x for x, y in zip(accumulate(parts, initial=0), out))


def induced_orbits(parts, p):
    block = [i for i, a in enumerate(parts) for _ in range(a)]
    seen = set()
    orbits = []
    for start in range(len(p)):
        if start in seen:
            continue
        orbit = []
        counts = [0] * len(parts)
        x = start
        while x not in seen:
            seen.add(x)
            orbit.append(x)
            counts[block[x]] += 1
            x = p[x]
        assert x == start
        orbits.append((orbit, tuple(counts)))
    return orbits


def modular_rank(rows, prime):
    a = [list(v) for v in rows]
    rank = 0
    for j in range(len(a[0])):
        pivot = next((i for i in range(rank, len(a)) if a[i][j] % prime), None)
        if pivot is None:
            continue
        a[pivot], a[rank] = a[rank], a[pivot]
        inv = pow(a[rank][j], -1, prime)
        for i in range(rank+1, len(a)):
            c = inv * a[i][j] % prime
            a[i] = [(x-c*y) % prime for x, y in zip(a[i], a[rank])]
        rank += 1
    return rank


def forced(edges, count, i, j):
    # Is the signed indicator of outgoing edges at i or j a gradient?
    values = {0: 0}
    while len(values) < count:
        old = len(values)
        for x, y in edges:
            if x in values:
                values.setdefault(y, values[x] + (x == i) - (x == j))
        assert len(values) > old
    return all(values[y] - values[x] == (x == i) - (x == j) for x, y in edges)


def potential_mod(nonseam, coefficients, modulus):
    # Propagate potentials in both directions. No field operations needed.
    adjacency = [[] for _ in coefficients]
    for x, y in nonseam:
        adjacency[x].append((y, coefficients[x]))
        adjacency[y].append((x, -coefficients[x]))
    values = {}
    for start in range(len(coefficients)):
        if start in values:
            continue
        values[start] = 0
        stack = [start]
        while stack:
            x = stack.pop()
            for y, c in adjacency[x]:
                candidate = (values[x] + c) % modulus
                if y in values:
                    if values[y] != candidate:
                        return False
                else:
                    values[y] = candidate
                    stack.append(y)
    return True


def inspect_bands(parts, order):
    p = rearrange(parts, order)
    orbits = induced_orbits(parts, p)
    n = sum(parts)
    types = set(v for _, v in orbits)
    for prime in (2, 3, 5, 7, 11):
        assert modular_rank(types, prime) == len(types)
    starts = set(accumulate(parts, initial=0)) - {n}
    bands = [(orb, v) for orb, v in orbits if starts.intersection(orb)]
    owner = {x: i for i, (orb, _) in enumerate(bands) for x in orb}
    # Propagate from each first column by horizontal succession.
    for x in range(1, n):
        owner.setdefault(x, owner[x-1])
    for orb, visits in orbits:
        i = owner[orb[0]]
        assert visits == bands[i][1] and all(owner[x] == i for x in orb)
    edges, nonseam = [], []
    for s in starts:
        x = p[s]
        pair = (owner[(x-1) % n], owner[x])
        edges.append(pair)
        if x != 0:
            nonseam.append(pair)
        while x not in starts:
            x = p[x]
            assert pair == (owner[(x-1) % n], owner[x])
    vectors = [translated(v, order) for _, v in bands]
    for i, (orb, _) in enumerate(bands):
        if len(orb) > 1:
            assert gcd(*vectors[i]) == 1
    widths = [sum(owner[x] == i for x in range(n)) // len(orbit)
              for i, (orbit, _) in enumerate(bands)]
    g = gcd(*translated(parts, order))
    for modulus in (2, 3, 4, 6):
        assert potential_mod(nonseam, widths, modulus) == (g % modulus == 0)
        signed = [(-1)**i * (i+2) for i in range(len(bands))]
        combined = [sum(c*v[s] for c, v in zip(signed, vectors))
                    for s in range(len(parts))]
        assert potential_mod(nonseam, signed, modulus) == all(
            x % modulus == 0 for x in combined)
    coincidences = set()
    for i, j in combinations(range(len(bands)), 2):
        same = vectors[i] == vectors[j]
        if len(bands[i][0]) == len(bands[j][0]):
            assert forced(edges, len(bands), i, j) == same
            coincidences.add("forced" if same else "accidental")
    if order != tuple(range(len(parts))):
        h = len(orbits)
        assert (g == h) == (len(set(vectors)) == 1)
        if g == h:
            assert all(len(orb) in (n//h, -(-n//h)) for orb, _ in orbits)
            assert tuple(h*t for t in vectors[0]) == translated(parts, order)
        if len({len(orb) for orb, _ in orbits}) == 1:
            assert (h == g) == ("accidental" not in coincidences)
        if h == g and n % h == 0:
            assert all(len(orb) == n//h for orb, _ in orbits)
    return coincidences


def test_graphs():
    total = Counter()
    for k, bound in ((2, 10), (3, 10), (4, 12), (5, 10), (6, 8)):
        for n in range(k, bound+1):
            for order in permutations(range(k)):
                for parts in compositions(n, k):
                    found = inspect_bands(parts, order)
                    total["tests"] += 1
                    total.update(found)
    print("Graph and modular rank checks:", dict(total))


def test_residue_orbits():
    """Check a full orbit and its conditioned sums independently in small boxes."""
    tests = total = 0
    for k, maximum in ((4, 12), (5, 9), (6, 6), (7, 4)):
        for d in range(2, maximum + 1):
            seed = (1,) + (0,) * (k-1)
            orbit, stack = {seed}, [seed]
            while stack:
                x = stack.pop()
                for i in range(k):
                    step = sum(x[i+1:]) - sum(x[:i])
                    y = x[:i] + ((x[i] + step) % d,) + x[i+1:]
                    if y not in orbit:
                        stack.append(y)
                        orbit.add(y)
            primes = [p for p in range(2, d+1) if d % p == 0
                      and all(p % j for j in range(2, p))]
            sums = Counter()
            for x in product(range(d), repeat=k):
                shifts = translated(x, tuple(reversed(range(k))))
                allowed = gcd(d, *shifts) == 1 and (
                    d % 2 == 1 or sum(t % 2 for t in x) in (1, 2))
                assert (x in orbit) == allowed
                if allowed:
                    sums[sum(x) % d] += 1
            for a in range(d):
                factor = Fraction(1)
                for p in primes:
                    if p == 2:
                        factor *= 1 + (-1)**a * Fraction(k-3, k+1)
                    elif k % 2 == 0:
                        factor *= Fraction(p**k - p*(a % p == 0), p**k - 1)
                assert d*sums[a] == len(orbit)*factor
            total += d**k
            tests += 1
    print("Residue orbits:", tests, "vectors checked:", total)


def irreducible(order):
    return all(max(order[:i]) >= i for i in range(1, len(order)))


def test_right_endpoints():
    for k in range(3, 8):
        patterns = tests = changed = 0
        for order in permutations(range(k)):
            if not irreducible(order):
                continue
            x, y = k-1, order[-1]
            z = y+1
            if order[order.index(x)+1] != z:
                continue
            reduced = tuple(j - int(j > z) for j in order if j != z)
            assert irreducible(reduced)
            patterns += 1
            for n in range(k, 13):
                images = set()
                for a in compositions(n, k):
                    b = tuple(a[j]+a[z]*(j in (x, y)) for j in range(k) if j != z)
                    assert b not in images
                    images.add(b)
                    excess = sum(b)-n
                    assert 0 < excess < min(b[y], b[-1])
                    old, new = rearrange(a, order), rearrange(b, reduced)
                    assert all(v < n for v in new[n:])
                    assert old == tuple(v if v < n else new[v] for v in new[:n])
                    before, after = diagram(new), diagram(old)
                    assert len(before) == len(after)
                    if (len(set(before)) == 1) != (len(set(after)) == 1):
                        changed += 1
                    tests += 1
        print("Regular right endpoint:", k, patterns, tests, changed)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so assertions are checked.")
    exact_counts(128)
    general_blocks(2, 18)
    general_blocks(3, 18)
    general_blocks(4, 18)
    general_blocks(5, 12)
    general_blocks(6, 10)
    test_graphs()
    test_residue_orbits()
    test_right_endpoints()
