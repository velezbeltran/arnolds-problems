# [1970-6](../../../catalog/1970/1970-6.json) · Duration of the stagnant-cap transition

29 December 2026. **Candidate sharp asymptotic.** This is the quantitative
version of [16-surface](16-surface.md), using its annular identity and the
Wronskian argument of the [manuscript](../paper.tex). On a fixed smooth
closed oriented surface put an embedded Euclidean annulus \(1<r<2\) with
unit disk inside. The metric on the disk is
\[
 \eta^{-1}dx^2+\eta\,dy^2,\qquad
 \eta=1-\delta h(x,y)
\]
for fixed smooth nonzero nonnegative \(h\) supported away from the
boundary. Take \(0<\delta\ll1\). Neither the area form nor the metric
outside the disk changes with \(\delta\). On the annulus take
\(X=-\Omega(r)\partial_\theta\) with smooth signed angular speed
flat at both ends, zero velocity elsewhere. This is steady. At
\(\delta=0\) there are no conjugate points. For \(\delta>0\), examples
below have first conjugate times and largest gaps including the initial
interval of orders \(\delta^{-2/3}\) and \(\delta^{-4/5}\).

## Assumptions and statement

Suppose that \(\Omega\) attains both signs and has only finitely many
critical points where its value is nonzero. Assume each of these has
finite order, and \(\Omega^2/|\Omega'|\) is bounded wherever
\(0<|\Omega|<a\) for some \(a>0\). A sufficient example is a positive
and a negative smooth bump, each strictly monotone to and from its
single maximum magnitude with standard exponential taper at its ends.
For \(\omega>0\), \(m=\pm1\), put
\[
 k_m(\omega)=\max_{m\Omega(r)=\omega}\operatorname{ord}_r(m\Omega-\omega),
 \qquad
 b_m(\omega)=2-1/k_m(\omega)
\]
when the level exists, and \(b_m=0\) otherwise. In particular a
regular attained level gives one. Set \(p=\max_{\omega>0}(b_++b_-)\).
Then
\[
                 T_1\asymp G_*\asymp\delta^{-2/p}.
\]
Indeed \(5/2\le p<4\) since the smaller of the two maximal speeds
is attained at a critical point of one sign and an attained level
of the other. For the speed
\((3-2r)\exp[-1/((r-1)(2-r))]\) of [16-surface](16-surface.md), symmetry
gives equal maximum magnitudes and both extrema are nondegenerate,
so \(p=3\). This follows by differentiating the logarithm of the
magnitude on either open half, which has strictly negative second
derivative. Unequal nondegenerate maximum magnitudes with no other
nonzero critical values give \(p=5/2\).

## Lower bound

Work with the Eulerian divergence-free variation \(Y\) along the flow,
vanishing at the ends of a time interval of length \(T\ge1\).
On the filled disk it has a stream \(f\), chosen zero at the time ends,
for example by normalizing its spatial mean. This uses no global stream
on the remaining surface. Write \(f_m\) for the angular Fourier
coefficients on the annulus and \(a_m=\partial_t f_m(1,t)\),
\(b_m^*=\partial_t f_m(2,t)\). The asterisk here distinguishes a trace
from the exponent above. All Fourier norms in time use unitary transform
on the line after zero extension. Divide the index by \(2\pi\).
By the annular identity of [19-curvature](19-curvature.md) with
\(g_m=\partial_t f_m\), the order \(m\ne0\) contributes
\[
 \int\!\!\int_1^2
 \left( r|(\partial_t-im\Omega)(f_m'-f_m/r)|^2
 +\frac{m^2-1}{r}|(\partial_t-im\Omega)f_m|^2\right)dr\,dt
 +\|b_m^*\|^2-\|a_m\|^2. \tag{1}
\]
The mean contribution and exterior integral are nonnegative.
This follows directly from the material second variation, since
\(X=0\) and pressure is constant off the annulus.

On the inner cap put \(u=\partial_t f\) and
\(u_1=r(a_+e^{i\theta}+a_-e^{-i\theta})\). The Euclidean energy
of \(u-u_1\) is orthogonal to that of \(u_1\) by harmonicity and
boundary traces. Its normalized energy \(E_0\) is at least
\(\sum_{|m|\ge2}|m||a_m|^2\) at each time by harmonic extension.
The cap energy has integrand \(\eta |u_x|^2+\eta^{-1}|u_y|^2\).
On \(u_1\), the first-order change in normalized energy equals
\(-c_h\delta\operatorname{Re}(a_+\overline{a_-})\) with
\(c_h=(2/\pi)\int h\,dx\,dy>0\), since
\((u_{1,x},u_{1,y})=(a_++a_-,i(a_+-a_-))\).
Its remainder is bounded by \(C\delta^2(|a_+|^2+|a_-|^2)\).
The mixed change is bounded by
\(C\delta(|a_+|+|a_-|)\sqrt{E_0}\).
Young's inequality thus leaves at least \(3E_0/4\) after a further
\(O(\delta^2)\) loss. The higher inner boundary charges in (1)
consume at most \(E_0/2\). After adding the order-one inner charges,
the only negative contributions are consequently bounded below by
\[
 -c_h\delta\operatorname{Re}\int a_+\overline{a_-}\,dt
      - C\delta^2\int(|a_+|^2+|a_-|^2)\,dt . \tag{2}
\]

For \(m=\pm1\) define
\[
 R_m(\omega,T)=1+\int_1^2
 \frac{\omega^2}{T^{-2}+(\omega-m\Omega)^2}\,dr .
\]
The corresponding positive terms of (1) dominate
\[
 c\int \frac{|\widehat a_m(\omega)|^2}{R_m(\omega,T)}\,d\omega .
 \tag{3}
\]
Indeed set \(V=f_m'-f_m/r\), and note
\(a_m=b_m^*/2-\int_1^2\partial_t V\,dr/r\).
The time integral of \(|(\partial_t-im\Omega)V|^2\) dominates
\(T^{-2}\int|V|^2\) at each radius by Dirichlet Poincaré after
multiplication by the unit phase \(e^{-im\Omega t}\).
Reserve half the energy for this estimate. Fourier transform in
time and apply Cauchy–Schwarz in radius with the resulting weight
\(T^{-2}+(\omega-m\Omega)^2\), proving (3).

Uniformly for real frequencies and \(T\ge1\),
\[
 \sup R_m\le C T^{b_*},\qquad \sup R_+R_-\le C T^p,
 \quad b_*=\max_{m,\omega>0}b_m(\omega)<2.
 \tag{4}
\]
For proof replace the numerator by
\(2(\omega-m\Omega)^2+2\Omega^2\). The pushforward of
\(\Omega^2 dr\) by \(m\Omega\) has bounded density off neighborhoods
of nonzero critical values and a bound
\(C|y-y_0|^{1/k-1}\) near a critical value \(y_0\) of highest order
\(k\) at that value. This follows by ordinary monotone branches,
Taylor expansion and the small-value assumption. Regions of zero
speed contribute zero measure. There are only finitely many
components of \(\{\Omega\ne0\}\), each requiring an interior
nonzero extremum. Convolution of the indicated singular power with
\((T^{-2}+x^2)^{-1}\) is uniformly \(O(T^{2-1/k})\) by splitting
at distance \(1/T\) from \(y_0\), using the maximum kernel bound
inside and its integral outside. The bounded density costs \(O(T)\).
For \(\omega\) near a nonzero critical value, take disjoint
neighborhoods of the distinct values for both signs and shrink
them to miss the other sign's compact range if that value is
not attained. Then the two estimates give the sum of the two
exponents in the definition of \(p\), using symmetry for negative
frequencies. Away from such neighborhoods their product costs
\(O(T^2)\). This gives (4).

By Plancherel and (4), (2) consumes a fraction at most
\(C(\delta T^{p/2}+\delta^2T^{b_*})\) of the positive terms in
(3). Thus if \(T\le c_0\delta^{-2/p}\) with small \(c_0\), all
nonzero variations have positive index. For strictness keep a
fixed fraction of (1)'s bulk terms and exterior boundary charges.
Their simultaneous vanishing forces \(V=0\) for order one and
\(f_m=0\) for higher orders, by the same temporal Poincaré
inequality. For order one use \(b_m^*=0\) to conclude \(f_m=0\)
as well. The annular mean yields \(\partial_r\partial_t f_0=0\).
The remaining cap and exterior terms then force zero field everywhere
by time endpoints. The argument applies to endpoint-zero Jacobi
fields by smoothness on closed surfaces, or directly by density in
the material frame. The case \(T<1\) follows by extension by zero
to length one. This proves the lower bound.

## Upper bound

Fix a positive maximizing frequency \(\omega\) for \(p\).
It belongs to both ranges since \(p>2\). Choose roots \(r_m\)
of the specified highest orders \(k_m\). Use the complex spatial
streams
\[
 f_m(r)=A_m r\chi_m(r),\qquad A_m>0,\quad m=\pm1,
\]
where each cutoff changes from one to zero within
\(w_m=T^{-1/k_m}\) of \(r_m\) with derivative \(O(1/w_m)\).
Extend on the cap by the linear function with boundary amplitudes
\(A_\pm\) and by zero outside. Multiply the entire spatial stream
by \(e^{i\omega t}a(t/T)\) with \(a\in C_c^\infty(0,1)\) real of
unit norm. Divide the index by \(2\pi T\). In (1) the radial
square costs at most
\(C A_m^2(w_m^{2k_m}+T^{-2})/w_m=C' A_m^2 T^{-b_m}\).
The inner cap plus boundary charges equal
\[
 (\omega^2+\|a'\|^2/T^2)
 [-c_h\delta A_+ A_-+O(\delta^2)(A_+^2+A_-^2)] .
\]
Choose \(A_m=T^{b_m/2}\). The radial costs are bounded, the leading
negative term is comparable in magnitude to \(\delta T^{p/2}\),
and the errors are \(O(\delta^2T^{b_*})\). With
\(T=C_0\delta^{-2/p}\), first take \(C_0\) large and then
\(\delta\) small. The index is strictly negative. Either the real or
imaginary part is a negative test on any interval of this length.
The fixed-zero Wronskian argument gives the upper bound for \(G_*\).

**Review targets.** The proof uses the unrestricted spatial class
in (3), the exact signed first-order correction in (2), and
localization of both frequency factors in (4). The constants depend
on the given speed profile and cap perturbation. No exponent is
asserted here for profiles with infinitely many accumulating extrema.
