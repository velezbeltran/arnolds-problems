"""Minimum label supports of improving clusters. Python 3.10+."""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
from runpy import run_path

base = run_path(str(Path(__file__).with_name('00-flips.py')))
topes, canonical = base['topes'], base['canonical']
full = base['full']
marks = base['defects']


def walls(x):
    return {i for i in range(32) if canonical(x ^ (1 << i)) in topes}


# For each marked black face, one neighboring white must disappear.
options = {x: [sum(1 << j for j in walls(canonical(x ^ (1 << i))))
               for i in walls(x)] for x in marks}


def minimum(group):
    # Outside the cluster, choose representatives agreeing with group[0].
    best = 32
    for lifts in product([0, full], repeat=len(group) - 1):
        mandatory = 0
        for x, f in zip(group[1:], lifts):
            mandatory |= group[0] ^ x ^ f
        possible = {mandatory}
        for x in group:
            possible = {a | b for a in possible for b in options[x]
                        if (a | b).bit_count() < best}
        if possible:
            best = min(t.bit_count() for t in possible)
    return best


for r, bound in [(3, 11), (6, 20)]:
    sizes = Counter(minimum(g) for g in combinations(marks, r))
    print(r, sorted(sizes.items()))
    assert min(sizes) == bound

# Tight clusters. An initially black triangle with two fixed vertices
# must retain its third vertex signs when no new marks are available.
from itertools import chain

forms = base['forms']
pairs = set(combinations(range(32), 2))
triangles = [tuple(sorted(walls(x))) for x in topes
             if x.bit_count() % 2 == 0 and len(walls(x)) == 3]
signs = {}
for i, j in pairs:
    a, b, c = forms[i]
    d, e, f = forms[j]
    v = b*f-c*e, c*d-a*f, a*e-b*d
    signs[i, j] = sum((sum(u*w for u, w in zip(row, v)) > 0) << k
                      for k, row in enumerate(forms))


def freeze(T, x=None):
    frozen = pairs - set(combinations(T, 2))
    if x is not None:
        outside = full ^ sum(1 << i for i in T)
        frozen.update(p for p in pairs
                      if ((signs[p] ^ x) & outside) not in (0, outside))
    candidates = list(combinations(T, 3))
    while True:
        old = len(frozen)
        for tri in triangles:
            vertices = set(combinations(tri, 2))
            if len(vertices & frozen) >= 2:
                frozen |= vertices
        masks = [0]*32
        for i, j in frozen:
            masks[i] |= 1 << j
            masks[j] |= 1 << i

        def possible(tri):
            for i in tri:
                p, q = [p for p in combinations(tri, 2) if i in p]
                if p in frozen or q in frozen:
                    return False
                # On line i the pair vertices must lie on the same
                # open arc cut out by all its frozen intersections.
                diff = (signs[p] ^ signs[q]) & masks[i]
                if diff not in (0, masks[i]):
                    return False
            return True

        candidates = [tri for tri in candidates if possible(tri)]
        active = set(chain.from_iterable(combinations(tri, 2)
                                         for tri in candidates))
        frozen |= pairs - active
        if len(frozen) == old:
            return frozen


def tight(group, limit):
    for lifts in product([0, full], repeat=len(group) - 1):
        mandatory = 0
        for x, f in zip(group[1:], lifts):
            mandatory |= group[0] ^ x ^ f
        possible = {mandatory}
        for x in group:
            possible = {a | b for a in possible for b in options[x]
                        if (a | b).bit_count() <= limit}
        yield from possible


for r, limit in [(3, 11), (6, 20)]:
    assert not any(any(tight(g, limit))
                   for g in combinations(marks, r + 1))
    tests = [(g, t) for g in combinations(marks, r) for t in set(tight(g, limit))]
    supports = {t for _, t in tests}
    print(r, 'tight choices, distinct supports', len(tests), len(supports))
    for t in supports:
        T = [i for i in range(32) if (t >> i) & 1]
        assert len(T) == limit
        assert freeze(T) == pairs

# Check tight clusters of twenty flips using four-line restrictions.
def separation(T, frozen, covered):
    anchor = next(i for i in range(32) if i not in T)

    def affine(z):
        return z ^ full if (z >> anchor) & 1 else z

    def forced(e):
        """For every cutting line return the triple at its clipped vertex."""
        result = set()
        for i in range(32):
            if i in e:
                continue
            positive = {p for p in combinations(e, 2)
                        if affine(signs[p]) & (1 << i)}
            if len(positive) == 2:
                positive = set(combinations(e, 2)) - positive
            if len(positive) == 1:
                p, = positive
                result.add(tuple(sorted(p + (i,))))
        return result

    pool = {e: forced(e) for e in combinations(T, 3)
            if not (set(combinations(e, 2)) & frozen)}

    def valid(e):
        seen, todo = set(), {e}
        while todo:
            f = todo.pop()
            if f not in pool:
                return False
            seen.add(f)
            todo.update(pool[f] - seen)
        return len(set(chain.from_iterable(seen))) == len(seen) + 2

    keep = {e for e in pool if valid(e)}
    graph = {e: set() for e in keep}
    for e in keep:
        for f in pool[e]:
            if f in keep:
                graph[e].add(f)
                graph[f].add(e)

    def hits(e, w):
        return all(not ((affine(signs[tuple(j for j in e if i != j)])
                         ^ affine(w)) & (1 << i)) for i in e)

    targets = [{e for e in keep
                if any(hits(e, canonical(y ^ (1 << i))) for i in walls(y))}
               for y in covered]

    def apart(P, Q):
        reached = set(P)
        for d in range(len(keep)):
            if reached & Q:
                return d
            more = set(chain.from_iterable(graph[e] for e in reached)) - reached
            if not more:
                break
            reached.update(more)
        return 1000

    return max(apart(P, Q) for P, Q in combinations(targets, 2))


assert not any(any(tight(g, 22)) for g in combinations(marks, 7))
for limit in (21, 22):
    padded = set()
    for g in combinations(marks, 6):
        for t in tight(g, limit):
            available = [i for i in range(32) if not t & (1 << i)]
            for extra in combinations(available, limit - t.bit_count()):
                padded.add((g, t | sum(1 << i for i in extra)))
    results = Counter()
    for g, t in padded:
        T = [i for i in range(32) if (t >> i) & 1]
        frozen = freeze(T, g[0])
        if frozen == pairs:
            results['frozen'] += 1
        else:
            assert limit == 22
            d = separation(T, frozen, g)
            results[d] += 1
            assert d >= 20
    print(limit, 'supports with marked groups', len(padded), results)
