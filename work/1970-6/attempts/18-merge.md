# 1970-6 · Low frequencies as the first-mode saddles merge · 2026-12-29

[Catalog](../../../catalog/1970/1970-6.json) · **Candidate partial result.**
Use the temporal index of [16-symmetric](16-symmetric.md) and
[Le Brigant and Preston](https://arxiv.org/pdf/2304.05674v3)
§2.3 (6), but take \(H=\cos u+c\cos v\) on the square torus,
\(c\uparrow1\). Put \(b=1-c,\ N=1+\log(1/b)\),
\(X=\sin u\,\partial_v-c\sin v\,\partial_u\).
Changing the time orientation only changes the frequency sign.
For \(h=(i\omega+X)f\) of zero spatial mean write
\(p\) for its first spatial harmonics and \(r=h-p\).
The claim for smooth complex fields and all sufficiently small
\(\nu=|\omega|>0\) is
\[
 E_\omega=\|\nabla h\|_2^2-\operatorname{Re}\langle h,Xf\rangle
 \ge a\|r\|_{H^1}^2+
       [a\nu\min(1,N\nu)^2-C\nu^2]\|p\|_2^2                     \tag{1}
\]
with absolute \(a>0,C<\infty\), uniformly near \(c=1\).
In particular the index is nonnegative on
\(C'/N^2\le\nu\le\nu_0\) for appropriate fixed constants.
The first unresolved step for a lower conjugate-time estimate is
a uniform sign or comparably strong estimate above \(\nu_0\).
This note makes no assertion for those frequencies.

## Period estimates

The positive cap \(h_*=H>b\) consists of librations, with negative
cap obtained by translation by \((\pi,\pi)\). The middle region
\(|h_*|<b\) consists of rotations of either sign. Write \(P\) for
the period and \(\Delta=||h_*|-b|\). On the cap
\[
 P=4\int_0^{\pi/2}
 \frac{d\theta}{\sqrt c\sqrt{1-k^2\sin^2\theta}
                              \sqrt{1-ck^2\cos^2\theta}},
 \qquad k^2=(1+c-h_*)/(2c).
\]
On the middle graphs
\[
 P=\int_{-\pi}^\pi\frac{dv}{\sqrt{1-(h_*-c\cos v)^2}} .
\]
These follow from \(\sin(v/2)=k\sin\theta\) and from
\(\dot v=\sin u\), respectively. For small \(\Delta\)
\[
       P\asymp 1+|\log\Delta|,\qquad |P'|\asymp1/\Delta           \tag{2}
\]
except that on the central half \(|h_*|\le b/2\) of the middle
interval the derivative estimate is replaced by
\(P'(0)=0,\ P''\asymp b^{-2}\), and the latter holds also up to
\(3b/4\). Indeed on the cap the two squared factors have minima
\((h_*-b)/(2c)\) and \((h_*+b)/2\) at opposite endpoints.
Differentiation gives two contributions of like sign with integrals
comparable near each end to \(\int_0^1(d+x^2)^{-3/2}\,dx\)
with the respective minimum \(d\). On the rotations the second
derivative is positive with integrand
\((1+2z^2)/(1-z^2)^{5/2}\), \(z=h_*-c\cos v\).
It integrates to order \((b-h_*)^{-2}+(b+h_*)^{-2}\).
Use evenness and integration to obtain (2) off the central half.
All fixed powers of \(P\) have uniformly bounded area integrals
by coarea \(du\,dv=dh_*\,dt\), where \(t\) denotes orbit time.

## A long-period bound, including the minimum on the rotations

Take the angular coordinate \(\theta=2\pi t/P\) from \(v=0\).
For a coefficient \(h_n\) in modes \(e^{-in\theta}\), the
potential multiplier at \(\omega>0\) is \(P_n/(P_n-P)\)
where \(P_n=2\pi n/\omega\). At \(P=P_n\) one has \(h_n=0\).
I claim the adverse part on \(P\ge A\), for any fixed upper bound
on \(\omega\) and \(A\) sufficiently large, obeys
\[
 \sum_{n>0}\int_{A\le P<P_n}
              P\frac{P_n}{P_n-P}|h_n|^2\,dh_*
 \le C e^{-a_0 A}\|h\|_{H^1}^2.                               \tag{3}
\]
Sum over orbit branches is implicit. Constants may depend on the
frequency upper bound.

First, on bands \(\Delta\asymp d\) of width comparable to \(d\),
including the central half of the middle interval with \(d=b\),
a radial derivative estimate for modes \(|n|/P\le C\) is
\[
    |h_n'|\le C d^{-1/2}\|\nabla h\|_{L^2(dt)}
                         +C d^{-1}\|h\|_{L^2(dt)} .            \tag{4}
\]
Indeed let \(Z(h_*,\theta)\) be physical position and
\(Y=\nabla H/|\nabla H|^2\). Then
\(\partial_{h_*}Z|_\theta=Y+QX\), with \(Q=0\) on the initial section.
Writing \(\partial_t=(2\pi/P)\partial_\theta\) and differentiating
\(\partial_\theta Z=(P/2\pi)X\) gives
\[
   (\partial_t Q)X=(P'/P)X+(DX)Y-(DY)X .
\]
Hence \(|\partial_t Q|\le C/(dP)+C/|X|^2\) and \(|Q|\le C/d\).
Here \(\int |X|^{-2}\,dt\le C/d\): the two saddle neighborhoods
have \(|X|^2\) comparable to squared distance to the saddle,
which is bounded below by a constant times \(\Delta\). Time in
a dyadic distance annulus is uniformly bounded, by using the
coordinate velocity of larger magnitude and monotonicity on
each quadrant of each arc. More explicitly the arc can be split
according to which velocity dominates, and the corresponding
monotone coordinate has total variation \(O(R)\) on its portion
in a radius \(R\) disk, giving bounded time at radii comparable
to \(R\). The region outside the saddle neighborhoods has bounded
travel time for these levels by the same argument. In particular
\(|X|^{-2}\le C/d\). Differentiate the Fourier coefficient at
fixed angle. Cauchy–Schwarz on the \(Y\) term gives the first
bound of (4). In the \(Q\partial_t h\) term integrate by parts
over a period onto \(Q e^{in\theta}\), giving the second bound.

For (3), cover \(\Delta\ll1\) off the central half by dyadic bands
of size \(d\) and use enlargements by fixed factors on both sides,
maintaining \(|h_*|\ge b/4\) on the rotations there. Each enlarged
band has bounded variation in period, and the period distance from
the original band to either outer edge is bounded below uniformly.
Consequently, except for a bounded number of \(n\) with \(P_n\)
in that enlargement, the positive multiplier is \(O(P)\).
For exceptional modes use \(P_n/(P_n-P)\le CPd/|h_*-h_{*,n}|\)
where \(P(h_{*,n})=P_n\). Hardy at the zero bounds the integral
by \(C P^2 d^2\int |h_n'|^2\,dh_*\) on the enlargement, where
\(P\) in prefactors may be taken at the band midpoint.
On the central half enlarge to \(|h_*|\le3b/4\). If \(P_n>P(0)\)
lies in the extended range, use the nearer root of \(P=P_n\).
On either half of the central interval with \(P<P_n\) the
multiplier is bounded by \(CP b^2/|h_*-h_{*,n}|^2\), by the
second derivative bound. The same Hardy estimate works. For
\(P_n\le P(0)\) the central adverse region is empty.
Now (4) bounds each exceptional contribution by
\[
       C P^2 \left(d\|\nabla h\|_{L^2(\rm band)}^2+
                             \|h\|_{L^2(\rm band)}^2\right)
\]
on the enlargement. The ordinary modes are covered by the same
second term. Since the area is \(O(dP)\), the latter norm squared
is bounded by \(C\sqrt{dP}\|h\|_{H^1}^2\) by spatial \(L^4\).
By (2) all contributing bands have \(d\le Ce^{-a_1 A}\).
Summation proves (3).

## The first resonances

Take \(\omega>0\) by conjugation. Since \(P_n\ge2\pi/\omega\)
for positive orders, on \(P\le\pi/\omega\) the multiplier on
nonzero modes equals
\(1+\omega P/(2\pi n)+O(\omega^2 P^2)\).
The term linear in \(\omega\) paired with \(p\) alone cancels by
translation \((\pi,\pi)\) which preserves the retained region and
reverses \(X\), while \(p\) changes sign. All remaining terms of
this order are bounded by \(C\omega\|r\|_2\|h\|_{H^1}\) by the
period integrability and spatial \(L^4\) bound. The omitted region
is controlled by (3) and the bound by one on negative angular
orders. The angular constant has zero multiplier, so retain its
orthogonal projection onto \(H\). By Fourier Poincaré off the first
eigenspace and Young's inequality this gives
\[
 E_\omega\ge a_2\|r\|_{H^1}^2+
             \|\operatorname{proj}_H p\|_2^2-C\omega^2\|p\|_2^2 .
                                                                  \tag{5}
\]

For \(n=1,2\) take a positive cap orbit with \(P=P_n\), and
also its translate in the negative cap. Translation implies both
signs of the harmonic integral of \(p\) on the positive cap are
bounded by the corresponding residual absolute time integrals,
using the respective residuals in the two caps. Here the first
harmonic of an output means the harmonic in orbit time. The
\(n=1\) condition uses only the part odd under spatial inversion
since inversion translates halfway along a cap orbit. The absolute
time integrals in question are bounded by
\[
 C P^{1/2}\|r\|_{H^1}\quad(n=1),\qquad
 C P^{3/2}\|r\|_{H^1}\quad(n=2).                              \tag{6}
\]
This is the trace argument of [16-symmetric](16-symmetric.md),
uniform here. Near each saddle use annuli of distance \(R\)
and split according to which coordinate velocity has magnitude
at least a fixed multiple of \(R\). Evaluation on its monotone
graph costs at most \(C\) times the sum of the absolute annulus
mean and the \(L^2\) gradient norm on the doubled annulus, by a
one-dimensional trace inequality after rescaling and Poincaré.
There are \(O(P)\) annuli by (2). The inversion-odd part has mean
zero on each, since the saddles are inversion fixed points.
In general the means are bounded by \(C\sqrt P\|r\|_{H^1}\)
by telescoping adjacent differences, using bounded overlap and
Cauchy–Schwarz. This proves (6).

On the positive quadrant of the positive cap write \(0\le t\le T=P/4\)
from \(v=0\) to \(u=0\). On the subarc \(\pi/3\le v\le2\pi/3\)
the speeds \(\sin u,\sin v\) are bounded below by a positive
constant, as the small-frequency resonances have \(h_*-b\)
exponentially small by (2), and \(c\) is close to 1. The time
spent on this subarc is bounded below. There
\[
          t\asymp\min(T,N),\qquad T-t\gtrsim T .
\]
Indeed the time integral near \(v=0\) is comparable to
\(1+|\log(h_*+b)|\), while the one from the middle to the turn
is comparable to \(1+|\log(h_*-b)|\), by the two endpoint
estimates of the period integral.

At \(n=1,\ \omega T=\pi/2\), the sine and cosine time moments
separate the coefficients of \(\sin v\) and \(\sin u\), since
\(v\) is odd about time zero and \(u\) even. By quadrant symmetry
the two positive multipliers are four times
\(\int_0^T\sin v\sin(\omega t)\,dt\) and
\(\int_0^T\sin u\cos(\omega t)\,dt\), respectively. The subarc
bounds give at least \(a_3\min(1,\omega N)\) for both.
At \(n=2,\ \omega T=\pi\), the remaining first spatial harmonic
orthogonal to \(H\) is \(\cos v-c\cos u\), up to scale.
Its cosine time moment is
\[
       4(1+c^2)\omega^{-1}\int_0^T\sin v\sin u\sin(\omega t)\,dt
          \ \ge\ a_4\omega^{-1}\min(1,\omega N)
\]
by parts and the same subarc bounds. Combining with (6) gives
\[
 \|r\|_{H^1}^2\ge a_5\omega\min(1,\omega N)^2
                   \|p-\operatorname{proj}_H p\|_2^2 .
\]
This proves (1) by (5). The elementary calculations are by hand.
No positivity at the coincident levels in the intervening frequency
band is used or claimed.

## Uniform high frequency addendum

I claim also \(E_\omega\ge\frac12\|\nabla h\|_2^2\) for sufficiently
large \(\omega\), uniformly as \(b\to0\). It suffices to show the
positive part of the potential tends to zero when
\(b\to0,\ \omega\to\infty,\ \|\nabla h\|_2=1\).
For negative orders use the multiplier bound \(|n|\Omega/\omega\)
where \(\Omega=2\pi/P\), yielding \(O(\omega^{-1})\) by Parseval
and Cauchy–Schwarz with \(\|Xh\|_2\le C\).
Only \(n\Omega>\omega\) contributes for positive orders.
The argument of (3) costs at most an additional polynomial in
\(1+\omega\) for growing frequency: the number of exceptional
indices per band is \(O(1+\omega)\), and the right side of (4)
gains a factor \(O(1+\omega)\). Hence we may discard
\(P>C_1\log\omega\) at \(o(1)\) cost for large fixed \(C_1\).

For clarity, the center argument of [16-symmetric](16-symmetric.md)
is uniform here. Write \(z=\log(1+c-h_*)\) near the positive center,
and similarly after translation near the negative one.
The cap formula shows \(-P'\asymp1\) there, and the substitution
used for it gives
\[
 |\partial_z Z|+|\partial_\theta Z|\le C e^{z/2}
\]
with normalized time angle \(\theta\). Indeed the parameter of
the cap integral has speed smooth and bounded away from zero in
the variable \(k^2\), so its derivative in normalized angle is
bounded and its derivative in \(z\) is \(O(e^z)\).
Thus \(\sum_n\int(|\partial_z h_n|^2+n^2|h_n|^2)\,dz\le C\)
by coarea. For a root at \(z_n\) in a slightly enlarged center
neighborhood the adverse integral is bounded by
\[
 C\int_{-\infty}^{z_n}
       \frac{|h_n|^2}{e^{z_n-z}-1}\,dz
 \le C\|\partial_z h_n\|_2\|h_n\|_2 .
\]
Here use Hardy and the zero at \(z_n\). Since \(n\gtrsim\omega\),
summation costs \(O(\omega^{-1})\). Without such a root the
multiplier is bounded on the smaller center neighborhood.

On all remaining noncentral bands from (3), except the central
half of the **middle rotations**, \(|P'|\asymp1/d\); use also
ordinary compact bands of width comparable to one on caps away from
centers and saddles. Restrict to \(P\le C_1\log\omega\) as above.
Terms with \(P_n\) outside the enlarged period range cost
\(O((\log\omega)/\omega^2)\) by the multiplier \(O(P)\) and
Parseval for \(Xh\). On the exceptional modes use the simple-pole
bound \(CPd/|h_*-h_{*,n}|\), with Hardy and Cauchy–Schwarz.
We have
\[
 \sum_{\rm exceptional}\int_{\rm enlarged} P |h_n|^2\,dh_*
 \le C\omega^{-2}\int_{\rm enlarged}|Xh|^2,\qquad
 \sum_n\int_{\rm enlarged} P d^2|h_n'|^2\,dh_*
 \le C\int_{\rm enlarged}|\nabla h|^2.
\]
The first follows from comparability of \(P\) there, the second
from \(|\partial_{h_*} Z|\le C/d\) as proved for (4).
Bounded overlap gives \(O((\log\omega)/\omega)\) after summing.
If a band intersects the period cutoff use the whole enlargement
for Hardy, since its periods exceed the cutoff by at most a
bounded amount.

### The middle double pole

It remains to consider \(|h_*|\le b/2\) on either middle rotation
branch. As before only \(P_n=P(ab)\) for \(0<a\le3/4\) requires
care. If any part of the central half remains after the period
cutoff then \(P\le C\log\omega\) on the full enlargement.
On \(|h_*|<ab\) the simple-pole bound now has an extra factor
\(1/a\), since the second derivative estimate gives
\(P(ab)-P(h_*)\gtrsim a\,||h_*|-ab|/b\).
Thus all \(a\ge\omega^{-1/2}\) cost
\(O((\log\omega)/\sqrt\omega)\) by the preceding summed argument.
Only \(O(1)\) orders remain since the period range from zero to
\(b/\sqrt\omega\) in energy has length \(O(1/\omega)\).
For each write
\[
 F(h_*)=P h_n=\int_0^P h(Z)e^{in\Omega t}\,dt .
\]
On \(|h_*|\le ab\), \(n\Omega\asymp\omega\). The adverse contribution
is bounded by
\[
              C\int_{-ab}^{ab}
                    \frac{b^2 |F(h_*)|^2}{a^2 b^2-h_*^2}\,dh_* .    \tag{7}
\]
We have \(\|F\|_2\le C/\omega,\quad b\|F'\|_2\le C\)
in \(dh_*\) there. Indeed \(\int|X|^2 dt\le C\) on a rotation,
by the bounded length of the graph in quadrants and bounded speed.
Integrate by parts in time and use Cauchy–Schwarz for \(F\).
For \(F'\), differentiating at fixed angle gives
\[
 F'=(P'/P)F+
 \int_0^P \big[\nabla h\cdot Y+Q\,Xh\big] e^{in\Omega t}\,dt ,
\]
so use the same bound on the velocity, \(|Q|\le C/b\) and
\(\int |Y|^2 dt\le C/b\). Hardy and Cauchy–Schwarz on each half
of (7) give at most \(C(b/a)\|F\|_2\|F'\|_2\le C/(a\omega)\).
This tends to zero whenever \(a\omega\to\infty\).

Suppose finally that \(a\omega\) stays bounded along a subsequence.
The double-pole Hardy estimate bounds (7) by \(Cb^2\|F'\|_2^2\).
The first two terms in the derivative formula above contribute
\(O(\omega^{-2}+b)\) to this bound. For the term with \(Q\,Xh\)
split off the portions in disks of radius \(2\rho\) about the saddles
using a smooth fixed spatial cutoff, \(\rho>0\) small. On these portions
\(\int |X|^2dt\le C\rho^2\), again by arc length and speed.
Thus their contribution costs at most \(C\rho^2\).
On the rest let \(\chi\) denote the complementary cutoff.
The amplitude \(B=b Q\chi\) has \(|B|+|\partial_t B|\le C_\rho\)
and support of time length \(O_\rho(1)\). The elementary oscillatory
trace bound on these regular arcs is
\[
              \left|\int B h e^{in\Omega t}\,dt\right|
                         \le C_\rho\omega^{-1/2}\|h\|_{H^1}.
\]
Indeed cover the regular portions by finitely many uniform flow
boxes with coordinates energy and local time. Their Jacobians
and first derivatives in either direction are bounded depending on
\(\rho\), since \(|X|\gtrsim_\rho1\) there. Use a smooth partition.
In each box freeze the amplitude on the selected orbit and
translate the evaluation of \(h\) to a neighboring energy at
distance at most \(1/\omega\), keeping the local time coordinate.
The cost is \(O_\rho(\omega^{-1/2})\|\nabla h\|_2\) by the
fundamental theorem and Cauchy–Schwarz. Average over this transverse
interval and integrate by parts in local time. Cauchy–Schwarz
in the box gives the same bound with \(\|h\|_{H^1}\) since
\(n\Omega\asymp\omega\). A time-origin change only gives a constant
phase. Ordinary trace also bounds the integral with \(\partial_t B\)
in place of \(B\) by \(C_\rho\|h\|_{H^1}\).

Integrating \(B Xh\) by parts in time now gives a pointwise
\(O_\rho(\sqrt\omega)\) bound on its oscillatory integral.
Its squared norm in \(dh_*\) over \([-ab,ab]\) is
\(O_\rho(\omega a b)=o(1)\). Let \(\rho\downarrow0\).
This proves that (7) tends to zero, completing the proposed high
frequency exclusion. The other middle rotation branch has
identical estimates.

The interval still requiring analysis for a uniform exclusion
outside the \(O(N^{-2})\) band is therefore a fixed compact subset
of \((0,\infty)\). No numerical tests are used.

## Conditional transfer of the remaining compact band

Here is a reduction of the lower bound
\(T_{\rm first}\gtrsim N^2\) to a strict statement at **exactly**
\(c=1\). Assume the following for all positive frequencies on the
remaining compact interval, enlarged if necessary to include 1.

* For every nonzero, mean-zero \(H^1\) output on the torus at \(c=1\)
  whose resonant angular coefficients have zero trace on each resonant
  regular level circle, the temporal Dirichlet energy strictly exceeds
  the potential multiplier sum, with the time orientation already used
  above. If the adverse potential integral is finite and the favorable
  integral infinite, interpret the energy as \(+\infty\).

[16-axis](16-axis.md) is relevant for the upper part of this interval.
The assumption is stronger than a sign test on the smooth range.

### Compactness away from shrinking resonant disks

Take \(c\to1,\ \omega\to\omega_*>0\). If \(\omega_*=m\) is a positive
integer and \(\omega<m\sqrt c\), a resonance of order \(m\) approaches
each elliptic center. Remove from the output that single angular mode on
the interior disk bounded by the resonance in each cap. Use the
forward time angle for each cap. The removed mode vanishes at the
boundary, hence its extension by zero is \(H^1\), by the trace theorem.
Its mean is zero. All other resonant trace conditions are unchanged.
In all other cases remove nothing. Write \(v\) for the remainder.

Under the stated assumption,
\[
                      E_\omega(v)\ge a_6\|\nabla v\|_2^2         \tag{8}
\]
with \(a_6>0\) along the sequence for all sufficiently large indices.
Here the energy of an output denotes the multiplier form.
Otherwise take a subsequence normalized to \(\|\nabla v\|_2=1\)
with limsup energy at most zero, and a weak \(H^1\), strong \(L^2\)
limit \(v_*\). On compact cap annuli, time coordinates converge
smoothly on fixed charts, the radial coefficients of fixed orders
have uniformly bounded one-dimensional \(H^1\) norms, and they
converge uniformly on smaller annuli to the limiting ones.
This follows by local compactness and strong \(L^2\) convergence,
using the area coordinates. All regular resonant zeros thus pass
to the limit by strict monotonicity and smooth convergence of the
period functions. The multiplier integrals converge locally across
those zeros: on a collar of width \(\delta\) use the zero and
Cauchy–Schwarz on the radial derivative to bound the singular
integral by \(C\delta\). Large angular orders have uniformly bounded
multipliers there, and tails tend uniformly to zero by the angular
derivative bound.

The positive potential near the saddles is uniformly negligible
by (3) and the bounded multipliers on negative orders. Near either
center, after removal, all positive multipliers are bounded
uniformly on a sufficiently small neighborhood: for the possible
exceptional mode the adverse side is absent. Thus the local positive
contribution is uniformly small by \(H^1\) to \(L^4\). Dropping
the favorable tails and exhausting the annuli gives
\[
         \liminf E_\omega(v)\ge 1-\|\nabla v_*\|_2^2+
                                                E_{\omega_*}(v_*).
\]
The right side is positive by the assumption if \(v_*\ne0\), and
equals one otherwise. This proves (8).

### Payment inside a shrinking disk

Use action \(I\) equal to enclosed area divided by \(2\pi\) and
time angle, so the area element is \(dI\,d\theta\). Put
\(g_c=2\pi/P,\ g_c(0)=\sqrt c,\ I_*= \) action of the shrinking
resonance, so \(m g_c(I_*)=\omega\). Take one removed order
\(u(I)e^{-im\theta}\). Define
\[
       D_m=\int_0^{I_*}
          (2I|u'|^2+m^2|u|^2/(2I))\,dI,\qquad
       V_m=\int_0^{I_*}\frac{g_c(I)}{g_c(I)-g_c(I_*)}|u|^2\,dI .
\]
Here angular integration uses normalized angle for both terms.
In coordinates normalized by the two gradient factors
\(\sqrt{2I}\partial_I,(2I)^{-1/2}\partial_\theta\)
the metric of the Dirichlet energy is \(1_{\rm matrix}+O(I+b)\),
and differs from the corresponding \(c=1\) metric by \(O(b)\).
Indeed in the positive cap
\(\sin(v/2)=k\sin\varphi,\ \sin(u/2)=\sqrt c\,k\cos\varphi\)
with \(k\) from the period formula. The normalized angle differs
from \(\varphi\) by \(O(k^2)\) smoothly in \(k^2,c,\varphi\),
by integration of the time density. The physical radius coordinates
are \(k\) times smooth functions of the same variables,
\(I=2\sqrt c\,k^2+O(k^4)\) smoothly, and at \(c=1,\ k=0\)
the normalized frame limits to the Euclidean polar frame.
This proves the metric comparisons including the bounded
\(c\) derivative. The negative cap is isometric, with reversed time.

For \(c=1\), write \(g=g_1,\ H_*=H(I)\). Then
\[
 g=1-I/4+I^2/64+O(I^3),\qquad
 A=\operatorname{avg}_\theta|\nabla I|^2=
             \frac{\int_0^I H_*(s)\,ds}{g}=2I+O(I^3).
\]
Indeed \(dH_*/dI=-g\), the cap period at \(c=1\) is
\(2\pi(1+k^2/2+5k^4/16+O(k^6))\) by expanding its integrand,
and \(H_*=2-2k^2\). The identity for \(A\) follows from the
divergence theorem and \(-\Delta H=H\):
the flux of \(|\nabla H|\) across the boundary equals the integral
of \(H\) in the disk. The averaged cross metric term vanishes by
reflection, and the averaged angular entry is at least \(1/A\)
by determinant one and Cauchy–Schwarz. These are smooth expansions
to all fixed derivative orders. In particular
\[
       V_m=(1+O(I_*+b))\int_0^{I_*}\frac{4|u|^2}{I_*-I}\,dI .
\]
For any \(m\ge1\), \(D_m\) dominates
\(\int 2(m+1)|u|^2/(I_*-I)\,dI\), by completing the radial
square with the positive function \(I^{m/2}(I_*-I)\). Indeed the
operator \(-(2I w')'+m^2 w/(2I)\) applied to that function equals
\(2(m+1)w/(I_*-I)\). Hence for \(m\ge2\) the removed mode has
energy at least \(a_7 D_m\), with \(a_7>0\).

For \(m=1\) the leading comparison has equality. Use instead the
averaged lower metric \(A,1/A\) at \(c=1\), and, with the same
\(I_*\), test
\[
        w=(g-g(I_*))\exp\left(\int^I A^{-1}\right).
\]
Direct differentiation gives
\[
     \frac{-(Aw')'+w/A}{w}
       =\frac{-(Ag')'-2g'}{g-g(I_*)},\qquad
            -(Ag')'-2g'-g=I/16+O(I^2).
\]
Thus at \(c=1\) the energy for this order dominates
\(a_8\int I|u|^2/(I_*-I)\,dI\) by the radial square.
All square comparisons hold first on compactly supported smooth
coefficients. General finite-\(D_m\) coefficients with zero outer
trace follow by approximation: cut off at the center on dyadic
intervals using \(\int |u|^2/I<\infty\), then at the outer boundary
by vanishing trace and one-dimensional Poincaré. The first
comparison controls the weighted potential under this approximation.

In fact this yields a lower bound \(a_9 I_* D_1\).
If the potential at \(c=1\) is less than \(D_1/2\), use the
metric comparison. Otherwise its part at \(I<\delta I_*\)
is at most \(C\delta D_1\) by the angular term in \(D_1\).
Choose \(\delta\) small; the remaining potential has size at
least \(D_1/4\) and gains the factor \(\delta I_*\) above.
Switching back to \(c<1\) at fixed \(I_*\) costs at most \(Cb D_1\)
in metric and potential, the latter by smooth dependence of \(g_c\)
and \(g_c'\) and the first radial comparison. Thus the lower bound
is \((a_9 I_*-Cb)D_1\).

Finally the potential has no mixed term with \(v\), and the kinetic
mixed term costs at most
\(C(I_*+b)\sqrt{D_m}\|\nabla v\|_2\) by angular orthogonality in
the polar part of the metric. Use half of (8) to absorb this,
losing \(O((I_*+b)^2)D_m\), harmless even at \(m=1\).
Sum the two disks. Since \(I_*\asymp\sqrt c-\omega\) in the
exceptional \(m=1\) case, this proves on each fixed compact
frequency interval covered by the strict assumption the bound
\[
 E_\omega(h)\ge
       [a_{10}\min(1,|\omega-1|)-Cb]\|\nabla h\|_2^2 .          \tag{9}
\]
Uniform constants follow by the sequential argument: if the ratio
\(E_\omega/\|\nabla h\|_2^2\) were below
\(\min(1,|\omega-1|)/j-jb\) along a sequence with \(j\to\infty\),
pass to a limiting frequency and apply the estimates just proved.

### Time support conclusion under the compact-band assumption

Suppose there are zero or negative tests supported in intervals of
length \(1\le L=o(N^2)\), with
\(\int\|\nabla h(t)\|_2^2dt=1\). Use Plancherel, (1), (9), the
high-frequency bound and complex conjugation. The low-frequency
weight \(a\nu\min(1,N\nu)^2-C\nu^2\) is bounded below by
\(-C'/N^4\), and is at least \(a_{11}\nu^2\) for
\(C''/N^2\le\nu\le\nu_0\) by shrinking \(\nu_0\).
Outside the three intervals of radius \(\alpha/L\) about
\(0,1,-1\), all weights therefore exceed \(c_\alpha/L^2\)
for fixed small \(\alpha>0\) and large \(N\).
On the three intervals the cost is at most \(C(N^{-4}+b)\).
By Cauchy–Schwarz in time their combined squared transform mass
for \(\nabla h\) is at most \(C\alpha\). Choosing \(\alpha\) small
gives a contradiction. One can permit a positive normalized index
\(o(N^{-4})\) for smooth approximations. As in [18-shear](18-shear.md)
spatial constants decouple, and a vanishing Jacobi field would
supply a zero test. Thus the compact-band strict assumption would
give the lower bound of order \(N^2\), matching the
[candidate upper estimate](17-merge.md). The range of the
assumption is the sole outstanding condition of this argument.
