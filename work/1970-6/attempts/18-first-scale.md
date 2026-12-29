# 1970-6 · Longer exclusion time at the first eigenvalue · 2026-12-29

[Catalog](../../../catalog/1970/1970-6.json) · **Candidate partial result.**
For \(\psi=\cos u+c\cos v\) on the square flat \(2\pi\)-torus in
orthonormal coordinates \(u,v\), as \(c\downarrow0\), I propose
\[
             c^{5/8-\sigma} T_{\rm first}\longrightarrow+\infty
                           \qquad(0<\sigma<1/8).
\]
This concerns the first-mode case in [Le Brigant and Preston](https://arxiv.org/pdf/2304.05674v3)
§6 p. 16. The calculation uses [18-shear](18-shear.md), including its
weighted index formulas, and requires independent audit, especially
the quantitative frequency partition. The [pulse test](18-pulse.md) targets a matching upper bound
for the sharper estimate (5) in the addendum. No numerical assumptions enter.

## Reduction and a high-frequency consequence

Use the scaled variables of [18-shear](18-shear.md) with \(N=1,d=0\),
\(\varepsilon=\sqrt c\), time scaled by \(\varepsilon\); reverse time
if necessary. Thus \(X=(\sin u/\varepsilon)\partial_v-
\varepsilon\sin v\,\partial_u,\ h=(\partial_t+X)g\), and
\(I=\int |\nabla h|^2-hXg\). Denote the quadratic normalization (3)
there by \(\mathcal N(g)\), and use its core, shell and coordinate
conventions. Extend by zero in time. Subtracting a spatial constant
from \(g\) at each time has no effect. Fix \(0<\gamma<1/4\).
It suffices to exclude sequences with
\[
            L=\varepsilon^{-\gamma},\qquad
            \mathcal N(g)=1,\qquad I(g)\le\varepsilon^2
\]
supported in a scaled interval of length \(L\). Shorter intervals
embed into this interval. A fixed constant factor increase in \(L\)
makes no difference, or one may increase \(\gamma\) slightly.

First, the following implication holds for fields supported on intervals
of length up to \(2L\), at normalization one:
if the nonconstant angular trace modes of \(h\) at \(u=0,\pi\)
converge to zero in \(L^2\) on every fixed bounded temporal frequency
interval, then \(\liminf I>0\). For this implication use (9) in
[18-shear](18-shear.md), where only these bounded-frequency limits
are required in addition to the spatial bounds. The pendulum uniqueness
and contour arguments there are unnecessary. The proof of (2) there
costs \(O(\varepsilon L+\varepsilon^2 L^2)\). In (6) on the innermost
invariant region between actions \(\pm4M\varepsilon\), replace the
flow derivative estimate by
\[
         \|Xg\|_2\le 2L\|D Xg\|_2=2L\|Xh\|_2\le C L
\]
since the coefficients of \(X\) are bounded there. Thus this part
costs \(O(\sqrt\varepsilon L)=o(1)\). All dyadic bounds are unchanged.
As in its quantitative addendum, (7) gives bounded \(z,h_\theta\)
and \(O_\eta(L)\) for \(g_p,g_\theta\). The errors in (8) cost
\(O_\eta(\varepsilon L+\varepsilon^2 L^2)\). The boundary argument
and contradiction after (10) use only these bounds and (9).
The same reasoning applies to a family averaged over auxiliary
parameters, provided that normalization and trace hypotheses hold
in the integrated squared norms. Indeed the only subsequences
needed are for the spatial derivative measures after integration
over the parameters. Every estimate from (9) on is Cauchy–Schwarz,
a squared-norm bound, or weak convergence of these scalar measures.

## Exact temporal splitting

Take a smooth nonnegative mollifier of integral one on \([-1,1]\),
rescaled to width \(\varepsilon^\beta\) with small fixed \(\beta>0\).
Let \(S\) denote convolution with it. For independent random shifts
\(s_1,s_2\) with this density let \(D_s\) be the difference of the two
translations, divided by \(\sqrt2\). For every time translation
invariant quadratic form \(J\) here,
\[
                  J(g)=J(Sg)+\mathbb E J(D_sg).
\]
This follows by expanding the square, including for the polarized
mixed terms of the index. Iterate on the difference part \(m\) times
with independent shifts. There are \(m\) low terms, of the form
\(f=S D_{s_j}\cdots D_{s_1}g,\ 0\le j<m\), and one high term
\(f_*=D_{s_m}\cdots D_{s_1}g\), all averaged over their shifts.
Here \(m\) is fixed sufficiently large in terms of \(\beta\).
The supports are in an interval of length \(2L\) for small \(\varepsilon\).

Write \(n_*=\mathbb E\mathcal N(f_*)\). On any subsequence with
\(n_*\ge\varepsilon^4\), normalization by \(\sqrt{n_*}\) gives
the bounded-frequency trace hypothesis above provided \(m\beta>2\).
Indeed every difference has multiplier \(O_A(\varepsilon^\beta)\)
on \(|\omega|\le A\), and the nonconstant trace of the original
\(h\) is bounded by (3). Thus on this subsequence
\(\mathbb E I(f_*)\ge c_* n_*\) eventually for some \(c_*>0\).
If \(n_*<\varepsilon^4\) the contribution is bounded below by
\(-C L\varepsilon^3\). To see the crude bound
\(I(f)\ge-C L\varepsilon^{-1}\mathcal N(f)\), use (1),(2)
of [18-shear](18-shear.md). In the cores subtract the core mean
and use \(Xf\) bounded in norm by \(2L\|X Df\|_2\).
On shells the negative part of \(J\) in the material expression
costs \(O(L^2)\) times the normalization by trajectory Poincaré.
Equivalently, to use the weighted formula (1) through the shells,
\(Xf\) there is \(O(L/\varepsilon)\) in norm and the nonconstant
angular part of \(Df\) is bounded via \(D f_\theta\) and (7).
The angular constant integrates to zero against \(Xf\).
Here and below these size statements are for normalization one.

## Low terms and closeness to the null space

For a low term write \(h=Df\), using the gauge with zero spatial
mean. Hereafter constants may depend on \(m,\beta\). Uniformly in
the shifts \(\mathcal N(f)\le C_m\). Put
\(\Omega=\varepsilon^{-2\beta}\). Above \(|\omega|=\Omega\)
the contribution to \(\mathcal N\), \(\|\nabla h\|_2^2\), and the
absolute index integral in Fourier variables is smaller than every
power of \(\varepsilon\). Indeed the single smoothing multiplier
there is \(O_J(\varepsilon^{J\beta})\) for every \(J\), the shifts
are bounded multipliers, and the original \(\nabla h\) has norm
\(O(1+L/\varepsilon)\) by (3) and \(\nabla h=DY+(b'g_v,a'g_u)\)
outside the cores. The original \(Xg\) is \(O(L/\varepsilon)\)
by the commuted trajectory estimate in the cores and direct
estimation elsewhere.

On the exterior of the cores the rotation coordinates of
[18-shear](18-shear.md) extend up to the opposite layer. They
are \(O(\varepsilon^2)\) perturbations of \(u,v\) on each fixed
rotation band with \(|\sin u|\) bounded below, by exactly the same
implicit expansion (4), choosing the appropriate branch. Here
\(|W|\gtrsim1\) and \(W'\) is bounded. At \(|\omega|\le\Omega\),
(5) gives \(\|h_p-z\|_2\le C\|h_\theta\|_2\), since
\(|W-\xi|\gtrsim1\) for every nonzero angular mode.
Thus \(\|\nabla h\|_2\) there is comparable to
\(\|(D f_p,D f_\theta)\|_2\). The latter pair differs from
\(DY\), with \(Y=\nabla f\), by \(O(\varepsilon^2)|DY|+
O(\varepsilon)|Y|\) in physical time. Trajectory Poincaré bounds
the last error by \(O(\varepsilon L)\) times \(\|DY\|_2\)
over all times. Including the negligible high tail, and using
the same comparison for the extra band in (3), gives
\[
    \|\nabla h\|_2^2\le C,\qquad
    \mathcal N(f)\le C\|\nabla h\|_2^2+O(\varepsilon^3).        \tag{1}
\]

Cut out the invariant strips bounded at actions
\(\pm\rho,\ \rho=\varepsilon^{1-3\beta}\) around each slow layer.
Inside them \(\|h\|_2\le C\sqrt\rho\) by (1) and zero mean,
and \(\|f\|_2\le 2L\|h\|_2\) there by integration along the flow.
Thus the low-frequency integral of \(\operatorname{Re}\bar h Xf\)
on these strips is bounded by \(C(1+L\Omega)\rho\), using
\(Xf=h-\partial_t f\).
On their complement, (5) on each nonconstant angular mode gives
\[
 \left|\frac W{W-\xi}-1\right|\le C\varepsilon\Omega/|W|.
\]
Here \(|W|\) is comparable to the distance to the closer slow
layer and \(\varepsilon\Omega/\rho\to0\). On a dyadic band of
width \(r\) at distance comparable to \(r\) the \(h\) mass is
\(O(r)\) in squared norm by (1). Hence the total cost in this
replacement is \(O(\varepsilon\Omega\log(1/\varepsilon))\).
The angular constant contributes no potential. Denote its projection
on a fixed exterior band, say \(\pi/4<p<\pi/3\), by \(\Pi h\).
Consequently for small fixed \(\beta>0\),
\[
 I(f)\ge \int (|\nabla h|^2-|h|^2)+\|\Pi h\|_2^2-C\Delta,\qquad
                 \Delta=L\varepsilon^{1-5\beta}.              \tag{2}
\]
The first two terms together bound from below
\[
             c_0\|h-A(t)\sin v-B(t)\cos v\|_{L^2_tH^1}^2 ,
                                                                  \tag{3}
\]
up to \(O(\varepsilon^4)\), where \(A,B\) are the orthogonal
coefficients. In fact off the first spatial harmonics the first
term controls the full norm by Fourier series and zero mean.
On the four-dimensional first space \(\Pi\) is an operator-norm
\(O(\varepsilon^2)\) perturbation of averaging in \(v\) on the
same band in \(u\). The restriction of that average to
\(\operatorname{span}(\sin u,\cos u)\) is bounded below. Apply
the triangle inequality and (1).

Summing (2) and using the high-term alternative shows \(n_*\to0\):
otherwise pass to a subsequence bounded away from zero and get
a strictly positive index. The same alternative gives an integrated
squared residual in (3) of \(O(\Delta)\), summing over low terms
and averaging shifts. By (1) and the splitting of \(\mathcal N\),
the corresponding sum of \(\|A\|_2^2+\|B\|_2^2\) is bounded below
by a positive constant.

## Resonance estimates in the first eigenspace

For \(0<\nu=|\omega|\le\Omega\) use a rotating orbit near \(u=0\)
whose period is \(2\pi/\nu\). Explicitly
\[
 u(v)=\arccos(1-\varepsilon^2(E+\cos v)),\qquad
 s(v)=\int_0^v[2(E+\cos y)-\varepsilon^2(E+\cos y)^2]^{-1/2}\,dy,
 \qquad \nu s(\pi)=\pi .
\]
Such \(E>1\) exists uniquely on \(1<E<C(1+\Omega^2)\) for a
large constant \(C\) and small \(\varepsilon\), by strict monotonicity
from infinity and the upper estimate \(s(\pi)=O(E^{-1/2})\) for
\(E\ge2\) there. The graph has Lipschitz constant \(O(\varepsilon)\)
uniformly, since \(|\sin v|\le\sqrt{2(1+\cos v)}\).
For fixed temporal frequency, \(\widehat h=(i\omega+X)\widehat f\)
on an orbit has zero coefficient against the resonant wave. The
two orbits at \(\pm u(v)\) have opposite directions. Thus, writing
\(R=\widehat h-\widehat A\sin v-\widehat B\cos v\),
\[
  0=\int_{-\pi}^\pi
    [\widehat A\sin v+\widehat B\cos v+R(\pm u(v),v)]
                         e^{\pm i\omega s(v)}s'(v)\,dv .
\]
Here the matching signs follow by integrating
\(\partial_s\widehat f+i\omega\widehat f\) or its opposite-orientation
analogue. The two residual terms use different graphs, which matters
for the odd test.

For \(\nu\ge1\), \(s'\asymp1/\nu\), and both
\[
      \int_0^\pi\sin v\sin(\nu s)s'\,dv,\qquad
      \int_0^\pi\cos v\cos(\nu s)s'\,dv
\]
are bounded below by \(c_1/\nu\). The first follows on a central
subinterval by the speed bounds, the second by integrating by
parts to get \(\nu^{-1}\int_0^\pi\sin v\sin(\nu s)\,dv\).
The speed bounds follow from \(E\gtrsim1+\nu^2\) at high frequencies
and \(E-1\) bounded below when \(\nu\ge1\) by divergence of the
period. Thus trace on the two uniformly Lipschitz graphs gives
\(|\widehat A|+|\widehat B|\le C\|R\|_{H^1}\) by subtracting
and adding the two equations.

When \(\nu\le1\), the same two positive integrals have lower bounds
\(c_2\nu,c_2\) respectively, using a fixed central interval
\(v\in[\pi/4,\pi/2]\) where \(s,s'\) are bounded above and below,
and \(s(v)\le s(\pi)/2\) by monotonicity of \(s'\).
We claim
\[
        |\widehat A|+|\widehat B|\le C\nu^{-3/2}\|R\|_{H^1}.   \tag{4}
\]
Let \(y=\pi-|v|\), \(h_*=\sqrt{E-1}\). Then
\(s'\asymp(h_*+y)^{-1}\), and \(\log^+(1/h_*)\le C/\nu\).
Each residual integral separately is at most
\(C\nu^{-3/2}\|R\|_{H^1}\). Indeed flatten the graph by translating
\(u\) by its Lipschitz profile. Its trace is bounded in \(H^{1/2}\).
The weight \(s'e^{\pm i\omega s}\) has \(L^1\) norm \(O(1/\nu)\)
and squared \(L^2\) norm \(O(1/h_*)\). Sum the squared Fourier
coefficients with weights \((1+|k|)^{-1}\), using the \(L^1\)
bound up to \(1+1/h_*\), then the \(L^2\) bound. This proves (4)
for \(\widehat B\).

For the difference of the two residual integrals, the odd parts of
the weights give a bound \(C\nu^{-1/2}\|R\|_{H^1}\). Indeed, on each
graph the difference of traces at \(v=\pi-y,\pi+y\) has squared
\(L^2(dy/y)\) norm bounded by \(C\|\nabla R\|_2^2\) near zero.
Flatten the graph and use Cauchy–Schwarz along the semicircle of
radius \(y\) joining those points, then integrate in polar coordinates.
Pair against the odd weight using \(\int y(s')^2\,dy\le C/\nu\).
Away from \(y=0\) ordinary trace suffices. For the even part one
needs the difference between traces on the two graphs at the same
\(v\). By Cauchy–Schwarz in \(u\) the resulting integral is bounded by
\[
 C\left(\int_{-\pi}^\pi (s')^2 u(v)\,dv\right)^{1/2}
       \|\partial_u R\|_2
 \le C\sqrt{\varepsilon/\nu}\,\|R\|_{H^1},
\]
since \(u(v)\le C\varepsilon(h_*+y)\). Dividing these bounds by
\(c_2\nu\) proves (4) for \(\widehat A\) as well.

Finally the mass of \(A,B\) at \(|\omega|<a/L\) is at most \(Ca\)
times their total mass by Cauchy–Schwarz and support length \(2L\).
Take \(a\) small. The tail beyond \(\Omega\) is negligible.
By (4) and the high-frequency analogue, after summing and averaging,
the remaining mass is
\[
                 O(L^3\Delta)=O(\varepsilon^{1-5\beta-4\gamma}).
\]
Choose \(0<5\beta<1-4\gamma\). This contradicts the positive lower
bound on the mass and proves the candidate exclusion estimate.

## Stronger candidate bound by angular variance

I now propose the sharper conclusion
\[
                         T_{\rm first}\gtrsim c^{-1}.             \tag{5}
\]
This addendum replaces the length restriction on the preceding proof.
The points most in need of audit are the estimate at the elliptic center
and the first-order cancellation on pairs of orbits. Suppose instead
\(1\le L=o(\varepsilon^{-1})\), with index at most \(\varepsilon^8\)
at normalization one. Use for example \(\beta=1/20,\ m\beta>5\)
and replace the threshold for \(n_*\) by \(\varepsilon^{10}\).
The crude high-term error is then \(O(\varepsilon^8)\).
Throughout write \(K=\log(1/\varepsilon)\).

### Uniform inner estimate

The following replaces the innermost commuted trajectory bound.
On either layer consider any test \(h=Dg\), with the spatial mean
on its core subtracted. Denote by \(H_\omega\) its Fourier transform in the **time variable only**, i.e. \(H_\omega=\widehat h(\omega,u,v)\).
Use the strip of [18-shear](18-shear.md) bounded by \(\pm\rho\)
in action, \(4M\varepsilon<\rho<\delta/8\). For any set of temporal
frequencies \(\mathcal S\),
\[
 \left|\int_{\mathcal S}\int_{\rm strip}
           \overline{H_\omega}\,\widehat{Xg}\right|
 \le C(\sqrt\rho+\sqrt\varepsilon K^2)
       \int_{\mathcal S}\|H_\omega\|_{H^1(\rm core)}^2\,d\omega
       +O(\varepsilon^8)\mathcal N(g).                         \tag{6}
\]
One may likewise take any subinterval of energies in the strip.
For other gauges the same proof uses the indicated full norm.
The error bound for such gauges below needs only a bounded global
\(L^2_tH^1\) norm for \(h\). On the dyadic rotating part of the
strip outside actions \(\pm4M\varepsilon\) the proof is already
the dyadic argument of [18-shear](18-shear.md), valid frequency by
frequency. Work inside those actions with
\[
 R_0=2\sin(u/2)/\varepsilon,\qquad E=R_0^2/2-\cos v,\qquad
 X=\sqrt{1-\varepsilon^2R_0^2/4}\,
               (R_0\partial_v-\sin v\,\partial_{R_0}).
\]
This is a bounded energy range, with bounds depending on \(M\).
For the orbits of period \(P(E)\) take time angle \(\theta\) of
period \(2\pi\). Area is \(\varepsilon P(E)\,dE\,d\theta/(2\pi)\)
on each branch, up to orientation. In angular Fourier modes \(n\ne0\)
the multiplier from \(H_\omega\) to \(\widehat{Xg}\) is
\(2\pi n/(2\pi n+\omega P)\), and \(H_{\omega,n}\) vanishes
at its poles. The angular constant has multiplier zero.

Here are the needed period and coordinate bounds, with \(Z=(R_0,v)\):
\[
 \begin{split}
 &P\asymp1+|\log|E-1||,\quad
 |P'|\asymp |E-1|^{-1},\\
 &|\partial_E Z|_\theta\le C(|E-1|\sqrt{1+E})^{-1}.
 \end{split}                                                     \tag{7}
\]
Away from the saddle the expression for \(P\) just means comparability
to a constant. For rotations the integral defining \(s\) earlier gives
the period. Its derivative is negative, of order \(|E-1|^{-1}\)
by integrating \((E-1+(\pi-|v|)^2)^{-3/2}\) near the saddle.
For librations set \(a^2=(1+E)/2,\ \sin(v/2)=a\sin b,\ R_0=2a\cos b\).
The positive travel density in \(b\) is
\[
    [(1-a^2\sin^2 b)(1-\varepsilon^2a^2\cos^2 b)]^{-1/2}.
\]
Integration and differentiation give the same bounds with positive
derivative. In both charts the integrand has derivative of fixed sign
in energy. Thus the derivative of partial travel time at fixed chart
angle is bounded by \(|P'|\), and converting to fixed time angle
costs at most \(2|P'|\) times bounded velocity. Direct differentiation
of the position at fixed chart angle gives the remaining bound in (7).

First omit \(|E-1|<\varepsilon^{60}\). Its physical area is
\(O(\varepsilon^{61}K)\), so by spatial \(H^1\) to \(L^4\)
the \(L^2\) norm of \(h\) there is \(O(\varepsilon^{15})\)
at normalization one. Pair against \(Xg\) there using
\(\|Xg\|_2\le 2L\|Xh\|_2\le C L\) and Plancherel. This costs
less than the error in (6).

On each remaining dyadic saddle band \(r<|E-1|<2r\) away from the
center, enlarge by a fixed factor on both sides, including across the artificial
saddle cutoff when necessary, since the derivative bounds still apply
there. The corresponding
period is \(O(K)\), comparable throughout the enlargement.
If the pole lies outside it, the multiplier is \(O(K)\):
the distance in period to either boundary is bounded below by (7).
If it lies within, the multiplier is bounded by
\(CKr/|E-E_*|\) at a pole \(E_*\). Hardy and the vanishing at
that pole bound the multiplier applied to \(H_{\omega,n}\)
by \(CK\) times the norm of \(r\partial_E H_{\omega,n}\)
on the enlargement. Use the same reasoning on ordinary compact
intervals away from critical energies. By (7), bounded overlap and
Parseval, the resulting \(L^2\) norm is
\(O(K)\|H_\omega\|_{H^1(\rm core)}\). Pair against \(H_\omega\)
in the physical strip of width \(O(\varepsilon)\), gaining a
factor \(\sqrt\varepsilon\).

Near the center, put \(r<1+E<2r\) dyadically, and enlarge as above.
Now the two multiplier bounds are \(C/r\) and \(C/|E-E_*|\).
Write \(V=H_\omega-\operatorname{avg}_\theta H_\omega\).
By Hardy, (7) and Parseval, the absolute pairing on a band is bounded by
\[
 C\left[r^{-1}\|V\|_2^2+
      r^{-1/2}\|V\|_2\|\nabla_{R_0,v} H_\omega\|_2\right],
\]
where the norms use physical area on the enlargement. We have
\[
      \int_{\rm center}\frac{|V|^2}{1+E}\,du\,dv
                  \le C\varepsilon\|H_\omega\|_{H^1(\rm core)}^2. \tag{8}
\]
To see this, each band in the physical \((u,v)\) plane is contained
in \(|u|\le C\varepsilon\sqrt r,\ |v|\le C\sqrt r\). Subtract the
average of \(H_\omega\) over the physical square of side \(C'\sqrt r\)
about the center. The angular variance is no larger than the error
against this constant. Restriction to the thin rectangle, by the
one-dimensional Sobolev inequality in \(u\) on the scaled square,
gives at most
\[
 C\varepsilon\left[\int_{\rm square}|H_\omega-\operatorname{avg}|^2
                    +r\int_{\rm square}|\nabla H_\omega|^2\right].
\]
This estimate alone would count the innermost gradients many times.
Instead split the rectangle into its intersections with dyadic physical
annuli as detailed below.

More precisely use the mean on the outermost annulus as the common
constant, and physical radii \(d_j=C'\sqrt r\,2^{-j}\), \(j\ge0\),
starting large enough to cover the band. Choose the center range small
enough that these annuli lie in the core. On \(d_j/2<|(u,v)|<d_j\)
the thin strip estimate has factor
\(C\min(1,\varepsilon 2^j)\) and squared scale \(d_j^2\).
Indeed multiply by a cutoff supported on the doubled annulus with
derivative \(O(1/d_j)\) and apply the one-dimensional estimate on a
square. By annular Poincaré and telescoping adjacent means,
the squared deviation from the common constant on the doubled annulus
is at most
\[
        C d_j^2(j+1)\sum_{i=0}^j
            \int_{d_i/4<|(u,v)|<2d_i}|\nabla H_\omega|^2 .
\]
The adjacent mean differences are bounded by the gradient norm on
an annulus containing both, by scaling. Divide by \(r\), sum first
over dyadic \(r\) using bounded overlap for each fixed \(i\), then
over \(j\), using
\(\sum_j 4^{-j}\varepsilon 2^j(j+1)^2=O(\varepsilon)\).
This proves (8). Cauchy–Schwarz in the sum of center band pairings now
gives the desired gain and completes (6).

### Replacement of the low-term estimate

For the high family (6) replaces the inner estimate, so its previous
contradiction works whenever \(\varepsilon L=o(1)\).
For the low family retain (1) and the resonance estimate (4).
Work at a fixed frequency \(|\omega|\le\Omega\), writing
\(H_\omega=H_1+R,\ H_1=\widehat A\sin v+\widehat B\cos v\), and
\(D_1=|\widehat A|^2+|\widehat B|^2\). We bound the excess of
the potential pairing over the squared \(L^2\) norm minus the
angular-constant penalty on the fixed exterior band.
Use \(\rho=\varepsilon^{1-3\beta}\).
For \(|\omega|\ge b_0/K\), (6) and the exterior dyadic argument
of (2), now frequency by frequency except for the omitted saddle
strip, bound this excess by
\[
  C(\sqrt\rho+\sqrt\varepsilon K^2+\varepsilon\Omega K)
                      \|H_\omega\|_{H^1}^2 .
\]
In integrated estimates the omitted strip adds \(O(\varepsilon^8)\).
By (4) and its high analogue the displayed bound is
\(o(1)\|R\|_{H^1}^2\). The fixed \(b_0>0\) will be taken small.

For \(|\omega|< b_0/K\) omit the same two tiny saddle strips.
All remaining orbits have periods \(P\le CK\) by (7) and
\(P=2\pi\varepsilon/|W|\) on the outer rotation charts.
The operator on nonconstant angular modes is now
\[
       1-\omega P/(2\pi n)+O(\omega^2 P^2),\qquad n\ne0 ,
\]
by taking \(b_0\) sufficiently small. On angular constants the
multiplier is zero, so the corresponding negative excess may be
dropped except on the fixed projection band. The coefficient of
\(\omega\) pairs to zero against \(H_1\) alone. Indeed the
involution \((u,v)\mapsto(-u,v)\) preserves area and the retained
region, reverses \(X\), and fixes \(H_1\). Thus the operator with
multiplier \(P/n\) on the nonzero modes changes sign. This argument
also covers complex coefficients. Further,
\[
   \int P^2|H_1|^2\le C\varepsilon D_1,
\]
since the integrated squared period on a central layer is bounded
by \(C\varepsilon\int P^3\,dE=O(\varepsilon)\) and on the
outer rotations use \(\int_{M\varepsilon}^1(\varepsilon/p)^2dp\).
Hence the excess is at most
\[
     C b_0\|R\|_2^2+C|\omega|\sqrt{\varepsilon D_1}\|R\|_2
                          + C\omega^2\varepsilon D_1 .
\]
Choose \(b_0\) small and apply Young's inequality to absorb the
residual terms in (3). Combining, summing and averaging gives
\[
      \mathcal R\le C\varepsilon
             \sum_{\rm low}\mathbb E\int_{|\omega|\le b_0/K}
                            \omega^2 D_1\,d\omega +O(\varepsilon^4),
 \qquad
      \mathcal R=\sum_{\rm low}\mathbb E\int\|R\|_{H^1}^2d\omega . \tag{9}
\]
Here the \(O(\varepsilon^4)\) includes the harmless projection
error in (3). As before the high contribution cannot have
\(n_*\) bounded away from zero, and (1) implies
\(0<c_3\le\sum\mathbb E\int D_1\le C\) for small \(\varepsilon\),
since (9) first gives \(\mathcal R=o(1)\).

By (4), the integral over \(a/L\le|\omega|\le b_0/K\)
in (9) is bounded after summation by \(C(L/a)\mathcal R\).
For fixed small \(a>0\) this term is absorbed since \(\varepsilon L=o(1)\).
The rest is \(O(L^{-2})\) before multiplication by \(\varepsilon\).
Consequently \(\mathcal R=O(\varepsilon L^{-2}+\varepsilon^4)\).
The mass of \(D_1\) at \(|\omega|\ge a/L\) is now
\(O_a(L^3\mathcal R)=o(1)\) by (4) and its high analogue. The
complement carries at most \(Ca\) times the total mass by the
time-support argument above. This contradiction proves (5)
subject to audit.
