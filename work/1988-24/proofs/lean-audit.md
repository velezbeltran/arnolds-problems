# [1988-24](../../../catalog/1988/1988-24.json) · Review of the Lean statement

**29 December 2026.** This internal AI review compares [`arnold_answer`](../lean/Answer.lean) with the [printed question on p. 67](../../../book/arnolds-problems.pdf#page=82). It covers the number of real squares in sizes $n\ge2$, with power series centered at the zero matrix. The result under review concerns the proposed counts. Neither this audit nor a successful kernel check establishes priority.

## Book and conventions

The [location table](../../../book/locations.csv) gives scan page 82 and two comment headings starting on [printed p. 483](../../../book/arnolds-problems.pdf#page=497). S. V. Duzhin describes formulas with many summands. M. B. Sevryuk discusses the parallel spectral strata and identifies the hyper-Hermitian case with the quaternionic one on [p. 484](../../../book/arnolds-problems.pdf#page=498).

Arnold asks explicitly about two squares in the real case and raises three in the Hermitian case. The last sentence gives codimension five. We follow the [manuscript](../paper.tex) in asking the corresponding five-square question. The proof checks the proposed lengths without deriving the codimensions. The [source comparison](14-sources.md) treats prior work, including the stronger real size-three result attributed to Domokos.

* **Real symmetric matrices.** The star operation on $\mathbb R$ is the identity, so the Hermitian condition reduces to symmetry.
* **Complex and quaternionic matrices.** We count one eigenvalue per scalar line. In [SpectrumBasic.lean](../lean/SpectrumBasic.lean), `Spectral A l` requires an invertible matrix $U$ over the same scalar algebra satisfying $AU=U\operatorname{diag}(l)$, with $l$ real. The ordered product of absolute differences off the diagonal includes each unordered pair twice. This gives one squared difference per pair.
* **Invariant forms.** [`quaternion_form_iff`](../lean/QuaternionForm.lean) proves that a real quadratic form on $\mathbb H^n$ invariant under simultaneous right multiplication by every unit quaternion arises from a unique quaternionic Hermitian matrix. The converse also holds. The identification of $\mathrm{SU}(2)$ with the unit quaternions is the model used here. The abstract group isomorphism is outside the proof.

## Checks against vacuous or weaker formulations

**The target exists in every size.** [`spectral_exists`](../lean/SpectrumExistence.lean) derives a real eigenbasis on the underlying real space, then extracts a basis over the scalar algebra. [`Spectral.disc_eq`](../lean/SpectrumScale.lean) proves independence of the eigenbasis, including for repeated spectra. [`target`](../lean/Results.lean) asks for the value of `eigenDisc` only on Hermitian matrices. Its value outside that space does not affect the theorem.

**The target is a polynomial.** [`tr_powers`](../lean/SpectrumTrace.lean) divides the trace of the real operator by the real dimension of the scalars. This recovers the power sums of the $n$ eigenvalues. With indices $0\le i,j<n$, the matrix of power sums of order $i+j$ is a Vandermonde Gram matrix. [`gram_disc`](../lean/Vandermonde.lean) identifies its determinant with the discriminant. [`gram_eq`](../lean/Gram.lean) and [`gram_poly`](../lean/SeriesGram.lean) supply the equality and polynomial dependence on entries.

**Independent coordinates suffice.** Choose any real basis of the Hermitian subspace. [`independent_coordinates`](../lean/Gram.lean) proves the equivalence with an equality in the multivariate power-series ring over those independent variables. Restricting ambient polynomials gives one direction. For the converse a linear projection to the Hermitian subspace extends coordinate functions to the ambient space. No relationships among extraneous coordinates are imposed on the formal series.

**All three kinds of representation agree.** [`Attainable`](../lean/Results.lean) permits polynomial, formal or analytic summands. [`same_lengths`](../lean/Results.lean) proves equivalence for each number of squares. The discriminant is homogeneous of degree $2h=n(n-1)$. A formal representation has no contribution of order below $h$ in any summand on the specified inputs, since a sum of real squares vanishes only when each square vanishes. Its degree-$h$ parts already give a polynomial identity. [SeriesAnalytic.lean](../lean/SeriesAnalytic.lean) restricts local analytic identities to lines through zero and compares Taylor coefficients. No global convergence hypothesis is needed.

## Checking the obstruction

In size two the entry formula gives $d+1$ linear squares, where $d$ is the real dimension of the scalars. [TwoLower.lean](../lean/TwoLower.lean) restricts to matrices with one diagonal entry fixed to zero. The quadratic form is positive definite on this $(d+1)$-dimensional real space, forcing at least that many summands.

For $n=3+k$ the [arrow family](../lean/SpectrumFull.lean) has two free off-diagonal scalar entries, a real corner entry $t$ and a fixed trailing diagonal. When the leading block is scaled by $s$, the discriminant has the factor $s^6$. [Axis.lean](../lean/Axis.lean) retains the cross terms as a polynomial in $s$. Their constant term is positive because the trailing eigenvalues $1,\ldots,k$ are distinct and nonzero. The empty product covers $n=3$.

The [leading forms](../lean/Slice.lean) have degree three. The sum of their squares is quadratic in $t$, so they are affine in $t$. For each nonzero pair of off-diagonal entries, the constant vector and the slope vector have strictly positive squared lengths and zero inner product. The [straight-line interpolation](../lean/Deform.lean) therefore never vanishes. Its endpoints are odd and even, respectively.

The manuscript invokes degree parity. The certificate proves the needed obstruction by a finite argument. [Labels.lean](../lean/Labels.lean) chooses a maximal absolute coordinate using only the absolute values, so ties respect negation. Compactness gives a uniform mesh size. [Hemisphere.lean](../lean/Hemisphere.lean) constructs fine hemispheres by subdivision. The [mod-two count](../lean/Obstruction.lean) is one at the odd endpoint and zero at the even endpoint. A [prism identity](../lean/Parity.lean) preserves it across every short step of the [homotopy](../lean/Homotopy.lean). Padding by zero coordinates therefore excludes every length at most $2d$, including the real circle case.

## Scope

Two agents separately reviewed the formal statement and the parity reduction. The checks in [Checks.lean](../lean/Checks.lean) include quaternionic matrices with distinct and repeated eigenvalues, plus a literal eight-square formal-series test in size three. No human referee has reviewed this certificate.

The manuscript’s growing lower bound, its exact minima in sizes three and four, and local results at nonzero base matrices lie outside the certificate. The [integer expansion script](../experiments/00-squares.py) checks the exhibited polynomial identities in those sizes separately. It cannot establish minimality.
