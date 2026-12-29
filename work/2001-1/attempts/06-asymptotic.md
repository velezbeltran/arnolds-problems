# [2001-1](../../../catalog/2001/2001-1.json) · An asymptotic construction by sign separation

**29 December 2026 · candidate proof for the leading asymptotic.** The target here is the maximal number \(K_d\) of compact connected components of the affine real Hessian determinant of a polynomial graph of degree \(d\), as asked on printed p. 138. The proposed estimate is
\[
  2d^2-O(d^{3/2})\le K_d\le 2d^2+O(d).
\]
The lower estimate holds for regular ovals. The upper estimate permits arbitrary singularities. The first unresolved step beyond the leading asymptotic is controlling the deficit from the Harnack bound, including whether a tenth regular oval occurs for \(d=5\). Nothing here treats nonpolynomial graphs.

The triangular idea has its antecedent in [Bertrand and Brugallé, Theorem 1.1 and §§2–3](https://arxiv.org/pdf/0904.4652). This construction was developed in parallel with the crossing-triangle work of reviewer 07. After discussing long unimodular bases and the degree-twelve cycle, both approaches used an almost anti-diagonal basis. The basis below is reviewer 07's especially simple choice. This proof only needs signs on compact sets. It does not require a gluing theorem, nonsingular truncations, or any statement about the unexamined regions.

## Coefficients and local inequalities

Take \(m=\lceil10\sqrt d\rceil+2\),
\[
 s=(m,1-m),\qquad w=(m+1,-m),\qquad
 E=\{s,w,s+w\}.
\]
Their basis determinant is \(-1\). For \(a=ks+lw\in\mathbb Z^2\) put \(h(a)=k^2-kl+l^2\). Let \(S=\{a=(u,v)\in\mathbb Z_{\ge0}^2:u+v\le d-2\}\). For \(\lambda>1\) set
\[
 p_a=\lambda^{-h(a)}x^u y^v,\qquad f_\lambda=xy\sum_{a\in S}p_a.
\]
For each fixed large \(d\) we first take \(\lambda\) sufficiently large depending on \(d\). At the end we allow an arbitrarily small perturbation of the potential.

Direct differentiation gives \(2H=p^TDp\), where \(H=\det D^2 f_\lambda\). For the actual exponents \((i,j)=a+(1,1)\), \((k,l)=b+(1,1)\), one has
\[
 D_{ab}=(il-jk)^2-il(i+l-1)-jk(j+k-1),\qquad
 D_{aa}=-2ij(i+j-1)<0.
\]
Whenever \(b-a\in E\), write \(r=i+j\). Then \(k+l\le r+2\), and \(|il-jk|\ge(m-1)r\) by substitution in each of the three cases. The two subtracted terms together are at most \(2(r+2)^3\), and each absolute diagonal value is at most \(2(r+2)^3\). Since \(r\ge2\) and \(d\ge r\),
\[
 (m-1)^2r^2\ge100dr^2>4(r+2)^3.
\]
Consequently \(D_{ab}>\max(|D_{aa}|,|D_{bb}|)\). This applies also with the edge reversed.

## Dominance regions

In each open sign quadrant use coordinates \(Z=(\log_\lambda |x|,\log_\lambda |y|)\), so \(\log_\lambda |p_a|=a\cdot Z-h(a)\). Consider centers \(a=(u,v)\) with
\[
 u,v\ge2m+2,\qquad u+v\le d-4.
\]
All six neighbors \(a\pm e,\ e\in E\) lie in \(S\). Translate the dual coordinates by the gradient of the quadratic height at \(a\), writing \(U=s\cdot(Z-\nabla h(a))\), \(V=w\cdot(Z-\nabla h(a))\). For the offset \(ks+lw\) the excess log magnitude above \(a\) is
\[
 kU+lV-(k^2-kl+l^2).
\]
Thus the closed dominance region for \(a\) is exactly the hexagon
\[
 |U|\le1,\quad |V|\le1,\quad |U+V|\le1.
\]
Indeed the six neighbor comparisons give these inequalities. At the vertex \((1,0)\) the gap is \((l-k/2)^2+3k^2/4-k\), nonnegative on the lattice, with equality only at \((0,0),(1,0),(1,1)\) in offset coordinates. At the vertex \((1,-1)\) the gap is \(k^2-kl+l^2-k+l\). Setting \(b=-l\) gives \(k^2+kb+b^2-k-b\), nonnegative with equality only at \((0,0),(1,0),(0,1)\) in \((k,b)\). This follows by fixing the integer sum \(k+b\) and using \(k^2+kb+b^2\ge3(k+b)^2/4\), then inspecting sums zero and one. Swapping and simultaneous negation give the other vertices. Affinity proves the assertions on the entire hexagon. In particular relative interiors of sides have exactly two maximizers, and at a vertex precisely three maximize, with each pairwise difference in \(\pm E\).

In the positive quadrant divide \(2H\) by \(p_a^2\). At the center \(U=V=0\) its limit is negative. On the boundary at least two maximal terms are equal to \(p_a\). Along any sequence of boundary points with \(\lambda\to\infty\), pass to a convergent subsequence, fixing a tied neighbor. In the limit only the maximizers at the limiting point can have nonzero ratios. Two ratios are one and a possible third belongs to \([0,1]\). The two tied entries give a strictly positive quadratic value by the edge estimate. A third ratio \(z\in[0,1]\) contributes at least \(2zD_{ac}+z^2 D_{cc}\ge0\), with \(c\) its label, since its other cross term is nonnegative. Thus the entire boundary is strictly positive for large \(\lambda\). The interiors of different dominance regions are disjoint.

## Three more regions per center

For each \(e\in E\) take \(b=a+e\). The side shared by \(a,b\) has two endpoints, with third maximizing labels \(c,d'\) as follows.
\[
\begin{array}{c|cc}
 e & c-a & d'-a\\ \hline
 s&s+w&-w\\
 w&s+w&-s\\
 s+w&s&w
\end{array}
\]
In particular \(c+d'=a+b\) and \(h(c)+h(d')=h(a)+h(b)+1\). The signs of the monomials are characters of the exponent lattice. Since \(s,w\) form a basis modulo two, the three offsets in \(E\) are the three nonzero parity vectors. There is exactly one quadrant other than the positive quadrant in which \(p_b/p_a>0\). In that quadrant the two other offsets have negative sign, so both \(p_c/p_a\) and \(p_{d'}/p_a\) are negative. Distinct choices of \(e\) give distinct quadrants.

Put \(R=|p_b/p_a|,\ T=|p_c/p_a|,\ W=|p_{d'}/p_a|\), so \(TW=\lambda^{-1}R\). Choose constants \(J>1\) and \(K>1\) independent of \(\lambda\) as specified below. Use the region
\[
 J^{-1}\le R\le J,\qquad T\le K,\quad W\le K.
\]
Since \(b-a,c-a\) are independent, \((\log_\lambda R,\log_\lambda T)\) are affine coordinates. The inequalities cut out a compact quadrilateral for large \(\lambda\), with limiting segment \(\log_\lambda R=0,\ -1\le\log_\lambda T\le0\). This is exactly the dual side just described. Every omitted label has uniformly negative excess log magnitude along that segment, hence on the quadrilateral for all sufficiently large \(\lambda\). Thus its ratio tends uniformly to zero. For a fixed quadrant, distinct selected segments cannot intersect. At a common point there would be two different pairs of maximizers with the same offset \(e\), impossible in a triangle of maximizers with three distinct edge parities. Finiteness therefore gives disjoint quadrilaterals in that quadrant for large \(\lambda\).

On this region the normalized determinant is
\[
 \frac{2H}{p_a^2}
 =Q(R)+D_{cc}T^2+D_{d'd'}W^2
 -2T(D_{ac}+RD_{bc})-2W(D_{ad'}+RD_{bd'})+o(1),
\]
uniformly, where \(Q(R)=D_{aa}+2D_{ab}R+D_{bb}R^2\). The remaining cross term is \(2D_{cd'}TW=O(\lambda^{-1})\). Both subtracted terms have positive coefficients by the edge estimate. Choose \(J\) so \(Q(1/J),Q(J)<0\), possible by the negative diagonal. Then choose \(K\) so either \(D_{cc}K^2\) or \(D_{d'd'}K^2\), taken separately, dominates the maximum of \(Q\) on the interval in magnitude. All four sides now have strictly negative determinant. At the interior point \(R=1,\ T=W=\lambda^{-1/2}\), the limit is \(Q(1)>0\).

## From signs to the asymptotic

For fixed degree there are only finitely many tests. After taking \(\lambda\) sufficiently large they remain true under small coefficient perturbations of \(f_\lambda\). We may require regularity of the entire affine determinant zero set. At a fixed affine point a zero Hessian matrix imposes three independent equations. At a rank-one singularity with kernel direction \(v\), the conditions \(D^2 f\,v=0\) and \(\nabla D_v^2 f=0\) impose four independent linear equations on the quadratic and cubic Taylor coefficients. The point and direction vary in only three dimensions. Locally solving these equations and covering the resulting smooth parameterizations by countably many bounded charts shows their projections to coefficient space have measure zero. The rank-zero case uses just the two point dimensions. This proves density of the required perturbations.

Each compact test region now contains a regular zero by the opposite signs, and its connected component remains inside since the boundary is zero-free. It is a compact smooth one-manifold and thus an oval. The regions are disjoint in their interiors. Each selected center supplies four ovals, one in each quadrant. For \(d-4m-8\ge0\) this gives
\[
 K_d\ \ge\ 4\binom{d-4m-6}{2}=2d^2-O(d^{3/2}).
\]

For the upper bound a nonconstant determinant has degree at most \(2d-4\). The real projective component bound for a geometrically irreducible degree \(r\) factor is \((r-1)(r-2)/2+1\) by the normalization argument in [07-affine-bound](07-affine-bound.md). A compact affine component remains a component in the projective curve, because the finitely many affine components are closed and its compactness permits a separating neighborhood away from infinity. A conjugate pair contributes at most \(r^2/4\) isolated real points. Add the bounds over distinct real irreducible factors to obtain at most \((2d-4)^2/2+O(d)\). A zero or constant determinant contributes at most one component. Even the total affine count has the same leading asymptotic, since removing the points at infinity in the normalization adds at most a linear number of components.
