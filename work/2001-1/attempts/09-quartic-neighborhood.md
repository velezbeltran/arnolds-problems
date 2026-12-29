# Projective radial fibers and an unrestricted top form · 2026-12-29

[2001-1](../../../catalog/2001/2001-1.json) · **Candidate extension of [07-quartic-neighborhood](07-quartic-neighborhood.md).** Let $A$ be any real binary quartic with $H_A=\det D^2 A$ nonzero and having only simple **real** projective roots (possibly none). There is $\epsilon_A>0$ such that
$$
 f=G+A'+B+C,\qquad
 \|A'-A\|+\|G\|\|B\|+\|G\|^2\|C\|<\epsilon_A
$$
has at most **nine regular compact affine Hessian ovals**. The forms $G,A',B,C$ have degrees five through two respectively, with any fixed coefficient norms. Affine terms are immaterial. In particular there is no hypothesis on the sign or roots of the leading Hessian or even on the roots of $G$. Remaining difficulties include repeated real quartic Hessian roots and simultaneous lower layers of comparable normalized size. The argument below uses the earlier quartic bounds and the [two-scale certificate](07-two-scale.md).

## Audit of the input lemmas

Here are checks of the parts of [07-quartic-neighborhood](07-quartic-neighborhood.md) used unchanged.

* The determinant differential on the degree-three symmetric matrices is onto the binary quintics since a relation of degree two between the coprime cubic partials of $H_A$ must vanish. The traceless infinitesimal congruences have zero determinant differential. If $QU$ is skew, $Q=D^2A$, every irreducible factor of $H_A$ divides its scalar skew entry, since the entries of $\operatorname{adj}Q$ have no common factor. The entry has degree three, so it is zero. This gives the asserted decomposition by dimension. The bounded right inverse on series is a sum over monomials with a uniform bound on the sum of output norms per input monomial. Higher terms do not create any derivative loss because the unknown matrix being composed is polynomial of degree two. If $L$ denotes the derivative and $R$ its right inverse, $RL$ is a bounded projection onto the slice used for inversion. On the half disk the derivative bound follows directly from $\sup_{m\ge1}m2^{1-m}<\infty$. The rescaling needed for lower terms is fixed after taking their limits, before passing to large sequence indices. These observations justify the claimed equivalence even if the limiting quadratic matrix has singular determinant locus.
* For four simple real quartic Hessian directions, the translation complement is valid since $D_x A,D_y A$ give independent pure cubic coefficients in normalized coordinates. The nearby quadratic matrices in the analytic equivalence need not be Hessians. In the conic argument one must avoid common roots of the conic determinant and its restriction at infinity as well as repeated determinant roots and rank-zero matrices. The exclusions hold generically as in [07-quartic](07-quartic.md), since a single Hessian witness suffices for the two nonzero resultants and rank-zero avoidance follows by dimension. Positivity of the biform on pairs of directions in the same closed gap is uniform, including both endpoints, by $\alpha<1$ in that proof. Thus even without symmetry between the two arguments the line factors still separate the positive arcs at infinity. In passing to the limit the reciprocal root ratios become weak inequalities. Their coefficient comparison stays strict because $0<\rho<1$, $\alpha/B_*>\rho$ and $B_*>\alpha$, where $B_*=(1+3a\alpha^2)/2$ in that calculation. If both mixed cubic coefficients vanish, the limiting conic determinant has the quartic Hessian factor and cannot concentrate unless the quadratic also vanishes. The normalization of the lower layers excludes this.
* For the decimic, the order of either resultant is the sum of intersection multiplicities on the smooth bidegree $(2,2)$ curve of null directions of $Q$. At a branch point the local product $g(u)g(-u)$ has order $2\operatorname{ord}_0g$ in $u$, hence order $\operatorname{ord}_0g$ in the base parameter $u^2$. Thus the Bernstein exclusion applies with endpoints and multiplicities. [An independent check](../experiments/09-two-scale.py) uses homogeneous Sylvester determinants and direct projective substitutions on the twelve weight intervals, giving 155 negative definite controls and one zero.

## Setup and compactification

Assume first that $H_A$ is squarefree over $\mathbb C$. The final section supplies the missing cases.

If $G=0$, Harnack after a small generic perturbation of the determinant itself suffices. Otherwise replace $f(X)$ by $\|G\|^4 f(X/\|G\|)$. For a contradicting sequence the normalized quintic forms then tend along a subsequence to some $G\ne0$, and all lower coefficients below degree four tend to zero. We may perturb each potential slightly preserving ten chosen regular ovals to make the real affine curve regular and the leading Hessian simple at its real projective roots. At a fixed affine point avoiding matrix rank zero costs three equations, while a rank-one singular determinant also costs three by freedom of the Hessian and its third derivatives. For the leading term, at $X=(1,0)$ arbitrary Hessian entries can be prescribed. A kernel containing $X$ costs two equations. For another kernel the derivative of the determinant in the transverse direction can be varied by the coefficient of $x^2y^3$ without changing the matrix there. Varying the point in either count still leaves a positive codimension bad set by smooth parameterization in charts. Regularity therefore holds also in the projective chart at infinity.

Apply the translation and inner scale of [07-quartic-neighborhood](07-quartic-neighborhood.md). Write the translated potentials as $G_j+A_j+t_j B_j+t_j^2 C_j$, with $B_j,C_j$ convergent and not both zero in the limit. Put $k=\#\{H_A=0\}$ on the real direction line. Inside the disk of radius $Rt_j$ the regular closed component bounds are $4,3,2$ for $k=0,2,4$, by the input lemmas. There are also $k$ arcs. For a unit direction $X$, write the physical point as $rX$. Use the modified outer matrix
$$
 Q_j(X)+r N_j(X)+\chi(r)\big[(t_j/r)D^2B_j(X)+(t_j/r)^2D^2C_j\big],
 \qquad Q_j=D^2A_j,\quad N_j=D^2G_j ,
$$
where the smooth even cutoff vanishes for $|r|\le c/2$ and equals one for $|r|\ge c$. As before, for fixed small $c$ and large $R$, simplicity gives exactly one direction graph near each marked direction through the collar $Rt_j\le|r|\le c$ and through the modified center. Indeed the angular derivatives of the errors on the original collar are $O(c+1/R)$ uniformly, and those on the modified small disk are $O(c+t_j/c)$ for large $j$. The $k$ marks at $r=0$ record the gluings to the inner arcs.

Compactify each real radial line by $z=1/r$, multiplying the matrix by $z$ in that chart. The resulting matrix there is
$$
 zQ_j+N_j+\chi(1/z)(t_jz^2 D^2B_j+t_j^2z^3D^2C_j).
$$
The transition multiplies the matrix by a scalar, so determinants have consistent signs. Local representatives $X,-X$ correspond to $r,-r$. This is the real projective plane with the origin blown up. The outer zero locus is regular even at infinity and the matrices converge smoothly in these charts to the pencil $Q+rN$ or $zQ+N$, with $Q=D^2A$, $N=D^2G$. Write
$$
 H_A+rL+r^2H_G=\det(Q+rN),\qquad J=L^2-4H_A H_G .
$$
As in the input proof $J$ is a nonzero binary decimic. The irreducibility from the nonsquare discriminant of $v^T Qv$ and the mixed third derivative argument use only $G\ne0$.

## The exceptional fibers

A direction where the entire limiting radial fiber vanishes satisfies $H_A=L=H_G=0$. These are the only directions where perturbing the smooth function on the radial circle need not retain a quadratic root count locally. We change the projection there while preserving the marked real curve up to isotopy.

Use a real analytic coordinate $x$ on directions centered at such a point and analytic unit representatives. After a constant matrix congruence and an optional overall sign, the matrix at $x=0$ is
$$
 M(0,z)=zQ(0)+N(0)=\begin{pmatrix}z+\lambda&0\\0&0\end{pmatrix}.
$$
In fact $Q(0)$ has rank one, $L(0)=0$ forces the other diagonal of $N(0)$ to vanish, and $H_G(0)=0$ then forces the mixed entry to vanish. Also
$$
 \partial_x M_{22}(0,z)=a z+b,\qquad a\ne0
$$
by simplicity of $H_A$.

Choose $D>1+\max(|\lambda|,|b/a|)$ large enough that the chart $|z|\ge D$ is in a collar where the direction derivative of the limiting determinant in the $r$ chart is nonzero near this direction. We can do this for all exceptional directions before choosing $c$ and then impose $3Dc<1$. On $|z|\le3D$ the displayed perturbed $z$ matrix $M_j$ is polynomial in $z$ with analytic coefficient germs in $x$.

**Local reduction.** For $|x|$ small, on $|z|\le 2D$ there is an identity
$$
 (I+U)^t M_j(x+\psi,z)(I+U)
             = zQ(x)+N(x)+C(x),
$$
where $U$ has only its first row possibly nonzero, $\psi$ is scalar, and $C$ is a symmetric matrix independent of $z$. All corrections tend smoothly to zero. To prove this use the Banach algebra of series $\sum f_i z^i$ with norm $\sum |f_i|(3D)^i$. View $x$ and the finitely many potential coefficients in $M_j$ as parameters. Power series substitution in $x+\psi$ is analytic on a sufficiently small norm ball by absolute convergence. At $x=0$, limiting coefficients and zero corrections, the derivative of the difference with respect to $(\psi,U,C)$ is an isomorphism. Its $22$ entry is $(az+b)\psi-C_{22}$. Divide the target by $az+b$ with constant remainder. After subtracting the known terms from $\partial_x M\,\psi$, the other two entries are $2(z+\lambda)U_{11}-C_{11}$ and $(z+\lambda)U_{12}-C_{12}$. Divide again with constant remainder. Division by $z-u$ after removing the value at $u$ is bounded by $1/(3D-|u|)$ by the geometric sum for each monomial, and all remainders are bounded evaluations. The implicit function theorem now gives the identity. At limiting coefficients the zero solution holds for every nearby $x$, so convergence holds with all parameter derivatives on smaller compact intervals and all $z$ derivatives on $|z|\le2D$.

**Patching.** On a small direction interval extend the near-identity shift and congruence by smooth cutoffs supported there and in $|z|<2D$, equal to the obtained ones on a smaller interval and $|z|\le 3D/2$. This direction shift at fixed $z$ is a diffeomorphism by uniform $C^1$ smallness. Both changes preserve the marked curve since they are identity near $r=0$. Within the smaller interval the resulting matrix agrees with the new pencil for $|z|\le3D/2$. Interpolate it to that pencil for $|z|\ge D$, using a cutoff in $z$ that is one for $|z|\ge 3D/2$, and an additional cutoff in $x$ supported in the smaller interval and one in a still smaller interval around zero. Use $Q+r(N+C)$ at $r=0$. All actual changes in this interpolation occur where the determinant has direction derivative bounded away from zero in the $r$ chart, and are smoothly small. The curve and its marks therefore move by isotopy. Explicitly a time-dependent direction vector field obtained by dividing minus the time derivative by the direction derivative near moving zeros transports them at fixed $r$ and is tangent to $r=0$. Undo the optional constant sign and congruence in describing this local replacement. The resulting matrices converge smoothly to the original pencil and are genuine pencils on whole fibers near each exceptional direction.

In that last interval perturb $C(x)$ further by arbitrarily small smooth bumps constant near zero so the determinant pencil is no longer identically zero there. Only $x=0$ can give such a fiber, since $H_A$ has only that root locally. Choose the perturbation sufficiently small at fixed $j$ to preserve the regular marked curve by compactness and transversality, and tending to zero in every fixed derivative as $j$ increases. Elsewhere whole vanishing fibers are already excluded by compactness away from the exceptional directions. Use disjoint intervals for different exceptions.

## Fold count and concentration

Near each exceptional direction the final quadratic determinant has nonvanishing coefficient vector at every point, so each fiber has zero or two simple real roots, or one double root. At a double root regularity gives a simple zero of the discriminant, by completing the square in a chart avoiding an endpoint root. The local discriminants tend smoothly to $J$ up to a positive unit. Away from these neighborhoods the same alternative follows by compactness. At a simple limiting root use the implicit function theorem. At a limiting double root take a fixed projective fiber chart with this root finite and nonzero quadratic leading coefficient nearby. In a small interval about the root the second radial derivative of the determinant is bounded away from zero. Solve for the unique critical point and multiply the critical value by minus four times the limiting quadratic leading coefficient. This smooth local discriminant tends with all derivatives to the limiting discriminant in this chart, a positive unit times $J$. Use a linear homogeneous fiber change and the corresponding linear rescaling of the matrix representative so the limit really is quadratic. No zeros occur outside this interval in nearby fibers. A vanishing local discriminant is simple by regularity and is exactly a fold.

By repeated Rolle near each real zero of $J$ of multiplicity $m$, at most $m$ folds can occur nearby for large $j$, since the $m$-th derivative of the local discriminant is nonzero there. Elsewhere there are none. Thus there are at most ten folds. With folds each two-sheet interval contributes one circle, without folds there are at most two circles.

The final matrix at $r=0$ has determinant smoothly close to $H_A$ with exactly $k$ simple zeros. Every direction where this determinant is positive has a nonempty real radial zero set. Indeed the matrix is definite at the mark section there. On one traversal of the projective radial circle a continuous choice of representative comes back with reversed sign, by the transition factor $z$ between the two charts. A definite matrix cannot change to its negative through invertible symmetric matrices. This reasoning survives all the local replacements above because they preserve that transition. Consequently none of these open positive intervals contains a fold, which would leave nearby empty fibers.

For $k=4$, five outer circles with all marks on one would require ten folds. Both positive intervals of the mark section must belong to the same closed two-sheet interval, since their endpoints are marked and distinct closed two-sheet intervals are disjoint. All ten folds would then lie in one closed negative interval of that section. Passing to a subsequence and using the same multiplicity bounds, all ten roots of $J$ would lie in one closed negative interval of $H_A$. This is excluded by the two-resultant argument checked above. Thus for $k=0,2,4$ there are at most $5,4,3$ unmarked outer circles respectively.

Glue the cut circles to the $k$ inner arcs. Each new circle uses at least one such arc, and removing points at infinity cannot create compact affine ovals. Adding the inner bounds gives $5+4=4+3+2=3+2+4=9$. This proves the proposed extension.

**Review status.** The new ingredient requiring independent review is the exceptional-fiber reduction and its compatibility with the marked gluing. In particular the smallness in that reduction is for each fixed large disk in the reciprocal radius. It gives no quantitative radius for the coefficient neighborhood.

## Removing complex squarefreeness

If $H_A$ has only simple real zeros but is not squarefree over $\mathbb C$, its four roots are a conjugate double pair. By a real linear change put them at the isotropic directions, so $H_A$ is proportional to $z^2w^2$ in complex coordinates $z=x+iy$, $w=x-iy$. Write $A=az^4+4bz^3w+6cz^2w^2+4\bar b zw^3+\bar a w^4$ with $c$ real. The Hessian conditions give
$$
 ac=b^2,\qquad a\bar b=bc,\qquad |a|^2+2|b|^2-3c^2\ne0.
$$
If $b\ne0$ the first two imply $|b|^2=c^2=|a|^2$, impossible. Thus $b=0$, $ac=0$. Up to rotation and overall scaling the only possibilities are $A=|z|^4$ and $A=\operatorname{Re}z^4$.

**Outer count.** The proof above applies with $k=0$ and no exceptional fibers once $J\not\equiv0$ is verified. For $|z|^4$, the directional biform $U(X,v)=v^t D^2 A(X)v$ is definite in $v$ for every nonzero real $X$. A vanishing resultant forces $v^t D^2 G(X)v$ to vanish at both conjugate roots for each such $X$, hence to be proportional. The entries of $D^2 A$ have no common factor. The proportionality factor is therefore linear and the mixed derivative contradiction applies unchanged.

For $\operatorname{Re}z^4$ identify both $X$ and $v$ with complex numbers. Then $U=12\operatorname{Re}((Xv)^2)$. Its two null directions are $v=T_\pm X=e^{\pm i\pi/4}\overline X$. A vanishing resultant would give $D^2G(X)[TX,TX]=0$ identically for one of the two reflections, since the product of the two polynomial evaluations vanishes. In eigenvector coordinates $T=\operatorname{diag}(1,-1)$, this operator acts on $x^i y^{5-i}$ by $(2i-5)^2-5$, never zero. Thus again $G=0$ would follow.

**Inner count.** The analytic reduction near the quartic is no longer needed. In the normalized inner potential $t_jG_j+A_j+B_j+C_j$ take the translation complement for $B_j$ to be the harmonic cubics for $|z|^4$, and $|z|^2$ times real linear forms for $\operatorname{Re}z^4$. These are complements by direct differentiation. Write $B,C$ for the limits, not both zero. For a unit real direction $v$ the limiting directional equation in the inner plane is
$$
 D_v^2(A+B+C)(X)=X^t Q(v)X+2L(v)^t X+P(v),
 \quad Q(v)=D^2A(v),\quad P(v)=D_v^2 C .
$$
Here $L$ is defined by $2L(v)^t X=D_v^2 B(X)$. The critical value of this quadratic is $R(v)/\det Q(v)$ with binary sextic
$$
 R=(\det Q)P-L^t\operatorname{adj}(Q)L .
$$
This sextic is nonzero. Indeed at either complex isotropic direction $v$ the matrix $Q(v)$ has rank one. For $|z|^4$ its kernel is generated by $v$, by $Q(v)=4(v^t v)I+8vv^t$. For $\operatorname{Re} z^4$ the kernel is the other isotropic direction $v'$ by the diagonal expression $(z^4+w^4)/2$ for the quartic in $z,w$. Thus $R\equiv0$ would force $D_v^2 B(v)=0$ at both isotropic directions in the first case and $D_v^2 B(v')=0$ at both in the second. In the first case these evaluations detect the two pure coefficients of $B$ in $z,w$, which are its only coefficients by the chosen complement. In the second they detect the two mixed coefficients, again the only ones. Thus $B=0$ and then $P=0$, impossible.

To apply this critical value bound, choose the fixed inner radius large enough also to contain all limiting critical points strictly inside, uniformly in $v$. Multiply $t_jD^2 G_j$ by a smooth spatial cutoff equal to one on that disk and zero outside twice that radius. This symmetric matrix modification creates no zeros of the determinant in the intervening annulus, since $H_A$ is uniformly nonzero on the unit circle and dominates the lower layers for large radius. It gives a smooth matrix in homogeneous quadratic charts on the projective plane, since the matrix is polynomial quadratic near infinity. There are no real determinant zeros there either. All directional equations have exactly one affine critical point depending smoothly on $v$ for large $j$. Indeed $Q(v)$ is uniformly invertible, so the Hessian of each directional function is uniformly close in the whole plane to its invertible constant limit $2Q(v)$. The integrated gradient difference bound gives injectivity, and the implicit function theorem gives existence and smooth dependence. Their critical values converge with all direction derivatives to $R/\det Q$. At infinity the directional equation is regular at its real zeros by nondegeneracy of its binary quadratic part.

Use the incidence surface $Y$ of the modified matrix as in [07-quartic](07-quartic.md). The real determinant is regular by construction, so rank zero is excluded, the directional derivative at a critical zero does not vanish, and $Y$ is smooth. Indeed a vanishing directional derivative at a directional zero would mean a kernel direction of a rank-one matrix, and the spatial derivative there is nonzero by regularity of the determinant. The projection to directions has at most six Morse critical points, by repeated Rolle applied to the critical values, and $\chi(Y)$ equals twice the Euler characteristic of the closed nonpositive region. The projection onto this region is surjective.

* For $\operatorname{Re} z^4$, all critical points are saddles. There is no nesting, since a disk bounded by a curve in a definite region must be definite throughout. Otherwise a fixed signed directional equation positive on the boundary would have a nonpositive interior minimum, impossible for an everywhere indefinite second derivative. The exterior is negative, so $m$ inner ovals give $2(1-m)=\chi(Y)\ge-6$. This gives $m\le4$.
* For $|z|^4$, all critical points are extrema and the exterior is positive. Each directional equation is strictly convex and tends to positive infinity, so its zero set is empty, a point or one circle according to the sign of the minimum. If the critical values have $2l>0$ zeros, $Y$ has $l$ connected components, one over each closed interval of nonpositive minima, since all fibers there are connected and the projection is closed. Thus the nonpositive determinant region has at most $l$ components and Euler characteristic $l$ by the Morse count. It consists of $l$ planar disks, so $m=l\le3$. If the minima never vanish then either $Y$ is empty or it is connected with Euler characteristic zero. In the latter case the nonpositive region is a connected compact planar surface of Euler characteristic zero, hence an annulus with two boundary circles.

The unchanged outer maximum of five thus yields nine for $\operatorname{Re} z^4$ and **eight** for $|z|^4$. This completes the extension to the stated real-root hypothesis. The last section is a further candidate argument awaiting separate review.
