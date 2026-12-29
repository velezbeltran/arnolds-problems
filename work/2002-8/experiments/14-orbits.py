"""Finite checks for 11-residues.md, Python 3.10+, standard library only."""
from itertools import combinations, permutations
from math import gcd, prod


def irreducible(order):
    return all(max(order[:i]) >= i for i in range(1, len(order)))


def inversion_matrix(order):
    k = len(order)
    return [[int(order.index(j) < order.index(i)) - int(j < i)
             for j in range(k)] for i in range(k)]


def offsets(matrix, x):
    return tuple(sum(a * b for a, b in zip(row, x)) for row in matrix)


def orbit(matrix, m):
    start = (1,) + (0,) * (len(matrix) - 1)
    seen = {start}
    todo = [start]
    while todo:
        x = todo.pop()
        for i, dx in enumerate(offsets(matrix, x)):
            if dx % m:
                y = x[:i] + ((x[i] + dx) % m,) + x[i + 1:]
                if y not in seen:
                    seen.add(y)
                    todo.append(y)
    return seen


def kernel_dimension(order):
    # Unify prefixes, with prefix 0 fixed.
    k = len(order)
    labels = list(range(k + 1))
    prev = 0
    for i in order:
        a, b = labels[i], labels[prev]
        labels = [a if x == b else x for x in labels]
        prev = i + 1
    return len(set(labels)) - 1


def transitive(order, lengths):
    # Construct the inverse permutation directly by concatenating intervals.
    ends = [0]
    for a in lengths:
        ends.append(ends[-1] + a)
    perm = [x for i in order for x in range(ends[i], ends[i + 1])]
    x = perm[0]
    count = 1
    while x:
        count += 1
        x = perm[x]
    return count == len(perm)


def primes(m):
    for p in (2, 3, 5, 7):
        if m % p == 0:
            yield p


def check(order, moduli):
    k = len(order)
    kernel = kernel_dimension(order)
    matrix = inversion_matrix(order)
    orbits = {m: orbit(matrix, m) for m in moduli}
    for m, image in orbits.items():
        # Necessary conditions plus cardinality prove exact equality in the finite test.
        assert all(gcd(m, *offsets(matrix, x)) == 1 for x in image)
        if m % 2 == 0:
            assert all(tuple(a % 2 for a in x) in orbits[2] for x in image)
        types = {p: len(orbits[2]) if p == 2 else p**k - p**kernel
                 for p in primes(m)}
        assert len(image) == (m // prod(types))**k * prod(types.values())
        if order == tuple(reversed(range(k))):
            assert len(orbits[2]) == k * (k + 1) // 2
    tested = passed = 0
    for n in range(k, 13):
        for cuts in combinations(range(1, n), k - 1):
            a = tuple(y - x for x, y in zip((0,) + cuts, cuts + (n,)))
            tested += 1
            if transitive(order, a):
                passed += 1
                for m, image in orbits.items():
                    assert tuple(b % m for b in a) in image
    return tested, passed


def reduce_mark(order):
    """Return True exactly for a 2π class. Check the prescribed moves produce adjacency."""
    k = len(order)
    graph = {i: [] for i in range(-k + 1, k + 1)}
    for j, i in enumerate(order):
        for x, y in [(i, j), (i + 1, j + 1)]:
            y = -y if 0 < y < k else y
            graph[x].append(y)
            graph[y].append(x)
    assert all(len(neighbors) == 2 for neighbors in graph.values())
    unseen = set(graph)
    marked = False
    while unseen:
        start = unseen.pop()
        vertices = {start}
        todo = [start]
        while todo:
            for i in graph[todo.pop()]:
                if i in unseen:
                    unseen.remove(i)
                    vertices.add(i)
                    todo.append(i)
        if len(vertices - {0, k}) != 2:
            continue
        marked = True
        if k == 2:
            continue
        out = order
        def win_top(word):
            index = word.index(k - 1) + 1
            return word[:index] + (word[-1],) + word[index:-1]
        if 0 in vertices and k in vertices:
            if out[-1] == 0:
                out = tuple(out.index(i) for i in range(k))
            out = win_top(out)
        if 0 in vertices:
            out = tuple(k - 1 - i for i in reversed(out))
            out = win_top(out)
        elif k in vertices:
            out = win_top(out)
        assert irreducible(out) and any(x + 1 == y for x, y in zip(out, out[1:])), (order, vertices, out)
    return marked


if __name__ == '__main__':
    for k in range(2, 6):
        ms = (2, 3, 4, 5, 6, 7, 8, 9) if k <= 4 else (2, 3, 4, 5, 6)
        results = [check(o, ms) for o in permutations(range(k)) if irreducible(o)]
        print(k, len(results), sum(x for x, _ in results), sum(y for _, y in results))
    for k in range(2, 9):
        flags = [reduce_mark(o) for o in permutations(range(k)) if irreducible(o)]
        print('suspensions', k, len(flags), sum(flags))
