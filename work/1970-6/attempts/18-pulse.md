# 1970-6 · Exact time pulse at the first eigenvalue · 2026-12-29

[Catalog](../../../catalog/1970/1970-6.json) · **Candidate argument using the companion
[spatial estimates](17-pulse.md).** For \(\psi=\cos u+c\cos v\) on the
orthonormal square flat \(2\pi\)-torus, the target is
\[
                    T_{\rm first}\lesssim c^{-1}\qquad(c\downarrow0).
\]
Together with the [candidate lower estimate](18-first-scale.md) this
would give a two-sided order. The first checks required are the localized
cost of the odd-output correction and continuity of the inverse at
the saddles. This uses [Le Brigant and Preston](https://arxiv.org/pdf/2304.05674v3)
§2.3 (6) for the index and concerns §6 p. 16.

Set \(\varepsilon=\sqrt c,\ L=C_0/\varepsilon\) with a large fixed
\(C_0\). Scale time by \(\varepsilon\) and reverse if needed to use
\[
 X=(\sin u/\varepsilon)\partial_v-\varepsilon\sin v\,\partial_u .
\]
The desired time support has scaled length \(O(L)\).
We construct a family \((i\omega+X)g_\omega=h_\omega\), entire in
complex frequency. For real frequencies use the harmonic index
\[
  I_\omega=\|\nabla h_\omega\|_2^2-\|h_\omega\|_2^2+
                   \operatorname{Re}\langle h_\omega,i\omega g_\omega\rangle.
                                                               \tag{1}
\]
Integration over frequency gives the time-dependent index up to
a positive factor by Plancherel.

## The pulse

Work in the chart \(\psi>-1/4\), so \(|u|<2\pi/3\) for small
\(\varepsilon\). Use the orbit segment starting at \(v=0,\ u>0\),
and moving forward in \(X\)-time \(s\). Stop at \(s=T\) when it
reaches \(v=\pi\) for rotations or \(u=0\) for librations. The
full period is \(2T\) or \(4T\), respectively. Reflect in \(v=0\)
with odd sign and in \(u=0\) with even sign for the output.
The other chart uses \((\pi-u,v-\pi)\) and an overall minus sign,
so \(X\) has the same expression and the two uncorrected outputs
are both \(\sin v\). Blend outputs and inverses with smooth
partition weights depending on \(\psi\), subordinate to
\(\psi>-1/4,\ \psi<1/4\). The weights commute with \(X\).

Write \(h_0(s)=\sin v(s)\), and let \(p\) be a fixed smooth cutoff
equal to one near zero and zero near and beyond one. Define
\[
 J(s)=\int_0^s h_0(t)\sin(\omega t)\,dt,\quad
 P(s)=p(s/L)\operatorname{sinc}^2(2\omega s),\qquad
 h_*(s)=P(s)h_0(s)+\frac{P'(s)}{\sin(\omega s)}J(s).
\]
Here \(\operatorname{sinc} z=\sin z/z\), filled in at zero. The
quotients in the output are removable. For instance, for \(z=\omega s\)
\[
 \frac{\operatorname{sinc}^2(2z)}{\sin z}
       =\frac{\sin z\cos^2 z}{z^2},\quad
 \frac{(\operatorname{sinc}^2(2z))'}{\sin z}
       =2\cos z\,\frac{2z\cos(2z)-\sin(2z)}{2z^3}.
\]
The first quotient is used with \(J(s)\), which vanishes at
\(\omega=0\), and \(p'\) is supported away from zero.
Crucially \(\int_0^s h_*(t)\sin(\omega t)\,dt=P(s)J(s)\).

On rotations we must have output zero at \(s=T\) to reflect oddly.
Put \(d=T-s,\ \chi(d)=\chi_0(d/\varepsilon)\) where \(\chi_0\)
is smooth, equal to one near zero, and supported in \([0,1/4)\)
on the nonnegative axis. Since \(T\ge\pi\varepsilon\) on rotations
by speed, the correction below is entirely inside the segment.
Define
\[
 h(s)=h_*(s)-h_*(T)B(T-s),\qquad
 B(d)=\chi(d)\cos(\omega d)+\chi'(d)\sin(\omega d)/(2\omega).
\]
On librations take \(h=h_*\). The identity
\(B(d)\sin(\omega d)=(\chi(d)\sin^2(\omega d))'/(2\omega)\)
implies, for \(J_h(s)=\int_0^s h(t)\sin(\omega t)\,dt\),
\[
 J_h(T)=P(T)J(T)-h_*(T)\sin(\omega T)
                       \int_0^T B(d)\cos(\omega d)\,dd            \tag{2}
\]
on rotations. Thus the correction preserves cancellation at
rotation resonances. For \(T\ge L\) all endpoint terms vanish,
and the output is identically zero for \(s\ge L\).

## Exact inversion

Also set \(C_h(s)=\int_0^s h(t)\cos(\omega t)\,dt\).
On this segment take
\[
 \begin{split}
 b_0&=-C_h(T)+
 \begin{cases}
     \cot(\omega T)J_h(T),&\text{rotation},\\
    -\tan(\omega T)J_h(T),&\text{libration},
 \end{cases}\\
 g(s)&=e^{-i\omega s}\left(b_0+C_h(s)+iJ_h(s)\right).
 \end{split}                                                     \tag{3}
\]
All frequency singularities are removable by (2), the factor
\(\operatorname{sinc}^2(2\omega T)\) and \(J(T)=O(\omega)\)
at zero. At reflected negative times the same formula applies with
\(C_h\) even and \(J_h\) odd. On rotations \(g(T)=g(-T)\).
For librations \(g(T)=-g(-T)\), so extend by
\(g(s+2T)=-g(s)\), since the output is also antiperiodic in orbit
time. Negative rotations are obtained by the rule
\(g(-u,v;\omega)=-g(u,v;-\omega)\), using that \(h\) is even in
\(\omega,u\) and reflection in \(u\) reverses \(X\).
At a libration turn the same rule follows from (3) and the
antiperiod. Thus all traces match, and direct differentiation gives
\((i\omega+X)g=h\).

For \(T\ge L\), (3) is identically zero on \(s\ge L\) and uses
\(b_0=-C_h(L)\) on the whole segment. Consequently the formulas on
arcs issued from \(v=0\) are smooth across the critical energy near
the separatrix, since they use the same time integral up to fixed
time \(L\). For each fixed \(\varepsilon,L\) this compact flow box
stays away from the saddle itself, and both functions vanish in
a neighborhood of that point. At the elliptic center use
\(a=\sqrt{(1+\varepsilon^2-\psi)/(2\varepsilon^2)}\),
\(\sin(v/2)=a\sin b,\ \sin(u/2)=\varepsilon a\cos b\).
Then \(ds/db=[(1-a^2\sin^2 b)(1-\varepsilon^2a^2\cos^2 b)]^{-1/2}\)
is smooth at \(a=0\). All formulas for \(h,g\) have a factor \(a\)
times functions smooth up to zero in each angular sector. This gives
bounded first derivatives in physical space for fixed parameters.
Away from the critical levels, the time charts and their reflected
sectors have finite spatial derivative bounds on compact subsets,
and the matching traces yield \(H^1\) membership by piecewise
integration by parts.

For some absolute \(D\) these formulas give entire functions of
\(\omega\) with values in \(H^1\), bounded by
\(C_{\varepsilon,L}(1+|\omega|)^m e^{DL|\operatorname{Im}\omega|}\)
for fixed finite \(m\). Indeed only times at most \(L\) occur in
nonzero terms of the formulas, after canceling the tangent and
cotangent factors, with removable quotients controlled by Taylor
expansion for small arguments. The same bounds hold for first
spatial derivatives by the preceding charts. These bounds require
no control on \(C_{\varepsilon,L}\) as \(\varepsilon\to0\).

## Real frequency sign and duration

The [companion calculation](17-pulse.md) gives the following estimates with
\(M_\omega=C(1+|\omega|L)^m\) and constants independent of \(C_0\ge1\),
\[
   |h-h_0|\le M_\omega/L^2,\qquad
   \|h-h_0\|_{H^1}^2\le
                M_\omega\left(\frac1{\varepsilon L^4}+\frac1{L^3}\right).
                                                                  \tag{4}
\]
They are required only for real \(\omega\). The fixed partition gives
the same bounds for the global error \(h_\omega-\sin v\), after
enlarging the constants. By polarization against the fundamental
harmonic the first two terms of (1) therefore have upper bound
the right side of (4).

For the last term of (1), write \(P_{\rm orb}\) for the actual
scaled period. We have
\[
                \int P_{\rm orb}^2\,du\,dv\le C\varepsilon .
\]
This follows as in the addendum to [18-first-scale](18-first-scale.md):
in bounded rescaled energy the integral is bounded by \(C\varepsilon\)
times the integral of the cube of a period with at worst a logarithmic
singularity, and outside use \(P_{\rm orb}\lesssim\varepsilon/|\sin u|\)
starting at distance comparable to \(\varepsilon\) from each layer.

The part of \(g\) odd under \(v\mapsto-v\) is
\(i[J_h(s)\cos(\omega s)-(b_0+C_h(s))\sin(\omega s)]\).
It is bounded by \(C|\omega|T^2\) on each orbit. In fact \(|h|\)
is bounded by an absolute constant on real frequencies: for
\(|\omega|s\le1\) use \(|J(s)|\le C|\omega|s^2\),
and otherwise \(|J(s)|\le s\) in the explicit quotients above.
The endpoint factor \(B\) is also uniformly bounded. Hence
\(|J_h(s)|\le C|\omega|s^2\), \(|C_h|\le CT\). After cancellation,
both products of the tangent or cotangent with
\(\operatorname{sinc}^2(2\omega T)\) are bounded by \(C/|\omega T|\)
on the real axis. The remaining term from (2) is \(O(\varepsilon)\)
on rotations. Thus \(|b_0|\le CT\), proving the odd-part bound.
Reflection and partition preserve it, up to a constant and replacement
of \(T\) by \(P_{\rm orb}\). Since \(h_\omega\) is odd in \(v\),
the absolute last term of (1) is bounded by \(C\varepsilon\omega^2\).

More precisely, on every orbit of period \(P_{\rm orb}<\pi/|\omega|\)
the last term averaged in angle is nonpositive. Indeed in time-angle
Fourier series of frequency \(\Omega=2\pi/P_{\rm orb}\), reflection
in \(v\) corresponds to time reversal from \(v=0\), so the angular
mean of \(h_\omega\) vanishes and opposite angular coefficients
have equal modulus. Pairing the two modes \(n,-n\) for \(n>0\) gives
\[
   -\frac{2\omega^2}{n^2\Omega^2-\omega^2}|h_{\omega,n}|^2 .
\]
For each fixed \(A\), uniformly at \(|\omega|L\le A\) and small
\(\varepsilon\), the integral over these short orbits is at most
\(-c_1\varepsilon\omega^2\) with \(c_1>0\) independent of \(A\).
Indeed restrict to librations \(1/4\le a\le1/2\) in the first
chart, of total area comparable to \(\varepsilon\). There the
first sine coefficient of \(\sin v\) is uniformly positive by
the center parametrization, since \(\sin v\) is positive on the
first half period and bounded below on a fixed interior fraction.
The bound (4) preserves that coefficient. Long orbits
\(P_{\rm orb}\ge\pi/|\omega|\) have integral of \(P_{\rm orb}^2\)
equal to \(o(\varepsilon)\) in this range, by the logarithmic
period bound. By the odd-part estimate they cost only
\(o(\varepsilon\omega^2)\). This proves the needed strict sign
for the last term.

Finally choose real nonzero \(\phi\in C^\infty_c(-1,1)\) with
unit \(L^2\) norm and let \(a_L(t)=L^{-1/2}\phi(t/L)\).
Use the inverse temporal transforms of \(\widehat a_L g_\omega\)
and \(\widehat a_L h_\omega\). These are real by conjugate symmetry,
smooth in time into \(H^1\), and supported on
\([-(D+1)L,(D+1)L]\). For instance integrate by parts arbitrarily
many times in the transform of \(a_L\), gaining arbitrary inverse
powers with growth \(e^{L|\operatorname{Im}\omega|}\); then shift
the inverse transform line to either half-plane outside the stated
interval. The output remains the material derivative by Fourier
inversion. Integrate (1) with weight \(|\widehat a_L|^2\). Taking
\(A\) large makes the tail of the integral of
\(\xi^2|\widehat\phi(\xi)|^2\) arbitrarily small, so the total
last term is at most \(-c_2\varepsilon/L^2\) for small
\(\varepsilon\), by the two bounds just proved.
The error in (4) costs at most
\[
 C_\phi\left(\frac1{\varepsilon L^4}+\frac1{L^3}\right)
     =C_\phi(C_0^{-2}+C_0^{-1})\,\frac{\varepsilon}{L^2}.
\]
Take \(C_0\) large, then \(\varepsilon\) small. The index is
strictly negative. Spatial mollification as in
[17-dynamic](17-dynamic.md) preserves the sign. This gives a test
of physical duration \(O(L/\varepsilon)=O(c^{-1})\), subject
to independent verification.
