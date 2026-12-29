# [1970-6](../../../catalog/1970/1970-6.json) · Counting for arbitrary analytic rotational data

29 December 2026 UTC. Candidate theorem extending [19-zonal-count](19-zonal-count.md). We use [19-weyl](19-weyl.md) through (4), [19-rotation](19-rotation.md) for the angular form, and the common period formula of 19-weyl only in the constant case.

## Growth rules

Use all the rotational spheres and twisted or untwisted rotational tori of 19-rotation with its smoothness and pressure conditions. In the meridional area variable \(ds=\phi\,dr\) write
\[
 g=ds^2/R(s)+R(s)d\theta^2,\qquad R=\phi^2,\quad
 X=-\Omega(s)\partial_\theta,\qquad c=-(R'\Omega)'/2 ,
\]
with primes now denoting \(s\)-derivatives. At each pole \(R\) has a simple zero. The data \(R,\Omega\) are smooth up to the ends, since near a pole \(s-s_0\) is a smooth invertible function of squared distance, and the rotational coefficients are smooth in squared distance. The same holds analytically for real analytic rotational data (use oddness of the signed radius in geodesic distance, and the even Taylor series of the angular speed).

Suppose that \(\Omega\) is nonconstant with all critical points of finite order, including at the poles. This covers every nonconstant analytic profile. There are finitely many critical points by compactness. At each write
\[
 \Omega=\Omega_0+b(s-s_0)^p+O(|s-s_0|^{p+1}),\quad b\ne0,\ p\ge2,
 \qquad h=\operatorname{ord}_{s_0}c,\qquad
 \tau=\begin{cases}1&\text{pole},\\0&\text{interior}.\end{cases}
\]
Allow \(h=\infty\). Start with the baseline \(T\). Add the following entries to the list, using only those points where the stated conditions hold.

* For \(p>2+2h\), add \(T^{1+(p-2-2h)/(p-1+\tau)}\).
* For \(p=2+2h\), add \(T\log T\), except when this is an interior point with \(p=2\) and \(0<c(s_0)/b\le R(s_0)\). In that exception add nothing.

The number \(N(T)\) of conjugate times strictly between zero and \(T\), counted from zero with real multiplicities, has the order of the largest entry whenever that entry is superlinear. Otherwise \(N(T)/T\) has a finite limit, positive unless \(N\) vanishes identically. The latter alternative is decided by 19-rotation. Indeed \(N\) is superadditive by the index identity, using compactly time-supported negative spaces on consecutive intervals and steadiness. Thus any one positive value gives at least linear growth and an \(O(T)\) bound at infinity gives convergence to \(\sup_{t>0}N(t)/t\) by repeating each fixed interval.

For constant \(\Omega\) use the common period theorem. The quadratic coefficient is positive unless the vorticity is constant. In that exception the vorticity vanishes by Stokes, so the index has just its nonnegative kinetic term.

## Angular and temporal resolution

Work with smooth divergence-free tests of compact time support in \((0,T)\), finite angular sums, and nonzero orders cut off at the poles, as justified by density in 19-zonal-count. The twisted seam is harmless because rotations respect the quotient. The angular mean costs at most \(O(T)\) dimensions by 19-rotation. Indeed it is nonnegative on the sphere. On a torus its lower bound up to a positive constant is
\[
     \int_0^T \left(\int dr/\phi\right)|F_t|^2+B|F|^2\,dt
\]
on a single radial flux amplitude with Dirichlet endpoints and fixed \(B\), giving this bound by the sine basis.

For angular order \(m\ge1\) use the complex stream amplitude \(f\), with the opposite order given by conjugation. Periodic time expansion at \(m\alpha=2\pi k/T,\ k\in\mathbb Z\) gives the forms, up to the common positive angular factor,
\[
 J=\int Rw^2|f'|^2+\big[(m^2/R)w^2-2cw\big]|f|^2\,ds ,
 \qquad w=\Omega-\alpha.                                             \tag{1}
\]
Bound the real negative dimension by twice the total complex conditions sufficient for nonnegativity. On summing in \(k\), either positive term with \(w^2\) admits the lower bound obtained by replacing that factor by \((w^2+a^2)/2,\ a=1/(mT)\). This follows by time Dirichlet Poincaré after phase conjugation on \(f\) or \(f'\), as in 19-zonal-count. Use this before dropping the temporal boundary conditions.

For all sufficiently large \(m\) localize first by a smooth finite partition \(\sum\lambda_j(s)^2=1\), in small neighborhoods of each critical point and of each regular pole, and regular charts elsewhere. The increase on summing (1) for \(\lambda_j f\) is \(\int Rw^2\sum|\lambda_j'|^2 |f|^2\,ds\), absorbed by half the angular mass. Thus locally use (1) with \(m^2/R\) replaced by \(m^2/(2R)\). The partition precedes any time regularization and is independent of time. We first treat pieces requiring no regularization.

### Regular pieces and weak potentials

On regular pieces or those with \(h\ge p-1\), the ratio \(c/\Omega'\) extends smoothly. Write \(2cw=(c/\Omega')(w^2)'\). Integration by parts costs at most \(C(m^{-1}+m^{-2})\) times the positive terms, by Cauchy with weights \(R,R^{-1}\). The localized tests vanish at chart ends. Thus all large orders are nonnegative there.

### The interior exception

When \(p=2\) and \(0<c_0/b\le R_0\), use a smooth coordinate \(v\) increasing with \(s\), with \(dv/ds=1\) at the point and \(\Omega=\Omega_0+bv^2\), obtained by taking the smooth positive square root of the Taylor quotient. Work in a symmetric chart, writing \(w=b(v^2-d_*)\). Where \(w/b<0\), (1) is nonnegative directly. On the remaining intervals put \(u=wf\) and integrate by parts to obtain
\[
 \int R|u'|^2+
   \left[\frac{m^2}{2R}-\frac{\zeta'}{w}\right]|u|^2\,ds,
 \qquad \zeta=-(R\Omega)',\quad \zeta'=2c-(R\Omega')'.              \tag{2}
\]
The boundary term vanishes by compact support or \(w=0\). For \(c_0/b<R_0\), \(\zeta'/b<0\) locally. At equality the numerator \((\zeta'/b)ds/dv\) is \(A v+O(v^2)\). For \(d_*>0\) the potential density on each exterior piece is bounded in absolute value by \(C/(|v|-\sqrt{d_*})\). By Hardy at that root and Cauchy the cost is at most \(C\|u\|_2\|u'\|_2\). For \(d_*\le0\) the quadratic remainder costs \(C\|u\|_2^2\). Pairing opposite \(v\) in the linear term gives the difference of squared moduli multiplied by \(A v/(v^2-d_*)\). Use Hardy at zero on \(u(v)-u(-v)\), then Cauchy against \(|u(v)|+|u(-v)|\), for the same product bound. The norms in the two coordinates are comparable. Thus (2) is nonnegative for large \(m\), uniformly in detuning.

## Upper bound at the remaining points

Use regularization and write \(P\) for the integral of
\[
             (w^2+a^2)(R|f'|^2+m^2|f|^2/R).
\]
We retain at least \(P/4\) before potential costs. On a side of a critical point let \(x=|s-s_0|,\ R\asymp x^\tau,\ |\Omega'|\asymp x^{p-1},\ |c|\lesssim x^h\), with \(0\le h\le p-2\). Put
\[
             D_0=p-1-h,\qquad d=Dm^{-1/D_0}
\]
for \(D\) large and fixed. On the exterior take a cutoff \(\eta\) zero through \(d\), one beyond \(2d\), derivative \(O(1/d)\). Since \(\Omega'\) has fixed sign, integrating the derivative of \(w|w|\) yields
\[
 \int \eta |cw| |f|^2\,ds
   \lesssim d^{-D_0}\int\eta |\Omega' w| |f|^2\,ds
   \lesssim d^{-D_0}\big(m^{-1}+d^{\tau-1}m^{-2}\big)P .
\]
Here \(R\lesssim d^\tau\) on the transition and the other differentiated term uses Cauchy as above. This costs arbitrarily little of \(P\) for \(D\) sufficiently large, since \(D_0\ge1\). It remains to count on the core \(x\le 2d\) intersected with the chart.

We explain also how to handle the finitely many small \(m\) in these estimates. For them use no partition of unity. Subdivide the domain into fixed disjoint intervals in the indicated charts, disregarding matching and using the full regularized positive part. On a critical chart use the same core argument with \(D\) large enough that there is no exterior and with \(h\) replaced by \(\min(h,p-2)\), even at the interior exception.
 On a regular pole use \(p=1,h=0,\tau=1,d\) fixed covering the chart. Regular compact interior intervals have \(O(T)\) possible frequencies by angular mass. Each costs bounded dimension. Where \(|w|\) is small, impose zero values at the two ends of that subinterval and use
\(\int|f|^2\lesssim\int w^2|f'|^2\)
by integrating \(w'\), bounded away from zero with constant sign. This absorbs the potential there. Elsewhere \(w^2\) stays bounded below, so a bounded subdivision into sufficiently short pieces with one pinned value per piece suffices by Poincaré.

### Shell counting when \(h+\tau>0\)

Use dyadic shells \(l/2<x\le l\) from \(l=2d\) downwards, intersected with the chart. Retain for counting only shells and frequencies where
\[
                m\le C T l^{h+\tau},\qquad |w|\le U=C l^{h+\tau}/m^2.
\]
Indeed elsewhere the potential costs arbitrarily little of the angular mass by choosing \(C\) large and using \(w^2+a^2\ge 2a|w|\). Choose constants so retained shells have \(U\ge a\). There are finitely many such shells, and in the critical case
\(m\lesssim T^{D_0/(p-1+\tau)}\).

On the subinterval further satisfying
\[
           |w|\le H=\kappa l^{2p-2+\tau-h},
\]
impose vanishing at both ends. Integrate \(w'\) and use Cauchy as before for
\(\int |f|^2\lesssim l^{-2p+2}\int w^2|f'|^2\).
Thus the potential costs at most \(C'\kappa\) times the local \(P\), absorbed for small \(\kappa\). On the rest use \(|w|\le a\) with \(u=a\) and dyadic \(u/2<|w|\le u\) for \(u=2^j a,\ j\ge1\).
 Each range gives at most two intervals by monotonicity. For each interval \(I\) impose
\[
               O(1+l^{(h-\tau)/2}|I|/\sqrt u)
\]
conditions of vanishing at successive subdivision points, so each piece has length at most a small multiple of \(\sqrt{u l^{\tau-h}}\). Poincaré then absorbs the potential \(O(l^h u)\) by the radial coefficient \(\gtrsim l^\tau u^2\).

For each \(u\) any one position belongs to at most \(C u/a\) such intervals over the \(k\)-grid of spacing \(2\pi a\). Summing length costs up to \(u\le 2U\) therefore gives
\[
        O(l^{1+(h-\tau)/2}\sqrt U/a)=O(Tl^{h+1}).
\]
Each grid point costs in addition \(O(1+\log_+(U/H))=O(1+\log(2d/l))\) endpoints since \(U/H=C/(\kappa m^2 l^{2D_0})\), also bounded when \(p=1,D_0=0\). There are at most
\[
       C(1+mT l^p+mTU)\lesssim T l^{h+1}+T l^{h+\tau}/m
\]
grid points since \(U\ge a,\ m l^{D_0}\lesssim1\). Both powers of \(l\) are positive. Summing including the logarithm over shells gives \(O(Td^{h+1})\), as \(d^{\tau-1}/m\lesssim1\). This is \(O(T)\) at each fixed low order.

### Interior points with nonvanishing \(c\)

Now \(h=\tau=0\). Use the full one-sided core without shells. Here \(m\lesssim T,\ |w|\le U=C/m^2\) suffice by the same angular estimate. Thus \(b_*=\alpha-\Omega_0\) satisfies \(|b_*|\lesssim d^p\) since \(m^{-2}\lesssim d^p\).
 Set \(H=\kappa |b_*|^{2-2/p}\). Where \(|w|\le H\) and \(b_*\ne0\), one has \(|\Omega'|\gtrsim |b_*|^{1-1/p}\), since \(\kappa\) can be chosen so \(H\le |b_*|/2\) throughout the bounded range. Pin both ends and use the same Hardy estimate by integrating \(w'\). At \(b_*=0\) skip this step. Count remaining intervals just as above, with length cost \(O(Td)\). Endpoint cost per grid point is bounded by
\[
 C\left(1+\log_+\frac{C}{m^2\max(a,\kappa |b_*|^{2-2/p})}\right).
\]
At zero and the nearest grid point on each side this costs \(O(1+\log_+(T/m))\). By monotonicity the remaining points cost at most \(C/a\) times the integral on \(|b_*|\le C d^p\), which is \(O(d^p)\) by scaling and logarithmic integrability since \(m^2 d^{2p-2}\) is fixed. Thus the remaining cost is \(O(Td)\), and the first-point errors sum to \(O(T)\) over all \(m\lesssim T\).

In conclusion each contributing critical chart costs, besides \(O(T)\),
\[
         O\left(T\sum_{m\le C T^{D_0/(p-1+\tau)}}m^{-(h+1)/D_0}\right),
\]
giving exactly the upper growth rules.

## Matching lower bounds

A real spatial profile \(f\) with complex carrier \(e^{im\alpha t}\) multiplied by a real smooth bump of duration \(L\) supported in a time interval contributes (1) plus
\[
      \frac{C_{\rm bump}}{m^2 L^2}\int R|f'|^2+\frac{m^2}R|f|^2\,ds
\]
after common normalization, by the quadratic dependence on frequency and evenness of the bump's spectral density. Here \(\alpha\) can be arbitrary.

### All listed points except interior \(p=2\)

Fix one side. For all sufficiently large \(m\) let \(l=\gamma m^{-1/D_0}\) for a small fixed \(\gamma>0\). In \(l<x<2l\) fit \(\gtrsim m l^{1-\tau}\) disjoint intervals of length \(l^\tau/m\). This number tends to infinity since either \(\tau=1\) or \(D_0>1\). On each interval take a fixed nonzero smooth bump scaled to its length, and choose \(\alpha\) separately making \(w\) have the sign of \(c\) and magnitude \(\beta l^{h+\tau}/m^2\) at the first endpoint. Variation across the interval is \(O(l^{p-1+\tau}/m)\). Choose \(\beta>0\) small, then \(\gamma\) sufficiently small so the variation is below half that magnitude by \(m l^{D_0}=\gamma^{D_0}\). The positive terms of (1) per squared norm are \(O(\beta^2 l^{2h+\tau}/m^2)\) whereas the negative term saves at least \(c_*\beta l^{2h+\tau}/m^2\) for some \(c_*>0\) independent of \(\beta,\gamma\), since \(|c|\asymp l^h\). The time cost per squared norm is \(O(1/(L^2 l^\tau))\). Take \(L=C m/l^{h+\tau}\) with \(C\) sufficiently large. For \(m\le c' T^{D_0/(p-1+\tau)}\), \(c'\) small, this permits \(\gtrsim T/L\) disjoint time bumps, making \(\gtrsim T l^{h+1}\) negative tests per order.

### Interior \(p=2,\ h=0\)

Use again the coordinate \(v\) above. Suppose first \(c_0/b<0\). Take \(w=b(v^2-\beta^2/m^2)\) and \(f=g(mv/\beta)\) for \(g\in C_c^\infty((-1,1))\).
 Dividing (1) by \(b^2\beta^3/m^3\), the limit is
\[
 \int R_0(1-y^2)^2|g'|^2+
 \left[\beta^2(1-y^2)^2/R_0+2(c_0/b)(1-y^2)\right]|g|^2\,dy .
\]
Choose \(\beta\) small and taper the constant one to zero near both ends on width \(\epsilon\). The derivative cost is \(O(\epsilon)\), so the limit is strictly negative with fixed choices.

For \(c_0/b>R_0\), take \(w=b(v^2+\beta^2/m^2)\), \(u=wf=g(mv)\), with a fixed real smooth compactly supported \(g\) nonzero at zero. Using (2) with the full angular term, divide by \(m\) to obtain the limit
\[
 \int R_0|g'|^2+\left[R_0^{-1}
          -\frac{2(c_0/b-R_0)}{y^2+\beta^2}\right]|g|^2\,dy .
\]
It is strictly negative at sufficiently small fixed \(\beta>0\).

In both cases (1) is thus bounded above by \(-c_*m^{-2}\|f\|_2^2\) with \(\|f'\|_2\lesssim m\|f\|_2\), using scaling with fixed \(\beta\). A fixed large multiple of \(m\) suffices for duration, so these orders supply \(\gtrsim T/m\) tests for all large \(m\le c'T\).

The real fields formed by pairing opposite orders have disjoint spatial or temporal supports within each positive order and are orthogonal in the index between distinct orders. Their span is negative. Summing these lower counts with the same powers as in the upper estimate proves the assertion.
