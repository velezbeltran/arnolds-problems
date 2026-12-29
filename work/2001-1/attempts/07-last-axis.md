# Single pure fifth power, plus sign · 29 December 2026 UTC

[2001-1](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate proof, pending hostile review.** In a coefficient neighborhood of
\[
                    (x^4+y^4)/12+x^5/20
\]
there are at most nine compact affine components of the Hessian zero set, including isolated points. This addresses the last squarefree-quartic case of [07-double-axis](07-double-axis.md), using its intrinsic cut at the triple contact, analytic reduction of a simple-line contact, and weighted obstruction at that contact. The assertion concerns a neighborhood, not all quintics.

## Normalizations and gluing

As in that note suppose a sequence of counterexamples tends to the specified polynomial. By a near-identity affine change and scalar multiplication arrange the entries of the Hessian in the form
\[
\begin{aligned}
 A&=x^2(1+x)+3b x^2y+3cxy^2+d y^3+\lambda y^2+uy+a,\\
 B&=b x^3+3c x^2 y+3d xy^2+e y^3+2\lambda xy+u x+v y+m,\\
 C&=y^2+c x^3+3d x^2y+3e xy^2+g y^3+\lambda x^2+v x+k.
\end{aligned}
\]
Indeed translation removes the pure cubics, two shears remove the quartic terms of bidegrees \((3,1),(1,3)\), and the two diagonal scales and scalar multiplication fix the pure quartics and the pure \(x^5\) coefficient. The derivative of these seven normalizations is invertible at the limit. In this order it is block triangular with nonzero first two diagonal blocks and a final block of exponent rows \((4,0,1),(0,4,1),(5,0,1)\).

Let
\[
              r=\max(\sqrt{|a|},\sqrt{|k|},\sqrt{|m|},|u|,|v|).
\]
It is positive as in the central scale of 07-double-axis. The earlier smoothing argument there allows us to assume smooth complex projective determinants, with symmetric cubic entry errors smaller than \(r^{20}\) throughout. The marked compact components survive. In the calculations below all limits and rate estimates concern the normalized entries up to those errors. The two double axes meet at \(O=[0:0:1]\), and \(x=0\) meets the simple lines \(L=\{z+x=0\},M=\{z=0\}\) at \(I=[0:1:0]\). The other axis meets these at \(J_L,J_M\), over \(x=-1,\infty\).

We use real cuts of complex curves and cap their boundary circles as in the earlier note. With three connected invariant pieces in a triangle, joining any side by two conjugate necks loses at least two genus units for real counting, since cutting both leaves the three pieces connected. Otherwise all necks below are real. An exchanged pair of sheets over a symmetric base disk boundary gives one reflected circle when its squared difference has odd winding. Indeed conjugation on the base fixes opposite endpoints, and odd winding forces opposite signs of the squared difference there, giving two fixed points upstairs.

Relative to the Harnack maximum, the loss is at least the sum of individual deficits, with two more units for every forced decreasing gluing beyond a spanning tree. Thus with ten or eleven projective circles all marks on each piece must belong to a single circle. Otherwise join the other two pieces once first, and use a gluing from each distinct marked circle to the rest. When a piece has two marks towards each of the others, they cannot alternate by neighbors. Join the other two first, then use both gluings to one neighbor. The second of these must split, separating the two alternating marks towards the other neighbor while their partners stay together. A third decrease is then possible.

Moreover at eleven circles, **each pair of distinct arcs between consecutive marks on a given piece belongs to distinct final circles**. Start with a tree joining the other pieces and use one mark on the given piece last in that tree. Every remaining gluing must split. On the original marked circle minus the first mark, each further cut has its partner outside this interval and separates the two new subintervals permanently. This also holds if one additional unmarked cap simply fills a disk.

## Constructing the pieces

At \(I\) take the connected piece \(T\) in the intrinsic cut of 07-double-axis, carrying both simple lines up to \(J_L,J_M\). The remaining middle piece \(P\) uses the strip along \(x=0\). The piece \(Y\) along \(y=0\) carries a double covering after capping. At each \(J\) use the analytic reduction from that note in the small contact disk:
\[
              \ell y^2+\alpha(\ell)y+\beta(\ell)=0 ,
\]
with the local unscaled transverse coordinate in the appropriate chart. Over the projective transverse line this adds one cap with a mark over \(\ell=0\), towards \(T\). The near-identity change of the longitudinal coordinate is understood. The reciprocal equation gives one graph for all \(|y|\) above a fixed small radius, and all actual finite points below this cutoff are smooth. A whole fiber would force a singular intersection with the residual quadratic near zero. Thus the completed covering over the disk is smooth of degree two. The two marks are over \(-1\) and infinity in the resulting real base circle, using the original inverse coordinates to label the contact bases.

For clarity, the coverings can be joined without any assumed lower bound on a separation of roots at a fixed boundary. In each transverse linear projection there are uniformly boundedly many critical values, by Bézout for the sextic and its polar, with the point of projection itself excluded. On each required fixed base collar, after taking a subsequence choose the cutting circle in the indicated radius range avoiding all limits of these values. This works in moving scaled coordinates too. On smaller subcollars the local sheets are analytic graphs converging to the limiting axis, with derivatives converging by Cauchy estimates. A coordinate tilt preserving the base coordinate on the axis, or a change tending to the identity with its derivatives, therefore gives the same boundary covering by deformation. In the case of a fixed tilt use the interpolating projections on those sheets, whose derivatives converge to one there. One can identify the two copies of the base boundary by the same angular parameter, moving the lifted boundaries inside their unbranched collars. All this respects conjugation. Away from the disks the two near-axis roots exist with multiplicities by separation from the other roots on fiber boundaries, exactly as in the original strip construction.

It remains to cut at \(O\). On the scale \((x,y)=r(X,V)\), dividing by \(r^4\), the limiting determinant is
\[
    H=(X^2+U V+A_*)(V^2+D X+C_*)-(U X+D V+M_*)^2,
\]
where the coefficients are the limits of \(u/r,v/r,a/r^2,k/r^2,m/r^2\) respectively, denoted by \(U,D,A_*,C_*,M_*\). At least one is nonzero. Along the outgoing near-horizontal pair use the projection onto \(X\) and take a large fixed circle. The winding of the squared difference in \(V\) is given by the first applicable row.
\[
\begin{array}{c|c}
 D\ne0&1\\
 C_*\ne U^2&0\\
 U M_*\ne0&-1\\
 M_*^2\ne A_* C_*&-2
\end{array}
\]
Indeed the leading equivalents for \(V^2\) are \(-D X,\ U^2-C_*,\ 2U M_*/X,\ (M_*^2-A_*C_*)/X^2\) in order, by substitution. Each persists for a tilted generic common projection by \(V=o(X)\). As in the earlier homogeneous comparison, throughout the annulus from this scale to a fixed small radius the two axis groups stay separate. On each intermediate circle of radius \(s\) divide the entries by \(s^2\); the errors from the diagonal model on bounded scaled sets are \(O(r/s)+O(s)+o(1)\). The near-horizontal group over this annulus belongs to \(Y\). At the large scaled cut cap its boundary covering by two ordinary disks or by one simply branched disk in the exchanged case. This completes the degree-two cover of the base sphere, adding marks over zero.

In these four cases \(P\) is connected. Repeat the summed cross-difference winding calculation of the second-strip criterion in 07-double-axis, with the small scaled disk at \(O\) now replacing the fixed one. In a partition the contribution from splitting the two outgoing horizontal sheets is at worst minus one, compensated by at least two positive cross differences with the vertical pair. The four cross differences between distinct directions have winding one individually, or the corresponding total when exchanged. On the vertical pair if split the difference section in \(\mathcal O(1)\) contributes one minus the omitted inner difference winding at \(I\), hence at least one, or exactly one when the residual conic cut leaves the whole double axis. The local trivializations differ from the projection trivialization by units extending over the disks. Thus the same contradiction applies.

Two central cases remain.

* If \(U=0\) after all four tests fail, then \(H=(X^2+A_*)V^2,\ A_*\ne0\). The two vertical lines extend the middle piece to two simple contacts on the double horizontal line. Each contributes one cap on \(Y\) by the same analytic contact argument as at the \(J\)'s, now in scaled coordinates. The middle piece stays connected: on the large scaled circle the vertical pair has nonzero constant limiting separation and difference winding zero. The previous winding sum for a split vertical pair would require a positive contribution, impossible without any contact between the two groups there. If \(A_*>0\), the two contacts are conjugate and already exclude ten. Otherwise their marks are at two nearby real base positions tending to zero. At each there must be a real branch point in an arbitrarily small fixed scaled neighborhood. In its absence the covering over a small real interval would give two real lifts throughout, since the added cap is real. At most one lift meets the single cap. The other would connect regular pieces on opposite sides of the contact, having opposite trace signs by \(X^2+A_*\). This is impossible in the common affine chart. Here and at \(J_L\), the cap can be taken with the whole cap projecting arbitrarily close to the marked coordinate by the reciprocal graph and convergence of \(\alpha,\beta\).
* Otherwise \(U\ne0,\ M_*=A_*=D=0,\ C_*=U^2\), and
\[
                   H=V(X^2 V+U V^2+U^3).
\]
The residual curve is smooth affine and disjoint from the line \(V=0\). Its compact model \((XV)^2=-UV(V^2+U^2)\) has genus one with only one real circle. Its two missing points are real, over \(V=0,\infty\), one towards the horizontal pair and one towards the vertical pair. The latter is an exchanged pair on a single boundary, as \(X^2\sim-U V\). On a sufficiently large scaled disk the line gives a disk filling one horizontal cap and the residual piece persists with both ends. Indeed the limiting roots over the large base boundary are separated and the entire affine curve there is smooth, so equivariant persistence on compact pieces applies. The middle piece is connected because the vertical pair exchanges, and the residual curve attaches to it. The elliptic part forces one unit of deficit by cutting at its single vertical boundary, which connects it to the rest of the middle piece. The other horizontal end gives just one mark on \(Y\) towards \(P\). We treat this case separately below.

In all cases \(Y\) is connected, since there must be a branch near \(J_L\) by the trace argument just given. In detail, a local unbranched covering with the real pole would have two real sheets. The one avoiding the added disk passes from the negative to the positive trace side of \(x=-1\) along \(y\to0\), impossible. On the interval the disk occupies just one sheet since it is connected and its projection stays inside the contact disk. In fact one can use a real interval with **no real** branches: along it the real portion of the added disk is connected and cannot meet both disjoint sheets. Thus a real branch is forced near \(J_L\).

## The marked interval

The real circle of \(Y\) carrying the marks doubles a closed allowed interval on the real base, since at least one real branch exists. All real branches are outside the interior of that interval. Its complementary open gap lies between consecutive marked base positions. If this gap lies between \(-1\) and infinity on the side \(x<-1\), then for an ordinary pair over zero the two lifts of zero separate the marks at \(-1,\infty\) on the doubled interval. This is forbidden alternation. A single ramification mark over zero is impossible, since zero is interior. In the case of the two nearby central contacts, real branches near those contacts likewise cannot occur in this interior. This leaves only the residual elliptic case for such a gap.

Every other gap places \(x=-2\) inside the marked interval with \(-1\) and infinity on opposite sides of it. The two lifts of \(-2\) therefore lie on distinct arcs between the marks. Their affine traces are negative. Each arc has positive trace at one end since the ends at \(J_L\) and the two ordinary ends towards the center have positive trace, and only one mark is over infinity. For ordinary central ends and the horizontal end of the residual elliptic piece this follows at the large scaled circle by \(X^2\) dominating, and at \(J_L\) on the limiting line by \(y^2>0\). For the two nearby central contacts the ends on the simple lines have positive trace by \(V^2>0\) at a fixed small scaled transverse cutoff. Hence both arcs have to encounter the line at infinity. To allow ten compact ovals there would have to be eleven projective circles, but then the two arcs belong to different ovals by the splitting argument. This contradiction proves the reduction to the residual elliptic case, with all actual real branch values of \(Y\) on the side \(x<-1\), allowing endpoints.

## Residual elliptic case and forced coefficients

The elliptic part already costs one unit. Thus there are exactly ten projective circles, none meeting infinity, and \(Y\) is maximal. All its branch points are real, hence on the stated negative side. Indeed a connected degree-two cover with a real branch has as many circles as half its real branch count, while the Harnack maximum is half the total branch count. The squared difference on the outgoing near-horizontal pair has winding \(-4\), since one limiting root is zero and the other is equivalent to \(-U^3/X^2\). There are no branches at all in the annulus from this cut to a fixed small circle about \(x=0\). Thus the squared difference in the original transverse coordinate has winding \(-4\) also on every sufficiently small fixed circle. Use here the actual \(x\) projection all along this horizontal strip. It separates the two near-horizontal roots in their small fiber group with multiplicities, regardless of whether the other roots have any finite limit. The grouped roots are bounded by a small multiple of the base radius on the annulus, by the intermediate scale comparison above.

Let
\[
   S=\max(r,|b|,\sqrt{|c|},|d|,\sqrt{|\lambda|},\sqrt{|v|}).
\]
Pass to a subsequence and denote the limits of \(b,u,d\) divided by \(S\) and of \(c,\lambda,v,k\) divided by \(S^2\) by hats. On any fixed small circle about zero substitute \(y=S V\) and divide by \(S^2\). The limiting quadratic is
\[
  x^2(1+x)(V^2+3\widehat d x^2 V+\widehat k+\widehat v x+
                \widehat\lambda x^2+\widehat c x^3)
                  -(\widehat b x^3+\widehat u x)^2 .
\]
Both roots converge with multiplicities by a uniform fiber bound on the circle. The limiting squared difference is holomorphic at zero, so must vanish identically. Otherwise on a small circle avoiding its zeros its winding is nonnegative. Equating coefficients gives
\[
 \widehat d=0,\qquad
 (\widehat u,\widehat k,\widehat v,\widehat\lambda,\widehat c)
 =(-\widehat b,\widehat b^2,-\widehat b^2,-\widehat b^2,\widehat b^2).
\]
Here \(\widehat b\ne0\) by the maximum defining \(S\) and \(u/r\to U\ne0\). After possibly reflecting \(y\), use \(t=b>0\) as scale. Thus \(u\sim-t,\ k\sim t^2,\ v\sim-t^2,\ \lambda\sim-t^2,\ c\sim t^2\), and \(a,m=o(t^2)\).

Put \(h=\max(t,|d|^{1/3},|e|^{1/2})\). Then \(g=o(h)\), since otherwise on a subsequence at infinity in \(y=1\) the determinant divided by \(g\) tends to \(x^3\) at fixed nonzero \(x\), forcing a sign change. If \(h/t\to\infty\), the weighted obstruction in 07-double-axis applies with \(U(X)=X^2,\ P=X^3+d_*,\ E=e_*\), where the stars are limits of \(d/h^3,e/h^2\) and at least one is nonzero. Its cases 1–3 cover all possibilities. Thus \(d=O(t^3),\ e=O(t^2)\). In fact \(g=O(t^2)\) by the same sign-change test at fixed \(x\), since all other contributions are now \(O(t^2)\).

We need one more order of cancellation. Put \(F(x)=(AC-B^2)(x,0)\). The coefficient of \(y\) in the determinant is \(O(t^3)\) by substitution. If \(\|F\|/t^6\) were unbounded, using a coefficient norm, pass to a subsequence and substitute \(y=\sqrt{\|F\|}\,V\), dividing by \(\|F\|\). The limit is now \(x^2(1+x)V^2+F_0(x)\) with \(F_0\) nonzero. The squared difference has at worst a double pole at zero, again contradicting winding \(-4\). Thus \(F=O(t^6)\), in particular \(c-b^2=O(t^6)\) by its sixth coefficient.

At infinity the determinant is strictly negative. A continuous real symmetric matrix of odd homogeneous degree on a projective line cannot stay definite, since on the double cover it changes to its negative. In the chart \(x=1\) the constant term of the infinity determinant is \(O(t^6)\), its linear coefficient is \(3(d-bc)+O(r^{20})\), and its second derivative on a fixed small interval is \(O(t^2)\). Testing at \(y=\pm t^2\) gives \(d-bc=O(t^4)\), hence \(d/t^3\to1\).

## Final quartic at infinity

At \(I\) use \(x=tX,z=tZ,y=1\), and let \(\xi=X+1\). Dividing the determinant by \(t^4\) gives the limit
\[
        G=Z\{\xi^3+Z(\xi^2-2\xi)-Z^2\}-E^2,
                       \qquad E=\lim e/t^2 .
\]
Indeed the first scaled entry is \(X^3+3X^2+3X+1+Z(X^2-1)-Z^2\), the mixed entry tends to \(E\), and the last to \(Z\). The large scaled cut has the near-axis squared-difference winding one, as its roots satisfy \(X^2\sim Z\). Hence the intrinsic argument applies directly in these coordinates. The inner piece is connected with three marked ends, two towards the simple lines and one towards the vertical pair.

For the genus count, the double cover \(Y\) has genus four. One way to see the count is to use the squared difference along the axis outside \(O,J_L,J_M\). It transforms as a section of \(\mathcal O(2)\) in the normal line coordinate. Its winding at \(O\) is \(-4\). At each \(J\), in the capped local quadratic model, its winding equals the number of local branch points minus two, from the squared leading coefficient \(\ell^2\). These windings agree on the transition collars because the base-coordinate change tends to the identity with its derivatives. More explicitly, during the change the two local graphs have uniformly small slope on the fixed collar, so the two values in the transverse coordinate vary continuously without coinciding; their squared difference has constant winding. The sum of the three disk windings and the number of other branch points is two by the degree of the bundle, as in 07-double-axis. Therefore the total branch count is ten. The two horizontal caps at \(O\) are unramified.

The middle piece capped has genus at least one and costs one unit of deficit. In fact its genus is exactly one. Away from \(O,I\) the vertical pair after \(x=\sqrt t\,X\) in the ordinary affine chart has limiting equation \(X^2=y\) on compact base subsets, since \(A/t\to X^2-y, C\to y^2, B=o(\sqrt t)\). At the outgoing scaled cuts its squared-difference winding is one at both ends. The same degree-two winding count on the vertical axis gives no intervening branch points, including in the two intermediate annuli. For this count the boundary coordinates at the moving cuts can be chosen as the corresponding linear base coordinates on the axis, since the leading near-axis asymptotics at large scaled radius give the same winding for any fixed generic tilt. Thus this part is an unbranched connected annulus attached to the elliptic part by one boundary circle. The genus count of the whole curve, with two simple-line necks, one vertical and one horizontal neck between three connected pieces, now gives genus \(10-4-1-(4-3+1)=3\) for the capped inner piece at \(I\). It must be maximal with all three marks on one circle, so three further real circles must occur wholly inside the fixed large scaled cut.

For \(E\ne0\), these three circles require at least six points with \(G_\xi=0\) on the perturbed equation, by extrema of \(Z\). The limiting equations can account for at most three, with multiplicities. Indeed \(Z\ne0\), and differentiation gives
\[
  Z=3\xi^2/[2(1-\xi)],\qquad
 E^2=\frac{-3\xi^5(8-\xi+2\xi^2)}{8(1-\xi)^3}.
\]
Real solutions require \(\xi<0\) or \(\xi>1\). On the negative ray the right side decreases strictly, and on the latter ray it decreases to a single nondegenerate minimum then increases. To check, the logarithmic derivative has numerator
\[
       5(8-\xi+2\xi^2)(1-\xi)+\xi(4\xi-1)(1-\xi)
                                  +3\xi(8-\xi+2\xi^2)
\]
over \(\xi(1-\xi)(8-\xi+2\xi^2)\). The numerator is positive on the negative ray and has just one simple root on \((1,\infty)\), as seen by shifting \(\xi=1+s\) and counting signs. The derivative equation solves analytically for \(Z\) near every limiting solution. Thus ordinary persistence of complex root counts in small disks bounds the number of nearby real critical points, even at a double root. Compactness of the cut excludes others.

For \(E=0\) the line \(Z=0\) and the nodal cubic meet at the origin. The cubic normalization has parameter
\[
                 w=Z/\xi,\qquad \xi=w(w+2)/(w+1),\quad Z=w\xi .
\]
The two branches at zero correspond to \(w=0,-2\), and the two outgoing ends are \(w=-1,\infty\). In the real normalization circle these pairs alternate. Cut off the small common singularity neighborhood. Its perturbation is connected: in a generic projection the three limiting smooth branches are distinct and each difference has positive order, so any disconnected partition would contradict zero winding of the cross product. Outside, the line piece simply connects this neighborhood towards the second strip. The cubic piece has four real marks, two towards the singularity and the other two towards the remaining pieces. Those other pieces are connected to each other via the horizontal neck, and they attach also to the singularity through the line. Joining them by the horizontal neck first, the triangle nonalternation argument applies to the cubic circle. This contradicts the displayed alternating parameter order.

These last contradictions finish the candidate proof. Its first checks should be the two moving-scale projections, the central exceptional coefficients, and the last two genus counts. This argument does not settle neighborhoods with a repeated quartic factor or the general quintic question.
