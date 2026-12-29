# [1988-24](../../../catalog/1988/1988-24.json) · Exact minimum five for real size four

**29 December 2026 UTC · Candidate proof.** On real symmetric $4\times4$ matrices the ordinary eigenvalue discriminant has minimum length five among real polynomial sums of squares and likewise among real formal or convergent series at any scalar matrix. I checked the normalization against [p. 67](../../../book/arnolds-problems.pdf#page=82). The inputs are the known size-three minimum and an elementary exterior-square construction below. The first remaining checks concern independent review and prior coverage. I make no priority claim.

[Domokos, *Discriminant of symmetric matrices as a sum of squares and the orthogonal group*, Theorem 7.3, pp. 13–15 and Theorem 8.1, p. 16](https://arxiv.org/pdf/1003.0475#page=13) proves that the minimum for size three is five and gives seven squares for size four. To transfer the minimum, subtract one quarter of the trace times the identity and call the resulting operator $A$. Its four eigenvalues $\lambda_i$ have sum zero. On $\Lambda^2\mathbb R^4$ use
$$
 D_A(v\wedge w)=Av\wedge w+v\wedge Aw.
$$
This is self-adjoint and anticommutes with the Hodge star: in an oriented orthonormal eigenbasis it acts by $\lambda_i+\lambda_j$ on $e_i\wedge e_j$, and the complementary pair carries the opposite eigenvalue. Thus its restriction $T$ from the self-dual to the anti-self-dual three-space is a real $3\times3$ matrix linear in the original entries in fixed orthonormal bases.

The restriction of $D_A^2$ to the self-dual part is $T^\top T$. Its eigenvalues are exactly
$$
 (\lambda_1+\lambda_2)^2,\quad(\lambda_1+\lambda_3)^2,\quad
 (\lambda_1+\lambda_4)^2
$$
by taking the self-dual sums for each pair and its complement. For $\{j,k,l\}=\{2,3,4\}$ the difference between the first two quantities indexed by $j,k$ is $(\lambda_j-\lambda_k)(\lambda_1-\lambda_l)$. Hence
$$
 \Delta_4(A)=\Delta_3(T^\top T)
$$
without any constant. The three pairs on the right account for all six original pair differences. In particular this holds even at collisions. Composing any real five-square identity for $\Delta_3$ with the quadratic entries of $T^\top T$ proves the upper bound.

For the reverse bound, restrict the original variables to $\operatorname{diag}(sX,1)$ with $X$ real symmetric of size three. The first nonzero power of the discriminant is $s^6\Delta_3(X)$. In a real polynomial sum of squares no lowest terms cancel identically. Taking the coefficient of $s^6$ would give a representation of $\Delta_3$ of no greater length. The cited result rules out fewer than five squares. At a scalar matrix first translate to zero and take the homogeneous degree-six summands in a series identity, recovering a polynomial identity for $\Delta_4$. Conversely the polynomial representation works after any scalar translation.

One equivalent interpretation identifies $\mathbb R^4$ with the quaternions. For $e_i=\mathbf i,\mathbf j,\mathbf k$ the nine operators $q\mapsto e_i q e_j$ span the traceless symmetric operators by orthogonality. If their coefficient matrix is $U$, independent ordinary three-dimensional rotations of the two triples act by quaternionic left and right multiplication. Signed singular values $x,y,z$ then give the four eigenvalues $-x-y-z,-x+y+z,x-y+z,x+y-z$, yielding $\Delta_4=2^{12}\Delta_3(U^\top U)$. The factor reflects the normalization of the matrix $U$. For background on the quaternionic $3\times3$ to symmetric traceless $4\times4$ correspondence see [Horn, *Closed-form solution of absolute orientation using unit quaternions*, p. 635](https://ti.inf.ethz.ch/ew/lehre/GCMB07/material/lecture03/HornQuaternion.pdf#page=7). The Hodge-star proof avoids these choices.


## Supplementary upper bound in complex size four

For complex Hermitian $A$ of size four, I get $8\le L\le21$ using the [flag lower bound](13-flag.md) and the following construction. This is not an exact length assertion. The construction adapts the [size-three argument by slot 15](../proofs/15-three.md) to three *rank-two* real projections.

Again make $A$ traceless, now using the Hermitian exterior square of $\mathbb C^4$. Relative to a fixed unit volume element, define the conjugate-linear Hodge involution by complementary pairs with permutation sign in a unitary determinant-one basis, extending conjugate-linearly. This is independent of that basis because $\xi\wedge *\eta=\langle\eta,\xi\rangle\,\mathrm{vol}$ with Hermitian product conjugate-linear in the first slot. In an eigenbasis of determinant one, $D_A$ anticommutes with this involution exactly as before. The real fixed space has dimension six. The restriction $M$ of $D_A^2$ to it is a real symmetric operator quadratic in $A$ with eigenvalues $\mu_j=(\lambda_1+\lambda_{j+1})^2$, $1\le j\le3$, each counted twice, since every complementary pair has a real two-dimensional fixed space. Thus $\prod_{j<k}(\mu_k-\mu_j)^2=\Delta_4(A)$. Write $M=\sum \mu_j P_j$ for mutually orthogonal rank-two projections, splitting ties arbitrarily. Use the Vandermonde with one copy of each $\mu_j$, denoted $V$.

Fix a real unit vector $e$, and write
$$
 p_i=e^\top P_i e,\quad v_i=P_i e-p_i e,\qquad
 S=\sum_{\rm cyc} p_i(P_j-P_k)=\begin{pmatrix}0&b^\top\\ b&B\end{pmatrix}
$$
relative to $e$ and $e^\perp$. Here $\sum p_i=1,\ \sum v_i=0$, and $B$ is traceless symmetric of size five. Write $s_2=\sum_{i<j}p_ip_j,\ s_3=p_1p_2p_3$ and $W=v_1\wedge v_2\in\Lambda^2e^\perp$. The Gram matrix $v_i^\top v_j=\delta_{ij}p_i-p_ip_j$ gives $|W|^2=s_3$. Also $b$ lies in the span of $v_1,v_2$ and
$$
 |b|^2=\sum_{\rm cyc}p_i(p_j-p_k)^2=s_2-9s_3,
 \qquad
 \|B\|_{\rm F}^2=2\sum_{\rm cyc}(p_j-p_k)^2-2|b|^2
 =4-14s_2+18s_3.
$$
Consequently $\|B\|_{\rm F}^2+14|b|^2+108|W|^2=4$.

In oriented orthonormal coordinates $1,\ldots,5$ of $e^\perp$, put $\Theta=e^{125}+e^{345}$ where $e^{ijk}$ is the corresponding exterior basis form. Define $J:\Lambda^2 e^\perp\to e^\perp$ by $\langle J(W),z\rangle=\Theta(W,z)$. Then $J(W)$ is perpendicular to $b$ by alternation and
$$
 |J(W)|^2=\sum_{i=1}^4 W_{i5}^2+(W_{12}+W_{34})^2.
$$
The single Plücker relation $W_{12}W_{34}-W_{13}W_{24}+W_{14}W_{23}=0$ gives
$$
 |W|^2=|J(W)|^2+(W_{13}-W_{24})^2+(W_{14}+W_{23})^2.
$$
Thus use $V/2$ times the vector
$$
 \left(B,\;\sqrt{14}\,b+\sqrt{108}\,J(W),\;
 \sqrt{108}(W_{13}-W_{24}),\;\sqrt{108}(W_{14}+W_{23})\right)
$$
in an orthonormal basis, of real dimension $14+5+2=21$.

To verify polynomiality,
$$
 I\wedge M\wedge M^2=V P_1\wedge P_2\wedge P_3
$$
in the exterior algebra of real symmetric operators. Contract first by the functional $\operatorname{tr}/2$ and then by $p(P)=e^\top P e$ to get $V S$. Applying instead the exterior square of $P\mapsto Pe-p(P)e$ after the first contraction gives $3VW$ since $\sum v_i=0$. Every entry of the displayed vector including its factor $V/2$ is therefore a polynomial of degree six, also on the locus of ties.

