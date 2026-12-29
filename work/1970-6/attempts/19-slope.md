# [1970-6](../../../catalog/1970/1970-6.json) · Exact linear slope for unrestricted steady fields

29 December 2026 UTC. Candidate theorem using only the index identity (4) from [19-weyl](19-weyl.md). This identifies the finite linear limit in [19-morse-count](19-morse-count.md) and its extensions, and also applies to arbitrary smooth steady Euler flows on connected closed oriented Riemannian surfaces.

For smooth complex divergence-free spatial fields define
\[
 D_\omega Y=i\omega Y+[X,Y],\qquad
 Q_\omega(Y)=\|D_\omega Y\|_2^2+
      \operatorname{Re}\int dX^\flat(Y,\overline{D_\omega Y})\,d\mu .
\]
Let \(k(\omega)\) be the strict negative index over complex linear subspaces, allowing infinity. Write \(N(T)\) for the number of times in \((0,T)\) conjugate to zero with real multiplicity. Then
\[
 \boxed{\quad \lim_{T\to\infty}\frac{N(T)}T
 =\sup_{T>0}\frac{N(T)}T
 =\frac1{2\pi}\int_{\mathbb R} k(\omega)\,d\omega
 \ \in [0,\infty]. \quad}                                           \tag{1}
\]
In particular the integral is positive exactly when conjugate times occur. The statement uses the full spatial field, so no requirement on the harmonic sector, spectrum of stream transport or critical points is needed.

**Finite approximations.** For a complex spatial subspace \(V\) of finite dimension \(d\) put \(k_V(\omega)=\operatorname{ind}(Q_\omega|_V)\) and \(a_V=(2\pi)^{-1}\int k_V\). This is a finite integral. The form matrix is a Hermitian quadratic polynomial with positive definite leading coefficient. Its determinant has at most \(2d\) zeros and the index is constant between them and zero for large \(|\omega|\).

Choose nested \(V_j\) with union dense in the smooth divergence-free fields in the \(H^1\) norm, using separability. Then \(k_{V_j}\uparrow k\) pointwise, since each finite negative tuple remains negative on sufficiently close approximation by continuity in \(H^1\). Thus \(k\) is measurable (also lower semicontinuous) and monotone convergence applies.

**Grid estimate.** Write \(N_V(T)\) for the complex index on time \(H^1\) paths with values in \(V\) and zero endpoints. We claim the sharp uniform bounds up to dimension cost
\[
                    T a_V-d\ \le\ N_V(T)\ \le\ T a_V .                \tag{2}
\]
Indeed relax the endpoints to \(y(T)=e^{i\varphi}y(0)\) for any fixed \(\varphi\). This adds precisely \(d\) complex dimensions to the domain. In the relaxed space expansion on the shifted grid \(\omega=(2\pi j+\varphi)/T\) diagonalizes the form in time, by Parseval on ordinary periodic paths after removing the common phase \(e^{i\varphi t/T}\). The index is exactly the finite sum \(\sum_j k_V((2\pi j+\varphi)/T)\), hence lies between \(N_V(T)\) and \(N_V(T)+d\). Average over \(\varphi\) to obtain (2).

By complexification of the strict real index, \(N_V(T)\le N(T)\). Here finite-dimensional paths are approximable by smooth compactly time-supported paths in their time Sobolev norm, so smooth test conventions make no difference. Conversely \(N_{V_j}(T)\uparrow N(T)\). Indeed take any finite smooth compactly time-supported negative tuple from the index identity. Its spatial \(H^1\) orthogonal projections to the nested spaces converge together with the time derivatives in spacetime \(L^2_t H^1_x\) by dominated convergence. This implies convergence of the index matrix. Thus passing to the limit in the upper estimate of (2) gives the upper bound for every \(T\). The lower estimate gives \(\liminf N(T)/T\ge a_{V_j}\) for each fixed \(j\), proving (1).

In particular (2) supplies convergent lower estimates for the integral from any nested dense smooth spatial family and the finite-time bound \(N(T)\ge\sup_V(Ta_V-\dim V)\). The formula is quantitative even when no finite separating collection of angular modes exists. It does not make the full spatial sign problem finite.
