# [2001-1](../../../catalog/2001/2001-1.json) · Matching sections at ten nodes · 2026-12-29

**Candidate obstruction.** No complex projective transformation of the Robinson sextic, even up to nonzero scalar, is the homogenized Hessian determinant of an affine quintic. The last section extends this exclusion to a full coefficient neighborhood, allowing smooth nearby sextics too. The test uses the obligatory integrability of a Hessian, beyond a symmetric determinantal representation. The remaining gap is excluding other ten-node configurations passing the test. It does not control arbitrary regular ovals.

The relevance of ten isolated points follows from the [normalization bound](07-affine-bound.md). A sextic with ten isolated real points must be geometrically irreducible. Its arithmetic genus ten is exhausted by those ten singularities, so it is rational over the complex numbers, with no further singularities. Each isolated point has conjugate branches and delta invariant one, hence is an ordinary node. A point of multiplicity at least three costs at least three, while a real double point with just one complex branch has real smooth points nearby, by its real normalization parameter. Two tangent branches cost at least two. These are the same multiplicity and branch estimates as in [06-singular](06-singular.md).

## General matching test over the complex numbers

Let \(F\) define an irreducible sextic with ten ordinary nodes \(S_i\) and take nonzero vector representatives. Cubics evaluate isomorphically at these ten points since one through them all would spend at least twenty intersections against eighteen by Bézout. Let \(P\) be a base-free degree-six parametrization by the normalization \(\mathbb P^1\). Choose the parameter infinity away from the twenty preimages, and write
\[
 P(u_i)=h_i S_i,\qquad P(v_i)=l_i S_i .
\]
We identify binary forms with their dehomogenizations in this parameter.

Suppose \(M=\left(\begin{smallmatrix}A&B\\B&C\end{smallmatrix}\right)\) is a symmetric matrix of ternary cubics with \(\det M\) a nonzero multiple of \(F\). Its rank-zero set is a subset \(K\) of the nodes. At a rank-zero site the differential of the triple of entries has rank two, since the quadratic part of the determinant is nonsingular. Thus there is exactly one common order of vanishing along either normalization branch. No other common zero occurs. Write
\[
 k=|K|,\quad m=10-k,\quad
 g(t)=\prod_{i\in K}(t-u_i)(t-v_i).
\]
Factoring the binary forms in the unique factorization domain gives
\[
 M(P(t))=g(t)
 \begin{pmatrix}U^2&UV\\UV&V^2\end{pmatrix}
\]
for independent binary forms \(U,V\) of degree \(m-1\). Indeed the remaining coprime diagonal forms multiply to a square, and constants can be absorbed over the complex numbers. Dependence would give identically proportional cubic entries by injectivity of pullback and then identically zero determinant. Hence \(m\ge2\).

For each \(i\notin K\), choose one of the two signs of
\[
 d_i^2=(l_i/h_i)^3 g(u_i)/g(v_i).
\]
Both sections belong, for the **same** signs, to the linear space
\[
 W=\{s:\deg s\le m-1,\quad s(v_i)=d_i s(u_i)\ (i\notin K)\}.
\]
The matrix at the node has rank one, so its square-root vector is determined up to a common sign. For \(m=2\) even one such equation is nonzero, leaving dimension at most one. Thus \(0\le k\le7\) suffices.

**Exact dimension two is necessary.** For any \(s,t\in W\), the product \(gst\) descends to a unique ternary cubic. Interpolate its values \(g(u_i)s(u_i)t(u_i)/h_i^3\) at the ten sites. The pullback agrees at all twenty preimages by the matching signs, so agrees identically by degree eighteen. If three independent sections existed, including \(U,V\), form the three-by-three symmetric matrix \(N\) of their pairwise product cubics. On the sextic it has rank at most one. Consequently \(\operatorname{adj}N=F D\) with a constant matrix \(D\ne0\), since one minor is \(\det M\). From \((\det N)^2=F^3\det D\) and irreducibility, \(\det N=0\). Now \(ND=0\) gives a constant nonzero kernel vector, impossible after pulling back the outer product of three independent sections.

**Integrability.** For a basis of a two-dimensional space \(W\), interpolate its three product cubics \(A,B,C\). A necessary test for an affine Hessian in any projective coordinates is the existence of independent constant vectors \(a,b\in\mathbb C^3\) solving
\[
 \partial_a A+\partial_b B=0,\qquad
 \partial_a B+\partial_b C=0.
\]
Indeed for a Hessian use the second coordinate vector and the negative first. The identities homogenize and a linear coordinate change transforms these vectors. A different basis replaces \(M\) by \(S^t M S\) for a constant invertible matrix \(S\). The column of two directional derivatives is then transformed by \(S^{-1}\), so the rank of this system is unchanged. It suffices here to show full rank of its twelve-by-six coefficient matrix.

## Parity and reduction

Write \(\psi(t)=\prod_{i\notin K}(t-u_i)(t-v_i)\). Then
\[
 d_i^2=-\psi'(v_i)/\psi'(u_i).
\]
Indeed the fundamental cubic equal to one at \(S_i\) and zero at the other nine nodes pulls back to a nonzero multiple of \(g\psi/((t-u_i)(t-v_i))\) by the eighteen prescribed roots. Take the ratio of its values at \(v_i,u_i\).

Let \(B_0\) carry the \(m\) values of a degree at most \(m-1\) polynomial on the \(u_i\) to its values on the \(v_i\) for \(i\notin K\). Then \(W\) identifies with the fixed space of \(T=\operatorname{diag}(d_i)^{-1}B_0\). This matrix is orthogonal for the nonsingular diagonal form with weights \(1/\psi'(u_i)\). Indeed for every such polynomial \(s\),
\[
 \sum_{\psi(w)=0} s(w)^2/\psi'(w)=0
\]
by taking the highest coefficient of degree \(2m-1\) in the Lagrange interpolation formula. Substitution of the signs proves the assertion.

For any orthogonal \(T\) in characteristic different from two,
\[
 \det T=(-1)^{m-\dim W}.
\]
Here is an elementary proof allowing a nondiagonalizable matrix. On \(E=\operatorname{im}(1-T)\) define \(b((1-T)x,y)=\langle x,y\rangle\) for \(y\in E\). This is well-defined and nondegenerate since \(E^\perp=\ker(1-T)\). For \(u=(1-T)x,v=(1-T)y\), orthogonality gives \(b(v,u)=-b(u,T^{-1}v)\). Thus the transpose matrix equals the negative of the matrix times \(T^{-1}|_E\). Comparing determinants gives \(\det(T|_E)=(-1)^{\dim E}\), and \(T\) acts trivially modulo \(E\).

Consequently when reducing algebraic data at an odd prime with all preimages finite and distinct, scales nonzero, cubic evaluation invertible and signs nonzero, the matching nullity can only increase by an **even** number. Minors give the nondecrease, and the orthogonal determinant, a sign, cannot change in reduction. If the reduced nullity is two and the original nullity is two, a nonvanishing maximal pivot minor gives a basis lifting a basis modulo the prime by solving for pivot variables. The derivative test for this basis also reduces correctly, by invertibility of cubic evaluation. Thus full derivative rank in reduction contradicts a Hessian in characteristic zero. Nullity three in reduction is excluded by parity, together with exact dimension two above.

## The Robinson case

Use the sextic of [Kunert and Scheiderer, §5.4, p. 15](https://staff.math.su.se/shapiro/ProblemSolving/KunertScheiderer.pdf#page=15),
\[
 R(X,Y,Z)=2\sum X^6-(\sum X^2)(\sum X^4)+3X^2Y^2Z^2.
\]
Its ten nodes are \((1,\pm1,\pm1)\) and permutations of \((0,1,\pm1)\) up to scale. The quadratic terms at \((1+s,1+t,1)\) and \((1,1+s,t)\) are \(4(s^2-st+t^2)\) and \(8s^2+t^2\), respectively. Cubic evaluation is invertible directly. Split into sign characters. The \(XYZ\) term must vanish and in \(X(aX^2+bY^2+cZ^2)\) one obtains \(a+b=a+c=a+b+c=0\), cyclically.

On \(a^2+b^2+c^2=0\) use
\[
 (a,b,c)=(1-t^2,i(1+t^2),2t),\qquad
 P=(a(b^2-c^2),b(c^2-a^2),c(a^2-b^2)).
\]
This solves \(R(P)=0\) by substituting \(c^2=-a^2-b^2\) and expanding. The map has no base point. Three nonzero entries of the conic vector would have to have equal squares and if one entry vanishes the other two give nonzero image coordinates. At each listed node \(S\) the preimages are exactly the two roots of
\[
 (a,b,c)\cdot S=0.
\]
Necessity follows by orthogonality to \(P\). For \((1,1,1)\) the two conic points are proportional to \((1,\zeta,\zeta^2)\) for the primitive cube roots. For \((1,1,0)\) they satisfy \(b=-a, c^2=-2a^2\). Substitution gives the images, and sign changes and permutations suffice. None is at parameter infinity. Thus the image contains the ten points and cannot have degree at most three. Its degree times the covering degree is six by pulling back a generic line. Hence the parametrization is birational and \(R\) is irreducible. There are no further singularities by genus.

Run with assertions enabled:

```sh
python3 work/2001-1/experiments/08-robinson.py
```

[The script](../experiments/08-robinson.py) takes \(i=46\) modulo 73. All the quadratic preimage equations split with distinct finite roots, with no coincidences between different pairs. The program checks these facts, the scales in \(P\), cubic evaluation invertibility, and the sign-square identity. All signs split in this field as well. To justify specialization formally, start in the Gaussian integers localized at \((73,i-46)\). The quadratic equations for preimages can be made monic since their leading coefficients are units. Adjoin the roots in a number field and choose a prime above the initial prime. The distinct reductions force every required difference and scale to be a unit there. Adjoin the square roots and extend the prime again. The sign choices reduce to those enumerated, independently of ordering in each pair, since reversing a pair just inverts its matching scalar. Existence of an extending prime here follows already for a finite integral algebra over a local domain. The maximal ideal cannot generate the unit ideal in the extension, since expressing a finite generating list as a matrix of maximal-ideal combinations of itself gives an annihilator determinant congruent to one. Thus one may take a maximal ideal containing the extended ideal. No arithmetic assumption on hypothetical Hessian coefficients is needed, since the matching and derivative ranks are computed from these algebraic data alone.

Counts by number of rank-zero sites and matching nullity are

| \(k\) | 0 | 1 | 2 | 3 |
|---:|---:|---:|---:|---:|
|0|512|512|0|0|
|1|2308|2548|252|12|
|2|5760|5760|0|0|
|3|7090|7670|590|10|
|4|6720|6720|0|0|
|5|3756|4032|276|0|
|6|1680|1680|0|0|
|7|470|480|10|0|

There are 58,848 systems, no nullity above three and all 1,128 nullity-two spaces have derivative rank six. This proves the claimed exclusion subject to the exact finite checks.

## Persistence on the ten-node stratum

The matching obstruction is open in the parametrized family with ten ordinary nodes and no other singularities. Each pair of preimages varies locally continuously, since the two branch velocities are independent. Choose representatives and square roots locally. The determinant sign of the orthogonal map is constant, so odd nullity remains odd and is impossible for a determinantal representation. Nullity zero persists. At a nullity-two space a fixed nonzero minor of size \(m-2\) persists. A nearby candidate requiring nullity two would give a basis by that same pivot choice. The derivative rank remains six by continuity. The finitely many choices give a common neighborhood.

Here this also gives a neighborhood in the space of sextics relative to the ten-node stratum. To see this, near \(R\) use separate affine charts at the ten ordinary nodes. The critical points persist and their values have independent differentials on the space of sextics, by evaluation using the squares of the fundamental cubics. Outside small neighborhoods no singularity appears by compactness of the complex projective plane. The ten-node stratum is therefore locally smooth of dimension \(27-10=17\) projectively.

The map from triples of degree-six binary forms near \(P\) to their implicit sextics is locally analytic. The substitution matrix on degree-six ternary forms has kernel of dimension one at \(P\) and retains rank at least 27. Nearby base-free triples always parametrize a curve of degree at most six, so the kernel is still one-dimensional and the image has degree six. Its ten transverse branch crossings persist by the implicit function theorem. To compute the derivative, a variation inducing zero projective variation of the implicit equation must be tangent to the curve at each smooth image point. Since the original parametrization is immersive even at both preimages of every node, this means its variation as a projective map comes from a holomorphic vector field on \(\mathbb P^1\). Such a field is polynomial of degree at most two in the affine coordinate by regularity at infinity. A variation inducing zero projective motion of the map is a constant multiple of the triple by absence of base points. Hence the derivative kernel has dimension at most four and its rank is at least \(21-4=17\). The submersion theorem now gives the relative neighborhood as claimed.

## Stronger obstruction in the full sextic space

**Candidate strengthening.** The exclusion holds throughout a complex projective coefficient neighborhood of the Robinson sextic, even without imposing the ten-node condition on nearby sextics. More generally, let \(F\) be geometrically irreducible with no singularities worse than ordinary nodes. If it is a projective coefficient limit of projectively transformed quintic Hessians, then it admits a symmetric cubic determinantal representation with derivative matrix of rank less than six. The two direction vectors need only be not both zero in this necessary condition. This distinction allows varying affine charts and unbounded changes of coordinates.

To prove it, write a cubic triple as a \(3\times10\) coefficient matrix \(D\) on the ten cubic monomials \(z\). With \(J\) the nonsingular symmetric matrix of \(AC-B^2\), the corresponding Gram matrix is \(G=D^t J D\). The sextic is \(z^tGz\). Take a sequence as in the assertion and normalize its complex symmetric Gram matrices to norm one by scalar multiplication, passing to a convergent subsequence. The limit represents either a nonzero multiple of \(F\) or the zero polynomial. In either case the limiting Gram matrix has rank exactly three. Indeed its rank is at most three and a nonzero quadratic form of rank at most two factors into two nonzero linear forms over the complex numbers. Substitution of the ten independent monomials would then give a nonzero reducible polynomial.

Locally lift the Gram matrices continuously to rank-three triples. For example choose a nonsingular three-column principal block. It exists by factoring the rank-three symmetric matrix by congruence and taking independent columns. Lift this block through \(B\mapsto B^t J B\) at an invertible matrix by the implicit function theorem, since its differential surjects onto symmetric matrices. Then its pairings with the other columns determine those columns uniquely. The remaining block agrees by rank three. Any two such lifts differ by an isometry of the determinant form, since the two surjective coefficient matrices have the same kernel. Projectively this isometry preserves the conic of rank-one symmetric matrices. It acts there by a projectivity of the parameter line, since an invertible rational self-map of the line has degree one. The corresponding congruence realizes the same action on the conic and hence on the plane by four points in general position. Thus up to a scalar, the two triples differ only by congruence. The derivative rank deficiency is preserved and passes to the limiting triple by minors.

If the limiting triple represents \(F\), this proves the necessity. Suppose it represents zero. By unique factorization and independence of its three entries it has the form
\[
 M=h vv^t,\qquad v=(x,y)^t
\]
in some linear coordinates \((x,y,z)\), with \(h\) a nonzero linear form. Indeed the two coprime square factors left after removing the common divisor must come from independent linear forms. Here \(z\) denotes the third coordinate only.

**Integrability forces \(h\in(x,y)\).** Write \(a,b\) for the nontrivial solution of the two derivative equations and set \(L=[\partial_a v,\partial_b v]\), \(w=(\partial_a h,\partial_b h)^t\). Expanding gives
\[
 h L v+v(w^t v+h\operatorname{tr}L)=0.
\]
Thus \(Lv\) is proportional to \(v\) for all \(v\), so \(L=\lambda I\) and \(w^t v+3\lambda h=0\). If \(h\notin(x,y)\), then \(\lambda=0\) and \(w=0\), so both \(a,b\) annihilate three independent forms. This is impossible.

**Normalizing the first nonzero determinant variation.** For a symmetric cubic matrix \(E\), write
\[
 J_v(E)=y^2 E_{11}-2xyE_{12}+x^2 E_{22}.
\]
Its image consists of all ternary quintics in \((x,y)^2\), of dimension 18. Its 12-dimensional kernel consists precisely of \(vq^t+qv^t\) for pairs \(q\) of quadratics, since this linear inclusion is injective. The differential of the family \(h vv^t\) has image inside this kernel, corresponding to \(q=h\ell+v r\) for a pair of linear forms \(\ell\) and a linear form \(r\). This image has dimension eight. Indeed \(h\ell=-v r\) forces \(h\mid r\) since \(x,y\) are coprime. The sole parameter redundancy is infinitesimal scaling.

Choose a complementary four-space of quadratic pairs and an eighteen-space of matrices complementary to \(\ker J_v\), both fixed. By the inverse function theorem, fixing one redundant scaling coordinate, all nearby matrices can be written
\[
 M_j=h_j v_jv_j^t+v_jq_j^t+q_jv_j^t+E_j
\]
with \((h_j,v_j)\to(h,v)\), \(q_j,E_j\to0\) in the respective complements. The derivative of this parametrization is an isomorphism by construction. For \(\rho_j=\|E_j\|+\|q_j\|^2>0\) pass to limits \(E_j/\rho_j\to E\) and \(q_j/\sqrt{\rho_j}\to q\), which are not both zero. Expanding the two-by-two determinant gives
\[
 \lim_j\det M_j/\rho_j=h J_v(E)-(xq_2-yq_1)^2 .
\]
Indeed the term linear in \(q_j\) is identically zero for each moving \(v_j\), and mixed terms with \(E_j\) are negligible.

This right side cannot vanish identically. Otherwise \(w=xq_2-yq_1\) is divisible by \(h\), while \(w^2\in(x,y)^3\) implies \(w\in(x,y)^2\). Since \(h\) is linear in \(x,y\), it follows that \(w/h\in(x,y)\), so \(w/h=x\ell_2-y\ell_1\) for linear forms. By coprimality, \(q=h\ell+v r\), contradicting the complement unless \(q=0\). Then \(J_v(E)=0\) forces \(E=0\) as well.

The nonzero right side is projectively \(F\). At \([0:0:1]\) it has zero value and differential, with quadratic part either zero or a single squared linear form up to sign. This contradicts the assumed singularity types, finishing the proof.

Reviewer 09 independently reproduced the matching counts and full derivative ranks modulo 97 by [a separate verifier](../experiments/09-robinson.py), and checked the matching argument including parity and relative openness.
