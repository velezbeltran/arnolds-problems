# [1988-24](../../../catalog/1988/1988-24.json) · Arrow restriction and derivative formulas

**29 December 2026. Candidate proof.** For real symmetric, complex Hermitian and quaternionic Hermitian matrices with \(q=1,2,4\) respectively, use the real polynomial \(\Delta=\prod_{i<j}(\lambda_i-\lambda_j)^2\) counting the \(n\) eigenvalues over the given division algebra. In particular the last case counts each quaternionic eigenline once. I obtain the lower bound \(2q+1\) at any multiplicity at least three, hence exclude the proposed \(q+1\) squares there or globally for \(n\ge3\). I also derive upper bounds by differentiating a determinant in auxiliary variables. These bounds leave exact minima unsettled in general. Real symmetric size three was already settled by [Domokos, Theorem 7.3](https://arxiv.org/pdf/1003.0475#page=13).

## Two homogeneous maps

On the size-three arrow slice
\[
 A=\begin{pmatrix}0_{2\times2}&a\\a^*&t\end{pmatrix},
 \qquad a\in\mathbb F^2=\mathbb R^{k},\quad k=2q,\quad t\in\mathbb R,
\]
the eigenvalues are zero and the two roots of \(x^2-tx-|a|^2\), by rotating \(a\) to a coordinate axis. Consequently
\[
 \Delta(A)=|a|^4(t^2+4|a|^2).
\]
Any sum of real polynomial squares giving this homogeneous sextic uses only homogeneous cubics, by considering the lowest and highest degrees. For formal or convergent series at zero take the lowest degree, giving a cubic representation of the same length or shorter. Degree in \(t\) is at most one in each cubic, again by no cancellation of top-degree squares. Write the vector of cubics as \(C(a)+tQ(a)\). Then
\[
 |C|^2=4|a|^6,\qquad |Q|^2=|a|^4,\qquad C\cdot Q=0.
\]
Thus the homogeneous cubic and quadratic vectors are independent at every nonzero real argument. Length at most \(k\) would give, by padding, such a pair into \(\mathbb R^k\).

One short contradiction uses degree. After normalizing on \(S^{k-1}\), these perpendicular maps are homotopic by an ordinary quarter turn. The odd map has odd degree by the antipodal mapping theorem, whereas the even one has even degree by pairing preimages of a regular value. Here is an independent algebraic proof avoiding that theorem.

## Algebraic parity of the dependence directions

For a complex pair \(C,Q\) of lengths \(k\) in \(k\) variables of the indicated degrees consider the directions in \(\mathbb P^{k-1}\) where all \(2\times2\) minors of \([C,Q]\) vanish. Exclude pairs with a projective zero of either vector, and pairs with a dependence direction where the Jacobian of the minors has rank less than \(k-1\). Both exclusions are Zariski closed in coefficient space by projective elimination. Explicitly, for a system of homogeneous equations, absence of projective solutions means its homogeneous ideal contains the whole degree-\(D\) space for some \(D\), by the Nullstellensatz. This condition is a union of open full-rank tests on matrices of coefficients of monomial multiples.

At any nonexcluded dependence direction, the equations locally amount to just \(k-1\) conditions, obtained by taking minors against one fixed row with nonzero quadratic entry. The Jacobian rank gives a simple point in projective coordinates by homogeneity. The number of directions is therefore finite and locally constant in the nonexcluded locus by the implicit function theorem and projective compactness. This locus if nonempty is connected over \(\mathbb C\), since two good points can be joined along their complex line avoiding finitely many exceptions.

For an explicit good pair take \(C_i=x_i^3,\ Q_i=x_{i+1}^2\) with cyclic indexing. Neither tuple has a projective zero. Each dependence direction has exactly one representative with \(C=Q\), since the degrees differ by one. No coordinate can vanish there. On the torus the resulting equations are \(x_i^3/x_{i+1}^2=1\), with logarithmic derivative \(3I-2S\) for the cyclic shift \(S\). This is invertible of determinant \(3^k-2^k\). In particular the derivative of the ratios modulo the constant vector on the source and target is invertible, proving the required rank in projective space. There are exactly \(3^k-2^k\) solutions, since for logarithms divided by \(2\pi i\) the solution group is
\((3I-2S)^{-1}\mathbb Z^k/\mathbb Z^k\).
Thus the generic count is odd.

Real independent pairs, if any, form a Euclidean open set by compactness of the real sphere. The nonexcluded real pairs are dense since the explicit good pair is real and the exceptional algebraic set is proper. For such a real pair complex conjugation fixes at least one direction by odd cardinality. A fixed projective direction has a real representative by normalizing one nonzero coordinate to one. This contradicts independence.

## Larger sizes and power series

At a matrix with eigenvalue clusters of sizes \(m_i\), restrict to block-diagonal increments on these clusters. The leading form of \(\Delta\) is a positive constant times \(\prod_i\Delta_{m_i}\), from the nonzero intercluster differences. Leading terms of real square summands therefore supply polynomial squares for that product. Within any cluster of size at least three keep three variable eigenvalues as a matrix block and freeze all other coordinates diagonally to distinct nonzero constants within each cluster, leaving this triple at zero initially. Taking the leading form in the triple isolates a positive multiple of \(\Delta_3\), which is excluded at lengths below \(2q+1\). A global identity restricts in particular to a scalar matrix.

For size two \(\Delta=(a-b)^2+4|u|^2\) in diagonal entries \(a,b\) and off-diagonal entry \(u\), of rank \(q+1\). The arrow proof leaves the case of several distinct double clusters to the ordinary composition problem for products of these norms. In particular one must not infer the length of a product just from each factor separately.

## Smaller upper bounds by differentiation

For \(\mathbb F=\mathbb R,\mathbb C\) use the determinant from [Domokos, §7, formulas (12)–(13), Proposition 7.1 and Remark 7.4(iii)](https://arxiv.org/pdf/1301.7215#page=14)
\[
 D_A(x)=\det(x,Ax,\ldots,A^{n-1}x).
\]
Use the scalar product on homogeneous polynomials making monomials \(x^\alpha\) orthogonal with squared norms \(\alpha!\). This is orthogonally or unitarily invariant by the symmetric tensor product inner product multiplied by the factorial of the degree. For a fixed unit direction \(v\), set \(E_A=\partial_v D_A\), differentiating in the auxiliary argument. If \(A=U\Lambda U^*\), then in \(x=Uy\) coordinates
\[
 E_A(Uy)=(\det U)\prod_{i<j}(\lambda_j-\lambda_i)
          \sum_i (U^*v)_i\prod_{j\ne i}y_j.
\]
The displayed monomials are orthonormal. Hence \(\|E_A\|^2=\Delta(A)\). This gives at most \(2\binom{2n-2}{n-1}\) real polynomial squares in the complex Hermitian case, in particular twelve for size three. For real symmetric matrices the derivative remains harmonic in the auxiliary variables, giving at most
\(\binom{2n-2}{n-1}-\binom{2n-4}{n-3}\)
squares, with a negative lower binomial index interpreted as zero. Indeed the Laplacian is adjoint to multiplication by the squared radius, an injection, and hence surjective onto the space two degrees lower. The real bound gives five for size three. The derivative observation is a deduction from the cited determinant construction. I make no priority claim for these bounds.

## Seven real squares for the complex Hermitian triple

Write, with \(z=(z_1,z_2)^t\),
\[
 D_A(t,z)=a t^3+t^2 b^t z+t z^t H z+d(z),\qquad H^t=H
\]
over \(\mathbb C\). I obtain the following explicit formula, in which the three complex squared moduli represent six real squares:
\[
 \boxed{\Delta=4|b_1|^2+4|b_2|^2+
 4|H_{11}+e^{-i\pi/3}\overline{H_{22}}|^2
 +16\big(\operatorname{Im}(e^{i\pi/6}H_{12})\big)^2.}
\]

To verify, choose a special unitary diagonalizer and divide by the nonzero real Vandermonde in the distinct-root case, so \(D_A\) is replaced by
\(\prod_{j=1}^3(v_jt+r_j z)\), where \([v,R]\in SU(3)\) has rows \([v_j,r_j]\). Use \(a,b,H\) temporarily for the normalized coefficients. Put \(p_j=|v_j|^2\) and \(s_k\) for their elementary symmetric polynomials. Then \(|a|^2=s_3\) and \(b^t=(v_2v_3,v_3v_1,v_1v_2)R\). Unitarity gives \(\|b\|^2=s_2-9s_3\). The derivative norm above gives
\[
 18s_3+4\|b\|^2+2\operatorname{tr}(H^*H)=1 .
\]
Also \(H=R^t M R\), with \(M_{jj}=0\) and \(M_{ij}=v_k/2\) for distinct \(i,j,k\). The vector of signed two-row minors of \(R\) is \(\bar v\). Cauchy–Binet gives
\[
 \det H=\bar v^t \operatorname{adj}(M)\bar v
       =\tfrac14(-\sum p_i^2+2\sum_{i<j}p_ip_j)=s_2-\tfrac14 ,
\]
in particular real. Eliminating \(s_2,s_3\) gives
\(4\|b\|^2+4\operatorname{tr}(H^*H)+4\det H=1\).
Since \(4\det H=8\operatorname{Re}(e^{i\pi/3}\det H)\), completing squares gives the displayed formula after restoring the Vandermonde. Repeated roots follow by continuity.

## Unified size-three formulas with five, seven and fifteen real squares

A separate construction subsumes the seven-square formula above. Subtract a scalar multiple of the identity so the bottom block has trace zero. Write
\[
 A=\begin{pmatrix}s&a^*\\ a&B\end{pmatrix},\quad
 B^2=h^2I,\quad p=a^*a,\quad d=a^*Ba,\quad X=2aa^*-pI.
\]
Identify traceless Hermitian two-by-two matrices with \(\mathbb R^{q+1}\) by the first diagonal entry and the off-diagonal entry. The inner product is half the real trace of the product, so \(|B|=h,\ |X|=p,\ B\cdot X=d\). Embed this space isometrically in \(\mathbb R^3\) for real or complex matrices and in \(\mathbb R^7\) for quaternionic ones. Use a vector product perpendicular to both factors with squared norm \(|u|^2|v|^2-(u\cdot v)^2\). In dimension seven this is the imaginary part of the product of imaginary octonions. Explicitly on \(\mathbb H\oplus\mathbb H\) use
\((a,b)(c,d)=(ac-\bar d b,da+b\bar c)\).
The two cross terms in the norm cancel by cyclicity of real quaternionic trace. Polarizing the multiplicative norm gives \(\langle uv,u\rangle=|u|^2\langle v,1\rangle\) and its right analogue. On the subspace perpendicular to 1, \(\operatorname{Re}(uv)=-u\cdot v\) by the displayed product, giving the required properties.

I claim
\[
 \boxed{\Delta(A)=4\big|((2h^2-p)I+2sB)a\big|^2+
  \big|(2(s^2-h^2)+p)B-sX+\sqrt{27}\,B\times X\big|^2.}
\]
All coordinates are real cubics. Diagonalize \(B\) to see that the reduced characteristic polynomial is
\((z-s)(z^2-h^2)-pz-d\).
Indeed the two entries of the rotated \(a\) may be made real by independent unit scalings without changing the diagonal block. Its discriminant is quadratic in \(d\) with leading coefficient \(-27\). On the right, the first squared norm is affine in \(d\) for fixed \(s,h,p\), as is the squared length of the linear combination of \(B,X\). The cross product contributes \(27(h^2p^2-d^2)\) and has no mixed terms with that combination. To verify equality for \(hp>0\) it thus suffices to test \(d=up\) for \(u=\pm h\). Here \(Ba=ua,\ B=uX/p\) and the spectrum consists of \(-u\) and the two eigenvalues of the real symmetric block with diagonals \(s,u\) and off-diagonal \(\sqrt p\). The discriminant is
\[
 ((s-u)^2+4p)\big(2u(s+u)-p\big)^2 .
\]
The first vector before the squared norm is \((2u(s+u)-p)a\) and the second is \((s-u)(2u(s+u)-p)X/p\), as required. Continuity handles the remaining parameters. There are \(2q+3\) squares for \(q=1,2\) and \(2q+7\) for \(q=4\).
