# [1988-24](../../../catalog/1988/1988-24.json) · Two contractions at a distinguished line

**29 December 2026, candidate upper bounds.** For quaternionic Hermitian matrices I obtain at most \(107\) real polynomial squares in size four. The bound does not settle the minimum. It uses the spectral tensors of [15-three](../proofs/15-three.md), which also improve the quaternionic size-three count in [12-arrow](12-arrow.md) from fifteen to the sharp thirteen. The key intermediate identity below works in all sizes. All quaternionic vector spaces use right scalars, and real matrix inner products are real traces of adjoint products.

## Two contractions in general size

For a spectral frame of rank-one projections \(P_i\), put \(p_i=e^*P_i e\) at a fixed unit vector \(e\), and \(v_i=P_i e-p_i e\). Use \(Y_i\) for the traceless part of the compression of \(P_i\) to \(e^\perp\). Thus \(v_i^*v_j=p_i\delta_{ij}-p_i p_j\). Put
\[
 M=\{x\in\mathbb R^n:\ \sum x_i=\sum p_i x_i=0\},\qquad
 T=\iota_p\iota_{\mathbf1}(e_1\wedge\cdots\wedge e_n),
\]
where the \(e_i\) in this exterior product are standard real coordinate vectors. For nonconstant \(p\), \(T\) spans the top exterior power of \(M\). Put \(Y_x=\sum x_iY_i,\ v_x=\sum x_i v_i\). On \(M\), the spectral combination \(\sum x_iP_i\) has top entry zero and remaining blocks \(v_x,v_x^*,Y_x\). Hence on this subspace the Gram forms of \(v\) and \(Y\) are the compressions of \(D=\operatorname{diag}(p_i)\) and \(I-2D\), respectively.

Let \(F_j\) be the component with \(j\) vector slots after mapping \(T\) by \(x\mapsto (Y_x,v_x)\) into the exterior power of the real orthogonal sum. With \(e_k(p)\) the elementary symmetric functions,
\[
 m_r=[u^r]\sum_j(2+u)^j\|F_j\|^2
 =(n-r-1)e_{r+1}(p)-n(r+2)e_{r+2}(p)
 \quad(0\le r\le n-2).
\]
Indeed the generating polynomial is the squared norm of \(T\) in the Gram form \(I+uD\). In the standard basis this is
\(\sum_{i<j}(p_i-p_j)^2\prod_{k\ne i,j}(1+up_k)\).
For each \(r\)-subset with weight the product of its \(p_i\), sum squared differences over the remaining indices. The pure squares give \((n-r-1)(e_{r+1}-(r+2)e_{r+2})\) in total, the mixed terms \(-2\binom{r+2}2e_{r+2}\). This proves the formula also at constant \(p\).

Now \(e_n=\|v_1\wedge\cdots\wedge v_{n-1}\|^2\) by the Gram determinant, since \(\sum p_i=1\). Thus \(1=e_1\) is a positive combination of the \(m_r\) and \(e_n\) by recursion. Multiplication of the vectors by the real Vandermonde \(V\) makes them polynomial. Indeed \(V P_1\wedge\cdots\wedge P_n=I\wedge A\wedge\cdots\wedge A^{n-1}\), and the contractions are with real trace and evaluation at \(e\). For the last wedge apply the vector projection after contracting with trace, dividing by \(\pm n\) since \(\sum v_i=0\). Thus the naive count is at most
\(\binom{2n^2-n-2}{n-2}+\binom{4n-4}{n-1}\)
by adding the dimensions of the vector and traceless-block spaces. The same identity works with other division algebras and their corresponding dimensions.

## Size four

Write \(T=x\wedge y\). At \(T=0\) the identities involving its components extend by continuity. Up to a uniform exterior sign convention we have
\[
 F_0=Y_x\wedge Y_y,\quad F_1=Y_x\otimes v_y-Y_y\otimes v_x,\quad
 F_2=v_x\wedge v_y,\qquad
 3=m_0+4m_1+48m_2+768e_4
  =\|F_0\|^2+6\|F_1\|^2+68\|F_2\|^2+768e_4 .
\]
Commutativity of the two spectral combinations gives
\[
 [Y_x,Y_y]=-v_x v_y^*+v_y v_x^*,\qquad Y_xv_y=Y_y v_x.
\]
In a quaternionic orthonormal basis of \(e^\perp\) all the \(v_i\) have real coordinates and the \(Y_i\) are real symmetric. For example choose phases of the spectral frame to make all components of \(e\) real, and complete this real vector to a real orthonormal basis. This choice only verifies identities, and does not enter any polynomial map below.

### Packing the mixed tensor and last wedge into 28 coordinates

View \(e^\perp=\mathbb H^3\) as a complex six-space using a fixed right imaginary unit \(\iota\). Let \(J\) be right multiplication by a perpendicular unit imaginary quaternion, an antiunitary map. In a quaternionic orthonormal basis \(f_i\), put \(\omega=\sum f_i\wedge Jf_i\) in the complex exterior square. This bivector is independent of the basis, since it is half the sum of \(g_i\wedge Jg_i\) over an orthonormal complex basis. For Hermitian \(Y\) let \(L(Y)\) be half the infinitesimal action of \(Y\) on \(\omega\), applying \(Y\) in each slot and adding. In the real frame above \(L(Y)=\sum Y_{ij} f_i\wedge Jf_j\).

Use the complex three-vectors
\[
 G=L(Y_x)\wedge v_y-L(Y_y)\wedge v_x,\qquad
 H=v_1\wedge v_2\wedge v_3 .
\]
Their construction is real-linear on the respective exterior tensors. They are orthogonal since in the real frame exactly one slot of \(G\), and none of \(H\), is in \(J\operatorname{span}_{\mathbb C}\{f_i\}\). Both are perpendicular to \(\omega\wedge\mathbb C^6\): for \(G\) the contraction is zero by trace zero and \(Y_xv_y=Y_yv_x\), and for \(H\) it is immediate. This leaves \(\binom63-6=14\) complex dimensions, since the six wedged basis vectors are linearly independent. We have \(\|H\|^2=e_4\), and
\[
 \|G\|^2=\|F_1\|^2-2\|F_2\|^2 .
\]
Indeed in the real frame antisymmetrizing the two \(f\)-indices subtracts
\(\|Y_x v_y\|^2+\|Y_y v_x\|^2-2\langle Y_x v_x,Y_y v_y\rangle\)
from the tensor norm squared. The two commutation identities evaluate this subtraction to \(2\|F_2\|^2\). Thus \(\sqrt6 G+\sqrt{768}H\) supplies both terms at the cost of raising the coefficient of \(\|F_2\|^2\) to 80.

### The two remaining tensors

Let \(\mathcal Y=\operatorname{Herm}_0(3,\mathbb H)\), real dimension 14, and let \(C:\Lambda^2\mathcal Y\to\mathfrak{sp}(3)\) denote the commutator into skew-Hermitian matrices with real Frobenius norm. Then \(CC^*=4I\). Indeed for skew-Hermitian \(D\),
\[
 \|C^*D\|^2=\tfrac12\sum_{E}\|[D,E]\|^2
\]
over an orthonormal basis of \(\mathcal Y\), by trace cyclicity for real parts. Diagonalize \(D\) unitarily with imaginary diagonal entries \(\iota d_i\). Each off-diagonal pair contributes \(4(d_i^2+d_j^2)\) before the factor one half, by taking its four quaternionic coordinate units, two commuting and two anticommuting with \(\iota\). Diagonals contribute zero. For the diagonalization, a complex unit eigenvector of the anti-Hermitian operator on the underlying complex space has a quaternionic line invariant under \(D\), and one iterates on its orthogonal complement.

Let \(K=I-C^*C/4\) project to the kernel, of dimension \(91-21=70\). Then
\[
 \|KF_0\|^2=\|F_0\|^2-\tfrac12\|F_2\|^2.
\]
Set \(W=v_x\iota v_y^*-v_y\iota v_x^*\). This is a real-linear image of \(F_2\), in \(\mathcal Y\) for these inputs, with \(\|W\|^2=2\|F_2\|^2\). In the real frame it is imaginary skew-symmetric as an array, hence perpendicular to \(Y_x,Y_y\), and commutes with \(CF_0\) since it is a scalar imaginary multiple of the same real skew matrix.

Fix \(Z=\operatorname{diag}(2,-1,-1)/\sqrt6\) in a fixed quaternionic basis. Then \(KF_0\) and \(K(W\wedge Z)\) are perpendicular. Before projection this follows from \(W\perp Y_x,Y_y\), and the removed components are perpendicular since \(\langle CF_0,[W,Z]\rangle=0\) by commutation. Also
\[
 \|K(W\wedge Z)\|^2+\langle W,Z\rangle^2+
 \tfrac14\|[W,Z]\|^2=\|W\|^2 .
\]
The commutator with this fixed \(Z\) takes values in a space of real dimension eight by its repeated diagonal entries. With \(c=\sqrt{161}/2\), the squared norms of the four vectors
\[
 KF_0+cK(W\wedge Z),\qquad
 c\langle W,Z\rangle,\qquad
 \tfrac c2[W,Z],\qquad
 \sqrt6G+\sqrt{768}H
\]
sum to 3, since \(2c^2=80+1/2\). Multiplying by \(V/\sqrt3\) gives the discriminant in \(70+1+8+28=107\) real polynomial squares. All the contractions used here are fixed real-linear operations on the exterior tensors, so the only basis changes are in verifying norms.
