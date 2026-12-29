# [1970-6](../../../catalog/1970/1970-6.json) · Leading coefficient at finite turns of power growth

29 December 2026 UTC. Candidate refinement of [19-rotational-count](19-rotational-count.md). It uses the same analytic or finite-order rotational data on spheres and twisted or untwisted tori and its scalar upper bounds. The result concerns the strictly intermediate power entries, leaving the borderline logarithms with their known order in that note.

## Formula

Write \(R,\Omega,c,p,h,\tau\) as there and \(\zeta=-(R\Omega)'\). Suppose at least one row has \(p>2+2h\). At each such row write \(x=s-s_0\) with either sign allowed at an interior circle, and use its one available side at a pole. Set
\[
  q=p-1+\tau,\qquad D=p-1-h,\qquad
  \delta=(2h+\tau+1)/q\in(0,1).
\]
Take the leading coefficients
\[
 R\sim r_0 |x|^\tau,\qquad \Omega-\Omega_0\sim b x^p,\qquad
 \zeta'\sim a_0 x^h .
\]
Indeed \(\zeta'=2c-(R\Omega')'\) and \(p-2+\tau>h\) at these rows. With \(\Psi(z)=2\int_0^1 (1-t)/(1+z^2t^2/4)\,dt\), define
\[
 C_{s_0}=\frac{a_0^2r_0}{96}\int |y|^{2h+\tau}
                   \Psi(p b r_0 |y|^q)\,dy
 =\frac{(2-\tau)\pi a_0^2 r_0}{96}
     \frac{(2/(p|b|r_0))^\delta}
          {q(1-\delta)(2-\delta)\sin(\pi\delta/2)} .                 \tag{1}
\]
Use all of \(\mathbb R\) for an interior row and a half-line at a pole. The second formula is the elementary beta integral after scaling by \(t\).

Then for \(\delta_*\) the smallest such \(\delta\),
\[
            \lim_{T\to\infty}\frac{N(T)}{T^{2-\delta_*}}
                   =\sum_{\delta=\delta_*} C_{s_0}.                 \tag{2}
\]
The constant is independent of any torus twist.

## The material form on a bounded scaled region

Use a material stream \(Y(t,s,\theta)=f(t,s,\theta-\Omega(s)t)\), with \(f\) the Eulerian variation stream. Write \(u=t/T\). For angular order \(m>0\), after angular normalization and multiplication by \(T\), the kinetic and skew terms are
\[
 \int_0^1\!\int R|(\partial_s+imTu\Omega')Y_u|^2+
       (m^2/R)|Y_u|^2 + T\zeta'\operatorname{Re}(imY\overline{Y_u})\,ds\,du .
                                                                     \tag{3}
\]
This follows by the chain rule in the transported stream identity, with integration by parts in the skew term already done on the closed surface. The simplified formula (3) will also be restricted to intervals without boundary integrations. Opposite orders give conjugate forms and count twice the complex dimension. The mean costs \(O(T)\) by 19-rotational-count.

For one of the rows in (1) put
\[
       d=T^{-1/q},\qquad M=d^{-D},\qquad L=M d^{1-\tau},
       \qquad ML=T^{2-\delta}.
\]
Here \(L\to\infty\) by \(p>2+2h\). Fix a compact interval \(I\) of \(y=x/d\) in the allowed line or half-line, avoiding zero in the pole case. Restrict to \(m/M=\eta\in[e,B]\), \(0<e<B<\infty\). Normalize (3) by \(d M^2/d^\tau\) and allow a fixed factor \(\kappa>0\) on the kinetic term.
 The new integrand in \(dy\,du\) is
\[
 \kappa \left(r_T |(L^{-1}\partial_y+i\eta u\lambda_T)Y_u|^2+
                    \frac{\eta^2}{r_T}|Y_u|^2\right)
            +a_T\operatorname{Re}(i\eta Y\overline{Y_u})
\]
where uniformly on \(I\)
\[
           r_T=R/d^\tau\to r=r_0|y|^\tau,\qquad
           \lambda_T=T d^\tau\Omega'\to\lambda=p b y^{p-1},\qquad
           a_T=T d^\tau\zeta'/M\to a=a_0 y^h .
\]
Define for radial momentum \(\xi\)
\[
     g(u)=r(\xi+\eta u\lambda)^2+\eta^2/r,\qquad
     p_y(\xi,\eta)=|a\eta|\int_0^1\frac{du}{g(u)} .
\]

**Local count.** Divide the real count summed over these angular orders and their opposites by \(ML\). With either zero or free radial boundary the result tends to
\[
        \frac1\pi \int_I\int_e^B\int_{\mathbb R}
              \#\{j\ge1:p_y(\xi,\eta)>2\pi\kappa j\}
                             \,d\xi\,d\eta\,dy.                      \tag{4}
\]

We prove this using only finite subdivisions. All constants for the moment may depend on \(I,e,B,\kappa\). The kinetic term without its multiplier is uniformly comparable to
\[
              \int |Y_u|^2+L^{-2}|\partial_y Y_u|^2\,dy\,du .
\]
The domain has zero values at both time endpoints in spatial \(H^1\) with the indicated radial convention. Subdivide \(I\) at mesh at most \(\epsilon\) and freeze all coefficients at any limiting sample point in each piece. Then freeze the kinetic dependence on \(u\) on a subdivision of time with the same mesh bound.
 The form error is bounded by \(o(1)\) times the kinetic norm squared, taking \(T\) large then \(\epsilon\) small. For the skew coefficient use Poincaré in time. Also replace \(Y\) in the skew term by the left time node on each step, at cost \(O(\epsilon)\) by Cauchy. Thus with arbitrarily small fixed slack on \(\kappa\), the indices are bracketed by sums on the pieces with zero radial boundary for a lower count (extend by zero), free boundary for an upper count (restrict).

For these approximations the skew term depends only on node values and the kinetic term is minimized by linear interpolation. Hence the approximating indices are just those of forms on the interior node values. Switching to periodic radial boundary on each piece changes each such index by at most twice the number of time nodes, by the endpoint trace codimension on each node. These indices are finite, as also follows by the periodic comparison below. Summed over orders and pieces this costs \(O_\epsilon(M)=o(ML)\). Now undo the time approximations for the periodic pieces with another arbitrarily small slack on \(\kappa\), leaving the coefficients spatially frozen.

On a periodic piece of length \(l\) use the radial Fourier grid \(\xi=2\pi k/(Ll)\). The form in each radial mode \(v\) becomes
\[
 \int_0^1 \kappa g(u)|v_u|^2+a\eta\operatorname{Re}(i v\overline{v_u})\,du .
\]
Change time by \(d\sigma=du/g(u)\). Completing the square and removing the resulting unit phase leaves a Dirichlet interval of length \(\int_0^1 g(u)^{-1}du\) with kinetic coefficient \(\kappa\) and constant potential \(-a^2\eta^2/(4\kappa)\). This gives exactly the integer count in (4).

On the fixed ranges only bounded \(\xi,j\) can contribute, uniformly. The equality sets at each frozen point have measure zero by homogeneity of degree \(-1\) in \((\xi,\eta)\), or are empty when \(a=0\). Thus the grid sums converge to the indicated integrals, with factor two for conjugation and radial density \(Ll/(2\pi)\). The integrals depend continuously on the frozen data and positive \(\kappa\) by the same null-set observation. Refining the subdivisions as the slack tends to zero proves (4).

## Exhaustion and the upper bound

Formula (4) with zero boundaries and \(\kappa=1\) immediately gives the lower count on disjoint charts around the leading rows by extending streams by zero. As in 00-cylinders and 00-count these time-Sobolev spaces in spatial \(H^1\) allow approximation for each fixed \(T\) by smooth tests compactly supported inside the corresponding charts and time interval. Exhaust the angular and radial ranges after passing to the limit.

For the matching upper count we give the localization details, since the free boundary in (4) cannot simply be imposed all the way out to a singular end. First work with smooth tests compact in time and finite in angular orders, cut off near poles as in 19-rotational-count. Use a fixed smooth radial partition of squares with disjoint neighborhoods of all critical points, and regular charts elsewhere. For \(m\) sufficiently large, with threshold depending on chosen \(\kappa<1\) close to one, the cost in (3) can be paid by reducing the kinetic coefficient to \((1+\kappa)/2\). Indeed the extra term uses only \(R\sum|\chi_i'|^2|Y_u|^2\) and is dominated by the angular mass with relative cost \(O(m^{-2})\). The finitely many smaller orders cost \(O_\kappa(T)\) by 19-rotational-count. Localized angular profiles crossing a twist seam can be expressed in one unwrapped chart. We use subadditivity throughout.

Recall the scalar bounds with a changed kinetic coefficient \(b_1\in[1/2,1]\). On the time grid \(\omega=2\pi k/T\), \(w=\Omega-\omega/m\), the Eulerian scalar form up to positive constants is
\[
      \int Rw^2 |f'|^2+\big[(m^2/R)w^2-2c_1 w\big]|f|^2 ds,
                \qquad 2c_1=\zeta'/b_1+(R\Omega')' .
\]
The same bounds apply since \(c_1\) is smooth of order at least \(\min(h,p-2+\tau)\) at each critical point, and always of order \(h\) at a point with \(p>2+2h\). We need no quadratic exception, since even \(O(T\log T)\) is negligible at the scale of (2). Thus all nonleading charts cost \(o(T^{2-\delta_*})\), by the upper counts of 19-rotational-count before its threshold refinement.

On a leading chart, the same estimates show the following.

* Orders \(m< e M\) cost
\[
       O_\kappa(T)+O_\kappa\left(
          T\sum_{m\le e M}m^{-(h+1)/D}
                         \right)
        \le O_\kappa(T)+C_\kappa e^{1-(h+1)/D}ML ,
\]
for fixed \(e>0\) as \(T\to\infty\). Indeed \(D>h+1\) and \(T M^{1-(h+1)/D}=ML\).
* No order \(m>B M\) contributes if \(B\) is sufficiently large. This is the shell cutoff in that proof, including \(M=T\) in the interior \(h=0\) case.

Fix \(e,B\). For the remaining orders subdivide the leading chart by another smooth radial partition of squares at fixed positions in \(y\). One piece lies in a compact interval as in (4). Outer pieces lie in \(|y|\ge A\) for \(A\) large, and at a pole use also an inner piece \(|y|\le\epsilon_0\) for \(\epsilon_0\) small.
 Choose the compact pieces in disjoint intervals, one per available side at a pole and a single interval containing zero in the interior case. The cutoff derivatives are \(O(1/d)\) and on transitions \(R=O(d^\tau)\). Thus the cost relative to the angular mass is \(O(L^{-2})\), with constants depending on the fixed cutoffs. Reduce the kinetic coefficient to \(\kappa\) everywhere on these pieces.

The outer pieces give no contribution. Indeed \(|c_1/\Omega'|\le C(A d)^{-D}\) there. Integrating the derivative of \(w|w|\) on each side bounds the potential by at most \(C(A d)^{-D}/m\) times positive terms, as the profiles have zero outer traces in their charts. This is at most \(C/(e A^D)\), small for large \(A\). At a pole, on the inner piece the time Dirichlet bound of 19-rotational-count replaces \(w^2\) in the angular mass by \((w^2+(mT)^{-2})/2\) after summation in \(k\). Thus the potential costs at most
\[
                   C T(\epsilon_0 d)^{h+\tau}/m
                     \le C\epsilon_0^{h+\tau}/e
\]
times this mass, small since \(\tau=1\). These cutoffs are time independent and common to all temporal frequencies at the given order, so this use of Dirichlet Poincaré is legitimate.

Only the compact piece remains. Use (4) with free radial boundary and enlarge its integral to the entire limiting range. Therefore, sending \(e\) to zero then \(\kappa\) to one, (2) will follow from evaluation of that integral and its continuity in \(\kappa\).

## Evaluation

Use both signs of \(\eta\), with prefactor \(1/(2\pi)\) by joint sign reversal of \(\xi,\eta\). Polar integration using degree \(-1\) and \(\sum_{j\ge1}j^{-2}=\pi^2/6\) yields density at \(y\)
\[
              \frac{1}{96\pi\kappa^2}\int_{S^1}p_y(v)^2\,dv .
\]
One can first make the determinant-one linear change \(U=\sqrt r\,\xi,\ V=\eta/\sqrt r\) in the plane. In these variables \(g=(U+u r\lambda V)^2+V^2\). With \(z=U/V\) the last angular integral becomes
\[
         2a^2r\int_{\mathbb R}
                \left(\int_0^1\frac{du}{1+(z+u r\lambda)^2}\right)^2 dz
           =\pi a^2 r\Psi(r\lambda),
\]
using \(\int_{\mathbb R}[(1+z^2)(1+(z+w)^2)]^{-1}dz=2\pi/(4+w^2)\) by partial fractions. The resulting density integrates to \(C_{s_0}/\kappa^2\) by (1). All uses of exhaustion involve nonnegative integrands, and \(0<\delta<1\) guarantees finiteness. This proves (2).
