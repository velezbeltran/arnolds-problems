# [2001-5](../../../catalog/2001/2001-5.json) · Review of the Lean statement

**29 December 2026.** This internal AI review compares the [certificate](../lean/README.md) with the English scan. The [location table](../../../book/locations.csv) places the question on [printed p. 140](../../../book/arnolds-problems.pdf#page=155), continuing on [p. 141](../../../book/arnolds-problems.pdf#page=156). There is no separate comment heading.

## Scope and conventions

The question asks for the topology and singularities of the critical-point regions. Page 141 describes a known model for the maximal region and conjectures models involving affine mirrors. The certificate gives a partial answer in every degree and treats the two-dimensional coefficient plane explicitly. It does not certify the manuscript’s complete classification.

[Family.lean](../lean/Family.lean) starts with two real vectors of length $n$. The frequency $N=n+1$ has cosine coefficient one and sine coefficient zero. There is no constant term. The definition of the region counts distinct points $e^{ix}$ for which the actual derivative vanishes. Nondegeneracy requires the second derivative to be nonzero at each such angle. Equal critical values are allowed. In particular, the unperturbed cosine belongs to the maximal-count region.

With $a_j=j(B_j+iA_j)/N$, [Model.lean](../lean/Model.lean) uses

$$
D(z)=\operatorname{Re}\!\left(iz^N+\sum_{j=1}^n a_jz^j\right),
\qquad z=e^{ix}.
$$

Lean checks the homeomorphism of coefficient spaces, $f'(x)=N D(e^{ix})$ and the corresponding angular derivative formula for $f''$. There is no quotient by rotations. [ZeroSet.lean](../lean/ZeroSet.lean) proves that the cleared polynomial is nonzero and has degree at most $2N$. Thus taking the finite cardinality of the zero set cannot silently turn an infinite set into a count of zero.

[Parity.lean](../lean/Parity.lean) proves that each simple-root count is twice the number of minima. [Realization.lean](../lean/Realization.lean) realizes all permitted counts. [OpenChamber.lean](../lean/OpenChamber.lean) gives local constancy on the complement of the discriminant. In this certificate the word *region* designates the whole set with a given count. Openness and nonemptiness by themselves say nothing about the number of connected components.

## The two-point chart

Order the zeros $u,v$ of $D$ by the signs of their slopes, positive first. Their oriented secant has equation

$$
L(z)=s-\operatorname{Re}(\bar c z)=0,\qquad c\in S^1,\quad -1<s<1.
$$

[Chord.lean](../lean/Chord.lean) works directly on the circle, including antipodal roots. [Division.lean](../lean/Division.lean) proves $D=LW$, where $W$ has degree $n$ and its top mode in the real-part convention is $-2ic$. Indeed, multiplication by $L$ is injective and its image in the next degree has codimension two. Independent evaluations at $u,v$ account for both conditions. [Factor.lean](../lean/Factor.lean) uses the derivative at the two zeros to fix the sign of $W$. A further zero of $W$ would violate either simplicity or the two-point count.

Conversely, for fixed $c$ take any positive $W$ with the prescribed top mode. The zero-mean condition determines the unique level

$$
s=\frac{\int_{S^1}\operatorname{Re}(\bar c z)W(z)\,dz}
        {\int_{S^1} W(z)\,dz},
$$

where $dz$ denotes normalized Haar measure. The level remains strictly between $-1$ and $1$ even when $W$ is only nonnegative, since its top mode prevents it from vanishing identically. The $n-1$ lower complex nonconstant coefficients are free. The remaining real coordinate is the minimum of $W$, which is positive in the chamber and nonnegative in its closure.

Two inverse problems need attention at collisions.

* **Uniqueness.** If $D=L_1W_1=L_2W_2$ with both weights nonnegative, then $L_1L_2\ge0$ on the dense nonzero locus of $D$, hence everywhere. At either simple zero of $L_1$, this product has derivative zero. Thus $L_2$ has the same two zeros. The sign selects the orientation. [Uniqueness.lean](../lean/Uniqueness.lean) finishes by cancelling the chord on the dense complement of those points.
* **Continuity.** If the derivatives converge in coefficient space, normals and levels have a convergent subsequence. Even for a limiting level of $1$ or $-1$, division is legal away from at most two points. On that dense set, evaluation of the lower coefficients is an injective linear map with finite-dimensional source, hence a closed embedding. [Limit.lean](../lean/Limit.lean) recovers a converging subsequence of weights. [Chart.lean](../lean/Chart.lean) proves that the parametrization is closed and its image is exactly the chamber closure.

The [closed chart](../lean/Cylinder.lean) therefore gives a homeomorphism even where $W$ acquires new zeros. In [Answer.lean](../lean/Answer.lean), the theorem `two_closure_edge` verifies that the frontier corresponds precisely to minimum zero. This identifies the topology of the frontier, without implying smoothness of its embedding.

## What the other general results imply

**Common incidence.** The polynomial in [Common.lean](../lean/Common.lean) has normalized derivative $-\sin x\,[2(\cos x-1)]^n$. Dividing the actual derivative by $x^{2n+1}$ gives the nonzero limit $(n+1)(-1)^{n+1}$ at zero. The antipodal root is simple. For count $2m$, replace the first $m-1$ levels by $1-js$ for $j=1,\ldots,m-1$ and all other levels by $1+s$. For small positive $s$, the inside levels are distinct and avoid the endpoints. [Comb.lean](../lean/Comb.lean) proves realization with continuous coefficients. [CombCount.lean](../lean/CombCount.lean) checks simplicity and the count. All frontiers meet, but a common high-order collision alone does not show which regions share a codimension-one face.

**Loops.** A path from one polynomial to its rotation by $2\pi/N$ exists by the [dominant harmonic construction](../lean/Orbit.lean). The [product of the minima](../lean/RootProduct.lean) is continuous and changes by $\exp(-2\pi i m/N)$ under rotation. For $m<N$ this phase differs from one. A lift of the product along the path therefore has nonzero displacement. Each of the $N$ rotated copies has the same displacement. Their concatenation closes up in the actual coefficient space. [Winding.lean](../lean/Winding.lean) distinguishes all positive iterations by lifting homotopies. The result concerns loops at a particular basepoint of each region. It does not compute the fundamental group or prove connectedness of the intermediate regions.

**Singularities.** [Incidence.lean](../lean/Incidence.lean) solves the two degeneracy equations for the first harmonic at a marked point. Its projection may identify several markings. For $n=1$ the [plane calculation](../lean/Plane.lean) recovers the astroid in the original coefficients. At the four zero-velocity parameters, [Phase.lean](../lean/Phase.lean) computes a determinant of $-72$ for the second and third angular derivatives in normalized coordinates. Its nonvanishing is the ordinary cusp test. The change back to the printed coefficients is invertible and linear.


## Verification and limits

Two internal AI reviews checked how the formal statements correspond to the question, including the dimensions of the coefficient spaces and the distinction between the marked and unmarked discriminant. The parameter $k$ in the homeomorphisms is $n-1$ in the book. [Checks.lean](../lean/Checks.lean) tests the origin, a cusp, intermediate counts including $2m=N$, and a point shared by three frontiers.

[The verification script](../lean/verify.sh) checked all 50 exported declarations. Their only axioms were `propext`, `Classical.choice` and `Quot.sound`. Lean’s kernel and all five additional checkers accepted the export. A second build from the same sources with a fresh project build directory produced a byte-for-byte identical export.

The [manuscript](../paper.tex) goes further. The certificate leaves open the verification of connectedness and the cylinder model for intermediate counts, the maximal region in degrees above two, smooth equivalences, the affine mirror and polyhedral descriptions of how the regions meet, and the equal-value subdivisions. The [source review](14-sources.md) treats questions of priority separately. These checks do not constitute human peer review.
