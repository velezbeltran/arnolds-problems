# [1970-6](../../../catalog/1970/1970-6.json) · The negative first order across the polygon cells

29 December 2026. **Candidate proof with integer checks.** At the equal triangular triple \(\phi=0\) of [17-deltoid](17-deltoid.md), I obtain positivity of the hexagonal angular character \(n=-1\bmod 6\) for \(\omega\ge.56\). Together with [18-deltoid](18-deltoid.md), 17's positive-order estimates and [20-hex](20-hex.md) this aims to leave only \(0<\omega<.56\). The position formulas and auxiliary costs are from [20-position](20-position.md). The shift adapts [17-seam](17-seam.md).

Take the output \(h=(i\omega+L)g\), with coefficients of \(e^{-in\theta}\) for positive flow angle. Divide the area integral by \(2\pi\), so the radial measure in each cell is \(d\mu=\mu\,dx=dx/\Omega,\ x=|H+1|\). Write
\[
 D_n(v)=R|v'|^2+n^2T|v|^2,\qquad V_n=n\Omega/(n\Omega-\omega)
\]
using the sharp frame in 17-deltoid. At resonance the output coefficient vanishes. The sixfold rotational symmetry reduces the form to characters. The one in question transforms as \(\bar Z\) under spatial rotation through \(\pi/3\), with \(Z\) complex position centered separately in each polygon. On either triangle only \(n=1\bmod3\) can occur by rotation through \(2\pi/3\), since the flow there goes counterclockwise.

## Shift of the gradient

Let \(U\) consist of the hexagon and the parts \(\Omega\le\omega\) of the triangles, with complement \(D\) the two triangular caps, empty if \(\omega\ge.75\). In \(U\) replace \(h\) by \(h-\beta\bar Z\) in the gradient only, with a common complex constant \(\beta\). The gradient of \(\bar Z\) is constant in physical coordinates and its pairing with the full periodic gradient is zero. Thus the original gradient cost equals the new one on \(U\), plus the unshifted cost on \(D\), minus
\[
 \frac{2|U|}{2\pi}|\beta|^2+
    2\operatorname{Re}\bar\beta\int_D\nabla Z\cdot\nabla h\,\frac{dA}{2\pi}. \tag{1}
\]
The area coefficient is at most \(8\pi/\sqrt3<14.52\). Write \(f_n\) for the coefficients of \(\bar Z\). On each cap the last integral before multiplication by \(2\bar\beta\) has absolute value at most \(\sum |n f_n h_n|\) at its boundary by Green's formula, since \(\partial_\nu Z\,ds\) equals a unit complex multiple of \(dZ\). The \(n=1\) term vanishes by resonance.

Use the full diagonal frame on each cap for \(n=1\) by 17-deltoid. The shift check of [18-deltoid.py](../experiments/18-deltoid.py) gives \(T>.45,\ R/B>.16\) for \(\Omega\ge.56\). Thus for every other order there \(V_n\le .6 n^2T\), using \(V_n\le1\) for negative orders and \(V_n\le4/3\) for positive orders \(n\ge4\). The remaining \(.4D_n\) gives at least \(.16|n||h_n|^2\) in trace units, by the arithmetic-geometric mean, \(\sqrt{RT}/\Omega=\sqrt{R/B}>.4\), and vanishing at the center. The integral in (1) is therefore paid with additional coefficient at most \(.064/.16\) per cap by Cauchy, since 20-position bounds \(\sum_{n\ne1}|n||f_n|^2<.064\) there. For \(H^1\) outputs take center subsequences as in 18-deltoid.

## Higher orders on the shifted region

If \(\int V_n |v|^2\,d\mu\le p\int D_n(v)\,d\mu\), \(0<p<1\), then
\[
 \int [D_n(v-\beta f_n)-V_n |v|^2]\,d\mu
       \ge-\frac p{1-p}|\beta|^2\int D_n(f_n)\,d\mu .
\]
This follows by completing the square using the comparison for the original \(v\) with its resonant zeros.

* In the hexagon all orders except \(-1\) have \(p=.85\), by 17-deltoid for \(n=5\) and \(n\ge11\), and the additional check below for \(n\le-7\).
* On the triangular exteriors \(V_1\le0\). The orders \(n\ge4\) have \(p=.85\) by 17-deltoid, and \(n\le-2\) in this character have \(p=.70\) as checked below.

Run **python3 work/1970-6/experiments/18-deltoid.py**. Its shift checks give 17 hexagon and 58 triangle boxes. Use (1) of [18-deltoid](18-deltoid.md) with the fraction there divided by \(p\). For \(n\le-7\) use \(j=7,\ C=3/2\) and fraction at most one before division. On the triangles use \(a=.185\) and \(C=c(1-x/a)_+\). For \(n=-2\) take \(c=.7,\ \omega=.56\), and for \(n\le-5\) use \(j=5,\ c=1.9\) and fraction at most one. The code checks \(\Omega<.56\) on \(x\le a\), so there is no flux penalty at the restricted upper endpoint. For \(x\ge a\) it verifies the two cap bounds above and \(4T>10/7\).

By 20-position the total coefficient to cover, including (1) and the cap charges, is below
\[
 14.52+2\cdot.064/.16+\tfrac{17}3(.194+2\cdot.008)+\tfrac73(2\cdot.135)<17.15 .
\]

## One scalar with a prescribed interior value

On the hexagon set \(v=h_{-1},\ f=f_{-1},\ w=v-\beta f\) and \(V=\Omega/(\Omega+.56)\). The remaining term is bounded below by
\[
 \int_0^4\mu \left(R|w'|^2+T|w|^2-V|w+\beta f|^2\right)\,dx .
\]
By 20-position \(f=2\sqrt3/\cosh\tau\), with
\[
 m_0=(3-r)(r+1)^3/(16r),\quad
 \tau=\pi\,K(1-m_0)/(2K(m_0)),\quad r=\sqrt{1+2x}.
\]
Take real piecewise linear \(c,d\) continuous except for a jump at \(x_*=3/2\), and use the flux
\[
 \mu x(-c|w|^2+2d\operatorname{Re}(\bar w\beta)).
\]
Subtract its derivative, minimize the radial square and then the scalar square. Put \(g_0=x^2/R,\ Y=1-x\Omega_x/\Omega\), and define
\[
 A=T-V+cY+xc'-g_0 c^2,\qquad
 H_0=Vf+dY+xd'-g_0 cd .
\]
When \(A>0\) the price of minimization is at most
\[
 |\beta|^2\int_0^4\mu (V f^2+g_0 d^2+H_0^2/A)\,dx . \tag{2}
\]
Indeed the radial minimum subtracts \(\mu g_0|-cw+d\beta|^2\) and the remaining cross coefficient is \(-2\mu H_0\). The flux vanishes at the outer ends as in 18-deltoid, since \(d=0\) near both. Let \(\Delta c=c(x_*^-)-c(x_*^+)\), and similarly for \(d\). The check gives \(\Delta c>0,\ f(x_*)+\Delta d/\Delta c<0\). Choose
\[
 \beta=v(x_*)/(f(x_*)+\Delta d/\Delta c).
\]
Then \(w(x_*)=\beta\Delta d/\Delta c\), and the internal flux contributes \(\mu(x_*)x_*(\Delta d)^2|\beta|^2/\Delta c\). The coefficient of this gain minus (2) exceeds \(18.5\), as checked below. This pays all preceding costs. If \(\beta=0\), strict positivity for a nonzero coefficient follows from \(A>0\) or the positive residual margins on the other orders.

## Construction and verification of the flux

Run **python3 work/1970-6/experiments/18-shift.py**. It uses [18-deltoid.py](../experiments/18-deltoid.py) for the same exact AGM and integer interval routines. It takes \(c=1/5,d=0\) on \(1\le r\le1+10^{-6}\), and \(c=.36,d=0\) on \(3-1/2000\le r\le3\). There it uses \(0\le f\le4\), checks \(BA>0\), and bounds the integral (2) using that product to avoid division by zero at the center. For the first interval of length \(b\) in \(x\), the mass is at most \(8\sqrt b\), since \(1-m_d=(r+3)^3(r-1)/(16r^3)\ge x\) there for 17's parameter \(m_d\), and \(\Omega\ge\sqrt{x}/4\) by the geometric lower bound for the AGM. At the other end use length divided by the lower speed.

From these two intervals toward \(r=2\), the routine visit chooses the new \(c,d\) by rounding midpoints of intervals suggested by an Euler step for \(A\) small positive and \(H_0=0\). These are choices only. On each proposed interval use the hull of the two endpoint values and the exact constant slopes in \(x\) with outward rounding. Verify \(A>0\), bound (2) by the upper sum, and bisect if necessary. The additional tests on \(A,H_0\) only improve efficiency. The two runs accepted 3759 and 1719 intervals respectively. The final integer lower bound on the net coefficient in units \(10^{-36}\) is \(18529034521847721473340175248756035986\).

For \(\tau\), the code uses the AGM quotient directly, with \(1-m_0=(r-1)^3(r+3)/(16r)\). The enclosure of \(\pi\) follows by 30 terms of the alternating arctangent series in \(16\arctan(1/5)-4\arctan(1/239)\). For \(\cosh\tau\) the series through degree 36 suffices since \(\tau\le10\) is checked and the remaining sum is less than the last retained term by the successive ratios. The checks use assertions, so run without the Python optimization flag. The numerical exploration that suggested the fluxes is not used for acceptance. Outstanding reviews include the signs in (1), the two trace payments, the orientation of the jump, and the auxiliary estimates from the other notes.

## Extension to \(.49\le\omega\le.56\)

Use the same shift with the following sharper budget. The second run of 18-shift.py replaces .56 by .49 in \(V\), with everything else unchanged, and gives 4652 and 1758 intervals, net lower bound \(17066103816162910478947859555820104871\) in the same integer units, thus above \(17\).

The 106 additional boxes in 18-deltoid.py verify on the triangles that the interface \(\Omega=\omega\) has \(.1125<x_*<.19\) (here \(x_*\) denotes the interface in the triangles only). Indeed \(\Omega<.49\) at \(x\le.1125\) and \(\Omega>.56\) at \(x\ge.19\). At \(x\ge.1125\) they check \(R/B>.31^2,\ T>.30,\ 4\cdot.545 T>2\Omega/(2\Omega+.49)\). Thus the cap comparison for every order except \(n=1\) leaves a fraction \(.455\) of the diagonal energy, giving trace coefficient \(.31\cdot.455 |n|\). The exterior negative-mode estimate with \(p=.70\) uses the same \(n=-2\) flux as before with \(\omega=.49\), and \(c=1.9,\ a=.11\) for \(n\le-5\). For \(n=-2\) the flux can now be nonzero at the upper endpoint. This costs at most
\[
 .70\,x_* C(x_*)/\omega\ \le\ .70^2\cdot.185/(4\cdot.49)
\]
times the squared unshifted trace by the boundary term in 18-deltoid. Indeed the scalar comparison is applied to \(v\) before completing the shifted square. Hence per unit of \(|n|\) the remaining trace credit is at least \(b=.31\cdot.455-.70^2\cdot.185/(8\cdot.49)\). By 20-position the trace cost numerator is now at most .134 per cap. The area charge is also smaller, since each omitted cap has radial mass at least \((.5-.19)/.75\). Consequently the total required is less than
\[
 14.52-4\cdot.31/.75+2\cdot.134/b+
  \tfrac{17}3(.194+2\cdot.008)+\tfrac73(2\cdot.135)<16.96 .
\]
This proves the shifted character estimate down to .49, using 17's extension of the positive-order estimates to this range. The unrelated positive first order on the hexagon requires its own check.

## Correction concerning positive triangular orders at least four

Reviewer 17 points out that the \(.85\) comparison for these orders applies to the full triangle. The upper endpoint flux on the truncated exterior need not have the right sign. Replace the preceding treatment of these orders by the following. Apply the comparison to the original \(v\) on the full triangle and Young's inequality for the shifted gradient only on the exterior. This keeps exactly the previous \((17/3)\int D_n(f_n)\) charge there and leaves \(.15D_n(v)\) in the cap. Thus for these orders alone use a trace coefficient of \(.15\cdot .31\) throughout the ranges with caps. This suffices because \(\tau>.945\) from 20-position gives
\[
 \sum_{n=4,7,10,\ldots}n|f_n|^2
 \le \sum_{n=4,7,10,\ldots}12 e^{-1.89n}/n
 \le 3 e^{-7.56}/(1-e^{-5.67}) < .0017 .
\]
The last bound follows from the first twenty positive terms of the two exponential series in the denominators after inversion. Even charging the entire cost for these orders again adds at most \(2\cdot.0017/(.15\cdot.31)<.074\) to either budget. The two bounds \(17.15+.074<18.5\) and \(16.96+.074<17.066\) remain strict. This correction uses no restricted positive-order estimate other than the \(n=1\) interior estimate.
