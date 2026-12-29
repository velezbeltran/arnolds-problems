"""Local labels for 04-flips.md. Python 3.10+, assertions enabled."""
from itertools import combinations
from pathlib import Path
from runpy import run_path

base = run_path(str(Path(__file__).with_name("00-flips.py")))
topes, defects = base["topes"], base["defects"]
dist, canon = base["distance"], base["canonical"]
N = {v: {w for w in topes if dist(v, w) == 1} for v in topes}
groups = {frozenset((x, y)) for x, y in combinations(defects, 2)
          if dist(x, y) == 2}
assert len(groups) == 4 and set.union(*map(set, groups)) == set(defects)
Q, X, C = {}, {}, {}
for g in groups:
    u, v = g
    Q[g] = N[u] & N[v]
    assert len(Q[g]) == 2 and all(len(N[w]) == 4 for w in Q[g])
    neighborhood = N[u] | N[v]
    C[g] = set()
    for w in Q[g]:
        for triangle in N[w] - g:
            x, y, z = N[triangle]
            neighborhood.update(N[triangle])
            c = canon(x ^ y ^ z)
            assert c not in topes and dist(w, c) == 2
            C[g].add(c)
            # Black neighbors gained by the created white triangle.
            gained = {p for p in topes - {triangle} if dist(c, p) == 1}
            assert len(gained) == 3
            for a, b in combinations(gained, 2):
                # In the full cube modulo antipodes there are exactly
                # two common neighbors. The second is an old white.
                assert dist(a, b) == 2
                (other,) = N[a] & N[b]
                assert other in neighborhood
    X[g] = neighborhood - Q[g]
    assert all(len(N[w]) == 6 for w in X[g])
    print("pair", *(f"{v:08x}" for v in sorted(g)),
          "quadrilaterals", len(Q[g]), "hexagons", len(X[g]),
          "centers", len(C[g]))

def gap(a, b):
    return min(dist(u, v) for u in a for v in b)

opposite = set()
for g, h in combinations(groups, 2):
    d = gap(Q[g], Q[h])
    assert d in (8, 16)
    assert gap(Q[g] | C[g], Q[h] | C[h]) == d
    assert gap(X[g], Q[h] | C[h]) >= d - 2
    assert gap(X[h], Q[g] | C[g]) >= d - 2
    assert gap(X[g], X[h]) >= d - 4
    if d == 16:
        opposite.add(frozenset((g, h)))
assert len(opposite) == 2 and set.union(*map(set, opposite)) == groups
print("all local checks passed")
