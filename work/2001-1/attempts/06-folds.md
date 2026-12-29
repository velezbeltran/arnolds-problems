# [2001-1](../../../catalog/2001/2001-1.json), pp. 137–138 · Fourteen components and a reflection

**29 December 2026. Candidate obstruction, with a finite exact certificate.** A quintic potential even in \(y\), up to invertible affine coordinates and an affine summand, cannot have **fourteen affine Hessian components** if its projective Hessian sextic is smooth over the complex numbers. The first questions left here are thirteen, arbitrary nonsymmetric quintics, and allowing singularities. The argument uses [09-mirror](09-mirror.md), the leading-form facts of [10-affine](10-affine.md), and an interpolation device also used for a different Wronskian in [10-wronskian](10-wronskian.md). This is a restriction on the potential, not just on the zero set of its Hessian.

## The axes and infinity

Suppose there are fourteen components. Harnack's inequality and the infinity bound in [the article](../paper.tex) force an M-sextic, with all four distinct transverse infinity intersections on a single oval \(O\). The leading quintic has one real factor, all simple, by [10-affine](10-affine.md). The coefficient of \(xy^4\) is nonzero, since otherwise \(x^3\) divides that quintic. The coefficient of \(x^5\) has the same sign, since the remaining quartic has no real factors. The coefficient of \(x^3 y^2\) must have opposite sign. Indeed zero would give a multiple Hessian root along \(y=0\), and the same sign would give opposite signs of the Hessian at horizontal and vertical infinity, incompatible with two roots of the cubic in \(y^2/x^2\) on the positive axis. Scale to
\[
 f=p(x)+q(x)y^2/2+r(x)y^4/12,\qquad
 P=p'',\quad q=-x^3+\delta x+c,\quad r=3x+b,
\]
using translation to depress \(q\). Then \(P\) has leading coefficient \(k>5\) by positivity of \(k-10t+5t^2\) for \(t=y^2/x^2\ge0\). Write the Hessian equation
\[
 H(x,t)=A+Bt+Ct^2-t^3=(P-3xt)(q+rt)-t(q'+t)^2,\qquad t=y^2 .
\]
The top Hessian on \((1,t^{1/2})\) is \(-k+(3k-6)t-3t^2-t^3\), positive at \(t=1\). On its positive interval the matrix is positive definite at \(x=1\), since \(k-3>0\) at that point.

We adapt the [mirror argument](09-mirror.md) explicitly because infinity now intersects the curve. Both the reflection center \([0:1:0]\) and the axis point at infinity \([1:0:0]\) are outside all oval disks. Indeed the line at infinity is disjoint from all disks but that of \(O\), since a pseudoline cannot be contained in a disk. The two points have negative determinant and cannot be in the disk of \(O\), positive just inside its boundary and along its open infinity chords. The sign outside all disks is negative by oddness of the cubic matrix entries on the sphere. Every invariant oval therefore has two axis crossings, since reflection preserves its disk and, away from the center, its only fixed points are on the axis. More explicitly the disk has a fixed point by Brouwer, and the restriction to the boundary circle has two fixed points by reflection, the crossings being transverse by smoothness. An M-sextic has one nonempty oval containing an odd number of empty ovals (one, five or nine, [Kaihnsa et al., Theorem 1.1](https://arxiv.org/pdf/1703.01660#page=2)). Thus at least two ovals are invariant and their number is odd, hence three. Both cubics \(P,q\) have simple real roots, mutually disjoint, so \(\delta>0\).

By [Fiedler's theorem, Orevkov, Theorem 1.4, p. 17](https://www.math.univ-toulouse.fr/~orevkov/5211e.pdf#page=17), the mirror \(K=H(x,-y^2)\) consists of three nested ovals. Here its infinity equation in \(u=(y/x)^2\) is
\[
 u^3-3u^2+(6-3k)u-k=0,
\]
having just one positive root by Descartes. Thus precisely the mirror infinity configuration of 09-mirror holds. In fact the center is exterior, since each mirror disk meets the reflection axis and cannot contain both kinds of fixed points (lift to the sphere over the disk). The axis point at infinity has negative \(K\) and cannot be in the innermost disk by the two intersections at infinity. With the six axis crossings in order \(x_1,\ldots,x_6\), reverse \(x\) and change the sign of \(f\) if needed so the mirror innermost disk cuts the interval \((x_2,x_3)\). Its middle oval has endpoints \(x_1,x_4\) and its outer oval \(x_5,x_6\), by nesting along the projective axis.

For \(x_2<x<x_3\) the vertical line meets all three mirror ovals twice each. The three \(t\)-roots are negative. Thus that line misses all original oval disks. The invariant disks cut bounded axis intervals, and by the gap and nesting the original pairs are \((1,2),(3,6),(4,5)\). Indeed the fixed inner disk must be inside the unique nonempty invariant oval, and an interval containing points of the gap is excluded.

We use the following consequences of 09-mirror:
\[
 \{x_1,x_2,x_3\}=\{p_1,p_2,q_1\},\quad
 (x_4,x_5,x_6)=(q_2,q_3,p_3),\quad p_2<0,\qquad r<0\text{ on }[q_1,q_3],
\]
where subscripts order the roots of each cubic. To check the transfer, rescale \(x,y\) simultaneously to allow \(\delta=1\) in that argument. The original definite regions adjacent to \((x_3,x_4)\) and \((x_5,x_6)\) have matching signs in the affine lift, even if the outer disk reaches infinity. Indeed the axis segment inside the disk itself gives a consistent lift, including across the inner disk. To obtain a point of this definite sign on each intervening vertical, follow a vertical ray from the axis until first leaving the outer disk. The center is exterior, and the passage through the shell occurs at finite height with the same lift as the axis. This justifies the original sign projection used in the exclusion of \(P\)-type middle roots in 09-mirror. The mirror signs, the exclusion by \(B_0,C,S\) for sign \(-1\), and the mirror vertical argument giving \(p_2<0\) and \(r<0\) use no restriction on \(k\) other than the mirror infinity configuration verified here.

In particular the definite sign next to \((x_3,x_4)\) is negative. In the projective line of abscissas cut at a point of the gap, an oval disk containing this segment could reach infinity only via \(x\to+\infty\), since the entire vertical over the cut misses the closed disk. Projection is defined on the disk since it misses the center. If this were \(O\)'s disk, a path to the first infinity chord through the definite shell would approach a positive definite matrix, impossible. Such a path exists in the connected shell by avoiding the finitely many interior disks. Hence \(O\) has endpoints \(x_1,x_2\), and the same argument with \(x\to-\infty\) forces the definite sign between them to be negative. Since \(P\) starts negative and \(q\) positive at \(-\infty\), we have
\[
 x_1=q_1,\quad x_2=p_1,\quad x_3=p_2 .
\]

## Locating all four additional loops

There are four reflected pairs of empty ovals off the axis. Their upper members give four disjoint loops in \(t>0\), and their abscissa intervals have disjoint interiors, since each costs two roots of a cubic in every generic vertical slice in its projection. In fact these intervals lie to the right of \(q_3=x_5\).

* For \(x<x_1\), the definite middle of \(O\)'s disk meets every vertical, by following a path from the axis to the first chord as above. Neither end of that vertical is in the disk, and neither is its axis point. Thus \(O\) supplies at least two positive \(t\)-roots on a generic such vertical. For \(x_1<x<x_2\), \(A>0\) and \(C=-3x^2-3bx-2\delta<0\) since \(x<0\) and \(b<0\). Descartes gives only one positive root.
* The gap supplies none. For \(x_3<x<x_4\) the vertical passes through the mirror middle disk, so there are already at least two negative \(t\)-roots. For \(x_4<x<x_5\) the two nested original ovals use two positive roots. These leave no room for a loop.

More precisely, for \(x_4<x<x_5\) there are two positive roots and one negative root. At \(x_5\) the outer original oval still supplies a positive root. The two smaller roots could coincide at zero only if \(B(x_5)=0\). We may exclude this coincidence after a small even perturbation preserving the smooth projective scheme and transverse infinity points. Indeed \(B(x_5)=P(x_5)r(x_5)-q'(x_5)^2\) changes with \(b\). Thus just to the right of \(q_3\) there are two negative roots and one positive root. We use only ordinary folds. In the half-plane \(t>0\) the curve is smooth, and the same holds for \(t<0\) by smoothness of the mirror. Thus every vertical double root away from \(t=0\) with distinct third root gives a simple discriminant root. A triple root cannot border an interval with three real roots: in that event the polynomial \(W\) below has a simple zero by smoothness, so the discriminant is negative on both sides nearby.

For a fixed loop each generic vertical in its projection meets it twice. The third root lies either above both or below both, with the choice constant through its open projection interval. These are the lower and upper pairs respectively. Triple contact or a vertical tangent inside that open interval is impossible by the cubic degree and the two necessary crossings. Each endpoint is an ordinary double-root fold, since the vertical line supports the loop there and has even local intersection multiplicity.

All four loops have the same pair type. Indeed take a point interior to each of any three and interpolate their \(t\)-values by a quadratic \(S(x)\). The polynomial \(H(x,S(x))\) of degree at most six is nonzero at these points. It has at least two zeros per loop since the section enters and leaves its interior. Between two consecutive chosen points there are at least two zeros, so exactly two there including multiplicity, by the six-zero budget including the two outside the chosen range. The signs at the chosen points are therefore identical. Since a cubic with negative leading coefficient has opposite signs between its two different adjacent pairs, all four types agree.

## The necessary eight roots

Set
\[
 V=C^2+3B,\qquad W=-27A-9CB-2C^3,\qquad
 Z=2VW'-3V'W .
\]
Here \(4V^3-W^2=27\operatorname{disc}_t H\); at a double root \(w\) with simple root \(v\) one has \(V=(w-v)^2\) and \(W=2(w-v)^3\). The degree of \(Z\) is at most eight since the degree-nine terms cancel. At a simple discriminant zero the sign of the derivative of \(4V^3-W^2\) is the sign of \(-WZ\), since the derivative there equals \(-WZ/V\). In particular for upper folds \(Z\) is negative when three roots are born from one, positive at the reverse transition. For lower folds these signs reverse.

If all loops are upper pairs, the four ordered pairs of endpoints give the signs \((-,+)^4\). There is another upper fold after them. To see this, take the two chords on the infinity line inside \(O\)'s disk. Reflection exchanges them and the end disks that they cut off. The middle disk contains the axis segment and approaches infinity on the \(x<0\) side at both chords since the matrix is negative definite in its shell. The two end disks approach on the \(x>0\) side, one in each half-plane. The upper cap has a boundary arc with both ends tending to \(x=+\infty\). This arc supplies two positive roots on every generic vertical after its minimum abscissa. Its minimum cannot precede the last loop endpoint by the cubic degree, and the remaining root at the minimum lies below the double root. This is automatic at or beyond \(p_3\); before \(p_3\) the other root belongs to the enclosing oval of \([x_3,x_6]\), below this cap because that disk meets the axis there and is disjoint from the cap. Hence the next required sign of \(Z\) is negative.

If all loops are lower pairs, they require three positive roots, so their intervals lie within \((q_3,p_3)\). The endpoint signs are \((+,-)^4\). Before the first interval there is a lower fold leaving positive discriminant, hence a negative sign of \(Z\). Indeed just right of \(q_3\) there are two negative and one positive root. They cannot change signs before \(p_3\) except at a discriminant event, and the first loss of a pair must be that of the two negative roots.

In both cases nine strictly increasing abscissas above \(q_3\) have alternating signs beginning and ending negative. Thus \(Z\) has degree eight, eight simple roots there and negative leading coefficient.

## Coefficient contradiction

Scale \(x,y\) together to set \(q_3=1\), divide \(f\) by the corresponding fifth power and put \(X=x-1\). We have
\[
 q=-X(X^2+3X+s),\qquad r=3(X-e),\qquad
 P=(5+K)(X+a)(X+b_*)(X-g)
\]
with \(K,e,g>0,\ 1<a,b_*<3,\ 0<s\le9/4\). Indeed \(q_1>-2\) since \(q_1+q_2=-1\), \(q_2<1\), and \(q_1<p_1<p_2<0\). The constant \(s=(1-q_1)(1-q_2)\) is bounded by the arithmetic mean inequality. The eight-root conclusion forces all nine coefficients of \(Z(1-X)\), using the original abscissa for \(Z\), to be strictly negative.

The exact certificate proves that these inequalities are incompatible on the entire box above, allowing its extra finite boundary points. From the repository root, using C++20 with signed 128-bit integers and assertions enabled:
~~~sh
c++ -O3 -std=c++20 work/2001-1/experiments/06-folds.cpp -o /tmp/folds06
python3 work/2001-1/experiments/06-folds.py | /tmp/folds06
~~~
Output: 12,242 splits, depth 44, 12,243 leaves. The Python expansion uses exact integer addition and multiplication, and its 1,127 terms have degree bounds \((3,2,2,2,2,4)\) in \(e,g,K,a,b_*,s\). Substitute \(u/(1-u)\) for each of the first three variables with independent \(u\)'s, clearing \((1-u)\) to the corresponding degree. Substitute \(1+2u\) for each of \(a,b_*\) and \(9u/4\) for \(s\), clearing the positive factor \(4^4\). Each coordinate of degree \(m\) uses the unnormalized Bernstein basis \(u^i(1-u)^{m-i}\). The initialization is the binomial theorem applied to these substitutions.

On replacing \(u\) by \(u/2\) or \((1+u)/2\), the coefficient from old index \(i\) to new index \(b\) is respectively
\[
 2^{-b}\binom{m-i}{b-i},\qquad 2^{b-m}\binom{i}{b},
\]
with out-of-range entries zero. Hence all transforms preserve lower bounds. The program multiplies initial coefficients by \(2^{45}\) and rounds each subsequent division down by the C++20 signed right shift. The bounds before each transform are checked at \(2^{105}\), and matrix entries before the final division are below \(2^{16}\), with at most five summands, so signed 128-bit arithmetic suffices. A leaf is accepted only when some transformed coefficient polynomial has all its lower bounds nonnegative. Dropping other polynomials cannot invalidate this criterion. The heuristic affects only the choice of the next split. Thus the strict simultaneous negativity is impossible.
