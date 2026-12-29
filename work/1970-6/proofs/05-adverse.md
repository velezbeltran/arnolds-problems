# [1970-6](../../../catalog/1970/1970-6.json) · Audit of collars and adverse modes

29 December 2026 UTC. **Pass as conditional estimates.** I reviewed
[16-collars](../attempts/16-collars.md) at SHA-256 prefix
62472330cebe18ca and [16-adverse](../attempts/16-adverse.md)
at 8f3ccbf5dbdfd9b4. The conclusions require the tied-leader
ellipse, the no-regular-period-maximum reduction or its separate
test, and the stated trace zeros. They do not give a negative
test by themselves. I did not reprove the alternatives in
16-kink or the later operator argument.

## Getting into the collars

I rederived the physical period from
$H+h=2\cos s(\cos t+h\cos s-k\sin s)$.
In the seam chart $-\pi/2<s<\pi/2$, the factor in $\dot z^2$
is $3/16$. Two traversals give $8/\sqrt3$ times the quartic
integral. The stationary equation at $t=\pi$ has its three
simple roots because of the endpoint signs, the intermediate
changes, and the degree bound counting multiplicity. Even with
$h=.75$ and the largest admissible $k$, the sign test at
$-\arctan(.62)$ has margin above .0032. The case $k=0$ uses
the negative derivative at zero. At $t=0$ the derivative of
$H$ in $s$ divided by two is
$-\sin s(1+2h\cos s)-k\cos2s$. On the positive half it is
negative away from zero, by splitting at $\pi/4$. On the
negative half it is positive up to $-\pi/4$, then strictly
decreasing. Its zero has $\cos s\ge1/\sqrt2$, giving a
nondegenerate upper center with limiting period below 96,
including the endpoint $k=0$. This independently checks
the center used from 16-domain.

At the secondary saddle I obtained the stated formulas for $k,u_*$
and $f'=-D/(4\cos s)$. The mesh estimate for $D$ in the note has
minimum lower bound above 1.3498. For the other centers
$\cos s\in(.30,1/\sqrt2]$ gives $f'>.06$ and physical frequency
squared above .0135. The saddle levels are distinct and the double
turning point at $u_*$ is internal. The quartic gives two outer
turning points on either side of zero and four distinct ones on
the disk side of the secondary graph. On the annulus side the
secondary pair is nonreal. The topology agrees with cutting the
two-sheeted curve at these turns. In particular there are two
principal ends and three secondary ends. Equal values of the two
lower minima at $k=0$ do not identify their two disks.

I checked both substitutions in (2). On the disk side the
elliptic parameter is
$(A-\epsilon)(B-\epsilon)/((A+\epsilon)(B+\epsilon))$, so the
factor 16 is unchanged. The coefficient $H_{2j}-H_j$ with
factor two gives the logarithmic companion of the ordinary
series. The integral at the split point has leading term
$2\operatorname{arsinh}(r^{-1/4})$ with error $O(\sqrt r)$,
fixing the constant $\log4$. Absolute convergence of the
differentiated series away from zero justifies taking the
log derivative. For $r<.02$ and $G>\log(4/\sqrt{.02})$,
$\sum_{j\ge1}r^j(jG+1/2)/4<.4rG$.

For the principal scaling I recover
$d/u^2=(1-h^2-k^2)/(1-k^2)^2$ at zero, and the stated limit
of $r/x^2$. Dividing the outer root equation by $y$ is safe
as the unperturbed moduli exceed 1.36. The derivative budgets
give relative changes in $\sqrt{\rho}$ and $r/x^2$ bounded
in log by $3x$ and $50x$. The remaining elliptic errors are
$O(x^2\log(18/x))$ within (3).

For the secondary scaling the center of the disappearing pair
is recovered from $F_y(0)$ equal to
$4u\delta(2A_*t_*+A_*^2(ut_*+k))$. Direct use of the
stationary identities gives $a_0>.440$, $b_0<3.619$.
The derivative bound follows as in the note since at
$|y|=.429$ the displayed estimate for $|F_u|$ gives less
than 24.74 against $190y^2>34.9$, and the ratio decreases.
A displacement .0001 stays inside the root boxes. The
upper bound for $|M|/x$ from the individual constants
is below 3.07. The $d>0$ estimate uses
$x(3700+400G)<.00801$ at $10^{-6}$ and below by monotonicity.
For $d<0$ the estimates give $rG<.03238$ and
$\sqrt x(105\sqrt x+.58)(1/.428+1/1.12)<2.3\sqrt x$
for the log variation of $\rho$ against $\log x$.
The ranges in (1) follow including the separate small derivative
on the disk side.

At $x=10^{-6}$ the respective upper bounds for periods are
81.86 and 84.18. A larger period outside these collars would
give an interior local maximum, since the remaining endpoints
are center limits below 96 or the collar boundaries. Thus (4)
holds under the stated alternative even when $P=96$.

## Normal variation on the five ends

For $P\ge2\pi/.045$ I obtain $x<7.59\,10^{-12}$ at a principal
end and $x<2.16\,10^{-12}$ elsewhere. The angular localization
argument uses the signed derivative $f$ only after reducing to
$t$ near $\pi$. With $|f''|\le5$ the guaranteed drop at
distance .05 is
$.325(.05)^2-5(.05)^3/3>.00060$. This excludes both
alternative minimum neighborhoods; the angular bounds .002
and .0029 give physical distance below .0053.

The difference of the Hessian entries in two perpendicular
unit directions is bounded by the sum of wave amplitudes,
below three. In the balls, using $v\ge c r$ with $c=.46$
or $.15$, the radial trapezoid inequality gives
$x/v^2\le1/(2c)+.007/(4c^2)$. Differentiating twice
along $X$ gives the middle term $-2\det(\nabla^2 H)v^2$
since the square of a traceless matrix is minus its determinant
times the identity. The variation .021 of the Hessian and
$v<.012$ leave the claimed convexity bounds. The perturbed
level on the boundary can have zeros only in the four
disjoint monotone arcs where the quadratic form has modulus
below .009; the derivative margin excludes two zeros in any
one. The comparison with a hyperbolic cosine also applies if
minimum speed is at an endpoint, by using the inward derivative
on the available half. With $\int_{\mathbb R}\operatorname{sech}
(\lambda t)dt=\pi/\lambda$, the exterior terms from (4) are
below .018 and .029 for principal and secondary respectively.
They fit (5).

For the extension in 16-adverse the principal energy ceiling
at .065 is $4.873\,10^{-8}$. The disk coefficient is bounded by
$4(1+.0086)/\sqrt{3(1.298)}<2.045$, with squared constant
$89^2<8000$. For the annulus, (4) first gives
$x<5.30\,10^{-8}$. The enhanced constant using $A_*\le1.177$
is below 36.47 at $D=1.30$ before the factor $e^{.01}$.
Over $1.30\le D\le1.7$ the log derivative of this upper
prefactor is at most 3.23 while the exponential costs more
than 8.02. For $D\ge1.7$ the coarser expression also
decreases. At $D=1.7$ it gives $5.71\,10^{-10}$ before the
factor $e^{.01}$.

Both exponents $\sqrt{3D}/8$ exceed $1/4.06$ so the comparison
extends to all larger periods. Differentiating the logarithmic
estimate via (2) gives $b\ge .98\cdot8/\sqrt{3D}>2.2$.
The sharper energy limits at .065 are $1.783\,10^{-9}$ and
$2.659\,10^{-17}$ on the annulus and disks respectively.
The disk argument from (5) only needs the small energy along
that end, and so remains valid. For the annulus I checked the
radius .007 localization with .0004 in place of .0002.
The angular drop at .0025 exceeds $2\,10^{-6}$, and the
minimum neighborhood cost is below .000152. The sign
$H-H_{\rm saddle}>0$ is essential here. It gives
$x/v^2\le .75((1+.0105/.15)/1.27)^2+.0035/.15^2<.688$.
The integral bound is below 13.73 with the relaxed
$x<1.8\,10^{-9}$.

For the principal chart I used the explicit formulas from
18-passage rather than its previous smaller product bound.
Set $a=U/A$, $c=k\sqrt{1-a^2}-ha+\kappa V'$.
Then $|a|<.116$ and either $|U|$ or $|V'|$ is below .00027,
giving $|c|<.538$. Using $|c_U|<.44$ and $|c_{V'}|<.867$
gives both $F$ derivative bounds and
$|\partial_U Z|,|\partial_{V'} Z|<1.3$ in physical coordinates.
The physical gradients of the coordinate functions have norms
at most $A/2$ and
$\sqrt{((.895+.32\cdot.116)/2)^2+3/4}/.819$, both below 1.3.
The cutoff thus has room for a smooth flattening at either
end of its interval of width .05.

In particular $b\rho_0=1-\operatorname{div}((H+h)N_0)$
has the sign indicated on both sides since $dP/dH=-b/(H+h)$.
Differentiation in the chart with density proportional to $F$
gives the positive $4U^2V'^2/S^2$ and the derivative of
$\log F$ with a minus sign. The inequalities
$(|U|+|V'|)/S\le 1/q_0$ and
$(|U|+|V'|)/S\le\sqrt2/\sqrt S$
give the norm bound and $|N_0|<13$ in transition.
The localization with $.025$ works with $|\cos s|$ before
choosing the seam translate. The cutoff error is bounded by
$2120x$ and the unadapted part contributes at most $4800x$.
Integrating the negative part, even with the larger bound
$q_0=.00027$ and $x=4.9\,10^{-8}$ at the endpoint, gives
less than .00855. There are at most two active quadrants per
saddle, and the sign of $U$ fixes the branch of the local
hyperbola, so each is traversed at most once in one period.
Since the signed integral is one, $R=1.02$ follows.

## Trace and loss estimates

For any such $N$ with $NH=1$, the divergence term from
differentiating $1/P_H$ in $N/P_H$ is precisely the derivative
of $\log|1/P_H|$ with respect to $P$. It cancels the corresponding
term in the area density. The remaining terms give
$Xq=1/P-\rho$ and thus $\int\rho\,dt_{\rm fl}=1$. The phase
depending on $P$ can be chosen on each interval by integrating
a scalar function to set the mean of $q$ to zero. The sawtooth
kernel has zero integral, so dropping the constant contribution
to its convolution is valid.

For a nonzero Fourier mode the coordinate differentiation,
circle integration by parts and Cauchy bound hold first for
smooth functions then for $H^1$ on compact regular bands.
The trace as a function of $P$ there belongs to one-dimensional
$H^1$, so value zero really gives the needed interval Cauchy
inequality. Taking increasing intervals uses nonnegative
integrands. After exchanging integrations the two squared
costs at parameter $s>P_n$ have relative factors at most
$$
 \frac{P_n x(s)(s+B)}{a b(s)s},\qquad
 \frac{P_n(s+B)L_n}{s^2},
$$
relative respectively to the energy density and to
$b r_n |Y|^2d\mu$. This proves (6) also for adapted $N$.
The mass bound follows from $\int x\,dP\le B x_n$.
The $R/2$ and $PR/4$ kernel bounds in 16-adverse give
$b r_n<41$ even taking $R=180$ and $B=4.90$ together.
For the high Fourier part the squared wavelength estimate
uses the next shell strictly beyond the floor. Thus the
term $\sqrt{164/3}/16$ in $e$ follows after factoring out
$\sqrt{x_n}$. The low part of the energy estimate is for
$Y$ minus its mean. The alternative bounded estimate uses
the original $Y$ and does not incur a second supremum cost.

On an adverse mode the additional squared multiplier on $A$
is $n\Omega(\omega-n\Omega)$, nonnegative and at most
$\omega^2/4$. This is consistent with dropping only positive
spectral ratios after expansion of the square in the upper
bound. The $L^2$ trial with $L^2$ orbit derivative suffices
by the tail estimate and the Hilbert space triangle inequality.
The log weight is valid also on the secondary tails because
$|H+h|>x$ there.

## Independent table check

I evaluated the displayed expressions using decimal arithmetic
at 50 digits, plugging $2(3.14159)/\omega$ in the exponent
and inverse factors, $2(3.14160)/\omega$ in increasing factors
including logarithms, and the prescribed safety factors on
all columns. The highest powers left after removing the
exponential are at most cubic in $n$ and the ratio of the
successive $n^3$ majorants is at most $8e^{-P_1/4.90}$.
This suffices at both frequency cutoffs. The following
entries are rounded upwards for comparison.

| Frequency | Collars energy | Bounded | Measure | Log square |
|---|---:|---:|---:|---:|
| .033 | 2.993e−10 | 2.341e−12 | 2.388e−15 | 3.575e−12 |
| .035 | 3.520e−9 | 2.857e−11 | 2.173e−14 | 2.898e−11 |
| .040 | 5.665e−7 | 5.049e−9 | 2.138e−12 | 2.187e−9 |
| .045 | 2.927e−5 | 2.849e−7 | 7.907e−11 | 6.369e−8 |

| Frequency | Adapted A | B' | C' | Measure | Log square |
|---|---:|---:|---:|---:|---:|
| .033 | 3.595e−13 | 5.079e−14 | 7.286e−16 | 2.083e−15 | 3.070e−12 |
| .040 | 2.867e−10 | 3.784e−11 | 7.289e−13 | 1.553e−12 | 1.551e−9 |
| .045 | 9.765e−9 | 1.191e−9 | 2.941e−11 | 4.888e−11 | 3.849e−8 |
| .050 | 1.698e−7 | 1.862e−8 | 6.071e−10 | 7.647e−10 | 4.867e−7 |
| .055 | 1.818e−6 | 1.752e−7 | 7.667e−9 | 7.206e−9 | 3.783e−6 |
| .060 | 1.352e−5 | 1.128e−6 | 6.632e−8 | 4.647e−8 | 2.047e−5 |
| .065 | 7.569e−5 | 5.424e−6 | 4.248e−7 | 2.240e−7 | 8.397e−5 |

For the tight final log entry I used the sharper
exponential constants and scales in the second note, including
4.06 for the secondary annulus. The area in the coarea bounds
can still be replaced by the stated lower bound 45.
