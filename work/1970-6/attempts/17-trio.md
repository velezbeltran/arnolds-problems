# [1970-6](../../../catalog/1970/1970-6.json) · Three coupled orders in the principal hexagonal character

29 December 2026. **Candidate computer-assisted comparison.** For the symmetric triple of [17-deltoid](17-deltoid.md), on the whole hexagonal cell, in the residue class \(n\equiv1\bmod6\), the index at \(.32\le\omega\le.49\) is nonnegative. The subtracted multipliers are \(n\Omega/(n\Omega-\omega)\), with angular convention \(e^{-in\theta}\). Assume smoothness and the zero trace of the corresponding coefficient at every resonance, as holds for outputs \((i\omega+L)f\). Below the action measure is divided by \(2\pi\), leaving angular averages. The comparison needs no credit from another cell. Other characters and frequencies require separate arguments.

## Two ends

Use
\[
 x=\log\frac{3-r}{r-1},\quad y=r-1=\frac{2}{1+e^x},\quad z=3-r,\quad
 \ell=|H_x|=rzy/2,\quad M=\ell/\Omega .
\]
Thus \(x\) increases from the center towards the saddle boundary. The mass is \(M\,dx\). For this note \(z,M\) have new meanings. We retain \(B,R,T\) of [17-deltoid](17-deltoid.md) equation (1), and write \(E_0=H+1=(r^2-1)/2\).

* For \(x\le -6\), \(r\ge2.995\), \(B\le.045\), \(\Omega>1.49\) from the AGM lower bound by the complementary modulus. In the simplified formula \(B/R=1+(r/3)[2+r(1+r)\partial_H\log(1/\Omega)]^2\), the expression in brackets is
\[
 (r-3)/(2r)-(3-r)^2(1+r)^2 p_0/(4r(r+3)E_0),
\]
with \(0\le p_0\le1\) the logarithmic AGM derivative in [17-deltoid](17-deltoid.md). Its absolute value is below .001. The subtracted multiplier is at most 1.5, so
\(R(n^2 T-1.5)/\Omega^2\ge.95^2 n^2\).
Applying \(a|v_H|^2+b|v|^2\ge\sqrt{ab}\,|(|v|^2)_H|\) gives a trace credit of \(.95|n|\) on each order at \(-6\).

* For \(x\ge5.5\), we allow trace costs at \(5.5\) of .08 on \(n=-5\) and .21 on \(n=7\), with no costs on other orders. Here is an exact check. Use the notation of the final section of [17-deltoid](17-deltoid.md) **only for the remainder of this subsection**, so that \(x\) there means \(E_0\), and \(u=1.5/\Omega,\ z=1/u,\ w=Wz,\ L_0=H_0 z/B\). At the interface \(10.21<u<10.22,\ E_0/\Omega<.05565,\ .146<\Omega,\ r<1.00815\) (checked in the program below). Order one has favorable sign on this end. For positive \(n\ge7\) use the adverse side only and set \(t=\omega/(n\Omega-\omega)\), \(b_0=1\). For negative \(n\le-5\) replace the subtracted multiplier by 1 and set \(t=0\). Use the flux \(d_0=E_0(-C_0+t)\) with \(1000 C_0=P+Q_0(u-10.24)\).

| \(n\) | \(P\) | \(Q_0\) |
|---|---:|---:|
| \( -5\) | 1300 | 50 |
| \( \le -11\) | 0 | 250 |
| \( 7\) | 4200 | 1030 |
| \( \ge 13\) | 0 | 950 |

The interface term is \(d_0/\Omega\) times the squared modulus, giving the claimed costs (for \(n=7\) use \(t>.45\)). The far end vanishes since \(E_0 u^2\to0\) at the saddle by logarithmic period growth, or at the pole by the zero trace. Multiplying (3) of that note by \(z\) gives \(D+G\xi+J\xi^2\), where
\[
\begin{split}
 C&=z C_0,\quad \xi=zt,\quad
 D=n^2(3z/2)^2 z/B-z+(1-w)C-wQ_0/1000-L_0 C^2,\\
 G&=2(w-1+L_0 C),\qquad J=W-L_0.
\end{split}
\]
For positive orders impose \(0\le\xi\le49z/(150nz-49)\) if the denominator is positive and impose only \(\xi\ge0\) otherwise. Higher orders in each unbounded row increase \(D\) and shrink the allowed interval. The exact [17-collar.py](../experiments/17-collar.py) uses the interval routines and clamped quadratic vertex rounding of [17-deltoid](17-deltoid.md), with the upper endpoint enlarged by taking the smallest denominator. It checked 66 boxes in \(1\le r\le1.00815\).

## Coupled projection

On \([-6,5.5]\) reserve \(c=1/121\) times the angular square \(|h_\theta|^2\) per unit area. This pays for all omitted orders \(n\le-11,\ n\ge13\), since \(\Omega\ge .146>13\cdot.49/(169-121)\). The remaining orders are
\(n=(-5,1,7)\). Write \(N=\operatorname{diag}(n)\) and \(v\) for the column of the three coefficients.

Use the hexagonal position \(Z\) and angular origin of [20-position](20-position.md), also valid in (1) by symmetry. In \((h_x,h_\theta)\) the gradient matrix including mass is
\[
 G=\frac1M\begin{pmatrix}|Z_\theta|^2&-\operatorname{Re}(\overline Z_x Z_\theta)\\
 -\operatorname{Re}(\overline Z_x Z_\theta)&|Z_x|^2\end{pmatrix}
 =\begin{pmatrix}A&B_*\\B_*&D\end{pmatrix},\qquad \det G=1 .
\]
Here the barred derivatives denote conjugates of derivatives. Remove \(cM\) from \(D\) and use derivatives \((h_x,i h_\theta)\). The inverse residual matrix is
\[
 F=\frac1{1-cMA}\begin{pmatrix}D-cM&i B_*\\ -i B_*&A\end{pmatrix}.
\]
Positivity of its denominator is checked below. Let \(\mathcal M\) denote the \(6\times6\) matrix obtained by taking each block's angular moments \(\langle F_{ab}\exp(i(n_j-n_k)\theta)\rangle_{j,k}\). It is real symmetric. Traversing in the decreasing direction uses \(h_{-x}\) instead of \(h_x\), reversing the signs in the off-diagonal blocks. We use a prime for the derivative along the traversal.

For any real symmetric \(3\times3\) matrix function \(S\) and any real matrix \(U\) of the same size, let \(Q=\binom{S}{U}\). The angular gradient integral after reservation is bounded below by
\[
 2\operatorname{Re}(v'^* S v)+v^*(NU+U^T N-Q^T\mathcal M Q)v.
\]
This follows by completing the square using the three Fourier columns of coefficients \(Qv\) as dual variables. Consequently a sufficient comparison is
\[
 S'\preceq NU+U^TN-Q^T\mathcal M Q-V,\qquad
 V_{jj}=\frac{\ell}{\Omega-\omega/n_j}-c n_j^2 M,\qquad V_{jk}=0\ (j\ne k).
 \tag{4}
\]
Indeed the integral then contributes the terminal value of \(v^*S v\) minus its initial value. Start on the left with diagonal \(.95 |n_j|\) rounded down, on the right with \((-.08,0,-.21)\) rounded down.

## Resonance strip

Enclose the unique \(x_R\) with \(\Omega(x_R)=\omega\) in a band \([a,b]\) and write \(\omega_l\le\Omega(b),\ \omega_r\ge\Omega(a)\) for its outward bounds. Stop both traversals at the edges of \([a-d,b+d]\), \(d=4/65536\). Use \(\omega_r\) in \(V\) on positive orders on both sides and \(\omega_l\) on the negative order by monotonicity. Substitution stays clear of the pole, checked by positive denominators in the code.

In the strip use (1) directly. The angular term pays the potential on every order except 1 by \(25T>1,\ 49T>\Omega/(\Omega-\omega_r/7)\). Put
\[
 L_*=\frac{\inf R/(\Omega\ell)}{b-a+2d},\qquad
 K_*=\frac{\sup\ell}{\inf(-\Omega_x)}.
\]
For the first order, on the adverse side the potential per \(dx\) is at most \(K_* /(x_R-x)\). The zero trace and Cauchy's inequality bound this loss by \(K_*(x_R-a+d)\int |v_1'|^2\,dx\) on that side (here subscripts refer to orders). Applying Cauchy's inequality to the remaining radial terms gives the strip credit
\[
 (L_*-K_*)(|v_1^-|^2+|v_1^+|^2)+
 L_*\sum_{n=-5,7}|v_n^--v_n^+|^2,
\]
where superscripts denote the two end traces. Add both terminal matrices. The program checks positivity of the combined six-variable form by interval elimination with positive pivots.

## Certified matrix moments

The program [17-trio.cpp](../experiments/17-trio.cpp) uses [20-grid.h](../experiments/20-grid.h) and its dyadic arithmetic of unit \(\epsilon=2^{-44}\) as in [20-grid](20-grid.md). The type D stores dyadic points, I outward intervals. Floating-point values are used only in diagnostic printing. For the enclosure of moments on the grid \(h_0=1/512\) the following details specify the checks.

**Geometry.** Jet stores value, first and second \(x\)-derivatives. The function calc brackets AGM and its logarithmic derivative by the two iterates as in [17-deltoid](17-deltoid.md). With \(m=z^3(1+r)/(16r^3),\ 1-m=(3+r)^3y/(16r^3)\) in the notation of the first display, put
\[
 g=\operatorname{AGM}(1,\sqrt{1-m}),\quad g_c=\operatorname{AGM}(1,\sqrt m),\quad
 J=\big(\log(m/(1-m))\big)_x=\tfrac12(3y-zy/(1+r)+3zy/(3+r)+z).
\]
Then \(\Omega=g r\sqrt{r/3}/2\), \(q=e^{-\tau}\), \(\tau=\pi g/(6g_c)\), \(a_*=-\tau_x=g^2J/6\) by [20-position](20-position.md). For \(p_0\) as above, \(g_x/g=-mp_0J/2\), and
\[
 (p_0)_x=J\big((1-m)(1/2-p_0)-m p_0^2/2\big)
\]
by differentiating \(E/K=1-m+mp_0\) with \(E_m=(E-K)/(2m)\) and \(K_m/K=p_0/(2(1-m))\).

**Endpoint moments.** For \(k=1+6j\) put \(f_j=q^{|k|}/(1+q^{2|k|})\), \(u_j=\operatorname{sgn}(k) f_j(1-q^{2|k|})/(1+q^{2|k|})\). In products below \(f,u\) denote their series with harmonics \(e^{-ik\theta}\).

We have \(Z_\theta=-4i\sqrt3 f,\ Z_x=4\sqrt3 a_* u\), so
\[
 (D-cM,\ iB_*,\ A)
  =\frac{48}M\left(a_*^2|u|^2,-a_*(\bar u f-\bar f u)/2,|f|^2\right)
    -(cM,0,0).
\]
Thus the diagonal coefficient arrays on harmonics \(e^{-6ij\theta}\) are real even and the mixed array is real odd.

Function fourier truncates at \(|j|\le L\le20\). The sum \(P\) of retained \(f_j\) bounds both retained \(\ell^1\) norms, and the tail norm of either is bounded by \(e=(q^{6L+5}+q^{6L+7})/(1-q^6)\). Hence the errors of the three products in parentheses before the \(a_*\) factors have norms at most \(\Delta=e(2P+e)\). We check \(0<a_*<1\) and
\(\rho=48c(P+e)^2<1\).
Let \(T_*=48c|f|^2,\ T_L\) the product with truncated \(f\). The function guesses an even finite array \(v\) supported on \([-2L,2L]\) by 23 iterations, then computes
\[
 r=\|\delta_0-v+T_L*v\|_\infty,\qquad
 \|(\delta_0-T_*)^{-1}-v\|_\infty
 \le (r+48c\Delta\|v\|_\infty)/(1-\rho).
\]
The convolution residual is supported on \([-4L,4L]\). For each required moment, convolve the enclosed numerator with \(v\), then add the last error multiplied by the numerator norm bound using \(P+e\). The approximating iterations themselves require no accuracy claim.

**Between grid points.** In Bound, positive jets with entries bounding the three \(\ell^1\) norms of a Fourier series and its first two derivatives combine by ordinary jet multiplication. Compute such bounds \(P_*,U_*\) for \(f/\sqrt M,\ a_*u/\sqrt M\), respectively, by summation through \(|j|=20\). Before normalization a tail coefficient is bounded by
\[
 q^{|k|}\left(1,\ |k|a_*,\ 5k^2a_*^2+|k||a_*'|\right)
\]
componentwise. This follows by differentiating \(\operatorname{sech}(|k|\tau)/2\) and its product with \(\tanh(k\tau)\). On either tail the initial \(|k|\) is 125 or 127 and consecutive weights even with the quadratic factor have ratio at most \(.22(131/125)^2<1/2\), as \(q^6<.22\) is checked. Twice the two initial contributions with polynomial factors at 127 suffice. The reciprocal jet \(1/(1-48c\,\operatorname{pos}(M)P_*^2)\) has positive denominator checked throughout each panel. Here pos takes componentwise magnitudes. The reciprocal majorizes by the geometric series in the convolution algebra. Multiplying by the positive numerator jets
\(48U_*^2+c\,\operatorname{pos}(M),48P_*U_*,48P_*^2\)
gives absolute bounds \(\alpha,\beta,\gamma\) for the second derivatives of any coefficient in each of the three blocks.

At the nodes take midpoint matrices with diagonal increments dominating all interval errors by row sums. For every grid panel add further diagonal increments
\[
 \frac{3h_0^2}8(\alpha+\sigma\beta,\ \gamma+\beta/\sigma),
 \qquad\sigma=\sqrt{\alpha/\gamma}
\]

on the radial and angular blocks. These dominate the linear interpolation error in quadratic form by the scalar second derivative bound, the factor 3 for a three-order block and weighted Young inequality on the mixed part. On subpanels, linearly interpolate the padded endpoints, allowing another \(6\epsilon\) on the diagonal for the single rounded product per entry (the interpolation fraction is exactly dyadic). Thus \(\mathcal M\) has an affine matrix majorant on each traversal step. It is positive definite throughout.

The code likewise uses the affine interpolation of endpoint upper bounds on \(V\), padded by a bound for \(|V''| h^2/8\) using the **actual** step length \(h\). Specifically with \(d=|\Omega-\omega_*/n_j|,\ t=h/d\) for the appropriate frequency bound \(\omega_*\), the padding is bounded by evaluating
\[
 \tfrac18\big[
 t(h|\ell''|+2t|\ell'||\Omega'|)+
 t^2|\ell|(|\Omega''|+2|\Omega'|^2/d)+
 h^2 c n_j^2 |M''|
 \big]
\]
upwards. Use monotonicity for the enclosure of \(d\) from the endpoints, and take all derivative bounds from the containing grid panel.

## Matrix comparison on a step

This describes the routines Control and step. Use \(\mathcal M,V\) now for the affine majorants above, endpoints indexed by \(i=0,1\). Starting at \(S_0\) choose trial \(S_1,U_0,U_1\), \(Q_i=\binom{S_i}{U_i}\). The trial \(U_i\) solves approximately
\((\mathcal M_i)_{22}U_i=N-(\mathcal M_i)_{21}S_i\);
the trial \(S_1\) uses four approximate implicit trapezoidal iterations. Only the residual checks matter.

Write \(s\in[0,1]\) for fractional distance and use subscript \(l\) for linear interpolation. Take a trial symmetric matrix \(W\) near \(h(F_0-F_1)/2\) where \(F_i=NU_i+U_i^TN-Q_i^T\mathcal M_i Q_i-V_i\). First use
\[
 S=S_l+s(1-s)W,\qquad U=U_l.
\]
Its derivative with respect to distance is affine, with endpoints \((S_1-S_0\pm W)/h\). The following estimates use the Euclidean operator norm. The code bounds it by the maximum of the absolute row and column sums. Let \(u,v\) bound the two block norms of \(Q_l\), using the componentwise maximum of the endpoint absolute values, and \(d_u,d_v\) bound the corresponding endpoint differences. Let \(A,B,C\) bound the radial, mixed and angular blocks of \(\mathcal M_l\) the same way and \(d_A,d_B,d_C\) bound their differences.

The code computes \(F_i\) by a dyadic product \(\mathcal M_i Q_i\) rounded down separately at each multiplication, then a second such product with \(Q_i^T\), reflecting the upper triangle. Integer factors, sums and differences are exact. Error per entry is at most \(6\epsilon(1+u+v)\), by bounding the first product's error by \(6\epsilon\) per entry and the second product's column weight by \(u+v\). Thus let \(E\) be the norm bound from the matrix of entrywise maximum endpoint residuals against the computed \(F_i\), plus \(18\epsilon(1+u+v)\).

For \(r=\|W\|\), \(m=uA+vB\), the residual (left side less right side of (4)) is bounded above by \(e I\) for
\[
 e=E+\tfrac12[(u d_A+v d_B)d_u+(u d_B+v d_C)d_v]
       +\tfrac12 r(m+rA/8).
\]
Indeed convexity bounds \(Q_l^T\mathcal M_l Q_l\) above by the interpolation of \(Q_i^T\mathcal M_l Q_i\). Its difference from the interpolation with \(\mathcal M_i\) in each corresponding product is
\[
 s(1-s)(Q_0^T\Delta\mathcal M Q_0-Q_1^T\Delta\mathcal M Q_1),
 \quad\Delta\mathcal M=\mathcal M_1-\mathcal M_0.
\]
Expanding the difference in \(Q\) gives the middle term using \(s(1-s)\le1/4\). Expanding the extra perturbation \(s(1-s)W\) in the radial block gives the last term.

Finally subtract \(s\lambda I\) from \(S\), with \(\lambda\) a dyadic number approximately \(1.3he\). This improves the derivative by \(\lambda/h\), and the error from the changed product is bounded by \(\lambda(2m+(r/2+\lambda)A)\) by expansion. The program verifies
\[
 \lambda\ge h[e+\lambda(2m+(r/2+\lambda)A)].
\]
This proves (4) and passes the corrected \(S_1-\lambda I\) to the next step. No derivative matching at the grid joints is needed.

## Reproduction

All radial addresses are integers in units \(1/65536\). The code covers \(x_R\) from address 77000 until at least 147850 and checks the endpoint frequencies. Band widths are respectively 128, 80, 48, 12 units according as the left address is below 130000, below 140000, below 145000 or higher. Steps stop at each grid line, at the strip edge, or after at most the larger of one unit and the integer part of one sixteenth of the distance to the left band endpoint, whichever is first.

    python3 work/1970-6/experiments/17-collar.py
    clang++ -std=c++20 -O3 -ffp-contract=off -fsanitize=undefined \
      -fno-sanitize-recover=all work/1970-6/experiments/17-trio.cpp -o /tmp/hex-trio
    /tmp/hex-trio

I obtained 66 outer boxes and **878 bands**, with reported minimum terminal pivot 0.111293. The argument is contingent on the shared geometric formulas and arithmetic described above and remains subject to independent verification.


## Other residue classes

Two extensions use the same verified routines. In the table \(j\) is the residue modulo 6 and the three coupled orders are \(j-6,j,j+6\). In each case take \(c=(12-j)^{-2}\). This pays for every omitted order on the indicated coupled interval by \(n\Omega/(n\Omega-\omega)\le c n^2\), using \(\Omega>.146\) there for \(j=2\) and \(\Omega>.18\) for \(j=3\). For both extensions and \(j=1\), sums at the poles may be taken on smooth outputs \((i\omega+L)f\), since the absolute potential sum after cancellation is bounded by \(\|Lf\|^2+|\omega|\|Lf\|\|f\|\).

| \(j\) | \(\omega\) | Coupled interval | Bands | Minimum pivot |
|---:|---|---|---:|---:|
| 2 | [.30,.49] | \([-6,5.5]\) | 75 | 2.94753 |
| 3 | [0,.49] | \([-6,35/8]\) | 49 | .181096 |

Compile with the additional flag **-DHEX_ORDER=2** or **-DHEX_ORDER=3**. Default is 1. The first call of [17-collar.py](../experiments/17-collar.py) now checks negative orders at the more demanding \(-3,-9\) in place of \(-5,-11\) in the table above. It gives 66 boxes. The second call checks the outer comparison for \(j=3\) with 326 boxes.

**Second character.** At \(5.5\) orders \(-4,2,8\) have allowed costs \(.08,0,.22\). The same outer fluxes work at \(-4\) as at \(-3\), at \(8\) as at \(7\) (now \(t>.34\) at the interface), and at the unretained orders by monotonicity. Order 2 is favorable on the whole outer end as \(2\Omega<.30\) from the bound on \(u\).

The interior computation is identical with \(\omega/2=\Omega(x_R)\). Frequency bounds at each band are doubled compared to the first character. Start at address 200000, step by 2048 until at least 352000, set \(d=32/65536\) and use divisor 12 instead of 16 for distance-based step limitation. In the strip \(100T>1,\ 196T>\Omega/(\Omega-\omega_r/14)\) pay for all unretained orders and the order-2 argument with \(L_*-K_*\) is unchanged. For \(-4,8\) the positive part of the potential per \(dx\) is at most \(2\sup M\) since \(4\Omega>\omega_r\). Writing \(h=b-a+2d\), Cauchy's inequality gives
\[
 \int |v|^2\,dx\le 2h|v^-|^2+h^2\int |v'|^2\,dx
\]
on this strip, by integration from the left. Set \(c_*=2h\sup M\). Hence replace \(L_*\) in the difference squares by \(L_*-c_*>0\), and subtract \(2c_*\) times the left squared trace for these two orders.

**Third character.** At \(x=35/8\) the code checks \(r<1.02487\), \(8.31<u<8.32\) and \(\Omega>.18\). March from the center to this endpoint, using that endpoint as the distance reference for limiting the step. There is no pole in the coupled interval. Use 49 bands \([(k-1)/100,k/100]\), taking the lower frequency bound in negative-order potentials and the upper one in positive-order potentials as before.

Here are the outer checks. Use \(E_0,u\) at the interface to evaluate each trace. In the earlier exterior flux with \(b_0=1\), replace 10.24 by 8.32, and use \((P,Q_0)=(1500,50),(0,250),(0,950)\) respectively for orders \(-3,\ n\le-9,\ n\ge15\). This costs at most .21 at \(-3\) since \(1.5 E_0/\Omega<.21\), and nothing at the other two rows. For orders 3 and 9 use exactly the flux of [17-deltoid](17-deltoid.md) with its variable \(b_0\), with
\[
 C_0=5.8+.85(u-8.31)+.1(u-8.31)^2.
\]
The code checks the resulting quadratic of that note on all \(\xi\ge0\) at order 3 by positive constant and leading coefficients and the discriminant if the linear coefficient is negative. This includes order 9 by monotonicity. For order 9 the trace cost is bounded by \(C_0 E_0/\Omega<.82\). For order 3 subtract exactly
\[
 (E_0/\Omega)\big(C_0-b_0\omega_l/(3\Omega-\omega_l)\big)
\]
from the diagonal of the terminal matrix, keeping the sign even when negative. This is a valid upper cost since \(\omega_l\) is the lower frequency bound. At zero frequency the outer flux tends to zero at the saddle by \(E_0 u^3\to0\). The adjusted three-variable terminal form passes interval elimination.

