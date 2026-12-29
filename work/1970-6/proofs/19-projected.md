# 1970-6 · Shifted projection audit

29 December 2026. Scope: [18-projected](../attempts/18-projected.md) SHA-256 6f8a4490, with the needed formulas of [17-reduced](../attempts/17-reduced.md) c2159dba and [20-position](../attempts/20-position.md) b34f26c6. I used the pointwise diagonal and cell conventions in 17-deltoid 66d2b704, the jump and endpoint convention in 18-shift c41cca75 and the flux comparison in 18-deltoid 31944702. I do not reprove 17-deltoid's full mixed-term bound here.

## Angular and metric checks

The cell angle convention is increasing along \(J\nabla H\) and Fourier order \(n\) multiplies \(e^{-in\theta}\). Thus \(h_n=i(\omega-n\Omega)g_n\), and the multiplier to subtract is \(n\Omega/(n\Omega-\omega)\). The hexagonal flow goes clockwise around its maximum, so a physical positive sixth-turn changes the angle by \(-\pi/3\). On the triangle around a minimum a positive third-turn changes it by \(+2\pi/3\). These fractions follow by equivariance and orientation on a simple orbit. Hence the character of \(\bar Z\) has hexagonal \(n=-1\bmod6\), triangular \(n=1\bmod3\). Inversion exchanges triangles and negates the affine profile but not its gradient as a function of physical position. A single complex \(\beta\) is valid. The full shift on the primitive phase torus costs \(2(2\pi)^2/((\sqrt3/2)2\pi)=8\pi/\sqrt3\) from the zero mean of the periodic gradient. No cap trace charge is needed. This calculation assumes the specified symmetry and primitive lattice, not a general cover with arbitrary boundary phases.

For the position coefficients I obtain residues \(1/X=i\) at \(X=-i\) of \(2X_\theta/(1+X^2)\), and the opposite at \(+i\). The translated contour reverses the derivative, giving \(1+e^{-2n\tau}\). Dividing by \(-in\), and projecting \((2/3)\sum e_j u_j\), doubles exactly the selected phase coefficients. The sine sum on the hexagon cancels even orders and doubles the first sine on odd orders. At real part \(2\pi/3\) on the shifted contour, neither of the two other phase shifts has \(X=-i\), so the pole in \(H+iQ\) survives and identifies the nearest height in the deltoid parameter. Thus for \(\bar Z\) one gets \(f_{-1}=2\sqrt3\operatorname{sech}\tau\) at the hexagonal maximum of \(u_1\), and \(f_1=\sqrt3\operatorname{sech}\tau\) on the positive triangle, with the stated inversion sign. The angle origins are reflection axes at all radii, so taking the radial derivative introduces no phase derivative.

For \(M-tD\), the determinant bound uses \(u+dM_{22}\le1+d\). The inverse off-diagonal is odd by reflection with \(x\) fixed, including reversal of the radial orientation on the triangle. Its first averaged numerator satisfies
\[
 d\langle M_{22}-t\rangle\le d(1-t)+\delta(1-P)
 \le d(1-t)+(1-d)(1-P)=L-C.
\]
The other numerator averages to \(L-G\) since \(\langle\operatorname{sn}^2\rangle=(1-E/K)/m=1-P\). Both denominators are positive on the open cells by \(0<t<1,\ M\ge D>0\). The average inverse controls the projection of an arbitrary complex vector by Cauchy, as its angular exponential has modulus one. Adding \(tD\) restores (1) on that order, with no additional gain asserted on any other order. Replacing (1) by the unenhanced bound where the program does not certify its denominators is valid only where no coefficient derivative is used, as in the hexagonal test.

As an independent sign diagnostic I also integrated \(\dot Z=J\nabla H\) with classical RK4 in 8192 uniform steps per orbit at \(r=2.75,2,1.15,.92,.5,.2\). Initialize with \(u_1=2\arctan C,\ u_2=u_3=(\sum u_i-u_1)/2\) as in 20-position. Direct Fourier sums of \(\bar Z\) for \(-15\le n\le15\) differed from the signed predictions by less than \(2.5\cdot10^{-12}\). This is a diagnostic only.

## Scalar and guard checks

For the nonselected orders, completing the square with \(tD(v-\beta f)-p D(v)\) leaves \(-tp D(\beta f)/(t-p)\); this uses \(p<t\) and the unshifted resonant zeros on the **whole** cell. In the first band 17-march gives .575 and .300 for the 5 and 4 orders. The higher positive triangle orders use .29 up to .34: the finite upper limit on \(\xi\) for order 7 also suffices for larger orders because the lower limit is zero and increasing \(n\) only reduces \(\xi\) at a fixed frequency, or equivalently replaces the frequency by \(7\omega/n\). The angle penalty increases. For the other bands use .65/.38 and .70/.42 as stated. The positive scalar comparison is needed only where the potential is positive. At an interior resonance the output vanishes and Cauchy gives \(o(|x-x_*|)\) for its squared modulus, covering the simple flux pole. At the center one can use a zero-trace subsequence by finite angular energy. The negative second-order jump increasing \(C\) to zero contributes the left-minus-right trace of \(-x C\), which is nonnegative.

For the hexagon the common \(\beta\) is chosen by the unshifted interior value. The flux jump is
\(\mu x(-\Delta c|w|^2+2\Delta d\operatorname{Re}(\bar w\beta))\), attaining the positive gain at \(w=\beta\Delta d/\Delta c\). Division in the gain check enforces \(\Delta c>0\); the separate assertion excludes zero in \(f+\Delta d/\Delta c\). Subtraction of the flux derivative leaves \(H_0=Vf+dY+xd'-g_0 cd\) with the stated minus sign. At the saddle and center the auxiliary \(d\) is zero, and the same vanishing subsequences as in 18-deltoid apply to the shifted profile.

For the triangle \(F=K_0+R_* U/(1-\omega/\Omega)\) gives
\[
 F^2/R_*+F'-UF
 =K_0^2/R_*+K_0'-UK_0+
 \big((R_*U)'+2K_0 U\big)/(1-\omega/\Omega) .
\]
This confirms the cancellation of the double pole and the sign of \(Q\). As \(x\) increases toward the center, \(r^2 f'/f=-A_0\tanh\tau\), with \(A_0=-\dot\tau\) and \(\dot L_1=-\dot A_0\tanh\tau+A_0^2\operatorname{sech}^2\tau\). In particular \(\mu R_* f'=O(r)\), so the linear boundary term vanishes on the center subsequence as well as at resonance. The script uses the largest positive divisor \(1-\omega/\Omega\) on each box meeting the adverse cap only after proving \(Q\le0\), yielding a lower bound for \(D\). It uses zero as an alternative upper cost on boxes straddling the cap edge. At the center the \(12r^2\) upper estimate for \(|f|^2\) suffices.

One guard worth making explicit in 18-tricap ab6a6d32: zero upper cost from a point evaluation does not in general certify that the point lies outside the cap, since clipping may give the same output. Directly taking the **upper** AGM endpoint for \(r=.983\) in the speed formula gave
\[
 \Omega(.983)\le329570804573053809717413086087112148/10^{36}<.33 .
\]
Thus monotonicity proves the omitted region harmless independently of that assertion. Likewise 18-shift's assertions use coarser margins than the printed gains; the actual output integers do prove the listed sharper gains.

## Reproduction and verdict

I ran the Python checks without optimization and the C++20 position check at \(-O3\) with undefined-behavior sanitization and no recovery. The inherited integer arithmetic was 16-diagonal 907952df, 17-positive 84072da8 and 20-grid.h f916d662. I checked in particular the nonnegative-denominator assertions, clipping signs, geometric-tail direction and the constrained-vertex rounding allowance. For 17-march the negative slope-cost case must use the lower endpoint of \(Bz^2x\), as implemented. The positive step case uses the upper endpoint. The actual comparison is at both ends of the proposed coefficient segment, with concavity giving its interior.

| Check | SHA-256 prefix | Reproduced output |
|---|---|---|
| 17-reduced | 7e29de55 | 804 triangle and 1940 hexagon |
| 17-march | dc92fafd | 9355 hexagon and 13637 triangle, both frequency rows passed |
| 18-deltoid | 59998641 | projected 27 hexagon and 101 triangle |
| 18-negative2 | d98f2a00 | 8124 and 30503 |
| 18-triangle | f954da9b | 667 |
| 18-shift | a3b202c4 | same three full gain integers as 18-projected |
| 18-tricap | ab6a6d32 | 49663, 18758, 2374 with upper costs below .155308, .068749, and zero respectively |
| 20-hex-cost | a9cbc20a | millionth floors 157317, 34568, 7343, 134585 |

In the position check the density comes from \(n^2 |f_n|^2=4c y/(1+y)^2\), \(c=12,3\), with the radial contribution multiplying the squared logarithmic derivative divided by \(n^2\). The tails are dominated by the first omitted geometric progression with spacing 6 or 3. Adding the endpoint omissions via the full affine energy gives the stated .194, .008 and .135 bounds. The three final charges are less than 15.654235, 15.633043, 15.615377, strictly below 15.72, 15.73, 16.28. For zero shift any nonzero profile has a strictly positive comparison on a supported order. This includes the adverse triangle cap, where either the positive residual or the complementary nonpositive potential region has strict cost on nonzero profiles.

**Verdict: pass for the specified character and frequency window.** The audit does not establish positivity for other characters or supply missing frequency ranges. It relies on the diagonal frame lemma and harmonic index setup as indicated above.
