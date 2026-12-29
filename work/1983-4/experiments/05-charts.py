"""Necessary antipodal paths for the changed 106-line sign pattern."""
from collections import Counter, defaultdict
from functools import cmp_to_key, lru_cache
from itertools import combinations
from pathlib import Path
from runpy import run_path

DATA = run_path(str(Path(__file__).with_name("05-repaired.py")))
LINES = DATA["LINES"]
N = len(LINES)
ALL = 2**N - 1


def labels(pair):
    return (pair & -pair).bit_length() - 1, pair.bit_length() - 1


def graph():
    vertices = defaultdict(list)
    for i, j in combinations(range(N), 2):
        mask = sum(1 << k for k in range(N)
                   if DATA["determinant"](LINES, (i, j, k)) > 0)
        pair = 1 << i | 1 << j
        for q in (0, 1 << i, 1 << j, pair):
            vertices[mask ^ q].append(pair)
            vertices[mask ^ q ^ ALL].append(pair)
    assert Counter(s.bit_count() % 2 for s in vertices) == {0: 7420, 1: 3712}
    assert all(len(v) == 3 for s, v in vertices.items() if s.bit_count() % 2 == 0)
    moves = {}
    for s, v in vertices.items():
        moves[s] = [(1 << i, 0) for i in range(N) if s ^ (1 << i) in vertices]
        if s.bit_count() % 2 == 0:
            moves[s].extend((p, 1) for p in v)
    return moves


def visit(start, moves, found):
    target = start ^ ALL

    @lru_cache(None)
    def upper(s):
        if s == target:
            return 0
        seen = s ^ start
        best = -1000
        for p, d in moves[s]:
            if not p & seen:
                best = max(best, d + upper(s ^ p))
        return best

    @lru_cache(None)
    def collect(s, t):
        if s == target:
            return {()} if t == 0 else set()
        seen = s ^ start
        suffixes = set()
        for p, d in moves[s]:
            if not p & seen and t >= d and upper(s ^ p) >= t - d:
                for z in collect(s ^ p, t - d):
                    suffixes.add((p,) + z if d else z)
        return suffixes

    for p, d in moves[start]:
        if p & 1:
            for t in (25, 26):
                if upper(start ^ p) >= t - d:
                    for z in collect(start ^ p, t - d):
                        found[t].add(tuple(sorted((p,) + z if d else z)))
    upper.cache_clear()
    collect.cache_clear()


@lru_cache(None)
def order(i, j):
    def chi(a, b):
        d = DATA["determinant"](LINES, (i, a, b))
        assert d
        return 1 if d > 0 else -1

    def compare(a, b):
        if a == b:
            return 0
        return chi(j, a)*chi(j, b)*chi(a, b)

    v = sorted((a for a in range(N) if a not in (i, j)), key=cmp_to_key(compare))
    return {k: r for r, k in enumerate(v)}


def cycle(pairs):
    edges = defaultdict(set)
    for u, (i, j) in enumerate(pairs):
        for r in (order(i, j), order(j, i)):
            rows = []
            for v, (a, b) in enumerate(pairs):
                if v != u:
                    rows.append((min(r[a], r[b]), max(r[a], r[b]), tuple(sorted((u, v)))))
            for (_, y, a), (_, z, b) in combinations(sorted(rows), 2):
                if y > z:
                    edges[a].add(b)
    state = {}

    def bad(a):
        if a in state:
            return state[a] == 1
        state[a] = 1
        if any(bad(b) for b in edges.get(a, ())):
            return True
        state[a] = 2
        return False

    return any(bad(a) for a in edges)


def certify():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    moves = graph()
    found = {25: set(), 26: set()}
    for s in moves:
        if not (s & 1) and (s ^ 1) in moves:
            visit(s, moves, found)
    for t in (25, 26):
        counts = Counter(sum(labels(q)[0] < 53 for q in z) for z in found[t])
        print(t, len(found[t]), counts, flush=True)
        assert counts == {25: {0: 23426, 25: 70252}, 26: {0: 53, 26: 166}}[t]
    rejected = sum(cycle(list(map(labels, z))) for z in found[26])
    print("cycles", rejected)
    assert rejected == 5


if __name__ == "__main__":
    certify()
