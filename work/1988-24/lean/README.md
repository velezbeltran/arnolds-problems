# Lean certificate for Arnold’s problem 1988-24

**The proposed number of squares works in size two and fails in every larger size.** Lean verifies this for polynomial squares and for formal and convergent power series centered at the zero matrix.

[Question, p. 67](../../../book/arnolds-problems.pdf#page=82) · [Book comments, pp. 483–484](../../../book/arnolds-problems.pdf#page=497) · [Manuscript](../paper.pdf) · [Statement audit](../proofs/lean-audit.md)

| Matrix space | Exact minimum for $n=2$ | Proved lower bound for every $n\ge3$ |
| --- | ---: | ---: |
| Real symmetric | 2 | 3 |
| Complex Hermitian | 3 | 5 |
| Quaternionic Hermitian | 5 | 9 |

The main theorem [`arnold_answer`](Answer.lean) gives three separate equivalences for every $n\ge2$. [`discriminant_counts`](Answer.lean) proves the quantitative statements in the table. The entries in the last column suffice to answer the question. The [manuscript](../paper.tex) proposes stronger bounds and exact lengths in some sizes. Those claims fall outside this certificate.

## Which discriminant?

Use the $n$ real eigenvalues of the matrix over its own scalar algebra, counting multiplicities over that algebra. The discriminant is

$$
D(A)=\prod_{i<j}(\lambda_i-\lambda_j)^2.
$$

For instance, the quaternionic diagonal matrix with entries $0,1,3$ has discriminant $36$. Passing to the underlying real operator would list each eigenvalue four times, giving a different discriminant that vanishes identically. Lean proves diagonalization in all three matrix spaces and verifies the correspondence with invariant quadratic forms in the unit-quaternion model of $\mathrm{SU}(2)$.

## Why the count fails

Write $d$ for the real dimension of the scalar algebra, so $d=1,2,4$. In size two the discriminant is $(r-s)^2+4\lVert u\rVert^2$, where $r,s$ are the diagonal entries and $u$ is the off-diagonal entry. This gives $d+1$ real squares. Restriction to $s=0$ proves that fewer cannot suffice.

In size three, consider matrices with only their last row and column possibly nonzero. Write $x=(u,v)$ for the two off-diagonal entries, $q=\lVert u\rVert^2+\lVert v\rVert^2$, and $t$ for the last diagonal entry. The discriminant becomes $q^2(t^2+4q)$. In larger sizes one can fix the extra eigenvalues at $1,\ldots,n-3$ and take the leading term as this three-by-three block shrinks to zero. This introduces only a positive constant factor.

Any representation with $m$ squares then gives a vector $C(x)+tQ(x)$ of cubic polynomials in $(x,t)$. Here $C$ is odd and $Q$ is even. Comparing squared lengths shows that $C$ and $Q$ are perpendicular and nonzero for $x\ne0$. Interpolating between them gives a deformation that avoids zero. If $m\le2d$, padding with zero coordinates would connect odd and even maps on a sphere in dimension $2d$ without crossing zero. Lean rules this out by counting labeled simplices modulo two. Thus $m\ge 2d+1$.

## What to read

| Files | Role in the proof |
| --- | --- |
| [Answer](Answer.lean) · [Results](Results.lean) · [Reduction](Reduction.lean) | State the counts, specify admissible representations and transfer the obstruction to every size. |
| [SpectrumBasic](SpectrumBasic.lean) · [SpectrumExistence](SpectrumExistence.lean) · [SpectrumScale](SpectrumScale.lean) · [QuaternionForm](QuaternionForm.lean) | Construct an eigenbasis, show the discriminant is well defined and homogeneous, and relate quaternionic matrices to real quadratic forms. |
| [SpectrumTrace](SpectrumTrace.lean) · [Vandermonde](Vandermonde.lean) · [SeriesGram](SeriesGram.lean) · [SeriesBuild](SeriesBuild.lean) · [Gram](Gram.lean) | Derive the polynomial in independent matrix coordinates and check literal multivariate series identities. |
| [Series](Series.lean) · [SeriesCoordinates](SeriesCoordinates.lean) · [SeriesAnalytic](SeriesAnalytic.lean) | Compare homogeneous parts, multivariate series and analytic germs at zero. |
| [SpectrumTwo](SpectrumTwo.lean) · [TwoLinear](TwoLinear.lean) · [TwoLower](TwoLower.lean) | Prove both bounds in size two. |
| [Spectrum](Spectrum.lean) · [SpectrumFull](SpectrumFull.lean) · [Axis](Axis.lean) · [Slice](Slice.lean) · [Deform](Deform.lean) | Compute the restricted spectrum and turn the leading cubics into a deformation. |
| [HemisphereCore](HemisphereCore.lean) · [HemisphereSubdivision](HemisphereSubdivision.lean) · [HemisphereGeometry](HemisphereGeometry.lean) · [Hemisphere](Hemisphere.lean) | Construct arbitrarily fine hemispheres with controlled boundaries. |
| [Parity](Parity.lean) · [Obstruction](Obstruction.lean) · [Homotopy](Homotopy.lean) · [Labels](Labels.lean) | Prove the parity obstruction for continuous maps. |
| [Checks](Checks.lean) | Guard axiom dependencies and test examples in all three matrix spaces. |

## Reproduce the certificate

[Lean](lean-toolchain) and [mathlib](lake-manifest.json) are pinned to version 4.37.1. On macOS, Elan can be installed with `brew install --formula elan`. From the repository root run these commands with network access for the first dependency download.

```sh
cd work/1988-24/lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake exe cache get Answer.lean
./verify.sh
```

The [verification script](verify.sh) builds with warnings treated as errors, runs the examples and guards the main axiom lists against `propext`, `Classical.choice` and `Quot.sound`. It exports the named theorems together with their transitive dependencies and asks Lean’s default kernel to replay them in an empty environment.

Use `./verify.sh --all` to add `nanoda_bin`, `con-ron`, `con-leche`, `lean4lean` and `leanchecker-paranoid`. This requires Python 3 and runs the bundled programs directly without sandboxing. To retain the export and replay it separately, run these commands from this directory.

```sh
out=$(mktemp -d)
EXPORT_DIR="$out" ./verify.sh
lake env leanchecker --from-export "$out/Arnold-1988-24.ndjson"
```
