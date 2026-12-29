# [2001-5](../../../catalog/2001/2001-5.json) · The real arrangement on the sphere at infinity

**29 December 2026 UTC · Supplementary candidate.** For the depth compactification in [the main draft](../paper.tex), the sphere at depth one, with real multiplicities and comparisons of real critical values, is homeomorphic to the arrangement of lower harmonics alone on the ordinary unit sphere of their coefficients. In particular the identification respects the real discriminant at infinity. This concerns the induced arrangements. It does not identify the limiting directions of individual divergent sequences, or claim preservation of nonreal multiplicities. The argument below uses the main compatible homeomorphism and the jet interpolation underlying [13-versal](13-versal.md). The first remaining check is independent review of simultaneous control of the two radial coordinates.

## Two sections of the end

Write $N=n+1$ for the leading frequency. Near infinity divide the function by the norm of its lower coefficient vector. Thus
$$
 G=t\cos Nx+g(x),\qquad \|g\|=1,\qquad D=G',\qquad z=e^{ix},
$$
where $g$ has degrees $1,\ldots,N-1$ and the norm is Euclidean on its sine and cosine coefficients. Here $t\ge0$ is the reciprocal of the original lower norm. For $t>0$ let $R$ be the smallest modulus of a root of $z^N D$ and set $R=0$ at $t=0$. This is continuous at zero as shown below. Within the original slice $R\to0$ exactly on escaping to infinity. Indeed bounded coefficients bound all roots and reciprocals by the fixed extreme coefficients. Conversely lower bounds on $R$ bound all roots and thus coefficients.

The depth-one arrangement is isomorphic to the arrangement on any fixed level $R=\epsilon$ for $0<\epsilon<1$. Scale every model depth $1-\rho$ by $1-\epsilon$, with $\rho$ the corresponding inside modulus. This operation is invertible on that level, preserves zero depths and angular clusters, and preserves all real comparisons by the signed gap rule. It suffices to identify a sufficiently small positive $R$-level with the ordinary $t=0$ sphere, carrying the same indicated data. We will compare two transverse sections of a flow.

## The correction equation

At a direction $(0,g_0)$ let $k$ be its top nonzero frequency, $1\le k<N$. At that direction $z^N D$ has a zero of order $d=N-k$ at the origin. For nearby $(t,g)$ let $p_1,\ldots,p_d$ be all roots in a fixed small disk about zero separated by a root-free annulus from the other roots. They may include zeros. We have
$$
 D=Q W,\qquad
 W(z)=\prod_{j=1}^{d}(1-p_j z^{-1})(1-\bar p_j z),
$$
where $Q$ has degree $k$ and nonzero leading coefficient $q_k$ on $z^k$. At the center $W=1$. Reality gives the reciprocal factors, and if some $p_j=0$ the corresponding factor equals one, with the actual top degree of $D$ dropping accordingly. The polynomial with roots $p_j$ varies analytically even at collisions by contour integration of the logarithmic derivative for its power sums. Thus $W$ is analytic in parameters and $Q$ is analytic as well by division on the unit circle, where $W$ is positive. This also proves continuity of $R$ near zero. Conversely a nearby $(Q,W)$ of this form determines the small-root factor uniquely because $Q$ has no zeros there. These arguments work in the full real vector space of derivatives with arbitrary constant and arbitrary top phase.

Prescribe $\dot p_j=p_j$ on this small factor. This means exactly that its $j$th elementary symmetric function has derivative $j$ times itself, with no differentiability of individual roots assumed. The resulting $\dot W$ vanishes at the center. We seek a variation $\dot Q$ through real trigonometric polynomials of degree at most $k$. Write
$$
 \dot D=\dot Q W+Q\dot W,\qquad \dot G=\mathcal I\dot D,
$$
where $\mathcal I$ discards the constant and takes the zero-constant primitive of the rest. Impose the following linear conditions on $\dot Q$ and two additional real variables $a,b$.

* The constant of $\dot D$ is zero, $\operatorname{Im}(\dot q_k/q_k)=0$, and the lower coefficient variation of $\dot G$ is orthogonal to $g$.
* On small disjoint neighborhoods of the real critical points of $g_0$, require $\dot G-a-bG$ to be divisible by the moving local factors of $D$.

For clarity, near each old real root of multiplicity $s$, use the complex angle coordinate $u=x-x_0$. The $s$ roots nearby are stable as a multiset under ordinary conjugation. Their monic polynomial $P(u)$ has real analytic coefficients by the same contour argument. Divisibility is expressed by $s$ real remainder coefficients, analytic in the parameters. Indeed for any analytic numerator $F$ the remainder is
$$
 \frac1{2\pi i}\oint
 \frac{F(v)}{P(v)}\,\frac{P(v)-P(u)}{v-u}\,dv ,
$$
on a fixed small contour containing the roots and the smaller disk for $u$. Cauchy's formula shows $F$ minus this polynomial is $P(u)$ times an analytic function of $u$ and the parameters. Shrinking neighborhoods leaves all real zeros covered.

The equation matrix has full row rank at the center. For the remainder equations alone, ordinary trigonometric Hermite interpolation of degree $k$ suffices because the total multiplicity is at most $2k$. The constant of the interpolant is supplied using $a$. In the kernel of these equations the constant variation of $Q$ controls the mean. The rotation variation $\dot Q=Q'$ has $\dot G=D$ at the center, and controls phase since $\dot q_k/q_k=ik$. The variation $\dot Q=Q$ with $b=1$ controls the lower norm. Thus all constraints are independent. Choose a fixed invertible minor to solve, setting remaining unknowns to zero. The resulting solution near the center is analytic and vanishes at the center since there $\dot W=0$.

We have constructed a local vector field tangent to the family, since the top coefficient obeys
$$
 D_N=q_k(-1)^d\prod_j\bar p_j=iNt/2,\qquad
 \dot D_N=(d+\dot q_k/q_k)D_N .
$$
In particular $\dot t=\lambda t$ with real $\lambda$ bounded above and bounded below by $1/2$ after shrinking. On the entire real circle
$$
 \dot G=a+bG+\xi G'
$$
with smooth $\xi$, by local division at the roots and ordinary division elsewhere. This last identity preserves real multiplicities, cyclic orders and value comparisons. Indeed integrate $\dot x=-\xi(x)$ along a parameter trajectory. The functions pulled back by this orientation-preserving source diffeomorphism solve the same scalar linear equation with coefficients $a,b$ at every point, giving a common positive affine transformation.

## Patching and crossing

Take a finite cover near $t=0$ by such charts, shrinking to relatively compact supports for a smooth partition of unity. Sum the vector fields with those weights. The identities for $\dot G$ and $\dot t$ persist by linearity, including the lower bound on $\lambda$. For some uniform $\delta>0$ all roots of modulus below $\delta$ lie in the small factor of **each** active chart at any point of the collar. At a point with $R<\delta$, choose a separating circle of radius between $R$ and $\delta$ missing all roots. On a neighborhood the polynomial of roots inside this circle is a smooth factor. For every active chart it is a subfactor of the prescribed radially expanding factor. Its elementary symmetric coefficients therefore satisfy exactly the same linear derivative equations, including at repeated roots. To see this, under formal scaling of the full factor the separated subfactor scales too, and its extraction is differentiable. The chain rule then gives the same equations for the weighted sum of velocities. Thus locally along each trajectory that submultiset scales by $e^s$ in flow time $s$, so
$$
 R(s)=e^s R(0)
$$
throughout any trajectory segment with $R<\delta$. No derivative of a sorted root or maximum is required.

Choose $\tau>0$ small enough that the closed collar $0\le t\le\tau$ is covered and $R<\delta$ throughout it. Then choose $\epsilon>0$ less than the minimum of $R$ on the $t=\tau$ sphere, and so small that $R=\epsilon$ lies entirely inside the collar, by the escape criterion. Every trajectory starting at $t=\tau$ reaches $R=\epsilon$ exactly once backwards, in finite time $\log(\epsilon/R)$, since $t$ decreases and stays positive for finite backwards time. Conversely every point of that $R$-level reaches $t=\tau$ in finite forward time since $\dot t\ge t/2$. The hitting map is a continuous bijection from a compact sphere to the indicated level, hence a homeomorphism. All marked real data are preserved.

Finally $t=\tau$ is isomorphic as a real arrangement to $t=0$ for sufficiently small $\tau$. Use the same linear correction argument with $\dot t=1$ and $\dot G=\cos Nx+\dot g$. The unknowns are unrestricted lower harmonics $\dot g$ and $a,b$. Keep just the lower norm and remainder conditions. Full rank follows at each center by Hermite interpolation of degree $N-1$ and the norm direction $\dot g=g_0$, $b=1$. Patch by a partition of unity. The resulting smooth lift of $\partial_t$ preserves the real data by the same differential identity. Compactness gives its flow between the two sections. This proves the claimed equivalence of arrangements.


## Extending the equivalence over the two compactified balls

The comparison can be arranged to agree with the original identification on any prescribed bounded region, after choosing $\epsilon$ small enough. For the ordinary radial compactification take the compact collar with coordinates $(t,g)$ including $t=0$. The graph $R=\epsilon$ lies in its interior and has strictly positive minimum $t_*$. On $t\ge t_*/2$ divide the first patched field by $\lambda t$, giving unit $t$-velocity. On $t\le t_*/4$ use the second, unit-velocity lift. Interpolate smoothly and convexly in between, still with unit velocity and preserving the displayed affine transport identity. Both fields are defined by first choosing $\tau$ sufficiently small. Every trajectory from $t=0$ to $t=\tau$ crosses $R=\epsilon$ once, because $R<\epsilon$ below $t_*$ and strictly increases along the unit-speed field above $t_*/2$. Thus the outer portion $0\le R\le\epsilon$ in the ordinary compactification is a product of the $\epsilon$-section and a closed interval, with interval coordinate $t/t_{\text{section}}$ along each trajectory. The inverse product map is continuous by flow dependence and is a homeomorphism by compactness.

On the depth side the same product structure is immediate by scaling all depths simultaneously, taking interval coordinate $R/\epsilon$ where $R=1-\max(\text{depths})$. The identifications agree at the $\epsilon$-section and keep all the real data fixed along the interval in each product. Glue the product isomorphism to the original identification for $R\ge\epsilon$. This gives an isomorphism of the two compactified arrangements. The interior map in the outer collar has been modified. No extension of the pointwise natural identification at infinity is assumed.

