# Asymptotically maximal compact Hessian curves

[2001-1(a)](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate proof of the leading asymptotic, 2026-12-29 UTC.** Let \(M_d\) denote the maximum number of compact connected components of the affine Hessian zero set of a real polynomial of degree \(d\). Then
\[
                2d^2-O(d^{3/2})\le M_d\le 2d^2+O(d).
\]
The lower bound counts regular ovals. The same leading asymptotic holds for all affine components together. The exact maximum, smaller-order asymptotics and classification of arrangements are unresolved.

This extends the triangular construction of [Bertrand–Brugallé, §§2–3](https://arxiv.org/pdf/0904.4652). The local gluing is the one used in [07-forest](07-forest.md) and [07-twelve](07-twelve.md). The idea of long unimodular bases was developed independently in parallel by reviewers 06 and 07 following the degree-twelve example. This version uses directions nearly parallel to the top boundary. No claim of priority is made.

## Choosing the subdivision

Let \(n=d-2\), \(S=n\Delta\cap\mathbb Z^2\) where \(\Delta\) is the standard triangle, and choose
\[
 m=1+\lceil 5\sqrt d\rceil,\qquad s=(m,1-m),\qquad q=(m+1,-m).
\]
The determinant of \(s,q\) is \(-1\). Write \(a=As+Bq\) uniquely and set \(h(a)=A^2-AB+B^2\). For fixed \(d\) and sufficiently small \(t>0\), take
\[
   f_t=xy\sum_{a=(u,v)\in S} t^{h(a)}x^uy^v .
\]
Use the triangles with vertices
\[
 (a,a+s,a+s+q),\qquad (a,a+q,a+s+q)
\]
for all lattice translates in the full plane. These tile the plane primitively by splitting the lattice parallelograms on the long diagonal. Restrict to triangles with all three vertices in \(S\). Each is a strict lower face: the gap at offset \(Is+Jq\) above the first interpolating plane is
\[
 I^2-IJ+J^2-I=(J-I/2)^2+3I^2/4-I.
\]
Only \(I=0,1\) need checking for nonpositive values and give zeros precisely at the three vertices. Interchange \(I,J\) for the second type. No information about other lower faces near the boundary will be needed.

## All three sides cross

For actual exponent pairs \((i,j)=a+(1,1)\) and \((k,l)=b+(1,1)\), define
\[
 V_a=(i(i-1),j(j-1),ij),\quad
 B_{ab}=(il-jk)^2-il(i+l-1)-jk(j+k-1).
\]
With \(p_a=t^{h(a)}x^uy^v\) in the affine chart, differentiation gives
\[
 2H=\sum_{a,b} B_{ab}p_ap_b=2Q\left(\sum_a p_a V_a\right),
 \qquad Q(X,Y,Z)=XY-Z^2.
\]
The identity holds on the axes by polynomial continuation. The diagonal is \(B_{aa}=-2ij(i+j-1)\).

On every edge under consideration orient \(b-a=(w,\delta-w)\) with \(w\ge m\) and \(\delta=1\) or \(2\). In the latter case \(w=2m+1\), so always \(w-\delta\ge m-1\). Write \(r=k+l\le d\), with \(r\ge4\) since \(k=i+w\). Then
\[
 |il-jk|=w(i+j)-i\delta\ge(w-\delta)(r-\delta)\ge(m-1)r/2.
\]
The two subtracted terms in \(B_{ab}\) sum to at most \(2r^3\), since \(il+jk\le r^2\). Also \(\sqrt{B_{aa}B_{bb}}\le 2r^3\). As \((m-1)^2\ge25d\), we obtain
\[
             B_{ab}>\sqrt{B_{aa}B_{bb}}>0 .
\]
Every triangle matrix is nonsingular of signature \((1,2)\). Indeed scale rows and columns by positive factors to give diagonal \(-1\). With off-diagonal entries \(a',b',c'>1\), its determinant is
\(-1+a'^2+b'^2+c'^2+2a'b'c'>0\). The three rows \(V_a\) are therefore independent.

## The circle and its arcs

Take any such triangle with all exponents \((u,v)\) strictly inside the coordinate half-planes \(u,v>0\). In its projective coordinate plane let \((X,Y,Z)=\sum p_a V_a\), summing over those three vertices. The limiting conic \(Q=0\) is an ordinary circle in the chart \(X+Y=1\), namely
\[
 (X-Y)^2+4Z^2=1 .
\]
All three vertex traces are positive. The projective positive triangle, where the three coordinates have nonnegative representatives, thus lies in that chart with all its vertices outside the disk. Each side line crosses the circle at two points in the open side, because both roots of \(B_{aa}+2B_{ab}R+B_{bb}R^2\) are positive.

The circle has three exterior arcs, one across each side, and three interior arcs, one at each corner. More precisely, on the outer open half-plane of a side the circle gives one arc between that side's two roots. It stays strictly inside the other two half-planes, since the other side lines have all their circle points in the open sides. The remaining arcs connect the two side roots nearest each common vertex. For example, traverse the boundary of the convex intersection of the triangle and disk. Its three chords are oriented as on the triangle boundary, and the circular pieces between them connect the ending and starting endpoints of consecutive sides in that cyclic order.

## Why the arcs occur on actual curves

For clarity, the two local arguments are given here. We only use compact arc pieces in the interiors of the projective coordinate tori and small neighborhoods of cuts at full shared edges. Away from the cuts choose one nonzero coordinate \(p_a\) and divide by it. The other two vertex ratios are torus coordinates by unimodularity, so their inverse gives unique nonzero real \(x,y\) for each fixed \(t\). Each omitted ratio is a Laurent monomial in those coordinates times \(t\) raised to its strictly positive height gap. Thus the normalized determinant converges smoothly to the conic in compact subsets of this chart. The compact arcs cut transversely at their ends persist by the implicit function theorem.

At a shared edge \(a,b\), let \(p,q'\) be the third vertices of the two incident triangles, and put \(R=p_b/p_a, U=p_p/p_a, W=p_{q'}/p_a\). There is an integer \(k\) with
\[
 p+q'-2a=k(b-a),\qquad UW=t^\eta R^k,\qquad
 \eta=h(p)+h(q')-2h(a)-k(h(b)-h(a))>0.
\]
The exponent is the strict gap of \(q'\) over the first plane. Near a cut \(R_0>0,U=W=0\), every other ratio has the form \(t^\lambda R^i U^j\) or \(t^\lambda R^i W^j\), using the incident triangle on its own side, with \(j\ge0\) and \(\lambda>0\). Thus dividing twice the Hessian by \(p_a^2\) gives a smooth expression in independent variables \(R,U,W\), with nonzero derivative in \(R\) at the limiting cut. Solve for \(R=R_t(U,W)>0\). Replacing \(W\) by \(W/R_t^k\) is a local diffeomorphism uniform for small parameters. The remaining equation is the hyperbola with product \(t^\eta\). Its two arcs pair the positive side with the positive side and the negative side with the negative side. Every such point is realized uniquely in the original torus by the vertex ratios. The determinant is regular there by the transversality of the two equations in this chart.

These local descriptions glue without additional identifications. Indeed the map into the projective space of all monomials is injective on the torus. In the limit the compact conic arcs away from the cuts have three nonzero entries, determining their unique triangle. Each cut has two nonzero entries determining its unique edge and root. There are finitely many charts for fixed \(d\), so we can use disjoint small cut neighborhoods and compact remaining arcs trimmed transversely inside them. Smooth convergence gives the same incidence at the trimmed ends. The resulting closed regular curves consist of entire connected components, regardless of any other curves on the unused boundary faces. Each is compact in the affine torus for each fixed sufficiently small \(t\).

## Count

At each full shared edge the two exterior arcs on the incident triangles glue to one circle. Indeed the third vertex coordinate has negative ratio to the base at an exterior end. At an interior end that ratio is positive. On the interior arcs the same-side gluing joins the corners for the same shared vertex: the endpoint nearest that vertex on the common side is the same projective ratio in both triangles. Thus the six corner arcs around each full lattice star also form a circle. Both types use disjoint arcs.

Take as centers the lattice points satisfying
\[
 u,v\ge2m+2,\qquad u+v\le n-2 .
\]
All six neighboring vertices lie in \(S\) with positive coordinates. Count one star circle per center and three more circles for the edges pointing in the directions \(s,q,s+q\). Each such edge has both incident triangles in the star, and no edge is counted twice. For \(n\ge4m+6\) this gives at least
\[
        4\binom{n-4m-4}{2}=2d^2-O(d^{3/2})
\]
regular compact components. Their existence also survives a sufficiently small generic perturbation if desired.

The affine upper bound follows from the [normalization argument](07-affine-bound.md): an irreducible degree-\(k\) real factor has at most \(k(k-1)/2+1\) affine components, also valid for conjugate pairs by Bézout. These bounds add to at most the bound for the total degree by superadditivity for positive integer degrees. Since \(\deg H\le 2d-4\), this proves the matching leading coefficient for all and for compact components. Identically zero or constant determinants cause no exception.

**Checks.** The finite degree-twelve precursor has independent integer and combinatorial checks. Reviewers 09, 10, 12 and the coordinator identified an earlier miscount of coordinate sums. Both basis steps have sum one, so the diagonal has sum two. The edge estimate and the center range above incorporate that correction. The general asymptotic is a candidate proof pending further review.
