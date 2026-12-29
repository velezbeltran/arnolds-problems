# [1970-6](../../../catalog/1970/1970-6.json) · Universal quadratic upper bound for the conjugate-time count

29 December 2026. Candidate theorem. Let \(X\) be a smooth steady Euler velocity on a connected closed oriented Riemannian surface. Let \(\zeta\) be its scalar vorticity and \(N(T)\) the number of positive times before \(T\) conjugate to zero, counted with real multiplicity as in [19-weyl](19-weyl.md). There is no assumption of a stream for \(X\), periodicity or nondegeneracy of any critical set. With ordinary area \(d\mu\),
\[
 \boxed{\quad N(T)=O(T^2),\qquad
      \limsup_{T\to\infty}\frac{N(T)}{T^2}
        \ \le\ \frac{(2+\sqrt2)^2}{8\pi}\int |d\zeta|^2\,d\mu .\quad} \tag{1}
\]
The growth exponent is sharp by rigid rotation, but the numerical constant here is not proposed as optimal. We give also a bound valid at finite durations. The proof uses the polar decomposition of differentiation along vorticity levels. Its unitary transport avoids any bound on the distortion of the actual particle motion.

## Harmonic fields cost only linear dimension

Write \(D=\partial_t+[X,\cdot]\) on vector fields, \(J\) for oriented quarter turn and
\[
   \kappa(Y,Z)=\int dX^\flat(Y,Z)\,d\mu,\qquad
   I(Y)=\int_0^T \|DY\|_2^2+\kappa(Y,DY)\,dt .
\]
By (2)–(4) of 19-weyl, valid up to that step for arbitrary steady flows, \(N(T)\) is the strict negative index of this form on smooth endpoint-zero divergence-free fields. In particular it suffices to bound dimensions of finite-dimensional negative spaces of smooth tests. We have
\[
  \tfrac{d}{dt}\kappa(Y,Z)=\kappa(DY,Z)+\kappa(Y,DZ)
\]
since \(dX^\flat=\zeta\,d\mu\) is flow invariant.

Write \(Y=Y_0+H\), with \(H\) its harmonic part and \(Y_0=J\nabla f\), where \(f\) is mean-zero. Every bracket of divergence-free fields is a stream field, by Cartan's formula for contraction with area. Thus \(H'\) is the harmonic projection of \(DY\). Let \(w=DY_0\), also a stream field. Fix \(0<\eta<1\). Impose \(H=0\) at the interior nodes of a uniform time mesh with at most \(\lceil T/h\rceil\) steps of length at most \(h\), choosing \(h>0\) small depending only on \(X,g,\eta\). With spacetime norms,
\[
 \|H\|\le h\|DY\|,\qquad \|DH\|\le(1+C h)\|DY\|,\qquad
 \|w\|\le(1+C h)\|DY\|.
\]
Indeed \([X,\cdot]\) is bounded on the finite harmonic space into spatial \(L^2\), and \(w=(1-\Pi_{\rm harm})DY-[X,H]\). By the derivative identity above, the integrated difference of the skew terms is
\[
            \int_0^T 2\kappa(H,w)+\kappa(H,DH)\,dt ,
\]
of size \(O(h)\|DY\|^2\). Hence on this restricted subspace
\[
              I(Y)\ge (1-\eta)\|w\|^2+
                                 \int_0^T\kappa(Y_0,w)\,dt .          \tag{2}
\]
This costs at most \(b_1(M)T/h\) dimensions. On a sphere one can take \(\eta=0\) directly, without mesh conditions.

## A transported square root

On mean-zero scalar \(L^2\) let \(\Lambda=(-\Delta)^{1/2}\) and \(M=J\nabla\zeta\cdot\nabla\), the skew-adjoint generator of the area-preserving vorticity-level flow (we now use \(M\) for this operator). Write \(M=S|M|\) with \(S\) skew-adjoint of norm at most one. Since the steady flow \(\phi_t\) preserves both area and \(\zeta\), it preserves \(J\nabla\zeta\), so scalar pullback \(U_t v=v\circ\phi_t\) commutes with both factors by the unitary group calculus. All these operators preserve real functions. Write
\[
                 C=|M|^{1/2}\Lambda^{-1}.
\]
For singular values in decreasing order, with \(\lambda_j\) the positive Laplace eigenvalues in increasing order, one has
\[
          s_j(C)^2\le\|d\zeta\|_\infty/\sqrt{\lambda_j}.
\]
Indeed \(\|Cv\|^2\le\|M\Lambda^{-1}v\|\|\Lambda^{-1}v\|\), and on the complement of the first \(j-1\) harmonics use the spectral gap and \(\|M\Lambda^{-1}v\|\le\|d\zeta\|_\infty\|v\|\). This proves compactness and \(s_j(C)^2=O(j^{-1/2})\) by ordinary Laplace Weyl asymptotics. All operator statements may equivalently use complexifications, retaining the same singular counts.

Now \(w=J\nabla g\) for \(g=(\partial_t+X)f\) and \(u=\Lambda g\) satisfies \(\|u\|=\|w\|\). The cyclic bracket identity gives
\[
 \kappa(Y_0,w)=\langle M f,g\rangle
        =\langle S U_t|M|^{1/2}f,U_t C u\rangle .
\]
Since \(\partial_t(U_t f)=U_t g\) and \(f(0)=0\), the integrated skew term is exactly
\[
         \int_{0<s<t<T}\langle S U_s C u(s),U_t C u(t)\rangle\,ds\,dt .
                                                                        \tag{3}
\]
These operations on smooth streams are legitimate since the differential generator acts as the indicated vector field there and convergence in \(H^1\) implies convergence in the square-root graph norm. We can now drop any terminal constraint on \(u\) for an upper bound.

## The dyadic triangle

Put \(\beta_j=s_j(C)^2\) and define
\[
 d=\sup_{k\ge1} k^{-1/2}\sum_{j=1}^k\beta_j,\qquad
 d_\infty=\limsup_{k\to\infty} k^{-1/2}\sum_{j=1}^k\beta_j .
\]
Both are finite. For a compact operator \(R\) write \(\sigma_k(R)=\sum_{j\le k}s_j(R)\). We use the elementary variational formula for these sums, the maximum absolute summed pairing between two orthonormal \(k\)-tuples, obtained by singular decomposition and Cauchy. In particular they are subadditive. For a time interval \(I\) let
\[
         B_I u=\int_I U_s C u(s)\,ds,\qquad
         B_I B_I^*=\int_I U_s CC^*U_s^*\,ds .
\]
The latter integral is norm continuous in its integrand by compactness and strong continuity, so \(B_I\) is compact. Its squared singular values satisfy
\(\sigma_k(B_I B_I^*)\le |I|\sum_{j\le k}\beta_j\).

For \(q=0,1,\dots\) split the time interval into \(2^q\) equal intervals \(I\), each with first and second halves \(I_-,I_+\). In (3) the rectangles \(I_-\times I_+\) form an almost everywhere disjoint decomposition of the triangle over all levels. One rectangle gives the operator
\[
                    R_I=B_{I_+}^* S B_{I_-}
\]
on spacetime scalar inputs. Then
\[
   \sigma_k(R_I)\le
   \sqrt{\sigma_k(B_{I_+}B_{I_+}^*)\sigma_k(B_{I_-}B_{I_-}^*)}
              \le (T/2^{q+1})\sum_{j\le k}\beta_j .
\]
Use Cauchy on the summed pairing of any two orthonormal tuples. At a fixed level the blocks have pairwise orthogonal input supports and pairwise orthogonal output supports. Thus \(R_q=\sum_I R_I\) has the union of the block singular values and
\[
             \sigma_k(R_q)\le (T/2^{q+1})\,d\,2^{q/2}\sqrt k
\]
by splitting \(k=\sum_I k_I\) and bounding \(\sum_I\sqrt{k_I}\). Consequently \(R=\sum_qR_q\) converges in operator norm to a compact operator giving exactly (3) as \(\langle Ru,u\rangle\). For the latter identity one can first truncate the rectangles, using dominated convergence for the time integral. We have
\[
 \frac{\sigma_k(R)}{T\sqrt k}\le (1+1/\sqrt2)d,\qquad
 \limsup_{k\to\infty}\sup_{T>0}\frac{\sigma_k(R)}{T\sqrt k}
                    \le(1+1/\sqrt2)d_\infty .                         \tag{4}
\]
For the second bound first retain finitely many levels and use
\(\sum_{j\le l}\beta_j\le (d_\infty+\epsilon)\sqrt l+C_\epsilon\)
for each block. At these levels the constant errors after normalization vanish uniformly in \(T\) as \(k\to\infty\). The remaining levels have uniformly small geometric tail.

On the intersection of any negative space with the mesh constraints the map to \(u\) is injective by (2). If the intersection has positive dimension \(k\), choose an orthonormal basis of its image. Summing (2) gives
\[
                    (1-\eta)k < \sigma_k(R).
\]
Thus at finite times
\[
        N(T)\le b_1(M_{\rm surface})T/h+
             \left(\frac{(1+1/\sqrt2)d}{1-\eta}\right)^2 T^2 .
\]
Applying (4) along unbounded dimensions and letting \(\eta\downarrow0\) gives
\(\limsup N(T)/T^2\le(1+1/\sqrt2)^2d_\infty^2\).

## An integral constant

For \(\epsilon>0\) the positive elliptic operator
\(L_\epsilon=M^*M+\epsilon(-\Delta)+\Pi_{\rm const}\)
on the whole scalar space dominates \(M^*M\) in the quadratic-form sense, since its form domain is \(H^1\) and \(M\) on this domain acts by the indicated derivative. Thus by operator monotonicity of the square root
\[
             C^* C\ \le\ \Lambda^{-1}L_\epsilon^{1/2}\Lambda^{-1}
\]
on mean-zero functions. For example, the square-root inequality follows by integrating the resolvent inequalities for \(A(A+t)^{-1}=1-t(A+t)^{-1}\) against \(t^{-1/2}\,dt/\pi\); the resolvent order follows by quadratic minimization.

The right side, extended by zero on constants, is a classical order \(-1\) operator by the standard elliptic complex powers theorem, with principal symbol
\(\sqrt{|d\zeta(J\xi^\sharp)|^2+\epsilon|\xi|^2}/|\xi|^2\).
The [Birman–Solomyak formula, Ponge Theorem A (1.1)](https://arxiv.org/pdf/2612.02054#page=2) and positive min-max comparison give
\[
 \limsup_{j\to\infty}\sqrt j\,\beta_j
       \le \left(\frac1{8\pi^2}\int_{S^*M_{\rm surface}}
                         |d\zeta(J\xi^\sharp)|^2+\epsilon
                             \,d\mu\,d\theta\right)^{1/2}.
\]
Let \(\epsilon\downarrow0\) and sum \(j^{-1/2}\) to get
\(d_\infty\le 2(\int |d\zeta|^2\,d\mu/(8\pi))^{1/2}\).
This gives (1). This last use of elliptic powers concerns only strictly elliptic majorants. It does not require the modulus of the vorticity derivative itself to be a classical pseudodifferential operator.

