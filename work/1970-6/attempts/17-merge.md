# A delayed pulse at coalescing saddle levels · 1970-6 · 2026-12-29

**Candidate proof.** For $\psi=\cos u+c\cos v$ on the square $2\pi$
torus as $c\uparrow1$ I propose
$$
 T_{\rm first}\le C(1+|\log(1-c)|)^2 .
$$
This improves the near-coincidence end of [17-band.md](17-band.md)
using the exact pulse of [18-pulse.md](18-pulse.md) and the spatial
charts of [17-pulse.md](17-pulse.md). Use those notes for the index
reference, orbit inversion formulas and temporal sign convention.
The first point requiring independent audit is the decomposition
into an entire part and an early correction. This does not settle
the exactly coincident case.

Put $\varepsilon=\sqrt c$, $b=1-c$, $B=1+|\log b|$,
$S=C_1 B$, $L=C_0 B^2$ with large fixed positive constants.
Use the scaled field
$X=(\sin u/\varepsilon)\partial_v-\varepsilon\sin v\,\partial_u$.
Work first on $\psi>-b/2$, from $v=0$ along the positive branch
$0<u<\pi$ up to $u=0$ or $v=\pi$. Denote elapsed time by $s$,
end time by $T$, and angular coordinate on an orbit by its normalized
flow time. Use the reflected chart $(\pi-u,v-\pi)$ with an overall
minus sign on $\psi<b/2$ as in the earlier pulse, so the unmodified
output in each chart is $\sin v$ in original coordinates. Take a
smooth partition depending on $\psi/b$. Its derivative costs $O(1/b)$.
Below all absolute constants can depend on the fixed cutoffs and $C_1$
but are independent of $C_0$ for $B$ sufficiently large depending on
$C_0$. We will choose $C_1$, then $C_0$, then take $B$ large.

## Two pulses

The entire baseline pair $g^0_\omega,h^0_\omega$ uses exactly the
formulas of 18 with
$P(s)=p(s/L)\operatorname{sinc}^2(2\omega s)$.
Here the superscript 0 refers to this pulse, not to the uncorrected
$\sin v$. Use a smooth cutoff $\theta$ zero below $1$, one above $2$,
and put
$$
 P_1(s)=1+\theta(s/S)(P(s)-1).
$$
For the delayed pair $g^1_\omega,h^1_\omega$ replace $P$ everywhere
by $P_1$, including the endpoint correction. This pair is used only
in the complex disk $|\omega|\le r=\alpha/S$ with small absolute
$\alpha$, say $1/20$. In either case the unreflected output is
$$
 h_*=P_i\sin v +D_i K,\quad
 D_i=\frac{\omega P_i'}{\sin(\omega s)},\qquad
 K=\int_0^s\sin v(t)\,\frac{\sin(\omega t)}{\omega}\,dt
$$
with $P_0=P$. The full output $h$ equals $h_*$ on librations and
$h_*-h_*(T)\mathcal B(T-s)$ on rotations with $\mathcal B$ the function
called $B(d)$ in 18. The rotation correction has width at most
$\varepsilon/4$. The time-integral identity for $J_h$ and inverse
formula (3) of 18 still hold. In fact $D_1$ is holomorphic in the
disk since all new divisions have $s\le2S$. If $T\le2S$,
$\tan(\omega T),\cot(\omega T)$ have no nonremovable poles there
after multiplication by $J_h(T)$, which vanishes at zero. For
$T\ge2S$ use the original endpoint cancellation, since $P_1(T)=P(T)$
and $P_1'(T)=P'(T)$. Thus
$$ (X+i\omega)g^i_\omega=h^i_\omega $$
in the respective frequency domains.

We need two distinct derivative estimates. The early difference
$g^1-g^0$ must be controlled in $H^1$ together with its transport
derivative, on the disk. For the full baseline at high real frequency
it suffices to bound $g^0$ in $L^2$ and $h^0$ in $H^1$.
No uniform $H^1$ estimate on $g^0$ is needed.

## Uniform orbit charts

Set $R=\sin(u/2)/\varepsilon$, $Y=\cos(v/2)$,
$E=R^2-Y^2=(b-\psi)/(2c)$. Here $E<3b/(4c)$.
In scaled time
$$
 \dot R=-FY,\quad \dot Y=-FR,\qquad
 F=\sqrt{1-cR^2}\sqrt{1-Y^2}.
$$
At the initial point $1-cR^2=b-cE\ge b/4$. The coordinate chart
of [17-pulse](17-pulse.md) with $E\le-1/16$ has speed bounded below
uniformly, including near the elliptic center. For $|E|\le1/16$
up to $R+Y=1/2$, integrate in $v$ using
$$
 \frac{ds}{dv}=\frac1{2R\sqrt{1-cR^2}},\qquad
 R^2=E+\cos^2(v/2),\quad 1-cR^2=b-cE+c\sin^2(v/2).
$$
Here $R\ge3/16$ and the right side is at most
$C/\sqrt{b+v^2}$. The time to the section is at most $C B$,
its $E$ derivative is bounded by $e^{CB}$ using the same integral,
and all first physical derivatives of $s$ on this chart cost at
most $e^{CB}$. The same estimates for the integral defining $K$
give $|K|\le CB$ for real $\omega$: indeed
$\int \sin v\,ds\le C$ on this part. Its $E$ derivative at the
section costs at most $e^{CB}$, uniformly for real frequencies, by
$|\sin(\omega t)/\omega|\le t$. All these bounds with derivatives
also apply on the disk for $s\le3S$, with larger constants.

For $R+Y\le1/2$ put $\xi=-\log(R+Y)$ as in the spatial note.
There $R=(e^{-\xi}+Ee^\xi)/2$, $Y=(e^{-\xi}-Ee^\xi)/2$ and
$\dot\xi=F$ bounded above and below. At fixed $\xi$, $F_E=O(1)$.
Thus
$$
 s\le C(B+\xi),\quad \xi\le C+s,\quad
 |s_E|\le e^{CB}+C\xi,\quad
 |\nabla s|\le C(e^\xi+e^{CB-\xi}).
$$
Here and below $\nabla$ denotes physical derivatives, comparable to
$(R,v)$ derivatives in this chart. The time at the turning point or
crossing is obtained at $\xi=-\tfrac12\log|E|$. In particular $T\le
CB$ on the partition overlap $|\psi|\le b/2$. The true period
$P_{\rm orb}$ equals $2T$ or $4T$. Uniformly as $b\to0$ all fixed
moments of $P_{\rm orb}$ are bounded. Indeed the initial integral
above is bounded more precisely by $C(1+|\log(b-cE)|)$, the travel
after the section by $C(1+|\log|E||)$, and the area measure after
orbit integration is $P_{\rm orb}\,d\psi/\varepsilon$ in absolute value. Both
logarithms have uniformly integrable powers in $d\psi$.
For clarity, $|X|=|\nabla\psi|/\varepsilon$, so the exact area
element is $d\psi\,ds/\varepsilon$ in absolute value.

In the logarithmic chart
$$
 |K|\le CB,\qquad
 |\nabla K|\le C(B+\xi)+e^{CB-\xi}(1+\xi)^2 .
$$
To see this, integrate in $\xi$ from $\log 2$. The last integrand
is bounded by $C(B+\xi)e^{-\xi}$. Its $E$ derivative costs at most
$C(B+\xi)e^\xi+C(e^{CB}+\xi)e^{-\xi}$, since
$|\partial_E Y|=e^\xi/2$. Use $|\nabla E|\lesssim e^{-\xi}$,
$|\nabla\xi|\lesssim e^\xi$. The estimates hold for real frequencies
at all times and on the disk up to $3S$. Choose $C_1$ so large that
$s\ge S-1$ forces the logarithmic chart with $\xi\ge C_* B$, where
$C_*$ exceeds all absolute exponent constants from the initial chart
for real frequencies. In particular the gradient estimates there
reduce to $|\nabla s|\le C e^\xi$, $|\nabla K|\le C(B+\xi)$.
Also $T<S-1$ on the partition overlap.

## The delayed spatial error

For real $|\omega|\le r$ let $M=C(1+|\omega|L)^m$ where the fixed
exponent may increase between estimates. We claim
$$
 \|h^1-\sin v\|_\infty\le M B/L^2,\qquad
 \|h^1-\sin v\|_{H^1}^2\le M B^2/L^3 .
 \tag{1}
$$
The error vanishes on the partition overlap and is supported only at
$s\ge S-\varepsilon/4$. By the previous pulse differentiation,
$$
 |P_1-1|\le M s^2/L^2,\qquad |P_1'|\le Ms/L^2,\quad
 |D_1|\le M/L^2,\quad
 |D_1'|\le M\left(L^{-3}\mathbf 1_{s\le L}
                +(SL^2)^{-1}\mathbf 1_{S\le s\le2S}\right).
$$
For the new term $\theta'(s/S)(P-1)\omega/(S\sin(\omega s))$
use $|\omega s|\le2\alpha$ there, so the last factor
$\omega/\sin(\omega s)$ costs $C/s$ and its derivative $C/s^2$.
Since $\sin v=O(e^{-\xi})$ and $s\le C(B+\xi)$, the main part has
the required supremum bound. Its gradient is bounded by
$$
 M\left((B+\xi)^2/L^2+
 B e^\xi(L^{-3}\mathbf 1_{s\le L}
           +(SL^2)^{-1}\mathbf 1_{S\le s\le2S})\right).
$$
The measure in $\xi$ costs at most $C e^{-2\xi}d\xi$ after integrating
the other coordinate. The first term has exponentially small squared
integral in $B$ times $L^{-4}$. The others cost at most
$M B^2(L^{-5}+1/(SL^4))$, since $s\le2S$ implies $\xi\le C+2S$.

The rotation correction occurs only if $S\le T\le L$. At $Y=0$
let $r_*=\sqrt E$. The preceding gradient bound implies
$$
 |h_*(T)|+r_*|\partial_{r_*}h_*(T)|\le M B/L^2
$$
since $r_*=e^{-\xi}$ there and $\sin v=0$.
On its support $d=T-s\le\varepsilon/4$, one has $Y\lesssim r_*$,
$|\nabla d|\lesssim1/r_*$, and area at most $C r_*\,dr_*$
after integrating over $Y$. This follows directly from the integral
for $d$ in [17-pulse](17-pulse.md), with $\varepsilon$ bounded below.
As $T\le L$ implies $r_*\ge e^{-CL}$, the correction costs at most
$MB^2 L^{-4}\int_{e^{-CL}}^1 dr_*/r_*\le M B^2/L^3$.
Reflection and gluing follow as in the earlier pulse. This proves (1).

The same estimates for $h^0$ without any delay, for all real
frequencies, give
$$
 \|h^0\|_{H^1}\le e^{CB}(1+|\omega|L)^m .
 \tag{2}
$$
Indeed for $s\ge S-1$ use the late estimates just given, with the
original entire $D_0$ bounds. Earlier times have gradients bounded
by $e^{CB}$ times the frequency polynomial, using the initial chart
and $\xi\le C+S$. On rotations ending before $S$ the crossing
coordinate $r_*\ge e^{-CB}$ also gives this bound; on the overlap
a partition derivative costs only $O(1/b)$. At the center use the
factor of the polar radius in the outputs as in 18.

## Early difference and its polynomial approximation

With $\mathcal D(g)=\|g\|_{H^1}+\|Xg\|_{H^1}$,
$$
 \sup_{|\omega|\le r}\mathcal D(g^1_\omega-g^0_\omega)\le e^{C_2B}.
 \tag{3}
$$
In fact when $T\ge2S$ the endpoint terms agree, including $J_h(T)$
by the integral identity of 18. For $s\ge2S$ both $J_h(s)$ also
agree, and the difference of the cosine integrals in
$b_0+C_h(s)$ is zero, since the latter uses
$C_h(s)-C_h(T)=-\int_s^T h(t)\cos(\omega t)dt$ plus the endpoint
term. Thus the inverses agree there. For $s\le2S$ their difference
uses only integrals of the output difference up to $2S$ and no
endpoint term. Its derivatives are bounded by $e^{CB}$ as follows.
On the fixed-time segment away from a center, the map from initial
energy and time to position, and its inverse, have first derivatives
at most $e^{CB}$. Indeed the starting position derivative costs at
most $C/\sqrt b$ away from a center, the flow derivative is bounded
by $e^{Cs}$ by the variational equation, and the chart Jacobian has
constant absolute value $1/\varepsilon$. Differentiating the bounded
time integrals and the removable factors costs at most $e^{CB}$,
since $|\omega|s\le2\alpha$ and the endpoint corrections cancel.

For $T\le2S$ the same reasoning applies separately to both pulses.
Outside a fixed neighborhood of the center, the endpoint time has
energy derivative bounded by $e^{CB}$ because $|E|\ge e^{-CB}$
in the logarithmic chart and the remaining compact charts have
bounded or $e^{CB}$ derivatives. In the center use the smooth polar
formula of 18. Tangent factors here have small arguments, and
cotangent poles are canceled by the sine integral $J_h(T)$.
Derivatives remain bounded by $e^{CB}$ using the analytic kernels
$\sin z/z$ and $z\cot z$ on a fixed disk. All formulas agree at
$T=2S$ and across the reflection cuts. For $T\ge L$ the inverses
separately vanish beyond $s=L$, with identical finite-time formulas
through the critical level as in 18. These bounds also give
holomorphy in the indicated graph norm by the equation and dominated
integration. This proves (3). For the baseline alone, the exact
entire-function bound of 18 still holds for fixed $c,L$, since the
two chart seams stay away from the opposite critical level and only
times $O(L)$ occur. Its exponential type is at most $C L$ with
absolute $C$, although its spatial constant may be much larger than
$e^{C_2B}$.

Choose $k=\lceil C_3 B\rceil$ with sufficiently large fixed $C_3$.
Let $R_k$ be the Taylor polynomial of degree $k$ at zero of
$g^1-g^0$, and set
$$
 G_\omega=g^0_\omega+R_k(\omega),\qquad
 H_\omega=(i\omega+X)G_\omega .
$$
These are entire with values in $H^1$ and the same type bound.
By (3), for real $|\omega|\le r/2$,
$$
 \mathcal D(G_\omega-g^1_\omega)\le 2^{-k}e^{C_2B}\le e^{-B}.
 \tag{4}
$$
At all real frequencies one has
$$
 \|G_\omega\|_2+\|H_\omega\|_{H^1}
 \le e^{C_4B}(1+|\omega|L)^m
           \max(1,|\omega|/r)^k .
 \tag{5}
$$
Use Cauchy's estimate on (3), (2), and the baseline inverse bound
$|g^0_\omega|\le C P_{\rm orb}$ for real frequencies from 18.
That last bound uses only the real trigonometric cancellations,
$|\sin v|\le1$, and $T\ge\pi\varepsilon$ on rotations, so applies
in these charts without change.

## Sign and synthesis

For real $|\omega|\le r/2$ the delayed output is bounded by an
absolute constant pointwise, and the part of $g^1$ odd in $v$
is bounded by $C|\omega|P_{\rm orb}^2$. Indeed use the real
bounds of 18 for the unmodified regions, noting the integral identity
for $J_h(T)$ if $T\ge2S$. On the early part $s\le2S$ the new
factor obeys $|P_1'|\le C\omega^2 s$ since $p=1$ there and
$|\omega|s\le\alpha$; hence $|D_1|\le C\omega^2$ and
$|K|\le s^2/2$. If $T\le2S$ the cotangent is bounded by
$C/|\omega T|$ and the tangent is bounded, giving $|b_0|\le CT$
as before. In particular $\|g^1\|_2\le C$. Both outputs are odd in
$v$, including after changing charts. The angular pairing in 18 gives
$$
 (h^1,i\omega g^1)\le -c_5\omega^2
 \qquad (|\omega|\le r/2)
$$
for $B$ sufficiently large, where the pairing takes its real part.
In detail, all orbits of period below $\pi/|\omega|$ contribute
nonpositively by opposite angular orders. A fixed annulus of small
librations, for instance $1/4\le\sqrt{1+E}\le1/2$, has area bounded
below and uniformly nonzero first sine coefficient of $\sin v$.
There $T<S$ so the output is exactly $\sin v$. This supplies a
strict negative multiple of $\omega^2$. The other orbits cost at
most $C\omega^2\int_{P_{\rm orb}\ge\pi/|\omega|} P_{\rm orb}^2$ by
the odd-part bound, which is $o(\omega^2)$ uniformly by the bounded
third moment. This argument includes $\omega=0$ by continuity.

Let $I_\omega$ be the harmonic index of $G_\omega$. Since the
polarization of $Q(h)=\|\nabla h\|_2^2-\|h\|_2^2$ annihilates
$\sin v$, (1) and (4) imply
$$
 I_\omega\le -c_5\omega^2+
 C(1+|\omega|L)^m B^2/L^3+O(e^{-B/2})
 \qquad (|\omega|\le r/2).
 \tag{6}
$$
For larger real frequencies use (5) squared with another polynomial
factor. To suppress this cost, take a real smooth nonzero bump $\phi$
supported in $(-1,1)$, and the Fourier weight
$$
 W(\omega)=\sqrt L\,\widehat\phi(L\omega)
                 \operatorname{sinc}(4\omega/r)^{m_*} ,
 \qquad m_*=\lceil C_6 B\rceil .
$$
Here the power means the integer $m_*$, independent of the fixed
polynomial exponent in the estimates. For $|\omega|\ge r/2$,
$$
 |\operatorname{sinc}(4\omega/r)|\le
 \tfrac12\min(1,r/|\omega|).
$$
Choose $C_6>C_3$ sufficiently large to dominate $e^{2C_4B}$.
The integral of $|W|^2|I_\omega|$ on this tail is then exponentially
small, using rapid decay of $\widehat\phi$ on the scaled line.
At each fixed $\xi=L\omega$ the sinc power tends to 1, since
$m_*/(r L)^2\to0$. Thus integration of (6) against $|W|^2$ gives
$$
 \int_{\mathbb R}|W|^2 I_\omega\,d\omega
 \le -c_7/L^2+C_\phi B^2/L^3+o(L^{-2})
$$
by dominated convergence, where $c_7>0$ uses
$\int \xi^2|\widehat\phi(\xi)|^2d\xi>0$. Fix $C_0$ large enough
for strict negativity since $L=C_0 B^2$. All comparison constants
here are independent of $C_0$ once $B$ is sufficiently large.

Finally invert $WG_\omega$ in time. By the entire type bound, smooth
bump transform decay and the contour shift in 18 it has time support
in $[-C L-4m_*/r,C L+4m_*/r]$ for an absolute $C$. Equivalently
the extra sinc factors convolve with $m_*$ probability boxes of
half-width $4/r$. Conjugate symmetry holds by the formulas and is
preserved by Taylor truncation. Plancherel gives negative index;
spatial mollification as in [17-dynamic](17-dynamic.md) applies in
the transport graph norm. Both $L$ and $m_*/r$ are $O(B^2)$, and
$\varepsilon$ stays bounded below, proving the proposed physical
duration. This argument has not been independently verified.
