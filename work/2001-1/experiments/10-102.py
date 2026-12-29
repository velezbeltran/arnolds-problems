"""Independent lower-facet and first normal correction tests for degree 12."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations

points = [(x, y) for x in range(11) for y in range(11 - x)]
height = {(x, y): x*x + x*y + y*y +
          100 * max(70 - 9*x - 7*y, 9*x + 7*y - 72, 0)
          for x, y in points}


def vector(p):
    x, y = p
    return x*(x+1), y*(y+1), (x+1)*(y+1)


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def cross(a, b):
    return tuple(a[i-2]*b[i-1] - a[i-1]*b[i-2] for i in range(3))


def sub(a, b):
    return a[0] - b[0], a[1] - b[1]


def det(a, b):
    return a[0]*b[1] - a[1]*b[0]


def mixed(a, b):
    x, y, z = vector(a)
    return dot((y, x, -2*z), vector(b))


def minor(edge):
    a, b = edge
    return mixed(a, a)*mixed(b, b) - mixed(a, b)**2


def facets():
    # Test every noncollinear triple, including nonprimitive candidates.
    for a, b, c in combinations(points, 3):
        u, v = sub(b, a), sub(c, a)
        D = det(u, v)
        if D == 0:
            continue
        data = {}
        for w in points:
            if w in (a, b, c):
                continue
            i, j = det(sub(w, a), v), det(u, sub(w, a))
            gap = (D*(height[w] - height[a])
                   - i*(height[b] - height[a]) - j*(height[c] - height[a]))
            if D*gap < 0:
                break
            data[w] = (gap//D, i//D, j//D)
        else:
            assert abs(D) == 1 and min(data.values())[0] > 0
            yield (a, b, c), data


def normal_correction(t, data):
    # Called only for triangles of rank two.
    a, b, c = map(vector, t)
    normal = cross(a, b)
    assert any(normal) and dot(normal, c) == 0
    rows = list(zip(a, b, c))
    kernel = cross(rows[0], rows[1])
    assert all(kernel) and all(dot(kernel, row) == 0 for row in rows)
    r, s = (Fraction(q, kernel[0]) for q in kernel[1:])
    assert min(data.values())[0] == 1
    return sum(dot(vector(w), normal) * r**i * s**j
               for w, (gap, i, j) in data.items() if gap == 1)


def main():
    cells = dict(facets())
    assert len(cells) == 100
    incidence = defaultdict(list)
    corrections = {}
    for t, data in cells.items():
        for edge in combinations(t, 2):
            incidence[edge].append(t)
        a, b, c = map(vector, t)
        if not dot(cross(a, b), c):
            assert all(minor(e) > 0 for e in combinations(t, 2))
            corrections[t] = normal_correction(t, data)
    assert len(corrections) == 35 and max(corrections.values()) < 0
    graph = defaultdict(set)
    counts = Counter()
    for e, neighbors in incidence.items():
        a, b = e
        value = minor(e)
        counts[len(neighbors), (value > 0) - (value < 0)] += 1
        if not value:
            assert a[0] == b[0] == 0 or a[1] == b[1] == 0
        if sum(a) == sum(b) == 10:
            assert value > 0
        if value < 0:
            assert mixed(a, b) > 0
            p, q = neighbors
            graph[p].add(q)
            graph[q].add(p)
    assert counts == {(1, 0): 20, (1, 1): 10, (2, 1): 122, (2, -1): 13}
    assert len(graph) == 13 and all((0, 0) not in t for t in graph)
    assert all(minor(e) != 0 for t in graph for e in combinations(t, 2))
    seen = set()
    stack = [min(graph)]
    while stack:
        t = stack.pop()
        if t not in seen:
            stack.extend(graph[t])
            seen.add(t)
    assert seen == set(graph)
    print("rank-two count and first normal correction range:",
          len(corrections), min(corrections.values()), max(corrections.values()))
    print("edge multiplicity and minor sign:", dict(sorted(counts.items())))
    print("crossing degrees:", dict(sorted(Counter(map(len, graph.values())).items())))


if __name__ == "__main__":
    main()
