"""Necessary tope incidence tests for at most ten flips. Python 3.10+."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path
from runpy import run_path

assert __debug__
base = run_path(str(Path(__file__).with_name('00-flips.py')))
topes, canonical = base['topes'], base['canonical']
distance = base['distance']
W = {x for x in topes if x.bit_count() % 2}
B = topes - W
M = set(base['defects'])
adj = {x: {canonical(x ^ (1 << i)) for i in range(32)} & topes
       for x in topes}
neighbors = sorted(set.union(*(adj[b] for b in M)))


def seeds(S=frozenset(), touched=frozenset(), start=0):
    """Select increasing white labels touching at least six marked blacks."""
    if len(touched) >= 6:
        yield S
        return
    for i in range(start, len(neighbors)):
        w = neighbors[i]
        marks = adj[w] & M
        if marks <= touched:
            continue
        keep = adj[w] - S
        need = max(0, len(keep) - 3)
        if len(S) + need <= 4:
            for added in combinations(keep, need):
                yield from seeds(S.union(added), touched | marks, i + 1)


@lru_cache(maxsize=100000)
def separated(demand, count):
    # Repeated labels denote multiple units required by one black face.
    # They too must use different final white labels.
    return any(all(distance(x, y) != 2 for x, y in combinations(g, 2))
               for g in combinations(demand, count))


initial = set(seeds())
assert Counter(map(len, initial)) == {3: 864}
print('white neighbors, seed triples', len(neighbors), len(initial))
tests = Counter()
for seed in initial:
    eligible = {w for w in W if len(adj[w] - seed) <= 3}
    for b in B - seed:
        S = seed | {b}
        A = eligible | {w for w in adj[b] if len(adj[w] - S) <= 3}
        for u in range(2, min(6, len(A)) + 1):
            for U in combinations(A, u):
                losses = Counter(c for w in U for c in adj[w] - S)
                if len((M - S) - losses.keys()) > 2:
                    continue
                demand = tuple(sorted(c for c in losses
                                      for _ in range(losses[c] - (c in M))))
                tests[u] += 1
                assert separated(demand, u - 1), (S, U)
print('separation tests by number lost, with repetitions', sorted(tests.items()))
