# [1970-6](../../../catalog/1970/1970-6.json) · Single logarithm · 29 December 2026

**Independent analytic audit of a candidate proof.** I checked
[17-abel](../attempts/17-abel.md), SHA-256
d5975ad0c48bc0663265ee969046e174955ed6aea16dd953c8f4645b2c016499,
with notation, traces, time normalization and smoothing from
[17-dynamic](../attempts/17-dynamic.md), SHA-256
1d3f1d496161914fc988021370d27ee5afab3e9fa015e548809e5aec232a8c58.
On the square $2\pi$-torus, for fixed positive integers $m,n$ and
$\psi=\cos(mx+ny)+c\cos(mx-ny)$, I find the proposed upper bound
$T_{\rm first}=O_{m,n}(c^{-1/2}(1+|\log c|))$ as $c\downarrow0$
supported by the argument. I found no lost domain or unbounded
iteration constant. The next unresolved step is removing the
logarithm or proving its necessity. This says nothing about the first
time at $c=0$ or for arbitrary steady flows.

## Analytic domain

Fix one disk, $0<D<1/16$, and one exponent $1/2<\alpha<1$.
The norm controls the Taylor remainder in $C[0,1]$ only. Requiring
the same expansion in a Lipschitz norm would need a different proof.
The initial $H_1/\cos\theta$ has the required norm by support of $p$
and the regular endpoint integral at $\pi/2$.

* At $x<D$ the disk about $-x$ of radius $3(D-x)/4$ is interior.
  Cauchy estimates there give the needed first divided difference
  even when $d$ approaches $-x$ tangentially. For $x>D$ there is
  no hidden pole, since $\Re(d+D)>0$. At $x=D$ use the actual
  quotient for interior $d$ and assign the formal coefficients any
  values at that one integration point.
* The potentially unbounded coefficient $q_1$ is dominated in
  $C[0,1]$ by $CM|x-D|^{\alpha-1}$. Choose $2<p_*<1/(1-\alpha)$.
  The inner weighted average has total kernel mass $\pi$, so $Q_1$
  lies in $L^{p_*}$. Its Abel integral $J_1$ is continuous, since
  translations of the one-sided kernel truncated to $(0,1)$ are
  continuous in $L^{p_*'}$, with $p_*'<2$. This gives uniform
  endpoint control without differentiating $q_1$. For $J(d)$ the
  same reasoning and compact-uniform domination give holomorphy
  in $C[0,1]$ by the Banach-valued Cauchy formula. Integration from
  $\theta$ to $\pi/2$ followed by division by $\cos\theta$ is bounded
  on continuous inputs, with the limiting endpoint value.
* For the derivative of the second term of $h_j$, differentiating
  inside the integral adds $t^2 W_{xx}$. Dropping $t^2\le1$ and
  reversing the substitution leaves the inner integral
  $\int_0^x ds/\sqrt{s(x-s)}=\pi$. Thus the same $L^{p_*}$ estimate
  works. The diagonal $W(z,z)$ is Lipschitz in $\theta$ because
  $z=\sin^2\theta$ is Lipschitz and $W_x$ is bounded. Only the
  second term needs a bounded derivative in $z$.

The exact inversion uses the identity $I^2 f=\pi\int_0^z f$ for
$I f(z)=\int_0^z f(x)/\sqrt{z-x}\,dx$. Differentiating the identity
for $(d+z)J$ leaves $J/2$ on the left, giving exactly
$B^2 U=\cos\theta(V-h_j)$. For the linear coefficient the equation
near the upper endpoint is
$$
 (z-D) U_{1,\theta\theta}
 =\cos\theta(v_1-\sin\theta\,J_1)-U_{0,\theta\theta}.
$$
This follows by the two algebraic relations for $tq_0,tq_1$,
without assuming a Taylor expansion of the second derivative.
Thus $U_{1,\theta\theta}=O(M\cos\theta)$ there. This proves the
required Lipschitz bound on the quotient. No such division by
$z-D$ is needed near the interior singularity.

## Remainder and physical regularity

Read the displayed kernel $K(z,x)$ for $z<1$, extending its integrated
formula at $z=1$ by continuity. Direct integration gives
$$
 \int_0^1 K(z,x)\,dx
 =\frac{2}{\sqrt{1-z}}\int_z^1\frac{ds}{\sqrt{1-s}}=4.
$$
Near $D$ the change of lower limit contributes at most a square-root
modulus uniformly, including $x=z$. For fixed $d$ the numerator
$\mathcal A[E(d)](x)$ has the same local modulus with prefactor
$CM|d+D|^{1+\alpha}$, since $E(d)$ is independent of $x$.
This independence is crucial. The symmetric annulus cancellation
against $1/(x-D)$ is therefore legitimate even for complex $d$.
The near interval contributes at most a constant times
$\int_0^{2\epsilon}(\epsilon^\alpha+\epsilon t^{\alpha-1})\,dt$.
Outside it the two absolute error integrals near $D$ are bounded by
$CM\int_{2\epsilon}^{D/2}(\epsilon^2 t^{\alpha-2}
+\epsilon^{2+\alpha}t^{-2})\,dt=O(M\epsilon^{1+\alpha})$.
This closes the same norm with a fixed multiplier.

Only $|d|\le D/2$ uses this construction physically. There $q_x,q_d$
are bounded by interior divided differences or a denominator bounded
away from zero. The endpoint term in $J_z$ costs $O(z^{-1/2})$,
cancelled by $dz/d\theta$. Thus $RJ$ has bounded first derivatives
in $R,v$ including the turning boundary. The lower even trace vanishes
at $R=0$ or $Y=0$, the upper odd trace at $Y=1$. On the two exterior
charts ordinary integration matches these traces. The shrinking polar
chart contributes $O(C^{j+1}a)$ in the angular derivative, cancelling
its inverse radius. On the large-$R$ tail the error factor
$1-\sqrt{1-cR^2}$ times $G_j$ has $r$ derivative $O(C^{j+1}c)$
on the cutoff support, hence physical derivative $O(C^{j+1}\sqrt c)$.
The correction $h_j$ has no transverse $d$ derivative. These facts
give the stated $H^1$ bounds and the transport derivatives in $H^1$.

## Time and index

For large fixed $L$ the geometric sum is small independently of $c$.
Choosing $C'/L<e^{-1/4}$ also makes the last term tend to zero.
Convergence to the exact unperturbed output is unnecessary at fixed
$L$ since the output form has a strict negative margin. Mollification
is taken after fixing $c$ and the finite chain. The two commutator
bounds in 17-dynamic apply to each coefficient. Integrating by parts
using $\Delta\psi=-(m^2+n^2)\psi$ gives the stated sign from
[Le Brigant–Preston, v3, pp. 5–6, Proposition 1, (6)](https://arxiv.org/pdf/2304.05674v3#page=6).
Only the strict negative-index implication is needed. This review used
symbolic estimates and no numerical approximation.
