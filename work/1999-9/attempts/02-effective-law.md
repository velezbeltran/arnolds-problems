# 1999-9 · Effective law by averaging primitive frames

**Candidate proof, 2026-12-29 UTC.** [Catalog](../../../catalog/1999/1999-9.json), [statement p. 129](../../../book/arnolds-problems.pdf#page=144), [comments pp. 614–616](../../../book/arnolds-problems.pdf#page=628). Fix \(n=d+1\), \(d\ge2\), and sample uniformly among ordered primitive positive integer tuples in \(M\Omega\), \(\Omega=[1,2)^n\). The target is the distribution of the fraction \(R\) of distinct represented integers below the least conductor, including 0. The proposed rate applies under this specific sampling rule. It does not treat arbitrary shrinking windows. An initial independent review of the weaker bound with an arbitrarily small power loss found no fatal flaw. The first remaining check is the sharpened logarithmic bound and compact truncation argument in §§4–5. No computational evidence is used.

## 1. Claim and context

Write \(X_d=\mathrm{SL}_d(\mathbb Z)\backslash\mathrm{SL}_d(\mathbb R)\) for unimodular row lattices with invariant probability \(\mu\). For a full lattice \(L\) put
\[
 p_L(y)=\min\{\|z\|_1:z\in(y+L)\cap\mathbb R_{\ge0}^d\},\quad
 D_L=\sup p_L,\quad A_L=\int_{\mathbb R^d/L}p_L(y)\,dy,\quad
 r(L)=1-A_L/D_L ,
\]
where torus measure has mass one. For every bounded Lipschitz \(f\) on \([0,1]\), the claimed bound is
\[
 \left|\mathbb E f(R)-\int_{X_d} f(r(L))\,d\mu(L)\right|
 \ \ll_d\ (\|f\|_\infty+\operatorname{Lip}f) M^{-1/d}\log(2M). \tag{1}
\]
The same proof allows bounded Lipschitz tests on \(\mathbb R^n\times[0,1]\) of the generator vector divided by \(M\) and \(R\), with the product limit. The [companion argument](02-primitive-frames.md) supplies a simpler direct proof of positive proportion near \(1/2\).

The qualitative equidistribution behind this statement is closely related to J. Marklof and A. Strömbergsson, [Diameters of random circulant graphs](https://arxiv.org/pdf/1103.3152), Theorem 3 and §§5.1–5.2, especially (5.2), (5.4), (5.6)–(5.7). Their equations identify the diameter and distance moments separately. See also H. Li, [Effective limit distribution of the Frobenius numbers](https://li-han.weebly.com/uploads/5/1/3/3/51338781/frobenius.pdf), Compositio Math. 151 (2015), Theorem 1.4, for an effective result on the Frobenius number. These results motivate the law. Below we count frames directly without invoking effective homogeneous dynamics. No priority claim is made.

## 2. Reduction to a modular lattice

Write \(a=(a',q)\) with \(a'\) a column, \(w=a'/q\), \(T=M^{1/d}\), and \(\Lambda_a=\{x\in\mathbb Z^d:xw\in\mathbb Z\}\) with \(x\) a row. Its index is \(q\) by primitivity. Let \(L_a\) be the covolume-one rescaling of \(\Lambda_a\operatorname{diag}(a')\) and \(B_a=(q\prod_i a_i')^{1/d}\). The least semigroup member \(m_j\) in each residue \(j\bmod q\) minimizes \(xa'\) over nonnegative integral \(x\) in the corresponding coset. Every residue has such a point since \(q\mathbb Z^d\subset\Lambda_a\). For the real torus, each coset representative can be written as \(x+t\), \(t\in[0,1)^d\), before multiplying by \(\operatorname{diag}(a')/B_a\). The nonnegativity constraints on integer translates do not change with \(t\). The minimum cost is \((m_j+ta')/B_a\). Thus
\[
 B_a D_{L_a}=\max_j m_j+\textstyle\sum_i a_i',\qquad
 B_a A_{L_a}=q^{-1}\textstyle\sum_j m_j+\tfrac12\sum_i a_i'.
\]
Taking the last missing integer and the total number of gaps in these progressions gives
\[
 K=B_a D_{L_a}-(\textstyle\sum a_i-1),\qquad
 (1-R)K=B_a A_{L_a}-\tfrac12(\textstyle\sum a_i-1).
\]
The nonnegative simplex of radius \(D_L\) covers the unimodular torus, giving \(D_L^d/d!\ge1\). Consequently \(R=r(L_a)+O_d(T^{-1})\) uniformly in the box.

For later use, \(r\) is scale invariant and uniformly Lipschitz under small linear deformations. In Euclidean operator norm or Frobenius norm, for \(\|V-I\|=u\) small,
\[
 |r(LV)-r(L)|\ll_d u. \tag{2}
\]
Indeed the minimum defining \(p_L\) exists and is bounded uniformly over the torus for each fixed \(L\), since a bounded fundamental domain can be translated by a lattice vector into the positive orthant. Apply \(V\) to any minimizing representative and add \(uD_L\) to every coordinate. The result is nonnegative of cost at most \(p_L(y)+2d uD_L\). The induced affine bijection of tori preserves normalized measure, so both \(D\) and \(A\) increase by at most \(2duD_L\). Apply the same bound to \(V^{-1}\) and divide by \(D\). Measurability follows by taking the infimum over countably many translates with closed feasibility conditions. The use of a translated torus avoids any requirement that \(p_L\) be pointwise continuous.

## 3. Frame coordinates and short relations

Write \(N=d(d+1)\). For a real \(d\times(d+1)\) matrix \([C\mid-b]\), set
\[
 s=\det C>0,\qquad v=C^{-1}b,\qquad t=(sv,s),\qquad G=s^{-1/d}C,\qquad \Gamma=\mathrm{SL}_d(\mathbb Z).
\]
Only matrices with \(t\) in a fixed compact subset of the positive orthant are needed. The volume element is
\[
 dC\,db=dt\,dH(G). \tag{3}
\]
Here \(H\) is invariant on \(\mathrm{SL}_d(\mathbb R)\) with normalization specified by this equality. Indeed \(dC=s^{d-1}ds\,dH(G)\), since scalar multiplication of \(C\) by \(u>0\) scales volume by \(u^{d^2}\) and \(s\) by \(u^d\). Invariance on both sides follows by determinant-one multiplication of \(C\). Also \(db=s\,dv\) at fixed \(C\) and \(dt=s^d ds\,dv\). Use the quotient measure \(\nu\) induced by \(H\) on \(X_d\), initially only locally finite. Integration of any nonnegative function of \(G\) amounts to first summing over its \(\Gamma\)-orbit and then integrating against \(\nu\). This follows by partitioning into countably many charts on which the quotient is injective. Local injectivity holds since only finitely many \(\gamma\) satisfy \(\gamma K\cap K\ne\varnothing\) for compact \(K\) in the group.

At an integral matrix \(Y=T[C\mid-b]\) of positive leading determinant, the signed minors are \(Mt\). Write \(Mt=g a\), where \(g\) is their gcd and \(a\) primitive. The first \(d\) entries of the rows of \(Y\) give a positively oriented basis of a sublattice of \(\Lambda_a\) of index \(g\). Indeed each projected row lies in \(\Lambda_a\) and the determinant is \(gq\). Conversely every such sublattice and every positively oriented basis yield exactly one \(Y\), since the last column is forced by orthogonality to \(a\). Thus quotienting by the left \(\Gamma\) action counts each sublattice once. When \(g=1\),
\[
 \mathbb Z^dG=q^{-1/d}\Lambda_a,\qquad
 L_a=\mathbb Z^dG\,\operatorname{diag}(v)/(\textstyle\prod v_i)^{1/d}.
\]

We record two elementary lattice facts. Write \(\lambda(L)\) for the Euclidean length of a shortest nonzero vector. Every lattice has a basis \(U\) satisfying
\[
 \|U^{-1}\|\ll_d 1/\lambda(L). \tag{4}
\]
For a shortest vector of length \(\lambda\), project orthogonally to its complement. The vector extends to a basis by primitivity, and the projected lattice has shortest length at least \(\sqrt{3}\lambda/2\) by lifting with component along the first vector of absolute value \(\le\lambda/2\). Lift an inductively chosen projected basis the same way. In adapted orthonormal coordinates the basis matrix has block rows \((\lambda,0)\), \((z,U_0)\), with \(\|z\|\ll_d\lambda\). The block inverse proves (4), starting with dimension one. Change the sign of a row if necessary to get positive orientation. Bounded determinant and (4) bound the entries of \(U\) by the adjugate formula.

For \(A\ge1\), a primitive vector \(h\in\mathbb Z^{d+1}\) of height \(l=\|h\|_\infty\le C A\) is orthogonal to at most \(O_{C,d}(A^d/l)\) integer vectors in \([0,2A]^{d+1}\). Solve for a coordinate of height \(l\). The other coordinates must satisfy a surjective congruence modulo \(l\), so covering by full blocks gives the claim. The number of possible \(h\) at height \(l\) is \(O_d(l^d)\). Consequently for \(0<B\le C A\)
\[
 \#\{(a,h):a\in[0,2A]^{d+1}\cap\mathbb Z^{d+1},
 \ h\text{ primitive},\ \|h\|_\infty\le B,\ a\cdot h=0\}
 \ll_{C,d} A^d B^d . \tag{5}
\]

## 4. Frame weights and a uniform estimate for index \(g\)

Use Frobenius norms and put \(J=4d^3+4\). For \(s\) in a fixed positive compact interval, weight each basis by
\[
 W(C)=\frac{(1+\|C^{-1}\|)^{-J}}
 {\sum_{\gamma\in\Gamma}(1+\|(\gamma C)^{-1}\|)^{-J}}.
\]
The denominator converges locally uniformly by comparison with the sum over integer \(d\times d\) matrices, using \(\gamma^{-1}\) as index. Clearly \(\sum_\gamma W(\gamma C)=1\). If \(C'=C(I+E)\) with small \(\|E\|\), every summand changes by a relative \(O_d(\|E\|)\), hence so does \(W\). We need
\[
 \sum_\gamma W(\gamma C)\|(\gamma C)^{-1}\|
 \ll_d 1+\lambda(\mathbb Z^d C)^{-3/2}. \tag{6}
\]
Set \(\ell=\min(1,\lambda(\mathbb Z^d C))\). By (4) the denominator is \(\gg_d\ell^J\), and some basis has norm \(O_d(\ell^{1-d})\) by the adjugate formula. Using this basis, the number of inverse bases of norm \(\le B\) for \(B\ge1\) is \(O_d((B\ell^{1-d})^{d^2})\) by counting integral changes of basis. Terms with norm \(\le\ell^{-3/2}\) already obey (6). Dyadically summing larger terms contributes at most
\[
 O_d\big(\ell^{-J-(d-1)d^2}(\ell^{-3/2})^{1-J+d^2}\big)=O_d(1).
\]


Let \(Y\) now run over all integral frames with \(t\in\Omega\), and write \(\mathcal B_g\) for their \(\Gamma\)-orbits of index \(g\). Write \(\sigma(g)=\sum_{m\mid g}m^{-1}\), \(\tau(g)=\sum_{m\mid g}1\). For \(1\le g\le 2M\), set \(A=M/g\). Then
\[
 \#\mathcal B_g\ll_d T^N g^{-2}\sigma(g). \tag{7}
\]
Indeed the number \(N_d(g)\) of index-\(g\) sublattices in a rank-\(d\) lattice is \(O_d(g^{d-1}\sigma(g))\). To see this, fix any primitive \(h\) in that lattice. If \(m\) is its order modulo the sublattice, \(m\mid g\), the induced lattice modulo \(\mathbb Z h\) has index \(g/m\). Each basis of that projected lattice has \(m^{d-1}\) possible systems of lifts modulo \(mh\), with each system specifying one sublattice. Hence
\[
 N_d(g)=\sum_{m\mid g}m^{d-1}N_{d-1}(g/m),\qquad N_1(g)=1.
\]
Expanding the recurrence over factorizations of \(g\) gives one factor for each exponent \(0,\ldots,d-1\). Thus
\[
 b_d(g):=N_d(g)/g^{d-1}
 =\sum_{u_1\cdots u_{d-1}\mid g}\prod_{i=1}^{d-1}u_i^{-i}
 =\sum_{m\mid g}m^{1-d} b_{d-1}(g/m)
 \le \sigma(g)\prod_{i=2}^{d-1}\zeta(i).
\]
Here \(b_1=1\), and the bound drops all divisibility restrictions except \(u_1\mid g\) in the multiple sum. There are \(O_d(A^{d+1})\) choices of the primitive normal in \(A\Omega\), giving (7).

For \(g\le T\) one has the stronger estimate
\[
 \sum_{[Y]\in\mathcal B_g}\sum_\gamma W(\gamma C)\|(\gamma C)^{-1}\|
 \ll_d T^N g^{-2}\sigma(g). \tag{8}
\]
To prove it count orbits with \(\lambda(\mathbb Z^d C)<\delta\) for \(0<\delta\le1\). A short vector before rescaling is \(m h\) where \(h\) is primitive in \(\Lambda_a\), \(m\) its order in the quotient and \(\|h\|<\delta T/m\). This follows by taking a shortest vector in the sublattice, which is primitive there. The lifted vector \((h,-hw)\) is primitive in \(\mathbb Z^{d+1}\) because any common divisor would divide \(h\) inside \(\Lambda_a\). As \(A=M/g\ge T^{d-1}\ge T\), the incidence count of §3 gives \(O_d(A^d(\delta T/m)^d)\) possible pairs of normals and such lifted vectors. For fixed \(m\mid g\) the number of compatible sublattices per pair is at most \(m^{d-1}N_{d-1}(g/m)=m g^{d-2} b_{d-1}(g/m)\). Hence the short-vector count is
\[
 \ll_d A^d(\delta T)^d g^{d-2}\sum_{m\mid g}m^{1-d}b_{d-1}(g/m)
 \ll_d\delta^d T^N g^{-2}\sigma(g).
\] Dyadic integration of (6) proves (8) since \(d>3/2\).

**Continuous first moment.** A compact truncation of the discrete counts also controls the continuous measure, bypassing any prior equidistribution theorem. On frames lying over \(t\in\Omega\), integrate \(W(C)(1+\|C^{-1}\|)\) truncated by \(\|C^{-1}\|\le P\) for fixed \(P\). This is a Riemann integrable function of compact support. Indeed the inverse bound and \(1\le\det C<2\) bound \(C\), and \(b=Cv\) is bounded. The boundary and cutoff level sets have measure zero by polynomial equations after clearing denominators. Its integral is the limit of the full grid sums at mesh \(1/T\), normalized by \(T^{-N}\). Terms with \(g\le T\) contribute \(O_d(\sum_{g\ge1}\sigma(g)/g^2)=O_d(1)\) by (7)–(8). Terms with \(g>T\) contribute \(O_d((1+P)\sum_{g>T}\sigma(g)/g^2)=o_P(1)\) by (7), since \(\sum_g\sigma(g)/g^2=\zeta(2)\zeta(3)\). Letting \(P\to\infty\) by monotone convergence and using (3), \(W(s^{1/d}G)\asymp_d W(G)\) for \(1\le s\le2\), yields
\[
 \int W(G)(1+\|G^{-1}\|)\,dH(G)<\infty .
\]
Here the measure \(H\) in \(dH(G)\) is the group volume in (3). The orbit sums of \(W\) are one, so \(\nu(X_d)\) is finite and positive. Normalize \(\mu=\nu/\nu(X_d)\). This compact truncation shortcut was suggested during independent review by slot 04.

## 5. Effective Riemann sums

Normalize \(\|f\|_\infty+\operatorname{Lip}f\le1\). On the space of frames write
\[
 F(C,b)=\mathbf1_{\{t\in\Omega\}} W(C)
 f\big(r(\mathbb Z^d C\operatorname{diag}(v))\big),
\]
with zero value outside the stated positive coordinate chart. Equation (3), orbit summation and right invariance give
\[
 \int F=\nu(X_d)\int_{X_d}f(r(L))\,d\mu(L). \tag{9}
\]
In fact right multiplication on \(G\) by \(\operatorname{diag}(v)/(\prod_i v_i)^{1/d}\) preserves the quotient measure for each \(t\), and \(r\) ignores overall scale. Absolute integrability follows in the same way. For the optional joint limit insert \(t\) in \(f\) and integrate over \(t\) on the right as well.

Counting independent rows over the finite fields as in [Maze, Rosenthal and Wagner, Proposition 1 and Lemma 3](https://arxiv.org/pdf/1005.3967), for squarefree \(k\) put \(\beta(k)=\prod_{p\mid k}(1-\prod_{j=2}^{d+1}(1-p^{-j}))\ll k^{-2}\sigma(k)\), including \(\beta(1)=1\). Indeed each local factor is at most \(p^{-2}(1-p^{-1})^{-1}\), and \(\prod_{p\mid k}(1-p^{-1})^{-1}\le\zeta(2)\sigma(k)\) for squarefree \(k\). We will use
\[
 \sum_{g\le X}\sigma(g)^2\ll X,\qquad
 \sum_{g\le X}\tau(g)\sigma(g)\ll X\log(2X).
\]
For the first sum expand over divisor pairs \(a,b\) and use \(\operatorname{lcm}(a,b)\ge\sqrt{ab}\) to obtain the majorant \(X\zeta(3/2)^2\). For the second write \(g=ab\), use \(\tau(ab)\le\tau(a)\tau(b)\) and \(\sum_{b\le Y}\tau(b)\le Y(1+\log Y)\), then sum \(\tau(a)/a^2\). There are \(\beta(k) k^N\) residue matrices modulo \(k\) whose maximal minors all vanish modulo \(k\). We claim
\[
 \sum_{\substack{k\le T\\k\ {\rm squarefree}}}
 \left|T^{-N}\!\sum_{Y:\ k\mid g(Y)}F(Y/T)-\beta(k)\int F\right|
 \ll_d T^{-1}\log(2T). \tag{10}
\]
For the divisibility test on all integral matrices, including singular ones, use the gcd of all maximal minors, taking it to be zero when they all vanish. Only positive leading determinants with \(t\in\Omega\) contribute to the discrete sum. Absolute convergence follows from (7) and the orbit partition.

Fix \(k\) and one allowed residue class. Tile the real matrix space by cubes of side \(u=k/T\) centered at the rescaled points \(x=Y/T\) of that class. Let \(y\) denote a variable point of the cube. Compare \(F(x)\) and \(F(y)\), integrating errors over each cube with prefactor \(k^{-N}\). A pair is good if at least one of \(x,y\) lies over \(\Omega\) and its leading block \(C\) satisfies \(u\|C^{-1}\|\le c\), for a sufficiently small fixed \(c=c_d'>0\). Pairs where neither lies over \(\Omega\) contribute nothing.

For a good pair both points lie over a fixed enlarged compact box \(E\) in the positive orthant. Indeed, writing the other leading block as \(C'=C(I+E_1)\), one has
\[
 \|E_1\|\ll_d u\|C^{-1}\|,\quad
 v'=(I+E_1)^{-1}(v+C^{-1}(b'-b)),\quad
 s'=s\det(I+E_1).
\]
Thus \(v,s,t\) change by \(O_d(u\|C^{-1}\|)\), and the two inverse norms are comparable. The weighted lattices change by right multiplication by
\(\operatorname{diag}(v)^{-1}(I+E_1)\operatorname{diag}(v')\), within the same distance of the identity. By (2) and the relative control on \(W\), the difference on good pairs is bounded by
\[
 C_d\mathbf1_{t_y\in E} W(C_y)
 \left[u\|C_y^{-1}\|+
 \mathbf1_{\operatorname{dist}(t_y,\partial\Omega)\le C_d u\|C_y^{-1}\|}\right]. \tag{11}
\]
For boundary crossings one uses \(|f|\le1\). The integral of (11) over all \(y\) is \(O_d(u)\). Indeed, in (3), \(W(s^{1/d}G)\asymp_d W(G)\) and \(\|C_y^{-1}\|\asymp_d\|G^{-1}\|\) on \(E\). For each fixed \(G\) the boundary strip in \(t\) has volume \(O_d(u\|G^{-1}\|)\). The integral of \(W(G)\|G^{-1}\|\) is finite by the continuous first moment above. The continuous part \(|F(y)|\) on bad pairs is controlled by the same first term with an enlarged constant since nonzero contributions require \(u\|C_y^{-1}\|>c\). Summing these bounds over residue classes with prefactor \(k^{-N}\) costs \(O_d(\beta(k)k/T)\), whose sum for \(k\le T\) is \(O_d(T^{-1}\log(2T))\) by the divisor estimates.

The remaining bad center terms for \(g\le T\) contribute over all \(k\) at most
\[
 \ll_d T^{-N}\sum_{g\le T}\sum_{k\mid g}\frac{k}{T}
 \sum_{[Y]\in\mathcal B_g}\sum_\gamma W(\gamma C)\|(\gamma C)^{-1}\|
 \ll_d T^{-1}\log(2T)
\]
by (8), \(\sum_{k\mid g} k=g\sigma(g)\) and the mean square estimate above. Here integration over each whole cube cancels the prefactor up to \(T^{-N}\). For \(g>T\), simply use (7) and \(\sum_\gamma W(\gamma C)=1\). Their contribution is \(O_d(\sum_{g>T}\tau(g)\sigma(g)g^{-2})=O_d(T^{-1}\log(2T))\). This proves (10).

Finally sum with the Möbius coefficients. The portion \(k>T\) costs the same last bound by (7), while \(\sum_k\mu_{\rm Mob}(k)\beta(k)=c_d:=\prod_{j=2}^{d+1}\zeta(j)^{-1}>0\) with absolute tail \(O(T^{-1})\) over squarefree integers. Thus
\[
 T^{-N}\sum_{Y:g(Y)=1} F(Y/T)
 = c_d\int F+O_d(T^{-1}\log(2T)).
\]
The left side counts each primitive tuple exactly once by §3 and the partition. Apply (9), divide by the same estimate for \(f=1\) (its main term is the positive constant \(c_d\nu(X_d)\)), and use §2 to obtain (1). Nothing in (10) estimates the discontinuous indicator of a threshold in the value of \(R\); a quantitative probability statement at such a threshold would require additional control of the limiting mass near it.

**Audit checklist.** The only noncompact estimate in (11) is the first inverse-norm moment integrated against normalized weights. Its discrete analogue (8) is only used for \(g\le T\). For larger indices the divisor bound in (7) suffices. All \(O\)-constants may depend on the fixed dimension. The proof uses neither a rate of mixing nor an assumption of statistical independence between the maximum and mean residue costs.
