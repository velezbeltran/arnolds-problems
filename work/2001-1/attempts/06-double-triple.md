# [2001-1](../../../catalog/2001/2001-1.json) · A double leading root at the triple quartic direction

Candidate reduction, 29 December 2026. This analyzes a regime complementary to [07-triple](07-triple.md) and [09-seven](09-seven.md). It does **not** assume those obstructions exhaust their respective regimes.

Take the limit
\[
 f_0=x^3y/3+G,\qquad G=x^2(y^3/2+c_2xy^2+c_1x^2y+c_0x^3).
\]
Independent coordinate scalings and a potential multiplier allow the two displayed normalizations. Up to affine summands, nearby potentials can be written
\[
 f_0+\rho^3a x^2/2+\rho^5 x\,U(y/\rho)+\rho^7 V(y/\rho)
\]
where the three \(c_j\) may vary slightly and
\[
 D=U'=B y^3+b y^2+c y+d,\qquad E=V''=g y^3+f y^2+h y+i.
\]
Indeed translations in \(x,y\) independently control the coefficients of \(x^2y,x^3\), the two shears then control \(x^2y^2,x^4\), and diagonal dilations independently control \(x^3y,x^2y^3\). This triangular differential gives the assertion by the implicit function theorem. Choose \(\rho\) as the largest absolute coefficient raised to the reciprocal of its positive weight among the nine small coefficients, of respective weights \(3,1,2,3,4,2,3,4,5\). Take a subsequence with scaled coefficients converging. The zero family itself has an entire multiple line. All assertions below about families require \(\rho>0\).

## The three charts

In the chart \(x\ne0\) put \(s=y/x, Z=1/x, N=D^2G(1,s), L=G(1,s)\). Then
\[
 H_0/x^6=-(Z+N_{12}-s N_{22})^2+4L'' T,
 \qquad T=5L-4sL'+s^2L''=-s^3/2-c_2s^2+c_1s+5c_0.
\]
If \(L'' T\) is squarefree, its positive intervals give at most two projective circles. They lie in bounded parts of this chart since the quartic has negative leading coefficient. They and any transverse marks at infinity persist.

Dividing the potential at \((\rho^2 x,\rho y)\) by \(\rho^7\) gives the limiting Hessian matrix
\[
 M=\begin{pmatrix}2xy+y^3+a&x^2+3xy^2+D\\
 x^2+3xy^2+D&3x^2y+xD'+E\end{pmatrix}.
\]
Its negative determinant is
\[
 F=x^4+p x^2+q x+r,\quad p=6y^4+2D-2yD'-3ay,
 \quad q=6y^2 D-2yE-(y^3+a)D',\quad r=D^2-(y^3+a)E.
\]
Define \(\eta=5B^2/8-g\). Assume \(\eta\ne0\). At the two tails the four complex sheets have slopes \(x/y^2\to\pm i\sqrt6\) and \(x/y\to\alpha_1,\alpha_2\), respectively, where
\[
 K(\alpha)=6\alpha^2+3B\alpha+B^2-g=0.
\]
The real locus is bounded if \(\eta>0\). For \(\eta<0\), the two real ends on each side must join each other if all finite real points are regular. Indeed on the zero curve the nonzero eigenvalue has the sign of \(y^3\) on the tails and cannot change sign.

The remaining chart uses \(\alpha=x/(\rho y)\) and \(1/y\) in the original coordinates, allowing \(1/y=0\). Direct homogenization gives \(-H/(\rho^2y^6)\to K(\alpha)\) uniformly with derivatives on compact subsets. Thus opposite real ends with the same slope join through a simple mark at infinity.

Here is a uniform overlap check. Off the origin along \(x=0\) the rescaled expression is a polynomial in \(w=x/y,\rho,1/y\) before dividing by \(\rho^2\), with quadratic part \(6 w^2+3B w\rho+(B^2-g)\rho^2\) in the first two variables. Near the origin any extra zeros escaping the bounded central chart must satisfy \(x/y\to0\). In fact for \(|x|\gtrsim |y|\) and \(|x|/\rho^2\to\infty\), direct substitution gives \(-H/x^4\to1\). In the remaining region \(|y|/\rho\to\infty\) set \(X=x/y^2,\ t=\rho/y\). For bounded \(X\), \(-H/y^8\) is polynomial in \(X,t,y\), and at \(y=t=0\) equals \(X^4+6X^2\). For unbounded \(X\) it is asymptotic to \(X^4\) since \(yX\to0\) (terms of degrees five and six have factors \(y,y^2\)). Its degree-two part in \(X,t\) at fixed \(y\) is exactly \(6X^2+3BXt+(B^2-g)t^2\), with no constant or linear terms. Thus zeros require bounded \(X/t=\alpha\), and the equation after division by \(t^2\) extends regularly in \((\alpha,t,y)\) with value \(K\) at \(t=0\). Simplicity gives unique continuation in both overlap regions, with no additional components.

Consequently with regular real central curve and transverse exterior data, the counts for all sufficiently small positive scales are as follows.

* For \(L=s^3/2+s+1/100\) and \(\eta>0\), the full curve adds two compact ovals to the central count. Indeed \(T\) changes signs at successive test values \(-2,-1,0,2\) and \(5LL''-4(L')^2=-3s^4/2+3s^2-4+3s/20<0\).
* For \(L=(s-1)^3/2+1/10\) and \(\eta<0\), the full curve adds one compact oval and four unbounded components to the central **compact** count. In \(w=s-1\) the exterior discriminant has factors \(3w,(-w^3+6w+1)/2\), with four simple roots. The infinity test \(5LL''-4(L')^2=3w(1-w^3)/2\) marks the same exterior circle twice, once at its angular fold. The other two marks lie on the single circle through the four central ends.

Hence either nine compact central ovals in the first sign or eight in the second would give eleven projective components. The second would also give thirteen affine components. These are conditional constructions only.

## Horizontal obstruction

For either target put
\[
 I=p^2+12r,\quad J=72pr-27q^2-2p^3,\quad
 \Delta=(4I^3-J^2)/27,\quad W=2IJ'-3I'J .
\]
The degrees are \(8,12,22,17\), with leading coefficients \(36,-432,20736\eta,-93312\eta\), respectively. For the last use \(W/(2I^{5/2})=(J/I^{3/2})'\) at large positive arguments. The following restrictions apply to the regular target models.

1. At least eighteen real zeros of \(\Delta\), four of \(I\), and fifteen of \(W\) are necessary, with multiplicities.
2. In the compact case all seventeen roots of \(W\) must be real. In the marked case the same holds unless all eight roots of \(I\) are real. In that exception \(2b+g\ge0\) by the centered sum of squares of the eight roots, which is \((4b+2g)/3\).

To see this, make tiny perturbations of \(p,q,r\) by affine functions of \(y\) so that all real discriminant points are ordinary folds with distinct heights. The usual dimension count applies since a monic depressed quartic with two double roots or a triple root has codimension two, while the value and its derivative in \(y\) can be varied independently. The real topologies on a bounded region and at both ends persist, by the simple slope check. In the second sign the two left and two right ends thus retain their respective pairings.

Let \(2k\) be the number of folds, labeled by the sign of \(J\) there. Count \(l\) bounded positive-discriminant intervals having opposite endpoint signs. By the adjacent-pair rule of [09-horizontal](09-horizontal.md), \(k=9+l\). Indeed in the compact case each bounded positive interval with matching signs closes a circle and the last fold closes another one. In the marked case start with a cap joining the left ends, so each positive interval with matching signs closes one circle. Exactly one of these is the capped left arc, leaving \(k-l-1\) compact ovals. In particular \(0\le l\le2\).

Let \(r_*\) count changes across bounded negative-discriminant intervals and \(e\) count positive labels among the first and last fold (zero for the compact case). Each such change costs two real roots of \(I\) because a zero of \(J\) between them has \(I<0\), while \(I>0\) at folds. In the marked case the same applies on each tail with a positive extreme label because \(J<0,I>0\) sufficiently far out. Hence \(r_*+e\le4\). Each pair of successive like labels forces a zero of \(W\) between them, by \(27 I\Delta'=-JW\) at folds. In addition there are at least \(2-e\) tail zeros, comparing the leading term of \(W\) to its sign at the extreme folds. Thus
\[
 17\ge 2k-1-l-r_*+2-e=19+l-r_*-e.
\]
Since \(l+r_*+e\) is even, the only way to miss saturation is \(l=0, r_*+e=4\), exhausting the roots of \(I\).

In the compact case that would force four linear-order switches among the bounded positive intervals and the two positive tails, each tail labeled negative. As in [09-horizontal](09-horizontal.md) each interval supports a disk for \(T^3-3IT-J\) between the two adjacent roots coalescing at its endpoints. At infinity use \(T/y^4\), where the upper pair coalesces at 6 and the third root is \(-12\). Both tails are separate disks with this common endpoint. Choose one interior point from each of five successive sign runs, at finite abscissas. Interpolate their heights by a quartic. The resulting polynomial of degree at most twelve is nonzero and requires three roots between successive selected points by exit, entry and parity. This already consumes twelve. On the complementary projective arc it must also leave the last disk, possibly at infinity, a contradiction. Passing to coefficient limits preserves all the stated multiplicity bounds.

## Independent directional obstruction

The targets satisfy **simultaneous** tests by a second quartic. Write
\[
 R_t(y)=(t^2y+3ty^2+D'/2)^2-(2t+3y)((y^3+a)t^2+2tD+E).
\]
Write \(I_*,J_*,\Delta_*,W_*\) for the usual binary quartic expressions for \(R_t\) as a polynomial in \(y\), differentiating the invariants in \(t\). Then

* \(I_*\) has degree eight and at least four real roots.
* If \(a\ne0\), then \(\Delta_*\) has degree 21 and at least seventeen real roots, while \(W_*\) has degree 16 with **all roots real**.
* If \(a=0\), the same homogeneous tests of degrees 24 and 18 remain in force, counting the root at infinity and allowing identically zero forms.

All counts include multiplicities. Indeed use the [directional](10-fibration.md), [Wronskian](10-wronskian.md) and [octic](10-c4.md) tests on the full quintics reconstructed above, after the invertible central rescaling. Their eleven projective circles are regular. If complex singularities remain, first perturb the matrix generically, preserving all eleven, and pass to the limit. In central coordinates the ternary cubic with direction \((t,1)\) is quadratic in \(x\), and its discriminant in \(x\) is \(4R_t\). For the convention of 10-wronskian,
\[
 c_4=16I_*,\qquad c_6=32J_*.
\]
One can verify this by placing \(G=x^2U+2xL+N\), of respective homogeneous coefficient degrees \(1,2,3\) in \(y,z\), into the Hessian pencil formula there. After making \(U=z\) and shifting \(x\) by a linear form take \(L=\ell y^2\), \(N=A y^3+B y^2z+C yz^2+D z^3\). The two outputs are
\[
 16(B^2-3AC-12\ell^2D),\qquad
 32(72\ell^2 BD-9ABC-27\ell^2 C^2+27A^2D+2B^3).
\]
Both sides transform by the same determinant powers, and the unshifted identities follow by polynomial continuity.

The leading terms of \(I_*,J_*\) are \(t^8,-2t^{12}\). At large positive \(t\), if \(a\ne0\), two roots of \(R_t\) have \(y/t\) tending to the roots of \(6z^2+4z+1\). The other two satisfy \(y\sqrt t\to\pm\sqrt{2a}\). The discriminant thus starts with \(-64a t^{21}\) by the squared differences, and \(W_*\) with \(2592a t^{16}\). Hence three of the twenty required projective discriminant roots are accounted for at infinity, and two of eighteen for the Wronskian. These directional tests also apply directly to any convergent rescaled sequence with eleven regular projective components, without assuming regularity in the limiting model.

## Exclusion with a symmetric quartic cover

**Neither regular target occurs when \(q\equiv0\).** This is a symmetry of the determinant, not of the quintic. It allows nonzero \(a\) and both signs of \(\eta\). The forced parameters are
\[
 B=0,\quad ac=0,\quad E=2b y^3+5c y^2/2+3d y-ab.
\]
Here \(b\ne0\), and the weighted dilation \((x,y)\mapsto(\lambda^2 x,\lambda y)\) normalizes \(b=\pm1\). Set \(G=p^2/4-r\) in this section only. The quotient \(X=x^2\) gives the double cover \((X+p/2)^2=G(y)\).

Nine projective real circles of the central model, counting the through-infinity circle in the marked case, require eight real roots of \(G\). Here is a direct count. First perturb \(p,r\) slightly by lower coefficients preserving evenness in \(x\), so the octic and sextic \(G,r\) have simple roots with none in common. The real count persists by the tail test. Compactify the quotient by using \(X/y^4\) at infinity. Its real circles number at most three if it has fewer than eight real branch points (with none, at most two). The large sheet is negative at infinity and the other sheet has \(X\sim b y^2/3\). The latter has no sign change, and both lifts there are distinct when \(b>0\), in coordinates \(x/y\).
Every circle without a sign change lifts to at most two circles. A circle with \(2j>0\) sign changes gives \(j\) circles since each positive arc doubles. The total number of changes is at most six by \(r=0\). Hence three or fewer quotient circles give at most seven lifted circles. Passing to the limit forces all eight octic roots real with multiplicity.

The degree-seven coefficient of \(G\) vanishes and its leading and sixth coefficients are \(9,-4b\). Thus \(b=1\) is required by the sum of squares. Direct expansion now gives
\[
 G=9y^8-4y^6+(5c/2-9a)y^5+9dy^4+(4a-2c)y^3
 +(9a^2/4-4d-c^2)y^2-2cdy-a^2 .
\]

First let \(c=0\). Now
\[
 G=(9y^2-4)((y^3-a/2)^2+d y^2).
\]
Taking \(a\ne0\) by a small perturbation preserving the target would force \(d<0\), and then \(y^3+\sqrt{-d}\,y-a/2\) has nonreal roots.

In the other branch \(a=0\), take \(c>0\) by reflection and \(d\ne0\) by persistence. Let \(H=G/y\). If \(d>0\), the expression
\[
 H=9y^7-4y^5+c y^2(5y^2/2-2)+dy(9y^2-4)-c^2y-2cd
\]
is negative up to \(y=2/3\) on the positive axis. After shifting by \(2/3\), every coefficient from the quadratic up is positive. Thus at most one positive root occurs. Descartes gives at most four negative roots.

If \(d=-k<0\), Descartes gives at most three negative roots. In \((0,2/3)\), write \(H=kU-V\) with \(U=2c+4y-9y^3>0\). Then \(V/U\) is increasing since, for \(z=y^2\),
\[
 2(V'U-VU')=4c^3+(16-4z)c^2 y+
 (16+56z-207z^2)cz+(128-576z+648z^2)y^5>0 .
\]
For \(H(2/3+Y)\), the first three nonconstant coefficients are
\[
 128/81+8c/27-c^2-8k,\quad 352/27+14c/3-18k,\quad 400/9+20c/3-9k.
\]
If the second is nonpositive then the first is negative. The third exceeds the second, and all higher ones are positive. This gives at most two roots on \([2/3,\infty)\), counting an endpoint zero if present. Altogether \(H\) again has fewer than seven real roots. This proves the exclusion.

## Asymmetric perturbations of the symmetric limit

Here is a stronger sequential version. Assume \(\eta\ne0\), and \(q\equiv0\) only **in the central limit**. Then eleven regular projective circles cannot occur along the sequence. This allows a singular central limit and completely asymmetric perturbations. No condition on tangency of the exterior circles to the infinity line is necessary.

The exterior and overlap checks give at most two exterior circles, even if \(L''T\) has multiple zeros. Indeed on a fixed compact rectangle enclosing the limiting exterior locus the determinant remains strictly concave in \(Z\) near the critical graph. The critical height converges with derivatives to \(4L''T\), with negative values beyond the extreme roots. It thus has at most four real zeros by Rolle. Each positive interval produces a single circle, since for regular curves the critical height has no multiple zeros on its zero level. Use a sufficiently large rectangle containing the critical graph on the chosen interval of \(s\), with strictly negative horizontal boundaries. The central count must therefore be at least nine compact circles in the first sign, or at least eight in the second, where the two pairs of ends give one further circle. The pairing in the second case holds for actual regular Hessians because in the central affine chart the signs of the nonzero eigenvalues at the two large cuts are opposite. If more central circles occur, replace 9 by a larger count in the horizontal argument below, only strengthening it.

On any sufficiently large fixed complex disk in the scaled \(y\)-plane the four bounded roots of the scaled equation in \(x\) give a monic analytic quartic converging to \(F\), with all derivatives on smaller disks. Indeed choose a large common circle in \(x\) missing all limiting roots and enclosing them strictly for all these parameters. The argument principle and the power sum contour integrals give this factor, separated from any other roots. Depress by an analytic translation. For the count one may make an arbitrarily small generic real polynomial perturbation of the full equation first, preserving the real pairing and count, so all relevant folds are simple. The perturbation may be taken smaller than any prescribed power of the scaling parameter. The factor can be used on increasing compact disks by diagonal extraction. All real folds needed for the count remain in a fixed bounded interval by the transverse overlap check.

The analytic \(I,\Delta,W\) have the same root budgets on fixed compact intervals by convergence with derivatives and Rolle, and their signs at the cuts are the limiting tail signs. Thus the counting inequalities before the five-disk interpolation apply unchanged. In particular either \(W\) has all roots real or \(I\) does. In the latter alternative without real-rooted \(W\), exactly eighteen real folds are necessary, with every limiting cluster of folds charged against the multiplicity of \(\Delta\).

At \(q=0\),
\[
 \Delta=256rG^2,\qquad W=864 G(pr'-2p'r).
\]
For \(b=-1\) neither \(G\) nor \(I\) can have all roots real since the next-to-leading coefficients vanish and the coefficients two below leading are positive (\(-4b,-48b\)). Take \(b=1\). The previous octic argument excludes all real roots of \(G\) simultaneously except at \(a=c=d=0\), including degeneracies by the following direct checks. For \(c=0\) the factorization excludes \(d>0\), also when \(a=0\), and excludes \(d=0,a\ne0\) by the nonreal cube roots. For \(d<0\) one cubic always has a nonreal pair. If \(c>0,d=0\) then \(H\) has a simple zero at zero, at most one positive zero as before, and at most three negative by Descartes.

Outside this exception \(G\) loses at least two roots, so \(I\) must have all eight real roots and \(\Delta\) has at most eighteen real roots. Every real root of \(G\) must therefore be used by a limiting real fold. In particular at each such point \(p\le0\), since the quartic there equals \((x^2+p/2)^2\).

* For \(c=0\), the two roots \(\pm2/3\) require \(d\le-4/27-|a|\). Write \(u_j\) for the eight real roots of \(I\). Their product is \((16d^2+12a^2)/36\). Comparing the coefficient of degree twelve of \(I(y)I(-y)/36^2\) gives
\[
 \sum_{j<k}u_j^2u_k^2=16/9+2(16-12d)/36 .
\]
Arithmetic-geometric mean on the 28 summands gives
\[
 28\cdot 2|d|/3
 \le28\sqrt{\big|\prod u_j\big|}
 \le 8/3-2d/3,
\]
so \(|d|\le4/27\). Equality would require all eight squared roots equal and hence equal to \(1/3\) by their sum, incompatible with equality in the displayed numerical bound.
* For \(c>0,a=0\), \(d>0\) is impossible by the zero of \(G\) at zero. If \(d=0\), then \(H(2/3)<0\) forces a larger positive root at which \(p>0\).
  For \(d<0\) we have
\[
 I=36y^8-48y^6-30cy^5+(16-12d)y^4+24cy^3+
 (12c^2+16d)y^2+24cdy+16d^2.
\]
  Descartes on both rays requires four roots on each. But for \(0<y\le2/3\) minimizing over \(d\) gives, with \(z=y^2\),
\[
 I\ge z^2(135z^2/4-42z+12)+c y z(12-21z)+3c^2z>0.
\]
  Hence the sum of the positive roots exceeds \(8/3\), and the absolute sum on the negative side is the same. Their squared sum exceeds \(32/9\), contradicting \(8/3\).

Finally suppose \(a=c=d=0\). Here
\[
 F=(x^2-y^2)^2+6x^2y^4-2y^6 .
\]
Away from the origin the only real points are the two regular arcs over \(|y|\ge1/\sqrt2\), one cap on each side. Indeed \(G=y^6(9y^2-4)\), and \(p>0\) at and beyond its nonzero roots. Thus eight or more compact circles must shrink to the origin. In a small complex disk about zero the central four-sheeted covering has sixteen simple branch points after generic perturbation, by the order of \(\Delta\). Its four boundary circles are paired nonreally. Indeed in the limit each slope \(x/y=\pm1\) gives two analytic branches \(x/y=\pm1\pm i y+O(y^2)\), by substituting \(x/y=\pm1+yv\) and dividing out the common power.

This perturbed cover is connected. Otherwise take two disjoint subcovers partitioning the sheets. Their monic polynomials are holomorphic by boundedness across the branch points. Their resultant is nonzero on the entire disk, yet on the boundary it converges along a subsequence to the resultant of two nonempty groups of the four limiting analytic branches. The latter has positive winding since all branches meet at zero and are distinct away from zero, a contradiction. The Euler characteristic is \(4-16=-12\). Capping the four nonreal boundaries in conjugate pairs gives a closed surface of genus five with the same real circles. The quotient by conjugation has Euler characteristic \(-4\) and one boundary per real circle, hence at most six such circles. This finishes the sequential obstruction.

Consequently this symmetric limiting regime excludes both eleven compact and thirteen total affine components, also with singularities. By [06-singular](06-singular.md) such a curve would be irreducible. Eleven projective components, if present, could be smoothed as symmetric cubic matrices, with perturbations smaller than every relevant scale. All preceding local and overlap bounds persist since the perturbations can be taken arbitrarily small after fixing each scale, and the sign pairing still holds.

Finally, thirteen affine components require at least three infinity directions and at most four real marks on the normalization by 06-singular. When \(\eta<0\) the two vertical-scale marks and any further marks are on different projective components by the separation into charts. Hence deleting infinity gains at most two components, forcing eleven projectively, already excluded.

For \(\eta>0\) the two vertical-scale directions are nonreal. At most two real infinity directions occur elsewhere. To check this, if \(G_5=x^2 y^3/2+\cdots\) has a simple real factor, its Hessian cannot have all six roots real with multiplicity. Indeed in [07-affine-bound](07-affine-bound.md) the sum-of-squares argument gives \(p>0\) since the vertical root has multiplicity exactly two. Normalize to \(p=1\). For nonzero depressed linear coefficient the displayed derivative has at most three simple real roots. For zero linear coefficient the only possible multiple nonzero roots of the quotient at its zero level have order three (the stationary points at \(\pm1/\sqrt2\)), and the function is strictly increasing on the positive half-axis. A double root at zero therefore cannot coexist with any further real root. Thus at least two roots besides the vertical pair stay nonreal by continuity.

The remaining leading form has one triple root and one double root. Near the triple point dehomogenize and factor the nearby form as a nonvanishing factor times \(s^3+P s+Q\) after translation, by separating the three nearby complex roots. If \(P=Q=0\) the Hessian has a quadruple root there. Otherwise at scale \(u=\max(|P|^{1/2},|Q|^{1/3})\) the leading Hessian test \(5gg''-4(g')^2\), divided by \(u^4\) and a nonzero constant, tends along a subsequence to
\[
 -6s^4+6p s^2+30q s-4p^2,
\]
where \(p,q\) are limits of \(P/u^2,Q/u^3\), not both zero. This polynomial has at most two real roots counted with multiplicity. For negative \(p\) use strict concavity, for zero factor out \(s\), and for positive \(p\) the even part is strictly negative and Descartes applies on the only possible ray. Thus at least two roots near the triple point remain nonreal. This proves the affine assertion in the last case.

## The coalescing strip

In fact the same exclusion extends when \(q\equiv0,\ \eta=0\) and \(r\not\equiv0\). More generally the following necessary test holds without the symmetry. Suppose the central quartic discriminant is not identically zero. Write \(22-n=\deg\Delta\). Then \(\deg W=17-n\) by differentiation of the quotient used above. Here we state the argument for \(0\le n\le 6\), which suffices for the indicated symmetric extension. Eleven projective circles require that \(I\) or \(W\) have only real roots, with multiplicity.

Use the central horizontal count on a large fixed interval, and join the two ends on the real base circle by a small interval containing the missing vertical direction. For the joining strip write \(t=\rho/y\) and \(\alpha=x/(\rho y)\) in original coordinates. Divide the negative determinant by \(\rho^2 y^6\). The result is polynomial in \(\rho,t,\alpha\) with the varying normalized coefficients. In fact at \(\rho=0\) it is
\[
 t^6 F(\alpha/t,1/t)
\]
and at \(t=\rho=0\) it is \(K(\alpha)\). Here the interesting case \(n>0\) has \(\eta=0\). The sign and boundedness checks in the overlap argument hold also at the double root of \(K\). By preparation on a small circle around this root we therefore obtain a monic analytic quadratic throughout a fixed small complex disk in \(t\). Tiny generic perturbations may always be taken negligibly small in these charts.

The discriminant of this limiting quadratic has order \(n\) at zero: up to a holomorphic unit it is \(t^{22}\Delta(1/t)\). Indeed in the original quartic the two escaping roots are asymptotic to \(\pm i\sqrt6/t^2\). The five squared differences involving them contribute order \(-20\), and the remaining squared difference is that of the bounded \(\alpha\) coordinates divided by \(t^2\). Thus at most \(n'\le n\) real folds occur on the joining strip. They are all between zero and two sheets. Give them negative labels.

With \(2k\) folds in total, the same adjacent-pair count gives \(k\ge9+l\). If an empty fiber occurs, start the sweep there; each passage to zero sheets closes one circle and each four-sheet interval with matching labels closes one. If all fibers are nonempty, the strip is two disjoint graphs; the two strands at each cut are paired inside the central chart by the opposite trace signs between cuts. Temporarily join the two left ends. The sweep counts the resulting left circle, but does not count the still-open right arc. Gluing through the strip replaces the two pieces by one circle. This again gives \(k-l\).

Exactly as before let \(r_*\) count switches on negative-discriminant gaps between central folds, and \(e\) count positive labels at the two extreme central folds. If a cut has two real points the sign of \(J\) at the cut is negative. A positive extreme label thus costs two zeros of \(I\) toward that cut. If the cut has no real points the first adjacent label must be negative. Therefore \(2(r_*+e)\le8\).
On a sufficiently large fixed cut the sign of \(W\) equals the sign of \(\Delta\) on the left and its opposite on the right, by the derivative of \(J/I^{3/2}\) as above. Thus each negative extreme label costs one further root of \(W\). Counting only inside the cuts gives
\[
 17-n\ge 2k-n'-1-l-r_*+2-e\ge19-n'+l-r_*-e.
\]
By parity \(r_*+e+l\) is even. Unless the \(W\) budget is exhausted, the \(I\) budget is exhausted. This proves the test.

If \(q=0\) and \(\eta=0\), then \(b=B=g=0\) and \(\deg r\le5\). For nonzero \(r\), \(n=6-\deg r\) and \(W\) has the factor \(G=p^2/4-r\). Both \(G\) and \(I\) lack degree-seven and degree-six coefficients, so either real-rootedness condition forces a pure eighth power. For \(G\), the degree-five coefficient \(5c/2-9a\) forces \(c=a=0\) since \(ac=0\), then the degree-four coefficient forces \(d=0\). For \(I\), use the degree-five coefficient \(-36a-30c\) and degree-four coefficient \(-12d\). Both conclusions contradict \(r\ne0\).

## When the central discriminant vanishes identically

Suppose \(\Delta\equiv0\). The quartic has a double polynomial root. Indeed the only alternative over the rational function field is a repeated irreducible quadratic. Its square would give \(q=0,4r=p^2\), impossible by degree. A rational root is polynomial by monicity. At large complex \(y\) the two roots of order two are simple, and a polynomial root of higher degree is impossible by the leading term. Thus any repeated root is a line. Translate \(x\) by this affine function of \(y\). The new limiting potential is
\[
 (y/3)x^3+A(y)x^2/2+xU(y)+V(y),
\quad A=y^3+\alpha y^2+\beta y+\gamma,\quad D=U',\quad E=V''.
\]
Here \(D,E\) have degree at most three. The double line forces
\[
 D^2=AE,\qquad 2A'D-AD'-2yE=0.
\]
For nonzero \(D\) these imply \((A^2/D)'=2y\), impossible by degree. Thus \(D=E=0\) and
\[
 F=x^2(x^2+Sx+P),\qquad S=2A'-yA'',\quad P=(A')^2-AA''/2 .
\]

I obtain an exclusion whenever \(A\) has no multiple root. Make a further infinitesimal affine shift of \(x\) in the sequence of central potentials killing the degree-three and degree-two coefficients of its \(D\) exactly. Indeed infinitesimal translation by \(m y+n\) adds \(((m y+n)A)'\), with top two coefficients \(4m,3n+3\alpha m\).

Use the maximum of the coefficient norm of this remaining linear \(D\) and the square root of the coefficient norm of \(E\) as a new scale \(s\to0\). Both cannot vanish on the original potentials since then the determinant contains a line. Any subsequent generic regularizations may be taken arbitrarily small relative to \(s,\rho\). Pass to limits \(D/s\to D_1, E/s^2\to E_1\) and put
\[
 Q=2A'D_1-AD_1',\quad R=D_1^2-AE_1,\qquad
 K_1=4P R-Q^2=A[-2 A''D_1^2+4 A'D_1 D_1'-A (D_1')^2-4P E_1].
\]
This polynomial of degree at most ten is nonzero. The terms before \(-4P E_1\) inside the brackets have degree at most three. For nonconstant \(D_1=m y+n\) their cubic coefficient is \(-m^2\), while for nonzero constant \(D_1\) the linear coefficient is nonzero.

On a fixed central disk the prepared quartic discriminant, divided by \(s^2\), tends analytically to
\[
                  -P^2(S^2-4P)K_1.
\]
Indeed the normalized constant and linear coefficients after dividing by \(s^2,s\) tend to \(R,Q\), respectively, since the unit in the preparation tends to one. The quadratic term in the coefficient expansion of the discriminant in those weights gives the formula. Equivalently the two small roots have limiting equation \(P X^2+QX+R=0\) in \(x=sX\), and their differences from the other two contribute \(P^4\) to the discriminant.

In the joining strip, the shift in \(x\) merely translates \(\alpha\) by a bounded affine function of \(t\). After division by \(s^2\) the prepared quadratic discriminant tends to
\[
        -t^{10}K_1(1/t)/(t^4P(1/t))^2 .
\]
Indeed the same three coefficient limits before preparation are \(t^6 R(1/t), t^5 Q(1/t), t^4P(1/t)\), and the last is a unit near zero. Thus the strip adds at most \(10-\deg K_1\) real folds. In total the budget is 22 minus the nonreal roots counted with multiplicity of \(P^2(S^2-4P)K_1\); at least eighteen are needed as before.

For three distinct real roots of \(A\), \(P>0\) everywhere since \((A')^2-AA''\) is strictly positive by the logarithmic derivative, including the roots by simplicity. Thus eight units are lost. Otherwise if \(A\) has a conjugate pair, \(K_1\) loses two. Depress \(A=z^3+u z+v\). Then \(P=6z^4+3uz^2-3vz+u^2\) has at most two real roots counted with multiplicity, by the strict positivity of the even part away from zero and Descartes on the only possible ray (for \(u=0\) take out a factor \(z\)). This loses four further units, again a contradiction.

### Double root of the remaining cubic

Suppose \(A=z^2(z-h)\), where \(z=y-u\) and \(h\ne0\). Then
\[
 P=z^2(6z^2-8hz+3h^2),\qquad S=2uh-(2h+6u)z .
\]
The nonreal pair of \(P\) costs four units in the fold budget. Hence all eighteen remaining units must be used by simple real folds, and every four-point interval has matching labels. This follows by the adjacent-pair count above: a mixed interval would give fewer than nine central projective circles. Let \(j\ge2\) be the order of \(K_1\) at zero.

Consider a small complex disk about \(z=0\). For \(u\ne0\), the fourth branch near \(x=-2uh\) is simple and separated. Take the remaining three-sheeted cover, which costs \(N=4+j\) folds in that disk. For \(u=0\), take all four sheets, costing \(N=6+j\) folds since \(S^2-4P\) has order two. Write \(m=3,4\) for the respective numbers of sheets. On the boundary:

* For \(m=3\) one sheet converges to a function with a double zero at zero, real at both real cuts.
* For \(m=4\) two sheets converge to functions with simple zeros there and distinct conjugate slopes \(h(1\pm i\sqrt2)\). Neither gives real points at the cuts.
* In either case the two small sheets have difference asymptotic on the boundary to \(s\sqrt{-K_1}/P\), by the limiting quadratic after division by \(s^2\). They contribute two boundary circles for even \(j\), one for odd \(j\).

The local perturbed cover is connected. Otherwise the product of differences across any partition into two nonempty subcovers would have winding zero as a nonvanishing resultant. If the two small sheets were on the same side the cross differences all have positive winding. If they were on different sides then \(j\) would be even. Their mutual difference would contribute \(j/2-2\), and crossing differences with the remaining sheets contribute at least two, again impossible.

Cap the \(m\) or \(m-1\) boundary circles equivariantly. The Euler characteristic before capping is \(m-N\), so the closed genus equals \(N/2+1-m\) for even \(j\), and \((N+3)/2-m\) for odd \(j\). The real circles lying entirely in the disk number at most this genus plus one. In the three-sheeted case there is at least one additional real circle through a cut, lowering this upper bound by one.

For three sheets, every bounded interval with three real roots closes a circle in the disk. Indeed, the fourth separated sheet is always an extreme one, so matching signs force the identical adjacent pair to meet at the two ends of this interval. Thus there are at least \(N/2-1\) circles if \(N\) is even, and \((N-1)/2\) if odd. Both exceed the genus. For four sheets each real cut has zero or two points. Temporarily cap any two at the left, and run the adjacent-pair count. Every passage to zero or through four closes a circle, at most one using a temporary cap. If both cuts have two points this gives at least \(N/2-1\), if neither has points it gives \(N/2\), and at opposite counts it gives \((N-1)/2\). Again each exceeds the available bound. This excludes the double-root case.

### Triple root at a second scale

Suppose \(A=(y-u)^3\); then \(u\ne0\), since a vanishing shift and all lower coefficients zero would violate normalization. I can exclude an open set of scaling regimes in this case using a directional line count.

Use the actual sequence after the shift killing the top two coefficients of \(D\). Translate \(y\) and rescale the potential slightly so the actual quadratic coefficient in \(x\), doubled, is \(A_j=z^3+p_j z+q_j\), with \(z=y-u_j\) and \(u_j\to u\). Write \(D_j=m_j z+n_j\). Suppose
\[
 r=\max(|p_j|^{1/2},|q_j|^{1/3},|n_j|^{1/5})>0,\qquad
 m_j=o(r^4),\qquad E_j(rZ)=o(r^7)
\]
coefficientwise. Require also that the limit below has nonzero \(n\). Only the two little-oh conditions follow automatically when \(D_1(u)\ne0\). Let \(p,q,n/u\) be the respective limits of \(p_j/r^2,q_j/r^3,n_j/r^5\) on a subsequence. At least one is nonzero.

First consider directions \((t,1)\) in the central limit at fixed nonzero \(t\). The directional cubic is
\[
 (2t+3z)x^2+2(t^2(z+u)+3t z^2)x+t^2 z^3.
\]
On dividing the quarter discriminant in \(x\) by \(t^2\) one obtains
\[
 6z^4+4tz^3+(t^2+6ut)z^2+2ut^2z+u^2t^2.
\]
Its discriminant has two nonreal roots as a function of \(t\): scale \(z,t\) by \(u\), obtaining up to a nonzero constant \(T^6(T^3-9T^2+108T+216)\) in \(T=t/u\). The cubic is strictly increasing.

Next put \(t=r^2\lambda/u,\ x=r^3 X,\ z=rZ\). After division by \(r^7\), the directional cubic tends to
\[
 3ZX^2+2[(\lambda/u)(3Z^2+p)+\lambda^2/u]X+
 (\lambda/u)^2(Z^3+pZ+q)+2\lambda n/u^2.
\]
Indeed the cubic coefficient in \(x\) of the potential tends to \((z+u)/3\); terms with higher powers of \(x\) vanish in this scaling. The quarter discriminant in \(X\) is \((\lambda/u)^2\) times
\[
 R=6Z^4+3(p+2\lambda)Z^2-3(q+2n/\lambda)Z+(p+\lambda)^2 .
\]
By the ternary-to-binary identities above the two scales compute the same directional discriminant up to nonzero scalar factors and change of variable. The following lemma forces four more roots tending to zero which cannot be used by real nodal fibers, contradicting the degree-24 budget with twenty real roots. This argument applies after arbitrarily small generic matrix perturbations as before.

**Line count.** The polynomial \(\lambda^4\operatorname{disc}_Z R\) has degree ten and at most six real roots usable for nearby real nodal fibers, counting multiplicity, when \(n\ne0\). Use
\[
 U=9p^2+20p\lambda+12\lambda^2,\qquad
 V=24(p+2\lambda)(p+\lambda)^2-(p+2\lambda)^3 .
\]
Up to a constant the polynomial is
\[
 U^3\lambda^4-[V\lambda^2-27(q\lambda+2n)^2]^2 .
\]

No root is zero. A limit of real nodes must project to a real multiple root of \(R\). Indeed the point at infinity on the \(X\)-axis is smooth with transverse derivative 3, there are no other singular points at infinity by the three distinct leading directions for \(\lambda\ne0\), and completing the square works off \(Z=0\). At \(Z=0\) a singular point necessarily has all three quadratic coefficients in \(X\) zero there, forcing \(\lambda=-p\), \(q\lambda+2n=0\). The derivative in \(Z\) then requires \(3X^2+p\lambda^2/u^2=0\), possible only for negative \(p\). In particular real roots of the discriminant due solely to nonreal singular points cannot be recruited. Simple real discriminant roots of the nearby generic ternary cubics necessarily give real nodes by uniqueness.

For \(p=0\) the two factors ask for \((q\lambda+2n)^2=C\lambda^5\) with two constants of opposite signs. On one ray there is one Descartes variation, on the other at most three. Henceforth \(p\ne0\). Put
\[
 f(\lambda)=\inf_{v>0}\{2v^3+(p+2\lambda)v+(p+\lambda)^2/(3v)\},\qquad
 g(\lambda)=\lambda f(\lambda).
\]
Away from the exceptional cusp \(p<0,\lambda=-p\), the minimum is attained at a unique nondegenerate \(v\). Indeed \(18v^4+3(p+2\lambda)v^2=(p+\lambda)^2\). The real nonzero double roots of \(R\) therefore require
\[
                       g(\lambda)=\pm(q\lambda+2n).
\]
The contact multiplicities add. A nondegenerate minimum contributes its critical value up to a unit to the discriminant by analytic preparation around the double root. If both signs contribute, the two double roots are distinct. At the cusp one can continue the minimizing variable with sign through zero by taking the analytic square root of the double zero of \(v^2\). The product of the two line differences still gives the correct multiplicity. Indeed \(V+U^{3/2}=27f^2\) by substitution of the critical point (or continuity from the real double-root discriminant, with the sign fixed at the cusp), and the other discriminant factor is nonzero at that point.

At a minimizer set \(w=(p+\lambda)/(3v^2)\). Then
\[
 p=3v^2(2+2w-w^2),\qquad \lambda=3v^2(w-2)(w+1),
\]
\[
 f=2(3w^2-2)v^3,\qquad f'=2v(1+w),\qquad
 g''=2v(1+w)(4w^2-3w+2)/(w^2+2).
\]
For positive \(p\) this makes \(g\) strictly convex, giving at most four contacts in total. For negative \(p\) set \(P=-p\) and \(a=g'(0)=2(P/3)^{3/2}\). The signs of \(g''\) on the intervals cut by \(0,P\) are respectively positive, negative, positive. At \(P\) the two slopes are \(-3a,3a\), since \(v\sim |\lambda-P|/\sqrt{3P}\).

Take the two lines in either order. On \(({-}\infty,P]\) each has at most three contacts by Rolle, including multiplicities with the left-hand continuation at \(P\). If \(|q|\le a\), on \((P,\infty)\) both differences of the graph minus a line increase strictly, and at most one starts negative. This gives at most seven contacts. If \(|q|>a\), the line with positive slope has at most one contact on the first piece, and at most two on the second. The other has at most three and one respectively. Again there are at most seven contacts. Since the desired bound counts only usable roots, one must still account for parity. If seven occurred, the degree-ten polynomial would have another real root of odd multiplicity. Every unusable real root has even order: singularities only in a conjugate pair give two conjugate double roots of \(R\), while the exception at \(\lambda=-p\) for positive \(p\) gives a double root at zero with coefficient variation quadratic in \(\lambda+p\). More explicitly in this exception the small-root discriminant to leading order is a positive multiple of \(9(q+2n/\lambda)^2+12p(\lambda+p)^2\). Thus at most six contacts occur.

The open regimes not treated here include the triple-root case when \(n_j\) is too small relative to other coefficients, and the general nonsymmetric squarefree central quartic.

### Vanishing constant in the same zoom

Assume the two little-oh hypotheses of the triple-root zoom, but now \(n=0\), so \((p,q)\ne(0,0)\). Put
\[
 \delta=\max(|m_j|/r^4,|n_j|/r^5,\|E_j(rZ)\|^{1/2}/r^{7/2})\to0.
\]
Let \(D_*\) be the subsequential limit of \((m_j rZ+n_j)/(r^5\delta)\), and \(E_*\) that of \(E_j(rZ)/(r^7\delta^2)\). At the scale \(x=r^3X,\ z=rZ\), divide the negative determinant by \(r^{10}\). Write \(A_*=Z^3+pZ+q\), and use the preceding definitions of \(P,Q,R,K_1\) with \(A_*,D_*,E_*\), denoting the results by \(P_*,Q_*,R_*,K_*\). Again \(K_*\ne0\). The first five coefficients in increasing powers of \(X\) are
\[
 \delta^2(R_*+o(1)),\quad \delta(Q_*+o(1)),\quad
 P_*+o(1),\quad -6uZ+o(1),\quad o(1).
\]
Indeed the three matrix entries divided respectively by \(r^3,r^5,r^7\) have leading parts
\[
 A_*+2uX,\quad A_*'X+\delta D_*,\quad
 3ZX^2+\delta D_*'X+\delta^2 E_* .
\]

Use the analytic monic quartic prepared on the earlier fixed central disk before the present scaling. Its holomorphic unit tends to one with derivatives, so the same five leading coefficient statements hold. Therefore the quartic discriminant in this scale divided by \(\delta^2\) tends to
\[
                   -36u^2 Z^2 P_*^2 K_* .
\]
This follows by coefficient expansion also when the limiting quartic drops in degree. Rescaling the variable and polynomial only multiplies the earlier analytic discriminant by a nonzero constant depending on the sequence index. Thus each nonreal zero of the last display is charged with multiplicity against the original 22-unit total. In particular nonreal zeros cannot be recovered elsewhere by a further subdivision of this scale.

As before, if \(A_*\) has three distinct real roots then \(P_*\) loses eight units after squaring. A nonreal pair of \(A_*\) gives two losses in \(K_*\) and four from \(P_*^2\). If \(A_*\) has a double root, it is nonzero since a depressed cubic with a double root at zero would have \(p=q=0\). Use the three-sheet argument at that root, with \(S_*=-6uZ\ne0\) there. In the present scale the fourth branch escapes uniformly on this disk, so it is still extreme and separated. More precisely the reversed quartic has a simple limiting root at zero on this disk, giving the fourth real sheet at real arguments. The same boundary winding and circle deficit apply. This proves the exclusion also when \(n=0\).

In particular \(D_1(u)\ne0\) now suffices to exclude eleven in the triple-root case, and so does any larger \(p_j\) or \(q_j\) scale meeting the two little-oh conditions. The remaining cases include substantial linear or cubic-model perturbations in this last zoom and nonsymmetric central models with nonzero discriminant.

### The linear perturbation in the second zoom

Extend the preceding scale by including \(|m_j|^{1/4}\) in the maximum defining \(r\), and keep the hypothesis \(E_j(rZ)=o(r^7)\). Again let \(p,q,n/u\) denote the normalized limits and put \(m/u=\lim m_j/r^4\). Suppose \(m\ne0\), since the zero case was handled above. The directional quarter discriminant is now \((\lambda/u)^2 R\) with
\[
 R=6Z^4+3(p+2\lambda-m/\lambda) Z^2
         -3(q+2n/\lambda)Z+(p+\lambda+m/(2\lambda))^2.
\]
Indeed the linear perturbation adds \((m/u)X+2m\lambda Z/u^2\) to the limiting ternary cubic.

Up to a positive factor the limiting directional octic is
\[
 \lambda^2[(2\lambda^2+p\lambda-m)^2+8(\lambda^2+p\lambda+m/2)^2].
\]
The two roots at infinity are already consumed by nonreal zeros in the former fixed-direction regime: the fixed quartic above has invariant proportional to \(T^2(T^2-12T+108)\). Thus the requirement of at least four real octic roots forces a common nonzero root \(\lambda_0\) of both quadratics. In particular \(p=-4\lambda_0/3,\ m=2\lambda_0^2/3\).

Further, \(q\lambda_0+2n=0\). Every pair of octic zeros near \(\lambda_0\) is used by a change of sign of the degree-twelve invariant across a negative-discriminant gap, by 10-c4 and exhaustion of its lower bound. The invariant must therefore vanish in the limit there, forcing this relation by the displayed quartic.

To finish, test the signs as follows. Set \(X=\lambda/\lambda_0\), \(T=729 q^2/\lambda_0^3\), and
\[
 I=12-24X+108X^2,\quad V=40-216X-648X^2+1080X^3,
 \quad J=(X-1)V-TX.
\]
The angular discriminant sign, off \(0,1\), is that of \(D=(X-1)^2 I^3-J^2\). The degree-twelve invariant has sign \(\lambda_0 XJ\), from the binary quartic convention. The octic has no zeros there. An interior definite pair of directions exists by the two mandatory switches and absence of mixed intervals in 10-c4. All nodes along one of the arcs between the zero clusters at 0 and 1 must have definite type and all along the other saddle type. A fixed-direction saddle on the latter arc can be checked from the real root of \(T^3-9T^2+108T+216\) in the earlier fixed-direction calculation. If \(T<0\), then \(D(0)>0, D(1)<0\) and \(J(1)>0\), so the last zero before 1 has the saddle sign. This contradicts the required ordering.

If \(T>0\), the limiting Wronskian contains
\[
 864X^4+1152X^3+(9T-4800)X^2+(2688-4T)X+96-T .
\]
Indeed the numerator \(2I(X-1)J'-2IJ-3I'(X-1)J\) equals 24 times this quartic times \(3X-1\). Its quartic discriminant is a negative constant times \(T\) times
\[
 19327352832000-163930177536 T+514654208 T^2-701856 T^3+351 T^4.
\]
The last polynomial is positive by the ordinary interval Descartes test on successive cuts \(0,256,384,512,576,640,+\infty\), all coefficients positive. Thus the Wronskian cannot split.

Finally let \(T=0\), so \(q=n=0\). Set \(d=\lambda_0(X-1)(2X+2/3)/X\), \(w=\lambda_0(X-1)(X-1/3)/X\). Now
\[
 R=6Z^4+3d Z^2+w^2,\qquad \operatorname{disc}(R)\propto w^2(9d^2-24w^2)^2.
\]
At the two negative roots of \(9X^2+30X+1=0\), the factor \(9d^2-24w^2\) vanishes and \(d\) has opposite signs. Where \(d>0\) the singular pair is nonreal, losing two directions. Together with the fixed nonreal pair this exhausts all losses. At \(X=1/3\) the only possible singularities have \(Z=0\). The limiting cubic factors as \(Z\) times a quadratic which on that line restricts to
\[
             3X_{\rm coord}^2+(8/3)\lambda^2\lambda_0/u^2,
\]
where \(X_{\rm coord}\) is the spatial coordinate. For positive \(\lambda_0\) both crossings are imaginary, losing two more. For negative \(\lambda_0\) both are real and transverse, forcing saddle labels on the definite arc \((0,1)\). Either is impossible. This finishes the linear case under the smallness hypothesis on \(E_j\).

### A nonzero constant third entry

The second zoom also works with \(u^2E_j(rZ)/r^7\to e\ne0\) constant, including when this term alone sets the scale. Indeed add \(|E_j(0)|^{1/7}\) to the maximum and assume this coefficientwise limit in the translated coordinate. The angular quarter discriminant after multiplication by \(u^2\) is now
\[
 6\lambda^2 Z^4+3\lambda(2\lambda^2+p\lambda-m)Z^2
 -3(q\lambda^2+2n\lambda+e)Z+(\lambda^2+p\lambda+m/2)^2.
\]
This keeps the same limiting octic up to a positive factor. Write \(A,B\) for the scaled degree-eight and degree-twelve invariants. Then \(B\) has a negative quadratic leading term at zero, from the contribution \(-27\cdot6\lambda^2\cdot9e^2\) in the quartic invariant. Hence \(A^3-B^2\) vanishes to order four and is strictly negative on both sides sufficiently close to zero.

If \(m=0\), the order \(a\) of \(A\) at zero is four or six. The Wronskian \(2AB'-3A'B\) has order \(a+1\), since \(4-3a\ne0\). In a small fixed interval enclosing zero, its nearby roots must be simple, real and in distinct same-label gaps of the angular discriminant by saturation in [10-wronskian](10-wronskian.md). At most four angular roots occur there. Hence at most five Wronskian roots can occur, excluding \(a=6\). For \(a=4\) all four real octic roots must approach zero, since the two other finite ones and the two fixed ones are nonreal. The two mandatory switch gaps thus both meet this interval and each costs a gap with no Wronskian root. This excludes \(a=4\) as well.

For \(m\ne0\), again there must be two real octic roots near zero and two near a fixed nonzero \(\lambda_0\). The nearby generic curves have exactly two switches, both in negative-discriminant gaps, and one pair of octic zeros in each such gap. Thus the two arcs where the octic is positive each contain nodes, of one type throughout an arc and of opposite types on the two arcs. Yet sufficiently small fixed test values \(\lambda=\pm\epsilon\) are on different such arcs, with negative discriminant and negative \(B\) at both test points. Within either arc go from the test point to a nearest node without leaving the arc. In the intervening gap \(A>0\) and \(A^3-B^2<0\), so \(B\) cannot change sign. Both nodes therefore have negative label, a contradiction.

### A nonconstant affine third entry

Enlarge the maximum to include the sixth root of the absolute linear coefficient of \(E_j\). Suppose \(u^2E_j(rZ)/r^7\to e_1Z+e_0\), with \(e_1\ne0\). This adds \(-3e_1Z^2\) to the last angular quartic. Consequently its octic up to a constant is
\[
 (2\lambda^3+p\lambda^2-m\lambda-e_1)^2
 +8\lambda^2(\lambda^2+p\lambda+m/2)^2.
\]
At least four real roots require divisibility of the cubic inside the first square by \(h=\lambda^2+p\lambda+m/2\), since zero is not a root. The remainder is \((p^2-2m)\lambda+pm/2-e_1\). Hence for some \(a\ne0\) we have \(p=-2a,\ m=2a^2,\ e_1=-2a^3,\ h=(\lambda-a)^2\). Both switch gaps meet every sufficiently small neighborhood of \(a\). The degree-twelve invariant must vanish at \(a\), so \(q\lambda^2+2n\lambda+e_0\) vanishes there. A simple root is impossible by the same Wronskian argument as in the constant case, since the orders of the octic and degree-twelve invariant would be four and two. Thus \(q\lambda^2+2n\lambda+e_0=qh\).

Put \(x=\lambda/a, t=27q^2/(8a^3)\). The two angular invariants up to nonzero factors are
\[
 (x-1)^4(3x^2+2x+1),\qquad
 (x-1)^4[(x+1)(5x^2-2x-1)(x-1)^2-tx^2].
\]
Their Wronskian therefore has the factor
\[
 P(x)=12x^5+36x^4+(18t-144)x^3+96x^2+(2t+36)x+4t-36 .
\]
If this splits over the reals, so does \(P''/12=20x^3+36x^2+(9t-72)x+16\). Three negative roots are impossible since \((1.8/3)^3<.8\). A positive root forces \(9t=72-20x^2-36x-16/x<24\) by arithmetic-geometric mean. But for every nonzero \(t<8/3\) the quintic discriminant is negative. By expanding the resultant with its derivative, up to a positive constant this discriminant is
\[
 t^2(-25194240000+10222115328t-1659523920t^2+134753504t^3
 -5472819t^4+88938t^5).
\]
The parenthesis has all negative coefficients after \(t=8v/(3+3v)\) and clearing, and is negative term by term for negative \(t\). Hence \(q=n=e_0=0\).

For this remaining case use the spatial zoom, putting \(X=u X_{\rm coord}\) and multiplying the negative determinant by \(u^2\). It is
\[
 -2Z(3X^3+3aZ X^2-5a^2Z^2X-a^3Z^3-3Z^3X^2).
\]
The second component has smooth compact normalization
\[
       3W^2=3Y^3+3aY^2-5a^2Y-a^3,\qquad Y=X/Z,\quad W=ZY.
\]
The three simple real roots follow by scaling \(Y=a v\) and testing \(-3,-1,0,2\). They mark both real circles of this elliptic curve, two on one and one on the other. These are the three distinct residual slopes at the ordinary fourfold point at the origin.

Take the perturbed local piece at this point, which is connected by the four-sheet winding argument above, using a generic linear projection. Glue it to the truncated residual normalization across these three real seams. The latter piece persists since off the marked points and the ends at \(Y=0,\infty\) the parametrization is invertible and smooth. In particular we can remove small disks about the ends and use a sufficiently large fixed spatial compact set. Capping unused boundary circles equivariantly, the union cannot be maximal. Indeed the three seams increase the combined genus by two. The first joins real circles, and taking the second seam from the other residual circle forces a second merge. The third can only split one circle. Thus even maximal capped inputs cannot attain the required total. A nonmaximal connected invariant subsurface rules out maximality of the full smoothing by the same gluing count (or by the nonorientability or positive genus of its quotient persisting under inclusion). This contradicts eleven projective circles and proves the affine-third-entry exclusion.
