# A transfer from the limiting pendulum · 1970-6 · 2026-12-29

**Conditional result for audit.** With the notation and index reference
in [17-dynamic.md](17-dynamic.md), this would give
$T_{\rm first}=O_{m,n}(c^{-1/2}\log\log(1/c))$ as $c\downarrow0$.
The input is the time-localized solution of the limiting pendulum
equation in [18-cauchy.md](18-cauchy.md) with
$W_0(e)=W((1+e)/2)$, subject to independent verification. This note addresses the choice of that output and
the transfer to the physical torus independently of its construction.

## Input and trace approximation

Write $\epsilon=\sqrt c$, $w=v-\pi$, $x_*=u-\pi$, $r=x_*/\epsilon$,
and $B=r\partial_w-\sin w\,\partial_r$. For every real
$W\in C^\infty_c(0,1)$ suppose there is a real pair $G(t,r,w),H(t,w)$,
antiperiodic under $w\mapsto w+2\pi$, satisfying
$$
 (\partial_t+B)G=H,\qquad
 \int_{\mathbb R} H(t,w)\,dt
 =\partial_w\int_{z}^1 \frac{W(d)}{\sqrt{d-z}}\,dd,
 \qquad z=\sin^2(w/2),\quad |w|<\pi.
$$
Require $H,\partial_w H$ bounded by $C\exp(-a\cosh(\beta t))$
and $\partial_r^i\partial_w^j G$ for $i+j\le2$ by
$C(1+|r|)^{-1-i}\exp(-a\cosh(\beta t))$, with $a,\beta>0$.
These constants may depend on $W$. Weak derivatives suffice.
Indeed $2(E+\cos w)=4(d-z)$ for $d=(1+E)/2$, so this is the
zero-frequency superposition of second derivatives of odd pendulum
primitives whose first derivatives are the local time densities
on the allowed arcs, zero on the forbidden arcs. Differentiation
is taken after integration, or in distributions.

For constant density 1 the right side is $\partial_w(2\cos(w/2))=
-\sin(w/2)=F(\pi,v)$, for $F=\sin(u/2)\cos(v/2)$. This density can
be approximated for our purpose by compactly supported smooth densities.
Take $W_\delta=1-\chi(d/\delta)-\chi((1-d)/\delta)$, with $\chi$
smooth equal to 1 near 0 and zero above 1. The first omitted integral is
$\sqrt\delta\int_0^\infty\chi(z/\delta+s)s^{-1/2}ds$.
Its derivative in $w$ has size $O(1)$ with first derivative
$O(\delta^{-1/2})$ on its support $|w|\lesssim\sqrt\delta$.
For the second omitted integral put $y=\pi-|w|$, $Z=\sin^2(y/2)$.
The integral becomes
$\sqrt Z\int_0^1\chi(Zs/\delta)(1-s)^{-1/2}ds$.
For $Z\le2\delta$ use $\sqrt Z=\sin(y/2)$ to get the same two
bounds on its $w$ derivative and second derivative. At the endpoints
the integral has a smooth odd continuation by antiperiodicity.
For $Z>2\delta$ use instead
$\int_0^\delta\chi(s/\delta)(Z-s)^{-1/2}ds$ to get
$O(\delta/y^2)$ and $O(\delta/y^3)$ respectively.
Thus the trace error has $L^2$ norm $O(\delta^{1/4})$ and
$H^1$ norm $O(\delta^{-1/4})$. On the $4\pi$ circle it is bounded
in $H^{1/2}$ by Fourier Cauchy–Schwarz, so tends weakly to zero
there by testing trigonometric polynomials and density.
Finite convex combinations give arbitrarily small strong $H^{1/2}$
error, for example by averaging a subsequence with successively
small pairwise inner products. Each resulting $W$ is smooth and
compactly supported in $(0,1)$.

## A negative global output

For an antiperiodic trace $e(w)=\sum_{k\in\mathbb Z+1/2}e_k e^{ikw}$
use the extension
$$
 \mathcal E e=\sum_k e_k e^{ikw}\chi_0(kx_*),\qquad |x_*|\le\pi ,
$$
with $\chi_0$ smooth even, supported in $(-1,1)$ and equal to 1
near 0. Extend antiperiodically in $u$. The extension vanishes near
$u=0$ and has $H^1$ norm bounded by a constant times the $H^{1/2}$
norm of the trace by Parseval and scaling. Hence
$F+\mathcal E(\int H\,dt-F(\pi,v))$ has strictly negative output
form $Q(f)=\langle|\nabla f|^2-\lambda f^2\rangle$ for a suitable
fixed $W$, since $Q(F)<0$.

We may simplify the extension before taking any small-$\epsilon$ limit.
For smooth or $H^1$ traces replace the extension near $x_*=0$ by the
trace itself using a smooth cutoff at distance $\gamma$. The discrepancy
with the original extension tends to zero in $H^1$ as $\gamma\to0$.
Indeed the discrepancy before cutoff has zero trace, so on
$|x_*|<2\gamma$ its $L^2$ norm divided by $\gamma$ is bounded by a
constant times the local $L^2$ norm of its normal derivative by the
fundamental theorem of calculus. This also applies to $F-F(\pi,v)$.
More explicitly choose smooth $\zeta_\gamma$ equal to one on
$|x_*|\le\gamma$, vanishing above $2\gamma$, derivative $O(1/\gamma)$.
For a scalar $a_0$ and trace $e$, take
$$
 \mathcal L(a_0,e)=\zeta_\gamma e+
 (1-\zeta_\gamma)\big(a_0 F+\mathcal E(e-a_0 F(\pi,v))\big).
$$
Use the formula on the base strip and extend antiperiodically.
Fix $\gamma$ small so $Q(\mathcal L(1,\int H))<0$.
This linear map is bounded from $\mathbb R\oplus H^1$ to $H^1$,
equals $e$ near $u=\pi$ and $a_0 F$ near $u=0$.

## Time broadening and truncation

All time integrations below use ordinary Lebesgue measure.
Take a real smooth compactly supported $L^2$-normalized function
$\varphi$, and $a_0(t)=L^{-1/2}\varphi(t/L)$.
Put $P=a_0*G$, $e=a_0*H$ by convolution in time. Then
$\|e-a_0\int H\|_{L^2_tH^1_w}=O(1/L)$, since
$\|a_0(\cdot-\tau)-a_0\|_2\le|\tau|\|\varphi'\|_2/L$.
Fix $L$ sufficiently large that
$$
 \int_{\mathbb R}Q(\mathcal L(a_0(t),e(t)))\,dt<0.
$$
Every fixed time derivative of $P,e$ has the input spatial bounds
with a possibly smaller $a>0$ and larger constants by convolution.
Let $R=C_0\log\log(1/\epsilon)$, $C_0>1/\beta$.
Use a smooth cutoff $\eta_R$ equal to 1 up to $|t|=R-1$, vanishing
near and beyond $|t|=R$, with uniformly bounded derivatives.
Writing $\widetilde P=\eta_R P$, $\widetilde e=\eta_R e$,
we have
$$
 (\partial_t+B)\widetilde P=\widetilde e+\eta_R' P .
$$
The error, with the stated spatial weights, is smaller in $L^2_t$
than every power of $\epsilon$. In particular after substitution
$r=x_*/\epsilon$ it remains negligible in physical $L^2_tH^1$.
Set $f=\mathcal L(a_0,\widetilde e)$, which converges to the
untruncated output in that norm.

## Patching the physical test

On the base strip the time-reversed transport is
$U=-A=\epsilon^{-1}\sin(x_*)\partial_w-\epsilon\sin w\,\partial_{x_*}$.
Fix $0<\delta<\gamma/3$ independent of $\epsilon$. On
$|x_*|\ge\delta$ set
$$
 P_{\rm out}=\frac{\epsilon}{\sin(x_*)}\partial_w^{-1} f ,
$$
where the primitive on antiperiodic functions uses the multiplier
$1/(ik)$, $k\in\mathbb Z+1/2$. Near $u=0$ or $2\pi$ the factor
$\sin(u/2)$ in $F$ cancels the apparent singularity, with matching
antiperiodic traces. Away from $|x_*|<\delta$ this primitive and
its first time derivative have $L^2_tH^2$ norms $O_\delta(\epsilon)$.
Indeed on the extension term all but finitely many $k$ have vanished
there, and on $\zeta_\gamma\widetilde e$ the primitive gains the
needed $w$ derivative. Thus $(\partial_t+U)P_{\rm out}=f+
O_\delta(\epsilon)$ in $L^2_tH^1$.

On $|x_*|\le2\delta$ set $P_{\rm in}=\widetilde P(t,x_*/\epsilon,w)$.
The output differs from $f=\widetilde e$ by the negligible time cutoff
error and by
$$
 \frac{\sin x_*-x_*}{\epsilon}\partial_w P_{\rm in}.
$$
Its size and $w$ derivative are $O(x_*^2)$ in $L^2_t$ pointwise
in space, and its $x_*$ derivative is $O(|x_*|)$ by the extra
$r$ decay of the mixed derivative. Blend the two primitives by
$P_*=\zeta_\delta P_{\rm in}+(1-\zeta_\delta)P_{\rm out}$.
On the transition region the primitives and first spatial derivatives
are $O_\delta(\epsilon)$ in $L^2$ by the same estimates, so the
commutator $(U\zeta_\delta)(P_{\rm in}-P_{\rm out})$ tends to zero
in $L^2_tH^1$ for fixed $\delta$. Consequently
$$
 \|(\partial_t+U)P_*-f\|_{L^2_t H^1}
 \le C\delta^{3/2}+o_\delta(1),\qquad
 \|\partial_t P_*\|_{L^2_{t,x,y}}=O_\delta(\sqrt\epsilon).
$$
The latter uses $\int(1+|x_*|/\epsilon)^{-2}dx_*=O(\epsilon)$.
Choose $\delta$ small first, then $\epsilon$ small. With physical time
$s\in[0,2R/(b\epsilon)]$ choose
$g(s)=-P_*(R-b\epsilon s)/(b\epsilon)$. Its material output equals
$(\partial_t+U)P_*$ and $g_s=\partial_t P_*$ at that reversed time.
Hence the integrated index has the strictly negative sign of the
limiting output up to the indicated small perturbations, and the
usual spatial mollification gives smooth tests. This proves the
conditional assertion. No claim about existence of the pendulum
input is made here.
