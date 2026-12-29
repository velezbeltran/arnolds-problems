# [1988-24](../../../catalog/1988/1988-24.json) · Exponential bound for quaternionic length

**29 December 2026 UTC. Supplementary candidate.** This concerns upper bounds in larger sizes beyond the codimension question on [p. 67](../../../book/arnolds-problems.pdf#page=82). It is separate from the short exact results in [the paper](../paper.tex). It needs independent review, especially for the contraction rank estimate and comparison with previous invariant-theory work. The complex determinant covariant in [Domokos, §7](https://arxiv.org/pdf/1301.7215#page=15) motivates the starting construction. The discriminant below uses $n$ quaternionic eigenvalues.

For $n\ge 2$ the quaternionic length satisfies
\[
 \ell_{\mathbb H}(n)\le
 2\left[\binom{2n}{n-1}-\binom{2n}{n-3}\right]
 \binom{3n-3}{n-2}.
\]
Use zero for a negative lower index. This is $O(27^n/n^2)$ by Stirling, less than the Gram-minor bound $\binom{2n^2-n-1}{n-1}$ for all sufficiently large $n$. It does not improve the exact result thirteen for size three. It need not give a good bound at small sizes.

## Divergence on a complex vector space

Restrict scalars on $\mathbb H^n$ to a fixed copy of $\mathbb C$. Use the standard Hermitian inner product on $E=\mathbb C^{2n}$ and the antiunitary $J$ of right multiplication by an orthogonal unit imaginary quaternion. Then $J^2=-1$ and $\Omega(x,y)=\langle Jx,y\rangle$ is a complex bilinear symplectic form (inner product conjugate-linear in its first slot). For the complex realization of $A$ define
\[
 K_A(x)=x\wedge Ax\wedge\cdots\wedge A^{n-1}x,\qquad
 Q_A(x)=\tfrac12\sum_{i=1}^{2n}\iota_{e_i^*}\partial_{e_i}K_A(x)
\]
in complex exterior powers, with $(e_i^*)$ the dual basis and $\iota$ contraction. This divergence is basis independent by the invariance of the identity tensor. All coefficients in $x$ are polynomial in the real entries of $A$, of degree $n(n-1)/2$.

In a quaternionic orthonormal eigenbasis let $E_j$ be its complex two-plane for index $j$, let $x_j$ be the projection of $x$ to that plane, and write $V=\prod_{j<k}(\lambda_k-\lambda_j)$. We get
\[
 K_A=V\,x_1\wedge\cdots\wedge x_n,\qquad
 Q_A=V\sum_j(-1)^{j-1}\bigwedge_{k\ne j}x_k.
\]
Indeed the two basis directions in the differentiated plane each contribute the same contraction, and contraction against any other plane vanishes. These formulas hold also with ties. In particular all values of $Q_A$ are in the kernel of contraction by $\Omega$ since every pair of distinct planes is symplectically orthogonal.

## Taking one more derivative

Fix a unit vector $v\in E$ independent of $A$. Take the squared norm of the coefficients of $\partial_v Q_A$ in the degree $n-2$ monomial basis, weighting monomial $x^\alpha$ by $\alpha!$ and using the unitary exterior norm on outputs. This norm is invariant under unitary coordinate changes as explained in §6 of the paper. In eigenframe coordinates the monomials here are square-free. Differentiating the term omitting $j$ in direction $v_k$ for $k\ne j$ gives exactly $2^{n-2}$ monomials with coefficients of norm $|V|\,|v_k|$. Distinct omitted indices give orthogonal output spaces. At fixed omitted index different differentiated planes give distinct monomials, since the contributing input planes are precisely the complement of $\{j,k\}$. Consequently the total squared norm is
\[
 2^{n-2}|V|^2\sum_j\sum_{k\ne j}|v_k|^2
 =2^{n-2}(n-1)\mathcal D_n(A).
\]
The coefficient number per output coordinate is at most $\binom{3n-3}{n-2}$. Divide by the positive factor and take real and imaginary parts.

To check the dimension of the possible outputs, write $L$ for exterior multiplication by $\sum_{i=1}^n a_i\wedge Ja_i$ with $a_i,Ja_i$ a paired unitary basis and $C=L^*$ for contraction by $\Omega$. On degree $p$,
\[
 CL-LC=(n-p)I .
\]
Indeed on a basis monomial each paired plane contributes $+1$ if both positions are empty, $-1$ if both are occupied and zero otherwise. Terms involving two different planes commute. Thus $L$ is injective for $p<n$ by taking inner products. In degree $n-1$, contraction is surjective onto degree $n-3$ by adjunction (vacuous for $n=2$). This proves the kernel dimension in the bound. No real structure or irreducibility of this coefficient module is required.
