"""Emit all sign extensions necessary for a chart giving 218 on two types."""
from collections import Counter
from itertools import combinations
from pathlib import Path
from runpy import run_path

here = Path(__file__).resolve().parent
diagonals = run_path(str(here / "01-rechart.py"))["chamber_diagonals"]
det = run_path(str(here / "04-thirtysix.py"))["det"]


def generate(lines):
    assert len(lines) == 36
    masks = diagonals(lines)
    black = {m for m in masks if m.bit_count() % 2}
    assert len(black) == 840 and all(len(masks[m]) == 3 for m in black)
    one = {m: [1 << i for i in range(36) if m ^ (1 << i) in masks]
           for m in masks}
    old = {}
    for i, j, k in combinations(range(36), 3):
        v = det(lines[i], lines[j], lines[k])
        assert v != 0
        old[i, j, k] = 1 if v > 0 else -1

    def walks(m, used, path):
        if len(path) == 27:
            assert used == (1 << 36) - 1
            yield path
            return
        if len(path) % 3 == 0:
            assert m in black
            options = masks[m]
        else:
            options = one[m]
        for step in options:
            if not (used & step):
                yield from walks(m ^ step, used | step, path + [step])

    found = Counter()
    for start in sorted(black):
        if not (start & 1):
            continue
        for path in walks(start, 0, []):
            rank = {i: j for j, step in enumerate(path)
                    for i in range(36) if step >> i & 1}
            sign = [1 if start >> i & 1 else -1 for i in range(36)]
            extra = [sign[i] * sign[j] * ((rank[i] < rank[j]) -
                                          (rank[i] > rank[j]))
                     for i, j in combinations(range(36), 2)]
            direction = next(v for v in extra if v)
            found[tuple(direction * v for v in extra)] += 1
    assert set(found.values()) == {18}
    for row in sorted(found):
        expanded = dict(old)
        for ij, v in zip(combinations(range(36), 2), row):
            expanded[ij + (36,)] = v
        yield [expanded[t] for t in combinations(range(37), 3)]


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions")
    for filename, count in [("04-thirtysix.py", 4), ("02-projective36.py", 6)]:
        rows = list(generate(run_path(str(here / filename))["LINES"]))
        assert len(rows) == count
        for row in rows:
            print(*row)
