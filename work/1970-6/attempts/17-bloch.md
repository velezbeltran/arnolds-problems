# General phase trace transfer · 1970-6 · 2026-12-29

**Conditional extension of [17-transfer.md](17-transfer.md).**
Take independent equal-length integer wave vectors $p,q$,
$\lambda=|p|^2=|q|^2$, $u=p\cdot x$, $v=q\cdot x$, and the stream
$\cos u+c\cos v$. Suppose $k=a p+\tau q$ is a nonzero integer wave
vector with $|k|^2<\lambda$ and $\tau\notin\mathbb Z$. We target
$T_{\rm first}=O_{p,q,k}(c^{-1/2}\log\log(1/c))$ as $c\downarrow0$.
Here is the spatial argument and transfer conditional on the frequency
input in [18-cauchy.md](18-cauchy.md). The first point requiring independent verification
is that the available pendulum inverse has the two free density functions
assumed below. No claim of an unconditional estimate in this note.

In fact the choice of $k$ is always possible for $\lambda>1$. Write
$p=g p_0$ with $p_0$ primitive. If both coordinate unit vectors have
integer $\tau$, then $\det(p_0,q)$ divides both coordinates of $p_0$
and so equals $\pm1$. Thus
$(p_0\cdot q)^2+1=(g|p_0|^2)^2$, forcing $g=|p_0|=1$, a contradiction.

## Required input

Write $\zeta=\exp(2\pi i\tau)\ne1$. Functions of $w$ have multiplier
$\zeta$ under $w\mapsto w+2\pi$, and $H^s$ norms use their orthogonal
series with frequencies in $\mathbb Z+\tau$. Put $z=\sin^2(w/2)$ and
for two arbitrary complex densities $W_A,W_B\in C^\infty_c(0,1)$ define
$$
 A(z)=\int_z^1 W_A(d)\frac{dd}{\sqrt{d-z}},\qquad
 B(z)=\int_0^z W_B(d)\frac{dd}{\sqrt{z-d}}.
$$
Define a primitive $P$ on $0<w<\pi$ and the reflected interval by
$$
 P(w)=A(z)+B(z),\qquad
 P(-w)=A(z)+\zeta^{-1}B(z).
$$
The assumption is that one can approximate $\partial_w P$ in $H^{1/2}$
by $\widehat H(\omega_0,w)$ for arbitrarily small nonzero real $\omega_0$,
where $\widehat H(\omega)=\int H(t)e^{-i\omega t}dt$ and the complex pair
$G,H$ solves the pendulum equation with the same spatial derivative and
time decay bounds as in the earlier note and with multiplier $\zeta$.
The pair may depend on $\omega_0$. In particular an overall frequency
factor vanishing at zero is harmless if it can be divided out at the
fixed carrier frequency. The input of 18 uses $a(e)=W_A((1+e)/2)$,
$b(e)=W_B((1+e)/2)$ and division of the pair by $\omega_0^2$.
Only one carrier is needed, since the two
physical layers require scalar multiples of the same trace.

## Density of the prescribed traces

We show that traces $\partial_w P$ as above are dense in $H^{1/2}$.
One may first restrict to smooth target $h$ vanishing in neighborhoods
of $0,\pi$ modulo $2\pi$. Indeed trigonometric sums with the given
multiplier are dense. Removing each point by a smooth bump supported
at scale $\delta$ costs a bounded $H^{1/2}$ norm, by the geometric
mean of the $O(\delta^{1/2})$ and $O(\delta^{-1/2})$ bounds in $L^2$
and $H^1$. The removed part tends weakly to zero by density. Finite
convex combinations therefore give arbitrarily small strong errors
while retaining vanishing near the points.

There is a unique primitive $P=\partial_w^{-1} h$ by the nontrivial
multiplier. Solve the two displayed equations algebraically for $A,B$.
One has $B=0$ near $z=0$, $A=0$ near $z=1$, and both are constant
near either endpoint, since $P$ is constant there and
$P(\pi)=\zeta P(-\pi)$. In particular their $z$ derivatives have compact
interior support. The Abel inverses
$$
 W_A(d)=-\frac1\pi\int_d^1\frac{A'(z)}{\sqrt{z-d}}\,dz,\qquad
 W_B(d)=\frac1\pi\int_0^d\frac{B'(z)}{\sqrt{d-z}}\,dz
$$
are smooth up to the endpoints, as seen by translating the integration
variable. Substitution recovers $A,B$ by Fubini and the integral of
$[s(1-s)]^{-1/2}$ on $(0,1)$. The remaining defects are the possibly
nonzero values $W_A(0),W_B(1)$.

To force these values to zero it suffices to impose the moments
$$
 M_A(h)=\int_0^\pi\frac{-h(-w)-\zeta^{-1}h(w)}{\sin(w/2)}\,dw=0,
 \qquad
 M_B(h)=\int_0^\pi\frac{h(w)+h(-w)}{\cos(w/2)}\,dw=0.
$$
Indeed the numerators are $(1-\zeta^{-1})$ times the $w$ derivatives
of $A,B$ respectively. These conditions can be achieved at arbitrarily
small additional $H^{1/2}$ cost. Fix a smooth real bump $\phi$ supported
in $(1,2)$ with $\int\phi(v)dv/v=1$. Use
$$
 b_L(w)=L^{-1}\sum_{\ell=2}^{L+1}\phi(2^\ell w)
$$
on $(-\pi,\pi)$ and extend with the multiplier. Its $H^{1/2}$ norm
is $O(L^{-1/2})$. In fact for $j\le\ell$ the $H^{1/2}$ inner product
of the two bumps is bounded by the product of the $H^1$ norm at $j$
and $L^2$ norm at $\ell$, hence by $C2^{(j-\ell)/2}$. This estimate
also applies to the reflected bump $b_L(\pi-w)$ on $(0,\pi)$, set
to zero on $(-\pi,0)$ and extended by the same multiplier.
The moment columns of these two functions tend to
$(-2\zeta^{-1},0)$ and $(0,2)$, since the singular reciprocals equal
$2/w+O(w)$ and $2/(\pi-w)+O(\pi-w)$ at the respective ends and the
other weights are bounded there. For any fixed preliminary $h$ the
two coefficients solving the moment equations thus stay bounded as
$L\to\infty$. The corrected $h$ still vanishes near both points.

Finally cut off $W_A$ near $d=0$ and $W_B$ near $d=1$ at scale
$\delta$. For $W_A$ the omitted term has the form
$d\,V(d)\chi(d/\delta)$ with $V$ smooth and $\chi$ supported near zero.
Its right Abel integral is $\delta^{3/2}$ times a uniformly smooth
function of $z/\delta$, supported where $z\lesssim\delta$, by putting
$d=z+\delta s$. Thus its $w$ derivative is $O(\delta)$ and second
derivative $O(\sqrt\delta)$ on a set of length $O(\sqrt\delta)$.
Reflection gives the same for $W_B$. The trace errors tend even to
zero in $H^1$. This proves the required density.

## Both physical layers and the carrier

In the preceding transfer argument choose the orientation and time
reversal so the scaled transport is
$U=-\epsilon^{-1}\sin u\,\partial_v+\epsilon\sin v\,\partial_u$,
$\epsilon=\sqrt c$, with time scale $|\det(p,q)|\epsilon$.
Use the complex target
$F=e^{i(au+\tau v)}$, with output form
$Q(F)=(|k|^2-\lambda)\|F\|_2^2<0$. The scaled time variable below
is integrated with ordinary Lebesgue measure. For $j=0,1$ put
$$
 s_j=(-1)^{j+1},\quad r=s_j(u-j\pi)/\epsilon,\quad
 w=v-j\pi,\quad C_j=e^{i(a+\tau)j\pi}.
$$
On both layers $U=\epsilon^{-1}\sin(\epsilon r)\partial_w-
\sin w\partial_r$ and the desired trace is $C_j e^{i\tau w}$.
Apply the density and input assumption to approximate $e^{i\tau w}$
by $\widehat H(\omega_0)$ in $H^{1/2}$. Extend the two trace errors
independently in disjoint strips by the same Fourier extension as in
the earlier note, replacing $k$ there by $\nu\in\mathbb Z+\tau$,
and shrinking its cutoff support to $|\nu(u-j\pi)|<d_0$ with
$d_0<(\pi/4)\operatorname{dist}(\tau,\mathbb Z)$.
Use period multipliers $e^{2\pi ia},\zeta$ in $u,v$ respectively.
Every resulting field is periodic in the physical torus, since the
multiplier under an integer spatial translation by $2\pi l$ is
$e^{2\pi i k\cdot l}=1$. The two fixed coordinate changes preserve
equivalence of Sobolev norms and normalized quadratic averages.

As before choose a sufficiently accurate approximation, then flatten the
extended field to its traces in fixed narrower strips. This gives a
linear map $\mathcal L(a_0,e)$ taking a scalar and one trace to an
output equal to $C_j e(w)$ near each layer and with
$Q(\mathcal L(1,\widehat H(\omega_0)))<0$. Take
$a_0(t)=L^{-1/2}e^{i\omega_0 t}\varphi(t/L)$ for the same bump as
before. For $e=a_0*H$ one has
$$
 \|e-a_0\widehat H(\omega_0)\|_{L^2_t H^1_w}
 \le L^{-1}\|\varphi'\|_2\int |t|\|H(t)\|_{H^1_w}\,dt
$$
by factoring out the oscillation before estimating the translated
bump. Convolve $G$ likewise. Fix sufficiently large $L$, truncate in
time as before, and patch the inner primitives $C_j\widetilde P$
(where $\widetilde P=\eta_R(a_0*G)$) to the common exterior primitive
$-\epsilon(\sin u)^{-1}\partial_v^{-1}\mathcal L(a_0,\widetilde e)$.
The denominator stays away from zero outside the fixed inner strips.
All patch errors and time derivative bounds in the earlier note are
unchanged, with two disjoint transitions. If $\det(p,q)>0$ the scaled
transport $U$ already has the physical sign for the convention
$\{\psi,g\}=\psi_x g_y-\psi_y g_x$, so take
$g(s)=P_*(|\det(p,q)|\epsilon s-R)/(|\det(p,q)|\epsilon)$.
For negative determinant use the earlier reversed test. The sum of
the real and imaginary indices is negative, so one real field suffices.

## Periodic trace extension for general flat tori

Suppose \(p,q\) are independent equal-length dual vectors on any flat two-torus, and \(k=a p+\tau q\) is a shorter nonzero dual vector with \(\tau\in\mathbb Z\setminus\{0\}\). The same transfer applies given the following modified input. Periodic pendulum outputs at a common nonzero carrier must approximate \(e^{i\tau w}\) in \(H^{1/2}\), with the spatial and temporal bounds of [17-transfer](17-transfer.md). Density among mean-free traces suffices.

In fact the pendulum output is mean-free at every time under these bounds. For the average in \(w\) of the equation write
\[
 \overline{H}=\partial_t\overline G-\overline{\sin w\,G_r}.
\]
Sending \(|r|\to\infty\) gives zero, directly or in distributions in time by testing and integrating by parts. Subsequently \(\overline G=O((1+|r|)^{-2})\) by integrating in time from the nearer infinite endpoint and using the extra derivative decay. If the input admits a common scalar limit \(C(t)\) plus a remainder satisfying the bounds, replace \((G,H)\) by \((G-C,H-C')\). This orthogonally projects the output to its mean-free part and cannot worsen the approximation. If the two scalar limits are initially specified separately, the displayed equation gives identical derivatives at the two ends, and time decay forces equality.

Now \(e^{i\tau w}\) itself has zero mean. In the trace extension use only modes \(\nu\in\mathbb Z\setminus\{0\}\), with fixed support parameter \(0<d_0<\pi/4\). All cutoffs used for extension, flattening, and patching depend only on \(u\) or time. The extended and flattened output is mean-free in \(v\) for each fixed \(u\). Its exterior primitive thus uses the bounded mean-free inverse of \(\partial_v\), which gains one derivative exactly as before. No inverse on a constant mode is required. The two layer coefficients are still \(C_j=e^{i(a+\tau)j\pi}\), and the phase after one \(u\) period is \(e^{2\pi i a}\). The physical periods satisfy the character condition since \(k\) is dual. Equivalently the function is a physical plane wave times a function separately periodic in \(u,v\). Normalized physical averages reduce to normalized two-angle averages by the finite covering. This proves the same conditional upper order \(O(c^{-1/2}\log\log(1/c))\) for fixed vectors.

This extension does not handle a shorter vector parallel to \(p\) alone. For example, if the dual lattice has basis \(p/g,q\) with integer \(g>1\) and \(|p\cdot q|/|p|^2\le1/(2g)\), every vector \(m p/g+nq\) with \(n\ne0\) has length at least \(|p|\). For \(|n|=1\) use \(m^2-|m|\ge0\) in the squared norm, and for larger \(|n|\) just project perpendicular to \(p\).
