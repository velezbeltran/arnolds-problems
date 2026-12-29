# [1997-6](../../../catalog/1997/1997-6.json) · Review of the Lean statement

**29 December 2026.** This internal AI review compares the printed question with [Panov.lean](../lean/Panov.lean). The proof verifies the one-focus example under explicit conditions on the parabolic set. It also disproves the proposed inequality.

## Comparison with the book

The [location table](../../../book/locations.csv) places D. A. Panov’s question on [printed p. 119](../../../book/arnolds-problems.pdf#page=134). The count concerns the smooth connected boundary of a positive Hessian region. The question asks for exactly one elliptic special point. The example satisfies the stronger requirement that this is the only special point of either type on that boundary.

F. Aicardi’s [comment on p. 589](../../../book/arnolds-problems.pdf#page=603) gives two elliptic points and one hyperbolic point. The [reference on p. 590](../../../book/arnolds-problems.pdf#page=604) credits a November 1997 letter to Panov. The inequality therefore already has a negative answer in the book. The example checked here has counts one and zero. This audit makes no priority or literature-status claim.

## Testing the geometric hypotheses

* **Domain.** The function has domain $\mathbb R^2$. [`OneFocusOval`](../lean/Statement.lean) uses the actual frontier of a bounded connected open component of $\{D>0\}$, where $D=f_{xx}f_{yy}-f_{xy}^2$. A smooth change of coordinates with smooth inverse takes the domain and its entire frontier to the open unit disk and unit circle. Lean verifies both $D>0$ and positivity of the second Fréchet derivative on every nonzero vector inside.
* **Regularity.** At every zero of $D$, its derivative and the Hessian are nonzero. The Hessian has rank one there. The two normalized frames in [Generic.lean](../lean/Generic.lean) cover vertical and nonvertical kernel lines. At a tangency the function in adapted coordinates satisfies $f_{yy}\ne0$. The scalar $D_x f_{yy}-D_y f_{xy}$ tests tangency because $(f_{yy},-f_{xy})$ spans the kernel along this regular parabolic arc. Its derivative along the horizontal tangent is nonzero at the contact.
* **Uniqueness.** [`Special`](../lean/Statement.lean) requires the same nonzero vector to lie in the kernels of $dD$ and the Hessian as a linear map. [`special_iff`](../lean/Certificate.lean) excludes every other boundary point by evaluating the Hessian on arbitrary nonzero tangents. It supplies the horizontal witness at the origin. [`transport_oval`](../lean/Transport.lean) carries the equivalence to the final smooth function.

## The sign and the counts

For an adapted graph in position and slope coordinates $(x,y,m)$, [`slopeQ_hessian`](../lean/Panov.lean) identifies the equation of asymptotic directions with $Q=D^2 f[(1,m),(1,m)]=0$. The field

$$
V=(Q_m,mQ_m,-Q_x-mQ_y)
$$

satisfies $dQ(V)=0$ and $dy(V)=m\,dx(V)$. [Focus.lean](../lean/Focus.lean) checks these identities. At the contact $Q_y\ne0$, the tangent plane is $\dot y=0$, $V=0$, and the derivative preserves that plane. [`transport_matrix`](../lean/Transport.lean) computes its two columns in $(x,m)$ as $(2,-4)$ and $(2,-3)$. This gives trace $-1$, determinant $2$ and discriminant $-7$. The derivative of the tangency test along the boundary is $1$.

The formal classification uses the determinant sign of this two-dimensional derivative at a nondegenerate zero. It agrees with the saddle versus node or focus distinction on p. 119. The proof checks the focus criterion directly. It does not develop the topological index theorem, a nonlinear flow classification, or the full projective bundle of directions.

The two sign sets quantify over adapted kernel frames. At the only possible point the kernel is horizontal, so [`origin_frame`](../lean/Panov.lean) forces the single normalized frame $(X,Y)$. Thus the other chart cannot count the point with a different sign. The refuted statement quantifies over all admissible functions and components with finite sign sets. Finiteness prevents spurious zeros from Lean’s cardinality convention for infinite sets.

## What genericity covers

The book does not specify a function-space topology for “generic.” The certificate uses pointwise conditions from the [manuscript’s discussion of generic parabolic data](../paper.tex). Besides regularity and simple tangency, it verifies that the lifted derivative has nonzero trace, determinant and discriminant at every special point in every adapted kernel frame.

Here the proof takes a different route from the manuscript. For small positive $e$, the base graph already has all the required properties on the closed disk. Add $\rho P$, with $P$ a polynomial of degree at most four and $\rho=0$ when $R\ge0$, $\rho=\exp(1/R)$ when $R<0$. Here $R=1-x^6-(1-y-x^2)^2$. Smoothness and equality throughout the open disk force equality of derivatives through the boundary. This avoids moving the selected oval.

At exterior points the 81 coefficients of the fourfold products of $1,x,y$ give a redundant parameterization. [`jet_surjective`](../lean/JetBasis.lean) proves surjectivity onto the six derivative entries needed for the tests. [Incidence.lean](../lean/Incidence.lean) excludes seven sets of coefficients.

| Degeneracy | Free coordinates beyond the coefficients | Equations |
| --- | --- | ---: |
| Zero Hessian | 2 position coordinates | 3 |
| Singular parabolic locus | 2 position coordinates and a slope, in each of two charts | 4 |
| Zero determinant of the lifted linearization | Same two charts | 4 |
| Repeated eigenvalue | Same two charts | 4 |

[Dimension.lean](../lean/Dimension.lean) bounds the Hausdorff dimension of each projected regular fiber by a number strictly smaller than the dimension of coefficient space. The complement of the union is dense. [`dense_examples`](../lean/Perturbation.lean) obtains **one choice of coefficients working simultaneously everywhere**. The density concerns this family of perturbations.

The proof gives existence without numerical values for $e$ or the coefficients. Other components are allowed outside the disk. Stability in the full function space, the appendix’s exclusion of all other parabolic components, prescribed lists or curves, and the polynomial variants remain outside this certificate.

## Verification

All three contributing agents reread the final statement or the global regularity argument. The main theorems use only `propext`, `Classical.choice` and `Quot.sound`. The [six local checks](../lean/verify.sh) passed, and a fresh build from the pinned dependencies produced a byte-identical proof export. The checks establish the formal statements. The comparison with the printed terminology remains subject to human review.
