# [2001-1](../../../catalog/2001/2001-1.json), pp. 137–138 · Attempt to gain the tenth oval from a quadruple leading factor

**29 December 2026. Candidate partial obstruction.** The specific target is ten regular compact affine Hessian components. The limit \(x^4y+F_3\) has a much worse singularity at infinity than the [ordinary collar](06-collar.md) allows. Two different scales can produce compact components there. The hypotheses below leave the cases with coincident leading folds, further scales and arbitrary coefficient sizes unresolved.

## Family and genericity assumptions

Take
\[
 F_3=a x^3+3b x^2y+3cxy^2+y^3,\qquad
 S(x,y)=(b^2-ac)x^2+(bc-a)xy+(c^2-b)y^2
\]
with \(S>0\) on the unit circle. Assume the quartic in \(t\)
\[
 R(t)=(3t^2+ct-2b)^2-4S(1,t)
\]
has four distinct real roots, all with \(3t^2+ct-2b>0\). This is the aggressive choice retaining all possible radial tangencies away from the degenerate direction. For example \(c=1,b=-1/40,a=-3/5000\) works: \(S\) is positive definite, and \(R\) has a zero at \(-1\) and signs \(-,+,-,+\) at \(0,3/100,1/10,3/10\). For fixed real \(\alpha,\beta,\gamma,\mu,\eta\) and a fixed quadratic form \(Q\), put
\[
 f_\epsilon=x^4y+\alpha\epsilon^2x^2y^3+\beta\epsilon^3xy^4+
 \gamma\epsilon^4y^5+\mu\epsilon xy^3+\eta\epsilon^2 y^4+F_3+\epsilon^2 Q .
\]
Define
\[
 F(X)=X^4+\alpha X^2+\beta X+\gamma,\quad
 U=F'',\quad A=20UF-16(F')^2,\quad K=6U-9\mu^2,
\]
\[
 E=U(\mu X+\eta)^2-4\mu(\mu X+\eta)F'
        +5\mu^2F-A/6.
\]
Require \(A<0\) throughout the real line, \(UE\) squarefree, \(K\) with simple roots disjoint from those of \(UE\), and the affine conic
\[
 72X^2+12\alpha-9\mu^2-36c\mu Y-36(c^2-b)Y^2=0
\]
nonsingular. I claim the family has at most **nine** regular compact ovals for every sufficiently small \(\epsilon>0\), despite the apparent room for more in a degree-eight local discriminant.

## Outer pieces

The origin costs at most one oval by the same negative definite argument as in 06-collar. In the real projective plane away from the origin write the reciprocal-radius coordinate as \(z\) with unit spatial representative \((x,y)\). Then the limiting sextic is
\[
 -16x^6+24x^2(3y^2+cxy-2b x^2)z^2-36 S(x,y) z^4.
\]
As a quadratic in \(z^2\) its discriminant is \(576 x^8 R(y/x)\). At each of the four roots the double value is positive. Hence two projective angular intervals support positive roots, including one through \([0:1]\) in its interior, except that in this exceptional direction both roots vanish. On the other interval the two positive radii join at the ends on each of two oriented lifts, giving two compact ovals. On each side of the exceptional ray, each of the two signs of \(z\) gives a single arc joining the small and large roots via the intervening simple fold. This is four arcs. No other components occur away from the origin. After cutting off a small rectangle about the exceptional infinity point the pieces persist under small perturbation by regularity and boundary transversality. In the chart \(y=1\) the four ends on each of the cuts \(x=\pm h\) have respective scales \(z\asymp\pm h^2,\ \pm h\) in the sense of nonzero simple leading roots. Use \(|z|\le Hh\) with a sufficiently large fixed \(H\) so no end leaves horizontally.

## The two scales near infinity

Homogenize the three Hessian entries using \(z\), writing \(M\) for this symmetric matrix evaluated at \((x,1,z)\). For the first scale take \(x=\epsilon X,\ z=\epsilon^2 Z\). Act by the diagonal congruence with entries \(\epsilon^{-1},\epsilon^{-2}\), then add \(X\) times the first basis vector to the second. Direct differentiation gives, uniformly with all derivatives on compact sets, the limiting matrix
\[
 \begin{pmatrix}
 U &4F'+3\mu Z\\
 4F'+3\mu Z &20F+12(\mu X+\eta)Z+6Z^2
 \end{pmatrix}.
\]
Its determinant is a quadratic in \(Z\) with leading coefficient \(K\), constant coefficient \(A\), and discriminant \(144UE\). The octic \(UE\) has at most six real roots. Indeed if \(U\) has none, this is immediate. Otherwise \(\alpha<0\), and in \(E\) the leading coefficient is \(8/3\), the \(X^5\) coefficient is zero and the \(X^4\) coefficient is \(\mu^2-4\alpha>0\). Six real roots are impossible by summing their squares. This sign obstruction is the reason the construction misses the target.

On the compactified base \(X\in\mathbb{RP}^1\) compactify also each real \(Z\)-line to a projective line, using the fiber coordinate \(Z/X^2\) at base infinity and dividing the determinant by \(X^6\). The fiber at base infinity has two distinct finite roots since its equation is \(72(Z/X^2)^2-16=0\). Every fiber has two simple real points, one point of simple folding, or none. The discriminant zeros are simple, the fiber at \(Z=\infty\) meets the curve transversely at the simple zeros of \(K\), and the constant \(A<0\) prevents a whole vanishing fiber. With folds there are at most three real circles by the two sheets per occupied interval, and without folds at most two. Cutting at the two points over base infinity, and at the zero or two points of the infinity section \(K=0\), leaves at most **two closed circles** and exactly **\(2+j\) open pieces**, where \(j\) is the number of real roots of \(K\). Equivalently use fixed large cuts \(|X|\le L,\ |Z|\le M_0\) with \(M_0\) sufficiently large after \(L\).

For the second scale use \(x=\epsilon X,\ z=\epsilon Y\). After dividing the determinant by \(\epsilon^4\), the limit is \(Y^2\) times the conic displayed above. Indeed the three entries after division by \(\epsilon^2\) limit to
\[
 U+6bY^2,\quad 3\mu Y+6cY^2,\quad 6Y^2 .
\]
Off \(Y=0\) this gives just the nonsingular hyperbola cut at its \(j\) simple intersections with \(Y=0\), hence \(2+j\) open pieces and no closed ones. Neither scale needs any regularity assumption at the origin of the affine plane.

Here are details ensuring no pieces are missed between the cuts.

* In the intermediate range \(M_0\epsilon^2\le |z|\le\nu\epsilon\), \(|x|\le L\epsilon\), divide the determinant by \(\epsilon^2 z^2\). It is uniformly close in \(C^1\) with respect to \(X\) to \(K(X)\) when \(M_0\) is large and \(\nu\) small. In fact the entries divided respectively by \(\epsilon^2,\epsilon z,z^2\) are \(U,3\mu,6\) up to \(O_L(|z|/\epsilon+\epsilon^2/|z|+\epsilon)\) with their first \(X\) derivatives. Thus for each sign of \(z\) precisely one graph per real root of \(K\) connects the two scales.
* On \(L\epsilon\le |x|\le h\) set \(u=\epsilon/x\). Dividing the equation at \(z=xY\) by \(x^4\) gives at \(x=u=0\) the polynomial \(Y^2(72-36(c^2-b)Y^2)\). The two nonzero simple roots persist as graphs. At \(z=x^2Z\) divide instead by \(x^6\). The limit at \(x=u=0\) is \(72 Z^2-16\), again two simple roots. There are no more roots in the rectangle. Indeed \(|z|/|x|\to\infty\) would make the determinant divided by \(z^4\) tend to \(-36(c^2-b)\) as \(h\to0,L\to\infty\). And \(|z|/|x|\to0,\ |z|/x^2\to\infty\) gives limit \(72\) after division by \(x^2 z^2\). These alternatives and subsequence compactness justify fixed cuts, including transversality on the vertical sides. Similarly for \(|x|\le L\epsilon,\ |z|\gg\epsilon\), the \(z^4\) term dominates uniformly for fixed \(L\).

Consequently the truncations on both scales can use exactly these transverse ends. On the second scale use \(|X|\le L, |Y|\ge\nu\) with an upper cutoff large after \(L\). Smooth compact convergence gives the stated arc and circle counts on each truncation. The intermediate graphs join only a first-scale end to a second-scale end. Every outer arc likewise joins a first-scale end to a second-scale end, by the small-root to large-root description above. Thus every circle other than the two closed outer ovals, the at most two closed first-scale circles, and the possible central oval must use a first-scale open piece. There are at most \(2+j\le4\) of these. This gives at most \(2+2+1+4=9\).

**Check required.** The conclusion is for this scale-separated setup only. The case of a multiple root of the leading local discriminant, including a whole radial fiber, is not inferred by density since the parameter threshold depends on the data. More general leading terms or quartic scalings may still behave differently.
