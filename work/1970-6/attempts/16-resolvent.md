# [1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 · Quantitative compact-band test

**Partial result.** For the equal first modes \(H=\cos x+\cos y\), this is a sufficient finite-dimensional inequality for nonnegativity of the temporal index at any frequency \(\omega>0\). I have **not** proved the resulting matrix inequality for the intervening band in [the low/high frequency reduction](16-symmetric.md). The estimates quantify the cost of replacing the singular multiplier by a bounded one. All norms use normalized area on the \(2\pi\)-square. Use the notation and index equation (4) of that note, derived from [Le Brigant–Preston §2.3](https://arxiv.org/pdf/2304.05674v3#page=6).

## An explicit derivative bound

Write \(a=|H|/2,\ K=K(a),\ K_0=\pi/2,\ P=P(K,\theta)\) for position on the orbit. In each cell the area measure in these coordinates is a constant times \(m(K)dK\,d\theta\), \(m=K|da/dK|\). Then
\[
 \sum_n\int K(K-K_0)|h_n'(K)|^2\le36\|\nabla h\|_2^2,
 \tag{1}
\]
where all such sums include both cells with radial measure normalized as in Parseval. Indeed,
\[
 \pi/4\le -aK'(a)=
 \int_0^{\pi/2}\frac{\cos^2 v}{\sqrt{\cos^2 v+a^2\sin^2 v}}\,dv\le1.
\]
Integrate the derivative of \(\sin v\cos v/\sqrt{\cos^2 v+a^2\sin^2 v}\) to verify the equality. In particular \(K\le K_0+\log(1/a)\), and \(a\le |da/dK|\le4a/\pi\). Also \(K\sqrt a\le K_0\) by substituting \(q=\tan v\) in the defining integral for \(K\) and using \((1+q^2)(1+a^2q^2)\ge(1+aq^2)^2\).

On the first eighth of the positive orbit, \(0\le t\le s\), \(\cos s\cos t=a\). Set \(v=\sqrt{\cos^2 t-a^2}\). At fixed orbit time \(\tau\), implicit differentiation of \(\tau=\int_0^t(\cos^2 w-a^2)^{-1/2}dw\) gives
\[
 b=-\partial_a t=av\int_0^t(\cos^2 w-a^2)^{-3/2}dw,\qquad
 \partial_a s=-1/v+(a\tan t/v)b .
\]
Since \(v\ge\sqrt{a(1-a)}\) and \(t\le\arccos\sqrt a\),
\(0\le bv\le at/v\le1\) by \(z\le\tan z\). Also \(0\le a\tan t/v\le1\). Hence \(|\partial_a P|_\tau\le2/v\) in physical coordinates. At fixed angle,
\[
 K|\partial_KP|\le K(4a/\pi)\,2/v+\tau|LP|
 \le6/\sqrt{1-a}.
\]
For the last term use \(|LP|\le2\cos t\) and \(\tau\le\tan t/\sqrt{1-a}\), since \(v\ge\sqrt{1-a}\cos t\). By symmetry the estimate holds on every eighth. Finally \(1-a\ge (K-K_0)/K\) by \(K\le K_0/a\). This proves (1).

## Cutting the singularity, retaining the trace information

Use \(K_n=nK_0/\omega\). The adverse multiplier in the first form of (4) is \(V_n=K_n/(K_n-K)\) for \(n\ne0\), and zero at \(n=0\). It contributes negatively to the index when positive. Fix \(0<\epsilon\le1/4,\ B\ge2,\ J\ge K_0+1,\ \rho\ge0\). Define a bounded multiplier \(W_n\) in this order.

* For each \(K_n>K_0\) put \(d_n=\min(\epsilon(K_n-K_0),1/2)\). On the inner collar \(0<K_n-K<d_n\), \(K\le J\), take \(W_n=-\rho K_n/d_n\). A positive \(\rho\) penalizes forbidden nonzero traces in the eventual matrix test.
* Elsewhere on \(K\le J\) take \(W_n=\max(V_n,-B)\). Values exactly at resonances are immaterial.
* For \(K>J\) take \(W_n=0\).

Write \(W\) for the resulting self-adjoint operator in area \(L^2\). Its norm is bounded by
\[
 M=\max\left(B,1+2J,\ \max_{K_0<K_n\le J+1/2}
                   \max(1,\rho)K_n/d_n\right)
\]
with an empty inner maximum omitted. In particular the bound deteriorates when \(\omega\) approaches a positive integer from below.

For \(h=(i\omega+L)f\) smooth of zero mean one has
\[
 E_\omega(f)\ge(1-\eta)\|\nabla h\|_2^2-\langle Wh,h\rangle,\qquad
 \eta=160(1+\rho)\epsilon+
 3\sqrt{16}\left(\frac{4e^{K_0}}{\pi^2}
 (J^3+3J^2+6J+6)e^{-J}\right)^{1/2}.
 \tag{2}
\]
To see this, on each entire inner collar use \(h_n(K_n)=0\). The integral with Lebesgue measure of \(|h_n|^2/(K_n-K)\) is at most \(d_n\int|h_n'|^2\) by Cauchy–Schwarz. On that collar the ratio of any two weights \(m(K)\) is at most \((4/\pi)e^{2/\pi}\). Indeed the ratio of the factors \(K\) at larger to smaller argument is offset by the decrease of \(a\), since \((\log a)'\le-1\). In the other direction use \(|(\log a)'|\le4/\pi\). Finally \(K(K-K_0)\ge(1-\epsilon)^2K_n(K_n-K_0)\). Thus by (1) the total loss on these collars is at most the first term of \(\eta\) times \(\|\nabla h\|_2^2\), since \(36(4/\pi)e^{2/\pi}/(3/4)^2<160\).

On \(K>J\) outside the inner collars the positive part of \(V_n\) is at most \(1+2K\) **provided** \(\epsilon(J-K_0)\ge1/2\). To avoid this extra requirement one can instead replace the prefactor \(3\) of \(\sqrt{16}\) in (2) by
\[
 D_J=1+\max(2,1/[\epsilon(J-K_0)]) .
\]
Use this latter prefactor whenever the requirement fails. Indeed \(K_n-K\ge d_n\) wherever \(K>K_0,\ K<K_n\) and outside the collars, so \(V_n\le D_J K\) for \(K>J\). Parseval at fixed \(K\) thus bounds the loss by \(D_J\|\mathbf 1_{K>J}K\|_2\|h\|_4^2\). The total radial probability measure is \(4K\,da/\pi^2\) in absolute value. Use \(K\le K_0+\log(1/a)\) and integrate its cube over \(a<e^{K_0-J}\) to obtain the tail in (2). For the remaining factor use
\[
 \|h\|_4^2\le
 \left(\sum_{k\ne0}|k|^{-4}\right)^{1/2}\|\nabla h\|_2^2
 \le \sqrt{16}\|\nabla h\|_2^2.
\]
This follows by Fourier convolution and Young's inequality, then Hölder. The lattice sum is at most \(8\sum_{j\ge1}j^{-3}<16\) by grouping according to the maximum coordinate.

## The finite test

Let \(P_N\) be the projection to physical Fourier indices \(0<|k|\le N\), and let \(u=P_N h,\ v=h-u\). Put \(A=1-\eta\), and choose \(N\) with \(AN^2>M\). A sufficient finite matrix inequality is
\[
 P_N\left(W+\frac{W^2}{AN^2-M}\right)P_N
       \ \le\ A P_N(-\Delta)P_N .
 \tag{3}
\]
Indeed (2) is bounded below by
\[
 A\|\nabla u\|_2^2-\langle Wu,u\rangle
 +(AN^2-M)\|v\|_2^2-2\|Wu\|_2\|v\|_2.
\]
Minimizing over \(\|v\|_2\) gives (3). One can use \(P_N W(1-P_N) W P_N\) in place of \(P_NW^2P_N\) to improve the estimate.

Entries in (3) are orbit moments of the physical exponentials. To bound the error of cutting angular orders at \(|n|\le R\), on \(K\le J\) use
\(\sum_{|n|>R}\int|u_n|^2\le (J/K_0R)^2\|Lu\|_2^2\le2(J/K_0R)^2\|\nabla u\|_2^2\).
The corresponding form error in (3) is at most this times \(M+M^2/(AN^2-M)\). For \(R>2\omega J/K_0\) one may replace \(M\) by 2 here since \(V_n\) is then bounded by 2 and these modes are off all inner collars.

**Status.** Derived by hand. This is a sufficient test with explicit losses, without a successful matrix verification, and needs a separate treatment of near-center resonances if used uniformly up to integer frequencies from below. The constants are intended as rigorous preliminary bounds. They have not been optimized for numerical work.

## Sharper derivative estimate

In (1) one can replace 36 by **6**. Here is an independent bound using the tangential component of the \(K\)-derivative. Work in the \(s,t\) coordinates of the first eighth, write \(U=(-w,v)=(-\cos s\sin t,\sin s\cos t)\), \(W_0=|U|\), and \(P_*=(s,t)\). At fixed \(\tau\) set \(D=(\partial_a P_*)\cdot U/W_0^2\). Then \(\partial_a P_*=\nabla a/W_0^2+D U\), and
\[
 \partial_\tau D=
 \frac{\nabla a\cdot(DU+(DU)^t)U}{W_0^4}
 =\frac{4a\sin^2s\sin^2t}{W_0^4},
\]
where \(DU\) in the numerator denotes the spatial Jacobian. This follows by differentiation using the linearized flow equation. Here \(\sin^2 s\sin^2t=1+a^2-\cos^2s-\cos^2t\) increases along the arc and \(W_0^2=\cos^2s+\cos^2t-2a^2\) decreases, since \(\cos^2t\) decreases toward \(a\) and \(\cos^2s=a^2/\cos^2t\). Thus \(D\) is convex. It is zero at \(\tau=0\) and equals \(-K'(a)/2\) at \(\tau=K/2\), by differentiating the endpoint on the diagonal orthogonal to \(U\). Therefore the tangential coefficient \(\tau/K+(da/dK)D\) of \(\partial_KP_*\) at fixed angle is between zero and \(\tau/K\).

In physical coordinates the normal contribution to \(K(K-K_0)|\partial_KP|^2\) is at most
\[
 2K(K-K_0)(4a/\pi)^2/[2a(1-a)]
 \le 4/(1+\sqrt a)
\]
using \(W_0^2\ge2a(1-a)\) and \(K\le K_0/\sqrt a\). For the tangential contribution use \(w\le v\), and
\[
 \tau v\le \cos t\int_0^t\sec u\,du
 =z/\cosh z\le1/\sqrt2,\qquad z=\log(\sec t+\tan t).
\]
The first inequality follows by comparing the ratios \(\sqrt{\cos^2 u-a^2}/\cos u\) at \(u\le t\); the last uses \(\cosh z\ge1+z^2/2\). Thus this contribution is at most \(2\tau^2 W_0^2\le2\). This proves the sharper estimate.

For a collar cap \(d_n=\min(\epsilon(K_n-K_0),b)\), \(0<b\le1/2\), the coefficient 160 in (2) can consequently be replaced by
\[
 \frac{24}{\pi}\frac{e^{4b/\pi}}{(1-\epsilon)^2}.
\]
Change \(D_J\) by replacing 2 with \(1/b\), and \(1+2J\) in \(M\) to \(1+J/b\). For \(b=1/8,\ \epsilon\le1/32\) this coefficient is below 10.

## Deleting a resonance near a center

The pole with \(K_n\downarrow K_0\) can be deleted before the above arguments at the cost of a vanishing fraction of the energy. This uses the estimates and notation in [the near-center coupling argument](20-coupling.md). Take an action radius \(\delta=I(K_n)>0\) sufficiently small. On \(I<\delta\) split \(h=u_n e^{-in\theta}+h_\perp\) in each cell. Define \(\widetilde h\) by dropping precisely that first term there and retaining \(h\) everywhere else. Since \(u_n(\delta)=0\) this is an \(H^1\) function, still of mean zero. Then for absolute \(C\),
\[
 E_\omega(f)\ge(1-C\delta)\|\nabla \widetilde h\|_2^2
 -\sum_j\int V_j |\widetilde h_j|^2 .
 \tag{4}
\]
Indeed let \(D_n=A|u_n'|^2+n^2|u_n|^2/A\), \(A=J_{\rm flux}/\Omega\sim2I\), and \(F_\perp=\overline{|\nabla h_\perp|^2}\) as in that argument. The angularly averaged diagonal metric dominates \(D_n\), and the mixed term has magnitude at most \(C_0 I\sqrt{D_n F_\perp}\) by the first-order estimate on the metric. Consequently
\[
 \overline{|\nabla h|^2}\ge p D_n+(1-C_0^2\delta/(4c_*))F_\perp,\qquad
 p=1-c_* I^2/\delta .
\]
Here \(c_*>0\) is a small absolute constant. For \(\sigma=\omega/n\) use \(w=(\Omega-\sigma)\exp(n\int^I A^{-1})\). The radial supersolution inequality needed for \(pD_n\) to pay the full \(V_n\) is
\[
 p S_n-p' A\Omega'-n p'(\Omega-\sigma)\ge\Omega,
 \qquad S_n=-(A\Omega')'-2n\Omega' .
\]
For \(n=1\), the margin \(S_1-\Omega\ge c_0 I\) from the cited note suffices, since the two errors \((1-p)S_1\) and \(|p' A\Omega'|\) are bounded by \(C_1 c_* I^2/\delta\le C_1c_*I\); the last term is nonnegative. Fix \(c_*\) accordingly. Increasing \(n\) increases \(S_n\) and only helps. The radial identity follows by integrating the nonnegative quantity \(p A w^2|(u_n/w)'|^2\); the endpoint term \(pAw'|u_n|^2/w\) vanishes at zero by smoothness and at \(\delta\) by \(u_n(\delta)=0\). This proves (4) with no assumption on the other harmonics.

Now set \(W_n=0\) on the deleted inner interval and apply the remaining multiplier bounds to \(\widetilde h\), reducing \(A\) in (3) by \(C\delta\). The other resonant traces are unchanged, and (1) applies by \(H^1\) density. The problematic term \(K_n/d_n\) from this particular pole no longer enters \(M\). This removes the qualitative blowup, but effective constants for the near-center metric estimates and a verification of (3) are still needed.

## Enforcing selected resonant traces by duality

Here \(\rho\) may be zero. Use finitely many distinct cell/order pairs \(j\) with \(K_{n_j}>K_0\), and define
\[
 T_j h=\frac1{2\pi}\int_0^{2\pi}h(P_j(\theta))e^{in_j\theta}\,d\theta,\qquad
 P_j(\theta)=P(K_{n_j},\theta).
\]
These functionals are continuous on \(H^1\) by the regular curve trace bound. True outputs have \(Th=0\), and this remains true after the preceding deletion if used. The finite Hermitian matrix
\[
 G=T(1-P_N)(-\Delta)^{-1}T^*
\]
uses the inverse on mean-zero functions. It is positive definite. Indeed a vanishing combination in this Gram norm would be a trigonometric polynomial distribution supported on a finite union of disjoint curves, hence zero. The densities on the separate curves must then vanish. Orthogonal projection onto the span of the Riesz representers in the high-frequency Dirichlet space gives
\[
 \|\nabla v\|_2^2\ge (Tu)^* G^{-1}(Tu),
\]
since \(Tv=-Tu\). Choose \(0<d<A\) and \(D=(A-d)N^2>\operatorname{ess\,sup} W\), requiring only an upper operator bound. Keep \(d\) times this estimate for the high frequencies and use the remaining part for \(D\|v\|_2^2\). The completion of squares suggested by reviewer 17 gives the sufficient matrix test
\[
 P_N\left(W+\frac{(W-1)^2}{D-W}-d T^*G^{-1}T\right)P_N
 \ \le\ A P_N(-\Delta)P_N .
 \tag{5}
\]
Indeed the cross term is \(-2\operatorname{Re}\langle(W-1)u,v\rangle\) by orthogonality. Retain \(\langle(D-W)v,v\rangle\) and complete the square in \(v\). A matrix upper bound for \(G\) can replace \(G\) in (5).

For explicit evaluation let \(\mathcal G\) be the torus Green kernel for normalized area, with Fourier coefficients \(|k|^{-2}\) at \(k\ne0\) and zero at zero. For \(|y|\le\pi\),
\[
 \mathcal G(x,y)=\pi^2/3+y^2/2-\pi\log[2(\cosh y-\cos x)]
 +4\pi\sum_{k\ge1}\frac{\cos(kx)\cosh(ky)}{k(e^{2\pi k}-1)} .
\]
To verify it, solve the periodic one-dimensional Green equation for each nonzero \(x\)-frequency \(k\), giving coefficient \(\pi\cosh(|k|(\pi-|y|))/(|k|\sinh(\pi |k|))\) by the derivative jump \(-2\pi\). The zero frequency is the mean-zero periodic quadratic \(\pi^2/3-\pi |y|+y^2/2\). Sum the terms with \(e^{-k|y|}/k\) by the logarithm series, using its limit off the singularity. The remainder has uniform tail at most \(4\pi\sum_{k>R} e^{-\pi k}/[k(1-e^{-2\pi})]\).

For \(G_{j\ell}\) integrate \(\mathcal G(P_j(\theta)-P_\ell(\varphi))e^{in_j\theta-in_\ell\varphi}\) with normalized angular measures, then subtract the explicit low-frequency Gram sum. This represents the distribution pairing since convolution of the measures by smooth approximate identities converges in \(H^{-1}\), and the kernel's logarithmic singularity restricted to a smooth embedded curve is integrable. More explicitly mollification over distance \(\epsilon\) near zero replaces \(\log r\) by \(\log\epsilon+O(1)\) on \(r\le 2\epsilon\) and changes it by a bounded amount elsewhere, giving an integrable majorant on the product of the two curves. For \(j=\ell\) subtract the singular part \(-2\pi\log|2\sin((\theta-\varphi)/2)|\), whose integral with the indicated phases is \(\pi/n_j\). The remaining kernel is smooth by the nonvanishing angular velocity and the local expansion of the logarithm argument. This removes the singularity for quadrature. Certification would still require bounds for the resulting smooth integrals and a successful finite matrix test.
