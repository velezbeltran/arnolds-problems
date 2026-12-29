# [1983-5](../../../catalog/1983/1983-5.json) · An obstruction using the top two terms

**29 December 2026. Candidate restricted upper bound.** I get an upper bound of seven strict local maxima for plane quintics passing the test below. This includes every quintic whose square-free leading form can be centered so as to remove its quartic term, and an open family where that removal is impossible. No reality hypothesis on the critical set is needed. The test has not been proved necessary for the bound. [12-eight](../proofs/12-eight.md) achieves eight in the unrestricted setting. In particular its sign condition cannot just be dropped from the argument. This addresses the plane question on p. 50 with comments on p. 423.

Write $f=f_5+f_4+\cdots$ by degree, with square-free binary quintic $f_5$. Write $P=f_x,Q=f_y$, $H=\nabla^2 f$, and $P_i,Q_i$ for the terms of degree $i$. The following construction uses the ordinary complete intersection residue pairing. I include a derivation to fix its normalization and avoid assumptions on real roots.

## A test on coefficients

Use the following linear functional $\Lambda$ on polynomials of degree at most seven.

* It vanishes in degrees below six. On binary forms of degree six it annihilates all multiples of $P_4,Q_4$ and takes value $16$ on $\det\nabla^2 f_5$.
* For any form of degree seven write it uniquely as $A P_4+B Q_4$ with cubic $A,B$. Use $\Lambda(-A P_3-B Q_3)$ as its value.

Only these two top degrees enter
$$
 B(U,V)=\Lambda(U^T H V)
$$
for two real polynomial vector fields of degrees at most two. Let $K$ be the space of homogeneous quadratic vector fields orthogonal under $B$ to every homogeneous linear vector field. The test is that **$B$ is positive semidefinite on $K$**. The test for an upper bound of seven minima uses negative semidefiniteness instead.

## Derivation

We may perturb just the linear term of $f$ so the sixteen affine complex critical points are distinct and simple. Indeed $P_4,Q_4$ are coprime, so Bézout gives sixteen points counted with multiplicity in every fiber, all affine. A generic translation of the target gives a regular fiber. To see this last assertion directly, the Hessian determinant is not identically zero since $P_4/Q_4$ is nonconstant on the projective line, so the complex critical locus of $(P,Q)$ has dimension at most one. Its image is contained in a proper algebraic subset, which cannot contain a real open ball. Any prescribed finite number of strict local maxima persists in disjoint closed disks by the strict boundary gap and isolation of the perturbed critical points.

Let $Z$ be this simple fiber, taken as the zero fiber after perturbation. For each $z\in Z$ form a matrix of polynomial divided differences for $(P,Q)$ by changing the two coordinates one at a time from $z$ to $x$. Its product with $x-z$ equals $(P(x),Q(x))^T$, and at $x=z$ the matrix is $H(z)$. Its determinant $D_z(x)$ thus vanishes at all other points of $Z$, and $D_z(z)=\det H(z)$. Its homogeneous part of degree six is independent of $z$.

On polynomials of degree at most six, evaluation at $Z$ is surjective by these determinants. Its kernel has dimension $28-16=12$, accounted for exactly by multiples of $P,Q$ by polynomials of degree at most two, independent by coprimality. The analogous evaluation in degree at most five has rank $21-6=15$ since degree-six cancellation between those multiples is impossible. In particular the common degree-six part of $D_z$ is nonzero modulo the degree-six multiples of $P_4,Q_4$, or all sixteen delta functions on $Z$ would be represented in degree at most five. Interpolating $g$ by $\sum_{z\in Z} g(z) D_z(x)/\det H(z)$ and comparing the highest terms modulo those multiples now proves that
$$
 \Lambda(g)=\sum_{z\in Z} g(z)/\det H(z).
$$
Indeed the right side extracts the coefficient along that common degree-six class, and gives $16$ on $\det H$ whose top part is $\det\nabla^2 f_5$. The degree-seven rule follows by subtracting $A P+B Q$, using coprimality and $4+4=8$ dimensions.

Extend $B$ to the real vector space of all vector values on $Z$ compatible with complex conjugation, using this sum. It is nonsingular. With $M$ real maxima and $m$ real minima its positive index is
$$
 16-M+m.
$$
A maximum gives zero positive directions, a minimum two, a saddle one, and a nonreal conjugate pair two since multiplication by $i$ at one member and $-i$ at the other negates the real form on that block.

The six affine vector fields in a basis span a totally isotropic space by degree, orthogonal to $K$. The dimension of $K$ is at least three. Indeed among the four homogeneous linear tests the radial field is redundant since $(\nabla^2 f_5)x=4\nabla f_5$ and $\Lambda$ kills degree-six multiples. Evaluation on vector fields of degree at most two is injective by the kernel calculation. Under the sign test the positive index is therefore at least nine, as projection to a positive subspace along a negative subspace is injective on any nonnegative subspace. In particular $M-m\le7$.

For clarity the ordinary index bound gives $M+m\le8$: the gradient has winding $1-k$ at infinity for $k\ge1$ real leading directions, by counting positive vertical crossings in the rotating frame $(5f_5,\partial_\theta f_5)$ on the circle, and Bézout allows at most sixteen real critical points. Thus eight maxima would force $m=0$, impossible under the test.

## Applications and limitation

If $f_4=0$ then $B$ vanishes on homogeneous quadratics by the two rules. One may apply this after any translation.

For an open example let $f_5=(x^5+y^5)/5$, $f_4=-s(x^3y+xy^3)$ with $s>0$. On sextics $\Lambda$ extracts the coefficient of $x^3y^3$. The linear tests give exactly $K=\{(xu,yv):u,v\text{ linear homogeneous}\}$. For these fields reduction of the terms of degree seven replaces $4x^5 u^2$ by $-4x(f_4)_x u^2$ and similarly in $y$. Thus $B$ has the two blocks
$$
 s\begin{pmatrix}4&-3\\-3&6\end{pmatrix},
 \qquad
 s\begin{pmatrix}6&-3\\-3&4\end{pmatrix}
$$
on the pairs of coefficients of $x$ and $y$ in $(u,v)$ respectively. This is positive definite on $K$. It stays positive definite on the corresponding kernels for all nearby leading pairs by continuity and compactness of the unit sphere, even when the kernel dimension drops. These top terms occur with full reality: start with a sum of two univariate quintics with derivatives $(t^2-1)(t^2-4)$ and add the indicated small quartic term. All sixteen Morse points persist. This example cannot be centered to remove the quartic term since translation adds only pure fourth powers. Changing the sign of $s$ reverses both blocks, explaining why the test alone does not give a universal seven bound.
