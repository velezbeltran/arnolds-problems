"""Exploratory screen for 1999-9, printed p. 129, not a proof.

Record: ../../../catalog/1999/1999-9.json
Uniform ordered tuples with gcd one in [M, 2M)^n.  Repetitions are allowed.
For each tuple measure the share of [0,K) represented, counting 0 once.
The unresolved step is a probability bound that persists as M increases.
Run from the repository root with python3 work/1999-9/experiments/screen.py
"""

import csv
import heapq
import sys
from itertools import product
from math import gcd
from random import Random
from statistics import fmean, median


def counts(coins):
    """Return the represented count below the conductor and the conductor."""
    width = min(coins)
    horizon = 4 * max(coins)
    while True:
        cap = (1 << horizon) - 1
        bits = 1
        for step in coins:
            # Binary digits of the coefficient of this generator.
            while step < horizon:
                bits |= (bits << step) & cap
                step *= 2
        conductor = (cap ^ bits).bit_length()
        # A full run of width consecutive sums continues by adding width.
        if horizon - conductor >= width:
            return bits.bit_count() - horizon + conductor, conductor
        horizon *= 2


def direct(coins):
    """Independent forward recurrence for small inputs."""
    reachable = [True]
    run = 1
    while run < min(coins):
        t = len(reachable)
        hit = any(t >= d and reachable[t - d] for d in coins)
        reachable.append(hit)
        run = run + 1 if hit else 0
    return sum(reachable) - run, len(reachable) - run


def check_by_residue(coins):
    """Find the least represented sum in each residue class independently."""
    m = min(coins)
    least = [float("inf")] * m
    least[0] = 0
    queue = [(0, 0)]
    while queue:
        total, r = heapq.heappop(queue)
        if total != least[r]:
            continue
        for value in coins:
            candidate = total + value
            residue = candidate % m
            if candidate < least[residue]:
                least[residue] = candidate
                heapq.heappush(queue, (candidate, residue))
    # In class r every number from least[r] onward in steps of m is present.
    k = max(least) - m + 1
    gaps = sum(v // m for v in least)
    return k - gaps, k


def tuples(n, m, size):
    if not size:
        yield from (x for x in product(range(m, 2*m), repeat=n) if gcd(*x) == 1)
        return
    rng = Random(1999090000 + 10000 * n + m)
    while size:
        x = tuple(rng.randrange(m, 2*m) for _ in range(n))
        if gcd(*x) == 1:
            yield x
            size -= 1


def main():
    for n in (2, 3, 4):
        for x in tuples(n, 6, 0):
            assert counts(x) == direct(x)
            if n == 2:
                s, k = counts(x)
                assert 2*s == k == (x[0]-1)*(x[1]-1)
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["n", "M", "method", "tuples", "mean", "median",
                     "pooled_share", "count_above_1_over_n_plus_0.05"])
    for n in (3, 4):
        for m, size in [(8, 0), (16, 0), (64, 2000), (256, 2000), (1024, 2000)]:
            pairs = []
            for x in tuples(n, m, size):
                pair = counts(x)
                if pair != check_by_residue(x):
                    raise ArithmeticError(f"Disagreement for {x}")
                pairs.append(pair)
            shares = [s / k for s, k in pairs]
            pooled = sum(s for s, k in pairs) / sum(k for s, k in pairs)
            above = sum(20*n*s > (20+n)*k for s, k in pairs)
            writer.writerow([n, m, "sample" if size else "census", len(pairs),
                             f"{fmean(shares):.6f}", f"{median(shares):.6f}",
                             f"{pooled:.6f}", above])


if __name__ == "__main__":
    main()
