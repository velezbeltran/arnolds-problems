# [1970-6](../../../catalog/1970/1970-6.json) · Positive curvature check

Independent review of [19-positive](../attempts/19-positive.md), SHA-256 c40559605cc7cd3cec4e029d63f04526d2d2fda63610789f96631fb564163e3f. **Pass** for the nonround metric and steady field as stated. The argument does not decide the round sphere case.

## Geometry and signs

In the pole charts $r^2=1-s^2$, the angular harmonics introduce at most four inverse powers of $r$. The $r^{12}$ factors and the loss of two powers on differentiating in $s$ suffice even after converting $d\theta$ and dividing by $R$. The unperturbed metric correction agrees in both diagonal entries. Thus the family is jointly analytic at the poles as claimed. The perturbative harmonics of $(\Omega A)'$ are exactly $\Omega B_\theta$, so $dX^\flat=-(\Omega R)'ds\wedge d\theta$. With stream convention $Y=(-f_\theta,f_s)$, the output has stream $h=f_t-\Omega f_\theta$. The skew term integrates as
$\int\zeta(f_s\bar h_\theta-f_\theta\bar h_s)=\int\zeta'f_\theta\bar h$.
This also follows directly from the expanded material index of [19-storage](../attempts/19-storage.md). Pole traces of the angular derivative vanish. The simply connected sphere has no missing harmonic direction.

For the curvature I obtain $[n,T]=-e n-d T$ and $K=-nd+Te-d^2-e^2$. At the equator the two contributions to $nd$ containing $b c_\theta$ have equal sign, from the differentiated product in $d$ and the angular part of $n$. Substitution gives $(3/2)\cos4\theta-\cos^2 2\theta+2\sin^2 2\theta=1/2$ as coefficient of $\epsilon^2$. To linear order in $\epsilon$ the first two terms of $d$ are $(-1/2-4s^2)c/\sqrt a$ and $Te$ contributes $-2sc/a^2$ at mixed order. These cancel in $K$ since $a=1/2$. The Taylor remainder is uniform on the angle circle. Positive curvature follows by absorbing it in the positive definite quadratic form near the equator and using compactness elsewhere. Curvature at a fixed nonzero latitude stays bounded below as $\epsilon\to0$, whereas the equatorial value tends to zero.

## Uniform frequency test

For either sign of $m$, $f_\theta\bar h=-Rw|\chi|^2$ on a single mode. Expansion of the derivative adds the potential
$$
 -\big(R'^2/4+RR''/2\big)w^2-2RR'ww'-R^2ww'' .
$$
The vorticity term cancels both terms differentiating $w$, leaving the displayed $RR''\Omega w=(3sR/8)(w^2)'$. The last coefficient in the completed square is bounded below by $m^2-25/64$, hence by $39m^2/64$. The elementary square inequality $|x-y|^2\ge |x|^2/2-|y|^2$ and $|D_0/R|\le3/8$ give $c_0=30/64$ in (6). This controls a weighted norm, which is sufficient.

For an explicit check of uniformity, the first integration by parts for $J_4$ has $|(s^3R^2)'|\le5.5s^2R$. Thus $\sqrt{J_4}\le (e^4/8)(5.5+2)\sqrt{E_m}$, where $e^4$ is the exponential. For $\alpha\ge1$, including equality at the double root, $|w|\ge(1-e^{-4})s^2$ by concavity. Integrating $(s^3)'/3$ proves the asserted $J_2$ bound without a singular divisor.

For $\alpha<1$ outside the exceptional window one can use a piecewise linear cutoff with $|s\eta'|\le2$ in the weak integration by parts. The inner contribution is bounded by $\|w\chi\|^2/(36d^2)\le 10 E_m/36$. Outside, $|(\eta s R^2)'|\le5.5 R$ and $1/d\le\sqrt{10}|m|$ yield
$$
 J_2\le 10 E_m/36+(e^4/8)(44\sqrt{10}+2)\sqrt{J_2 E_m}.
$$
Thus $\sqrt{J_2}\le1000\sqrt{E_m}$ suffices uniformly even with a simple zero of $w$ inside the cutoff or at a pole. The exception requires $|\omega-m|<1/(10|m|)$ and cannot hold for two distinct nonzero integers. The order zero never needs a bound on its additive constant.

The single exception loses only the unsuppressed radial derivative estimate. Its diagonal perturbations from $A-R,B$ vanish by angular averaging, and the diagonal $C-1/R$ term costs angular energy only. Cross terms in $A-R$ carry $s$ on the exceptional derivative. For $B$ the integration by parts in the draft has both signs correct. It uses only $h_*$ and its angular derivative against the controlled derivatives of the complementary sum. The latter has squared norm bounded by the sum of the individual bounds by Parseval, with no angular cutoff dependence. Thus a single sufficiently small $\epsilon$ works at all frequencies.

## Endpoints

Angular truncation via the smooth circle action preserves smoothness at both poles. Cutting off nonzero modes commutes with formation of $h$ and costs $O(\delta)$ in squared gradient on each width-$\delta$ collar. Fixed-frequency convergence suffices before time Plancherel on smooth compact tests. Zero extension of a smooth two-endpoint Jacobi field is continuous and piecewise smooth, approximable by time mollification with spatial derivatives on the enlarged interval. Polarization of the nonnegative index and an arbitrary smooth solenoidal endpoint trace then force the endpoint covariant derivative to vanish. In particular the endpoint argument does not need a spectral gap in the unweighted gradient norm. The final positive group curvature direction can also be checked with $Y=fX$ for the Bernoulli invariant $f$. The ambient curvature term vanishes for this collinear pair and $df\wedge dp$ is nonzero somewhere since speed varies on a regular latitude with nonzero vorticity.
