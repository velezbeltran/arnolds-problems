# [1997-3](../../../catalog/1997/1997-3.json) · Other surfaces and isolated zeros

**29 December 2026 UTC · Candidate construction.** I checked [printed p. 118, scan 133](../../../book/arnolds-problems.pdf#page=133). Work with real smooth forms on a smooth compact connected surface with nonempty boundary. The conditions are $d\alpha=\alpha\wedge\beta$, and along the entire boundary $\alpha$ is nonzero as an ambient covector and annihilates the tangent line. I obtain examples with $d\beta$ nowhere zero on **every orientable such surface**, including the disk. Nonorientable surfaces cannot support any nowhere-zero two-form. Thus the proposed distinction by disk topology fails. The constructions below are independent of singularity finiteness arguments. The second even makes all interior zeros simple. I do not claim minimal zero counts for positive genus and one boundary component.

## A check on the disk and annulus

The polynomial example proposed independently by slot 12 passes the sign and smoothness checks. With $s=x^2+y^2$,
$$
 \beta=(x\,dy-y\,dx)/2,\quad
 \alpha=(s-2/3)(x\,dx+y\,dy)+(s^2-s)(x\,dy-y\,dx)/12.
$$
Then $d\beta=dx\wedge dy$ and $d\alpha=\alpha\wedge\beta=s(s-2/3)dx\wedge dy/2$. On $s=1$ the radial factor is $1/3$. The only zero is at the origin, with linearization $-2\operatorname{Id}/3$ in Cartesian coefficient coordinates.

On the annulus $1\le r\le2$ take
$$
 \beta=r\,d\theta,\qquad
 \alpha=\frac{f'(r)}r\,dr+f(r)\,d\theta,\qquad
 f(r)=r^2(r-1)(2-r).
$$
Here $d\theta$ is the global angular differential. Both sides of the equation are $f'(r)dr\wedge d\theta$. The zeros of $f$ at the two ends are simple and there are none inside. Thus $\alpha$ never vanishes. On compact orientable surfaces with nonempty boundary this stronger requirement forces the annulus. Indeed $\iota_X d\beta=\alpha$ gives an everywhere regular vector field tangent along the boundary. Add a small outward normal component supported near the boundary, preserving nonvanishing, and apply the outward-boundary Poincaré–Hopf theorem. The Euler characteristic must be zero. See [Llibre and Villadelprat, p. 191](https://scispace.com/pdf/a-poincare-index-formula-for-surfaces-with-boundary-4ljh4qxs0w.pdf#page=1) for the index convention, [Putman, Theorem 7.1 p. 19](https://academicweb.nd.edu/~andyp/notes/ClassificationSurfacesLong.pdf#page=19) for the topological classification, and [Hatcher, §1 Theorem B](https://arxiv.org/pdf/1312.3518#page=2) for smoothing the homeomorphism.

## A collar construction without surface classification

Fix an area form $\sigma$. Use pairwise disjoint collars $0\le t<\epsilon$ with $t$ increasing inward and orient $\theta$ along the induced boundary direction. Write $\sigma=A(\theta,t)d\theta\wedge dt$, $A>0$. Choose positive numbers $c_j$ whose sum times $2\pi$ equals the total area. On the $j$th collar set
$$
 b(\theta,t)=c_j-\int_0^t A(\theta,u)\,du,
 \qquad \beta_0=b\,d\theta .
$$
Extend this to a global form by cutoff, retaining the indicated values on narrower collars where $b>0$. The error $\sigma-d\beta_0$ is compactly supported in the interior and has zero integral by Stokes. It has a compactly supported primitive there. To see this, use a finite connected family of oriented coordinate rectangles covering the support, adding a chain of rectangles along paths to connect the family if needed. Split the error by a partition of unity. On a spanning tree of overlaps move the integral of each leaf summand to its parent by subtracting a suitably scaled unit-integral bump two-form in the overlap and adding it to the parent. The root then has integral zero too. For a summand $F(x,y)dx\wedge dy$ of integral zero, put $G(y)=\int F(x,y)dx$ and choose a unit-integral test function $p$ in the horizontal interval. A primitive with compact support in that rectangle is
$$
 \left(\int_{-\infty}^x [F(v,y)-p(v)G(y)]\,dv\right)dy
 -p(x)\left(\int_{-\infty}^yG(v)\,dv\right)dx.
$$
Summing the primitives corrects $\beta_0$ to $\beta$ with $d\beta=\sigma$ and leaves the collar formulas unchanged sufficiently near the boundary.

Use the inward area coordinate $u=\int_0^t A(\theta,v)\,dv$, shrinking the collar again if needed. Thus $\sigma=d\theta\wedge du$ and $\beta=(c_j-u)d\theta$. Choose $f(u)$ equal to $u$ near zero and positive until a flat cutoff within this collar, then zero. Put
$$
 \alpha=f(u)d\theta+\frac{f'(u)}{c_j-u}\,du.
$$
The denominator is independent of angle, a feature needed when differentiating the normal coefficient. Then $d\alpha=\alpha\wedge\beta=f'(u)du\wedge d\theta$. The form $\alpha$ is nonzero on the entire collar before cutoff and extends smoothly as zero beyond the cutoff. This proves existence even for a prescribed positive $d\beta$. The interior zero region is permitted by the printed hypotheses.

## Isolated zeros by resolving branch points

The following stronger construction is independent of the collar proof. It uses the annulus pair above and an explicit local replacement at a simple branch point. Pullback alone would leave a zero of $d\beta$ at that point.

**Regular local coordinates.** The gauge transformation
$$
 (\alpha,\beta)\mapsto(e^u\alpha,\beta-du)
$$
preserves the equation and $d\beta$. Near any regular point of $\alpha$ choose a local first integral $x$ of its kernel using a flow box, so $\alpha=h\,dx$ with $h>0$ after choosing sign. Gauging by $u=-\log h$ makes the pair $(dx,y\,dx)$ for a smooth function $y$ since $dx\wedge\beta_{\rm new}=0$. The functions $x,y$ are coordinates because $dy\wedge dx=d\beta$ is nowhere zero. One may center both coordinates at the point, subtracting a constant from $y$ by first writing $x'=\phi(x)$ and gauging by $\log\phi'(x)$, so $y'=(y-\phi''/\phi')/\phi'$ and the prescribed value of $\phi''/\phi'$ at the point is free. Thus all regular pairs with matching area orientation are locally equivalent by diffeomorphism and gauge. One may implement a local gauge by a global function using a cutoff identically one on a smaller neighborhood, without changing the equation elsewhere.

For a convenient regular target model on a small disk of polar coordinates $(\rho,\phi)$, take
$$
 b=\rho^2/2,\quad \beta=b\,d\phi,\qquad
 \alpha=\frac{\cos\phi-b\sin\phi}{1+b^2}\,d\rho-\rho\sin\phi\,d\phi.
$$
Here $d\beta$ is standard area and $\alpha$ differs from $d(\rho\cos\phi)$ by $-(b^2\cos\phi+b\sin\phi)d\rho/(1+b^2)$, smooth even at the origin since $b=\rho^2/2$. It is a solution by differentiation and is nonzero at the origin. Use the regular coordinate equivalence to realize these formulas at each designated branch value of the annulus, leaving the pair unchanged near its boundaries.

**Local repair.** In coordinates of the covering disk use $\rho=s^2,\ \phi=2\theta$. Replace the coefficient of $d\theta$ in the pulled-back $\beta$ by a smooth $B(s)$ equal to $s^4$ near the outer edge and to $c s^2$ near zero, with $c>0$ and $B'(s)>0$ for $s>0$. For example put $B=s^4(1-\chi(s))+c s^2\chi(s)$ with a nonincreasing smooth radial cutoff supported inside the chart and one near zero, taking $c$ sufficiently small on the compact transition annulus. Set
$$
 \beta=B\,d\theta,\qquad
 \alpha=F\,ds+G\,d\theta,\quad
 F=\frac{2s(4\cos 2\theta-2B\sin 2\theta)}{4+B^2},\qquad
 G=-2s^2\sin 2\theta .
$$
At $B=s^4$ these coincide exactly with the pullbacks. The identity $G_s-F_\theta=BF$ verifies the equation on the punctured disk. In Cartesian coordinates $X=s\cos\theta,Y=s\sin\theta$, near zero $\beta=c(X\,dY-Y\,dX)$ and $d\beta$ is positive there and everywhere. The leading term of $\alpha$ is $d(X^2-Y^2)$; the additional term
$$
 -\frac{2s(B^2\cos 2\theta+2B\sin 2\theta)}{4+B^2}\,ds
$$
is smooth of coefficient order at least three by $B=cs^2$ near zero. This gives a single simple zero of index $-1$. Away from zero $G=0$ forces $\sin 2\theta=0$ and $F\ne0$.

**The cover.** For genus $g$ and $b\ge3$ boundary circles take $m=b-1$ sheets. Assign an $m$-cycle to the inner circle and a list of $m-1+2g$ transpositions to disjoint small interior punctures. Choose their ordered product inverse to the inner cycle, using a factorization into $m-1$ transpositions followed by $g$ identical cancelling pairs. The outer circle then has identity monodromy. Concretely cut the punctured annulus to a disk by disjoint arcs from the inner circle and each puncture circle to the outer circle, and glue the $m$ copies crosswise at each cut by the designated permutation. Order the arcs around the outer circle as required. The cover is connected by the inner cycle, orientable and has one lifted inner and $m$ lifted outer circles. Over each puncture fill the one degree-two circle by the local branched map above, and the remaining degree-one circles by ordinary disks. This smooth construction can use the chosen branch-value coordinates, since the doubled angle on a punctured disk realizes the required connected double cover there. Each branch decreases Euler characteristic by one relative to the unbranched count: deleting a base disk costs $m$ upstairs and filling restores $m-1$. Thus the Euler characteristic is $-(m-1+2g)=2-2g-b$, giving the requested surface. All zeros are the $2g+b-2$ simple branch repairs. For $b=2$ use two sheets, transpositions on both boundary circles and $2g$ transposition branch values. The same verification applies, including $g=0$. The outward perturbation index argument shows the count is minimal among simple zeros for $b\ge2$.

For $b=1$ cap the unique inner preimage in the two-boundary construction. On a collar of that boundary the map has $\theta=m\varphi$, $m=2$, and unchanged $r$. Extend over a polar disk with radius $s$ and $r=s^2$, using
$$
 \beta=m r\,d\varphi,\qquad
 \alpha=f'(r)dr/r+m f(r)\,d\varphi .
$$
Both formulas match on the overlap, solve the equation, and extend smoothly at $s=0$ because $f=r^2(r-1)(2-r)$. The derivative $d\beta$ is $2m$ times ordinary area. The only added zero is simple of index $+1$ from the radial term, since $f'(r)/r\to-4$. The result has genus $g$ and one boundary. The index statement is about the zero of the form, without asserting a center for the surrounding dynamics.

For a disconnected compact surface, each component must be orientable and have nonempty boundary, as a closed component contradicts Stokes. These conditions are sufficient by the separate constructions. No assertion here requires the compact-surface classification in the noncompact setting.
