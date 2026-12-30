# Lean certificate for Arnold’s problem 1983-4

**For every number of distinct real affine lines, the integer formula gives an upper bound on the checkerboard imbalance and an arrangement attains it.** Parallel lines and finite multiple crossings are allowed.

[Question, p. 50](../../../book/arnolds-problems.pdf#page=65) · [Manuscript](../exact.pdf) · [Formula, p. 2](../exact.pdf#page=2) · [Statement audit](../proofs/lean-audit.md) · [Lean theorem](Certificate.lean)

## The statement

```lean
theorem arnold_1983_4 (n : ℕ) : IsGreatest (possible n) (formula n)

theorem arnold_integer_root (n : ℕ) :
    IsGreatest (possible n) (Nat.nthRoot (momentPower n) (powerSum n).toNat)
```

[Board.lean](Board.lean) defines `possible n` directly in the plane. An arrangement is an injective family of $n$ affine lines. Regions are connected components of the complement. A Boolean coloring is constant on each region, and distinct regions sharing an open edge have opposite colors. The count includes unbounded regions. The absolute difference makes the naming of the colors irrelevant.

[Certificate.lean](Certificate.lean) defines `formula n` independently, using integer polynomials, integer matrices and finite sums. The theorem `integer_root` equates this threshold calculation with the integer root in the manuscript. The lemma `powerSum_nonneg` proves that conversion of the signed sum to a natural number loses no information. The two consequences `upper_bound` and `attained` spell out the quantifiers. For $n=0$ the statement includes the single region of the empty arrangement.

## How the formula works

A vertical sweep of an arrangement with ordinary finite crossings gives a signed sum. Its initial term is 1 for even $n$ and 0 for odd $n$. Each crossing contributes the sign of a polynomial. The proof samples all realizable combinations of these signs, including each possible partition into parallel classes. Every original score is bounded by an actual sampled score.

The matrices count products of signs over these samples. This recovers a power sum $P$ of absolute scores without finding real roots. The exponent $q$ is even and large enough that $M^q \le P < (M+1)^q$ for the greatest difference $M$. Lean returns the count of integers $j$ from 1 through $1+n^2$ satisfying $j^q \le P$.

| Part of the proof | Where to start |
| --- | --- |
| Transport arbitrary lines to graphs and compare colorings. | [Axes](Axes.lean) · [Unique](Unique.lean) · [Regions](Regions.lean) |
| Translate a line in two directions and remove multiple crossings. | [TraceCount](TraceCount.lean) · [Displace](Displace.lean) · [Simplify](Simplify.lean) |
| Count the gaps in a sweep and express their signs. | [Sweep](Sweep.lean) · [Score](Score.lean) |
| Sample sign patterns at stationary points of a polynomial. | [Stationary](Stationary.lean) · [StationaryData](StationaryData.lean) · [StationarySample](StationarySample.lean) |
| Reduce monomials and compute traces over the integers. | [Reduction](Reduction.lean) · [ReductionTrace](ReductionTrace.lean) |
| Count distinct real roots by matrix signatures, allowing multiplicities. | [HermiteSignature](HermiteSignature.lean) · [HermiteMatrix](HermiteMatrix.lean) · [StationaryInteger](StationaryInteger.lean) |
| Calculate the tables of signs and bound the number of samples. | [MomentSamples](MomentSamples.lean) · [MomentTable](MomentTable.lean) · [StationaryMatrix](StationaryMatrix.lean) |
| Recover the greatest difference and prove attainment. | [MomentSigns](MomentSigns.lean) · [MomentSize](MomentSize.lean) · [Attainment](Attainment.lean) · [Certificate](Certificate.lean) |

## What can be evaluated?

The Lean definitions are `noncomputable`. For example, monomial reduction chooses a coordinate from a finite set, and `normal_power` proves any eligible coordinate works. The [Python example](../experiments/23-hermite.py) chooses the first one. It evaluates the full expression for one and two lines and uses [separate reductions](../proofs/23-hermite.md) to reach five. The results are $0,1,1,2,4$.

The formula is impractical even at moderate sizes. For three lines a matrix can have order $11^6$. At 36 lines the largest has order $29821^{72}$. This certificate gives no numerical evaluation there. The [earlier paper](../paper.pdf) studies individual values and much smaller bounds. Its arguments, the optional faster calculation in section 6 of the [new manuscript](../exact.tex) and the Python code are outside the certificate.

## Reproduce the certificate

[Lean](lean-toolchain) and [mathlib](lake-manifest.json) are pinned to 4.37.1. With Elan installed, run these commands from the repository root. The first download needs network access.

```sh
cd work/1983-4/lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake exe cache get Certificate.lean
./verify.sh
```

The [script](verify.sh) builds the project with warnings treated as errors. [Checks.lean](Checks.lean) checks the axioms of all 18 named exports and three numerical constants used in the formula. The script exports the proof terms and their dependencies, then asks Lean’s kernel to replay them from an empty environment.

Run `./verify.sh --all` for the five additional checkers. The script requires Python 3 for this option and calls `nanoda_bin`, `con-ron`, `con-leche`, `lean4lean` and `leanchecker-paranoid` directly. To keep the export for a separate replay, use the following commands from this directory.

```sh
out=$(mktemp -d)
EXPORT_DIR="$out" ./verify.sh
lake env leanchecker --from-export "$out/Arnold-1983-4.ndjson"
```
