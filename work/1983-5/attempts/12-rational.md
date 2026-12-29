# [1983-5](../../../catalog/1983/1983-5.json) · Eliminating a strictly concave direction

29 December 2026. Candidate route to the sharp quartic count in four variables. The reduction and a separated-scale obstruction below do not settle whether 41 is possible.

## A rational optimization problem

In \(n\) real variables \(X\) take \(P,Q,D\) of degrees at most \(4,3,2\), with the homogenization of \(D\) positive definite. Put
\[
 R(X)=P(X)+Q(X)^2/D(X).
\]
If \(M_{n+1}(4)\) denotes the quartic strict maximum count in \(n+1\) variables, then
\[
 \#\{\text{strict local maxima of }R\}\le M_{n+1}(4)-1\le(3^{n+1}-1)/2.
\]
Indeed let \(X_0\) minimize \(D\), \(c>0,\ 9c^2>32D(X_0)\), and take
\[
 F_\epsilon=P+2tQ-t^2D+c\epsilon t^3-\epsilon^2t^4.
\]
At \(\epsilon=0\) the identity \(F_0=R-D(t-Q/D)^2\) lifts each strict maximum. Any finite list persists in disjoint bounded neighborhoods after small perturbation, in the sense of strict boundary gaps. In the chart \(v=\epsilon t\), the height \(\epsilon^2 F_\epsilon\) tends smoothly to
\[
 v^2(-D(X)+cv-v^2).
\]
At \(X=X_0\), the two nonzero stationary values of \(v\) are the positive roots of \(4v^2-3cv+2D(X_0)=0\). The larger gives a nondegenerate maximum and the smaller a nondegenerate saddle of index \(n\), since the mixed block vanishes and the \(X\)-block is negative definite. These points escape every bounded set. A final generic small perturbation preserving all gaps yields the bound by [15-higher](../proofs/15-higher.md). If the input maxima are Morse, the displayed family itself realizes the lower count by persistence.

Similarly **at most \(3^{n+1}-2\) real Morse stationary points** of \(R\) are possible, counting all indices. They all lift by the nonzero normal Hessian, and both escaping points persist. In particular for \(n=3\) the objective is 40 maxima. If all forty are Morse, the lift gives a quartic with 41 Morse maxima. In the rational problem itself equality requires 39 further real critical points of index two under the regularity hypotheses below.

For clarity, suppose the homogeneous function \(P_4+Q_3^2/D_2\) is strictly negative on the unit sphere and \(R\) is Morse. Then \(R\to-\infty\) at infinity. Every maximum starts a superlevel component and only index \(n-1\) critical points can merge them. This proves the stated necessity and gives full reality for the lifted quartic by the two escape points. Moreover the rational bound on maxima, without the full-reality assertion, extends to quadratic \(D\) positive everywhere with singular quadratic part by first replacing \(D\) by \(D+\eta(1+|X|^2)\), keeping any specified strict boundary gaps.

## A tempting degeneration and its loss

Let \(X=(x,Y)\) with \(Y\in\mathbb R^2\). Choose a quadratic \(d(Y)\) with positive definite homogenization; \(A(x,Y)\) of degree at most two, \(W(Y)\) of degree at most three, and \(P(x,Y)\) a quartic. Consider
\[
 R_s=P+\frac{(x A+s W)^2}{x^2+s^2 d},\qquad s\downarrow0.
\]
Write \(U=P+A^2\), let a subscript zero denote restriction to \(x=0\), and put \(V=U_0+W^2/d\). Suppose:

* \(U\) has 27 real Morse stationary points off the plane.
* \(U_0,P_0\) have nine real Morse stationary points each and \(V\) has 25, with \(A_0W\ne0\) at all points in these three lists.
* \(U_x A_0W>0\) at the nine points of \(U_0\), evaluating \(U_x\) on that plane.

These assumptions favor full reality. Under them \(R_s\) has **exactly 79 real Morse stationary points and at most 32 maxima** for small \(s>0\).

Away from the plane the 27 points persist by smooth convergence, giving at most 14 maxima. In the chart \(x=s z\) the limiting function is
\[
 P_0+\frac{(z A_0+W)^2}{z^2+d}.
\]
Its two stationary branches in \(z\) are \(z=d A_0/W\) (negative curvature) and \(z=-W/A_0\) (positive curvature), with reduced functions \(V,P_0\). The Schur complement gives \(25+9\) Morse points. Only the former can be maxima, at most thirteen by the rational bound for two variables.

In the intermediate chart \(x=\sqrt{s}\,z\), \(z\ne0\), we have locally smoothly
\[
 R_s=U_0+\sqrt s\left(zU_x(0,Y)+\frac{2A_0W}{z}\right)+O(s).
\]
Solve the two \(Y\)-equations near each stationary point of \(U_0\), and divide the reduced derivative by \(\sqrt s\). Its two limiting roots satisfy \(z^2=2A_0W/U_x\), simple with opposite curvature. This gives eighteen Morse points and at most five maxima, one per maximum of \(U_0\).

The three regions are disjoint and \(27+25+9+18=79\). To see why there cannot be extra strict maxima even if degeneracies are allowed elsewhere, lift *all* 79 points to \(F_\epsilon\) and add the two escaping points. This exhausts the cubic gradient Bézout count. An additional point of the projective intersection, even on an excess component, could be made simple by perturbing the four equations independently through it, contradicting that bound. Alternatively, any extra strict boundary gap for \(R_s\) would persist through the lift and a generic small perturbation in addition to all 81 simple points. The maximum bound is \(14+13+5=32\).

This loss comes in particular from the nine stationary points over the lower branch. All of them take one positive Hessian direction there. To fit the equality indices they would all have to be maxima on the plane, which is impossible. Thus this separated configuration cannot give the desired 40. Colliding stationary sets, other degenerations and genuinely coupled rational profiles remain to be tested.

## Complex count and generic version of the obstruction

In fact the bound 32 on this degeneration does **not** require the reality hypotheses if the data are generic. Here generic means outside proper algebraic exceptional sets, within the stated definiteness condition on \(d\).

First, for general dimension \(n\) and fixed \(D\) with positive definite homogenization, generic \(P,Q\) give exactly \(3^{n+1}-2\) simple complex stationary points of \(R\) where \(D\ne0\). Consider the degree-three homogenized gradient equations of \(F_0\) in \([X:t:h]\), writing a tilde for homogenization to the prescribed degree. At the point \([0:1:0]\), work in the chart \(t=1\). The first \(n\) equations
\[
 \nabla_X\widetilde P+2\nabla_X\widetilde Q-\nabla_X\widetilde D=0
\]
solve for \(X=hX_0+O(h^2)\) by the invertible Hessian of \(D\). Substitution in the last equation \(2\widetilde Q-2\widetilde D=0\) gives \(-2h^2D(X_0)+O(h^3)\), so the multiplicity is two. At \(h=0,\ X\ne0\), the last equation cuts out a subset of projective dimension at most \(n-1\). The first \(n\) equations then impose \(n\) independent conditions on \(P_4\), as is clear in coordinates with \(X\) the first basis vector. Thus generic \(P_4\) has no such point. At \(h=1,\ D=0\) one needs \(Q=0\) as well, confining \((X,t)\) to dimension at most \(n-1\) for generic \(Q\). A generic change of the linear term of \(P\) excludes these points, and by regular values gives simple solutions elsewhere after eliminating \(t\). These genericity arguments work over the complex numbers and exclude proper algebraic subsets of the coefficient spaces by the incidence dimension and critical-value criteria. Bézout now gives the claim. In addition to giving the count, the calculation identifies the degree deficit with a specific double point.

Apply this with two variables to \(V\), varying \(P_0\) freely so \(U_0\) is arbitrary at fixed \(A_0\). The ordinary polynomial counts for \(U,U_0,P_0\) hold over the complex numbers for generic coefficients. The nonvanishings of \(A_0,W,d\) on the three planar stationary lists and of \(U_x\) on the \(U_0\) list hold generically as well. For each planar equation the zeros of a specified nonzero polynomial on the plane have dimension at most one and the linear part of \(P_0\) can shift the two gradient entries freely there (only \(d\ne0\) is relevant for \(V\)). The coefficient of \(x\) can next prevent full \(U\)-criticality on the \(U_0\) list.

Use the same three charts over \(\mathbb C\), taking both square roots in the intermediate chart. The denominators stay nonzero on the inner branches: a coincidence or pole there would require \(d A_0^2+W^2=0\), avoided generically on the \(V,P_0\) lists by the same argument. Real points can arise only by continuation of real limiting points, since nonreal ones stay nonreal. Real intermediate roots require the displayed ratio to be positive and then still have opposite curvatures. The chart counts exhaust 79 complex points. To justify exhaustion even without a separate genericity assertion on the combined family for every small \(s\), use the lifted cubic gradient equations of \(F_0\) at that \(s\). They have the 79 simple affine points and the isolated double point just calculated at infinity. Any additional point could be made simple by an independent perturbation of the equations through it, retaining the earlier isolated intersection counts by local multiplicity conservation. Thus there are no others. The same real bounds per region prove the generic obstruction.

More generally this argument with a single distinguished coordinate \(x\) in \(n\ge2\) dimensions gives an upper bound
\[
 M_n(4)+\bigl(M_n(4)-1\bigr)+M_{n-1}(4)
\]
on the number of strict maxima of the separated rational family. The three complex counts are \(3^n\), \((3^n-2)+3^{n-1}\), \(2\cdot3^{n-1}\), which sum to \(3^{n+1}-2\). For a fixed such generic profile and sufficiently small subsequent \(\epsilon\), the lifted polynomial has at most \(2 M_n(4)+M_{n-1}(4)\) maxima by the escape calculation. This restricts the order of the two limits; it gives no bound of that size for arbitrary joint paths of the parameters.

## A symmetry restriction for 40

Suppose \(R=P+Q^2/D\) has 40 strict local maxima in **three** variables and \(D\) has positive definite homogenization. After an affine change and normalization take \(D=1+|X|^2\). Then the affine symmetry group of \(R\) is one of

1. the trivial group;
2. a rotation of order three preserving \(Q\);
3. a single plane reflection changing the sign of \(Q\).

Here the sign conditions refer to a representative modulo multiples of \(D\), as specified below. This is only a necessary condition. The proof borrows the change of real locus from [15-involution](../proofs/15-involution.md). All dimension counts for the involution below concern this rational problem, where two extra stationary points appear in the change of locus.

### The representation

The group is finite. Indeed the 40 maxima span affine space since a plane restriction could have at most 13 by the first bound, so permutation of the maxima gives a faithful action. We cannot have \(D\mid Q\), which would make \(R\) a quartic. Thus \(D\) is its reduced denominator, irreducible even over the complex numbers. Any symmetry takes it to itself up to scale, hence exactly to itself by the minimum value one. The group acts orthogonally. For each member the transformed \(Q\) agrees with \(Q\) or \(-Q\) modulo \(D\), since the residue ring is a domain. These signs define a character. Replace \(Q\) by its signed group average, which differs by a linear or constant multiple of \(D\). The corresponding correction to \(P\) is polynomial of degree at most four. Now \(P\) is invariant and \(Q\) transforms exactly by this character.

The degree-four part \(P_4+Q_3^2/D_2\) of \(R\) is nonpositive. Otherwise the homogeneous part of \(F_0\) is positive in some direction, and this persists for the lifted \(F_\epsilon\) and small generic perturbations. The latter can preserve all 41 maximum witnesses including the escaping one, contradicting the component bound with a positive direction. Subtracting a sufficiently small positive multiple of \(|X|^4\) from \(P\) therefore allows us to impose strict negativity when making generic perturbations while keeping all the designated boundary gaps. Statements using strict maxima directly refer to the original function.

### An invariant reflection costs a maximum

In any dimension \(n\ge2\), if \(P,Q,D\) are invariant under \(y\mapsto-y\) for one coordinate \(y\), then
\[
 \#\{\text{strict maxima of }R\}\le(3^{n+1}-3)/2.
\]
For this assertion alone, if \(P\) has nonnegative coefficient of \(y^4\), write \(Y=y^2\). At fixed other coordinates \(R\) is convex in \(Y\ge0\), since the square of an affine function divided by a positive affine function is convex there. All strict maxima then lie on the plane. Otherwise after rescaling \(y\) write
\[
 F_0=f+2L y^2-y^4
\]
in the remaining \(n\) variables including \(t\). The coefficient of \(t^2\) in \(L\) is strictly negative, from \(-t^2D\). On the plane the rational bound gives at most \((3^n-1)/2\) maxima. Off the plane each pair is over a strict maximum of \(f+L^2\) since \(y^2=L>0\). This quartic has positive leading value on the pure \(t\)-axis, hence at most \((3^n-1)/2\) maxima by the component bound. Adding proves the claim.

### No other involution preserving the sign

Let the sign-preserving kernel contain an involution with fixed dimension at most one in three-space. Its lift fixing \(t\) has fixed dimension at most two. We cannot merely count invariant strict maxima after an arbitrary perturbation breaking the symmetry. Instead, the 41 strict boundary gaps in the lifted polynomial and their group translates can be preserved under a generic perturbation *within* the involution symmetry. More directly, take all 40 lifted rational maxima at \(\epsilon=0\) and their disjoint neighborhoods, which form an invariant family; the extra neighborhood about the escaping Morse point is itself invariant. After perturbation within symmetry every stationary point can be taken Morse by the usual resultant test, witnessed by separated quartics in diagonal coordinates. This would contradict [15-involution](../proofs/15-involution.md).

The kernel therefore has odd order. It lies in \(SO(3)\), and is cyclic by the two-pole orbit count in [14-symmetry](../proofs/14-symmetry.md). An order greater than four would force \(P,Q\) to be invariant under all rotations about the axis by their degree. This would put every strict maximum on the axis, impossible. The kernel is trivial or cyclic of order three.

### Involutions reversing the sign

Take an involution \(X=(u,v)\mapsto(u,-v)\) with \(\dim u=k=0\) or 1. Now \(Q\) is odd in \(v\), and the involution on \(F_0\) reverses \(v,t\) simultaneously. We work just within this one symmetry and may impose strict negativity of the rational leading part and genericity while keeping the original boundary gaps. Under these restrictions \(F_0\) still has exactly 79 simple complex points and only the double point at infinity.

Here are the genericity details. At \(h=0\) in the earlier projective calculation, if \(v\ne0\) and either \(k=0\) or \(u\ne0\), invariant quartic forms have gradients spanning the whole \(X\)-space by separate quartics in the two blocks. For \(k=1,\ u=0,\ v\ne0\) it suffices that the two \(v\)-derivatives span, since the remaining base of \([v:t]\) satisfying the last equation has dimension one. For \(k=1,\ v=0,\ u\ne0\) the last equation forces \(t=0\), and the pure \(u^4\) coefficient can be taken nonzero. This excludes all further points at infinity. Affinely, wherever \(v\ne0\), gradients of invariant perturbations span all directions by linear terms in \(u\) and quadratic forms in \(v\). Thus the earlier exclusions on \(D=Q=0\) and regularity elsewhere apply (the odd \(Q\) need not vanish identically on \(D=0\)). Where \(v=0\) and \(D=0\), possible only for \(k=1\), \(P_u\ne0\) generically at the two possible \(u\)'s, and \(Q_u=0\). If \(t\ne0\), the \(v\)-equation additionally forces \(Q_v=0\), avoided generically; if \(t=0\) the \(u\)-equation already fails. Finally when \(v=0,\ D\ne0\), one has \(t=0\) and just the critical points of \(P(u,0)\), understood as one point for \(k=0\). These can be made simple with invertible transverse Hessians by a generic quadratic perturbation in \(v\), since the \(tt\) entry is nonzero.

The resulting rational function is coercive downwards and has at least 40 maxima. By component counting all 79 affine points must be real and the indices of \(F_0\) are three or four, by the negative normal square. Introduce instead the perturbation
\[
 B_\epsilon=F_0-\epsilon^2 t^4,\qquad
 G_\epsilon(u,w,\tau)=B_\epsilon(u,iw,i\tau).
\]
The latter is real. The homogeneous leading form of \(B_\epsilon\) is strictly negative on real directions and smooth complex projectively for small positive \(\epsilon\). Indeed the only possible singularity could limit to the pure \(t\)-point. There the three \(X\)-derivatives still force \(X=0\) in the leading chart \(t=1\), where the remaining derivative is now nonzero. The same projective regularity holds for \(G_\epsilon\).

Besides the continued 79 points, \(G_\epsilon\) has two additional real Morse points. Multiply by \(\epsilon^2\) and set \(z=\epsilon\tau\). The limit is
\[
 z^2(1+|u|^2-|w|^2)-z^4 .
\]
At \(u=w=0,\ z=\pm1/\sqrt2\) these give index \(k\) for \(-G_\epsilon\). This exhausts the complex count 81. Of the 79 continued real points of \(B_\epsilon\), exactly the fixed ones yield real points of \(G_\epsilon\), by uniqueness of continuation. These are unchanged, with the moving Hessian block reversed.

If \(k=0\), the two new points give two zero-cells of \(-G_\epsilon\) but the one fixed point gives a cell of index at least three. There is no one-cell to join them, contradicting contractibility of the final sublevel. If \(k=1\), the three fixed points on the line consist of two line maxima and one line minimum. Let \(j\) count the line maxima with one positive transverse eigenvalue in \(B_\epsilon\). The line minimum has strictly negative transverse block. Thus the cell counts for \(-G_\epsilon\) in indices \(1,2,3,4\) are
\[
 2,\quad j,\quad 2-j,\quad 1 .
\]
Its initial sublevel has the homotopy type of the positive region \(U\) of the leading form of \(G_\epsilon\) on the sphere by [15-higher](../proofs/15-higher.md). On the plane \(u=0\) that form is strictly negative by even total degree four and negativity for \(B_\epsilon\). Therefore \(U\) has an even number of components by the antipodal map. It is nonempty since there are no zero-cells, and the two one-cells allow at most three components, so it has exactly two. Exactly one of the one-cells must create a first homology class. Consequently \(b_1(U)+1\le j\). Also
\[
 \chi(U)=1-(-2+j-(2-j)+1)=4-2j .
\]
As \(U\) is an open proper subset of the three-sphere its top homology vanishes, so \(b_1(U)\ge 2-\chi(U)\). For \(j=2\) this contradicts \(b_1(U)+1\le2\). For \(j=1\), one can use parity: the fixed ambient maxima number \(2-j\), necessarily even since there are forty maxima in total. The case \(j=0\) fails the first homology bound directly. This proves the exclusion.

### Combining the cases

A sign-reversing coset contains an involution by even order and the odd kernel. Only a plane reflection survives. If a rotation of order three is present, its axis is preserved as a line by the reflection. Suppose first the reflecting plane contains the axis. The group is then dihedral. In cylindrical coordinates \(z,r,\theta\) with reflection \(\theta\mapsto-\theta\), \(P\) can have angular dependence only through \(r^3(a+bz)\cos3\theta\), and \(Q=c r^3\sin3\theta\).

But then \(F_0\) has nonreal critical points on the complexified axis. At \(z=\pm i\) with both transverse Cartesian coordinates zero, \(D=Q=0\), all first derivatives of \(Q\) vanish, and it suffices to solve
\[
 P_z(z,0)-2zt^2=0.
\]
A tiny invariant perturbation of \(P\) makes \(P_z\ne0\) there and gives four simple solutions. Indeed the mixed \(zt\) entry is \(-4zt\ne0\), the \(tt\) entry vanishes, and the scalar transverse block can be made invertible by a multiple of \(r^2\). The 40 original boundary gaps in \(F_0\) persist under such a perturbation, as do the four simple nonreal points under the subsequent escape lift. After a final generic small perturbation there would be 41 maxima and nonreal points, impossible by the component bound.

If instead the reflecting plane is perpendicular to the axis, the only possible angular terms of \(P\) are a constant linear combination of \(r^3\cos3\theta,r^3\sin3\theta\), and \(Q\) is independent of \(\theta\) because it is odd in the axial variable. A vertical plane reflection then preserves both polynomials, already excluded. This proves the list.

## Several collapsing coordinates

A second comparison obstructs saturation for **every** generic split of the denominator rank with at least one direction left over, without assuming any leading sign. Take \(X=(x,Y)\) with \(x\in\mathbb R^k,\ Y\in\mathbb R^m,\ k,m\ge1,\ n=k+m\), and use
\[
 R_s=P+\frac{(x\cdot A+sW)^2}{|x|^2+s^2 d}.
\]
Here \(A(X)\) is a vector of \(k\) quadratics, \(P(X)\) quartic, \(W(Y)\) cubic, and \(d(Y)\) quadratic with positive definite homogenization. Lower terms are allowed throughout. For fixed generic data and all sufficiently small positive \(s\) the number of strict maxima is at most
\[
 \boxed{\displaystyle \frac{3^{n+1}-3^m}{2}} .
\]
In particular for \(n=3,\ k=2\) this gives 39. With \(k=1\) the preceding chart-by-chart bound 32 is better in dimension three. The new feature is a comparison with another quartic that keeps the intermediate-scale maxima and has many forced nonreal points. Over \(\mathbb C\) all squared norms below mean sums of squares without conjugation.

### The singular limit at infinity

Consider the polynomial
\[
 B=P+2t\,x\cdot A-t^2 |x|^2
   =U-|tx-A|^2,\quad U=P+|A|^2 .
\]
Use a subscript zero for \(x=0\) and let
\(L(Y)=A_0(Y)\cdot\nabla_x U(0,Y)\).
The fixed genericity conditions include simple stationary points of \(B\) in affine space, \(3^m\) simple complex stationary points of \(U_0\), and nonvanishing of \(L\) there. Here and below a genericity justification follows the count.

Homogenize the cubic gradient equations in \([x:Y:t:h]\). They have no points at infinity except the pure \(t\)-point. In the chart \(t=1\), solve the \(x\) equations near this point, using the invertible Hessian \(-2I\). In terms of the forms homogenized at their prescribed degrees,
\[
 x=\widetilde A_0(Y,h)+O_3,\qquad
 \widetilde B_{\rm red}=\widetilde U_0(Y,h)+\widetilde L(Y,h)+O_6,
\]
where \(O_i\) means terms of order at least \(i\). Indeed \(x-\widetilde A=O_3\) and the term of degree five is exactly the first variation of \(\widetilde U\) in \(x\). The \(Y\) equations have initial forms \(\nabla_Y\widetilde U_0\) of degree three. Euler's identity gives the remaining \(t\) derivative as \(4\widetilde B_{\rm red}-(Y,h)\cdot\nabla\widetilde B_{\rm red}\), with initial form \(-\widetilde L\) of degree five. These initial forms have no common nonzero complex zero. Thus the multiplicity is \(5\cdot3^m\), and the affine count is
\[
 N=3^{n+1}-5\cdot3^m .
\]
For the multiplicity one can homotope the higher terms to zero in a sufficiently small ball, since after rowwise division by the corresponding powers of the radius the initial system is bounded away from zero on the unit sphere. The homogeneous multiplicity is the product by Bézout.

For the genericity assertions, \(U_0\) is freely prescribable through \(P_0\), and generically its top form has regular gradient off zero. Thus the initial \(Y\) equations have precisely the projectivized affine stationary points, all with \(h\ne0\). Avoiding \(A_0=0\) there, vary the linear \(x\) terms in \(P\) to avoid \(L=0\). At infinity away from the pure \(t\)-point the last equation \(x\cdot A_2-t|x|^2=0\) has projective dimension at most \(n-1\) and \(P_4\) has freely varying gradient of dimension \(n\). Affinely the hypersurface \(x\cdot A-t|x|^2=0\) is generically reduced (it is linear in \(t\) with relatively prime coefficients). Its singular set has dimension at most \(n-1\) and is avoided by generic linear shifts of \(P\). On the smooth part the same shifts give simple points by regular values. Unlike the nonsingular-denominator case, stationary points of \(B\) in \(x=0\) may occur and are included.

### Which maxima can occur?

Let \(a\) and \(b\) be the numbers of real maxima of \(B\) and \(U_0\), respectively. For the actual lift
\[
 B_s=B+2st W-s^2t^2 d
\]
at fixed positive \(s\), the \(t\) direction is strictly concave and elimination gives \(R_s\). The \(N\) points of \(B\) persist. To locate the others write \(Z=tx\) and work near \(1/t=0\). Locally solving the \(Z\) equations near \(Z=A_0(Y)\), with negative Hessian at real limits, gives the reduced height
\[
 U_0(Y)+L(Y)/t+O(t^{-2})+2stW(Y)-s^2t^2 d(Y).
\]
The expansion is analytic in \(1/t,Y\) before adding the last two terms.

* For \(t=v/\sqrt{s}\) the first correction is \(\sqrt s(L/v+2vW)\). Near each stationary point of \(U_0\) eliminate \(Y\), obtaining two simple limiting roots \(v^2=L/(2W)\) of the normalized derivative. We assume \(W\ne0\) on this list. At real roots the two curvatures have opposite signs. This gives \(2\cdot3^m\) points and at most \(b\) maxima.
* For \(t=v/s\) the limiting height is \(U_0+2v W-v^2 d\), with \(3^{m+1}-2\) simple points by the complex count above applied to \(U_0+W^2/d\). They have \(v\ne0\), since \(W\) misses the \(U_0\) list. All needed conditions hold for generic \(P_0,W\). This gives at most \((3^{m+1}-1)/2\) maxima.

All the listed chart points are genuine simple points by local inversion, using division of a reduced stationary equation by a positive scale where indicated. The sum of their complex counts is \(3^{n+1}-2\). Together with the double point at infinity of \(B_s\) they exhaust Bézout, as before. Consequently
\[
 M(R_s)\le a+b+(3^{m+1}-1)/2 .
\]

### A comparison forcing nonreal points

Take two successively small positive numbers \(\eta,\nu\). Compare with
\[
 C=B-\eta^2t^2-\nu^2t^4.
\]
First set \(\nu=0\). Keep all \(N\) affine points by continuation. At \(t=v/\eta^{2/3}\) use the same local elimination of \(Z\); the correction to \(U_0\) starts at \(\eta^{2/3}(L/v-v^2)\). This gives **three** roots per stationary point of \(U_0\), satisfying \(v^3=-L/2\). They are simple, with reduced second derivative of the correction profile equal to \(-6\). At each real \(Y\) exactly one is real, giving one maximum whenever \(Y\) is a maximum. Thus there are at least \(a+b\) Morse maxima, and at least \(2\cdot3^m\) nonreal simple points from this scale.

Now keep \(\eta\) fixed and take \(\nu>0\) small. All those points persist. At \(t=v/\nu\) the added terms together are \(\nu^{-2}(-\eta^2 v^2-v^4)\), independent of \(Y,Z\). Solve the \(Z,Y\) equations as before and multiply the reduced \(v\) derivative by \(\nu^2\). Each of the \(3^m\) stationary points of \(U_0\) yields two further simple points near \(v=\pm i\eta/\sqrt2\), both nonreal. Distinct scales are separated by the order of choices. The total count is \(N+5\cdot3^m=3^{n+1}\).

At least \(4\cdot3^m\) of these points are nonreal. Preserving the simple points under a final generic perturbation if needed, the component bound therefore gives
\[
 2(a+b)\le 3^{n+1}-4\cdot3^m+1 .
\]
Combining with the estimate for \(R_s\) proves the boxed bound. No assertions about uniformity toward the exceptional coefficient sets are implied.

## Consequences directly for quartic polynomials

The preceding comparison does not require the polynomial being bounded to be quadratic in \(t\). Here are two families, still with \(x\in\mathbb R^k,\ Y\in\mathbb R^m,\ k,m\ge1,\ n=k+m\). Retain the generic limiting \(B\) and notation \(a,b,U_0,L\). In particular
\[
 a+b\le(3^{n+1}-4\cdot3^m+1)/2.
\]

**Weighted perturbations.** Take arbitrary fixed generic polynomials \(P(x,Y,v)\), \(A(x,Y,v)\) of degrees at most four and two, respectively, with \(A\) vector-valued. For
\[
 T_s=P(x,Y,st)+2t\, x\cdot A(x,Y,st)-t^2|x|^2,\qquad s\downarrow0 ,
\]
the limit \(B\) uses their restrictions at \(v=0\). The number of strict maxima for sufficiently small \(s>0\) is at most
\[
 a+b+ M_{m+1}(4)\le (3^{n+1}-3^m+2)/2.
\]
Indeed after \(Z=tx\), elimination of \(Z\) near \(Z=A(0,Y,v)\) gives a height analytic in \(1/t,Y,v\) whose first term is
\[
 V(Y,v)=P(0,Y,v)+|A(0,Y,v)|^2 .
\]
At \(v=0\) its \(1/t\) coefficient is \(L\) as before. Thus \(t=w/\sqrt s\) yields the correction \(\sqrt s(L/w+w V_v(Y,0))\). As \(V_v(Y,0)\) generically misses the stationary points of \(U_0\), the same two roots and opposite-curvature argument give at most \(b\) maxima in this region. At \(t=v/s\), the \(3^{m+1}\) simple stationary points of \(V\) persist, all with \(v\ne0\). Genericity holds since \(P(0,Y,v)\) is arbitrary. Together with the \(N\) continued points and the \(2\cdot3^m\) intermediate points this exhausts the cubic count \(3^{n+1}\).

In dimension four (\(n=3\)) this gives **at most 40** if \(k=2\). If \(k=1\) we can use \(a\le14,\ b\le5\) directly to get **at most 33**. Indeed for \(k=1\) the stationary equations for the limiting \(B\) split into \(x\ne0,\ t=A/x\), reducing to \(U\), and \(x=0\), where the \((x,t)\)-block has zero \(tt\) entry and nonzero mixed entry \(2A_0\) generically, hence no maximum.

**Ordinary perturbations with first-order pure fourth power.** More generally let \(T_s=B+s C_s(x,Y,t)\), with quartics \(C_s\to C\) coefficientwise and \(c=[t^4]C\ne0\). Then the bound improves to
\[
 M(T_s)\le a+b\le (3^{n+1}-4\cdot3^m+1)/2 .
\]
At \(t=w/s^{1/5}\), \(Z=tx\) the leading correction to the reduced \(U_0\) is \(s^{1/5}(L/w+cw^4)\), smoothly on neighborhoods with \(w\ne0\). Indeed all other perturbation terms are \(o(s^{1/5})\) with their local derivatives there, and \(c w^4\) is independent of \(Y,Z\). After \(Y\)-elimination the five simple limiting roots \(w^5=L/(4c)\) exhaust the missing \(5\cdot3^m\) points. At each real limiting critical point of \(U_0\) only one branch is real, and only maxima of \(U_0\) can supply maxima there. Thus in four variables the bounds are **35** for \(k=2\), **23** for \(k=1\), with \(14+5=19\) available in the latter case by the same direct counts. The two perturbation results concern different orders of the pure \(t^4\) coefficient.

## Necessary critical lines under arbitrary perturbation

For \(k=2,m=1\) suppose real quartics \(F_i\to B\) have 41 strict maxima each. Take the generic conditions on \(B\) above, with \(U_0\) having three simple stationary points of distinct values. Perturb the sequence generically preserving all gaps so the leading forms are strictly negative and smooth complex projectively, with 81 simple real points of indices three and four. Then \(U_0\) has negative leading coefficient by evaluating the leading form of \(B\) at \(Y=1,\ x=A_2(0,1)/t\) as \(t\to\infty\) (\(A_2\) is the degree-two part).

Eliminate \(x\) in the homogeneous chart \(t=1\) as above. Write the reduced analytic height as a sum of homogeneous Taylor terms \(S_i(b,h)=\sum S_{ij}(b,h)\) where \(b\) is the projective \(Y\) coordinate. The first nonzero terms of the limit have degrees four and five and are \(\widetilde U_0,\widetilde L\). Translate \(b\) by a number tending to zero to kill the cubic coefficient of \(S_i(b,0)\), possible by its nonzero limiting quartic coefficient. This amounts to an affine shear by a multiple of \(t\). Set
\[
 s_i=\max_{0\le j\le3}\|S_{ij}\|^{1/(4-j)}>0.
\]
Vanishing would give a singular leading form. Pass to a subsequence giving coefficientwise convergence of the following quartics. In the affine chart \(t=v/s_i,\ h=s_i/v\) the reduced height \(h^{-4}S_i(hY,h)\) is
\[
 V_i(Y,v)+h L_i(Y)+O(h^2),\quad
 V_i=\sum_{j=0}^4(v/s_i)^{4-j} S_{ij}(Y,1),\quad L_i=S_{i5}(Y,1).
\]
The remainder is uniformly analytic in \(Y,h\) near bounded \(Y\) and \(h=0\). Here \(L_i\to L,\ V_i\to V\), with \(V(Y,0)=U_0(Y),\ [vY^3]V=0\), and \(V\) depends on \(v\) by normalization. Its fourth homogeneous part is nonpositive by evaluating \(h^{-4}S_i(hY,0)\) for fixed real \(v\ne0,Y\) and passing to the limit.

For every stationary point \(Y_*\) of \(U_0\) which is nonreal or not a maximum, the solution \(Y(v)\) of \(V_Y=0\) through it satisfies \(V(Y(v),v)\equiv U_0(Y_*)\). Indeed eliminate \(Y\) in the actual reduced height with \(v,h\) treated as small independent parameters. The result \(M_i(v,h)\) converges analytically with \(M_{i,h}(0,0)\to L(Y_*)\ne0\). After substitution the derivative is
\[
 M_{i,v}(v,h)-(s_i/v^2)M_{i,h}(v,h).
\]
If the limit at \(h=0\) has first varying order \(j\ge1\), this derivative winds \(j-1\) times on a fixed small circle in \(v\), while on \(|v|=s_i^{2/3}\) the second term dominates with winding \(-2\). The intervening annulus gives \(j+1\ge2\) zeros by the argument principle. These give actual simple stationary points, impossible over a nonreal \(Y_*\). At a real minimum the \(Y\) direction is positive, so each zero must be real with negative reduced second derivative. Each real interval in the annulus admits at most one such crossing, and both inner endpoints have the same derivative sign, that of \(-L(Y_*)\), so at most one interval admits any. This proves constancy.

The branch is a line: the irreducible factor of \(V_Y\) containing the germ divides \(V-U_0(Y_*)\) by the identity theorem for plane curves. This factor is monic up to a constant in \(Y\), since the cubic \(V_Y\) is. At \(v=0\) it can have just one simple root by distinct stationary values. Thus it is linear in \(Y\), and its polynomial solution has growth \(O(1+|v|)\) by the monic cubic of total degree three.

### Pole test for a split line

When \(Y_*\) is a real minimum, shear its critical line to \(Y=0\). Then \(V=c+Y^2(A(v)+YB(v)+aY^2)\) with \(A(0)>0\). One possible further scale, when \(A\) has simple roots \(\alpha<0<\beta\), adds to \(V\) the perturbation
\[
 \eta\,Y\ell_3(v)+\eta^2(J_4(v)+L_*/v),\quad L_*\ne0,
\]
with subscripts bounding degrees. Eliminating \(Y\) off the three poles gives reduced height \(c+\eta^2 K+O(\eta^3)\) with
\(K=J_4+L_*/v-\ell_3^2/(4A)\).
If all three residues are nonzero and the cleared derivative has degree nine and simple roots, this scale cannot saturate. Nonreal roots would lift to nonreal stationary points; roots in the two interior intervals must all be maxima of \(K\) by positive \(Y\) curvature. Since the sign of \(K'\) is the same on both sides of zero, there can be at most one interior root. The following argument rules that out.

Rescale the poles to \(-a,0,1\), \(a>0\), reflecting if needed. At each pole \(p\) the logarithmic derivative of the numerator \(N\) of \(K'\) is
\(\sum_r 1/(p-r)=2\sum_{p'\ne p}1/(p-p')\)
over roots \(r\) and poles \(p'\), since the simple-pole part of a derivative vanishes. Comparison at the two endpoints rules out no interior root: the left side decreases on a root-free interval while the right side is negative at the left and positive at the right. Suppose exactly one interior root lies in \((0,1)\). Put \(q=a/r\) and call its interior value \(Q>a\). The three equations are
\[
 \sum q/(1+q)=2+2a/(a+1),\quad \sum q=2a-2,\quad \sum q/(q-a)=2+2/(a+1).
\]
For exterior roots \(-1<q<a\), write \(u=\sum_{\rm ext} q,\ C=\sum_{\rm ext} q/(1+q)>1\).
Then \(u-C=\sum_{\rm ext}q^2/(1+q)>0\), and \(a>u+2\) since \(Q=2a-2-u>a\). Each exterior \(q\le u-C+1<u\). By the third equation,
\[
 \frac2{a+1}+\frac{(u+2)^2}{a-u-2}
 =\sum_{\rm ext}\frac{q^2}{a-q}
 \le\frac{1+u}{a-u}(u-C),
\]
impossible. This excludes the stated nondegenerate scale. Vanishing residues and further collisions remain unresolved.

## Completing the generic rank-two neighborhood obstruction

**Candidate theorem, 29 December 2026.** The generic \(B\) in the arbitrary-perturbation test above (\(k=2,m=1\)) has a coefficient neighborhood throughout which four-variable quartics have at most **40** strict maxima. Here one needs only the hypotheses on \(U_0,L\) in that test and the stated form of \(B\). This is a local exclusion, not a global quartic bound. The argument below supersedes the unresolved degeneracies in the preliminary pole test.

Argue by contradiction using \(F_i,s_i,V_i,V\) of that test. The three stationary points of \(U_0\) must be real. Otherwise the two nonreal ones give two distinct constant-value stationary lines of \(V\). They cannot intersect, even over the complex numbers, since their values differ. Their slopes are therefore equal, and real by conjugation. Shear them to parallel constant \(Y\)'s. The polynomial \(V_v\), of degree at most three in \(Y\), has both as double roots since \(V_Y\) also vanishes along each. Thus \(V\) is independent of \(v\) in this shear. Its original \(vY^3\) coefficient then forces zero shear, contradicting normalization.

There is consequently a real minimum of \(U_0\). Translate it to zero and shear its stationary line to \(Y=0\), applying the same changes to the approximants. The actual reduced heights in the variables \(Y,v\) now have the form
\[
 \Phi_i=V_i(Y,v)+(s_i/v)L_i(Y,v)+O((s_i/v)^2),\qquad
 V=c+Y^2(A(v)+B_1(v)Y+aY^2).
\]
Here \(a<0,\ A(0)>0\), \(B_1\) is at most linear and \(A\) at most quadratic. The remainder is analytic on bounded sets after treating \(s_i/v\) independently, and \(L_i(0,0)\) tends to the nonzero value of \(L\) at the old minimum. For later large-\(v\) use, before the affine change the analytic remainder depended only on \(Y,s_i/v\). After an affine change \(Y_{\rm old}=Y+p_i+q_i v\), it comes by substituting \(Y_{\rm old}\) there. In particular if the limiting shear is zero one must keep track of any subsequent small shears.

By nonpositivity of \(V_4\), the quadratic coefficient of \(A\) is nonpositive and if zero, \(B_1\) is constant. In this latter case the original \(vY^3\) normalization forces the limiting shear to vanish by comparing fourth parts. Then \(A\) must vary linearly. Thus either \(A\) is concave quadratic with simple zeros \(\alpha<0<\beta\), or we can reverse and dilate \(v\) to set \(A=a_0(1+v)\), \(a_0>0\). A constant dilation or reversal is absorbed into the coefficient \(L_i\) and the analytic remainder.

### Local rules for scaled limits

All limiting arguments below are analytic on complex neighborhoods of the specified finite points. In particular the following restrictions hold for a limit after positive height rescaling, nonsingular real coordinate changes and elimination of negative or invertible Hessian blocks, as long as the eliminated \(x\)-block is negative at real points.

* A one-variable reduced derivative cannot have a nonreal isolated zero. By local multiplicity conservation it would give nonreal critical points of \(F_i\). Where the remaining eliminated \(Y\)-direction is positive, any real zero must be simple with negative second derivative. Indeed all nearby critical points are simple and real, and at each there can be just one positive direction. Multiple zeros would force consecutive downward crossings of a real derivative.
* For a limiting height \(A(v)W^2+e(v)W+J(v)\) at a simple real zero of \(A\) where \(e\) vanishes, let \(K=J-e^2/(4A)\), analytic there. If \(K\) is nonconstant it cannot be strictly increasing **into** the side \(A>0\) near that point. This includes a derivative tending to zero at the endpoint.

Here is a proof of the second rule. Shift \(W\) analytically and put \(r=A(v)\), reducing to \(rW^2+f(r)\) with \(f'(r)>0\) for small \(r>0\). If \(f'(0)>0\), the two points \(r=0,\ W^2=-f'(0)\) are simple and nonreal, impossible. Otherwise let \(k\ge1\) be the vanishing order of \(f'\). Nearby analytic functions, after small real analytic coordinate changes, have the form
\[
 rW^2+f_i(r)+b_i W,\qquad f_i\longrightarrow f .
\]
For completeness, take the Banach algebra of power series with absolutely summable coefficients weighted by a fixed small polydisk radius, strictly smaller than a common domain of analytic convergence. Compose the fixed \(rW^2+f(r)\) with coordinate maps close to the identity and add a polynomial in the new coordinates \(\sum_{j=0}^k c_j r^j+bW\). This map into the algebra is analytic, by the extra convergence radius of \(f\). Its differential at identity has a bounded right inverse: use the generators \(W^2+f',2rW,1,r,\ldots,r^k,W\). To divide a series subtract its part divisible by \(W^2\) using \(W^2+f'\); the added \(W\)-dependent terms are divisible by \(rW\). Remove all mixed terms likewise, then use \(r f'=r(W^2+f')-W(2rW)/2\) to remove pure powers from degree \(k+1\) on, dividing by the unit \(f'/r^k\). These linear divisions are bounded on the chosen disk. Restrict to the right inverse's image and apply the inverse function theorem. The maps are invertible on a smaller neighborhood by derivative convergence. This proves the normal form with real coefficients.

For \(b_i\ne0\) eliminate \(W=-b_i/(2r)\). The numerator \(r^2 f_i'(r)+b_i^2/4\) has \(k+2\) nearby zeros counted with multiplicity. All lift to small \(W\) since \(W^2=-f_i'(r)\). They are simple and real and none can be positive: the derivative is positive near \(0+\) and at a fixed small positive endpoint, with only downward crossings permitted between. But all roots negative tending to zero contradict the vanishing linear coefficient. Indeed the logarithmic derivative at zero is the sum of their negative reciprocals plus a bounded term from the residual unit by analytic division on a fixed circle. If \(b_i=0\), simplicity and reality at \(r=0\) require \(f_i'(0)<0\), forcing a forbidden upward crossing on \(r>0\). This proves the rule.

### First splitting scale

Write the polynomial part, allowing further small affine translations of \(Y\), as
\[
 V_i=C_i+J_i(v)+l_i(v)Y+A_i(v)Y^2+B_i(v)Y^3+a_iY^4,\quad J_i(0)=0 .
\]
Choose translations \(Y_{\rm old}=Y+p_i+q_i v\) (including the initial translation and shear) so that \(l_i\) has degree at most one for quadratic \(A\), and has only constant and cubic terms for linear \(A\). Indeed the differential on the linear coefficient is addition of \(2A(v)(\Delta p+\Delta q\,v)\). The two highest coefficients, respectively the coefficients of degrees one and two, give an invertible matrix.

**Convention needed for large \(v\).** Make these translations before taking the four-jet in the projective chart. Thus \(b=hY_{\rm old}=h(Y+p_i)+s_iq_i\) (with the constant dilation absorbed in \(q_i\)). Taylor-expand \(S_i\) at this translated center in \(hY,h\). This makes the displayed polynomial part exact up to a tail \((s_i/v)L_i(Y)+O((s_i/v)^2)\) analytic in \(Y,s_i/v\) independently of \(v\), with \(L_i(0)\) tending to a nonzero number. To verify the normalization still works, a homogeneous term of order \(j\ge5\) before translation contributes to the polynomial part only through powers of \(s_i q_i\) of order at least \(j-4\). After division by \(h^4\) and substitution \(h=s_i/v\) these coefficients carry \(s_i^{j-4}\) times bounded polynomials in the translation parameters. The sum is \(O(s_i)\) with parameter derivatives, by uniform analyticity. Thus the normalized maps converge with derivatives to the affine changes of \(V\), and the same implicit function argument applies. In particular the tail at \(Y=0\) has leading coefficient tending to the old \(L\) evaluated at the translated minimum, times the fixed nonzero dilation factor.

Put \(\eta_i=\sqrt{\max(\|J_i\|,\|l_i\|^2,s_i)}\), which tends to zero. Set \(Y=\eta_i W\), subtract \(C_i\) and divide by \(\eta_i^2\). On bounded sets off \(v=0\) a subsequential limit is
\[
 A(v)W^2+l(v)W+J(v)+\lambda/v,\qquad
 K(v)=J(v)+\lambda/v-l(v)^2/(4A(v)).
\]
Here \(l,J,\lambda\) are limits of \(l_i/\eta_i,J_i/\eta_i^2,s_i L_i(0)/\eta_i^2\); at least one is nonzero. The reduced \(K\) is nonconstant. Indeed if constant, then \(\lambda=0\) and \(A\mid l^2\). In the quadratic case this forces \(l=0\); in the linear case a nonzero cubic term would make the quotient degree five, and a nonzero constant cannot be divisible by \(A\). Then also \(J=0\), impossible.

In fact \(\lambda\ne0\). Otherwise put \(\sigma_i=s_i/\eta_i^2\to0\). The rescaled height is jointly analytic in \(W,v,\sigma_i/v\) near \(v=0\), with the coefficient of \(\sigma_i/v\) tending to a nonzero constant. The quadratic \(A(0)W^2+l(0)W\) has a minimum. Applying the same annulus argument as for the forced critical line, with \(\sigma_i\) replacing \(s_i\), would force \(K\) constant near zero.

If \(A\) has two roots, the three-pole argument above applies whenever both endpoint residues survive. That argument works for any degree of the cleared numerator, since it uses only logarithmic derivatives at the poles. Its roots are all real and those inside the positive interval are simple downward crossings by the local rules. If just one endpoint residue survives, at least one root must lie strictly between this endpoint and zero. Indeed for a derivative with just two simple poles in the original function, the logarithmic derivatives of the cleared numerator at the poles are respectively \(-2/\mathrm{gap}\) and \(2/\mathrm{gap}\), impossible without an intervening root. That root must be a downward crossing. Since the signs near zero are the same on both sides, on the other interval \(K\) must increase into the interval from the missing endpoint. This contradicts the second local rule. If neither residue survives, the common derivative sign near zero similarly forces an increase into the interval at one endpoint. This excludes quadratic \(A\).

### The linear case and a possible cancellation

Now \(A=a_0(1+v)\). If the pole at \(-1\) survives, the same two-pole test forces one downward crossing on \((-1,0)\), and there is none on \((0,\infty)\). Hence \(\lambda>0\). Write \(s=-1/r\) for each root of the derivative numerator. There is one \(s>1\) and all others lie in \((0,1)\). The two logarithmic derivatives give \(\sum s=2,\ \sum s/(s-1)=2\). For the others this implies
\[
 \sum_{\rm other} s/(1-s)=u/(1-u),\qquad u=\sum_{\rm other}s<1.
\]
Strict superadditivity permits at most one other term. Thus the polynomial part of \(K\) is constant, since a varying one gives derivative numerator degree at least four.

If the pole at \(-1\) disappears, the second local rule forces negative derivative immediately to its right. There can be no crossing on \((-1,0)\), and then none on \((0,\infty)\), so \(\lambda>0\) again. All derivative numerator roots would be negative, impossible for a nonconstant polynomial part because the numerator has zero linear coefficient and nonzero constant term. Consequently, in either case
\[
 K=\text{constant}+\lambda/v-c/(v+1),\qquad 0\le c\le\lambda .
\]
Here the upper bound follows from the derivative sign on the positive half-line. In particular \(l\) is constant and \(J=0\), since a cubic term in \(l\) would produce degree five. The next scale is needed even when \(\lambda=c\).

### A second scale at infinity

Write
\[
 A_i(v)=h_i(v+\alpha_i)(1-d_i v),\quad
 h_i\to a_0,\quad \alpha_i\to1,\quad d_i\to0,\qquad
 l_i/\eta_i=r_i+g_i v^3,\quad g_i\to0 .
\]
Use \(T_i=J_i/\eta_i^2\) and \(\lambda_i=s_i L_i(0)/\eta_i^2\). Removing the simple pole at \(-\alpha_i\) gives the exact identity
\[
 K_i=T_i+\lambda_i/v-\frac{(r_i+g_i v^3)^2}{4A_i}
 =\lambda_i/v-\frac{c_i}{v+\alpha_i}+b_i+
       \frac{\sum_{j=1}^5 e_{ij}v^j}{1-d_i v},
\]
where \(c_i\to c,\ e_{ij}\to0\). Indeed \(c_i=(r_i-g_i\alpha_i^3)^2/[4h_i(1+d_i\alpha_i)]\). The quotient is obtained by polynomial division, so convergence also holds when \(d_i=0\).

Let \(R=R_i\ge1\) be the first radius where either
\[
 |d_i|R=1,\qquad\text{or}\qquad
 \max_{1\le j\le5}|e_{ij}|R^{j+1}=\delta_i(R):=\max(|\lambda_i-c_i|,1/R).
\]
The radius is finite: if \(d_i=e_{ij}=0\) identically, comparison of degree five gives \(g_i=0\) and then \(T_i=0\), impossible since the coefficient of \(v^4\) is strictly negative by the projective leading sign at the translated center. We have \(R_i\to\infty\). Abbreviate \(\delta_i=\delta_i(R_i)\). The \(1/R\) term ensures that cancellation of the two first residues does not erase their next Laurent coefficient.

We need the coefficient bounds
\[
 |g_i|R^3=O(1),\qquad
 \max_{1\le j\le4}|[v^j]T_i|R^{j+1}=O(1).
\]
For clarity put \(G=|g_i|R^3\). The polynomial
\[
 N_i=\frac{(r_i+g_i v^3)^2/(4h_i)-c_i(1-d_i v)}{v+\alpha_i}
\]
has coefficients of orders \(O(g_i^2)\) in degrees three through five and \(O(|g_i|+g_i^2)\) in degrees one and two, and \(O(|g_i|+g_i^2+|d_i|)\) in degree zero, by division from the top. Here \([v^0]N_i=c_i d_i-\alpha_i[v^1]N_i\). The extra \(O(|d_i|)\) term enters the degree-one comparison multiplied by \(d_i\), costing \(O(d_i^2 R^2)=O(1)\) after rescaling. Comparing
\[
 (1-d_i v)T_i-N_i=b_i(1-d_i v)+\sum_{j=1}^5e_{ij} v^j
\]
in degrees zero through four in increasing order, using \(|d_i|R\le1\), gives the second displayed quantity bounded by \(O(1+G+G^2/R)\). The degree-five equation then gives \(G^2=O(1+G+G^2/R)\), proving both bounds.

After a subsequence \(d_iR\to d\in[0,1]\). For the lower bound on this limit, recall the strict leading sign evaluated in the projectively translated chart at \(h=0\). Evaluate there at \(b=\pm s_i/R\) in the new coordinates, absorbing any fixed dilation into the scale. Equivalently evaluate the fourth part of \(V_i\) at \((Y,v)=(\pm1/R,1)\), with tail \(O(s_i/R^5)\) by Taylor's formula. Averaging gives
\[
 [v^4]J_i-h_i d_i/R^2+a_i/R^4+O(s_i/R^5)\le0 .
\]
Since \([v^4]J_i=O(\eta_i^2/R^5)\), a negative limiting \(d\) is impossible.

On writing \(v=Rw\) and taking subsequential coefficient limits, we obtain
\[
 \frac{R}{\delta_i}(K_i(Rw)-b_i)\ \longrightarrow\
 K_\infty(w)=\frac{p}{w}+\frac{q}{w^2}+
               \frac{\sum_{j=1}^5 e_j w^j}{1-dw}
\]
off the indicated singularities. Here \(p=\lim(\lambda_i-c_i)/\delta_i,\ q=\lim c_i\alpha_i/(R\delta_i)\ge0\). At least one of \(|p|,q\) is nonzero: if the \(1/R\) scale dominates and \(c_i\to0\), then \(\lambda_i\to\lambda>0\), a contradiction. By the scale choice either \(d=1\) or some \(|e_j|=1\).

We check that the local rules apply to this limiting derivative. In the height \(\Phi_i\) put \(Y=\eta_i W/R\), \(v=Rw\), subtract \(C_i\) and multiply by \(R/\eta_i^2\). On bounded complex neighborhoods with \(w\ne0\) this gives
\[
 \frac{A_i(Rw)}R W^2+(r_i+g_i R^3 w^3) W+ R T_i(Rw)+\lambda_i/w+o(\delta_i).
\]
Indeed the cubic and quartic errors are \(O(\eta_i/R+\eta_i^2/R^3)\); the \(Y\)-dependence of \(L_i\) and the analytic tail contribute \(O((\eta_i+s_i)/R)\). These are little-oh even when \(\delta_i=1/R\). Away from the zeros of \(w(1-dw)\), eliminating \(W\) gives exactly \(R K_i(Rw)+o(\delta_i)\) with derivatives, by local inversion and boundedness of the stationary solution of the displayed quadratic. Thus all zeros of \(K_\infty'\) away from those zeros must be real. On \(0<w<1/d\) (the whole positive axis if \(d=0\)) its derivative is strictly negative. To see this, start at a fixed positive \(v\) where \(K'(v)<0\), and continue the same real stationary branch in \(Y\) up to \(v=Rw_0\) for each fixed \(0<w_0<1/d\). Throughout, \(A_i(v)\) is comparable to \(1+v\) and the linear coefficient of \(Y\) is \(O(\eta_i)\). There is a unique small solution \(Y=O(\eta_i/(1+v))\) with positive second derivative by the linear term of the \(Y\)-equation dominating the nonlinear error on a sufficiently large constant multiple of this interval. Indeed \(B_i(v)=O(1+v)\), and the tail derivatives are \(O(s_i/v)\). The reduced derivative cannot cross up, so remains negative. Its limit is nonpositive, and even a tangency to zero is excluded by the local rule. In particular if \(q=0\) then \(p>0\).

Suppose \(d>0\) and put \(\beta=1/d\). A removable pole at \(\beta\) is impossible by the second local rule. Here are the details to justify using it even at the smaller height scale \(\delta_i\). In the last quadratic put \(a_i^*(w)=A_i(Rw)/R,\ b_i^*(w)=r_i+g_i R^3w^3,\ \beta_i=1/(d_i R)\). Shift \(W\) by \(-(b_i^*(w)-b_i^*(\beta_i))/(2a_i^*(w))\), uniformly analytic near \(\beta\). The remaining linear coefficient is \(b_i^*(\beta_i)=O(\sqrt{\delta_i})\) by the residue of \(R K_i(Rw)\), since \((a_i^*)'(\beta_i)\) stays away from zero. Now put the shifted variable equal to \(\sqrt{\delta_i}\,Z\); subtract \(R b_i\) from the height and divide by \(\delta_i\). The analytic errors still tend to zero. The new constant term converges analytically near \(\beta\) by convergence on a small circle and Cauchy's formula: there it equals the normalized \(K_i\) expression plus \(b_i^*(\beta_i)^2/(4\delta_i a_i^*(w))\) up to vanishing error. If the limit pole is removable the last numerator tends to zero by the same residue comparison. The limiting height is then \(h_* w(1-dw) Z^2+K_\infty(w)\), \(h_*=\lim h_i>0\). The coefficient of \(Z^2\) is positive to the left, and \(K_\infty\) increases into that side. This is forbidden, including when \(K_\infty'(\beta)=0\).

### Final pole contradiction

If \(d=0\), \(K_\infty\) has a nonconstant polynomial part by the scale choice. Its derivative numerator has all roots strictly negative. For a simple pole of \(K_\infty\) the numerator has no linear term, impossible. For a double pole the degree is at least three and the quadratic coefficient vanishes, also impossible since all roots are strictly negative.

If \(d>0\), the pole at \(\beta\) is present. A simple pole at zero is impossible by the two-pole logarithmic derivative test because there are no roots in \((0,\beta)\). For a double pole at zero put \(T=\beta p/(2q)\). Write \(N=w^3(w-\beta)^2 K_\infty'\), and for each of its roots \(r\) set \(z=-\beta/r\in(-1,\infty)\). The logarithmic derivative at \(\beta\) and the Taylor expansion \(N=(w-\beta)^2(-2q-pw+O(w^3))\) at zero give
\[
 \sum z=T-2,\qquad \sum z^2=T^2+2,\qquad \sum z/(1+z)=3 .
\]
Consequently \(\sum z^2/(1+z)=T-5>0\), and each \(z\le T-4\). But then \(\sum z^2\le (T-3)(T-5)<T^2+2\), a contradiction. This finishes the claimed neighborhood exclusion.


The arbitrary-perturbation argument for \(m=1\) works unchanged for every \(k\ge1\), with ambient dimension \(k+2\) and the excluded count \((3^{k+2}+1)/2\). The eliminated block is still negative definite of dimension \(k\) and saturation still permits only one positive Hessian direction. Thanks to reviewers 14 and 15 for checks including the degree-zero correction to \(N_i\).

### Two residual variables

The analogous neighborhood exclusion holds for \(k\ge1,\ m=2\), now at the count \((3^{k+3}+1)/2\). Require regularity of the complex projective top of \(U_0\), nine simple complex stationary points of distinct values, no three collinear, and \(L\) nonzero there. Noncollinearity is generic since specifying a line and three points costs five parameters while the six first derivatives there are freely prescribable by a quartic. One prescribes the tangential derivative by a cubic and the normal one independently by another cubic.

In the same projective elimination now use \(b\in\mathbb R^2\) and normalize by killing the orthogonal projection of the pure cubic onto the span of the two partials of \(U_{0,4}\). These are linearly independent by regularity, so translations in \(b\) have invertible differential onto that span. The annulus proof applies to each nonreal stationary point and each real nonmaximum of \(U_0\). A real nonmaximum already has at least one positive direction in the \(Y\)-block and saturation still permits at most one in total. We obtain the same constant-value germs for \(V\).

These are again stationary lines. The two equations \(V_Y=0\) have no point in the projective \(Y\)-directions at infinity for any fixed complex \(v\), by the regular top of \(U_0\). Their solutions are \(O(1+|v|)\) by rescaling an allegedly unbounded ratio. Hence the irreducible curve component of any designated germ projects properly and finitely to the \(v\)-line. At zero there is just one point by distinct critical values and the constant-value identity on the curve, unramified by the simple Hessian. Thus the projection has degree one (use the normalization of the curve). Its entire coordinate functions have linear growth, hence are affine.

Include all nonreal and all real nonmaximum stationary points. There are at least four designated lines by the planar maximum bound. They are disjoint even over \(\mathbb C\), because their constant values differ. Each has direction \((w,1)\) for a slope \(w\in\mathbb C^2\).

If two directions differ, choose complex affine coordinates \((x,y,z)\) with these skew lines the \(x\)-axis at \(y=z=0\) and the \(y\)-parallel line at \(x=0,z=1\). The degree in each of \(x,y\) separately is at most two: the pure fourth term and entire affine coefficient of the cube vanish by the value and the transverse derivatives along the corresponding line. Thus \(V|_{z=0}=c_1+y^2 p(x)\) by stationarity on the first line. Every critical point of this restriction has value \(c_1\) by the \(y\) derivative. No other stationary line of distinct value meets this plane. Hence all directions are parallel to this plane.

The slopes in the original coordinates thus belong to one affine line, defined over the reals by conjugation invariance of the designated set. Each direction is singular for \(V_4\) by stationarity. Three distinct slopes would therefore force the restriction of \(V_4\) to their projective line to vanish identically, by three double zeros. Since \(V_4\le0\) on real directions, its gradient would vanish everywhere on that real line, contradicting regularity of \(U_{0,4}\) at the point in \(v=0\). So at most two slopes occur.

If two slopes occur, neither group can have three members. Indeed shear that slope to zero. In the resulting coordinates
\(V=U_0+v B_3(Y)+v^2 C_2(Y)\)
since the degree along a stationary direction is at most two. Both coefficients have zero value and gradient at all points in this group. Three noncollinear points give \(C_2=0\), so in the adapted skew-line coordinates above \(V\) has degree at most one in \(x\) and two in \(y\). This again makes the top form identically zero on their direction plane, impossible.

The only remaining split is two and two. Shear the first slope to zero as before. On the joining line \(D\) of the first two points in the \(Y\)-plane, \(B_3,C_2\) both vanish identically by two double zeros. Thus \(V|_{D\times\mathbb C}=U_0|_D\). If the other slope is transverse to \(D\), its two lines meet this plane, giving two more stationary values of \(U_0|_D\). A univariate quartic cannot have four distinct stationary values. If instead the other slope is parallel to \(D\), the restriction along that direction has degree at most two even after translation. Within the plane \(D\times\mathbb C\) this would make \(U_0|_D\) have degree at most two despite two distinct stationary values.

Finally if all slopes coincide, the shear gives \(C_2=0\) and \(B_3\) vanishes on every line joining two of at least four points in general position. Thus \(B_3=0\) as well. The original projection condition forces the common shear to be zero since translating \(Y\) by a multiple of \(v\) contributes the corresponding directional derivative of \(U_{0,4}\) to the pure cubic coefficient of \(v\). This contradicts nontrivial dependence on \(v\) and completes the extension.

## Constructive alternative with a nonzero denominator at the center

In contrast to the neighborhood test, allow a fixed \(d>0\). Take \(x\in\mathbb R^k\), \(Y\in\mathbb R\), and
\[
 R=P(x,Y)+\frac{(x\cdot A(x,Y)+q(Y))^2}{d+|x|^2},
\]
with \(P,A,q\) of degrees at most four, two, two. Write \([Y^4]P=-p,\ [Y^2]A=a,\ [Y^2]q=c_0\). Assume \(p>|a|^2\). Every finite collection of strict maxima lifts to a quartic in \(k+2\) variables with **three extra maxima**. For \(k=2\) this gives a sufficient target of 38 in this rational family and also proves that 38 is an upper bound for it. The construction does not show that this target is attained.

Start with
\[
 F=P+2t(x\cdot A+q)-t^2(d+|x|^2).
\]
For a small positive \(\rho\), set \(\rho Y=y,\ \rho^2t=v\), leaving \(x\) fixed. The scaled height \(\rho^4 F\) tends smoothly to
\[
 -p y^4+2v(x\cdot a+c_0)y^2-v^2(d+|x|^2).
\]
Eliminate \(x=a y^2/v\) at \(v\ne0\), with negative Hessian. By positive dilations of \(y,v\) the result becomes \(-y^4+c v y^2-v^2\) for some real \(c\), reusing variable names. Every extra monomial in \(y,v\) of ordinary degree at most four and weighted degree strictly greater than four (weights one and two) can be prescribed freely: undo these dilations and the coordinate scaling and multiply by \(\rho^{-4}\). This adds coefficients tending to zero in \(F\).

In the chart \(z=y/v\) prescribe the resulting height
\[
 T=-v^2+v^3(cz^2+z-\epsilon)-v^4\big((z^2-\delta^2)^2+\delta^6\big),
 \qquad 0<\delta\ll\epsilon\ll1 .
\]
All added terms satisfy the weight condition. First take \(\delta=0\), \(z=\epsilon Z,\ v=\epsilon^{-3} W\). Then \(\epsilon^8 T\) tends to
\[
 W^3(Z-1)-W^4 Z^4.
\]
Eliminating \(W=3(Z-1)/(4Z^4)\) near \(Z=3/2\) gives a positive constant times \((Z-1)^4/Z^{12}\) with a simple maximum there and negative \(W\) curvature. Fix small \(\epsilon\) and restore \(\delta>0\). This maximum persists and there are two others: at \(z=\pm\delta+\delta^2 Z,\ v=\delta^{-6}W\) the functions \(\delta^{18}T\) tend to
\[
 -\epsilon W^3-(4Z^2+1)W^4 ,
\]
with a Morse maximum at \(Z=0,\ W=-3\epsilon/4\). The three charts are separated in order of choices. All three points have nonzero \(v\), so they lift back through the eliminated \(x\) block, then persist as \(\rho\downarrow0\). The bounded strict witnesses persist as gaps and a final generic perturbation gives Morse maxima throughout.

The rational finite count for generic coefficients is \(3^{k+2}-6\) if also \(c_0^2\ne d(p-|a|^2)\). In the pure \(t\)-chart at infinity eliminate \(x\) as before. The reduced expansion in \(Y,h\) has leading weighted term (weights one and two)
\[
 -(p-|a|^2)Y^4+2c_0Y^2h-dh^2.
\]
This follows by \(x=aY^2+\) terms of higher weight. Thus the \(Y\) gradient and the homogenized \(t\) equation have initial weighted terms
\[
 -4(p-|a|^2)Y^3+4c_0Yh,\qquad 2c_0Y^2h-2dh^2
\]
by ordinary Euler homogeneity for the second equation. They meet only at zero. Replacing \(h\) by \(w^2\) gives ordinary initial degrees three and four, hence multiplicity twelve after substitution or six before it, since the power series ring in \(Y,w\) is free of rank two over that in \(Y,h\). All other points at infinity are excluded generically by the same incidence count as for the nonsingular denominator, using \(P\) freely. The affine common set \(d+|x|^2=x\cdot A+q=0\) is generically codimension two and is avoided by generic linear changes of \(P\). This leaves \(3^{k+2}-6\) simple points in the rational problem. In particular the four-variable target would use 75 affine points before the escape construction.

## A rigidity obstruction to inserting the twelve-maximum profile

The preceding escape needs a top quartic with a real projective zero at which the homogeneous Hessian has rank two. Indeed in the pure \(t\) direction the only second-order terms are \(-t^2|x|^2\) for \(k=2\). For saturation this top quartic must be nonpositive. If it were positive somewhere, that property would persist in the escaping lift, contrary to the component bound with a positive direction in [15-higher](../proofs/15-higher.md).

Here is an obstruction allowing perturbations **without any symmetry** at the scale used by [12-thirtyeight](../proofs/12-thirtyeight.md). In the following statement all heights are homogeneous degree four in four real variables, \(z\) denoting two real variables in complex notation. Let \(s\downarrow0\) along any sequence and
\[
 f_s(x,y,z)=P_s(x,sy,z),\qquad P_s\le0,\qquad
 P_s\longrightarrow P,\qquad P(x,0,z)=-|z^2-x\bar z|^2 .
\]
Convergence means coefficient convergence. Boundedness of the coefficients would suffice after passing to subsequences with the stated restriction at zero. At \(x=1\), eliminate \(z\) near each \(\omega^3=1\) by the nonsingular negative \(z\)-block. Denote the three reduced heights of \(P_s(1,v,z)\) by \(H_{s,\omega}(v)\). Assume that at each fixed real \(y\)
\[
 s^{-6}H_{s,\omega}(sy)\longrightarrow h_\omega(y),
\]
where each limit is a sextic with negative leading coefficient and **strictly negative everywhere**. Then for small \(s\), every real projective zero of \(f_s\), if any, has Hessian of rank at least three. Thus the rank-two input is impossible in this regime.

For the threefold construction the hypotheses on the scales are natural. Set \(s=\sqrt\delta\), normalize by \(z=(3/4)(u+iv_{\rm old})\) and multiply the height by \((3/4)^4\). The leading quartic of the construction has bounded coefficients after \(y\mapsto y/s\), with the stated slice. The radial expansion at fixed \(x=1\) uses \(D=1+h^2 y^2\) in that leading part, where \(h^2=\delta/\lambda\). The limiting sextic is a positive multiple of
\[
 -2.00000875+3(y^2-2)-(y^2-2)^3.
\]
It is strictly negative since \(3u-u^3\le2\) on \(u\ge-2\). The obstruction applies also to unrelated coefficients and different limits on the three branches under the displayed assumptions. It leaves open other scales or different profiles.

### Determination of the limiting quartic

Write \(Q=z^2-x\bar z,\ A=|z|^2-x^2\). The three limiting critical branches of \(P\) have reduced heights vanishing through order five in \(v\), with strictly negative sixth coefficient. In fact the implicit branches converge smoothly on a uniform neighborhood, and the degree-six Taylor polynomial of \(s^{-6}H_{s,\omega}(sy)\) differs from that function by \(O(s)\) at each fixed \(y\). Evaluating at seven distinct \(y\) gives convergence of all coefficients by interpolation.

The coefficient of \(v\) in \(P\) is a cubic vanishing at \((x,z)=(1,0),(1,\omega)\) for all three roots, by nonpositivity. It is \(-2\operatorname{Re}(\bar Q L)\) with \(L\) complex linear in real variables \(x,z\). Indeed these four point conditions are independent by the absence of three collinear points, leaving dimension six. The six products of the two real quadrics with linear forms are independent since the quadrics are relatively prime (their common projective locus is finite). By translating \(x,z\) by real and complex multiples of \(v\), respectively, arrange
\(L=l x+i h\bar z\)
with \(h\) real. The change adds \(2b z-a\bar z-x\bar b\) to \(L\) for shifts \(x\mapsto x+av,\ z\mapsto z+bv\). The vanishing orders persist, since on the section \(x=1\) homogeneity just reparametrizes \(v\) by \(v/(1+av)\) and scales the reduced height by \((1+av)^4\).

After completing the square, the residual quadratic multiplying \(v^2\) vanishes at all three \((1,\omega)\), by eliminating \(Q+vL\) to first order. Thus it is a combination of \(A,\operatorname{Re}Q,\operatorname{Im}Q\) by independence and dimension. Absorb the last two into the square to get
\[
 P=-|Q+vL+v^2 B|^2+c v^2 A+v^3 M(x,z)+k v^4,
\]
where \(B\) is complex constant, \(M\) real linear. At \((1,0)\) eliminating the complex square gives \(-cv^2+O(v^3)\), so \(c\ge0\). If \(c=0\), vanishing through degree three on the three branches gives \(M=0\), then \(k=0\) by degree four. The reduced heights would be identically zero, impossible. Hence \(c>0\).

At \(x=1,\ z=\omega(1+u+i w)\) write \(a+i b=l\omega\), \(B_R+i B_I=B\omega\). Dividing the expression inside the square by \(\omega^2\) gives
\[
 W=u+u^2-w^2+v(a+h w)+v^2 B_R
 +i\big(3w+2uw+v(b+h+h u)+v^2 B_I\big).
\]
Stationarity gives \(W=O(v^2)\), so \(u=-av+O(v^2),\ w=-(b+h)v/3+O(v^2)\). The cubic coefficient then forces \(M(1,\omega)=2ca\), hence \(M=2c\operatorname{Re}(lz)\). Completing the real square once more yields the exact expression
\[
 P=-|W-cv^2|^2+(c^2+k-2cB_R)v^4
 +c v^2(-u^2+3w^2+2v(au-(b+h)w)).
\]
The stationarity equations now imply \(W=cv^2+O(v^3)\). Thus the fourth coefficient is \(c^2+k+c[-2B_R-3a^2+(b+h)^2]\). Its vanishing for all \(\omega\) gives
\[
 B=-\bar l^{\,2}-i h l,\qquad k=c(|l|^2-h^2-c).
\]
Indeed \(B_R=-a^2+b^2+hb\) has mean zero over the three roots and fixes \(B\) uniquely. Substituting this and \(B_I=2ab-ha\) into the formula for \(W\), the second coefficients in \(u,w\) are
\[
 u_2=c+(-8b^2-4hb+4h^2)/9,\qquad
 w_2=(-8ab+4ha)/9 .
\]
The fifth coefficient of the reduced height is therefore
\(4c(au_2-(b+h)w_2)=4c^2a\).
It must vanish for every \(\omega\), forcing \(l=0\).

### Excluding all possible flat directions

Consequently, in the shifted coordinates,
\[
 P=-|z^2-(x-i h v)\bar z|^2
       +c v^2(|z|^2-x^2-h^2v^2)-c^2 v^4.
\]
For \(r=|z|,\ d=(x^2+h^2v^2)^{1/2}\) this is bounded above by
\[
 -[r(r-d)-cv^2]^2-cv^2(r-d)^2 .
\]
Thus all real projective zeros have \(v=0\). At \((x,v,z)=(1,0,0)\) the transverse Hessian has rank three by the invertible square block and the reduced term \(-cv^2\). Rank at least three persists in a neighborhood, also in the original coordinates.

At the other three zeros use the original coordinates. Any real zero of \(P_s\) approaching one of these, normalized to \(x=1\), is stationary in \(z\) by nonpositivity and hence lies on the corresponding branch. If \(v/s\) stays bounded along a subsequence, the strictly negative limit on compact intervals excludes it by the Taylor interpolation above. If \(|v|/s\to\infty\) with \(v\to0\), divide the branch height by \(v^6\). The Taylor coefficients of degrees \(j<6\) were \(O(s^{6-j})\), so this quotient tends to the strictly negative leading coefficient of \(h_\omega\). This also excludes zeros. Compactness and invariance of Hessian rank under the invertible coordinate scale for each \(s>0\) prove the claim.

### Necessary strictness for the rank-two target

Assume 38 strict maxima of the rational input with \(k=2\). Then
\[
 c_0^2<d(p-|a|^2)
\]
and the pure \(t\) point is the **only** real projective zero of the nonpositive top form of \(F\).

First, the reverse strict inequality gives \(|c|>2\) in the escaping chart, and we can reverse \(v\) to take \(c>2\) before prescribing its perturbations. Already at \(\epsilon=\delta=0\), the height
\[
 -y^4+c v y^2-(1-y)v^2
\]
has a maximum at finite \(y<0,\ v>0\). Eliminate \(v=cy^2/[2(1-y)]\) to get \(y^4(c^2/[4(1-y)]-1)\), positive near zero on the left and negative at large negative \(y\). The interior maximum is strict by analyticity. It persists as a boundary gap, separate from the three diverging charts, for the same successive small choices as before. Four extra maxima contradict the bound. Equality is excluded by perturbing \(c_0\) slightly into the forbidden range while retaining the 38 boundary gaps. Throughout these arguments a finite collection of disjoint open sets with compact closures and values strictly above their boundary maxima suffices, as in the lift.

Now put \(X=(x,Y)\). At infinity with \(|x|/|X|\to0\) the quotient \(R/|X|^4\) has strictly negative upper limit, by
\[
 (x\cdot a+c_0)^2/(d+|x|^2)\le |a|^2+c_0^2/d<p
\]
and the uniform lower-order errors after division by \(\sqrt{d+|x|^2}\,|X|^2\). Elsewhere its limiting fourth term on directions \(X\) with \(x\ne0\) is the maximum in \(t\) of \(F_4(X,t)\), hence nonpositive. Any further projective zero has \(x\ne0\) since \(F_4(0,Y,t)=-pY^4\). Along its projected ray the rational height has zero fourth coefficient. By reversal of the ray and an arbitrarily small cubic change to \(P\), make the third coefficient strictly positive. Consequently values arbitrarily high occur outside a fixed ball enclosing the 38 witnesses. After choosing an exterior value strictly exceeding the maximum on the sphere bounding that ball, subtract a sufficiently small positive multiple of \(|X|^4\). This retains the gaps and strict exterior comparison, and now the height tends to minus infinity uniformly by the directional bounds. An exterior annulus provides one more boundary gap. The three additional escaping maxima again contradict the bound.

In particular a linear symmetry of this lift must preserve the pure \(t\) direction. If the threefold rotation of the angular plane preserves the leading form, this direction belongs to the fixed plane.

### Removing the scale condition under threefold symmetry

For a sequence of saturated rank-two inputs with threefold-invariant top form, one may drop the coefficient bound after \(y\mapsto y/s\) entirely. Specifically assume in fixed coordinates that \(f_s\to-|z^2-x\bar z|^2\), each \(f_s\) is invariant under \(z\mapsto e^{2\pi i/3}z\), and the upper reduced heights at \(x=1\), divided by \(s^6\), converge at every fixed \(y\) to a sextic of degree exactly six. This is impossible. Here the \(y\) coordinate in \(f_s\) is unscaled.

By the preceding strictness, the rank-two zero lies in the fixed plane. Its angular Hessian block is scalar and the mixed block zero. The axial block has rank at most one by homogeneity, so it must have rank zero. Thus the restriction to the fixed plane is a negative multiple of a fourth power: at the zero even the cubic transverse term vanishes by nonpositivity, and the restriction cannot vanish identically.

Normalize the pure radial fourth term to \(-|z|^4\) by multiplying by a positive scalar tending to one. At \(x=1\) and angular maximum write the resulting height as
\[
 -r^2(r-\sqrt D)^2+C r^2-p_s(\alpha+\beta y)^4 ,
\]
where \(r=|z|\), \(D\) is the squared norm of an affine complex form, \(D\to1\), \(C\) quadratic tending to zero, \(p_s\to0\) positive and \(\alpha^2+\beta^2=1\). This follows from the invariant monomials of degrees at most four. Near \(r=\sqrt D\) the reduced height before the last term is \(D^2 g(C/D)\), with \(g\) analytic, \(g(0)=0,\ g'(0)=1\), by scaling \(r\) by \(\sqrt D\). Let \(j=g^{-1}\) locally and write \(h\) for the limiting sextic. At each fixed \(y\),
\[
 C=D\,j\left(p_s(\alpha+\beta y)^4/D^2\right)+s^6(h(y)+o(1)).
\]
Pass to a limit of \((\alpha,\beta)\). If \(\beta\) has nonzero limit, the first term divided by \(p_s\) tends to a genuine quartic. A fourth difference gives \(p_s=O(s^6)\), then a sixth difference gives a contradiction.

Otherwise use \(u=y/(1+k y)\) with \(k=\beta/\alpha\to0\). Divide the last equation by \((1+k y)^2\), obtaining quadratics \(\widehat C,\widehat D\) in \(u\) and
\[
 \widehat C=\widehat D\, j(b/\widehat D^2)+s^6(h(y)+o(1)),\qquad b=p_s\alpha^4.
\]
Write \(\widehat D=d_s(1+a m u+m^2 u^2)\) with \(d_s\to1,\ |a|\le2,\ m\to0\) nonnegative by global nonnegativity. The constant case \(m=0\) is excluded immediately by the sixth difference. Otherwise, in \(w=m u\), the first term on the right divided by \(b\) converges locally analytically near zero along a subsequence \(a\to a_*\) to
\((1+a_*w+w^2)^{-1}\). Its coefficients of orders three and four cannot both vanish by the two-step recursion and constant term one. For one such order \(j_0=3\) or \(4\), take the divided difference of order \(j_0\) at the \(u\)'s corresponding to distinct fixed \(y\)'s. Their limits are distinct, and Taylor expansion gives \(b m^{j_0}=O(s^6)\). Now take the sixth divided difference. The analytic term contributes \(O(bm^6)=o(s^6)\), whereas the sextic contributes its nonzero leading coefficient times \(s^6\) to first order. This is impossible.

The last two obstructions concern the specified asymptotic profiles. Neither asserts that all rank-two rational candidates have such profiles.

## A trace obstruction for affine reflection couplings

This applies both to quartics directly and to one flag approach to the rank-two problem. The obstruction below compares ordinary sums over critical points, with **no Hessian signs** in the sums.

### Ordinary quartics

In every \(n\ge2\), a real quartic
\[
 F(X,Y)=P(X)+2 H(X)Y^2-Y^4,\qquad X\in\mathbb R^{n-1},
\]
with \(H\) affine, cannot have \((3^n+1)/2\) strict local maxima.

Suppose otherwise. Perturb \(P,H\) generically within this family, preserving all witnesses. The common top of \(P_0=P,\ P_1=P+H^2\) can have smooth complex projective zero locus, and both have \(N=3^{n-1}\) simple complex critical points avoiding \(H=0\). The conditions are witnessed by a separated quartic and \(H=1\). The full gradient then has \(3N\) simple points by splitting into \(Y=0\) over \(P_0\) and \(Y^2=H\) over \(P_1\). By [15-higher](../proofs/15-higher.md) all are real of indices \(n,n-1\), with negative definite top form. Thus both \(P_i\) go to minus infinity and their stationary points are maxima or saddles with one positive eigenvalue, by the block Hessian on the plane and completion of the square off it. Each has \((N+1)/2\) maxima by the Euler characteristic of its Euclidean domain.

All critical points of \(P_1\) have \(H>0\), and its maxima supply \(N+1\) ambient maxima. Thus precisely one maximum \(p\) of \(P_0\) has \(H>0\), and every other critical point has \(H<0\) since a saddle cannot acquire a second positive direction.

In fact \(p\) is the unique global maximum of \(P_0\). On \(H\le0\), \(P_1\) attains its maximum on the boundary since it has no critical point there. At that boundary maximizer \(P_0=P_1\) with the same nonzero gradient, so \(P_0\) attains strictly larger values. They can occur only in \(H>0\), since \(P_0\le P_1\). This proves the assertion. For any global maximum \(q\) of \(P_1\), comparing \(P_1(q)\ge P_1(p)\) with \(P_0(q)\le P_0(p)\) gives \(H(q)\ge H(p)\). Consequently
\[
 \sum_{\nabla P_1=0} H\ >\ \sum_{\nabla P_0=0} H .
\]

But the two sums are equal. For \(\nabla(P+s H^2)=0\), all solutions over \(\mathbb C\) are \(O(1+|s|^{1/2})\) by the nonvanishing of the top gradient on the complex unit sphere and the linear growth of \(\nabla H^2\). Apart from finitely many parameters they are simple, by the discriminant and simplicity at zero. Their sum after application of \(H\) is holomorphic there by local continuation, independent of any permutation. The bound makes all finite singularities removable and the resulting entire function constant by Cauchy's estimate. This contradiction proves the obstruction.

### Reflected rank-two inputs

Consider the lift with \(x\in\mathbb R^2\)
\[
 F(x,t,Y)=P(x)+2tQ(x)-t^2D(x)+2H(x,t)Y^2-Y^4,
 \quad D=d+|x|^2,\quad H=L(x)+b t ,
\]
where \(L\) is affine and \(P,Q\) have degrees at most four and three. Thus this particular flag attempt takes the kernel variable \(Y\) as reflection coordinate and the coupling affine. Saturation at 38 is impossible for \(b=0\). For \(b\ne0\) it requires
\[
 b^2<d,\qquad L(0)+b Q(0)/d>0 .
\]

Write \(F_i=F|_{Y=0}+iH^2=P_i+2tQ_i-t^2 D_i\) for the integer labels \(i=0,1\). The strictness argument gives \(b^2<d\), so \(D_i=D-i b^2>0\). The top forms of the \(F_i\) are identical and strictly negative on real directions other than pure \(t\). Both rational envelopes \(P_i+Q_i^2/D_i\) therefore go to minus infinity at infinity, and the \(F_i\) do too by completing the negative square. By small generic changes just to \(P,Q\) preserving the witnesses these two lifts each have 25 simple complex affine critical points and just the double point at infinity, by the calculation near the beginning of this note. They avoid \(H=0\) generically for fixed nonzero \(H\) since on the graph \(t=Q_i/D_i\) that equation cuts a proper subset for generic \(Q\), then the linear part of \(P\) varies freely. The case \(H=0\) identically has at most thirteen maxima directly.

As before we get 75 simple affine points of \(F\). For the signs and indices, the 38 maximum witnesses persist in this generic setting. The full function \(F\) also tends to minus infinity since it is \(F_1-(Y^2-H)^2\). The component count forces all 75 points real of indices three and four. Thus both \(F_i\) have thirteen maxima and twelve saddles. As in the ordinary case, precisely one maximum of \(F_0\) has \(H>0\), all its remaining critical points have \(H<0\), and \(H>0\) at all critical points of \(F_1\). The global maximum comparison gives the same strict trace inequality.

To evaluate this trace, subtract \(\epsilon^2 t^4\) from both \(F_i\). For small positive \(\epsilon\) their common top form has no complex projective singularity. Indeed the only possible limit is the pure \(t\) point, where setting \(t=1\) the two \(x\) derivatives still force \(x=0\) locally, and then the \(t\) derivative is nonzero. The 25 critical points persist and in \(v=\epsilon t\) there are two more. Multiplying by \(\epsilon^2\) gives the limit \(-v^2 D_i-v^4\), with simple critical points \(x=0,\ v=\pm\sqrt{-(d-i b^2)/2}\) over the complex numbers. At each, \(x=O(\epsilon)\) and the critical equation in \(v\) gives
\[
 t=\pm\epsilon^{-1}\sqrt{-(d-i b^2)/2}
       -\frac{Q_i(0)}{2(d-i b^2)}+O(\epsilon).
\]
The two extra points complete the count of 27. Apply the ordinary trace equality to the perturbed pair, then subtract the two escaping contributions and let \(\epsilon\downarrow0\). This gives exactly
\[
 \sum_{\nabla F_1=0}H-\sum_{\nabla F_0=0}H
 = b\left(\frac{Q(0)+bL(0)}{d-b^2}-\frac{Q(0)}d\right)
 =\frac{b^2}{d-b^2}\left(L(0)+\frac{bQ(0)}d\right).
\]
Strict positivity proves the restrictions. In excluding equality of the last parenthesis for \(b\ne0\), first perturb the constant term of \(Q\) to make it negative while retaining all strict witnesses. This avoids drawing a strict conclusion merely from a limit.

These results leave quadratic couplings unresolved and in the last setup also leave the indicated positive range of the affine case.

There is one more consequence in the threefold-symmetric affine case. If \(P,Q,L\) are invariant under rotation of the \(x\)-plane by \(2\pi/3\), no \(b\) works. In fact \(L\) is constant. The point \(x=0,\ t=Q_i(0)/(d-i b^2)\) is stationary for \(F_i\) and the sole fixed one. The positive sign condition for \(F_1\) there implies the same sign for \(F_0\), so the latter point is the exceptional one. But their \(H\)-value difference is precisely the displayed trace difference. All other summands would have opposite strict signs, a contradiction.

For the genericity needed in this last comparison one can perturb within the threefold family. Smoothness at infinity away from the pure \(t\) point and simplicity of the 25 finite points hold on a nonempty algebraic open set. To check this directly for either fixed positive denominator constant, take \(Q=\operatorname{Re}(x_1+i x_2)^3\) and \(P=-2r^4-r^2\) with \(r^2=x_1^2+x_2^2\). In complex coordinates \(z=x_1+i x_2,\ w=x_1-i x_2\), on nonisotropic directions the angular derivative forces \(z^3=w^3\) or \(z^3=-w^3\) after eliminating \(t\). At infinity the reduced fourth values divided by \(r^4\) are \(-1,-2\), respectively, and on isotropic directions \(Q\ne0\) rules out the \(t\) equation. Affinely the second angular choice has reduced radial function \(-2u^2-u\), the first \(-2u^2-u+u^3/(d_i+u)\) with \(u=r^2,\ d_i=d-i b^2\). A generic change of the linear coefficient of \(u\) makes the single and triple lists of derivative roots simple and disjoint from \(0,-d_i\). Each root gives six distinct points with nonzero angular curvature. The axis is simple, and the double point at infinity completes Bézout. As \(P,Q\) vary freely for either member separately, both generic conditions can hold simultaneously. For \(b\ne0\), avoidance of \(H=0\) follows also by translating the \(t\) coordinate of either \(F_i\), an allowed coefficient change. No symmetry-preserving perturbation of the final three escaping maxima is required.

## Compression to a flat sextic

Here is a different restriction, on a route suggested by the sharp plane sextic. Normalize the denominator near a proposed cluster to
\[
 D=1+\ell(x)+x\cdot x,\quad \ell(x)=L\cdot x,\quad |L|<2,\quad x\in\mathbb R^2 .
\]
Write \(X=x\) or \(X=(x,Y)\) with \(Y\) scalar. In \(R=P(X)+Q(X)^2/D\) one may subtract an affine multiple of \(D\) from \(Q\), adjusting \(P\), to remove the constant and linear parts of \(Q\). For the second case retain the rank-two convention \([Y^3]Q=0\). If the rational height has no Taylor terms through degree five at the origin, and a nonpositive nonzero sixth term, it must have the form
\[
 R_*=-q^2+\frac{(1+\ell/2)^2 q^2}{D}
     =-\frac{(x\cdot x-\ell^2/4)q^2}{D}
\]
with \(q\) a nonzero homogeneous quadratic. Indeed the degree-four and degree-five cancellations force \(P=-Q_2^2\) and \(2 Q_2 Q_3=\ell Q_2^2\), with \(Q_2=0\) excluded by the sixth term.

**Claim.** Suppose \(|L|^2<96/25\). For \(X=x\) no sufficiently close coefficients can give thirteen strict maxima. For \(X=(x,Y)\), assume also \([Y^2]q\ne0\) and that its Schur complement as a quadratic in \(x\) is nonzero. Then no sufficiently close coefficients in the rank-two input class \(p>|a|^2\) can give 38 strict maxima. These exclusions permit arbitrary relative rates of approach. In coordinates with denominator \(1+|x|^2\) before recentering, the displayed restriction on \(L\) includes centers of norm less than \(\sqrt{24}\).

Both counts would saturate the ordinary polynomial bound after adding the escaping maxima. Hence we may perturb the inputs generically retaining the witnesses and assume all finite complex stationary points of their polynomial lifts are simple and real. Indeed any nonreal simple point persists under the lift perturbations, contradicting saturation after a final generic perturbation. Work over the complex numbers, using squares without conjugation. The limiting lift is
\[
 F=-q^2+2t(1+\ell/2)q-t^2 D .
\]
It is enough to find a persistent nonreal stationary point away from the origin.

### The radial conic

Near points with \(q\ne0,\ t=-2q\) and \(\ell\ne-3\), the equation in \(Y\), if present, just sets \(q_Y=0\), since \(F_Y=2[(1+\ell/2)t-q]q_Y\). Eliminate \(Y\) by this linear equation and continue writing \(q=x^t Bx\) for the resulting nonzero binary quadratic. Modulo \(F_t=0\),
\[
 x\cdot F_x=(t+2q)((2+\ell)t-2q).
\]
Thus locally \(t=-2q\) and the remaining equations are
\[
 6+5\ell+4x\cdot x=0,\qquad
 (3+\ell)2 Bx+q(3L+4x)=0 .
\]
The first follows already by dotting the second with \(x\). Its real locus is empty since the minimum is \(6-25|L|^2/16>0\).

First suppose \(L\ne0\) and diagonalize \(B\) orthogonally with real eigenvalues \(\beta_j\). If \(L\) is along an eigenvector of nonzero eigenvalue, the two roots of the conic on that complexified line both work: they have \(q\ne0,\ \ell\ne-3\), and the vector equation follows from its radial component. For the general case put \(\lambda=2q/(3+\ell)\). The equations imply
\[
 (B+\lambda I)x=-3\lambda L/4 .
\]
For every component with \(L_j\ne0\), substitute \(x_j=-(3/4)L_j\lambda/(\beta_j+\lambda)\) into the conic; set the other components zero. This gives
\[
 6-\frac{15}4\sum_j L_j^2\frac{\lambda}{\beta_j+\lambda}
    +\frac94\sum_j L_j^2\left(\frac{\lambda}{\beta_j+\lambda}\right)^2=0,
\]
using 1 for a fraction with \(\beta_j=0\). Provided some \(L_j\beta_j\ne0\), this rational function has a genuine double pole, a positive value at zero and a positive limit at infinity. Hence it has a finite nonzero root away from its poles. The dot product recovers \(2q=\lambda(3+\ell)\). If \(\ell=-3\), one would have \(q=0,\ x\cdot x=9/4\), so \(q\) and the positive definite form \(x\cdot x-\ell^2/4\) share a complex projective zero. By conjugation they are proportional, making \(L\) an eigenvector of nonzero eigenvalue, already treated. This also rules out \(q=0\).

If \(BL=0\), use a basis with \(B=\operatorname{diag}(\beta,0),\ \beta\ne0\). Put \(\lambda=-\beta,\ x_2=-3L_2/4\) and solve the conic for \(x_1\). Then \(x_1\ne0\) and \(\ell=-3|L|^2/4\ne-3\), as required. In all the cases \(L\ne0\) these solutions are isolated. The rational substitution gives only finitely many solutions off the exceptional eigenvalues, and at an exceptional eigenvalue the linear equations give at most a line, meeting the conic in at most two points. The scalar matrix with both equations identically zero would require \(L=0\). The conic is nonsingular projectively by the strict bound on \(|L|\).

For \(L=0\), any eigenline of nonzero eigenvalue supplies two points and they are isolated unless \(B\) is scalar. Isolated complex solutions persist in a small neighborhood by local multiplicity conservation, even if not simple. This proves the claim except for the scalar case.

### The exceptional complex circle

Take \(L=0,\ B=\beta I,\ \beta\ne0\). At \(u=x\cdot x=-3/2\) the \(Y\) and \(t\) blocks, when present, are still eliminable, and the remaining value is \(-\beta^2 u^3/(1+u)\), with simple critical derivative there. Use the coordinate \(w=x_1+i x_2\ne0\), so \(x_1-i x_2=u/w\). Thus the stationary set here is a copy of \(\mathbb C^*\), and all normal variables including \(u\) can be eliminated. To keep the conjugation rule independent of \(u\), instead parametrize by \(w\) with
\[
 x_1+i x_2=\sqrt{u/(-3/2)}\,w,\qquad
 x_1-i x_2=\sqrt{u/(-3/2)}\,(-3/2)/w ,
\]
using the branch through one. Real conjugation sends \(w\) to \(-3/(2\bar w)\).

Suppose generic approximants with the required all-real count exist. On each compact annulus about zero the eliminated branches for those approximants exist for all sufficiently large indices by the implicit function theorem and compactness. They are unique close to the limiting graph, and glued by this uniqueness. Passing to a subsequence, take annuli increasing to \(\mathbb C^*\), invariant under the stated conjugation, with the branches uniformly close enough that \(u\) stays near \(-3/2\). For the reduced holomorphic heights \(V_j\), put
\(g_j(w)=w V_j'(w)\).
These have no zeros, since a zero gives a nonreal stationary point of the polynomial lift. Also \(g_j(-3/(2\bar w))=-\overline{g_j(w)}\), and the Laurent constant term of each \(g_j\) is zero.

Their valence is uniformly bounded: any value has at most \(M\) preimages, for some fixed \(M\). To see this, use variables \(w,\sqrt{u/(-3/2)},t\) and \(Y\) when present. Impose the stationary equations in all but \(w\), then prescribe \(w\) times the remaining derivative. These equations have bounded degrees after multiplication by powers of \(w\), independently of the approximants and prescribed value. Every counted point is isolated since the other block is nonsingular and \(g_j\) cannot be constant by its zero Laurent coefficient and nonvanishing. The isolated-point Bézout bound suffices.

For completeness a nonvanishing holomorphic function \(g\) of valence at most \(M\) on a neighborhood of a closed disk of radius \(R\) satisfies
\[
 |g'/g|_{\rm center}\le 128\pi (M+1)/R.
\]
Take a logarithm \(f\) and a point \(p\) maximizing the product of \(|f'|\) and the distance to the disk boundary. Put \(r\) equal to half this distance at \(p\). On the radius-\(r\) disk about \(p\), \(|f'|\le 2|f'(p)|\). On the radius-\(r/8\) disk the power series bound gives \(|f'-f'(p)|\le (2/7)|f'(p)|\). The image of that disk thus contains a disk of radius \(r|f'(p)|/16\) around \(f(p)\), by comparison with the linear term on the boundary. This radius cannot exceed \(2\pi(M+1)\) or exponentiation would give too many preimages. The maximizing property gives the stated bound.

Normalize by \(g_j(1)\). The logarithmic derivative estimate gives locally uniform upper and positive lower bounds for the moduli of the normalized functions by integration from 1 on compact annuli. A subsequence converges locally uniformly to a nowhere zero holomorphic \(g\) on \(\mathbb C^*\). Taking disks of radii \(|w|/2\) in the estimate shows \(w g'/g\) is bounded on \(\mathbb C^*\), hence constant. Therefore \(g\) is a monomial by Laurent expansion. Equality of moduli at \(w\) and \(-3/(2\bar w)\) forces degree zero. This contradicts the zero Laurent constant term, preserved by convergence, since \(g(1)=1\).

The argument leaves open clusters outside the center range, and for the extra kernel variable it does not treat all singular quadratic jets. It does not assume generic coefficients in the limiting height.

### A zero \(Y^2\) coefficient at a nonsingular quadratic jet

The rank-two compression with \(q(X,Y)=q_0(X)+Y l(X)\) nonsingular and \(X\in\mathbb R^2\) also cannot approach 38 maxima. This time **every** \(|L|<2\) is excluded, including the distant center range. Choose a unit vector \(n\) spanning the kernel of the nonzero linear form \(l\), and put \(a=\ell(n)\). Nonsingularity gives \(q_0(n)\ne0\).

On \(X=r n\) the limiting rational value is
\[
 -q_0(n)^2(1-a^2/4)\frac{r^6}{1+a r+r^2}.
\]
Its two nonzero stationary roots, counted with multiplicity, solve \(6+5a r+4r^2=0\). They are not poles, as a common root would force \(a^2=4\). At each such point the \(Y\) derivative vanishes identically on the plane \(l=0\); the derivative transverse to that plane determines \(Y\) uniquely by the nonzero mixed entry, proportional to \(q d/D\). Thus the normal block in \(Y\) and \(l\) is nonsingular, of mixed signature over the reals. Eliminating it gives exactly the displayed radial height.

If the roots are nonreal, both persist under small perturbations, impossible by saturation. For two real simple roots one has positive radial curvature, so together with the normal block there are two positive directions. This also persists and is impossible since the three-peak lift and final generic perturbation of a saturated input require all stationary points to have at most one positive direction. At the double root the same normal elimination applies holomorphically near its real point. Any sufficiently close generic perturbation has two simple stationary points there by the argument principle. If both are real, the two consecutive simple zeros of the reduced derivative have opposite crossing signs, again impossible. This proves the exclusion.
