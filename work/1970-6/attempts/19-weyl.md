# [1970-6](../../../catalog/1970/1970-6.json) · A Weyl law for conjugate times of periodic particle motions

29 December 2026. Candidate theorem for the variational equation. Take a smooth stationary Euler field \(X\) on a connected closed oriented Riemannian surface \(M\). Suppose that its flow satisfies \(\phi_P=\mathrm{id}\) for some \(P>0\). **The flow need not be isometric.** Write \(dX^\flat=\zeta\,d\mu\), \(d\mu\) being the metric area. Let \(N(T)\) count times in \((0,T)\) conjugate to zero, with the real dimensions of the spaces of Jacobi fields vanishing at those two times as multiplicities. Then
\[
 \boxed{\displaystyle
  \lim_{T\to\infty}\frac{N(T)}{T^2}
    =\frac1{192\pi^2}\int_M\int_{S_x M}
      |d\zeta_x(e)|^2
       \left(\frac1P\int_0^P\frac{dt}{|D\phi_t(x)e|^2}\right)^2
              d\theta(e)\,d\mu(x) .}                               \tag{1}
\]
The angular measure on unit tangent vectors has mass \(2\pi\). The limit is positive unless \(\zeta=0\), in which case there are no conjugate times. The same limit holds on including \(T\). For isometric motions the right hand side is \(\int|d\zeta|^2 d\mu/(192\pi)\), also an upper bound in general. Equality holds precisely when the motion is isometric on the open set \(d\zeta\ne0\).

This is a statement about periodicity of the entire particle motion, not just closed streamlines with varying periods. Examples with varying speed on the trajectories are given at the end.

## Counting by index, including smoothness

Let \(\mathcal H\) be the real \(L^2\) space of divergence-free vector fields, \(\Pi\) the orthogonal projection onto it, and \(J\) the positive quarter turn. Put
\[
 K=\Pi\zeta J\Pi,\qquad
 G(t)=\Pi (D\phi_t)^*D\phi_t\Pi\big|_{\mathcal H},
 \qquad A=\frac1P\int_0^P G(t)^{-1}\,dt .
\]
All operators here act on \(\mathcal H\) unless otherwise indicated. In particular \(K\) is skew-adjoint, and \(G(t),A\) are positive with bounded inverses. For an Eulerian variation \(Y\) use \(y=(\phi_{-t})_*Y\); then \(y'=(\phi_{-t})_*(Y_t+[X,Y])\). The area form and vorticity are invariant, so by [19-storage](19-storage.md) the index is
\[
        I_T(y)=\int_0^T \langle G(t)y',y'\rangle+
                                      \langle K y,y'\rangle\,dt .    \tag{2}
\]
In these variables the tangent vector along the fluid trajectory is \(D\phi_t\,y(t)\). Thus smooth fixed-endpoint tests correspond in both directions. The gyroscopic term uses \(dX^\flat(Y,Y_t+[X,Y])\) and its invariance, without an isometry assumption.

Here are the spatial operator facts we need. We use ordinary classical pseudodifferential calculus on the closed surface. The Hodge projection is order zero with symbol projection onto the line normal to \(\xi^\sharp\) at a nonzero cotangent vector \(\xi\), from \(\Pi=1-\nabla\Delta^{-1}\operatorname{div}\) with inverse on mean-zero functions. Extend \(G(t)\) by the identity on \(\mathcal H^\perp\). It is elliptic of order zero, with principal eigenvalue
\[
                        g_t(x,\xi)=|D\phi_t(x)e|^2,\qquad
                        e=J\xi^\sharp/|\xi|
\]
on the transverse line. Its inverse is also of order zero, with reciprocal symbol there, smoothly in \(t\) on compact intervals. This follows by the elliptic parametrix with smooth parameter, since coercivity and elliptic regularity give bounded exact inverses at all Sobolev orders; the parametrix error composed with the inverse is smoothing. Thus the same calculus gives ellipticity of \(\int_0^T G(t)^{-1}dt\) for every \(T>0\), whether or not a multiple of \(P\).

Further \(K\) has order \(-1\) and principal symbol \(-i\, d\zeta_x(e)/|\xi|\) on the transverse line, zero on its orthogonal complement. In fact \(\operatorname{curl}(\zeta J V)=\operatorname{div}(\zeta V)=d\zeta(V)\) for divergence-free \(V\). Recover the divergence-free part using \(J\nabla\Delta^{-1}\) on this curl, up to projection of \(\zeta J V\) on smooth harmonic fields, a smoothing operator. This proves the formula and compactness.

On \(H^1_0([0,T];\mathcal H)\) the form (2) is a compact perturbation of a positive isomorphism. Indeed \(y\mapsto Ky\) into time \(L^2\) is compact by spatial finite-rank approximation and scalar time compactness. Its nullspace (kernel of the polarized form) solves
\[
                      G(t)y'(t)+K y(t)=v,\qquad v\in\mathcal H       \tag{3}
\]
by integration against tests. In particular
\[
             \left(\int_0^T G^{-1}\right)v=\int_0^T G^{-1}K y .
\]
This gains one spatial derivative on \(v\), then on \(y\) by (3) and the zero initial condition, and iterates to every order. The equation now gives smoothness in time as well. Consequently this kernel is precisely the smooth two-zero Jacobi fields: for smooth fields the polarized index is the weak Jacobi equation, by integration by parts and nondegeneracy of the metric on smooth tangent tests. Smooth spatial and temporal tests are dense in our Hilbert path space. The same reasoning gives identical multiplicities if using Sobolev Jacobi fields in the group manifolds of [the paper](../paper.tex).

We detail the crossing argument because counting on an infinite dimensional path space requires control of the other directions. Rescale every interval to \([0,1]\). The resulting forms are smooth in \(T>0\) in bounded form norm; explicitly the kinetic term has coefficient \(G(Ts)/T\), the skew term is unchanged. For small \(T>0\) they are positive coercive by Poincaré. The derivative at \(T\) on a kernel vector represented by \(y\) in original time is
\[
                    -\langle G(T)y'(T),y'(T)\rangle<0
\]
for nonzero \(y\). Indeed differentiate \(I_{T+h}(y(T\,\cdot/(T+h)))\) at \(h=0\). The upper-limit term is the positive kinetic term at \(T\); the interior first variation is the boundary pairing of \(2Gy'+K y\) against the variation \(-t y'(t)/T\), giving minus twice that term. If \(y'(T)=0\) then \(v=0\) and (3) yields \(y=0\). The orthogonal complement of the finite kernel is invertible for the representing self-adjoint Fredholm operator there and stays invertible as a compressed block nearby. Completing the square in that block leaves a finite kernel block with the derivative just computed since the off-diagonal blocks vanish at the crossing. Hence each crossing is isolated and adds exactly its dimension to the negative index as the interval length increases past it. On a compact interval crossings are finite by openness of invertibility. This proves
\[
                              N(T)=\operatorname{ind} I_T           \tag{4}
\]
with strict negative index, excluding the right endpoint. This argument up to (4) works also for nonperiodic stationary fields on finite time intervals.

## Long intervals and the harmonic mean

For a skew compact spatial operator \(S\), a coefficient \(b>0\), and positive kinetic tensor \(D(t)\), denote by \(n(D,b,S)\) the negative index of (2) with \(G\) replaced by \(bD\) and \(K\) by \(S\), on the same interval. If \(D\) is constant, put \(B=D^{-1/2}S D^{-1/2}\), and let \(\mathcal N_B(u)\) count singular values strictly larger than \(u\), with multiplicity. Then
\[
                   n(D,b,S)=\sum_{j\ge1}\mathcal N_B(2\pi b j/T).
                                                                    \tag{5}
\]
Indeed set \(q=D^{1/2}y\). The integrand is
\(b\|q'+Bq/(2b)\|^2-\|Bq\|^2/(4b)\). Multiplication by \(e^{tB/(2b)}\) removes the skew term in the square, preserving endpoints, and the Dirichlet sine basis gives (5). In particular for finite rank \(F\), \(n(G,b,\pm F)=O_{F,b}(T)\) by uniform coercivity and (5) with a scalar kinetic coefficient.

Fix \(0<\eta<1/4\), and split \(K=S+F\) into a skew remainder of arbitrarily small norm and a skew finite-rank part. The index of a sum of forms is at most the sum of indices by intersecting nonnegative subspaces. Hence
\[
 n(G,1+\eta,S)-n(G,\eta,-F)
 \le N(T)\le n(G,1-\eta,S)+n(G,\eta,F).                            \tag{6}
\]
We can thus assume the norm of the skew operator in the main term is as small as needed, at linear cost in \(T\) for fixed \(\eta\).

Take \(T=lP\) with \(l\) integral. Both kinetic tensors \(G(t)\) and \(D=A^{-1}\) are bounded below by a common \(c>0\). For a path \(y\) write \(y_j=y(jP),\ d_j=y_{j+1}-y_j\). Replacing the skew integral by
\(\sum_{0\le j<l}\langle S y_j,d_j\rangle\)
costs at most \(P\|S\|\int\|y'\|^2\) by Cauchy on each subinterval. Choose \(P\|S\|\le\eta c\), so this is absorbed by a change of \(\eta\) in the kinetic coefficient, for either tensor.

The form with replaced skew term and kinetic coefficient \(b>0\) has **the same index for both tensors**. With prescribed node values the minimum kinetic energy before multiplication by \(b\) is
\[
                       \frac1P\sum_j\langle A^{-1}d_j,d_j\rangle
\]
for both choices. For \(G\) this is achieved by \(y'=G(t)^{-1}A^{-1}d_j/P\) on the \(j\)-th step by periodicity, and for \(D\) by linear interpolation. The difference vanishes at the nodes and has no kinetic cross term with the minimizer. The decomposition is bounded and linear on this finite partition and the remaining directions are nonnegative. Comparing back with the original skew term therefore gives
\[
 n(A^{-1},1+3\eta,S)-O_\eta(T)
      \le N(T)\le n(A^{-1},1-3\eta,S)+O_\eta(T).                   \tag{7}
\]

## The spatial asymptotic

By finite rank interlacing, \(\mathcal N_{A^{1/2} S A^{1/2}}\) differs from \(\mathcal N_{A^{1/2} K A^{1/2}}\) by at most \(\operatorname{rank} F\) at each positive threshold. We claim
\[
 \lim_{u\downarrow0} u^2\mathcal N_{A^{1/2} K A^{1/2}}(u)
       =C=\frac1{8\pi^2}\int_M\int_{S_x M}
                   a(x,e)^2 |d\zeta_x(e)|^2\,d\theta\,d\mu,\qquad
 a(x,e)=\frac1P\int_0^P |D\phi_t(x)e|^{-2}dt .                       \tag{8}
\]
Indeed extend \(A\) by identity on \(\mathcal H^\perp\), so on the transverse line its principal symbol at unit cotangent vectors is \(a(x,e)\). Approximate the square root by real polynomials \(q\) uniformly on a compact positive interval containing both the spectrum and all principal eigenvalues. For \(q(A)Kq(A)\) the [Birman–Solomyak law, Ponge, Theorem A (1.1)](https://arxiv.org/pdf/2612.02054#page=2) for classical pseudodifferential operators of order \(-1\) gives (8) with \(a^2\) replaced by \(q(a)^4\). Namely the dimension is two, the nonzero symbol acts on just one unit line, and the coefficient is \(1/[2(2\pi)^2]\). Complexification preserves the real singular multiplicities. The full-space operators annihilate the gradient subspace. The singular values of \(q(A)Kq(A)\) lie between those of \(A^{1/2}K A^{1/2}\) times the squared reciprocal norm of \((q(A)A^{-1/2})^{-1}\) and times the squared norm of \(q(A)A^{-1/2}\), by the ideal inequality in both directions. Both factors tend to one, proving (8).

For fixed \(\eta\) the identical limit for \(S\) gives a bound \(C_\eta u^{-2}\) for its conjugated count for all \(u>0\). Thus (5) divided by \(T^2\) tends by dominated convergence to
\[
                 \frac{C}{4\pi^2 b^2}\sum_{j\ge1}j^{-2}
                     =\frac{C}{24 b^2}.
\]
Apply (7), then let \(\eta\downarrow0\). Monotonicity between successive multiples of \(P\) removes the restriction on \(T\) and also includes the right endpoint if desired. This proves (1). Nonconstant vorticity makes \(C>0\); constant vorticity must vanish by Stokes and (2) gives no crossings.

## Checks and examples

Jensen's inequality gives \(a^2\le P^{-1}\int_0^P |D\phi_t e|^{-4}dt\). For fixed \(t\) change variables to
\(x'=\phi_t x,\ e'=D\phi_t e/|D\phi_t e|\).
The angular Jacobian is \(|D\phi_t e|^{-2}\) by the unit determinant in orthonormal frames, and \(d\zeta_x(e)=|D\phi_t e|\,d\zeta_{x'}(e')\) by transport. Thus the upper bound for (1) is the integral of \(|d\zeta(e)|^2\) over the unit tangent bundle divided by \(192\pi^2\), as asserted. Equality forces \(|D\phi_t e|=1\) whenever \(d\zeta(e)\ne0\) by continuity and the value at \(t=0\). At a point of nonzero gradient this extends to all unit directions. The converse follows directly.

On the unit sphere at angular velocity one, \(\zeta=2z\) for height \(z\), giving \(N(T)\sim T^2/18\). This agrees with [Preston, Example 1](https://arxiv.org/pdf/2206.09537#page=9). For example in the explicit spectrum \(\pi j\,l(l+1)/m\), \(1\le m\le l,\ j\ge1\), include both real modes. At fixed \(j\) the normalized Riemann sum gives \(2\int_0^{1/(\pi j)}(r-\pi j r^2)dr=1/(3\pi^2 j^2)\), with \(O(j^{-2})\) domination.

For a nonisometric example take height \(s\), longitude \(\theta\) and orientation \(ds\,d\theta\). Use \(X=-\partial_\theta\), \(R=1-s^2\), \(A=R+\epsilon F(s)\cos\theta\), \(B=\epsilon F'(s)\sin\theta\), and metric \((1+B^2)A^{-1}ds^2+2B\,ds\,d\theta+A\,d\theta^2\), with \(F\) a smooth nonzero interior bump and \(\epsilon\) small nonzero. This metric is round near the poles, \(\zeta=-R'=2s\) is unchanged and Euler holds by simple connectivity. The speed varies on the bump. Here the constant in (1) is strictly smaller than \(\int|d\zeta|^2/(192\pi)=1/18\), since \(g^{ss}=A\) still has angular mean \(R\).

