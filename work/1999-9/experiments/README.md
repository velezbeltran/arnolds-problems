# [1999-9](../../../catalog/1999/README.md#problem-1999-9) · finite screening experiment

**Exploratory only, 2026-12-29 UTC.** [Printed p. 129](../../../book/arnolds-problems.pdf#page=144) asks whether the fraction of representable integers below the conductor approaches 1/n with overwhelming probability. This screen asks whether the discrepancy is large enough to justify a research project. The missing step is an asymptotic probability argument.

For fixed n and M, give equal weight to each ordered tuple of n integers in [M, 2M) with joint gcd 1. Allow repeated generators. The box is a choice for this pilot. Arnold describes expanding domains in the [comment to the adjacent problems](../../../book/arnolds-problems.pdf#page=630). Let K be one more than the largest missing nonnegative integer and s the number of distinct representable integers in [0, K), including 0. The statistic is s/K. Its ordinary mean weights tuples uniformly. The pooled share, Σs/ΣK, weights each tuple by K.

The [code](screen.py) enumerates the small boxes and rejection-samples 2,000 independent draws with replacement per larger box using the displayed deterministic seed formula. It counts reachable integers by binary shifts and independently recovers K and the gap count by minimum sums in residue classes. It compares the integer pairs before calculating any ratios. It also checks a direct recurrence in a small box and two-generator symmetry. No package installation is needed.

| n | M | Accepted tuples | Median share | Mean share | Pooled share | Share above 1/n + 0.05 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 3 | 16 | 3,456, census | 48.59% | 48.21% | 48.73% | 3,456/3,456 |
| 4 | 16 | 60,812, census | 46.15% | 45.62% | 46.56% | 60,764/60,812 |
| 3 | 1,024 | 2,000, sample | 49.21% | 48.80% | 49.04% | 2,000/2,000 |
| 4 | 1,024 | 2,000, sample | 46.65% | 46.45% | 46.75% | 2,000/2,000 |

The threshold is a diagnostic choice. A discrepancy at any finite scale is compatible with eventual convergence. Even a proof of a different limit in this sampling model would need to state the model explicitly.

## Reproduction

From the repository root with Python 3, compare all ten rows with the [saved results](screen.csv).

```sh
python3 work/1999-9/experiments/screen.py | diff -u work/1999-9/experiments/screen.csv -
```
