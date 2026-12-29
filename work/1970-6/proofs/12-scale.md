# [1970-6](../../../catalog/1970/1970-6.json) · Audit of the first-mode scale

29 December 2026. I found no fatal defect in the two candidate arguments
for $T_{\rm first}\asymp c^{-1}$ on the orthonormal square torus for
$\psi=\cos u+c\cos v$ as $c\downarrow0$. My check concerns the following
SHA-256 snapshots.

* [17-pulse](../attempts/17-pulse.md) 7ad830fff029e4d0724d636aad389c9d05ac97c9d0d0e1ec52b3b3d1cdd7eddb
* [18-pulse](../attempts/18-pulse.md) 5b7897e42566c71913c0472dfa3de77653d77ecfd43e5070f14a9ccd3ab2e75e
* [18-first-scale](../attempts/18-first-scale.md), including the addendum, 27e6888552cd77fb96a1279db7f4a6a8a0bca2b4d332edaad29d1722eff381e6
* [18-shear](../attempts/18-shear.md) through its localization, rotation and boundary estimates, 42836e55e2968f3262b8679343e98423ef5a88a2e98416da915225aa9e4c862c
* [17-dynamic](../attempts/17-dynamic.md), spatial regularization only, 1d3f1d496161914fc988021370d27ee5afab3e9fa015e548809e5aec232a8c58

The index convention agrees after integration by parts with
[Le Brigant–Preston, Proposition 1 (6), p. 6](https://arxiv.org/pdf/2304.05674v3#page=6).
I use the endpoint and regularity implications in the
[transport audit](19-transport-index-audit.md). Constant vector fields
decouple from the stream part by integration of a material derivative
and orthogonality of pressure gradients to divergence-free fields.
The scaled time is $\varepsilon$ times physical time, $\varepsilon=\sqrt c$.
The result concerns order of magnitude only. No uniformity for other
wave vectors, leading constant or general answer to the printed program follows.

## Upper bound

* With $z=s/L$ and $a=\omega L$ the second term in $L^2D$ is indeed
  $4p(z)a^2\cos(az)\operatorname{sinc}'(2az)/(az)$. Its derivative
  stays polynomially bounded on the real axis. In the saddle coordinates
  $|\partial_E R|=|\partial_E Y|=e^\xi/2$ multiplies factors of
  $O(e^{-\xi})$ in $\partial_E F$. Differentiating the integral for
  $K$ therefore costs at most $C(1+\xi)e^\xi$ at fixed $\xi$.
  Conversion back to space gains $e^{-\xi}$ on that derivative.
  The potentially largest remaining square integrates as
  $L^{-6}\int^{CL}e^{2\xi}e^{-2\xi}\,d\xi=O(L^{-5})$ before the
  physical derivative loss. At the center the factor $a$ in the
  spatial amplitude (here $a$ is orbit radius) cancels the angular
  derivative singularity. Outside the layer the $A^{-2},A^{-3}$
  estimates are square integrable with uniform constants.
* At the rotating endpoint take the support of $\chi_0$ sufficiently
  small as specified in 17-pulse. Fixed-$Y$ differentiation gives
  $|d_r|\lesssim\varepsilon/r$. At fixed $R$ one has
  $|r_v|\lesssim Y/r\lesssim\varepsilon$. Thus $|\nabla d|\lesssim1/r$,
  including the $u$ derivative. The physical area integrated in $Y$
  is at most $C\varepsilon^2r\,dr$. The logarithmic integral of $dr/r$
  costs $O(L)$ down to $e^{-CL}$, so the correction costs $O(L^{-3})$
  in squared norm after the polynomial frequency weight. For $T>L$
  the correction vanishes. There is no residual jump at the seam.
* The correction has zero sine moment in $d$ by the primitive in
  18-pulse. Consequently its cotangent product reduces to a cosine
  times an entire integral. For the uncorrected part $\operatorname{sinc}^2$
  cancels all nonzero poles and $J=O(\omega)$ cancels the pole at zero.
  Writing $U=b_0+C_h(T)$, the rotation matching condition is
  $U\sin(\omega T)=J_h(T)\cos(\omega T)$. The libration condition is
  $U\cos(\omega T)=-J_h(T)\sin(\omega T)$. These give the stated
  continuations, including the even-output turn. For $T\ge L$ the
  inverse vanishes beyond the cutoff because $J_h(L)=0$. Thus no
  derivative of a divergent period enters the entire-function estimate.
  At fixed parameters the active separatrix arcs form compact flow
  boxes away from the saddle. Bounds for the inverse can depend on
  those parameters since the support length only uses exponential type.
  Spatial mollification applies in spacetime by the bounded commutator
  and dominated convergence at fixed $\varepsilon,L$.
* In real frequency the odd part alone pairs with $h$. On large periods
  its size is at most $C|\omega|T^2$, using $|b_0|\le CT$ after
  cancellation. The integral of the squared period on long orbits is
  $o(\varepsilon)$ uniformly for bounded $|\omega|L$, since the scaled
  energy density adds just one period to the two in the integrand.
  On short orbits the two angular signs give precisely the negative
  pair in 18-pulse. The fixed inner annulus gives a uniform coefficient
  independent of the eventual frequency cutoff. Choosing the frequency
  cutoff first, then $C_0$, then small $\varepsilon$ makes the spatial
  cost divided by $\varepsilon/L^2$ at most
  $C_\phi(C_0^{-2}+C_0^{-1})$ against a fixed negative contribution.
  The inverse transform therefore works at $L=C_0/\varepsilon$.

## Lower bound

* In the high family after normalization the bounded-frequency traces
  are $O_A(\varepsilon^{m\beta-5})$. For the alternative below the
  threshold the crude loss $L/\varepsilon$ times $\varepsilon^{10}$
  is at most $\varepsilon^8$. On the boundary bands of 18-shear the
  exceptional radial mode costs $O_\eta(L/\varepsilon)$, but its square
  sees a mean coefficient $O_\eta(\varepsilon^4)$. The other radial
  modes are bounded, so the two errors vanish for $\varepsilon L=o(1)$.
  The convention for the end of that argument is $\|Y\|=O(L)$ on
  shells, sufficient because its error has a factor $\varepsilon$.
  The trace comparison and reverse Hardy estimates involve spatial
  derivatives and integrated norms only. They remain applicable when
  shifts are averaged. The earlier contour argument is unnecessary.
* In (6) the omitted saddle region costs at most $O(\varepsilon^{15}L)$
  by the core $L^4$ bound and commutation with $X$. In the remaining
  bands the multiplier may be written $P_*/(P_*-P)$ at a candidate
  pole period $P_*$. Far larger pole periods give a bounded quotient.
  Otherwise the logarithmic saddle and nondegenerate center derivatives
  give the stated Hardy bounds. At the center the thin physical annulus
  argument is essential. For fixed $i$ each physical radius lies in
  boundedly many enlarged annuli of radius $2^{-i}\sqrt r$ as $r$
  varies dyadically. Telescoping introduces at most $(j+1)^2$ in the
  squared, summed estimate. The factor $4^{-j}\min(1,\varepsilon2^j)$
  makes the sum $O(\varepsilon)$. This proves (8) even for gradients
  concentrated arbitrarily near the center. The remaining mixed
  pairing costs $O(\sqrt\varepsilon)$ by Cauchy–Schwarz.
* For small $\nu$ the individual residual traces give the required
  $\nu^{-3/2}$ bound for the cosine coefficient. For the sine coefficient
  division by the signal costs another $\nu^{-1}$, so that bound alone
  would fail. In the difference, flattening each graph by a Lipschitz
  translation preserves uniform energy control. The two opposite trace
  points have squared difference integrable against $dy/y$ by angular
  Cauchy–Schwarz on semicircles. The weight costs only
  $(\int y/(h_*+y)^2\,dy)^{1/2}=O(\nu^{-1/2})$.
  The even weight between distinct graphs costs $O(\sqrt{\varepsilon/\nu})$.
  This verifies (4). Above $b_0/K$ the extra squared factor is at worst
  $O(K^3)$, absorbed by the powers of $\varepsilon$ in (6) and the
  exterior estimate.
* Below $b_0/K$ the involution reversing $X$ fixes both components of
  $H_1$, even for complex coefficients. It preserves the retained
  domain. Only the angular-constant penalty is restricted to a single
  exterior band, so asymmetric placement of that band does not spoil
  cancellation. The mixed error after Young costs $C\varepsilon\omega^2D_1$.
  In (9), (4) then gives an absorption factor $C\varepsilon L/a$.
  The residual squared bound implies a mass outside $|\omega|<a/L$
  of order $O_a(\varepsilon L+\varepsilon^4L^3)=o(1)$. The support
  bound inside is a fixed small fraction. This contradicts the positive
  total mass. No estimate at a fixed nonzero limiting $\varepsilon L$
  is required to rule out a sequence with $cT_{\rm first}\to0$.
