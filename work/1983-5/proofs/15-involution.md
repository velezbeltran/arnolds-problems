# [1983-5](../../../catalog/1983/1983-5.json) · Involutions and the quartic maximum

**Candidate obstruction.** If a quartic in four variables is invariant under an affine involution with fixed set of dimension at most two, it has at most **40** strict local maxima. This also applies to a group containing such an involution. It leaves a single hyperplane reflection, and arbitrary quartics, undecided. The method uses a different real locus of the complexified quartic and Morse topology at infinity. For central symmetry compare [11-antipodal](11-antipodal.md).

An affine involution has a fixed point by midpoint averaging and can be written in suitable affine coordinates as $(u,v)\mapsto(u,-v)$ with dimensions k and $r=4-k$. Suppose a quartic F with this symmetry has 41 strict maxima. Tiny generic perturbations within that symmetry retain one maximum in each of 41 disjoint closed balls with strict boundary gaps. We can take the complex leading forms smooth projectively and all affine critical points simple, both on the whole space and on the fixed subspace when it has positive dimension. These are open algebraic conditions witnessed by a sum of separated quartics with simple critical points.

By the [component bound](15-higher.md), equality forces the leading form strictly negative away from zero and all 81 critical points real with F indices 4 and 3 only. The latter follows since each maximum creates a component in the sublevel filtration of $-F$, all other 40 points being needed to join components. Equal critical values do not affect this argument: use small disjoint constant shifts near each point, with cutoffs in compact regular collars. Equivalently perturb without the symmetry after fixing the simple points and their signatures. The same real full count holds on the fixed subspace, as its critical points are critical points of F by symmetry. The Hessian splits into the two coordinate blocks there.

## Change of real locus

Consider the real polynomial $G(u,w)=F(u,iw)$. Its real critical points occur only on $w=0$, since all complex critical points of F are real. The u Hessian is unchanged there, but the transverse Hessian reverses sign. The leading form is smooth projectively over the complex numbers by the invertible complex linear change. The filtration for $-G$ therefore starts with the homotopy type
$$
 U=\{(u,w)\in S^3:G_4(u,w)>0\}
$$
and ends contractible, with one cell of the corresponding index per critical point, by the bounded-gradient-flow argument in the component bound. The leading form is strictly negative at all pure u and all pure w directions.

If $r\ge3$ all indices of $-G$ are at least $r-1\ge2$. Thus U must be nonempty and connected. For $k=0$ it is empty. For $k=1$ any nonempty U has points with either sign of u by antipodal symmetry but cannot meet $u=0$. This rules out these cases, with the same argument valid for fixed-set dimensions zero and one in every dimension at least four.

## A fixed plane

Now $k=r=2$. The fixed restriction has five maxima and four saddles, by its nine real Morse points of indices 2 or 1 and negative leading form. Write l for the number of those five maxima with one positive transverse eigenvalue for F. The remaining $5-l$ are fixed ambient maxima, and the nonfixed maxima come in pairs, so l is even. At each fixed saddle both transverse eigenvalues for F are negative. Thus $-G$ has indices 1, 2, 3 with counts $l,5-l,4$ respectively. Consequently
$$
 \chi(U)=2l,\qquad b_0(U)\le 1+l.
$$
The latter holds because only the l one-cells can merge components.

Write $u=|u|a,w=|w|b$ with $a,b\in S^1$ and $t=|u|^2/|w|^2$. In these coordinates $G_4/|w|^4$ is a quadratic in t with strictly negative leading coefficient and constant term. For each angular pair with a nonempty positivity interval in $t>0$, the vertex lies in that interval and depends continuously on the pair. By straight-line contraction in t, U retracts to the corresponding open subset $\Gamma$ of the two-torus. This subset is invariant under either angular antipodal map separately, since the leading form has even degree in each coordinate block. If $\Gamma$ is the entire torus, $\chi(U)=0$. Otherwise each component is a noncompact surface with zero ordinary second homology. Thus $\chi(U)\le b_0(U)$ in either case. The two inequalities give $l\le1$, hence $l=0$.

It remains to exploit the transverse signs. Every critical point of $-G$ now has negative definite transverse Hessian. On the open set $w\ne0$, follow the descending gradient of $-G$ with speed normalized to decrease its value by one per unit time. It reaches every prescribed lower level. Indeed, away from bounded sets its speed is bounded by the leading gradient estimate. With the ordinary unnormalized field $\nabla G$, the plane $w=0$ is invariant. Thus in ordinary time a nonfixed trajectory cannot reach that plane in finite time by uniqueness. Nor can it converge to any critical point in infinite time, since near each critical point
$$
 \frac{d}{dt}|w|^2=2w\cdot G_w(u,w)\ge c |w|^2
$$
for some $c>0$, by $G_w(u,0)=0$ and transverse positive definiteness for G. For detail, the only remaining obstruction to reaching a lower level would be a bounded trajectory staying forever above it in the $-G$ filtration. Its limit set is a nonempty connected compact set of critical points by strict descent and continuity of the local flow, hence a single critical point, already excluded. Boundedness follows since the total traversed value range is bounded and speed per unit change of value is bounded outside a fixed ball.

Take the lower level sufficiently negative that the whole initial sublevel misses the fixed plane, possible by coercivity of $-G$ on that plane. Following the normalized flow down to it, fixing points already inside, is a deformation retraction of $\{w\ne0\}$ onto the sublevel. Thus $\Gamma\simeq U\simeq S^1$. But a connected such $\Gamma$ has closed loops with winding vectors congruent to $(1,0)$ and $(0,1)$ modulo two. For the first, take a path to the antipode in the first circle alone, then follow its translate by that half-turn. The other is obtained by swapping coordinates. These independent winding parities contradict cyclic first homology. This excludes the fixed plane and completes the obstruction.
