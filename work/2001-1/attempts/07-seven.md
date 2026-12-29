# [2001-1](../../../catalog/2001/2001-1.json) · A translated cube at the seven-loop scale

29 December 2026. Companion to [09-seven](09-seven.md), in its notation for the simple-zero regime of [07-triple](07-triple.md). This excludes the case
\[
 a=0,\qquad D=(y-u)^3,\qquad u\ne0,\qquad
 E=(y-u)^2(e+g(y-u))
\]
for a limiting model at which seven compact interior loops accumulate. This is an obstruction for perturbation sequences, not a global bound. I use the necessary real-rootedness and leading sign of \(W\) proved there. The case \(a\ne0\) is outside this note.

## Nonzero quadratic term

Set \(v=(y-u)/u\) and
\[
 A=e^2/u^3,\qquad B=eg/u^2,\qquad C=g^2/u.
\]
Expansion of \(W=2IJ'-3I'J\) gives
\[
 \frac{W}{864u^{14}v^7(1+v)}
 =18A+(42A+18B)v+(53A+42B)v^2+(21A+68B)v^3
    +(28B+15C-108)v^4+(7C-36)v^5.
\]
For example use \(I=u^6v^4((4v+6)^2+12v^2)\) and
\[
 J=u^9v^4\big[
 v^2(2(4v+6)^3-72(4v+6)v^2)
 -108(1+v)^2(A+2Bv+Cv^2)\big].
\]

If \(e\ne0\), divide the quintic by \(A\), reverse it, and differentiate twice. The resulting cubic must have three real roots by Rolle, but for \(t=B/A\) it is
\[
 360X^3+12(42+18t)X^2+6(53+42t)X+2(21+68t).
\]
Its discriminant divided by \(-62208\) is
\[
 R(t)=75241-158718t+166113t^2-99036t^3+40500t^4>0 .
\]
Indeed this is immediate on \(t\le0\); the ascending coefficients of \(R(1+s)\) and \((1+s)^4R(s/(1+s))\) are respectively
\[
 (24100,38400,112005,62964,40500),\quad
 (75241,142246,141405,58000,24100).
\]
This excludes \(e\ne0\).

## Pure cubic term

Let \(e=0\), including \(g=0\). Put \(h=y-u,\ x=hz\). Then
\[
 F/h^4=z^4-(4h+6u)z^2-2g(h+u)z+h^2 .
\]
As a quadratic in \(h\) its discriminant is
\[
                4z(3z+g)(z^2+gz+2u).
\]
It is not a square: for \(g\ne0\) the zero at \(z=0\) is simple, and otherwise the other two roots are simple. Thus the exterior curve is irreducible. The leading sign condition gives \(7g^2-36u>0\).

Here are the cuts used in the count. Take the four-sheeted projection on a large fixed complex \(y\)-disk as in [09-horizontal](09-horizontal.md). After small generic perturbation its total branching there is eighteen by the limiting discriminant degree. Its two boundary circles come from the roots \(x/y^{3/2}\sim\pm\sqrt{2\pm\sqrt3}\), each pair with the same magnitude exchanged over the boundary. Filling each by its natural disk joins the opposite signs of the corresponding magnitude at the right real cut. Because the actual interior arcs pair by sign of \(x\), these two caps belong to the **same** real circle after filling.

Also take a small disk at \(h=0\), where the limiting roots all coalesce at \(x=0\). Below they consist of four distinct analytic germs, so the small interior in a smooth perturbation is connected: a split into two sets would give a product of cross differences holomorphic without zeros in the disk, yet with positive boundary winding, as in 07-triple. The capped exterior of this small cut is connected by irreducibility. Indeed the regular truncated normalization persists, and any local smoothing elsewhere joins to it along the boundaries. For a smooth limiting normalization away from the cut with no further singularity, this identifies the capped exterior with that normalization. The outer caps give the two real points over \(z=\infty\) in this description since \(h\sim(2\pm\sqrt3)z^2\). All cuts can be chosen transverse on fixed collars. The entire naturally capped perturbation has genus seven by Riemann–Hurwitz. Seven interior loops therefore require a maximal eight real circles.

If \(g^2>8u\) and \(g\ne0\), the four slopes at \(h=0\) are the roots of \(z(z^3-6uz-2gu)\), distinct with two nonreal. Cutting these two conjugate necks leaves the surface connected by the two real necks, losing two genera without removing any real points. If \(g=0\), then \(u<0\), and the two slopes \(\pm\sqrt{6u}\) are nonreal.
 The two remaining branches have \(z\sim\pm h/\sqrt{6u}\) and are exchanged as well. In either case the same two-neck cut contradicts maximality.

If \(g^2<8u\), all four slopes are distinct and real. The capped exterior has genus one by the discriminant in \(z\), with two real branch points, so only one real circle. Four real necks joining two pieces can add at most two circles in total, since the first connects two circles and each further neck adds at most one. Hence maximality would require maximality on each piece, impossible.

Finally if \(g^2=8u\), \(g\ne0\), the exterior is rational, with parameter
\[
             z=\frac{g}{\tau^2-3},\qquad
             h=(\tau+2)z(z+g/2).
\]
The four small-cut marks occur at \(\tau=\infty,-2,-1,1\), all simple zeros of \(h\). They give distinct analytic germs in \(x\) over \(h\), even at the repeated slope since \(z+g/2=h/((\tau+2)z)\) has different linear coefficients at \(\pm1\). The parameter is one-to-one away from the small-cut point on the affine curve, with inverse from the second equation. The two natural outer caps give \(\tau=\pm\sqrt3\). They are separated into different intervals of the real parameter circle by the four small-cut marks. To obtain eight circles, each of the four exterior intervals must belong to a distinct final circle: the capped interior has genus four, hence at most five circles, at least one of which uses an interior cap. At most four unmarked interior circles can therefore persist and all four exterior intervals are needed separately. This contradicts the two natural outer caps lying on the same circle.


## The second double root, with \(q\) of order two

This uses the threshold parameterization suggested by 09. Suppose
\[
 a=0,\quad D=y^2(y-u),\quad E=y(\ell+fy+gy^2),
 \qquad u\ell\ne0.
\]
Replace \(x\) by \(-x\) if necessary to take \(\ell>0\). At zero \(I\) has order four, \(J\) has order four with negative leading term and \(\Delta\) has order eight. Thus at least eight of the required sixteen real folds must converge to nonzero rows, with multiplicities. These folds have **negative** label \(J\). In fact the only possible changes of labels in negative-discriminant gaps occur by passing through \(I<0\), and all zeros of \(I_j\) approach zero. There are no mixed positive intervals by saturation in 09-seven. Consequently from the left up to any fixed row below zero all labels are negative, and likewise from the right to any positive row. This argument permits nonzero folds collapsing together, since a change gap reaching an \(I_j\)-zero near zero cannot have both endpoints bounded away from zero on the same side.

Write \(h=y-u\) and \(x=yz\). Then
\[
 F/y^4=z^4-(4h+2u)z^2-2Qz+h^2,\qquad Q=\ell/y+f+gy.
\]
At a nonzero real double root put \(T=z^2\); then
\[
      3T^2-(4h+2u)T-h^2=0,\quad Q=z(2T-4h-2u).
\]
Use the larger root \(T\), positive except at \(h=0,u<0\) where it has a double zero. The other root is negative except possibly at \(h=0,u>0\), where the resulting double root \(z=0\) has positive label and is excluded. Nonreal double roots cannot be limits of the real folds under consideration.

Choose the smooth signed square root \(Z=\sqrt T\) positive on the far left and changing sign at its zero, if any. Put \(R=Z(2T-4h-2u)\). It suffices to count with multiplicity
\[
       F_\pm(y)=\pm R(y)-gy-\ell/y=f.
\]
Indeed the discriminant as a polynomial in \(Q\) is a nonzero constant times the product of \(Q^2-T(2T-4h-2u)^2\) over the two roots \(T\), by the double-root condition and degree four, with coincidences covered by continuity. Both factors cannot vanish together at a real row. Limiting orders bound the number of nearby real folds by Rolle.

### Shape of the threshold

Take \(v=h/T,\ N=3-4v-v^2,\ J_*=3-2v-v^2\). Then
\[
 T=2u/N,\quad y=uJ_*/N,\quad
 R=Z^3(v^2-1),\quad
 R'=Z(v-2),\quad R''=-\frac{1+4v}{Z(3+v^2)}.
\]
These follow by differentiation using \(dy/dv=T(3+v^2)/N\). If \(u>0\), \(v\) increases through \((-2-\sqrt7,-2+\sqrt7)\), with \(y=0\) at \(v=-3\). Then \(R'<0\); \(R''\) is positive until one positive row and negative thereafter. If \(u<0\), \(v\) decreases on the complementary projective interval, passing through infinity at \(y=u\) and through \(1\) at zero. The sign change in \(Z\) gives \(R''>0\) throughout, including at \(y=u\) by continuity of the displayed expression.

For both signs of \(u\), \(y^3R''\) increases strictly with nonzero derivative from \(-\infty\) to zero on the negative ray. On the positive ray it increases from zero to \(+\infty\) if \(u<0\); if \(u>0\) it rises to a simple maximum then falls to \(-\infty\). Indeed the logarithmic derivative in \(v\), cleared by \(2(1+4v)J_*N(3+v^2)\), has numerator
\[
         6(v+1)(5v^4+v^3+103v^2-77v+48).
\]
The quartic is positive by splitting off \(v^2(5v^2+v+1)\). At \(v=\infty\) the logarithmic derivative in \(1/v\) tends to a nonzero number by the displayed leading degrees. The zero at \(1+4v=0\) is simple. These checks also justify multiplicity counts when using the extrema of \(F_\pm'\).

### Counting levels

On the left \(F_+\) is strictly convex and \(F_-''\) vanishes just once. Thus at most two and three roots, respectively, occur there. For any \(u\), three roots on the left for \(F_-\) require \(f>-R(0)\) and \(g>-R'(0)\). Indeed its inner stationary point (the minimum, allowing a stationary inflection) has value
\[
          -R(y)+yR'(y)-2\ell/y>-R(0)
\]
by convexity, and stationarity gives \(g=-R'(y)+\ell/y^2>-R'(0)\). Here \(F_-'\) is positive near both negative-ray ends, by the asymptotics of \(R'\). These bounds apply with multiplicities.

For \(u<0\), \(F_+\) on the right has at most three roots by its single inflection. Three require \(g>R'(0)\) and \(f<R(0)\), by the inner stationary point (maximum) and convexity of \(R\). In this case the left has none since \(R(y)-gy>R(0)\) there. Similarly three left roots for \(F_-\) exclude right roots by \(g>-R'(0)\) and convexity. The right for \(F_-\) is strictly concave. Thus each equation has at most four roots. To have four for both, each must have two on both rays. However, the two roots on the left of \(F_+\) never give exactly two roots on the right, because on the right \(F_+\) tends to \(-\infty,+\infty\) at its ends and the number counted with multiplicity must be odd. Likewise \(F_-\) has odd count on the left. Thus each has at most three overall.

For \(u>0\), \(F_-''\) has exactly one zero on the right, so it has at most three roots there. If \(g\le0\) then \(F_-\) is strictly increasing on both rays, giving at most two in total. The right side of \(F_+\) has at most two zeros of its second derivative, hence at most four roots. To get four, \(F_+'\) has an inner zero before or at the first zero of \(F_+''\), since \(F_+'\) starts positive and must have three roots. This stationary point is within the initial convexity interval of \(R\). Consequently \(g=R'(y)+\ell/y^2>R'(0)\), and its value is \(R(y)-yR'(y)-2\ell/y<R(0)\). Four roots require \(f\) at most this first maximum, so exclude any on the left, whose values exceed \(R(0)\). If fewer than four, the right count is even by the two negative-infinite ends, hence at most two. This gives at most six overall when \(g\le0\).

For \(u>0,\ g>0\), the two ranges of \(F_+\) are disjoint since \(R\) decreases. On the right,
\[
 2R'+yR''=Z\frac{8v^3+v^2+2v-27}{2(3+v^2)}<0
\]
since the numerator is increasing and \(v<1\). Thus \(y^2(g-R')\) increases strictly with positive derivative there. This gives at most two roots for \(F_+\) overall. For \(F_-\) we must rule out three on each ray. Three on the left force the strict bounds already proved. At the first stationary point on the right, \(-R'-g\) is negative, and remains negative back to zero since it first decreases and then increases and starts negative. Hence the first maximum of \(F_-\) there is strictly below \(-R(0)\), excluding three roots. Thus again the two equations in total have fewer than eight roots. All stationary-point bounds include the limiting equality cases: a multiple crossing is counted according to its order, and a stationary inflection can serve as both successive extrema with equal height. This contradicts the required eight nonzero folds.

