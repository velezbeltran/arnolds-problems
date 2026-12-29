# [2001-1](../../../catalog/2001/2001-1.json) · Perturbing the crossing and the double tangent

**29 December 2026 · candidate local obstruction.** For binary homogeneous forms \(F_5,F_3\) with \(\det D^2 F_5<0\) off zero, bound the number of regular compact ovals of \(H(f)=\det D^2f\) throughout a coefficient neighborhood of \(F_5+F_3\) in real polynomials of degree at most five. This note proves bounds **eight** when \(C=\det D^2 F_3\) is indefinite and **nine** when \(F_3\) has exactly a double linear factor. The degree-five compact-oval subproblem is part of the broader question on pp. 137–138 of Arnold (comment pp. 621–622). The first missing case for this method in general coefficient space is a large even part. A neighborhood of a centrally odd polynomial does not cover arbitrary quintics.

This extends the lead's radial argument for a negative definite quadratic part. The additional ingredients are the two angular intervals of negative sign on a small circle, a budget for the arcs entering them and separate treatment of a null direction where the quartic and quadratic parts vanish together. The estimates below in fact apply to arbitrary sufficiently small *sextic* perturbations of the determinant.

## Setup and radial estimates

Write
\[
 G=H(F_5+F_3)=C+B+A,\qquad A=H(F_5),\quad
 B=\operatorname{tr}(\operatorname{adj}(D^2F_3)D^2F_5).
\]
The parts have degrees 2, 4, 6 respectively. For a unit direction \(e=(\cos\theta,\sin\theta)\) let
\[
 K(\rho,e)=\rho^{-2}G(\rho e)=C(e)+B(e)\rho^2+A(e)\rho^4,\qquad
 \Delta=B^2-4AC.
\]
The octic is nonzero in all cases below. A root on the projective direction line is called available if \(B>0\) there. These roots have \(C<0\). A positive radial double root occurs exactly at an available direction, at \(\rho^2=-B/(2A)\).

Fix a positive radius \(a\) smaller than every positive radial double root, sufficiently small for the local assertions below. Choose \(b>a\) large so \(G<0\) for all \(\rho\ge b\). The latter persists for all sufficiently close sextics \(g\), by the strict leading sign. In the annulus \(a\le\rho\le b\), each ray meets \(g=0\) in at most two points. Otherwise three distinct positive roots would limit along a sequence of directions to three roots counted with multiplicity, by Rolle's theorem. This contradicts the quadratic in \(\rho^2\). Each available projective direction of multiplicity \(j\) permits at most \(j\) radial tangencies near each of its two oriented lifts. Indeed, around the double radius, \(K_{\rho\rho}=8A\rho^2<0\). For nearby sextics solve \(\partial_\rho(\rho^{-2}g)=0\) smoothly for the critical radius as a function of direction and coefficients. The corresponding critical value at the limit is \(-\Delta/(4A)\), whose \(j\)-th angular derivative stays nonzero locally, also after small perturbations. Rolle gives the claim. All other tangencies are excluded by compactness.

It suffices to count on regular \(g\). A further arbitrarily small constant perturbation yields regularity by Sard's theorem and preserves any finite list of regular compact components by disjoint tubular neighborhoods. All conditions below on \(g\) hold in a neighborhood with the two radii held fixed.

## Angular budget with four crossings

Suppose the inner circle has four transverse crossings, with two positive and two negative angular intervals for \(g(ae)\). Suppose each available projective root of \(\Delta\) has one oriented lift in each of the two negative intervals at the limit. This condition holds below for small fixed \(a\) since every such root has \(C<0\). The intervals persist under perturbation.

On an open positive interval each ray has exactly one annular root. Indeed the signs at the ends differ and a tangency at a zero would be a nondegenerate quadratic extremum by the radial estimates. The count of roots with multiplicities cannot exceed two by the same Rolle argument. A winding annular oval would meet every ray, excluding all other annular ovals since a nonwinding oval has two crossings on some ray. At most one winding oval is possible by the positive intervals. Without a winding oval, any oval entirely in the open annulus projects into the closure of a single negative interval. This follows from the even number of transverse crossings on a ray for a Jordan curve missing the origin in its interior. Every such oval costs at least two radial tangencies by taking angular extrema. At crossings of the inner circle the polynomial derivative in the angular direction is nonzero. Radial tangencies are all strictly inside the negative intervals, away from the endpoints.

Each negative interval contains at most eight radial tangencies. If there are at most seven available projective roots counted with multiplicity, this already gives at most three annular ovals per interval. Suppose there are eight available roots and that at all four inner crossings
\[
 \partial_\rho(\rho^{-2}g)>0. \tag{1}
\]
If an interval contains any oval, choose a direction strictly within its angular image cutting it twice transversely, leaving no room there for any other annular point. At each endpoint of the interval the arc entering the annulus from the inner circle moves into that negative interval by (1). Each arc must turn in angle before reaching the chosen direction. Otherwise it would continue monotonically until a boundary crossing of the annulus or that chosen direction, neither of which is possible before a turn. Indeed the compact regular real curve in the annulus is a compact one-manifold with boundary only at the four crossings. The two first turns are distinct, on opposite sides of the chosen angle. These are radial tangencies on arcs, unavailable to the annular ovals. Thus the interval holds at most three annular ovals even in this extremal budget.

## Indefinite quadratic term

Now \(C\) has two simple projective roots. The four-crossing hypothesis holds immediately for small \(a\); each negative interval contains one lift per available direction. The octic is nonzero since \(\Delta>0\) where \(C>0\). In the eight-available case \(B\) cannot vanish at either null direction because that would give an unavailable root. It cannot be negative at a null direction either. In the connected negative projective interval for \(C\), proceed from that endpoint toward an available root. At the first zero of \(B\) the octic is negative. At the endpoint it was positive, so a root with negative \(B\) intervened, a contradiction. Therefore \(B>0\) at both null directions. For small \(a\), \(2a(B+2Aa^2)>0\) at each crossing, proving (1) also for close sextics.

On the central disk the Hessian matrix of \(g\) is everywhere indefinite by shrinking the radius and the neighborhood. There are no closed components entirely in it, since on the enclosed domain a nonconstant function zero on its boundary must have an interior extremum. At most two components meet the circle by transversality and the four crossings. The angular budget gives at most six more. This proves the bound of eight.

## Double linear factor

An invertible real linear substitution and scaling reduce the cubic to \(F_3=x^2y\). Write \(B_0=B(0,1)\). Here
\[
 C=-4x^2,\qquad B=2y(F_5)_{yy}-4x(F_5)_{xy},\qquad B_0=40 F_5(0,1).
\]
In a fixed small rectangle about the origin the function \(g\) is strictly concave in \(x\), with a unique critical abscissa \(x=\xi_g(y)\) in each horizontal slice, by the implicit function theorem and \(G_{xx}(0)=-8\). Put \(m_g(y)=g(\xi_g(y),y)\). The inner disk lies strictly inside this rectangle. Every regular oval entirely in the disk has two distinct extreme heights where \(g_x=0\), hence requires two distinct zeros of \(m_g\), each used by at most one oval. The restriction of \(g\) to each horizontal slice of the rectangle has at most two zeros.

For \(B_0\ne0\), one has \(\xi_G(y)=O(y^3)\) and \(m_G(y)=B_0y^4+O(y^6)\). Thus \(m_g^{(4)}\) retains strict sign. For \(B_0>0\) there is at most **one** oval entirely inside. Between the two extreme heights of any such oval, \(m_g>0\), since each intervening horizontal line meets the oval at two distinct points. Its endpoint zeros are simple by regularity (\(m_g'=g_y\) there). Two such disjoint positive intervals would require at least five roots, since outside them \(m_g\) is again positive at both ends of a slightly larger fixed height range. This contradicts Rolle. The height range is chosen before shrinking the perturbation neighborhood.

For \(B_0>0\), on the small circle \(K(a,e)=-4e_x^2+a^2B(e)+a^4A(e)\) has two simple roots near each of the vertical directions. This follows by strict concavity in local coordinate \(e_x\), positivity at zero and negativity on each side a fixed distance away. Elsewhere it is negative. The two negative intervals contain one lift each of every available root, and (1) follows from \(B_0>0\). Thus six annular, two crossing and one interior oval give at most nine.

For \(B_0<0\), the inner circle is strictly negative and there are at most two central ovals by the fourth derivative bound. Along the vertical ray there is no annular root, so no winding oval. If any available root exists, moving from the vertical direction to such a root along either side of the projective direction circle encounters an unavailable root with \(B<0\) by the same sign argument as above. The two are distinct, so at most six projective roots remain available. Thus at most twelve radial tangencies permit at most six annular ovals. Here \(\Delta(0,1)=B_0^2\ne0\).

Finally if \(B_0=0\), then \(F_5=cxy^4+O(x^2)\) as a polynomial in \(x\), with \(c\ne0\) because \(A(0,1)<0\). We have
\[
 B(x,1)=8cx+O(x^2),\quad A(0,1)=-16c^2,\qquad
 \Delta(x,1)=-192c^2x^2+O(x^3).
\]
The double unavailable root leaves at most six available projective directions counted with multiplicity. The vertical ray has no annular root. Near zero the terms of least weight for weights \((3,1)\) are
\[
 -4x^2+8cxy^3-16c^2y^6=-4(x-cy^3)^2-12c^2y^6 .
\]
Hence \(\xi_G(y)=cy^3+O(y^4)\) and \(m_G(y)=-12c^2y^6+O(y^7)\). This also shows strict negativity near the punctured origin by concavity, so no crossings on the small circle. The sixth derivative bound permits at most three central ovals, and the annular budget permits six. This completes the double-factor case.

**Verification.** These are analytic sign, compactness and multiplicity arguments, without reliance on plotted examples. Repeated roots of the octic were included explicitly. The local statement assumes strict negativity at infinity throughout and does not address singular compact components.
