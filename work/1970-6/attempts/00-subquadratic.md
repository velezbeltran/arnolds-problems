# [1970-6](../../../catalog/1970/1970-6.json) · Exactly when the count can be quadratic in the analytic case

29 December 2026 UTC. **Candidate extension** of the [universal estimate](19-quadratic.md). Assume that result's index identity, harmonic reduction, transported operators and dyadic estimates, with the same conventions. The following dichotomy concerns smooth stationary Euler fields on connected closed oriented Riemannian surfaces, with the metric and field **both real analytic** in the dichotomy itself.

* If $\phi_P=\mathrm{id}$ for some $P>0$, the [periodic formula](19-weyl.md) gives the limit of $N(T)/T^2$. It is positive exactly when the vorticity is nonconstant.
* For **every** other field, $N(T)=o(T^2)$.

Here $N$ counts positive times conjugate to zero with multiplicities. In particular nonperiodic steady flows with conjugate points need not have a common leading power of $T$ in this estimate. Below I prove a more general criterion that uses only smoothness.

## Averaging the singular-value bound before counting

Use $C,U_t,S,M$ as in 19-quadratic, writing $\Sigma$ for the surface and $M$ for differentiation along $J\nabla\zeta$. Put
$$
 A_L=L^{-1}\int_0^L U_t CC^* U_t^*\,dt,\qquad
 d_L=\limsup_{k\to\infty} k^{-1/2}\sigma_k(A_L).
$$
Here $\sigma_k$ sums the first $k$ singular values. For each **fixed** $L>0$,
$$
 \limsup_{T\to\infty}\frac{N(T)}{T^2}\le (1+1/\sqrt2)^2 d_L^2.
 \tag{1}
$$
Indeed, for each half interval $I$ in the dyadic argument, partition into intervals of length $L$ and one remainder. By unitary equivalence, subadditivity and the original bound with constant $d$ in 19-quadratic,
$$
 \sigma_k(B_I B_I^*)\le |I|\sigma_k(A_L)+L d\sqrt k.
$$
In the first finitely many levels replace $\sigma_k(A_L)$ by $(d_L+\delta)\sqrt{k}+C_{L,\delta}$. In a block with both halves of length $h$, Cauchy's inequality therefore gives the bound $h((d_L+\delta)\sqrt{k}+C_{L,\delta})+Ld\sqrt{k}$. After summing within a fixed level $q$ over a split of $k$, normalization by $T\sqrt{k}$ bounds that level by
$$
 2^{-1-q/2}(d_L+\delta)+ C_{L,\delta}/(2\sqrt k)
                      +2^{q/2}Ld/T .
$$
The tail over levels is uniformly summable by the original estimate. Thus along $T,k\to\infty$ the needed limsup is at most $(1+1/\sqrt2)d_L$ after sending $\delta$ to zero. The harmonic mesh costs $O_\eta(T)$, so any subsequence with positive normalized count has $k\to\infty$ even after these restrictions. This proves (1) by the same final dimension estimate.

Write $F_t(x)=D\phi_t(x)$ and
$$
 a_L(x,e)=\frac1L\int_0^L\frac{dt}{|F_t(x)e|^2}
$$
for unit tangent vectors $e$. I claim
$$
 d_L^2\le\frac{4}{8\pi^2}
       \int_\Sigma\int_{S_x\Sigma}|d\zeta_x(e)|^2 a_L(x,e)^2\,d\theta(e)\,d\mu(x).
 \tag{2}
$$
To see this, use $\Lambda=(-\Delta)^{1/2}$ with inverse zero on constants and put
$$
 V_L=L^{-1}\int_0^L U_t\Lambda^{-2}U_t^*\,dt,\qquad
 E=M^*M+\epsilon(-\Delta)+\Pi_{\rm const},
 \quad \epsilon>0 .
$$
As in 19-quadratic, $W=|M|^{1/2}E^{-1/4}$ is a contraction by operator monotonicity. Then
$$
                A_L=W(E^{1/4} V_L E^{1/4})W^* .
$$
Indeed each integrand before averaging factors by applying $W$ to $E^{1/4}U_t\Lambda^{-1}$, which yields $U_t C$ since $U_t$ commutes with $|M|$. These products first act on smooth functions and the displayed operators extend boundedly by ellipticity.

For fixed finite $L$ the middle operator is classical of order $-1$ by the elliptic powers theorem used in 19-quadratic. More explicitly each pullback of $\Lambda^{-2}$ is the inverse on mean-zero scalars for the Laplacian of the pulled-back metric. The smooth family of elliptic parametrices and smoothing remainders on $[0,L]$ integrates termwise. The leading symbol is $|F_t(x)^{-\top}\xi|^{-2}$ for that inverse. For unit $\xi$ this is $|F_t(x)e|^{-2}$ with $e=J\xi^\sharp$, by the unit area determinant. Thus the middle operator has symbol
$$
  a_L(x,e)\sqrt{|d\zeta_x(e)|^2+\epsilon}
$$
at unit covectors.
Apply the singular-value formula in [Ponge, Theorem A (1.1)](https://arxiv.org/pdf/2612.02054#page=2) to this operator. The sum of $j^{-1/2}$ supplies a factor of two before squaring. Singular values cannot increase under the contractions. Taking $\epsilon\downarrow0$ at fixed $L$ proves (2).

## Distortion test

For $t>0$ set
$$
 Z(t)=\tfrac12\sum_{s\in\{t,-t\}}\int_\Sigma |d\zeta_x|^2\frac4{2+\mathrm{tr}(F_s(x)^*F_s(x))}\,d\mu(x).
$$
Then
$$
 d_L^2\le\frac1{2\pi}\cdot\frac2{L^2}
              \int_0^L(L-t)Z(t)\,dt.
 \tag{3}
$$
Indeed repeat [the fiber integral](00-weyl.md) for two independent uniform times in $[0,L]$, without reducing modulo a period. After the change of variables the time difference has density $(L-|t|)/L^2$ on $[-L,L]$. This is even, so the reverse-time identity for the two angular contributions applies just as before. We use the even part of the weighted distortion, since the weight at the two base points may differ.

By (1) and (3), $Z(t)\to0$ implies $N(T)=o(T^2)$. It suffices that $\|D\phi_t(x)\|\to\infty$ as $|t|\to\infty$ at almost every $x$ where $d\zeta_x\ne0$, by dominated convergence. No uniform rate of escape is required.

## Regular vorticity annuli

By Sard's theorem the critical values of $\zeta$ form a null set. Their preimage in the submersion locus has area zero by local coordinates. Around each component of a regular level choose a compactly contained annulus of neighboring level circles with coordinates $(s,\theta)$ in which $s=\zeta$ and area is $w(s)\,ds\,d\theta$, $w>0$. Indeed the transverse field $\nabla\zeta/|d\zeta|^2$ gives a local product about a whole level circle and integrating the positive area density in the circle coordinate, then normalizing to period $2\pi$, gives the asserted coordinates. In the analytic setting take analytic initial circle coordinates, for instance normalized time along $J\nabla\zeta$. Transverse transport and normalization are analytic by analytic dependence of the flow and integration over a compact interval.

Vorticity transport and preservation of area give $X=\Omega(s)\partial_\theta$. The derivative in the frames of this cylinder has matrix
$$
                 \begin{pmatrix}1&0\\t\Omega'(s)&1\end{pmatrix}.
$$
Both endpoint metrics are uniformly comparable to the coordinate metric on a compact subannulus. Thus whenever $\Omega'(s)\ne0$ the norm diverges in both directions.

A countable cover now proves the smooth sufficient condition that $\Omega'\ne0$ almost everywhere on the regular vorticity annuli. Constant vorticity is already covered since then $Z=0$. In the analytic case, failure on any annulus makes $\Omega$ constant there by the identity theorem. Hence $\phi_P$ is the identity on this open set for $P=2\pi/|\Omega|$ if $\Omega\ne0$, or for any $P>0$ if $\Omega=0$. Its analytic continuation on the connected surface gives a global period. This proves the dichotomy.

The argument does not by itself classify smooth flows for which $\Omega'$ vanishes on sets of positive measure but no interval.
