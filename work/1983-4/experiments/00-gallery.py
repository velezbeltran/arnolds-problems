"""Compare 36-line arrangements to 35-wire gallery words, adding infinity.

Supply public 35-*.json files as arguments. With none, compare the three
integer witnesses locally. See proofs/00-gallery.md for provenance.
"""
from functools import cmp_to_key
from itertools import combinations
import json
from pathlib import Path
from runpy import run_path
import sys

if not __debug__:
    raise ValueError("run with assertions enabled")
n = 36
h = n - 1
triples = list(combinations(range(n), 3))


def bracket(a, b, c):
    x, y, z = a
    r, s, t = b
    u, v, w = c
    d = x*(s*w-t*v)+y*(t*u-r*w)+z*(r*v-s*u)
    assert d
    return 1 if d > 0 else -1


def gallery(path):
    # Wires indexed bottom to top at far left, in decreasing slope order.
    # Rows (slope, -1, intercept), infinity (0, 0, 1).
    wire = list(range(h))
    time = {}
    for t, i in enumerate(map(int, json.loads(path.read_text())["gens"].split())):
        assert 0 <= i < h-1
        a, b = wire[i:i+2]
        assert a < b
        wire[i:i+2] = b, a
        time[a, b] = t
    assert wire == list(reversed(range(h)))
    signs = []
    for i, j, k in triples:
        if k == h:
            signs.append(-1)
        else:
            p, q, r = time[i, j], time[i, k], time[j, k]
            assert p < q < r or p > q > r
            signs.append(-1 if p < r else 1)
    return signs


def normalized(lines, x, y, orient):
    # Enumerate images of infinity and wire zero. Flip rows so that
    # all brackets [x,y,k] have the same prescribed sign.
    s = [1 if k in (x, y) else orient*bracket(lines[x], lines[y], lines[k])
         for k in range(n)]
    def cmp(i, j):
        if i == j:
            return 0
        return -orient*s[i]*s[j]*bracket(lines[x], lines[i], lines[j])
    order = sorted((i for i in range(n) if i != x), key=cmp_to_key(cmp))
    assert order[0] == y
    order.append(x)
    return order, s


def signs_of(lines, order, s, orient):
    for i, j, k in triples:
        a, b, c = order[i], order[j], order[k]
        yield -orient*s[a]*s[b]*s[c]*bracket(lines[a], lines[b], lines[c])


def compare(target, signs):
    for x in range(n):
        for y in range(n):
            if x == y:
                continue
            for orient in (1, -1):
                order, s = normalized(target, x, y, orient)
                for sx in (1, -1):
                    s[x] = sx
                    if all(p == q for p, q in zip(signs_of(target, order, s, sx*orient),
                                                  signs, strict=True)):
                        return order
    return None


if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    data = {name: run_path(str(here/(name+".py")))["LINES"]
            for name in ["02-projective36", "03-thirtysix", "04-thirtysix"]}
    for key, ls in data.items():
        assert len(ls) == n
        for i, j, k in triples:
            bracket(ls[i], ls[j], ls[k])
    seed = data["02-projective36"]
    signature = list(signs_of(seed, *normalized(seed, h, 0, 1), 1))
    for key, lines in data.items():
        match = compare(lines, signature)
        print("02 type", key, match)
        assert (match is None) == (key == "04-thirtysix")
    for arg in sys.argv[1:]:
        path = Path(arg)
        sig = gallery(path)
        for key, lines in data.items():
            print(path.name, key, compare(lines, sig))
