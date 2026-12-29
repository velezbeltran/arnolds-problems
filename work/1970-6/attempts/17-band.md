# Polynomial time at unequal first modes · 1970-6 · 2026-12-29

**Candidate proof for audit.** For $H=\cos x+c\cos y$ on the square
$2\pi$ torus and $c\downarrow0$ I propose
$$ T_{\rm first}\le C c^{-5/2}. $$
This improves the small-$c$ end of [17-unequal](17-unequal.md).
The first point for independent audit is the gluing of the analytic
family at critical energies. Sharpness is unresolved. The index is that
of [Le Brigant and Preston, §2.3 (6), p. 6](https://arxiv.org/pdf/2304.05674v3).
The geometric implication uses the lead article.

## Setup

Let $0<c<1/8$, $s=\sqrt c$, $b=1-c$,
$X=c\sin y\,\partial_x-\sin x\,\partial_y$. Spatial $L^2$ norms use
normalized area. Choose $N=\lceil C_0/c\rceil$ with sufficiently
large absolute $C_0$. Write $\delta=4^{-2N}$ and $\ell_j=4^{-j}/16$
for $1\le j\le N$. Constants in exponents below are independent of
$c,N$; powers of $1/c$ cost at most $\exp(CN)$. Set
$\eta=\exp(-D N)$ for a sufficiently large fixed $D$.
Consider complex frequency $|\omega|\le r_0=\alpha s/N$ for a
sufficiently small fixed $\alpha>0$. We will take constants in the
order $C_0,D,\alpha$.

Take the smooth real primitive of [18](18-fundamental.md)
$$
 f_*=(x-\pi\operatorname{sgn}(x)\chi(H))/c,\quad -\pi<x<\pi,
$$
where $\chi$ is zero above $1/4$ and one below $-1/4$. Then
$X f_*=\sin y$. Near each saddle $(0,\pi),(\pi,0)$ use signed
coordinates $(x',y')$ relative to that point and multiply $f_*$
by $1-\rho(x'/(s\delta))\rho(y'/\delta)$, with $\rho$ smooth even,
one on $[-1,1]$, supported in $(-2,2)$. Call the result $f$.
Near either saddle $f_*=x'/c$. Put $h_0=Xf$ and
$Q(h)=\|\nabla h\|_2^2-\|h\|_2^2$. On each cutoff box
$|Xf-\sin y|\le C\delta$, with $x,y$ derivatives bounded by
$C/s,C$ respectively. This follows by scaling the box to fixed
size, where $X$ has coefficients of size $O(s)$ in $C^1$.
Hence
$$
 \|h_0-\sin y\|_{H^1}\le C\delta/\sqrt s,\qquad
 \|f\|_{C^1}+\|h_0\|_{C^1}\le\exp(CN).
$$

## Analytic correction on the critical arcs

We will construct a holomorphic family $e_\omega$ with
$$
 \|e_\omega\|_{H^1}\le \nu s^{-1/2},\qquad
 \|e_\omega\|_{C^1}\le\exp(C_D N)
 \tag{1}
$$
for any sufficiently small fixed $\nu>0$ by choosing $C_0$ large.
In $|H-b|\le2\eta$, the portion outside
$|y-\pi|<\delta/2$ modulo $2\pi$ consists of two arcs on each level
$h=H$, parameterized by
$$
 x=\pm x_h(y),\quad x_h(y)=\arccos(h-c\cos y),\quad
 -\pi+\delta/2\le y\le\pi-\delta/2 .
$$
Indeed $1-h+c\cos y=c(1+\cos y)+O(\eta)$ and
$\eta\ll c\delta^2$. On these graphs $|\sin x|\asymp
s(\pi-|y|)$ and the elapsed flow time across each arc is
$O(N/s)$. The omitted physical pieces have $|x|<s\delta$,
so $f$ vanishes there and on neighborhoods of the arc endpoints.
The estimate holds by $1-\cos x\le c\delta^2/8+2\eta$ there.
Use time $\tau$ measured from the initial endpoint in flow orientation.

Start with one branch, say $x>0$. Take smooth nonnegative $\phi$
of integral one supported in $(1,2)$ and smooth $\chi_1$ supported
on $(-1,1)$ equal to 1 near zero. Use
$$
 B(x,y)=\frac{\sin x}{cN}\sum_{j=1}^N
 \frac{\phi((\pi-y)/\ell_j)}{\ell_j}
 \chi_1\left(\frac{H-b}{\kappa c\ell_j^2}\right)
$$
on $x>0$, zero on the other branch, periodically extended, with
small fixed $\kappa>0$. The supports satisfy $|\sin x|\asymp
s\ell_j$, so this extension is smooth. On the indicated critical
strip the integral of $B$ in arc time is exactly $1/c$, since
$d\tau=|dy|/|\sin x|$ and the energy cutoffs are one. The absolute
integral of $f$ is at most $C/c$ by boundedness of $x/\sin x$
on the arc. Define
$$
 A(h,\omega)=
 \frac{\int_{\rm arc} e^{i\omega\tau} f\,d\tau}
      {\int_{\rm arc} e^{i\omega\tau} B\,d\tau}.
$$
The denominator differs from $1/c$ by at most $C\alpha/c$.
Thus $A$ is holomorphic and bounded by an absolute constant.
It also satisfies
$$ |\partial_h A|\le\exp(C_2N)\quad (|h-b|\le2\eta) $$
with $C_2$ independent of $D$. Indeed in the fixed $y$ interval all
derivatives needed cost only powers of $(s\delta)^{-1}$, by implicit
differentiation of the graph, its time integral, the bump factors and
the nonvanishing denominator. The bound on $|\omega\tau|$ above
uses only the truncated arc length.

For this branch use the correction
$$
 B(x,y)\left[A(b,\omega)+
 \rho((H-b)/\eta)(A(H,\omega)-A(b,\omega))\right].
$$
For the negative branch take the same construction replacing
$\sin x$ by $|\sin x|$ on its support and measuring time in its own
orientation. For the other critical strip translate by $(\pi,\pi)$,
which negates $H$ and reverses flow orientation. In every case use
the actual $f$ and oriented time. Let $e_\omega$ be the sum.
For each arc on $|h\mp b|\le\eta$ we have exactly
$$
 \int_{\rm arc} e^{i\omega\tau}(e_\omega-f)\,d\tau=0 .
 \tag{2}
$$
All corrections vanish in the omitted saddle pieces.

The constant-coefficient terms have squared $H^1$ norm
$O(1/(Ns^3))$ by the disjoint scale estimate of
[17-unequal](17-unequal.md). Explicitly, without $1/N$, the size
on scale $\ell_j$ is $O(1/s)$, first derivatives are
$O(1/(c\ell_j))$, and area is $O(s\ell_j^2)$.
The terms involving $A(H)-A(b)$ have first derivatives and size
at most $\exp(C_3 N)$ with $C_3$ independent of $D$, since the
factor $\eta^{-1}$ from the cutoff is canceled by the difference.
Their support has area at most $C\eta N/s$ by graph integration.
Choose $C_0$ first, $D$ large enough next, and $\alpha$ small
throughout the prescribed bounds. This proves (1).

## Inverting the transport

We solve
$$ (X+i\omega)g_\omega=h_\omega=h_0+i\omega e_\omega,\qquad
 g_\omega=f+v_\omega . $$
On $|H\mp b|\le\eta$ take, along each truncated arc,
$$
 v_\omega(\tau)=i\omega\int_0^\tau e^{-i\omega(\tau-t)}
                     (e_\omega-f)(t)\,dt .
$$
By (2) this vanishes near both ends and extends by zero across
the omitted saddle parts. This formula is smooth on the whole
strip including the critical level itself, since the arcs are
smooth in the fixed graph chart. In particular
$|v_\omega|\le C|\omega|/c$ there, and the first spatial derivatives
cost at most $\exp(C_D N)$ by the same chart estimates.
The area of this strip is at most $C\sqrt\eta$ by fixing $y$
and bounding the lengths of inverse images under $\cos x$ of
intervals of length $2\eta$.

On $|H\mp b|>\eta/2$ for both signs let $P(h)$ be the period
of the regular orbit, extended at the centers. We use
$$
 1\lesssim P(h)\le C_D N/s,\qquad |P'(h)|\le\exp(C_D N).
 \tag{3}
$$
On the middle graphs $P=\int dy/\sqrt{1-(h-c\cos y)^2}$.
For $h\ge0$ the denominator is bounded below by a constant times
$\sqrt{b-h+c(\pi-|y|)^2}$, using $-\pi\le y\le\pi$, and for
$h\le0$ translate. This proves the bounds by integration and
differentiation. In the positive cap $h>b$ put
$k^2=(1+c-h)/(2c)$ and $\sin(y/2)=k\sin\theta$ in the
positive quadrant. Four times its travel time is
$$
 P(h)=\frac4s\int_0^{\pi/2}
 \frac{d\theta}{\sqrt{1-k^2\sin^2\theta}
                  \sqrt{1-c k^2\cos^2\theta}} .
$$
Here $1-k^2\ge\eta/(4c)$, giving (3), with smooth dependence on
$k^2$ up to zero. The negative cap follows by translation.

Write $\Phi_t$ for the flow of $X$. On these regular regions take
$$
 v_\omega(p)=\frac{i\omega}{1-e^{-i\omega P}}
    \int_0^P e^{-i\omega t}(e_\omega-f)(\Phi_{-t}p)\,dt .
$$
The singularity at zero is removable and no other pole occurs after
choosing $\alpha$ sufficiently small in (3). This solves the equation
by periodic integration. On the overlap the two formulas agree by
uniqueness on each closed orbit for nonzero $\omega$, then by
continuity at zero. The flow derivative over time $P$ costs at most
$\exp(C_D N)$ since in the frame $(dx/s,dy)$ the velocity Jacobian
has norm at most $s$. Thus we have a spatially smooth family,
holomorphic in frequency, with
$$
 \sup_{|\omega|\le r_0}\big(\|g_\omega\|_{H^1}
             +\|Xg_\omega\|_{H^1}\big)\le\exp(C_D N).
 \tag{4}
$$
The second bound follows from the equation. Holomorphy also holds
in these norms by the displayed bounded formulas and differentiation
under finite integrals.

## Strict sign on a frequency band

Take $r_0/4\le\omega\le r_0/2$ real. Write real parts of spatial
pairings as $(\cdot,\cdot)$. The harmonic index per unit time is
$$
 E_\omega=Q(h_\omega)+(h_\omega,i\omega g_\omega).
$$
Since the polarization of $Q$ annihilates $\sin y$,
$$
 Q(h_\omega)\le
 2C^2\delta^2/s+2\omega^2\nu^2/s .
$$
By skew symmetry of $X$ and $(f,i\omega Xf)=0$ for real $f$,
$$
 (h_\omega,i\omega g_\omega)=
 \omega^2\big((f,e_\omega-g_\omega)+(e_\omega,g_\omega)\big).
 \tag{5}
$$
The contribution inside the parentheses from $|H\mp b|\le\eta$
is $o(1/s)$, since the area is $O(\sqrt\eta)$, $f,g_\omega$
there are $O(1/c)$, and $e_\omega$ is $O(1/s)$ by its disjoint
bump formula. All small-order terms here are for $c\to0$.

On the remaining invariant region project orthogonally by the
time average $\Pi$ on each orbit. This is an orthogonal projection
by the area formula $dh\,d\tau$ on regular levels. Put
$F=(1-\Pi)f$, $E=(1-\Pi)e_\omega$. By the equation,
$\Pi g_\omega=\Pi e_\omega$. Also
$$
 (1-\Pi)g_\omega=F+v,\qquad
 \|v\|_2\le C_D\alpha(\|F\|_2+\|E\|_2).
$$
Indeed $v$ is the mean-zero solution of
$(X+i\omega)v=i\omega(E-F)$, so the claim follows by angular
Fourier series using (3) and $|\omega|P\le C_D\alpha$.
Moreover $\|F\|_2^2\ge c_1/s$ for an absolute $c_1>0$.
On the positive cap $f$ is odd in $x$, so has average zero there.
The box $s/2<x<s$, $|y|<\pi/4$ lies in this cap away from the
strip and $f=x/c$ there.

Consequently the parentheses in (5) on the remaining region equal
$$
 -\|F\|_2^2+2(F,E)+(E-F,v)+\|\Pi e_\omega\|_2^2.
$$
By (1) and the preceding lower bound these are at most
$-\|F\|_2^2/2$ if $\nu$ is sufficiently small, then $\alpha$
sufficiently small depending on $D$. Taking $\nu$ small enough
also for the bound on $Q$, and noting $\delta=o(r_0)$, we get
$$ E_\omega\le -c_2 r_0^2/s $$
uniformly on the band with an absolute $c_2>0$.

## Finite endpoint test

Expand $g_\omega=\sum_{j\ge0}g_j\omega^j$ about zero. By Cauchy's
formula and (4), on the indicated band the degree $k$ partial sum
$G_k(\omega)$ has error at most $2^{-k}\exp(C_D N)$ in the sum of
the two norms from (4). The quadratic index is continuous there,
with error at most $C2^{-k}\exp(2C_D N)$ by polarization. Thus
$k=\lceil C_4 N\rceil$ for sufficiently large fixed $C_4$ preserves
strict negativity uniformly on the band.

Put $T=8\pi(k+2)/r_0$, and
$a(t)=e^{3ir_0t/8}\sin^{k+2}(\pi t/T)$ on $[0,T]$. Define
$$ g(t)=\sum_{j=0}^k i^{-j} a^{(j)}(t)g_j . $$
This vanishes at both endpoints. Each temporal frequency $\omega$
of $a$ lies in the required band, and two distinct ones differ by
a nonzero integer multiple of $2\pi/T$. The time integral of the
complexified index is therefore $T$ times the sum of the negative
harmonic indices of $G_k(\omega)$ weighted by squared moduli of
the corresponding coefficients of $a$. One real component gives
a negative variation, also after smooth approximation of the time
factors in $H^1_0$. Since $T=O(N^2/s)=O(c^{-5/2})$, the proposed
upper bound follows. No numerical sign test is used.

## Extension as the saddle levels merge

The same argument yields the uniform candidate bound for $0<c<1$
$$
 T_{\rm first}\le C c^{-5/2}(1+|\log(1-c)|)^4 .
$$
Here are the changes for $1/8\le c<1$. Put $L=1+|\log b|$ and take
$N=\lceil C_0 L^2/c\rceil$, $\ell_j=4^{-j}\sqrt b/16$, and replace
$\chi(H)$ in $f_*$ by $\chi(H/b)$. Other scales remain the same.
In particular $\delta\ll b$ and $\eta\ll c\delta^2$. The cutoff of
$f_*$ still modifies the local coordinate only where its branch is
constant. On the rest of the torus derivatives can cost powers of
$1/b$, which are absorbed by $\exp(CN)$. The cap box used for the
lower bound on $F$ still works.

On the positive critical strip the truncated graph now satisfies
$$
 \sin x_h(y)\asymp
 s(\pi-|y|)\sqrt{b+c\sin^2(y/2)},\qquad |y|\le\pi-\delta/2 .
$$
This follows by factoring $1-(h-c\cos y)^2$ and using
$|h-b|\le2\eta$. Its distance from the opposite seam $x=\pi$
is at least a constant times $\sqrt b$, so no opposite saddle
cutoff enters. The elapsed time is bounded by $C(N+L)/s$ by
integrating on the two half intervals separately, and
$\int |f|d\tau\le CL/c$, since
$x_h/\sin x_h\le C/\sqrt{1+\cos x_h}$.
All derivative estimates on the fixed arc use powers of
$(s b\delta)^{-1}$. The support of every $B$ stays within distance
$b/4$ of its own critical level because of the factor $\sqrt b$
in $\ell_j$. Thus the coefficient $A$ now costs $CL$ and the
squared correction norm costs $CL^2/(Ns^3)$, still sufficiently
small. The pointwise bounds on the critical strips may gain a
factor $L$, harmless against the exponentially small area.

In (3) for middle graphs with $h\ge0$, near $y=0$ the additional
denominator $\sqrt{1+h-c\cos y}$ is bounded below by a constant
times $\sqrt{b+c y^2}$. This costs $O(L/s)$ in the period.
Near $y=\pm\pi$ use the original bound. For cap periods the
second denominator may now be small near $\theta=0$, but there
the first is bounded below. On $[0,\pi/4]$ use
$1-c k^2\cos^2\theta\ge b+c\sin^2\theta$ and on $[\pi/4,\pi/2]$
the second denominator is bounded below, again giving (3).
All derivative costs are polynomial in $(b c\eta)^{-1}$.
The disk, projection and Taylor arguments consequently apply with
the new $N$, giving the stated duration. Estimates originally
expressed as small-order terms follow here from $N\to\infty$
as $c\uparrow1$. On any compact subinterval of $(0,1)$ the same
bounds follow by increasing $C_0$ uniformly, or by strict negativity
and continuity of a fixed test near each amplitude followed by a
finite cover. No conclusion is drawn at the coincident levels $c=1$.

## Improved shear exponent using antisymmetric pulses (idea of 18)

**Stronger candidate.** The following modification proposed by reviewer
18 after the preceding derivation gives
$T_{\rm first}\le C c^{-3/2}$ as $c\downarrow0$. Take $c$ sufficiently
small and keep the original choices except $N=\lceil C_0/s\rceil$.
We specify the constants independently below because the correction
estimate now depends on $\alpha$.

In the positive critical strip, for the moment quotient only,
measure $\tau$ from $y=0$ on each
truncated branch. Thus on the positive branch
$\tau(y)=-\int_0^y dt/\sin x_h(t)$ and on the negative branch
it is the opposite. Use a single smooth pulse for both branches,
with $\rho$ as in the setup:
$$
 B_*(x,y)=\frac1{sN}\sum_{N/2\le j\le N}
 \rho(x/\ell_j)
 \left[\phi((\pi-y)/\ell_j)-\phi((\pi+y)/\ell_j)\right]
 \quad (-\pi<x,y<\pi).
$$
On these annuli and $|h-b|\le2\eta$, $|x_h(y)|\le C s\ell_j$
so the first cutoff equals one. Each support has area $O(\ell_j^2)$,
so $\|B_*\|_{H^1}^2\le C/(s^2 N)$ by disjointness. There is no
energy cutoff on the main part of this pulse. It is odd in $y$ and
even in $x$. Therefore its time integral vanishes on every regular
orbit by reflection in $y$, including rotating orbits individually.

Define $A$ by the same quotient of exponential moments with this
pulse and the centered time. Its numerator on the positive branch
is even in $\omega$ by $y$ symmetry of $f$ there, its denominator odd.
On the negative branch both moments change sign, so the quotient is
the same. More precisely, for $0<|\omega|\le r_0$,
$$
 \left|\int e^{i\omega\tau}B_*\,d\tau\right|
 \ge c_3|\omega|N/s^3.
$$
Indeed the constant term vanishes and the linear moment has that
size after multiplying by $|\omega|$. All contributions to
$\tau B_*$ have one sign on a given branch,
$|\tau|\asymp N/s$ on every active annulus by the graph estimate,
and each bump of height $1/(sN)$ has unsigned time integral
comparable to $1/(s^2 N)$. The exponential remainder is at most
$C\alpha$ times the absolute linear contribution. Thus
$|\omega A|\le Cs/N$, with $\omega A$ holomorphic through zero.
The $h$ derivative of $\omega A$ costs at most $\exp(C_2 N)$ by
differentiating the denominator after dividing by $\omega$,
using $(e^{i\omega\tau}-1)/\omega$. These estimates are uniform
for all sufficiently small $\alpha$.

Use the correction with $B_*$ and this common quotient, and likewise
in the translated strip by the same symmetries. The translated
pulse is also odd under $y\mapsto-y$. The two underlying supports
near the different saddles are disjoint and do not meet the other's
critical strip. Now $i\omega e_\omega$ is holomorphic on the disk
and (2) holds off zero. On the real band alone we have
$$
 \|e_\omega\|_{H^1}^2\le C/(\alpha^2 s^2 N)+\exp(-N),
$$
by the same difference cutoff estimate as before. On the full disk
the corresponding $C^1$ bound for $i\omega e_\omega$ is exponential.
Choose $D$ sufficiently large independent of $C_0$, since for
$N\ge1/s$ all reciprocal powers of $s$ are absorbed uniformly.
Then choose $\alpha$ sufficiently small for the period and sign
estimates, finally $C_0$ sufficiently large depending on $\alpha$
to get the desired $\nu$. The estimate for the real band on the
critical strip may use $|e_\omega|\le C/(\alpha s)$.

In the arc formula for $v_\omega$ use elapsed time from the initial
endpoint as before, since a time translation preserves (2).
This formula is holomorphic directly, as it uses
$i\omega(e_\omega-f)$. On the remaining region use that the average
of $e_\omega$ vanishes for every regular orbit by oddness in $y$ and
the fact that the coefficient depends only on $H$. Thus in its term
in the periodic formula replace $e^{-i\omega t}$ by
$e^{-i\omega t}-1$ under the integral. This cancels the simple pole
of $e_\omega$ and introduces at most polynomial factors in $P$.
The bound (4), overlap uniqueness, strict sign on the real band and
finite endpoint argument therefore still apply. With the new $N$,
$N^2/s=O(c^{-3/2})$, as claimed. This improves only the small-$c$
end of the preceding uniform estimate.
