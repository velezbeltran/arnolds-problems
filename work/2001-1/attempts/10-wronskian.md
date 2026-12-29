# 2001-1 · An independent degree-eighteen test for large real sextics

**29 December 2026 · candidate necessary condition.** This targets ten or eleven projective components of a real quintic Hessian, hence also thirteen or fourteen total affine components. The test also applies to symmetric two-by-two matrices of ternary cubics. It controls a different polynomial from the [directional discriminant](10-fibration.md). I have not established whether a quintic can satisfy all the tests at once in the large cases.

## Statement

For the directional ternary cubic \(G_v=v^t Mv\) use the classical ternary cubic invariants
\[
 A(v)=c_4(G_v),\quad B(v)=c_6(G_v),\qquad
 W= A_s B_t-A_t B_s,\quad v=(s,t).
\]
Their binary degrees are 8, 12 and 18. We use the normalization of [Fisher, *The invariants of a genus one curve*, Theorem 4.4, p. 9, and §7.2 on ternary cubics, p. 27](https://arxiv.org/pdf/math/0610318#page=9). The identity on p. 27 for the Hessian of a pencil gives a way to compute both invariants.

If the projective determinant has \(m\ge6\) regular ovals, then either \(W=0\) identically or it has at least \(2m-4\) real projective roots with multiplicity. In particular for eleven the entire form must split over the reals. For ten at most one conjugate pair is permitted. As in [06-singular](06-singular.md) these same conclusions hold with \(m\) counting arbitrary projective components for a geometrically irreducible sextic. The form may be tested before any perturbation.

## Directional intervals

Perturb the matrix generically so the discriminant \(D=A^3-B^2\) has only simple roots, the three entries have no common zero and the projective determinant is smooth. These perturbations preserve regular ovals. In the irreducible singular case use the cubic interpolation and compactness proof in 06-singular to get at least as many regular ovals as original components. In what follows let \(m=a+b\) be the resulting number, with \(a\) outer ovals and \(b\) inner ovals. There is no deeper nesting by Bézout. Fisher's theorem identifies \(D\) up to a constant with the ternary cubic discriminant. Indeed both vanish precisely on singular cubics and have degree twelve in the cubic coefficients, with the classical discriminant reduced. Equivalently use irreducibility of the singular-cubic hypersurface (the incidence of a marked singular point is a vector bundle over the plane) and the simple-root witness in 10-fibration.

Over a regular real direction the cubic has one real circle if \(D<0\), two if \(D>0\). It has a real point by odd degree and is therefore real-isomorphic to its Jacobian, given by Fisher as
\[
 y^2=x^3-27A x-54B.
\]
At any real root of \(D\) one has \(A>0\), \(B\ne0\). The sign of \(B\) is constant within each of the two types of real node, saddle or extremum. To see this without any sign convention, a simple discriminant root gives an irreducible cubic with a unique ordinary node by 10-fibration (a reducible line and conic would have two intersections or a nonordinary singularity). Put the node at \([0:0:1]\) so the cubic is \(zQ_2(x,y)+Q_3(x,y)\). Use the two linear factors of \(Q_2\) as coordinates, real or conjugate, and shear \(z\) to remove the mixed cubic terms. The remaining two pure coefficients are nonzero by irreducibility. Independent real or conjugate cube-root rescalings and a real rescaling of \(z\) give just one normal form for each type. Real linear changes and scalar multiples preserve the sign of \(c_6\) by its even weight and degree.

Call the intervals of \(D>0\) double intervals. There are at least \(m-1\) by the Euler bound of 10-fibration. Of these at least \(m-1\) have **the same node type at their two endpoints**, as follows.

* Each of the \(b\) inner spheres of the incidence surface has one interval with two extrema. Indeed a regular fiber on the sphere has at most one circle since the exterior must supply a pseudoline. A Morse saddle on a sphere changes one circle to two or conversely, impossible. There are then just two extrema. The image cannot wrap around the direction circle since there are directions with just one real circle, and a real lift on the sphere exists. The interval between the extrema has two real circles throughout and no other critical value.
* Let \(e\) count extrema on the exterior surface. Its Euler characteristic \(2(1-a)\) gives \(2(a-1)+e\) saddles. All remaining double intervals have endpoints on this surface. At most \(e\) of them can have different endpoint types. Their number in total is \(a-1+e\), leaving at least \(a-1\) with matching endpoints.

## A section through five ovals

Thus among the double intervals at least \(m-1\) have equal signs of \(B\) at the two endpoints. List all such intervals in cyclic order and label by that common sign. There are at most two cyclic sign switches in the list.

The idea is related to the maximal-chain restriction for trigonal M-curves in [Degtyarev, Itenberg and Kharlamov, Corollary 6.5.2, p. 54](https://arxiv.org/pdf/math/0610063#page=54). Here the following elementary argument also works below maximality. On a double interval, consider the three real roots in ascending order of
\[
 P(x,v)=x^3-27A(v)x-54B(v).
\]
At either end, exactly two coalesce. The double root has sign opposite to \(B\), by writing the endpoint cubic as \((x-r)^2(x+2r)\). Hence for a labeled interval it is the same adjacent pair at both ends. These two graphs enclose an open disk over the interval. All comparisons use a unit representative of the direction, unambiguous since the weights are even.

If there were at least four switches, choose five labeled intervals retaining at least four switches (one from each of four successive runs, then any fifth). Pick a point inside each of the five disks. A real binary quartic \(S\) interpolates those five heights at the distinct directions. Now \(P(S(v),v)\) has degree twelve. It cannot vanish identically since the five points are strictly between adjacent roots. In each disk the section has to enter and leave, costing at least two roots. Between consecutive selected points of opposite labels there is also a parity requirement. At points between the two lower roots the polynomial is positive, between the upper two it is negative. Thus each such arc with opposite labels must contain an odd number of roots with multiplicities. It already contains at least two from leaving one disk and entering the next, in disjoint closed intervals. Consequently it contains at least three. The total would be at least fourteen, impossible.

## The Wronskian

Write \(2k\) for the number of real roots of \(D\). The cyclic sequence of signs of \(B\) at these roots changes at most \(2+2(k-m+1)\) times. Indeed the labeled intervals contribute at most two switches and each omitted pair has opposite signs, so inserting it costs at most two more. At each real root, the sign of the angular derivative of \(D\) alternates, and
\[
 D'=-(B/A)(2AB'-3A'B),\qquad W=4(2AB'-3A'B)
\]
on the unit circle at those roots, by homogeneity. Thus \(W\) changes sign on every gap with matching signs of \(B\). There are at least \(2k-2-2(k-m+1)=2m-4\) such gaps. The bound passes to the coefficient limit by continuity of roots provided \(W\) is nonzero.

For eleven ovals with generic matrix this proof forces equality throughout the sign-switch count and all eighteen Wronskian roots are simple. In particular each of the ten labeled intervals has exactly one such root. This gives location constraints as well as a count.

## Exact check

Run `python3 work/2001-1/experiments/10-wronskian.py` from the repository root, optionally followed by 18 integer coefficients in the [directional script](../experiments/10-directions.py) order. The program uses the pencil identity in Fisher §7.2 at coefficients ±1. It verifies the discriminant against the separate resultant calculation by interpolation at 25 integers before counting Wronskian roots via Sturm chains. Without arguments it reports 14, 16, 16 distinct roots, respectively, all simple. The first example has twenty real directional discriminant roots, showing that the unsigned root count alone need not enforce the Wronskian count. None of these examples attains either target.
