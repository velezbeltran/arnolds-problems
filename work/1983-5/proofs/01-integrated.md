# [1983-5](../../../catalog/1983/1983-5.json) · Integrated adversarial check

**29 December 2026 UTC. Candidate-proof review by slot 01.** I read [the manuscript](../paper.tex) at SHA-256 prefix `4c7acbfd9cd6dbf7` before consulting the companion proofs. I checked the [explicit quintic](00-eight.md) at `20ab5acdf071` and [its certificate](../experiments/00-eight.py) at `0c70d1c93506`. I found no outstanding mathematical defect under the strict local maximum convention. The English scan and locations file give pp. 50, 423 on scans 65, 437. The comment points to literature and does not state an exact count. This review does not establish historical priority or settle general odd degrees from seven onward or exact higher-dimensional maxima.

## Plane argument

* The gcd can be made real since conjugation preserves the complex gcd up to units. A generic directional derivative shares no component with the reduced common curve in characteristic zero. For $s\le r$ the common-factor shortfall from $m^2$ is at least $r(2m-2r+1)>0$. In the circle calculation increasing zeros cross the positive vertical ray negatively, yielding degree $1-k$. The ball perturbation does not require preserving a degenerate Hessian.
* For the scale lemma I obtain the same radial sign $(-1)^{d-1}$. The second radial derivative has sign opposite the value, and the reduced second derivative is the stated Schur complement. The binary Jacobian has degree $2d-3$, so the distinct angular points suffice for simplicity. The signed radius prevents double counting.
* At even $d$ and $k>0$ there are $d-2+h$ new maxima and $h$ saddles in the chosen negative interval. The other $k-1$ intervals give saddles, including the cyclic gap. At $k=0$ the increments are $d/2+d-2$ maxima and $d/2-1$ saddles. These increments give $E(d,k)$ from the split predecessor. Degree two works directly.
* For the odd step the large comparison has exponent $8-3d<0$ even for $d=3$. The fixed-value samples precede each high sample for sufficiently small epsilon. Each short gap supplies a stationary point, a plane minimum precisely for the nonsplit pair. The count leaves no unexamined requirement through infinity.

## Quintics

Rational substitution gave the inner table's successive sign columns for $(p',q',N)$ as
`-++ ++- --- --+ --- --+ --- --+`.
The branch roots are simple by degree eight even if two branches share an abscissa. The four outer substitutions give both equations zero and integer-part pairs
$(1960,1318262),(0,58),(56,34),(189,215)$.
A positive determinant rules out a zero first diagonal in the second row. The inner $x^3y$ term has weight fourteen and the outer $x^2y^2$ has weight sixteen, leaving exactly the common face at weight fifteen.

In the seven-maxima construction $\lambda<4$ makes the leading coefficient on the negative-infinity $U$ branch negative, so the branch value there is positive. At $-1/\delta$ the quartic dominates the added term by order $\delta^{-1/2}$. The two additional crossings yield saddles. After substitution the $x^6$ coefficient is $-b^3/3+b+\lambda/6=0$. Both nonzero axis roots in the outer model have negative transverse Hessian and opposite axial signs. Off axis there are two simple roots of the bracket giving opposite types twice, hence three maxima and three saddles altogether outside. The quartic factor in the leading form has one negative and one positive simple root as a quadratic in $x^2/y^2$, proving $k=3$. The split $k=5$ case follows from the odd step.

For the reflection argument I recovered the sign rows `-+--+--+-`, `+--+-+-+`, `+--+-++-+` and axis maxima counts $2,2,1$. Every changing open gap avoids zero and the roots of $a$, with $a/y>0$. For $k=5$ absence of minima forces the alternating axis signs and thus a fourth root of the cubic. Symmetric perturbation protects the chosen balls.

### Separate exact check

I ran `python3 work/1983-5/experiments/00-eight.py` with assertions enabled. All common-denominator entries match, and $a=\kappa 10^{-24}, b=\kappa^2 10^{-40}$ corresponds to manuscript parameter $\kappa 10^{-8}$. The entrywise change bounds correctly bound both row sums. The boxes are compared in physical coordinates.

I independently tested the centers by rational Taylor coefficients rather than the supplied monomial-variation estimator. With $H$ the center Hessian, expand $H^{-1}\nabla g(z+h)=\sum c_{ij}h_1^i h_2^j$ by binomial shifts. The linear terms give the identity. For each component separately, the sum
$$
 |c_{00}|/\rho+\sum_{i+j\ge2}(i+j)|c_{ij}|\rho^{i+j-1}
$$
bounds the normalized displacement at the center plus the derivative row norm of the fixed-Hessian iteration on the square. The largest of the 32 bounds was approximately $4.712\cdot10^{-7}$ and the rational comparison with $10^{-6}$ passes. The center inertia tests gave `MSMSMSMSMMMMSSSS`, M for maximum and S for saddle. Thus the sixteen simple points force saturation by Bézout.

## Higher dimensions

The homotopy field for the negative sublevel is bounded at infinity because its numerator loses one degree. The cutoff excludes the singular compact part. The descending unit-speed field on critical-free strips is bounded by the growth estimate and compactness on the part in a ball. This permits the Morse attachment proof and the finite-time retraction above the last level. Ordinary field homology allows an empty initial set and counts a new component for each minimum. Thus $2M\le C+1-b(U)$.

For the three-dimensional construction I checked the limits in their prescribed order.

1. Subtracting plane equations gives the claimed line slopes and triple abscissas. Distinct powers of two have distinct unordered pair sums. The zeros of $\delta_{ij}$ are off triples. The choice $P_x(x_0,c)\ne0$ protects those neighborhoods, and the axis conditions protect the other selected pair-line locations.
2. The two normal derivatives along a pair line are opposite by independence of $P$ from $z$, and they are nonzero at the selected points. With negative $\delta_{ij}$ these give two real branches of opposite transverse types. At the simple zeros of $\delta_{ij}$ the moving-center subtraction leaves a graph with unique quadratic term $UV/C_x$, giving a saddle.
3. Interpolation yields the stated $g_i$ and $\delta_{ij}=D_iD_j$ at the triple. The normalized constant correction is positive. For $(1,0,0)$ the multiplier is $-1$, giving the saddle form $2\,dY\,dZ$. On the diagonal $r/(r^2-1)$ is negative at exactly the first two roots. The two diagonal off-surface critical points have nonsingular Hessians and nonzero values.
4. The bounded-chamber proof only uses the pointed recession cone after the old normals span. For $m=2$ the answer is zero directly. The degree-$m$ reduced line polynomial has $m$ distinct real roots, so all derivative roots are simple away from that divisor. The off-surface count simplifies to $(m-1)^3$.
5. For odd degree the divided leading form at a near-double root has the positive correction indicated. Every other pair correction contains a vanishing factor. The $z$ derivative has simple roots even at an original double root by Rolle and degree. The two new coincidences per pair exhaust the discriminant. Each ordered derivative sheet meets a coincidence over the small projective interval by the reversed endpoint orders. Strict comparisons force angular stationarity without angular simplicity. The graph continuations only use compact intervals and the two invertible eliminated equations.
6. On the last chart a residual $x,y$ term of degree $j<d$ has factor $\eta^{(d-1)(d-j)}$ and disappears. The shift of $P$ ensures all radial solutions are nonzero. Final generic perturbation follows the choice of all scales, preserving disjoint Morse neighborhoods and strict angular comparisons. Both parity counts simplify to $(d-1)^3$, also checked by integer arithmetic for degrees 4 to 99. The leading maxima coefficient is $1/4+1/16+1/24=17/48$.

The final historical section explicitly leaves some antecedents unverified. Suggested editorial clarification only: name the two maximum functions in the abstract's quintic sentence, since the preceding general lower and upper bounds themselves differ in degree five.
