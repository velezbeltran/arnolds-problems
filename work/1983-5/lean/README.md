# Lean certificate for Arnold’s problem 1983-5

**For each positive dimension and degree, the formulas give the greatest possible number of strict local maxima of a real polynomial.** The proof covers unrestricted polynomials and three interpretations of Arnold’s all-real condition. It proves both the bound and its attainment.

[Question, p. 50](../../../book/arnolds-problems.pdf#page=65) · [Manuscript](../exact.pdf) · [Two matrices, p. 2](../exact.pdf#page=2) · [Statement audit](../proofs/lean-audit.md) · [Worked examples](../experiments/25-traces.py)

## Start with the statements

[Maxima.lean](Maxima.lean) defines `maxima f` in the usual topology on real coordinate space. For every sufficiently close point other than the center, the polynomial must take a strictly smaller value. Its theorem `maxima_finite` proves that this set is finite, so `Nat.card` counts the actual points. The set `counts m n d` records the numbers realized by polynomials of **exact** degree $d$. All theorems below are in the namespace `Arnold1983_5`.

```lean
theorem arnold_1983_5 (m : Mode) (hn : 0 < n) (hd : 0 < d) :
    IsGreatest (counts m n d) (answer m n d)
```

Let $N=(d-1)^n$. The additional conditions refer to points of affine space. All lists count distinct points.

| Mode | Condition on the gradient |
| --- | --- |
| `.unrestricted` | None, even if its zero set is infinite. |
| `.realCount` | Exactly $N$ real zeros. |
| `.onlyReal` | Exactly $N$ real zeros, with every complex zero real. |
| `.simple` | Exactly $N$ real zeros, with nonsingular Hessian at each. |

The theorem `plane_all_real` spells out the second restricted case for $n=2$. Theorems `upper_bound` and `attained` expose the two parts of `IsGreatest`. In [Simpler.lean](Simpler.lean) two of the modes have a shorter formula.

```lean
theorem direct_greatest (full : Bool) (hn : 0 < n) (hd : 0 < d) :
    IsGreatest (counts (directMode full) n d) (directAnswer full n d)
```

Here `false` selects unrestricted maxima and `true` selects the simple all-real condition. The statements `unrestricted` and `full_simple` expand the conditions. The theorem `constants` adds the unrestricted case $d=0$.

## What the formulas give

[Results.lean](Results.lean) proves comparisons, a common lower bound $\lfloor d/2\rfloor^n$ and explicit values for every mode.

| Inputs | Greatest count | Lean theorem |
| --- | ---: | --- |
| One variable, $d\ge 1$ | $\lfloor d/2\rfloor$ | `one_variable` |
| Any $n\ge 1$, degree one | 0 | `one_degree` |
| Any $n\ge 1$, degree two or three | 1 | `two_or_three` |

In general the formulas count feasible positive thresholds from $1$ to $N$. To compute `directAnswer`, form one integer polynomial whose real zeros encode enough maxima. A penalty term allows a zero to be detected by the two trace matrices of [TwoForms.lean](TwoForms.lean). The calculation uses signs of leading integer coefficients. To compute `answer`, express the threshold as a sentence and eliminate its real variables by repeated univariate sign tests. The theorem `direct_eq` identifies the outputs in the two shared modes.

Both definitions are `noncomputable` in Lean. For example, they use classical choices of orderings of finite sets. The proof certifies finite mathematical formulas. Running the verification script does not evaluate the large matrices. Even the first unrestricted threshold for a plane quadratic uses two matrices of order $21^{13}$. The proof for quadratics instead uses the restriction to a line.

## Map of the proof

| Step | Source files |
| --- | --- |
| Protect strict maxima and bound every finite list by $N$. | [Boundary gaps](Bound.lean) · [Interpolation](BoundSharp.lean) |
| Replace selected strict maxima by nonsingular ones in the unrestricted case. | [Balls](RegularBalls.lean) · [Perturbation](Regularize.lean) · [Second derivative test](Curvature.lean) |
| Show that $N$ simple real zeros exhaust the complex gradient zeros in degrees at least two. | [Complex derivative](LiftRoot.lean) · [Persistence](PersistRoots.lean) · [Translation](Translate.lean) · [Exhaustion](ExtraRoots.lean) |
| Combine equations, Gram factors and nonzero conditions. | [Data](WitnessData.lean) · [Hessian](WitnessHessian.lean) · [Point lists](WitnessPoints.lean) · [Equation](WitnessEquation.lean) |
| Detect a real zero with two polynomial matrices. | [Compactness](Penalty.lean) · [Traces](MultiTrace.lean) · [Leading signs](LexSigns.lean) · [Zero test](TwoForms.lean) |
| Encode the four threshold questions. | [Coefficients](EncodePolynomial.lean) · [Strict maxima](Encode.lean) · [Simple roots](EncodeSimple.lean) · [Complex roots](EncodeComplex.lean) |
| Eliminate a real coordinate and then a tuple. | [Sampling](Sampling.lean) · [Sign queries](SymTrace.lean) · [Patterns](SignPatterns.lean) · [Projection](Project.lean) · [Evaluation](Eliminate.lean) |
| Prove the explicit counts and lower bound. | [Grid](EncodeExample.lean) · [Grid maxima](GridLower.lean) · [Line bound](OneBound.lean) · [Low degrees](LowBound.lean) · [Examples](LowExample.lean) |

The project imports the reduction, derivative and trace machinery from the [1983-4 Lean project](../../1983-4/lean/README.md). Keep both directories in their repository locations. The general plane formula and the quartic examples in the [companion draft](../paper.pdf), the faster method in sections 8–9 of the [new draft](../exact.pdf#page=9), the size estimates and the Python examples lie outside the certificate.

## Reproduce the certificate

The [toolchain](lean-toolchain) and [manifest](lake-manifest.json) pin Lean and mathlib 4.37.1. With Elan installed, run the following from the repository root. The initial dependency download needs network access.

```sh
cd work/1983-5/lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake exe cache get Results.lean
./verify.sh
```

The [script](verify.sh) builds the proof with warnings treated as errors. [Checks.lean](Checks.lean) guards the exact axiom sets of all 55 named declarations. The script exports them and their dependencies and asks Lean’s kernel to check the proof terms from an empty environment.

Run `./verify.sh --all` for five additional checkers. This requires Python 3 and runs `nanoda_bin`, `con-ron`, `con-leche`, `lean4lean` and `leanchecker-paranoid`. To keep the export for separate replay, run the following from this directory.

```sh
out=$(mktemp -d)
EXPORT_DIR="$out" ./verify.sh
lake env leanchecker --from-export "$out/Arnold-1983-5.ndjson"
```

For the small integer examples alone, run `python3 ../experiments/25-traces.py` from this directory. The program uses the Python standard library.
