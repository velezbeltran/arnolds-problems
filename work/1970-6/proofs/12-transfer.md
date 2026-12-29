# [1970-6](../../../catalog/1970/1970-6.json) · Pendulum transfer · 29 December 2026

**Candidate proof audit.** I checked [18-cauchy](../attempts/18-cauchy.md)
SHA-256 39ff1595b85482a0f2822cbc5f25e09bc9f460f809218e2212f6620a2849a898
and [17-transfer](../attempts/17-transfer.md)
SHA-256 2fd258d7ea639a19a8df4ec82eb8996863ed99de968df4bc66a161d0a935e4d3.
For fixed positive $m,n$ on the square $2\pi$-torus, the two arguments
together support $T_{\rm first}=O_{m,n}(c^{-1/2}\log\log(1/c))$
for $\cos(mx+ny)+c\cos(mx-ny)$ as $c\downarrow0$. I found no gap in
the transfer or its pendulum input. I did not audit a matching lower
bound here. That is the next independent requirement for an order
statement. This does not address all stationary solutions in the book.

## Turning and frequency checks

Writing the spatial operator as
$\partial_w(2(e+\cos w)\partial_w)+\sin w\,\partial_w$ shows why
the integrable inverse-square-root derivative has no flux atom.
At $x=E+\cos w>0$ one may isolate the pole in a neighborhood
disjoint from $e+\cos w=0$. Thus the differentiated principal value
identity holds at fixed $E$ in the interior. For boundary regularity
one instead works in the moving coordinate $y=e+\cos w$.
On $|y|<d$ all smooth coefficients can be evaluated at $x$
and the differences divided by $x-y$. The latter terms remain smooth
through $x=0$ with every derivative, by the integral formula for a
divided difference. The positive square-root principal value has an
integer-power series near zero. The negative square-root contribution is
$$
 \int_0^d\frac{\sqrt u\,du}{x+u}
 =2\sqrt d-\pi\sqrt x+2\sqrt x\arctan\sqrt{x/d}.
$$
The nonsmooth term is therefore $-\pi\sqrt x B(E,w)$.
The correction contributes $+\pi\sqrt x B(E,w)$, including the
$\cos(\omega l_E)$ factor from expanding the sine. The cancellation
uses the full function of $x$, not just its leading coefficient.
At $w=0,\pi$ no supported energy turns. The compact interior support
also avoids both singular energy endpoints. One-sided smoothness
in $x$ suffices after $x=r^2/2$.

The entire frequency estimate needs a common exponential type.
On a finite cover of the supported turns the power-series factors
can be differentiated using Cauchy estimates on a fixed neighborhood
in the squared argument. The smooth weight itself needs only ordinary
real derivatives. The quotient subtraction introduces one further
derivative, still with only polynomial loss in frequency. At large
energy the separated Cauchy denominator gives $O(E^{-1-j})$ for
$j$ energy derivatives, including after moving-variable angular
differentiation. Application of $X$ loses at most one power of $r$.
After the time multiplier, the real frequency direction retains
exponential decay because $D_0>C+2$. On shifted contours absorb
each fixed derivative polynomial in $Y$ by a constant times $e^Y$.
This permits a single sufficiently small $\gamma$ in
$Y=\gamma e^{\beta|t|}$ for all derivative orders. In particular
the spatial weights are uniform through the time truncation.
The conjugate symmetry follows from the even frequency factors in
$\mathcal U$ and the term $-i\omega$ in $\mathcal G$.

## Trace density and localization

At zero frequency the change $e=2d-1$ cancels the factor two in
the denominator against $de=2\,dd$. The constant-density target on
$|w|<\pi$ is exactly $-\sin(w/2)$. For the cutoff near the upper
endpoint use $Z=\sin^2((\pi-|w|)/2)$. Outside its boundary layer
$Z>2\delta$, differentiation of $(Z-s)^{-1/2}$ under the integral
costs $O(y^{-2})$ then $O(y^{-3})$ with $y=\pi-|w|$.
Squaring and integrating from $y\asymp\sqrt\delta$ gives bounds
$O(\sqrt\delta)$ and $O(1/\sqrt\delta)$ including the factor
$\delta^2$. Inside either layer the same bounds follow from width
$O(\sqrt\delta)$ and amplitudes $O(1),O(\delta^{-1/2})$.
Odd continuation of the upper primitive makes the differentiated
trace even at $\pi$, so no jump contributes. The resulting trace
errors are bounded in $H^{1/2}$ and vanish in $L^2$. This gives
weak convergence in $H^{1/2}$ by finite Fourier testing. Selecting
a subsequence with inner products of distinct terms bounded in
absolute value by $2^{-j}$ for larger index $j$ makes the squared
norm of its first $N$ term average $O(1/N)$. The average is finite,
so the final energy weight still has compact interior support.
No uniform pendulum constants over shrinking supports are needed.

The extension uses only half-integer frequencies. The smallest
absolute frequency $1/2$ gives support $|x_*|<2<\pi$. Each mode
costs $O(|k|+1/|k|)$ in squared $H^1$ norm per unit squared
coefficient. The replacement near the central trace converges in
$H^1$ by the zero-trace integral estimate, after fixing that finite
average. For $F$ the output form is $-(m^2+n^2)/8$ with normalized
area, leaving a strict margin. The time broadening error is $O(1/L)$
in $L^2_tH^1_w$ by the finite first time moment. Choose $L$ once.
Convolution over a fixed support of radius $S$ replaces the decay
constant $a$ by at worst $ae^{-\beta S}$. Hence at $R-1$ the tail
beats all powers of $\epsilon$ for $C_0\beta>1$, including the
$\epsilon^{-1}$ loss from an inner derivative.

## Physical scaling and the index

Write $x=x_*$ locally. The outer apparent singularity at $x=\pm\pi$
reduces to $\sin(u/2)/\sin x=1/(2\sin(x/2))$, smooth across the seams
with the antiperiodic extension. Away from $|x|<\delta$ the extension
has finitely many modes, and $\partial_w^{-1}$ gains the derivative
needed on the other trace term. The outer error is therefore
$O_\delta(\epsilon)$ in $L^2_tH^1$. For the inner error its normal
derivative in pointwise $L^2_t$ is bounded by a constant times
$$
 \frac{x^2}{\epsilon+|x|}
 +\frac{|x|^3}{(\epsilon+|x|)^2}\le 2|x|.
$$
A cutoff derivative on the blend contributes $O(\delta^2/\delta)$.
Integration gives $O(\delta^{3/2})$ with constant independent of the
blend radius. The commutator only sees $-\epsilon\sin w$ times the
normal cutoff derivative and tends to zero for fixed $\delta$.
Choose this radius after the output margin and before $\epsilon$.

The antiperiodic signs cancel under each original torus period.
For the reversed time test, $g_s=\partial_t P_*$ and the material
output is $(\partial_t-A)P_*$. The physical index after division
by the positive time-change factor $1/(b\epsilon)$ has cross term
bounded by $\lambda\|h\|_2\|\partial_t P_*\|_2=O_\delta(\sqrt\epsilon)$.
The other terms have a strictly negative sum by the preceding bounds.
The cutoff ensures vanishing at both time endpoints. This uses
[Le Brigant–Preston, v3, pp. 5–6, Proposition 1 and (6)](https://arxiv.org/pdf/2304.05674v3#page=6)
and the smoothing argument of [17-dynamic](../attempts/17-dynamic.md).
All estimates here were checked analytically.

The first 198 lines of 18-cauchy at SHA-256
11227b8a1312f91c1299f91ee253b60ecf81f9370e578d26652d1fc64627eca7
match the reviewed hash exactly. The appended section on general
characters is outside the antiperiodic transfer reviewed here.
