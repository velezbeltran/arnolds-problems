# Lean certificate for Arnold’s problem 1997-6

**One elliptic focus and no hyperbolic special points occur on the boundary of a positive Hessian disk.** This gives a yes to D. A. Panov’s existence question and a no to the proposed inequality, with the regularity and classification conventions below.

[Question, p. 119](../../../book/arnolds-problems.pdf#page=134) · [Aicardi’s comment, pp. 589–590](../../../book/arnolds-problems.pdf#page=603) · [Manuscript](../paper.pdf) · [Statement audit](../proofs/lean-audit.md)

## What Lean proves

* [`panov_answer`](Panov.lean) constructs a smooth function on the whole plane. A bounded component $U$ of $\{\det D^2 f>0\}$ is diffeomorphic to the open unit disk, and $D^2 f$ is positive definite there. Its smooth connected boundary is parabolic. The sets of elliptic and hyperbolic special points on that boundary are exactly $\{(0,0)\}$ and $\varnothing$.
* [`panov_inequality_false`](Panov.lean) refutes the universal count inequality on bounded components with finite point sets. Its hypotheses do not prescribe a focus or either count.

Here *generic* means the parabolic curve is regular with rank-one Hessian everywhere, all kernel tangencies are simple, and the lifted linearization at each tangency has nonzero trace, determinant and discriminant. [`GenericParabolicData`](Panov.lean) imposes these tests on the **whole plane**. The counts refer to **one selected boundary**. The example allows other parabolic curves elsewhere.

A special point is a tangency between the Hessian kernel and the parabolic curve. Lean uses the determinant of the linearized lifted field to distinguish an elliptic point (positive) from a hyperbolic one (negative). At the unique tangency the matrix, in position and slope coordinates, is

$$
\begin{pmatrix}2&2\\-4&-3\end{pmatrix}.
$$

Its trace is $-1$, determinant $2$ and discriminant $-7$, giving a focus. [`transport_matrix`](Transport.lean) verifies these values even after the exterior of the disk is changed.

## How the construction works

Write $v=y+x^2$ and $R=1-x^6-(1-v)^2$. The disk is $R>0$. The starting graph $y^2/2+x^2y/2+x^4/6$ already has the desired contact at the origin. A correction in the normal direction makes the Hessian singular all along $R=0$ while retaining positivity inside. At any boundary point other than the origin the quadratic form on each nonzero tangent vector $u$ is strictly positive,

$$
v u_1^2+(x u_1+u_2)^2>0.
$$

This excludes every other tangency. A smooth perturbation supported outside the open disk keeps all derivatives on its closure fixed. A dimension bound on the exceptional coefficients lets us choose a perturbation giving the required regularity everywhere.

| Files | What to check |
| --- | --- |
| [Statement](Statement.lean) · [Panov](Panov.lean) | The geometric hypotheses, classification and two answers. |
| [Model](Model.lean) · [Geometry](Geometry.lean) · [Coefficient](Coefficient.lean) | The graph, disk coordinates and absence of poles. |
| [Calculus](Calculus.lean) · [Profile](Profile.lean) · [Hessian](Hessian.lean) · [Positive](Positive.lean) · [Regularity](Regularity.lean) | Second derivatives, determinant factorization and uniform positivity up to the boundary. |
| [Contact](Contact.lean) · [Simple](Simple.lean) · [Focus](Focus.lean) · [Certificate](Certificate.lean) | Derivatives through order four, the characteristic field and uniqueness of the special point. |
| [Jets](Jets.lean) · [Generic](Generic.lean) · [Transport](Transport.lean) | Both direction charts, tests at every special point and preservation of the disk. |
| [JetCoordinates](JetCoordinates.lean) · [JetBasis](JetBasis.lean) · [Variation](Variation.lean) | Polynomial perturbations varying all six derivatives used by the tests. |
| [Dimension](Dimension.lean) · [Incidence](Incidence.lean) · [Perturbation](Perturbation.lean) | Dimension bounds and existence of one globally regular example. |
| [Checks](Checks.lean) | Axiom dependencies, sample points, the vertical chart, matrix columns and both counts. |

The certificate leaves out the manuscript’s stronger claims about prescribed lists, polynomial examples, stability under perturbation and a single parabolic oval in the entire plane. Aicardi’s example on p. 589 already refutes the inequality with two elliptic points and one hyperbolic point. This verification makes no claim of priority.

## Reproduce the certificate

[Lean](lean-toolchain) and [mathlib](lake-manifest.json) are pinned to version 4.37.1. Install Elan once with `brew install --formula elan` on macOS. From the repository root, run the following with network access for the initial download.

```sh
cd work/1997-6/lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake exe cache get Panov.lean
./verify.sh
```

The [script](verify.sh) builds with warnings treated as errors, runs the tests and checks the axiom lists against `propext`, `Classical.choice` and `Quot.sound`. It exports the named theorems and their transitive dependencies, then replays them in an empty Lean kernel environment.

Run `./verify.sh --all` for all six checks. This uses Python 3 and the bundled `nanoda_bin`, `con-ron`, `con-leche`, `lean4lean` and `leanchecker-paranoid` in addition to the default checker. The script runs these programs directly without sandboxing. To retain the proof terms and repeat the default replay separately, run the following from this directory.

```sh
out=$(mktemp -d)
EXPORT_DIR="$out" ./verify.sh
lake env leanchecker --from-export "$out/Arnold-1997-6.ndjson"
```
