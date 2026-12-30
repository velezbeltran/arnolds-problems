# Lean certificate for Arnold’s problem 2001-5

**In every degree, the region with two critical points is a circle times Euclidean space. All the critical-point regions share a boundary point.** In each region below the maximum count, Lean also detects infinitely many distinct classes of loops based at one point.

[Question, pp. 140–141](../../../book/arnolds-problems.pdf#page=155) · [Manuscript](../paper.pdf) · [Statement audit](../proofs/lean-audit.md) · [Main Lean statements](Answer.lean)

## Which regions?

Keep the leading harmonic fixed and vary the $2n$ real coefficients in

$$
f(x)=\cos((n+1)x)+\sum_{j=1}^n(A_j\cos(jx)+B_j\sin(jx)).
$$

The discriminant consists of the coefficients for which $f'=f''=0$ somewhere. Write $G_r$ for the set off the discriminant with exactly $r$ critical points on the circle. Distinct critical points may have equal values. We retain all coefficients without identifying rotations.

## Results in every degree

For $n\ge 1$ the nonempty regions are exactly $G_2,G_4,\ldots,G_{2n+2}$. They are open. The following are homeomorphisms in the original coefficient space.

| Space | Verified model |
| --- | --- |
| $G_2$ | $S^1\times\mathbb R^{2n-1}$ |
| $\overline{G_2}$ | $S^1\times[0,\infty)\times\mathbb R^{2n-2}$ |
| $\partial G_2$ | $S^1\times\mathbb R^{2n-2}$ |
| Discriminant with one degenerate critical point marked | $S^1\times\mathbb R^{2n-2}$ |

The closed model takes the frontier exactly to the zero end of the half-line. The marked space remembers a choice of point. Forgetting this choice gives the full discriminant, which is closed and path connected. One polynomial can have several markings.

**A common collision.** [Common.lean](Common.lean) constructs a single polynomial in the family whose derivative is

$$
f'(x)=-(n+1)\sin x\,[2(\cos x-1)]^n.
$$

At zero this has a root of order $2n+1$. The root at $\pi$ is simple. Every $G_{2m}$ approaches this same polynomial. Move $m-1$ of the cosine levels from $1$ to distinct values just below $1$, and move the rest above $1$. Each level inside $(-1,1)$ contributes two simple critical points. The original sine contributes two more. The proof checks that these perturbations keep the prescribed top harmonic and come from actual coefficients.

**Loops below the maximum.** [Essential.lean](Essential.lean) tracks the product of the unit complex numbers at the local minima. Rotating the argument by one period of the top harmonic rotates this product by a nontrivial phase whenever $1\le m\le n$. A path to the rotated coefficient vector and its rotated copies make a loop. Its product of minima winds around the circle. Repeating the loop gives infinitely many based homotopy classes. In particular, none of these regions is contractible.

## Both regions in degree two

For $n=1$ the [common boundary](Plane.lean) is the astroid

$$
(A_1,B_1)=(-4\cos^3 t,4\sin^3 t).
$$

Inside it, $G_4$ is an open disk with closed-disk closure. Outside it, $G_2$ is a cylinder. The [singularity checks](Phase.lean) give four ordinary cusps. A point on a smooth arc has three distinct critical points, one degenerate. A cusp has two, one of which is a triple zero of $f'$.

## What remains outside the certificate

The manuscript proposes a cylinder for **every** nonmaximal region. For $1<m<n+1$, the loop result leaves connectedness and the full homeomorphism type unsettled by this proof. The general maximal region, the complete polyhedral model, smooth equivalences and the subdivision by equal critical values also remain outside the certificate. The [manuscript review](../proofs/00-verdict.md) and [source review](../proofs/14-sources.md) address the broader claims separately.

## Proof guide

| Files | Role |
| --- | --- |
| [Answer](Answer.lean) · [Family](Family.lean) · [Model](Model.lean) · [Checks](Checks.lean) | State the results, relate real derivatives to complex coefficients, guard axiom lists and test examples. |
| [Morse](Morse.lean) · [OpenChamber](OpenChamber.lean) · [ZeroSet](ZeroSet.lean) · [Parity](Parity.lean) · [Realization](Realization.lean) | Prove stability, the root bound, parity and realization of all counts. |
| [Chord](Chord.lean) · [Products](Products.lean) · [Division](Division.lean) · [Factor](Factor.lean) | Factor the derivative at two zeros into a chord and a trigonometric polynomial of lower degree. |
| [Fourier](Fourier.lean) · [Weights](Weights.lean) · [BoundaryWeight](BoundaryWeight.lean) · [Uniqueness](Uniqueness.lean) | Impose zero mean, parametrize positive factors and prove uniqueness even when the factor touches zero. |
| [Limit](Limit.lean) · [Chart](Chart.lean) · [Cylinder](Cylinder.lean) | Control coefficient limits and construct the three homeomorphisms for the two-point region. |
| [Incidence](Incidence.lean) · [CombModel](CombModel.lean) · [Comb](Comb.lean) · [CombCount](CombCount.lean) · [Collision](Collision.lean) · [Common](Common.lean) | Parametrize the marked discriminant and prove the shared collision and its order. |
| [RootProduct](RootProduct.lean) · [Rotation](Rotation.lean) · [Dominant](Dominant.lean) · [Orbit](Orbit.lean) · [Winding](Winding.lean) · [Essential](Essential.lean) | Follow minima continuously, realize the rotation by a path and distinguish repeated loops. |
| [Astroid](Astroid.lean) · [DegreeTwo](DegreeTwo.lean) · [Phase](Phase.lean) · [Plane](Plane.lean) | Classify the two-dimensional coefficient plane and check the cusp derivatives. |

## Reproduce the certificate

[Lean](lean-toolchain) and [mathlib](lake-manifest.json) are pinned to version 4.37.1. On macOS, Elan can be installed with `brew install --formula elan`. From the repository root run these commands with network access for the first dependency download.

```sh
cd work/2001-5/lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake exe cache get Answer.lean
./verify.sh
```

The [verification script](verify.sh) builds with warnings treated as errors, runs the examples and checks that all 50 exported declarations depend on exactly `propext`, `Classical.choice` and `Quot.sound`. It exports the named declarations together with their transitive dependencies and asks Lean’s default kernel to replay them in an empty environment.

Use `./verify.sh --all` to add `nanoda_bin`, `con-ron`, `con-leche`, `lean4lean` and `leanchecker-paranoid`. This requires Python 3 and runs the bundled programs directly without sandboxing. To retain the export and replay it separately, run these commands from this directory.

```sh
out=$(mktemp -d)
EXPORT_DIR="$out" ./verify.sh
lake env leanchecker --from-export "$out/Arnold-2001-5.ndjson"
```
