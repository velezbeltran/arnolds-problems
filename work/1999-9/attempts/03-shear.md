# [1999-9](../../../catalog/1999/1999-9.json) · Directed cells and the shear derivative

**Candidate proof, 2026-12-29 UTC.** Fix \(n=d+1\ge3\). Choose an ordered primitive positive tuple uniformly in \([M,2M)^n\), with repetitions allowed. Let \(K\) be the least conductor and let \(R\) be the fraction of \(0,\ldots,K-1\) represented by nonnegative integer combinations. I claim that the limiting law of \(R\) exists, is absolutely continuous, and has support containing
\[
\left[\tfrac12-\tfrac{d-1}{2(d+1)^2},\tfrac12\right].
\]
In particular the mass above 0.30 is positive for four generators. This addresses the probability over tuples in the printed question (p. 129), without size bias by the conductor. The unsigned note on p. 616 refers to 1999-8, whose comment establishes the two-generator comparison on pp. 614–615.

**Verification status.** This is an independent derivation. The lead independently suggested the same roof formulation after receiving the shear idea. The new step requiring independent scrutiny is the shear calculation, especially the partition of the bottom face by translated roof pieces. No numerical experiments enter the argument. I have not determined the sharp lower endpoint.

## The limit functional

Use column lattices \(L=A\mathbb Z^d\) with \(\det A>0\). For a coset \(x+L\), minimize the sum of coordinates over its nonnegative representatives. Write \(m(L)\) for the average minimum under Haar probability on the torus and \(h(L)\) for its supremum. Define
\[
P(L)=1-m(L)/h(L).
\]
Scaling the lattice by a positive scalar leaves \(P\) unchanged. The function \(h\) is the covering radius for the nonnegative unit simplex. Both quantities are continuous, including at lattices with ties. In fact, for nearby bases use cosets \(A(t+\mathbb Z^d)\), \(t\in[0,1)^d\). Adding a fixed large lattice vector strictly inside the orthant gives bounded feasible values uniformly, hence only finitely many integer offsets matter. Each coordinate feasibility condition has boundary of measure zero in \(t\), giving continuity of \(m\) by bounded convergence. For \(h\), translate the simplex so zero is interior, which preserves the covering threshold. For basis perturbations \(A'\to A\), the linearly transported translated simplex is squeezed between its dilates by \(1\pm o(1)\). Moreover \(h^d\ge d!\det A\) by covering volume.

Write the tuple as \((a_1,\ldots,a_d,q)\), choosing a largest entry as \(q\). Set
\[
\Lambda=\{z\in\mathbb Z^d:a\cdot z=0\bmod q\},\quad
S=(q\prod a_i)^{1/d},\qquad L=S^{-1}\operatorname{diag}(a)\Lambda.
\]
The quotient has order \(q\) by primitivity. In residue class \(r\) modulo \(q\), let \(b_r\) be the least semigroup element. This is the least cost \(a\cdot z\) of a nonnegative integral vector in the corresponding coset. The omitted integers of residue \(r\) number \((b_r-r)/q\), and the largest omitted integer overall is \(\max b_r-q\). Tile the unscaled torus of \(\Lambda\) by unit cubes based at integral coset representatives. At fractional offset \(u\in[0,1)^d\), the least weighted cost is exactly \(b_r+a\cdot u\), since integral coordinates augmented by \(u\) are nonnegative precisely when they were nonnegative already. Thus
\[
S m= q^{-1}\sum b_r+\tfrac12\sum a_i,\qquad S h=\max b_r+\sum a_i.
\]
With \(\delta=(q+\sum a_i-1)/S\), this gives
\[
R=1-\frac{m-\delta/2}{h-\delta}=P(L)+O_d(M^{-1/d}).
\]
The error is uniform since \(0\le m\le h\), \(h\ge(d!)^{1/d}\) and \(\delta=O_d(M^{-1/d})\).

The only deep input here is J. Marklof and A. Strömbergsson, [Diameters of random circulant graphs](https://arxiv.org/pdf/1103.3152), Theorem 3, equation (2.30), p. 10. Compare §§5.1–5.2 for variable lengths and moments. Apply (2.30) with all edge lengths one, transposing their row convention. On each region with a fixed maximal coordinate, this gives convergence of \(q^{-1/d}\Lambda\) to Haar probability on unimodular lattices. More precisely one has joint convergence with the rescaled tuple to the product law. Indeed apply the theorem also after intersecting the region with any rectangle. Its constant-test case supplies the normalization, so the rectangle tests determine every subsequential joint limit. Tightness follows from marginal convergence and boundedness of the tuple region. Largest-coordinate ties have negligible count by the constant-test case. Now multiply the lattice by the determinant-one matrix \(\operatorname{diag}(a)/(\prod a_i)^{1/d}\), continuous in the rescaled tuple. Haar invariance gives the same lattice law. The continuous mapping theorem yields the asserted limit functional.

## A shear identity

For the next steps discard lattices with a nonzero vector having a zero coordinate or zero coordinate sum. The discarded conditions form countably many proper hyperplanes in the space of bases. Write \(s(x)=\sum x_i\). A fundamental domain of minimizing representatives is
\[
D=\{x\ge0:\ x\not\ge v\text{ for every }v\in L\text{ with }s(v)>0\}.
\]
The inequalities are coordinatewise. A positive-sum vector dominated by \(x\) is precisely a possible improvement, and distinct minimizers would differ by a zero-sum vector. In particular \(D\) is a lower ideal, \(|D|=\det A\), \(h=\sup_D s\) and \(m=\sum m_j\) for its centroid coordinates \(m_j\).

Locally the cell is cut out by a fixed finite list of integer labels. Indeed take a cube strictly larger than the uniform bound on the minimum cost above. Any relevant \(v=Ak\) dominated by a point of that cube has all positive coordinates bounded above, and its negative coordinates bounded in absolute value by the sum of its positive coordinates. The inverse matrices are locally bounded. This gives a finite list of possible \(k\). After shrinking the basis neighborhood, the signs of their sums and the ordering of the entries in each row of the list, including zero, stay fixed. One can choose the artificial cube walls away from all relevant coordinates. The cell therefore consists of a fixed pattern of half-open boxes. Its moments are polynomial before normalization by volume, and \(h\) is a maximum of finitely many linear forms, the sums at upper corners. Distinct such forms coincide only on hyperplanes, so away from these walls there is one maximizing corner \(p\), with \(p_j\) a fixed linear function of row \(j\) alone.

Fix \(i\ne j\). Project away coordinate \(i\), using \(u\) for the remaining vector with its original indices. The projection \(U\) of \(D\) is its bottom footprint. Outside a null set of boundaries, the column over \(u\) is \([0,v_i)\), where \(v\) has positive sum, \(v_i>0\), and \(v_{-i}\le u\). The minimizing positive height is unique. Write \(A_v\) for the base piece where that label is active, and \(x=(v_i,u)\) for the roof point, with the coordinate inserted in position \(i\).

The translates \(A_v-v_{-i}\) partition \(U\) up to null sets. Indeed \(y=x-v\) lies on the nonnegative bottom hyperplane. If \(y\ge w\) for a positive-sum lattice vector then \(w_i<0\) by genericity. Hence \(x-\epsilon e_i\ge v+w\) for small positive \(\epsilon\), contradicting membership in \(D\). Two roof points producing the same bottom point have difference in the lattice. Moving both down by the same small positive amount would give two minimizing representatives of the same coset, which is impossible. The translated pieces are thus disjoint subsets of \(U\) and their volumes sum to \(|U|\).

Shear by replacing row \(i\) with row \(i+t\,j\), meaning add \(t\) times row \(j\) to row \(i\). For small \(t\), all pieces \(A_v\) remain fixed, because their defining nonvertical coordinates do not move and the order of heights and signs stays fixed. The height on each piece becomes \(v_i+t v_j\). Volume is unchanged by this shear. Consequently
\[
\frac{d m_j}{dt}\bigg|_0
=\frac{1}{|D|}\sum_v\int_{A_v}u_j v_j\,du
=\frac{1}{2|D|}\sum_v |A_v|v_j^2>0.
\]
The second equality integrates \(u_j^2-(u_j-v_j)^2\) over the partition and uses the translated partition. Strictness follows from positive footprint measure and the coordinate genericity of every active vector.

## Absolute continuity and support

On each of the open pieces above, \(P\) is rational in the matrix entries with nonvanishing denominator. If \(m/h\) were constant \(c\) on an open subset, independently rescaling the rows by positive factors near one would preserve the active labels and maximize at the correspondingly rescaled corner. Under this change \(D\) is rescaled coordinatewise. Comparing coefficients gives \(m_j=c p_j\) for every \(j\) throughout that open subset. The shear above preserves \(p_j\) and strictly increases \(m_j\), a contradiction.

For clarity one may work on the full positive-determinant matrix cone. Local absolute continuity there implies absolute continuity for the lattice law. Indeed the decomposition into positive scale and determinant-one matrix is a smooth product parametrization, Haar measure on the determinant-one group has smooth positive local density, and quotient by integer basis changes is locally a diffeomorphism. The function is independent of scale and basis choice. Locally at least one partial derivative of its rational formula has a numerator polynomial not identically zero. Its zero set is Lebesgue null, by induction and Fubini. Wherever the derivative is nonzero, use the function itself as a local coordinate by the inverse function theorem. Preimages of Lebesgue-null subsets of the line have measure zero there by Fubini. A countable cover and the null exceptional hyperplanes finish the absolute continuity argument. The finite-list descriptions remain valid throughout small open neighborhoods, even for accidental ties of labels outside the relevant list.

Finally \(P(\mathbb Z^d)=1/2\) by the unit cube. For the kernel of \(z\mapsto\sum_{j=1}^d jz_j\bmod(d+1)\), the discrete least costs for unit-length steps are zero once and one in each nonzero residue. Integrating over residue cubes gives \(m=d/2+d/(d+1)\) and \(h=d+1\). Normalizing covolume leaves their ratio unchanged. The positive-determinant matrix cone is path connected, so every intermediate value occurs. By continuity and full Haar support, every open interval meeting this range has positive probability. For \(d=3\) the endpoints are \(7/16\) and \(1/2\). Absolute continuity allows convergence of the original probabilities at every fixed threshold.
