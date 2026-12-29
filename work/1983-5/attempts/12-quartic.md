# [1983-5](../../../catalog/1983/1983-5.json) · One-reflection quartics over a hyperbola

29 December 2026. Candidate obstruction to fourteen maxima for one natural extension of a planar maximum configuration. The unrestricted three-variable problem remains unresolved here. See [15-thirteen](../proofs/15-thirteen.md) for an example attaining thirteen and a different obstruction using two reflections.

### A compressed cluster

Let \(c>1\), \(Q=xy-1\), and \(P\) a positive definite real binary quartic form. Consider
\[
 f=-(z^2-Q)^2+\epsilon g(x,y),\qquad
 \epsilon>0,\qquad g\to -P(x-c,y-c)
\]
with convergence of coefficients in degree at most four. Then **fourteen strict local maxima are impossible for all sufficiently small \(\epsilon\) and all sufficiently close \(g\)**. This includes shrinking a planar five-maximum example toward a fixed point in \(Q>0\) by affine homotheties. The choice \((c,c)\) is no restriction on that point because scaling the two coordinates reciprocally and changing both signs preserve \(xy\). Every nonsingular indefinite quadratic with negative critical value reduces to the displayed \(Q\) up to affine changes and positive rescaling.

Suppose to the contrary there is a sequence with fourteen maxima. We may take all its critical points real simple and of indices two and three. Indeed perturb \(g\) by arbitrarily little for each parameter, preserving disjoint maximum witnesses. For fixed \(\epsilon\) generic smoothness of the leading form and simplicity of the stationary equations hold here. For the leading form use Euler's identity and the equations \(z=0\) or \(z^2=xy\), requiring simplicity of the two binary forms \(g_4\) and \(\epsilon g_4-(xy)^2\). For the affine equations take a generic linear perturbation to make \(g\) and \(h=\epsilon g-Q^2\) Morse with no critical points on \(Q=0\), over the complex numbers. The excluded values from \(Q=0\) lie in the image of a curve under a polynomial map. Other nongeneric values lie in the critical-value sets of the two gradient maps, finite maps by their regular leading parts. The component argument of [15-higher](../proofs/15-higher.md) now forces all 27 critical points to be real with only the stated indices. Equivalently the negative has fourteen zero-cells and needs at least thirteen one-cells.

The plane \(z=0\) therefore has nine simple real stationary points of \(h\). None escapes. At infinity the radial equation
\[
 4xy(xy-1)=\epsilon (xg_x+yg_y)
\]
requires \(0<xy<1\) by uniform negative definiteness of the leading form. On the other hand the angular equation \(xg_x-yg_y=0\) cannot hold along a diverging sequence with bounded product, since division by \((x^2+y^2)^2\) gives a nonzero limit on either coordinate axis. Exactly one point tends to the origin, the simple stationary point of \(-Q^2\) off \(Q=0\). The remaining eight tend to tangencies of \(-P(x-c,y-c)\) on \(xy=1\).

Count these limiting tangencies with multiplicities. In coordinates \((x,Q)\) near any of them, solve \(h_Q=0\) for the small \(Q\) branch by the implicit function theorem. The remaining derivative divided by \(\epsilon\) converges holomorphically on a small complex neighborhood to the derivative of the restriction of \(-P\). Thus each limiting multiplicity is at least the number of points arriving there by the argument principle. There are at most eight in total, since the restriction is a Laurent polynomial with nonzero extreme powers \(\pm4\), and its derivative times \(x^5\) has degree eight. This proves exhaustion even for degenerate tangencies.

At a limiting tangency write \(-\nabla P(x-c,y-c)=\lambda\nabla Q\). Euler gives
\[
 \lambda(2-c(x+y))=-4P(x-c,y-c).
\]
Consequently \(\lambda>0\) on the positive branch, \(\lambda<0\) on the negative branch. For the actual nearby points \(2Q/\epsilon\to\lambda\), and the unused second derivative in \(z\) is \(4Q\). On the positive branch all nearby stationary points of \(h\) must therefore be maxima, since any other type would have index below two in space. There can be only one such point. Indeed on a compact interval of this branch containing all limiting tangencies in its interior the small normal solution is unique, and two maxima along it require another stationary point between them. At least one tangency exists there by decay of the restricted height at both ends. By exhaustion the positive branch has a single simple tangency, the negative branch seven counted with multiplicities.

### Excluding the seven tangencies

On the negative branch consider the positive value
\[
 F(t)=P(c+t,c+1/t),\qquad t>0 .
\]
The other point of the hyperbola on the same line through \((c,c)\) has first coordinate \(u=(t+c)/(ct+1)\) and second \(1/u\), both positive. Its positive value \(P(c-u,c-1/u)\) is \(H(t)^4F(t)\), where
\[
 H(t)=\frac{(c^2-1)t}{(ct+1)(t+c)}.
\]
Direct substitution proves this and \(u\) decreases strictly. As a function of \(u>0\) the positive value on that branch tends to infinity at the two ends and has a single stationary point, a minimum. Thus its derivative after the monotone change to \(t\) cannot be positive and then negative. But at any stationary point of \(F\) the transformed derivative has the sign of \(1-t^2\). Hence all seven stationary arguments are on the same side of \(1\), unless all coincide at \(1\). The latter would give a local maximum of \(H^4 F\) there, since \(H\) has a strict nondegenerate maximum and \(F'\) would vanish to order seven. A stationary argument at \(1\) cannot coexist with any other by the same sign comparison with a unique minimum. Exchange coordinates if necessary so all seven have \(t>1\).

Set \(w=(t-1)/(t+1)\), \(k=(c-1)/(c+1)\in(0,1)\). Then
\[
 F=q(w)/(1-w^2)^4,\qquad
 q(w)=P((c+1)(1-kw^2)+2w,(c+1)(1-kw^2)-2w).
\]
The coefficients satisfy \(q_{8-i}=(-1)^i k^{4-i}q_i\) by substitution \(w\mapsto-1/(kw)\). The numerator \(N=(1-w^2)q'+8wq\) of the derivative in \(w\) satisfies
\[
 N_8=-k^3N_0,\qquad N_6+kN_2=7k(1-k^2)N_0 .
\]
Here \(N_0\ne0\) since \(w=0\) is not stationary. Let \(e_i\) be the elementary symmetric functions of the seven roots in \((0,1)\), and \(p=e_7\). The eighth root is \(-1/(k^3p)\). The second coefficient identity now gives
\[
 \frac{e_1+k e_5}{p}=k^3(e_2+k e_6)+7k(1-k^2).
\]
The left side is strictly larger than \(7+21k\), by taking complementary products of reciprocals. The right side is at most \(21k^3+7k^4+7k(1-k^2)<7+21k\). Indeed the difference from \(7+21k\) factors as \(7(1-k)(1+k)^3\). This contradiction proves the claim.

## Four variables by iterating the threefold radial calculation

29 December 2026. **Candidate construction of 35 strict local maxima of a quartic in four variables.** This uses the [rational three-variable example](../proofs/00-fourteen.md), not the one-reflection obstruction above. I do not claim 81 real critical points. All decimals below are exact.

Use \(A=x^2+3x+26/3,\ D=9(x^2+1)\) and \(P\) from the cited example. Put
\[
 J=\tfrac34(P+A^2+2AD-D^2/3),\qquad
 p=-5.982x^2-8.318x-30,\qquad q=y^2+p,\qquad Q=q+D .
\]
For small \(\delta>0\) set \(a=D/9+\delta Q\) and define
\[
 B=-\tfrac{32}9\delta D Q-4\delta^2 Q^2+
 \tfrac92\delta^3(J+3Aq+3q^2+3Dq+D^2).
\]
In coordinates \(x,y,u,v\) put \(r^2=u^2+v^2\) and take
\[
 F=B+2(a-D)r^2+8[x(u^3-3uv^2)+3u^2v-v^3]-r^4 .
\]
All terms have ordinary degree at most four. On \(r=0\), \(\delta^{-1}B\) tends to \(-32 DQ/9\). This has two Morse maxima, both on \(y=0\), because the derivative of
\((1+x^2)(3.018x^2-8.318x-21)\)
has signs \(-,+,-,+\) at \(-1,-1/2,0,4\), respectively. The \(y\)-curvature in the negative product is strictly negative. The two maxima persist and the \(u,v\) block is \(4(a-D)I<0\) there with zero mixed block.

At every \(x,y\) in any fixed compact region and for sufficiently small positive \(\delta\) we have \(0<a<D\). As in the three-variable calculation, the three angular maxima and the radial maximum \(r=\sqrt D+\sqrt a\) give a smooth local reduction to
\[
 R=B+f(a,D),\qquad f(a,D)=a^2+2aD-D^2/3+(8/3)a\sqrt{aD}.
\]
Both eliminated Hessian directions are strictly negative. Taylor expansion at \(D/9\) gives
\[
 f(D/9+\delta Q,D)=\tfrac{32}9\delta DQ+4\delta^2Q^2-
                 \tfrac92\delta^3 Q^3/D+O(\delta^4)
\]
smoothly on compact sets. Thus \(2R/(9\delta^3)\) tends to
\[
 H(x,y)=J(x)+3A(x)q(x,y)-q(x,y)^3/D(x).
\]
The translation \(Q=q+D\) allows a choice of axis behavior since \((Q^3-q^3)/D=3q^2+3Dq+D^2\) can be absorbed in a quartic.

The polynomial \(p\) is strictly negative. Regarding \(q\) as a variable, the positive stationary branch \(q=\sqrt{AD}\) gives two nonzero \(y\)'s for each \(x\) and has negative second derivative in \(q\). Its reduced value
\[
 J+2A\sqrt{AD}
\]
is exactly \(3/4\) of the upper radial profile in [00-fourteen](../proofs/00-fourteen.md). The four maxima proved there therefore supply eight Morse maxima of \(H\).

On \(y=0\) the restricted function \(K=J+3Ap-p^3/D\) satisfies the following rational inequalities.
\[
\begin{array}{c|rrrrrr}
 x&-60&-10&0&1&3&9\\\hline
 \lfloor K'(x)\rfloor&62702&-1998&1887&-61&277&-830
\end{array}
\]
For direct reproduction use
\[
 K'=\tfrac34[P'+2A'(A+D)+2D'(A-D/3)]
            +3A'p+3Ap'-3p'p^2/D+p^3D'/D^2 ,
\]
where \(P'=-288x^2-(1688/3)x-533/2-(x-30)^2/400-x^3/500000\).
Consequently there are three strict maxima of the nonconstant analytic function \(K\) in the intervals \((-60,-10),(0,1),(3,9)\). In each, \(p^2>AD\), since the coefficients of \(p^2-AD\) in either \(x\) or \(-10-x\) are all positive. The \(y\) second derivative of \(H\) there is \(6(A-p^2/D)<0\) and \(H_y(x,0)=0\) identically. Thus each gives a strict local maximum in the plane.

These eleven maxima of \(H\) admit disjoint compact neighborhoods with a strict boundary gap. Their three lifts each persist as witnesses for \(F\), by smooth radial and angular reduction, or by first continuing the reduced comparisons and then taking small transverse neighborhoods with strictly decreasing transverse height. Their radii stay away from zero, so they are distinct from the two axis maxima. A final small generic perturbation preserving all these gaps gives at least \(3\cdot11+2=35\) distinct Morse maxima. Equivalently the comparisons themselves suffice for a lower bound by the usual perturbation argument.

### Exact real count for the same family

For sufficiently small positive \(\delta\), the preceding formula itself has **35 maxima and 34 saddles of index three**, with twelve more simple critical points off the real locus. In particular the unrestricted construction cannot serve as a fully real example. Here are Morse checks without a final perturbation.

1. In fact \(p^2>AD\) everywhere on the real line, since the quadratic \(2(-p)-2A-D/2\) has positive leading coefficient and negative discriminant. Put \(N=D^2 K'\). In ascending powers the signs of its coefficients and of two transformations are
\[
\begin{array}{c|rrrrrrrr}
N(t)&+&-&-&+&+&+&-&-\\
N(-1-t)&+&+&-&-&-&-&-&+\\
(1+t)^7N(-1/(1+t))&+&+&+&+&+&+&+&+
\end{array}
\]
by expanding the displayed formula for \(K'\). Also \(N(-1)>0\). Descartes therefore bounds positive and negative roots by three and two. Together with the sample signs this gives five simple real roots (the intervening gaps supply the two minima) and a simple conjugate pair. The latter are not at \(\pm i\), since at zeros of \(D\) we have \(N=p^3D'\ne0\).

2. On the angular maximum and upper radial branch, \(H\) has its seven stationary arguments just counted at \(y=0\), including the nonreal pair. On the five real ones its \(y\)-curvature is strictly negative. It also has sixteen real Morse points at \(y\ne0\). Indeed both \(q=\pm\sqrt{AD}\) have two real nonzero lifts at each relevant \(x\), with the seven upper and one lower stationary arguments of [00-fourteen](../proofs/00-fourteen.md). The lower restricted value has a single simple maximum in \(x\), and its \(q\)-curvature is positive. Thus the sixteen have eight maxima and eight saddles. After restoring the two negative directions and three angles this gives 33 maxima, 30 index-three saddles and six complex points. For the nonreal pair use the same formulas holomorphically near each root. The local coordinates \(u+iv=r\lambda,\ u-iv=r/\lambda\) are nonsingular there. The angular equation for the branch is
\(\lambda^3=(x+i)/\sqrt{x^2+1}\), with three distinct solutions. All the required square roots have local analytic choices since \(D\ne0\) and \(a\to D/9\). The \(y\)-curvature at such a root is nonzero because \(p^2-AD\) and \(N\) are coprime, as checked below.

3. At the same angular maxima the lower radial branch \(r=\sqrt D-\sqrt a\) has positive radial second derivative. Its reduced value near \((x,y)=(0,0)\) is
\[
 -16D^2/81-(8/3)\delta DQ+O(\delta^2).
\]
It is even in \(y\), and at \(y=0\) has a simple \(x\) maximum near zero and strictly negative \(y\)-curvature. This supplies three more saddles of index three.

4. On \(u=v=0\) write the height as
\[
 B=\tfrac92\delta^3(J-3AD+D^2)+LQ-\beta Q^2,\qquad
 L=-\tfrac{32}9\delta D+\tfrac{27}2\delta^3(A-D),\quad
 \beta=4\delta^2-\tfrac{27}2\delta^3 .
\]
The coefficient \(L-2\beta(p+D)\) of \(y^2\) is strictly negative on the real line for small positive \(\delta\), by coefficientwise convergence after division by \(\delta\) to the negative definite quadratic \(-32D/9\). Thus only the three real points on \(y=0\) occur, including the middle index-three saddle. On the other branch \(Q=L/(2\beta)\) the reduced height is
\[
 \tfrac92\delta^3(J-3AD+D^2)+L^2/(4\beta)\ \longrightarrow\ 64D^2/81 .
\]
Its derivative has three simple roots near \(0,\pm i\). None has \(y^2=0\), since that would require \(B(x,0)'=0\), whose three roots are real. Each gives two nonreal simple points in the axis plane. The transverse coefficient of \(r^2\) equals \(-16D/9+\delta L/\beta\), tending to \(-8D/3\), nonzero at the real limiting root. At either of the roots near \(\pm i\), \(L'\) has order \(\delta\) since \(D'\) is nonzero there. The reduced stationary equation then gives \(L=O(\delta^4)\), hence \(D=(243/64)\delta^2 A+O(\delta^3)\). The transverse coefficient is \(-(27/4)\delta^2 A+O(\delta^3)\), nonzero because \(A(\pm i)\ne0\). This proves simplicity of all six nonreal points here.

The 81 simple points exhaust the cubic gradient equations. Indeed any extra projective component would survive as at least one extra isolated point under some arbitrarily small perturbation of the cubic equations: impose that the equations still vanish at one fixed extra point and perturb their first derivatives independently there to obtain a simple point. The earlier 81 simple points persist in disjoint neighborhoods, contradicting Bézout for isolated intersections.

For the coprimality check the ascending coefficient lists for \(N,p^2-AD\) modulo eleven are \((10,10,1,3,6,10,8,2)\) and \((8,7,4,9,6)\). The Euclidean remainders are \((7,2,4,7),(4,3),(3)\). Neither degree drops, so the rational polynomials are coprime.

## A limitation of the rank-two Taylor expansion

29 December 2026. This is a supplementary candidate obstruction in a different regime of [12-thirtyeight](../proofs/12-thirtyeight.md). There the angular coefficient loses rank as the parameter shrinks. Keep it fixed here, with coordinates \(X=(x,y)\), \(D=x^2+y^2\), and take
\[
 F=B+2(a-D)r^2+\tfrac83\operatorname{Re}[(x-iy)(u+iv)^3]-r^4,\qquad r^2=u^2+v^2,
\]
\[
 a=D/9+\delta Q,\quad B=-\tfrac{32}9\delta DQ-4\delta^2Q^2+\tfrac92\delta^3 J.
\]
Suppose \(\delta\downarrow0\), the quadratic \(Q=Q_2+L+c\) has bounded coefficients and its quadratic part tends to a positive definite form \(E\) not proportional to \(D\). The quartic \(J\) tends coefficientwise to \(J_*\). Assume
\[
 H=J_*-E^3/D
\]
has strictly negative degree-four part on the unit circle, \(g=\nabla J_*(0)\ne0\), and all its real stationary points off the origin are Morse. Then **at most 39 strict maxima** occur for sufficiently small \(\delta\). The tests on \(H,g\) may be omitted if \(|L|+|c|\) stays bounded below. This leaves exceptional limits and finite couplings open.

### Generic reduction and off-axis count

Perturb \(B\) through \(J\) arbitrarily little for each parameter, preserving any chosen forty strict maximum witnesses and the stated limits. We may assume regular complex projective leading gradients and simple affine points for \(F,B\). Here are details. Over \(\mathbb C\) regard \(z=u+iv,w=u-iv\) as independent. At \(X\ne0\) the nonzero transverse stationary solutions with \(zw\ne0\) have finite fibers. Indeed \((x-iy)z^3=(x+iy)w^3\) fixes their ratio up to cube roots, and substitution gives a nonzero cubic along each line by the term \(-z^2w^2\). When just one is nonzero the equations require \(a=D=0\). For the homogeneous leading problem this is impossible since \(Q_2\) misses both isotropic directions. In the affine problem it occurs only at finitely many \(X\), giving fibers of dimension at most one. At \(X=0\) the leading problem has no projective solution, since the transverse equations require \(zw=0\) and the two \(X\)-derivatives of the angular term cannot then both vanish. The affine transverse solution set there has dimension at most one.

Thus the projective leading transverse incidence for \(X\ne0\) has dimension at most one, and at its points the two remaining equations impose two independent linear conditions on \(B_4\). A generic leading form works. In the affine problem the exceptional fibers just described are avoided by two generic constant shifts of the \(X\)-gradient. At \(zw\ne0\) the transverse Hessian is invertible except at double radial roots \(a=0\), whose base has dimension at most one, by the angular and radial calculation of [12-thirtyeight](../proofs/12-thirtyeight.md) continued with complex square roots. On \(z=w=0\) exclude similarly \(a=D\). On the remaining smooth transverse critical sheets a generic constant shift makes the reduced gradient zeros simple by regular values, hence the full Hessians invertible by the Schur complement. These exclusions work over the reals since the bad complex parameters lie in proper algebraic subsets by dimension and the algebraic critical-value criterion. The plane conditions separately are generic.

The fixed plane \(u=v=0\) uses nine complex points by Bézout, leaving at most 72 points in triples under rotation by \(2\pi/3\). At most four fixed points have ambient index three. They must be plane saddles by the scalar transverse Hessian, and \(B\) tends to minus infinity at infinity, giving at most four saddles by planar Euler characteristic. If there were 39 or more off-plane maxima there would be at most 33 off-plane saddles and hence at most 37 ambient index-three points. At least 38 are necessary by the component argument of [15-higher](../proofs/15-higher.md), separating coincident critical values locally if needed. This proves the off-plane bound **36**.

### Nontrivial lower terms after scaling

Pass to subsequences and take \(\rho=\max(\|L\|,\sqrt{|c|},\delta^{2/3})\). Suppose first that \(\rho/\delta^{2/3}\to\infty\). In the variable \(X=\rho W\), the axis function \(9(B-B(0))/(32\delta\rho^4)\) tends coefficientwise to
\[
 -D(W)(E(W)+\ell(W)+b)
\]
with \(\ell,b\) not both zero. Its leading form is square-free, so all nine stationary points counted with multiplicity remain finite and persist in clusters. On the two conjugate lines of \(D=0\), the other factor restricts to quadratics with nonzero leading terms. If \(b\ne0\) there are four nonreal intersections counted with multiplicity. Each contributes at least its intersection multiplicity to the stationary scheme since the product derivatives belong to the ideal of the factors. Thus there are at most five real Morse points after perturbation and at most three maxima by planar Euler characteristic.

If \(b=0\), there are two nonreal intersections away from zero. At zero the cubic principal term is equivalent by rotation and scaling to \(x(x^2+y^2)\). Its gradient has coprime quadratic entries, so the cluster has multiplicity four and real local degree zero (one component has constant strict sign on the circle). Of the at most three real stationary points outside the cluster, at most two are maxima since their total degree is one. Within the cluster there is at most one maximum. Indeed suppose two approach zero, at distance \(s\) with unit joining direction \(e\). Restriction to their line gives second directional derivatives \(O(s^2)\) at both ends since the derivative cubic has three roots between and including the ends. For each endpoint Hessian \(M\), negative definiteness gives \(|Me|^2\le\|M\||e^TMe|=o(s^2)\). Subtract and divide by \(s\), passing to a limiting direction. This would force the third differential of the principal cubic applied to \((e,e,\cdot)\) to vanish, contradicting its nonvanishing gradient in every real nonzero direction. Thus the plane contributes at most three maxima also in this case.

### Collapse at the origin

Suppose now \(\rho=O(\delta^{2/3})\). There are at most eleven triples of off-plane maxima, giving at most 38 in total even with five plane maxima. For \(D>0\), such points must be angular maxima with \(a>0,\ r=\sqrt D+\sqrt a\). At \(D=0,\ r>0\) angular independence precludes a strict maximum. Let \(d=|X|\). For \(d=O(\delta^{7/6})\) one has \(r=O(\delta^{7/6})\), \(Q=O(\delta^{4/3})\), \(\nabla Q=O(\delta^{2/3})\). The \(X\)-gradient of the entire polynomial there is \(\tfrac92\delta^3(g+o(1))\), since all terms apart from the one involving \(J\) are \(O(\delta^{7/2})\) after differentiation. Thus there are no such points.

Along sequences with \(d/\delta^{7/6}\to\infty\), \(\delta Q/D=o(1)\). By the radial expansion of [12-thirtyeight](../proofs/12-thirtyeight.md) the reduced height divided by \(9\delta^3/2\) is
\[
 J-\frac{Q^3}{D}\,\Psi(\delta Q/D),\qquad \Psi(0)=1
\]
with \(\Psi\) analytic near zero. If \(d\to0\), the gradient of the subtracted term is \(O((d+\delta^{2/3})^6/d^3)=o(1)\) by direct differentiation. Thus \(g\) excludes these points too. If \(d\to\infty\) the radial derivative divided by \(d^3\) differs by \(o(1)\) from four times the negative leading part of \(H\) evaluated in that direction. All candidates therefore stay on a compact annulus where convergence is smooth to \(H\).

Finally \(H\) has at most 21 real critical points off zero. Its cleared gradient
\[
 D^2\nabla J_*-3E^2 D\nabla E+E^3\nabla D
\]
has degree at most seven and intersection multiplicity at least 28 at zero. Indeed each entry starts at order four for generic \(g\). In the blowup chart \(y=tx\), divide by \(x^4\). Near \(t=\pm i\) the strict transforms generate the ideal \(((1+t^2)^2,x^3)\), since the two column vectors multiplying these generators at the point are \(g\) and \(E(1,t)^3(2,2t)\), linearly independent. The local multiplicities are therefore \(4\cdot4+6+6\) by the plane intersection formula under blowup. One may take \(J_*\) generic in this count, preserving any finite list of Morse witnesses, so that both entries start at order four and there is no common curve. Indeed away from \(D=0\) varying the linear term gives generic finite fibers, and neither isotropic line is common away from zero. Bézout gives \(49-28=21\). The planar gradient has degree one on a large circle by radial negativity and degree zero on a small one by convergence to \(g\). Thus at most eleven points can be maxima. Simplicity and smooth convergence on the compact annulus finish the count.

### Narrowing the case of 39

Pass to a subsequence on which \(L\to l\) and \(c\to b_0\). If \(b_0\ne0\), the first axis argument gives at most three plane maxima, of which at most two can lift. The center of the limiting product is a minimum if \(b_0<0\), in which case the plane Euler count already loses one maximum. If \(b_0>0\) it is a maximum, but its continuation has \(X=O(\delta)\) and \(a-D>0\), losing it in the transverse plane. Thus at most 38 occur.

Suppose \(b_0=0\), put \(Q_*=E+l\), \(H_l=J_*-Q_*^3/D\), and assume the same negativity and Morse conditions for \(H_l\) as for \(H\). Assume \(g\ne0\), and the cubic
\[
 C(X)=(g\cdot X)D-l(X)^3
\]
has simple projective zeros. Then 39 requires \(l\ne0\), three real zeros of \(C\), and **exactly twelve maxima and nine saddles of \(H_l\)** off zero.

First exclude off-plane maxima escaping to the puncture, regardless of the rate of convergence. Identify a linear form with its gradient. For the plus radial root write
\[
 z=\sqrt{a/D}-1/3,\quad w=zX/\delta,\quad k=w\cdot w,\quad
 z(z+2/3)=\delta Q/D .
\]
The exact reduced height is \(\tfrac92\delta^3 J+D^2 z^3(-4/3-3z)\). Its gradient divided by \(9\delta^3/2\) is
\[
 \nabla J-G(w,\nabla Q),\qquad
 G(w,p)=\tfrac43 k(p-4w/9).
\]
At stationary points tending to zero, \(w\) is bounded and bounded away from zero by this equation. At a limit \(w_*\) we have \(g=G(w_*,l)\). Put \(h=2/3-p\cdot w/k\). Its limiting value cannot be zero. Otherwise \(e=w_*/|w_*|\) satisfies \(l(e)=2|w_*|/3\) and \(g=3l(e)^2l-2l(e)^3 e\), giving \(\nabla C(e)=0\).

At \(p=\nabla Q\) the determinant of \(G_w\) has sign \(h\), by the rank-one determinant formula. On the other hand implicit differentiation gives
\[
 \det w_X=(z/\delta)^2\frac{-h}{2z+2/3}.
\]
Also \(w_X^{-1}=O(\delta/|z|)=O(|X|)\). Indeed \(w_X/(z/\delta)\) is the identity plus a rank-one matrix of norm \(O((1+|z|)/(2z+2/3))\) by differentiation of the equation for \(z\), so the inverse estimate follows by the adjugate and the displayed determinant, including as \(z\to-1/3\). The reduced Hessian after normalization is \(-G_w w_X+O(1)\), with bounded error from \(\nabla^2 J,\nabla^2 Q\). Factoring out \(w_X\) on the right therefore gives negative determinant, impossible at a maximum.

The outer compactness and persistence argument applies with \(H_l\). If \(l=0\) the earlier count gives at most eleven triples. Otherwise the cleared gradient for \(H_l\) still has at most 21 zeros away from its base points. There is intersection multiplicity at least 16 at zero by order four in both entries. At each of the two nonzero intersections of \(D=Q_*=0\), the two factors are local coordinates \(s,t\). The cleared derivatives are
\[
 s^2(J_*)_s+t^3,\qquad s(s(J_*)_t-3t^2).
\]
They give multiplicity at least six, three from \(s\) and three from the other factor by substitution for generic \(J_*\) with \((J_*)_t\ne0\). As above, generic \(J_*\) suffices for bounding any list of Morse witnesses. Thus \(49-16-12=21\) bounds the count.

If \(C\) has \(m\) real projective zeros, the small-circle degree of the gradient is \(1-m\). Indeed the leading height in polar coordinates is \(r C(e)\), so in the rotating frame the gradient is \((C(e),\partial_\theta C(e))\) to leading order, with winding \(-m\) by crossings of the positive vertical ray. The large-circle degree is one. Therefore at most \((21+m)/2\) points can be maxima. As the case \(l\ne0\) gives at most three plane maxima, 39 requires \(m=3\) and equality throughout, as claimed. Attaining this last rational profile, or excluding it, remains unresolved here.

### The 21-point count by itself is attainable

This exact example concerns the last rational profile only. It has **nine maxima, three minima and nine saddles**. Thus reality of the full count is insufficient. Write \(d=x^2+y^2,\ q=x(1+x)\) and set
\[
 H_l=j(x)-b(x)d-md^2/2-q^3/d,
\]
\[
 \begin{aligned}
 b&=-1.15701777+12.72281709x+.72545318x^2,\quad m=.05905281,\\
 j'&=.98143491+3.82904022x+50.09156002x^2+6.95792468x^3 .
 \end{aligned}
\]
The decimals are exact. Take \(Q_*=q+d/4\), absorbing \((Q_*^3-q^3)/d\) into \(J_*\). The center cubic is split since \(0<j'(0)<1\). The leading part is negative: for \(x\ne0\), write \(t=d/x^2\); the inequality
\(b_2t+mt^2/2+1/t>j_3/4\)
follows from \(1/t\ge16/9-64t/81\) and the resulting positive quadratic (subscripts denote coefficients of \(b,j'\)). For \(x=0\) the leading term is \(-my^4/2\).

On \(y=0\) differentiate the polynomial \(j-bx^2-mx^4/2-x(1+x)^3\). Off it use \((x,d)\) and put \(u=q/d,\ A=3qq',\ C=b'q\). At \(qA\ne0\) the stationary equations are
\[
 Au^2-j'u+C=0,\qquad u^3-bu/q-m=0.
\]
Modulo the first equation the second multiplied by \(A^2\) is linear. Hence substitute
\[
 u=\frac{mA^2+j'C}{(j')^2-AC-bA^2/q}
\]
in the first. The [rational check](../experiments/12-rank.py) brackets nine zeros of that substitution and three of the axis derivative, bisects 48 times, then certifies by interval arithmetic on each final interval the nonzero denominators, \(d>x^2\) where needed, Hessian determinant and diagonal signs. The bracket at the final endpoints and continuity on that interval suffice. The code uses no floating point. In increasing \(x\) the axis gives maximum, minimum, saddle, while the pairs give maximum, saddle, maximum, saddle, minimum, saddle, maximum, saddle, maximum.

There are no extra stationary points off the puncture. The cleared system is finite: away from \(d=0\) the substitution is a nonzero rational equation by the opposite endpoint signs, with only finitely many exceptional abscissae, each allowing only finitely many \(d\) by the cubic \(md^3+bd^2-q^3=0\). On \(d=0\) only the identified base points occur. Thus the same Bézout count applies directly (at a nonzero base point, if \((J_*)_t=0\), the second factor there has order at least two, only increasing the lower bound on multiplicity). This establishes the claimed sharpness of the critical count without giving an improvement to the maximum count.
