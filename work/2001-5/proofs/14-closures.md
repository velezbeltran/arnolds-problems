# [2001-5](../../../catalog/2001/2001-5.json) · Homotopy of closures and their common boundaries

**Candidate consequence, 29 December 2026 UTC.** Use top frequency $N=n+1\ge2$, discriminant of degenerate real critical points, and allow equal critical values. I use the angular-and-depth model and local adjacency theorem in [the draft](../paper.tex), SHA-256 `43d5b8ce872eb794ac8d5c06173672b2fbd717b980e7df6fc5e31fb628642d12`. For the multiplicities alone the [angular isotopy](../attempts/14-isotopy.md) is another route to the model. The following homotopy argument is independent of interpolation and uses no external topological theorem beyond elementary subdivision and coning. It addresses the finite coefficient space. No claim is made about compactly supported homology or ambient equivalence to a sphere.

* If $1\le m<N$, the closure and the boundary of $G_{2m}$ both have homotopy type $S^{2m-1}$. The boundary inclusion into the closure is a homotopy equivalence.
* For any set $I$ of at least two indices, the intersection of the closures indexed by $I$ is also their boundary intersection and has homotopy type $S^{2\min I-1}$.
* The full discriminant strongly deformation retracts to the boundary of the maximal polytope, a sphere $S^{2N-3}$. The maximal closure itself is the closed product of two simplices, hence contractible.

## Depth collapse

At an angular cluster of size $b$ with $p$ positive-depth pairs its real multiplicity is $b-2p$. Write $2o$ for the number of odd real multiplicities and $2s$ for the real root count with multiplicity. Multiplying every depth by $1-t$ for $0\le t\le1$ is continuous on the glued model, fixes the depth-zero part and preserves $o$ while $s$ cannot decrease. The adjacency criterion is $o\le m\le s$. Therefore every closure is preserved, as are all intersections. A multiple real root persists, so the discriminant and the boundaries are preserved. At depth zero $s=N$.

With all depths zero write $y_i$ for the successive angular gaps divided by $\pi$. They lie in the product of two closed simplices on the odd and even slots, each coordinate sum being one. In cyclic order the distance from one active slot ($y_i>0$) to the next is the multiplicity of the intervening cluster. Thus $2o$ equals the number of switches of parity along the cyclic active list. Let $K_{N,m}$ denote the subcomplex of faces with at most $2m$ switches. It is a subcomplex because deleting a slot cannot increase this number. For $m<N$ all these faces have some collision, so both closure and boundary retract onto $K_{N,m}$. For distinct chamber indices a common closure point cannot belong to any open chamber. The intersection retracts onto $K_{N,\min I}$. On the entire discriminant the depth-zero target is exactly the union of proper faces, since a collision is a zero gap. This is $K_{N,N-1}$.

## Separating the two parities

Fix $m<N$. The following nodes are auxiliary and equally spaced, independent of the critical angles:
$$
 t_i=\pi i/N,\quad 1\le i\le2N.
$$
An active list meeting both parities admits a real trigonometric polynomial of degree at most $m$ strictly positive on its odd nodes and strictly negative on its even nodes exactly when there are at most $2m$ switches. Necessity follows by counting roots between specified opposite signs, including the last-to-first arc. Conversely place one simple root in each switching arc and multiply the corresponding half-angle sine factors with the appropriate overall sign. The number of factors is even, and the resulting polynomial has the desired signs and degree.

Let $U$ be all real trigonometric polynomials of degree at most $m$ strictly positive at some odd node and strictly negative at some even node. Write
$$
 p(t)=a+u\cdot(\cos t,\sin t,\ldots,\cos mt,\sin mt)=a+q_u(t).
$$
For $u\ne0$ the allowed offsets form the open interval
$$
 -\max_{i\text{ odd}}q_u(t_i)<a<-\min_{i\text{ even}}q_u(t_i).
$$
Both parity lists have mean zero by summing roots of unity, since $m<N$. Equality of these bounds would imply $q_u$ vanishes at all $2N$ nodes, impossible for $u\ne0$. For $u=0$ there is no allowed offset. The bounds vary continuously, so the midpoint section gives $U\simeq\mathbb R^{2m}\setminus\{0\}\simeq S^{2m-1}$.

## Explicit equivalence with the face complex

Define $g:U\to K_{N,m}$ by taking positive parts of $p(t_i)$ at odd indices and positive parts of $-p(t_i)$ at even indices. Normalize each family to sum one. The support passes the separator test by construction. For every face $F$ of $K_{N,m}$ choose a separator $p_F$ for its active list. In the barycentric subdivision define $h$ by mapping each face barycenter to $p_F$ and extending linearly on flags. On the simplex of a flag $F_0\subset\cdots\subset F_l$, every participating separator has the correct strict signs on $F_0$, so $h$ takes values in $U$.

On $U$ the segment from $p$ to $h g(p)$ stays in $U$. Use the unique open flag simplex containing $g(p)$: its smallest face is supported on nodes already having the desired signs for $p$, and $hg(p)$ preserves those signs. To homotope $gh$ to the identity on $K_{N,m}$, assign to a closed flag simplex the closed star of its smallest face $F_0$ in the original product complex. This is the set of points whose support together with that of $F_0$ fits in an admissible face. It contracts by straight segments to the barycenter of $F_0$. Both maps land in that star, since the original simplex lies in $F_l$ and $gh$ retains all labels of $F_0$. The assigned star for a subflag is contained in the original star. Induct on flag dimension. The two end maps and previously constructed homotopies prescribe a map of the prism boundary into the assigned star. Cone this map inside the star to the barycenter of $F_0$ to fill the prism. The finite constructions agree on overlaps. This proves the required homotopy equivalence.

For $N=2$ the exterior and its boundary have type $S^1$. For $N=3$ the four-critical-point domain has type $S^1$ but its closure and boundary have type $S^3$. At $N=4$ the corresponding nonmaximal closure types are $S^1,S^3,S^5$. These tests distinguish the open chambers from their closures.

## Independent radial proof and topology of the compactification

The following argument gives more detail, using only individual weighted coefficient rays. Let $q=(q_1,\ldots,q_{N-1})\in S^{2N-3}$ with $q_j\in\mathbb R^2$. Use coefficients
$$
 (A_j,B_j)=e^{(N^2-j^2)t}q_j,\qquad -\infty<t<\infty .
$$
This parametrizes the punctured coefficient space homeomorphically, since rescaling any nonzero vector backwards to norm one is unique and continuous by strict monotonicity. Its derivative polynomial $u=f'$ satisfies $u_t=u_{xx}+N^2u$. At large negative $t$ all roots are simple and real, as the polynomial approaches the top harmonic. Along each ray there are only finitely many times with multiple roots, since the ordinary degree-$2N$ polynomial's discriminant is polynomial in $e^t$ and not identically zero. At large positive times the real count is twice the smallest index $j$ with $q_j\ne0$, by dividing by the growth factor of that harmonic and using convergence in $C^1$ to a pure nonzero harmonic.

At a real zero of multiplicity $b$ at $(x_0,t_0)$,
$$
 \varepsilon^{-b} u(x_0+\varepsilon w,t_0\pm\varepsilon^2)
 \longrightarrow a\sum_{l=0}^{\lfloor b/2\rfloor}
 \frac{(\pm1)^l b!}{l!(b-2l)!}w^{b-2l}
$$
locally uniformly for complex $w$, where $a$ is the leading spatial Taylor coefficient. This follows by Taylor expansion and the heat equation: the terms involving $N^2$ have lower derivative order and vanish in the leading weighted degree. The minus polynomial $H_b$ has $b$ distinct real roots by the recurrence $H_{b+1}=wH_b-2bH_{b-1}$, $H_0=1$, $H_1=w$. Successive monic polynomials interlace by evaluating at the previous roots and comparing end signs. The plus polynomial is $i^{-b}H_b(iw)$, so all roots are purely imaginary and all but a possible simple zero are nonreal. Simple zeros persist by local analytic inversion, and those near a simple real zero stay real by conjugation. Continuity of the original root multiset excludes extra roots near $x_0$. Consequently all $b$ slots are real just before the event and only $b\bmod2$ just after. Nonreal collisions away from the circle do not change real counts.

Let $T_j(q)$ be the last time at which the real count with multiplicity is at least $2j$, setting it to $+\infty$ if no finite last time exists. It is finite precisely when some $q_i\ne0$ with $i<j$. These functions are continuous in the extended sense, by testing regular times on either side of a finite crossing, or arbitrarily late regular times when it is infinite. Thus the discriminant is the union of the finite graphs of $T_2,\ldots,T_N$. Each graph of $T_j$ is homeomorphic to
$$
 S^{2j-3}\times\mathbb R^{2N-2j},
$$
by normalizing the nonzero first $j-1$ coefficient pairs as one vector and dividing the remaining entries by its norm. The maximal closure is the star $t\le T_N(q)$ with the origin included. For $m<N$ the closure of $G_{2m}$ on a ray is precisely $T_{m+1}(q)\le t\le T_m(q)$ with $t$ finite, including simultaneous crossings by the local adjacency theorem. It retracts onto the lower graph by linear interpolation in $t$, giving the same sphere homotopy type as above. This argument does not assert that this particular radial deformation preserves the boundary throughout.

**The depth-one compactification is a ball.** For a simple complex root angle $z_j(t)$ the heat equation and the product of all half-sine factors give
$$
 \dot z_j=-\frac{u_{xx}}{u_x}(z_j,t)
 =-\sum_{k\ne j}\cot\frac{z_j-z_k}{2}.
$$
For a root of maximal imaginary height $H>0$ this has strictly positive imaginary part: the individual contributions are
$$
 \frac{\sinh(\Im(z_j-z_k))}
 {\cosh(\Im(z_j-z_k))-\cos(\Re(z_j-z_k))}\ge0
$$
and one is positive by conjugation. Hence the maximum height is strictly increasing wherever positive between exceptional times, also at exchanges of maximizing index by local finiteness of the branches and strict positivity for all active derivatives. Continuity and finitely many exceptional times suffice across collisions. As $t\to+\infty$ the height tends to infinity by the fixed leading coefficient and unbounded lower coefficients. It follows that for every fixed $R>0$ the sublevel $H\le R$ is a closed ball bounded by a sphere: the unique hitting time is continuous by testing nearby times, and rescaling each weighted ray by this time gives the usual radial parametrization of a ball, with uniform convergence to the origin by compactness of directions.

The global change of coordinates in [the draft](../paper.tex) preserves every height. Rescale the compactified depth coordinate linearly from $[0,1]$ to $[0,1-e^{-R}]$ (for depth $1-e^{-h}$). This respects every cluster rule, with the formal infinite-depth labels sent to finite height $R$. It identifies the proposed compactified space and its added set with the sublevel ball and its boundary sphere. This is a topological statement, with no assertion here of PL uniqueness.
