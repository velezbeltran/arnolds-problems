# Ten compact Hessian ovals for a quintic

[2001-1](../../../catalog/2001/2001-1.json), pp. 137–138, comment pp. 621–622. Candidate lower bound, 29 December 2026. Eleven remains unresolved. The construction uses a quartic with a triple real factor at one scale and a line splitting off the local determinant at another. The negative rectangles and definite-sign separation simplify the original smoothing proof, following 09's independent [certificate](../experiments/09-triple.py). All decimals are exact.

## The polynomial

Take \(u=.2,t=.201,v=.21,\delta=10^{-12}\). Set
\[
 (a,b,c,d,f,h,i)=(-t,1,-t-u,tu-1/4,-t-2u,u^2+2tu-1-\delta,-tu^2+(t+u)/2+\delta v).
\]
Write \(20G=\prod(y+r_jx)\) for \(r=(.42,.104,3.85,.109,56)\). For all sufficiently small positive \(\epsilon\) use
\[
 x^3y/3+G+
 \epsilon^7 a x^2/2+\epsilon^2 b x y^3/3+\epsilon^5 c x y^2/2
 +\epsilon^8 d xy+\epsilon^3 f y^4/12+\epsilon^6 h y^3/6+\epsilon^9 i y^2/2 .
\]
We allow an arbitrarily small generic quadratic perturbation after fixing the scale. We will force ten components of the positive determinant region.

## Five local components

Substitute \(x=\epsilon^4 X,y=\epsilon^3 Y\), divide by \(\epsilon^{15}\), and pass to the coefficient limit. The Hessian entries become
\[
 A=2XY+a,\quad B=X^2+b Y^2+c Y+d,\quad
 C=Y^3+(2b Y+c)X+f Y^2+h Y+i .
\]
Use \(z=X-1/2\). Then
\[
 A=Y-t+2Yz,\quad B=z^2+z+(Y-t)(Y-u),\quad
 C=(Y-t)(Y-u)^2+(2Y-t-u)z+\delta(v-Y).
\]
Consequently the determinant factors at \(\delta=0\), with full expression
\[
 H=-z\{z(z+1)^2+2(tu-Y^2)z-(Y-t)Q(Y)\}+\delta(v-Y)(Y-t+2Yz),
 \qquad Q(Y)=2Y(Y-u)^2+u-t.
\]

Use two rectangles with \(-5\le z\le-1/4\) and respective \(Y\)-intervals \([-1,0],[.2,2]\). At \((-1,-.5),(-1,.3)\) respectively, \(H>.07\). All four sides have \(H<0\). Here is an elementary check. With \(r=-z\), the unperturbed determinant divided by \(r\) is
\[
 r\{2(Y^2-tu)-(r-1)^2\}-(Y-t)Q(Y).
\]
At \(Y=0,u\) the second term is negative and the first is nonpositive. At \(Y=-1,2\) the first term is below \(2.6,15\), respectively, by maximizing at \(r=(2+\sqrt{1+6(Y^2-tu)})/3\), whereas \((Y-t)Q(Y)>3,23\), respectively. At \(r=5\) the first term is below \(-40\), while \(|(Y-t)Q(Y)|<24\) throughout.

At \(r=1/4\) the negative of the displayed expression differs by less than \(.02\) over \(-1\le Y\le2\) from its value at \(t=u\),
\[
 2Y(Y-u)^3-Y^2/2+u^2/2+9/64 .
\]
For \(Y\le0\) this is at least \(2Y^4-Y^2/2+9/64>.03\), and for \(0\le Y\le u\) at least \(9/64-2u^4>.03\). For \(s=Y-u\ge0\) use \(us\le s^2/4+.04\) to obtain the lower bound \(2s^4-3s^2/4-.04+9/64>.03\). All the margins survive the perturbation, whose contribution to \(H\) on the boxes has size below \(10^{-9}\).

For the three other rectangles use \(|z|\le1/4\) and the consecutive rows
\[
 .014536232,\quad .140303172,\quad .20099999,\quad .245160596.
\]
The left side is covered by the preceding estimate. On the right at \(z=1/4\) the expression inside braces in the formula for \(H\) exceeds \(.3\) over \(0\le Y\le1/4\) by direct bounds. On each of the four rows bound
\[
 H\le -\mu z^2+Lz+D,\quad
 \mu=9/16+2tu-2Y^2,\quad L=(Y-t)Q(Y)+2Y\delta(v-Y),\quad D=\delta(v-Y)(Y-t).
\]
Substitution gives \(\mu>0\) and \(4\mu D+L^2<0\) at each row. The three interior points
\[
 (-.00005,.1),\quad(.00001,.18),\quad(-.00001,.22)
\]
all give \(H>10^{-11}\). Thus there are five strictly positive witnesses separated by strictly negative boundaries. Congruence and positive scaling preserve determinant signs, so the same holds for the actual quintic for sufficiently small \(\epsilon>0\).

## Five exterior components

Away from zero homogenize the limiting Hessian entries of \(x^3 y/3+G\) by \(Z\), put \(x=1,s=y\) and write \(N=D^2G(1,s)\). The homogenized determinant is
\[
 -(Z-sN_{22}+N_{12})^2+N_{22}(N_{11}-2sN_{12}+s^2N_{22}) .
\]
The product alternates in sign starting positive at
\(-35,-20,-5,-1,-.4,-.18,-.1,1,4\)
by substitution, so has eight simple real roots. Since \(G\) has five simple real factors, \(\det D^2G<0\) off the origin. Indeed away from its zeros the sign is that of \(5g g''-4(g')^2\) for \(g=G(1,s)\), negative by strict Cauchy–Schwarz on the five logarithmic derivatives. Use direct evaluation at roots or a rotated chart as needed.

For each bounded positive interval of the product, the positive determinant set between the two graphs is a disk with compact closure avoiding \(Z=0\). Enclose it in a rectangle in \((s,Z)\) with sides in the adjacent negative gaps and at constant nonzero \(Z\) of the same sign near zero and far away, so the entire boundary is negative. Choose disjoint rectangles. The map to affine coordinates \((1/Z,s/Z)\) gives three fixed compact regions away from the origin with positive witnesses.

On the two tails take two further fixed positive points at large positive and negative \(s\), with \(Z=sN_{22}-N_{12}\sim s^4>0\). The affine Hessians there have opposite definite signs because their lower right entries are \(N_{22}/Z^3\), with \(N_{22}\sim s^3\). They cannot belong to one positive component, since the sign of a definite matrix cannot change continuously through definite matrices. These strict inequalities persist for sufficiently small \(\epsilon>0\), when the local rectangles are disjoint from all five exterior witnesses and the three exterior regions.

Finally a sufficiently small generic quadratic perturbation preserves all strict inequalities and makes the Hessian determinant a regular level at zero. Indeed the three constant entries vary freely, so by Sard generic translates avoid the zero matrix and are transverse to the smooth rank-one stratum. The top determinant is strictly negative at infinity, hence the zero set is compact. It is a disjoint union of smooth circles, each bordering only one positive component. Since every positive component is bounded, at least ten circles result.

## Confinement for an upper-bound approach

Consider arbitrary quintic potentials tending coefficientwise to \(x^3y/3+G\), with \(20G(0,1)=1\). Make small affine changes eliminating the quartic coefficients of \(x^4,x^2y^2\) and cubic coefficients of \(x^3,x^2y\). The two shears act independently on the two quartic terms, and translations have invertible derivative on the two cubic terms, with the shears acting trivially on these two at the limit. Hence the implicit function theorem applies even with the translation contribution from \(G\) to the quartic terms.

Use the seven lower coefficients and monomial normalizations displayed in the construction. Set \(\epsilon\) to the maximum of the absolute values of the seven unscaled coefficients to the reciprocal powers \(1/7,1/2,1/5,1/8,1/3,1/6,1/9\), respectively. After weighted scaling, at least one resulting parameter has absolute value one, and on a subsequence we have a limit of the displayed local model. If all seven vanish the origin has both branches of the limiting singularity described below even before taking limits, precluding eleven components by normalization. For sequences of smoothings by arbitrary cubic matrix entries one can take errors \(o(\epsilon^{50})\) whenever the scale is positive.

For sufficiently small fixed \(\eta>0\), project a neighborhood of the origin to \(|y|\le\eta^3\), with a fixed sufficiently small cutoff in \(|x|\) chosen first. The exact limiting determinant has four local sheets by preparation at \(y=0\). Set \(y=w^3,x=w^4 v\), divide by \(w^{16}\). The leading equation at zero is \(2v-v^4=0\), with four simple roots. The three nonzero roots give one cusp by the cyclic monodromy, the remaining root a smooth branch, and their intersection multiplicity is four since the smooth branch has \(x=O(y^2)\). Every sheet difference has order four in \(w\), so the discriminant has order sixteen in \(y\). Real sheets for either sign of \(y\) are exactly two. These statements persist on the annular region
\[
        K\epsilon\le |w|\le\eta
\]
for sufficiently large fixed \(K\), in the sense of four separated simple sheets and identical monodromy. Indeed the divided equation is uniformly close on bounded \(v\)-sets to \(2v-v^4\) by smallness of \(|w|\) and \(\epsilon/|w|\), including after the indicated matrix smoothing. The preparation count prevents any extra roots. Thus the changing local topology is confined to the fixed scaled disk \(|Y|\le K^3\). At each pair of real ends there the trace sign of the scaled matrix is the sign of \(Y\) by dominance of \(Y^3\) for large \(K\). It cannot change along an arc of a regular real determinant. Hence the two ends on each side must pair.

For smooth complex projective sextic perturbations the local piece is connected. Otherwise the separated boundary circles (one degree three and one degree one) belong to distinct covering components. The product of differences of sheets across components then has no zeros in the base disk and is holomorphic there by symmetric continuation. This is impossible because its boundary winding is four by the limiting parameterization. Capping gives genus six by Riemann–Hurwitz, using four sheets, sixteen simple branch points after generic perturbation and two caps.

The exterior is also connected. Every component of the limiting sextic must pass through the origin unless the branches there use at most five degrees. The cusp uses at least four degrees by its tangent contact, the smooth branch, if separate, at least one. If both belong to one component its degree is at least five, since the tangent line meets both, and the remaining degree is at most one. Thus the sextic is reduced and any component not through the origin meets the rest away from it. For separate components through zero the product of degrees is at least five if these exhaust the sextic, exceeding their intersection multiplicity four there. If another component exists it meets both away from zero. Therefore the exterior of the central disk is connected before smoothing and remains so. Explicitly, retain connected truncated normalizations and smooth the other isolated reduced plane curve singularities in disjoint disks. Each such local smoothing is connected by the same product-winding argument on a generic projection, since every partition of local branches into two nonempty sets has strictly positive mutual intersection multiplicity. The connected capped exterior consequently has genus \(10-6-1=3\).

By Harnack the capped interior and exterior have at most seven and four real circles respectively. Each piece has two real boundary circles in the complex surface, invariant under conjugation, each with two real fixed points. In gluing, the first real neck joins two marked circles and the second adds at most one. Thus eleven projective components require equality throughout, including both marks on a single circle of each capped piece. In particular **six compact interior loops** must be present in the fixed scaled disk. Excluding these for every limiting local model and its admissible perturbations is a separate problem.

## Obstruction to thirteen by changing only a nondegenerate exterior

Suppose the exterior angular product has eight simple real roots, \(H_G=\det D^2G\) is nonzero at \((0,1)\), and all of its real roots are simple, away from the fold directions. If there are four, they cannot lie on a single projective circle after the above smoothing. In particular a ten-projective-oval example of this kind has at most twelve affine components.

Indeed write \(g=G(1,s)\), \(C=g''\). Since \(C\) has three distinct real roots, on each interval where \(C\ne0\) put
\[
 S=5g-4(g')^2/C,
 \qquad H_G(1,s)=4CS.
\]
Then \(S'=g'(-3+4g'C'/C^2)\). At a critical point with \(g'=0\), \(S''=-3C\). At any other critical point \(S''=(3C/4)(-2+3CC''/(C')^2)\), again strictly opposite in sign to \(C\) by strict logarithmic Cauchy–Schwarz for the split cubic. Thus \(S\) has at most two roots on each interval. Each bounded positive angular interval therefore gives a circle with at most two marks at infinity.

For the two tails, if \(H_G(0,1)<0\), the two roots \(Z\) near each end have the same positive sign by their product \(-H_G\) and sum asymptotic to \(2s^4\). They approach the origin with the same sign of affine \(y\), so the local pairing closes the tails separately, each having at most two marks. If \(H_G(0,1)>0\), each tail has an odd number of marks since \(H_G<0\) at a fold, hence only one. These arguments apply to sufficiently close regular perturbations by transverse stability of the exterior cuts, intersections at infinity, and arcs. The case of angular degenerations with simultaneous collisions remains unresolved.

## Triple root where the quintic has a simple zero

Here \(G(0,1)=0\) but \(G_x(0,1)\ne0\). Normalize its \(xy^4\) coefficient to \(1/4\), retaining the quartic \(x^3y/3\), by real scalings. Make the same four coefficient eliminations. Use weights \((3,2)\) in \((x,y)\) and total weight eleven, scaling \(x=\rho^3 X,y=\rho^2 Y\). The seven coefficients from before now have exponents \((5,2,4,6,3,5,7)\), and include also the \(y^5/20\) coefficient with exponent one. Take the maximum as before. If all vanish identically the singularity itself already precludes eleven by normalization. Otherwise on passing to a subsequence the scaled Hessian tends to
\[
 \left(
 2XY+a,\quad X^2+Y^3+bY^2+cY+d,\quad
 gY^3+3XY^2+2bXY+cX+fY^2+hY+i
 \right)
\]
with at least one normalized parameter of absolute value one. This remains valid with cubic entry perturbations \(o(\rho^{50})\).

Use \(y=w^2,x=w^3 v\) in the unscaled determinant, dividing by \(w^{12}\). On \(K\rho\le |w|\le\eta\) the divided polynomial tends uniformly on bounded \(v\)-sets to
\[
                      -v^4+4v^2-1
\]
as \(1/K,\eta\) and the coefficient errors tend to zero. Its roots are four distinct nonzero real numbers \(\pm\sqrt{2\pm\sqrt3}\). There are two cusp branches at the limit, each of degree two over the base and with the two sheets exchanged. The total discriminant has order eighteen, and their mutual intersection multiplicity is six, by the four cross differences of order \(3/2\) in \(y\). The same winding argument gives connected interior, with capped genus seven. The exterior is connected too. A component carrying one cusp has degree at least three, so if there are two such components, they use all six degrees and meet elsewhere by Bézout since \(9>6\). A component carrying both has degree at least six from its intersection with \(x=0\). The exterior thus has capped genus two.

The fixed scaled cut now has no real left ends and four real right ends. The outermost negative pair of \(X\)-values has negative trace and the positive pair positive trace, for large \(K\) by dominance of \(3XY^2\) at \(Y=K^2\). They must pair within signs by regularity. As before eleven projective components require maximality on both capped pieces and both interior marks on one circle. Thus this case requires **seven compact interior loops** in the fixed scaled disk. This reduction alone does not rule them out.

## Simultaneous angular collisions

**Candidate stronger result.** Suppose \(G(0,1)=1/20\) and \(H_G(0,1)\ne0\), with no other nondegeneracy assumptions. For smooth quintic Hessian determinants sufficiently near the triple-factor potential \(x^3 y/3+G\), four transverse real points at infinity cannot give thirteen affine components. We use the five-interior-loop upper bound of [09-horizontal](09-horizontal.md) with the exceptional case in [08-contact](08-contact.md) and the confinement above. The same proof permits arbitrarily small auxiliary matrix perturbations, taken last in each member of a hypothetical counterexample sequence, provided the original leading forms have four simple Hessian roots.

Assume such a sequence. First normalize the four coefficients by the small affine changes of the confinement proof. Write \(g_j=G_j(1,s)\) for the actual leading quintics and \(g=G(1,s)\) at the limit. We may make the matrix perturbations as small as needed compared to every positive scale below. The leading quintics \(g_j\) have exactly one real root by [10-affine](10-affine.md). Four simple infinity marks and thirteen components require at least ten projective circles.

### Locating the marks

All infinity marks stay in a fixed bounded interval of \(s\). On a large fixed complex disk in \(s\) the exterior equation is a small perturbation of the displayed monic-up-to-sign quadratic in \(Z\). Extract its two roots by a fixed large \(Z\)-circle and form their monic quadratic from the first two power sums. Its analytic discriminant, divided by four, tends with derivatives to \(4C(5g-4sg'+s^2 C)\), of degree eight. Take the disk large enough to contain all limiting discriminant roots in its interior. Thus there are eight branch values counted with multiplicity. We may take real folds simple by an arbitrarily small generic matrix perturbation. This also follows directly from regularity on the two-root chart, since at a double root the remaining factor is a unit and the discriminant derivative cannot vanish.

Outside that chart the only real exterior pieces are collars connecting the four ends over large \(|s|\) to the two pairs at the cuts in the confinement argument. Indeed at the limit \(x=0\) gives no other point, by \(H_G(0,1)\ne0\), and the tails are transverse graphs by the asymptotics for \(Z_+,Z_-\). Retain the compact regular pieces between the angular and local cuts, choosing the local cuts sufficiently small after fixing the angular chart. On the chart the extracted roots belong to this exterior by boundedness in \(Z\), and no extra exterior parts can occur by compactness.

With \(2m>0\) real folds we have \(m-1\) circles from bounded positive intervals and at most two more from the ends. Zero folds give at most two. Since the interior contributes at most five compact circles, we need all eight folds real and the two tails closed separately. This also forces \(H_G(0,1)<0\) by the signs of the ends. There are exactly ten projective circles. Consequently all four marks must be in **one** positive angular interval, possibly a tail. In particular all roots of \(C=g''\) are real. After taking a subsequence, the mark limits lie in a closed interval containing no root of \(C\) in its interior. Indeed any limiting discriminant zero between distinct limits would attract real folds separating the marks.

### Counting with endpoint multiplicities

We need four zeros counted with multiplicities of
\(L(g)=5gg''-4(g')^2\)
in that closed interval. First suppose \(g\) has no root of order at least three. If \(C\) is a cube up to scale, write \(g=a h^5+b h+c\) with \(h=s-s_0\). Then
\[
 L(g)=60ab h^4+100ac h^3-4b^2,
\]
contrary to the nonzero coefficient of \(s^6\). Thus on the open interval the preceding strict critical-point argument applies to \(S=L/C\). It gives at most two zeros even with multiplicity, since all critical points are nondegenerate of the same type.

At an endpoint with \(C=L=0\), one has \(g'=0\), \(g\ne0\), and \(L\) vanishes to exactly the order \(m=1,2\) of \(C\). Moreover
\[
 (g'C'/C^2)\to m/(m+1).
\]
Thus \(\operatorname{sgn}(C)S\) has negative derivative just inside such a left endpoint, or positive derivative just inside such a right endpoint, by integrating \(g''=C\) from that endpoint. Every interior critical point of this signed function must be a strict maximum. Hence there is no interior critical point if there is such an endpoint, and there cannot be two such endpoints. This gives at most three zeros counting multiplicities. The argument works equally for a quartic in place of \(g\), since a hyperbolic quadratic \(C\) has \(CC''/(C')^2\le1/2\) wherever defined. If the interval collapses to a single point use the same one-point multiplicity bounds.

### Triple root of the leading quintic

Suppose \(g\) has a triple root \(s_0\). After translation and scalar normalization write \(g=h^3(h^2+p h+q)\), \(h=s-s_0\). The quadratic is strictly positive: two simple real roots would force three real roots nearby, and a double real root would give \(L(g)\) only the two roots of \(g\), of orders four and two. In that double case no single closed interval between successive roots of \(C\) contains both, since \(g'\) vanishes at both and Rolle gives an intermediate zero of \(C\). We handle the order-four collision at the triple point below. For the positive quadratic, hyperbolicity of \(C\) implies \(p^2\ge10q/3\), hence after reflection \(p>0\). We have
\[
 C=2h(10h^2+6p h+3q),\qquad
 L(g)=h^4\{(10q-4p^2)h^2-6pq h-6q^2\}.
\]

Both residual real roots are strictly left of \(-3p/10\), since the concave quadratic there has negative derivative and value
\(q^2(2.7r-.36r^2-6)<0\), where \(r=p^2/q<4\). A zero of \(C\) therefore separates them from the triple point. Hence all four marks would have to converge to the triple point.

Center each \(g_j\) at its nearby zero of the second derivative and dilate the argument by \(\tau_j\), the maximum of the absolute constant coefficient to the \(1/3\) power and the absolute linear coefficient to the \(1/2\) power in centered coordinates. This is positive by simplicity, tends to zero, and division by \(\tau_j^3\) gives, on a subsequence and after scalar normalization, the limit \(P(w)=w^3+bw+a\), \((a,b)\ne(0,0)\). Then
\[
 -L(P)/6=w^4-bw^2-5aw+2b^2/3
\]
must have four real roots with multiplicity. Indeed \(L\) commutes with scaling up to a scalar and all four nearby roots are captured on a fixed large scaled disk by continuity of the roots. But their sum of squares is \(2b\), forcing their product at most \(b^2/4\) by AM–GM, and equality at \(b=0\) would also force \(a=0\).

### Quartic root of the leading quintic

Finally let \(g\) have a root of multiplicity four. A fifth power is excluded by \(H_G(0,1)\ne0\). All six roots of \(L(g)\) are then at the quartic root. Center \(g_j\) at the nearby zero \(s_j\) of its third derivative. Take \(\tau_j\) to be the maximum of the absolute values of its centered coefficients of order \(k=0,1,2\) to the powers \(1/(4-k)\). As before this scale is positive and tends to zero. Write \(s=s_j+\tau_j w\).

Passing to a subsequence gives \(g_j(s)/\tau_j^4\to P(w)\), a quartic with no cubic term, not a pure power. It has constant weak sign since the unique real root of \(g_j\) is near the other simple root of \(g\). In particular it has no triple root. The degree-six \(L(P)\) captures all six marks over the complex numbers on a fixed large scaled disk, by the same argument.

We show the four real mark limits again have no root of \(P''\) strictly between them and that \(P''\) is hyperbolic. Put \(\nu_j=\max(|s_j|,\tau_j)\), and pass to limits \(s_j/\nu_j\to\alpha,\tau_j/\nu_j\to\beta\). Scale \(Z=\nu_j\tau_j^2 Z'\) and divide the exterior equation by \(\nu_j^2\tau_j^4\). It tends on compact sets to
\[
 -(Z')^2+\left(4(\alpha+\beta w)P''-8\beta P'\right)Z'
                      +4\beta^2 L(P).
\]
Indeed the constant term follows from the leading Hessian identity. In the coefficient of \(Z\) the leading Hessian entries are
\(20g_j-8s g_j'+s^2g_j'',4g_j'-s g_j'',g_j''\),
of respective orders \(O(\nu_j^2\tau_j^2),O(\nu_j\tau_j^2),O(\tau_j^2)\).
The quartic Hessian entries are \(2s+o(\nu_j),1+o(1),o(1)\), using exact elimination of \(x^4\). The quadratic coefficient tends to \(-1\) and the higher ones are bounded. Matrix errors can be taken smaller than all these scales.

The limiting discriminant divided by four is
\[
 4P''\left((\alpha+\beta w)^2P''-4\beta(\alpha+\beta w)P'+5\beta^2 P\right).
\]
This is not identically zero: if \(\beta>0\) the second factor has leading quartic coefficient \(\beta^2\) times that of \(P\), and otherwise it equals \(P''\). Each finite zero attracts exterior branch values by extracting the same two bounded roots in the scaled chart. All branch values are real and none lie strictly between the four marks. Thus \(P''\) is hyperbolic with no root strictly between the extreme scaled real mark limits. The preceding endpoint argument for a quartic now gives the required contradiction. This completes the reduction for \(H_G(0,1)\ne0\). The case of a vertical infinity mark is not covered.


### Vertical infinity mark, except for pure powers

The argument also works when \(H_G(0,1)=0\) unless \(G\) is a pure fifth power. First modify the exterior decomposition. There is an additional line \(x=0\) since the determinant vanishes identically there. In the chart \(y=1\) the equation near the line is
\[
 x\{-x^3Z^2+2(N_{22}-xN_{12})Z+H_G(x,1)/x\}=0,
\]
where the entries of \(N\) are now evaluated at \((x,1)\). The second factor has nonzero \(Z\)-derivative along the line for bounded \(Z\). Thus on the line, away from the origin, the only singularity is an ordinary real transverse node at \(Z_0=-\partial_x H_G(0,1)/(2N_{22}(0,1))\). The \(Z_-\) angular tails approach this point on the second factor. The \(Z_+\) tails approach the cusp at the origin. The other two local ends approach the vertical line. These descriptions provide the same regular collars, now with cuts also at the node. At the smooth branch through the origin one may use the local projection already proved in the confinement argument. A small regular perturbation of the node pairs each of the two \(Z_-\) ends with a vertical-line end, by the ordinary saddle normal form. It supplies no compact loops. Thus we still need eight real folds in the finite angular chart and separate closure of its two tails. A circle containing marks both near the vertical direction and at bounded \(s\) must use a tail. In particular a finite limiting mark on that circle cannot have any limiting angular fold strictly between it and that tail's infinite end.

Rescale \(g\) to be monic and center at \(s=s_0\) to remove the fourth term. Vanishing of \(H_G(0,1)\) then kills the cubic term. Since \(g''\) is hyperbolic it must be a cube, so \(g=h^5+c h+d\) where \(h=s-s_0\). Both factors of the angular product are hyperbolic. The quintic factor becomes
\[
 W=5h^3(h+2s_0)^2+c h+5d-4s_0 c.
\]
In particular \(W'\) is hyperbolic with a critical point at zero, a local minimum if \(s_0\ne0\), so \(c\le0\). If \(s_0=0\) then \(W'=25h^4+c\) forces \(c=0\). At \(c=0\) the derivative has a repeated root at zero, so \(W(0)=0\) by interlacing. This is the excluded pure power.

For \(c<0\) scale \(h,s_0\) by \((-c)^{1/4}\), and divide by the corresponding fifth power to take \(c=-1\). Reflect if necessary to have \(d\ge0\). The finite Hessian polynomial is now
\[
 L(g)=-60h^4+100d h^3-4 .
\]
Its vertical root has order two. At most two roots counted with multiplicity are real and finite, necessarily positive, with the smaller at most \(5d/4\). Hence we need these two finite marks and two vertical ones. In particular \(L(g)\) must attain a nonnegative value, forcing \(d>1/2\) by evaluating at \(5d/4\).

The left tail cannot work because \(g''\) vanishes at zero. If \(s_0>0\), \(W\) is positive for \(h\ge0\) since \(5h^5-h+5d>0\), yet all roots cannot be negative because the linear coefficient is negative. Otherwise put \(u=-s_0>0\). The largest root \(r\) of \(W\) exceeds \(2u\), since \(W'(2u)=-1\) and \(W'\) has positive leading coefficient. But \(5d=4u+r-5r^3(r-2u)^2\le4u+r<4r\). Thus a fold lies strictly beyond the smaller finite mark, excluding the right tail too.

## Pure power at a vertical mark

Suppose now \(g\) is a fifth power times a positive constant. We keep the same chart and the same node argument as in the previous section, which did not require that the vertical root be isolated on the leading form. Normalize the leading quintics individually to be monic by multiplying the potentials by positive constants and rescaling the exterior variable \(Z\) by the reciprocal normalization as needed, so the quartic Hessian in that variable still tends to the matrix with entries \(2s,1,0\). More explicitly, after multiplying a potential by \(m\), substitute \(Z/m\) in the homogenized matrix, keeping the original quartic coefficient. The whole argument can be made with the original leading forms before the arbitrarily small matrix perturbations, which we may take negligible compared with all scales and root separations below.

Use the center \(s_j\) killing the fourth term and write
\[
 g_j(s_j+\tau w)=\tau^5 P_j(w),\qquad
 P_j=w^5+a_j w^3+b_j w^2+c_j w+d_j .
\]
Here \(\tau\to0\) is chosen by the maximum rule, so the four displayed lower coefficients have maximum absolute value one. Pass to limits \(P_j\to P\), with coefficients denoted by omitting subscripts. Put \(\nu=\max(\tau,|s_j|)\) and pass to limits \(\alpha=\lim s_j/\nu,\ \beta=\lim\tau/\nu\). On the scale \(Z=\nu\tau^3 Z'\) the same entry calculation as in the quartic-root case gives a limiting quadratic after division of the determinant by \(\nu^2\tau^6\), with discriminant divided by four
\[
 4P''\left((\alpha+\beta w)^2P''-4\beta(\alpha+\beta w)P'+5\beta^2 P\right).
\]
It has degree eight for \(\beta>0\) and degree six for \(\beta=0\). As before all its roots are real and cannot lie strictly between limiting scaled marks. In particular \(P''\) is hyperbolic.

If \(a\ne0\), then \(L(P)\) has degree six. All marks stay in a bounded scaled chart. The endpoint and multiplicity arguments already given apply to \(P\). In the quartic-root subcase the second zoom works verbatim: in physical coordinates the total scale is \(\tau\) times the new scale, and the leading quartic coefficient acquires an extra factor \(\tau\). Accordingly multiply the scale for \(Z\) there by the same factor and the divisor for the determinant by its square. In particular the subzoom still forces hyperbolicity and separation by the second derivative.

Otherwise \(a=b=0\) by hyperbolicity, and \(P=w^5+cw+d\). If \(\beta>0\), the second angular factor after division by \(\beta^2\) is exactly the vertical-mark polynomial \(W\) above with \(s_0=\alpha/\beta\). Hence \(c<0\) or \(P\) is a pure power, the latter impossible. At least the smaller finite mark must be trapped strictly between angular folds by the preceding vertical-mark proof, so it cannot be on a circle with the escaping marks. We are left with \(\beta=0\).

### The two clusters when \(\beta=0\)

Write \(\kappa=\tau/s_j\to0\), keeping its sign. Six angular folds approach \(w=0\) by the first zoom. Two lie at \(w\sim-2/\kappa\): indeed on the scale \(s=s_j(1+z)\) the normalized leading form tends to \(z^5\) on dividing by \(s_j^5\), and the angular discriminant divided by \(s_j^8\) tends to a positive multiple of \(z^6(z+2)^2\), by the same expansion with \(Z=s_j^4 Z'\).

Put
\[
 r=\max\{|a_j|^{1/2},|b_j|^{1/3},
         |\kappa c_j|^{1/3},|\kappa^2 d_j|^{1/3}\}.
\]
It tends to zero. Denote the simultaneous limits of
\[
 a_j/r^2,\quad b_j/r^3,\quad \kappa c_j/r^3,\quad
 \kappa^2 d_j/r^3
\]
by \(A,B,C,D\), respectively, again with maximum absolute value one. For \(w=r x\) put \(U=20x^3+6A x+2B\). The limiting angular discriminant on this scale is a positive multiple of
\[
                         U(U-4C+5D).
\]
Indeed in the entries \(N_{22},N_{12},N_{11}\) divide by \(\tau^3r^3\) times \(1,s_j,s_j^2\), respectively. The limits are \(U,4C-U,20D-8C+U\). Use \(Z=s_j\tau^3r^3 Z'\); the quartic entries retain the same leading terms since \(s/s_j\to1\), with all lower layers negligible. This proves the formula by taking the quadratic discriminant. Both cubics must be hyperbolic. Thus \(A<0\), or
\[
                A=B=0,\qquad 4C=5D\ne0.
\]

For \(c\ne0\) the second possibility is excluded since \(|\kappa^2 d_j|\ll|\kappa c_j|\). For \(c>0\), \(L(P)\) has marks of both signs separated by the six folds near zero. For \(c<0\), there are at most two finite marks, and the reversed Hessian polynomial
\[
 v^6 L(P_j)(1/v)
 =10a_j+30b_j v+(60c_j-6a_j^2)v^2+(100d_j+O(a_j b_j))v^3+\cdots
\]
has no real root tending to zero. Indeed \(a_j\asymp-r^2\) in signed order and \(b_j=O(r^3)\), and the quadratic coefficient is bounded strictly below zero.

It remains that \(c=0,d\ne0\). Then \(L(P)=100d w^3\), so three roots approach zero and three escape to infinity in \(w\), counting complex roots and the projective point. The multiplicities of real roots in these clusters must be one and three, in some order. If \(|c_j|^2/r^3\to\infty\), the near-zero cluster has only one real root by scaling \(w=|c_j|^{2/3}x\) in \(L(P_j)\), giving \(100d x^3-4\) after division by \(c_j^2\). Otherwise, passing to a finite limit \(E\) of that ratio, take \(w=r x\) to get
\[
              L(P_j)(r x)/r^3\longrightarrow 5d U(x)-4E .
\]
For \(A<0\) three real roots from this cluster cannot all be on the same angular interval. If they were, their limits would all be weakly to one side of the roots of \(U\), since two angular folds at \(w\sim-2/\kappa\) may be distant but one of the four marks must escape.

But the two distinct critical points of \(U\) interlace the roots of both cubics. In the exceptional case \(A=B=0\), \(E=C^2 d/D>0\) since \(D\ne0\), giving again only one real near-zero root. Thus all three escaping roots must be real.

When \(A<0\), their reciprocals \(v_i\to0\) have product of absolute size comparable to \(r^2\) by the reversed polynomial. They satisfy \(\sum 1/v_i=O(1)\), since the logarithmic derivative at zero is \(3b_j/a_j=O(r)\) and all other roots remain away from zero. Hence the \(v_i\) have both signs and the two smallest absolute values are comparable. In fact \(\min |v_i|/|\kappa|\to\infty\): otherwise two are \(O(|\kappa|)\), making their triple product \(o(\kappa^2)\), whereas \(r^2\gtrsim|\kappa|^{4/3}\). The three corresponding \(s=s_j+\tau/v_i\) therefore stay within the finite angular chart. They lie on opposite sides of the folds near \(w=0\), impossible.

In the exceptional case \(A=B=0,\ 4C=5D\ne0\), we have
\(c_j\sim5\kappa d/4,\ a_j=o(|\kappa|^{4/3}),\ b_j=o(\kappa^2)\).
The single near-zero real mark has the sign of \(d\) in \(w\), strictly separated from the scaled folds at \(x=0\). The three small reciprocal roots satisfy
\[
                     \sum_i v_i=-3\kappa/4+o(|\kappa|).
\]
Indeed factor the reversed polynomial as the monic cubic of those roots times a polynomial tending to \(100d\). Comparing constant, linear and quadratic coefficients successively gives this sum.

If \(d\) and \(\kappa\) have the same sign, at least one \(v_i\) has opposite sign and magnitude at least \(|\kappa|/5\). The corresponding mark has bounded physical \(s\) and lies across the central folds, impossible. If the signs differ, the near-zero mark lies strictly between the central cluster and the folds at \(w\sim-2/\kappa\). Consequently every escaping mark must lie in that bounded physical interval, with each \(v_i\) of sign opposite to \(\kappa\) and magnitude at least \((1/2-o(1))|\kappa|\). This contradicts the sum. This excludes the pure power as well.

**Scope.** The last sections are a candidate exclusion of thirteen affine components for the transverse four-mark case throughout the stated triple-factor neighborhoods with \(G(0,1)\ne0\). They need independent review in conjunction with the cited local obstructions.


### Transfer to singular members

In fact the argument gives **at most twelve affine components throughout a neighborhood of each such potential**, counting isolated points. For a hypothetical sequence with thirteen use [10-affine](10-affine.md), section “A reduction including singular examples”. After the prescribed small affine changes, we may smooth the matrix in cubic entries by arbitrarily small amounts to retain at least thirteen affine components with four transverse marks. In the three-direction case two of these marks tend to the multiple direction, and one to each simple direction as the smoothing tends to zero at fixed member. Each such member has three or four distinct leading Hessian roots, and the seven-coefficient confinement scale is positive since the zero-scale singularity precludes even ten projective components by normalization.

For precision when using the algebra of the leading forms, choose auxiliary leading quintics as close to the actual ones as desired, having four simple Hessian directions converging to the marked directions with exactly these multiplicities. Only the three-direction case requires a change. For a double Hessian root with nonzero rank-one matrix, vary the leading quintic Hessian value on the kernel at that point with sign producing two real roots. This is possible since the three entries there vary freely, and the determinant has nonzero differential. In the remaining case the univariate leading quintic begins \(a t^3+O(t^4)\) at the multiple root, with \(a\ne0\). Adding a constant \(\gamma>0\) and setting \(t=\gamma^{1/3}w\) gives the scaled limit \(-6a^2w^4+30aw\) for \(L\) after division by \(\gamma^{4/3}\). This supplies exactly two nearby real roots, preserving the two simple ones elsewhere. These exhaust the possibilities by the same binary classification in 10-affine.

Use these auxiliary quintics only for the marked-root calculations, keeping the actual matrix smoothings for the geometry. Here are explicit relative-size conventions ensuring the two uses agree. For member \(j\) put \(\eta_j\) equal to the minimum of \(1/j\), the positive confinement scale, and the coefficient distance of its monic leading quintic to the closed locus of monic quintics with a real root of multiplicity at least four. This distance is positive since such a multiplicity is incompatible with three leading Hessian directions. Take both coefficient errors and the distances of the four corresponding projective marks below \(\eta_j^j\), possible by the fixed-member statements above.

Every physical scale needed for a comparison with the exterior quadratic or placement of marks is bounded below by a fixed positive power of \(\eta_j\) up to constants. Indeed the first pure-power scale is at least a constant times \(\eta_j\), since replacing the centered polynomial by its pure power costs at most a constant times that scale. Similarly, the quartic-root scale, if used, has this lower bound by deleting the three lower centered terms at a zero of the third derivative. This still holds for a quartic-root subzoom after the pure-power zoom: undoing the centered dilation multiplies a coefficient of order \(k\le2\) by \(\tau^{5-k}\), with physical centers bounded. In the exceptional two-cluster argument \(|\kappa|\gtrsim\tau\), and \(r\gtrsim |\kappa|^{2/3}\) since at least one of \(c,d\) is nonzero. The final triple-root zoom uses only the auxiliary algebra, with no geometry compared at that scale. Thus all compared limits are unchanged. This proves the transfer, subject to the cited inputs.
