# [1983-5](../../../catalog/1983/1983-5.json) · Thirteen maxima of a quartic in three variables

**29 December 2026. Candidate lower bound.** There is a quartic in three variables with 27 distinct real Morse points, of which 13 are maxima. The [upper bound](15-higher.md) is 14. The construction uses two reflections and can be checked only with univariate polynomials.

Write
$$
 U=u^2-\delta,\qquad S=(u-1)^2/2-1/8,\qquad D=U-S,
 \qquad T'=-(u-3)(u-4)(u-5).
$$
Take $\delta=1/100$, then $\tau>0$ sufficiently small, then $\eta>0$ sufficiently small. Put
$$
 F=-(z^2+v^2-U)^2-\tau(v^2-S)^2+\eta T(u).
$$
Its leading form is negative definite. The quadratics $S,D$ have positive leading coefficients, with two distinct roots each. Those of $S$ are $1/2,3/2$. Both roots of $D=u^2/2+u-3/8-\delta$ are below $3$, one negative and the other strictly between $1/10$ and $1/2$. At $3,4,5$ both $S,D$ are positive.

For each active coordinate ($v$ or $z$ nonzero), use its square as a local variable. The resulting active quadratic block is negative definite. Eliminate it by its linear stationary equation. The unused coordinates enter evenly and at zero give independent Hessian entries. These observations also show that every simple stationary point of the reduced polynomial with the stated strict transverse signs gives Morse points.

* Both active. Stationarity requires $v^2=S$, $z^2=D$ and $T'=0$. This gives twelve points, eight maxima.
* Only $z$ active. Then $z^2=U$, and the reduced polynomial is $-\tau S^2+\eta T$. Its three simple stationary points approach the two roots and the vertex of $S$, where $U>0$ in all three cases. They are two maxima and one minimum, respectively. The unused $v$ Hessian entry is $4\tau S$. At the perturbed roots $2\tau SS'=\eta T'$ with $T'>0$. Thus $S$ is negative near the smaller root and positive near the larger. At the vertex $S$ stays negative. This gives six points including two maxima.
* Only $v$ active. Then $v^2=(U+\tau S)/(1+\tau)$ and the reduced polynomial is $-\tau D^2/(1+\tau)+\eta T$. Its three simple stationary points approach the two roots and the vertex of $D$. At the roots $U=S>0$ and at the vertex $u=-1$ both $U,S$ are positive, so $v^2>0$. The unused $z$ Hessian entry is $4\tau D/(1+\tau)$. The same sign test gives another six points including two maxima.
* Both zero. Now the reduced polynomial is $-U^2-\tau S^2+\eta T$. Its three simple stationary points approach $-1/10,0,1/10$ as the parameters go to zero in the indicated order. The middle one is a minimum on the line and both transverse entries $4U,4(U+\tau S)$ are strictly negative there. Near $\pm1/10$ there are line maxima. Use
$$
 4U=(\eta T'-2\tau SS')/u,\qquad
 4(U+\tau S)=(\eta T'+2\tau S(2u-S'))/u.
$$
Both numerators are positive near either endpoint since $S>0$, $S'<0$, $2u-S'=u+1>0$ there. Thus only the negative point gives a maximum.

These four cases exhaust also the complex affine critical points by the cubic degree of the four stationary equations and the explicit square solutions. The Morse indices $3,2,1,0$ have counts $13,13,1,0$. Strictness also permits rational parameters. There is no claim of a universal upper bound of thirteen in this argument.

## Sharp within the class with two independent commuting reflections

In affine coordinates assume invariance under $v\mapsto -v$ and $z\mapsto -z$ separately. Thirteen is the **sharp** bound for this class, even counting arbitrary strict maxima without a reality condition.

First a univariate fact. Suppose $g$ is a quartic with negative leading term, three simple real stationary points, and $Q$ a polynomial of degree at most two positive at all three. For $a>0$ the function $h=g-aQ^2$ has at most one maximum where $Q<0$. Indeed if the negative region is bounded then it is one interval avoiding all three points. At the ends $h'=g'$ has the same strict sign. Thus a cubic derivative has at most two sign changes inside, hence at most one downward change. For an unbounded component, it lies outside the span of the stationary points. On the left $Q'>0$ there so $h'>0$, and on the right $Q'<0$ so $h'<0$. Empty negative regions are harmless.

Suppose fourteen strict maxima occur. Perturb within the symmetry to a generic quartic, retaining at least fourteen maxima by disjoint boundary gaps. Smoothness of the complex leading form and simplicity of all complex affine critical points hold generically since a sum of univariate quartics with three Morse points has these properties. By the component bound all 27 points are then real, with only indices 2 and 3, and the leading form must be negative definite. For this application equality still implies these properties even if critical values coincide, by arbitrarily small unrestricted generic perturbation preserving the leading form and all Morse points. After positive rescalings write
$$
 F=P(u)+2A(u)v^2+2B(u)z^2-v^4-2cv^2z^2-z^4
$$
with $A,B$ of degree at most two and $c\ne\pm1$ by genericity. In the same four groups as above, the four cubic equations have simple real roots, with the assigned squares strictly positive, by exhaustion. To see this without assuming nonsingularity of the reductions, solve the active equations linearly in the squares. Each reduced derivative has degree at most three and cannot vanish identically generically. The four contributions are at most $12,6,6,3$, forcing equality throughout. The exceptional coincidences and identical vanishings are avoided by the same separated example or by perturbing $P$.

If $|c|>1$ the doubly active block is indefinite and the other groups give at most $4+4+2=10$ maxima. Otherwise put
$$
 V=\frac{A-cB}{1-c^2},\quad Z=\frac{B-cA}{1-c^2},
 \quad g=P+A^2+\frac{(B-cA)^2}{1-c^2}.
$$
At the doubly active points $v^2=V,z^2=Z$ and the reduced quartic is $g$. If its leading term is positive this group gives at most four maxima, requiring both singly active groups to give four each and the axis to give two. This last combination is impossible. Indeed $h=P+A^2$ would have two maxima and hence negative leading term, with $A>0$ at its three simple stationary points. Both axis maxima require $A<0$, contradicting the univariate fact applied to $P=h-A^2$.

Finally suppose $g$ has negative leading term. Both $V,Z$ are positive at all three stationary points. In the $v$-only group the reduced quartic $h=g-(1-c^2)Z^2$ has negative leading term and the unused Hessian entry is $4(1-c^2)Z$. Thus the univariate fact allows at most one reduced maximum with negative unused entry, giving at most two maxima. Interchanging $v,z$ gives the same bound. Also $A>0$ at the three stationary points of $h$, so the same fact applied to $P=h-A^2$ allows at most one axis maximum. This totals at most $8+2+2+1=13$, a contradiction.
