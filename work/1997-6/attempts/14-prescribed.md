# [1997-6](../../../catalog/1997/1997-6.json) · Prescribed curve and arbitrary finite signed sets

**29 December 2026 UTC · Candidate strengthening.** This uses the final collar step of [13-collar.md](13-collar.md) as of SHA-256 `fd69177c566115ff99c2c35b2ef42f0cdbc341b26186dff0360e3f80e4ec7690`. The new ingredient is an interior construction localized independently at each chosen point. I use the indices of the lifted field on [p. 119](../../../book/arnolds-problems.pdf#page=134). Further parabolic components are allowed.

Let $\Omega$ be any bounded smooth disk in the plane. Given any finite set of distinct points of $\partial\Omega$, each marked with a sign, there exists a smooth function on the plane with positive definite Hessian in $\Omega$, regular parabolic boundary exactly $\partial\Omega$ for this component, and precisely the indicated nondegenerate special points there, **if and only if** each positive point has strictly negative inward curvature. Positive points can individually be prescribed as nodes or foci. The assertion concerns generic behavior on and near this boundary. Perturbing to obtain additional genericity in the whole plane may move the curve and points.

## Necessity

Use oriented Euclidean coordinates centered at a chosen point with boundary $y=g(x)$, $g(0)=g'(0)=0$ and interior above. After multiplying the function by a positive scalar, the boundary Hessian at the origin is $\mathrm{diag}(0,1)$. Put $A=f_{xxy}(0)>0$ by regularity of $D=\det\mathrm{Hess}(f)$ and $B=f_{xxxx}(0)$. Then $f_{xxx}(0)=0$, $D_{xx}=B-2A^2$ there and $g''(0)=2A-B/A$. For $F=f_{xx}+2pf_{xy}+p^2f_{yy}$ on $F=0$, $y$ solves smoothly in $(x,p)$ with zero linear part. The contact field $(F_p,-F_x-pF_y)$ has matrix
$$
 \begin{pmatrix}2A&2\\-B&-3A\end{pmatrix},\qquad
 \mathrm{tr}=-A,\qquad \det=-2A(g''(0)+A).
$$
Thus positive index forces $g''(0)<-A<0$. Replacing the function by its negative handles the opposite definite signature.

## Local starter patches

Start with $|X|^2/2$ on the plane, where $X$ denotes the global position vector. In a separate rectangle at each marked point use the coordinates above. The starter is $(x^2+y^2)/2$ modulo an affine term. Choose $\lambda>0$ with $g''(0)+\lambda<0$ for a positive point, and $g''(0)+\lambda>0$ for a negative point. For a positive point the discriminant of the linearized field is $\lambda(9\lambda+8g''(0))$, so choose the sign of this quantity as desired. Take a smooth primitive
$$
 h''(x)=\lambda^2 x^2-\lambda g(x),\qquad h(0)=h'(0)=0.
$$
Choose $H>0$ so small that $2\lambda H<1/2$ and $|y|\le 2H$ lies within the graph chart for all sufficiently small $x$. Choose $0\le\chi\le1$ smooth, one on $|y|\le H$, zero on $|y|\ge 2H$.

There exists a compactly supported smooth even $\Phi$ with $|\Phi''|\le1$ and $\Phi''(u)=1$ exactly for $|u|\le1$. Indeed choose its even second derivative as a smooth nonnegative cutoff with that plateau minus a disjoint broader nonnegative bump of height at most one and equal integral. The zeroth and first moments vanish so integrating twice from $-\infty$ gives a compactly supported even function. Set $P_a(x)=a^2\Phi(x/a)$. Then $|P_a'|\le |x|$ by evenness. Choose a compactly supported smooth cutoff $\eta$ equal to one on a neighborhood of the support of $\Phi$. For $a>0$ sufficiently small add the local perturbation
$$
 \chi(y)\left[(\lambda y-1)P_a(x)+\eta(x/a)h(x)\right].
$$
Its support is contained in $|x|\le C a$, $|y|\le 2H$. The closed rectangles can be made disjoint.

In the part $|y|\le H$ with $x/a$ in the support of $\Phi$ the new $yy$ entry is one and the determinant is exactly
$$
 (1-P_a'')(1-\lambda y)+\lambda(y-g(x))+\lambda^2(x^2-(P_a')^2).
$$
All terms are nonnegative on the closed disk in this patch. Equality occurs precisely on $y=g(x)$ with $|x|\le a$. In this central strip $P_a'=x$, and the determinant is $\lambda(y-g(x))$. The boundary kernel there is $(1,-\lambda x)$, tangent only at zero for small $a$ because $g''(0)+\lambda\ne0$. Also $A=\lambda$, giving the prescribed index. If $x/a$ is outside the support of $\Phi$, the correction to the $xx$ entry from $\eta(x/a)h(x)$ is $O(a^2)$ by the vanishing of $h$ through order three. Thus the remaining part of this strip is positive definite.

In $H\le|y|\le2H$ within the rectangle only $y\ge H$ can occur in the disk for small $a$, since $g(0)=0$. Uniformly there the Hessian entries are
$$
 f_{xx}=1-\chi(y)(1-\lambda y)P_a''(x)+O(a^2)\ge\lambda H-O(a^2),\qquad
 f_{xy}=O(a),\qquad f_{yy}=1+O(a^2).
$$
Constants here may depend on $H$ and the fixed cutoffs. Positive definiteness follows by taking $a$ small after $H$. Off the patches the Hessian is the identity. In particular no global visibility or graph condition on the disk is needed.

## Closing and interpretation

The starter is positive definite on the closed disk except on finitely many disjoint arcs $K$ of its boundary, where the determinant vanishes regularly, with strictly positive inward derivative. The tangential Hessian is positive except at the specified interior points of these arcs. The proof in [13-collar.md](13-collar.md) now applies with $K$ their union. In particular the quotient of determinant by tangential Hessian extends by zero on $K$, flat at its endpoints. The collar correction does not alter any of the chosen germs. In the estimate near $K$ use the minimum positive inward derivative over the finite union. When the prescribed set is empty, use the unmodified strictly convex starter and only the away-from-$K$ estimate. This proves the assertion.

For an alternative proof of arbitrary cyclic sign words with the curve free, start with $y^2/2+x^2 y/2+h(x)$ where $h''=x^2-r(x)$ and $r(x)=\cos x-x^2/2$. The positive region is $y>r(x)$ and the lifted determinant at each stationary point of $u=r+x^2/2$ is $-2u''$. Preserve small disjoint arcs about any chosen subsequence of maxima and minima along the lower boundary of a disk, using a flattened lower side in the coordinates $(x,y-r(x))$. Lift the intervening arcs strictly above the graph. The collar argument closes the disk as before. Any cyclic word can be selected from an alternating list of sufficient length. The fixed-curve version above is stronger.

## Preserving the exact curve while regularizing elsewhere

The parabolic and lifted-field genericity conditions in [13-collar.md](13-collar.md), SHA-256 `e82d58c3730d3ee3d32e3505522af35d9b9953d0b737597733a3b27064785d7f`, can be enforced on the whole plane **without** moving the prescribed boundary. Choose a smooth multiplier $\rho$ zero on $\overline\Omega$ and strictly positive throughout its exterior, equal to $\exp(-1/d^2)$ on the exterior half of a thin normal collar and one sufficiently far away. Add $\rho P$ for a polynomial $P$ of degree at most four. At each exterior point the evaluation of its four-jet is a linear isomorphism on coefficient space because multiplication of jets by a jet with nonzero constant term is invertible. Thus exactly the projection and dimension argument of that note excludes all bad exterior jets for almost every $P$. All jets on the prescribed disk are unchanged. To make the full parabolic locus compact one can instead arrange that $\rho$ decays rapidly and positively at infinity, since the starter outside a compact set has identity Hessian. For small coefficients this gives positive Hessian outside a large ball as well.
