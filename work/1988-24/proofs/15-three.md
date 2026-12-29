# [1988-24](../../../catalog/1988/1988-24.json) · Size three over the complex numbers and quaternions

**29 December 2026. Candidate proof.** For $F=\mathbb C,\mathbb H$ of real dimension $d=2,4$, the discriminant of a three-by-three Hermitian matrix is a sum of $3d+1$ real polynomial squares. Together with the normal bundle argument this gives exact minima seven and thirteen respectively, including formal and convergent series at a scalar matrix. This concerns the three eigenvalues over $F$ and uses right vector spaces. It leaves larger sizes undecided. For comparison [Domokos, Corollary 7.3](https://arxiv.org/pdf/1301.7215#page=15) yields twenty real squares for complex size three. The construction below uses an alternating spectral tensor and a fixed imaginary unit. I have no priority claim.

## Compressing the alternating tensor

Fix a unit vector $e$ and split $F^3=eF\oplus e^\perp$. Given a spectral frame of rank-one orthogonal projections $P_1,P_2,P_3$, put
$$
 p_i=e^*P_i e,\qquad v_i=P_i e-p_i e,\qquad
 S=\sum_{\rm cyc}p_i(P_j-P_k)=
 \begin{pmatrix}0&b^*\\ b&B\end{pmatrix}.
$$
Here $\sum p_i=1$, $\sum v_i=0$, and $B$ is traceless Hermitian on $e^\perp$. Write $s_2=\sum_{i<j}p_ip_j$ and $s_3=p_1p_2p_3$. The eigenvalues of $S$ are the cyclic differences $p_k-p_j$. Therefore
$$
 |b|^2=\sum_{\rm cyc}p_i(p_k-p_j)^2=s_2-9s_3,\qquad
 \|B\|^2=\sum_{\rm cyc}(p_k-p_j)^2-2|b|^2=2-8s_2+18s_3
$$
for the real Frobenius norm.

Fix an imaginary unit $i\in F$. Define
$$
 W=v_2 i v_1^*-v_1 i v_2^*.
$$
The Gram matrix $v_j^*v_k=\delta_{jk}p_j-p_jp_k$ is real. In an orthonormal basis of $e^\perp$ obtained by Gram–Schmidt from independent members of the $v_j$, with arbitrary completion, all $v_j$ have real coordinates. If $p_1p_2p_3>0$, each $P_j=(P_j e)(P_j e)^*/p_j$ has real coordinates in this extended frame. Thus $B$ is real symmetric and $W$ is imaginary skew-symmetric as an array, Hermitian and traceless, and perpendicular to $B$. Indeed $W$ has off-diagonal entries $\pm i\det(v_1,v_2)$, giving
$$
 \|W\|^2=2\det(v_j^*v_k)_{1\le j,k\le2}=2s_3.
$$
If some $p_j=0$ this same determinant vanishes and $W=0$, so perpendicularity still holds. This handles noncommutativity without using the cyclicity of a quaternionic trace. We obtain
$$
 \|B+\sqrt{27}\,W\|^2+8|b|^2=2.
$$

To see polynomiality let $L=P_1\wedge P_2+P_2\wedge P_3+P_3\wedge P_1$ in the exterior square over the reals of the Hermitian matrices. Its contraction with the functional $p(P)=e^*Pe$ equals $S$. Under the real-linear map sending
$$
 P\wedge Q\longmapsto (v(Q)i v(P)^*-v(P)i v(Q)^*)/3,
 \quad v(P)=Pe-p(P)e,
$$
its image is $W$ by $\sum v_j=0$. For $A=\sum\lambda_jP_j$ and $V=\prod_{j<k}(\lambda_k-\lambda_j)$ we have
$$
 VL=\iota_{\operatorname{tr}}(I\wedge A\wedge A^2)
$$
by the Vandermonde determinant and $\operatorname{tr}P_j=1$. Thus $V(B+\sqrt{27}W)/\sqrt2$ and $2Vb$ are real cubic polynomial vectors, even when eigenvalues coincide. Their squared norms sum to $V^2$ and their real coordinate dimensions in orthonormal bases are $d+1$ and $2d$.

## Matching lower bound and local implications

Here is a check directly over $FP^2$ of the lower bound for size three. The double-eigenvalue locus contains the projectors onto lines $L$, with kernel $E=L^\perp$. The normal directions $T=\operatorname{Herm}_0(E)$ have dimension $d+1$. At such a projector each polynomial square summand vanishes and the quadratic leading term along $X\in T$ is $2\|X\|^2$ for the discriminant. Thus the differentials together embed $T$ in a trivial real bundle of rank the number of squares. Pull back to the full ordered flag by splitting $E=L_1\oplus L_2$. This pullback is injective on mod-two cohomology by the projective bundle formula. Then $T$ splits into one trivial line plus $\operatorname{Hom}_F(L_1,L_2)$, whose total Stiefel–Whitney class is $1+x_1+x_2$, with $x_j=w_d(L_j)$. Indeed over the product of two universal projective spaces the sole possible positive degree is $d$ and restriction to either factor gives the tautological class, using adjunction for the reversed Hom. As $L\oplus L_1\oplus L_2$ is trivial, $x_1+x_2=w_d(L)=x$. Hence on $FP^2$ a complement has class $1+x+x^2$ and rank at least $2d$ since $x^2\ne0$.

At a scalar matrix take the lowest homogeneous parts of any series identity. No cancellation of a nonzero initial sum of real squares is possible, so this gives the same minimum. In the local notation of the [team draft](../paper.tex), when the greatest multiplicity is three and another eigenvalue is repeated, the bound $4d$ is attained over $\mathbb C$ by multiplying the three- and seven-coordinate vectors in the octonions, with any fixed bracketing. Over $\mathbb H$ one triple and arbitrarily many doubles likewise attain sixteen by starting in $\mathbb O\oplus\mathbb O$ and multiplying both components by the same padded five-coordinate vector at each step. This last argument does not cover two quaternionic triples.
