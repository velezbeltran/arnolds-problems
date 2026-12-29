# [1970-6](../../../catalog/1970/1970-6.json) · The elliptic threshold for two tied triangular leaders

29 December 2026. **Candidate proof.** In physical coordinates \((x,y)\), on the triangular phase torus consider
\[
 H=2\cos(x/2)\cos(\sqrt3 y/2)+h\cos x-k\sin x,
 \quad h,k\ge0,\quad h^2+k^2\le1.
\]
At the principal maximum \((-2z,0)\) define
\[
 \sin z+h\sin 2z=k\cos2z,\quad 0\le z<\pi/4,\quad
 C=\cos z,\quad T=h\cos2z+k\sin2z,\quad
 \ell=\sqrt{3C/(C+2T)},\quad t=\frac{\ell-1}{\ell+1}.
\]
As in [18-hex (8)](18-hex.md), put \(r_*=3/\ell^2\) and
\[
 \beta=\frac{\sqrt3}{32\sqrt{r_*}}
 \left(6+r_*-3/r_*+3\tan^2z(1-2/r_*+5/r_*^2)\right).
\]
The earlier local criterion gives conjugacy when \(0<\beta<1/4\). I obtain negative tests in arbitrarily small disks **also at**
\[
                  \beta=1/4,\qquad 1<\ell\le117/100 .                 \tag{1}
\]
Consequently conjugate times to zero have bounded gaps by the common endpoint result. By fixing one strictly negative compact test, the global conclusion holds in an open neighborhood of every such parameter, including on the locally obstructed side \(\beta>1/4\) where available. The disk size on that side depends on the parameter. The proof does not decide the whole two-leader region.

Condition (1) covers in particular the critical curve with \(.60\le h<1\). Indeed \(T=h/\cos2z+\sin z\tan2z\ge h\), so \(\ell\le\sqrt{3/2.2}<1.17\). Also (1)'s equality on \(\beta\) gives
\[
 \tan^2 z=\frac{3(\ell-1)^3(\ell+3)}{\ell^2 D},
 \qquad D=9-6\ell^2+5\ell^4>0 ,
\]
so \(\ell\ge1\), with equality only at \(h=1,k=0\).

## Scaling and index

Divide the stream by the center speed \(3C/(2\ell)\). This rescales time and preserves the spatial eigenvalue one. Write \(r\) for area radius, \(\theta\) for counterclockwise uniform time angle, and \(\Omega(r)\) for speed, so transport is \(-\Omega\partial_\theta\). With physical position \(Z\) relative to the maximum, area is \(r\,dr\,d\theta\). The inverse metric in the polar derivative frame is
\[
 M=\begin{pmatrix}|Z_\theta/r|^2&-\Re((Z_\theta/r)\overline{Z_r})\\
 -\Re((Z_\theta/r)\overline{Z_r})&|Z_r|^2\end{pmatrix}.
\]
Below,
\[
 \Omega=1-r^2/8+\gamma r^4+O(r^6),\qquad
 M=M_0+rM_1+r^2M_2+O(r^3).
\]
The leading map from the area plane to the physical plane is \((X,Y)\mapsto(LX,Y/L)\), with \(L=\sqrt\ell\). In Cartesian derivatives \(M_0=\operatorname{diag}(1/\ell,\ell)\). The entries of \(M_1\) are odd under shifting \(\theta\) by \(\pi\). Expansions and all coefficients are derived below.

Set \(r=R\rho\), frequency \(\omega=\Omega(R)\), and use complex output \(v\), in modes \(v_n(\rho)e^{in\theta}\). By [19-center (1)](19-center.md) the index to test is
\[
 \mathcal E_R(v)=\int\langle |(v_\rho,v_\theta/\rho)|^2_{M(R\rho)}\rangle \rho\,d\rho
 -R^2\sum_{n\ne0}\int\frac{\Omega(R\rho)}{\Omega(R\rho)-\omega/n}|v_n|^2\rho\,d\rho ,
 \tag{2}
\]
where brackets denote angular mean. We use a shrinking physical neighborhood, so the only resonant mode is \(n=1\) at \(\rho=1\). Approximation by smooth inputs is detailed below.

## Exact leading solution

Use \(\xi=\rho e^{i\theta}\),
\[
 a=\frac{L+L^{-1}}2,\qquad b=-t/3,\qquad d=-t^2/3 .
\]
Inside the unit disk set
\[
      v=(\xi+t\bar\xi)(1-|\xi|^2)+b\xi^3+d\bar\xi^3 .              \tag{3}
\]
Outside put
\[
       v=b\bar w^{-3}+d w^{-3},\qquad
       \xi+t\bar\xi=w+t/w,\qquad |w|>1 .
\]
Indeed \(a(w+t/w)\) is the conformal exterior map to the complement of the ellipse, as is seen by solving the quadratic with the branch tending to infinity. It is injective there since paired roots multiply to \(t\). Boundary values agree since \(w=\xi\) on the circle. The exterior modes have absolute order at least three, all odd. To see this, expand
\[
 w^{-3}=(\xi+t\bar\xi)^{-3}
 \left(\frac{2}{1+\sqrt{1-4t/(\xi+t\bar\xi)^2}}\right)^3
\]
at infinity and use \(|4t/(\xi+t\bar\xi)^2|\le4t/(1-t)^2<1\). Thus the coefficient at order \(-3\) of \(w^{-3}\) is exactly \(\rho^{-3}\).

For the constant matrix \(M_0\), the distribution \(-\mathrm{div}(M_0\nabla v)\) equals \(8\xi\) inside, zero outside, with boundary density \(-2e^{i\theta}\). Indeed write \(A=(\ell+1/\ell)/2\), \(B=(\ell-1/\ell)/2\), so \(B=t(A+1)\) and \(A-Bt=1\). Inside, apply \(-A\Delta+B(\partial_X^2-\partial_Y^2)\) to (3). The coefficients of \(\xi,\bar\xi\) are \(8A-4Bt+12Bb=8\) and \(8At-4B+12Bd=0\). Outside harmonicity follows by the linear and conformal maps. The exterior contributes outward flux density \(3(be^{3i\theta}+de^{-3i\theta})\) per \(d\theta\), by invariance of Dirichlet energy under those changes with the prescribed metric. Inside the outward derivative is \((A-B\cos2\theta)\partial_\rho+B\sin2\theta\,\partial_\theta\) at one. Adding gives the asserted boundary density.

Consequently the leading energy of the entire-plane profile vanishes after subtracting the leading potential \(8\int_0^1 |v_1|^2\rho\,d\rho/(1-\rho^2)\) (with the denominator understood inside the integral). Indeed \(v_1=\rho(1-\rho^2)\) there and its trace is zero. The leading form is obtained by integration by parts against the displayed distribution.

## Second order and compact realization

Multiply the profile by a radial cutoff equal to one up to \(\rho=R^{-1/2}\), vanishing from \(2R^{-1/2}\), with derivative \(O(R^{1/2})\). Since \(v=O(\rho^{-3})\), \(\nabla v=O(\rho^{-4})\) at infinity the leading energy changes by \(O(R^3)\). The first metric correction integrates to zero by parity. The cubic metric remainder costs \(O(R^3)\), and the quadratic term divided by \(R^2\) tends to the full weighted integral by domination. For the nonresonant potentials bounded convergence against the squared profile applies by Parseval. Inside,
\[
 R^2\frac{\Omega(R\rho)}{\Omega(R\rho)-\omega}=
 \frac8{1-\rho^2}\left[1+R^2\left(8\gamma(1+\rho^2)-\rho^2/8\right)+O(R^4)\right]
\]
uniformly, by divided differences of smooth functions of \(r^2\). The order-one potential correction integrates to \(8\gamma-1/24\). All other interior potentials together give \(t^2/24+t^4/96\) at order \(R^2\) using the multipliers \(1/2,3/2,3/4\) on \(-1,3,-3\). On the exterior just the positive third mode contributes \((3/2)b^2/4=t^2/24\), and all remaining multipliers are positive.

Write \(I\) for the interior integral of the metric correction, that is the first integral of (2) restricted to \([0,1]\) with matrix \(\rho^2 M_2\). We verify below
\[
 \|M_2\|_{\infty,\mathrm{op}}<.035,\qquad
 I-8\gamma+1/24-t^2/12-t^4/96<-.022 t^2 .                          \tag{4}
\]
On the exterior the metric correction is at most
\[
 .035\ell\frac92(b^2+d^2)\left(\frac{1+t^2}{1-t^2}\right)^2
 <.022 t^2.
\]
For this estimate change first to the physical ellipse plane at cost at most \(\ell\) for the Euclidean Dirichlet energy, then to \(w\) by conformality. The energy density there is \(18(b^2+d^2)|w|^{-8}\). At \(w=u e^{i\alpha}\), the mean of \(\rho^2\) over \(\alpha\) is
\[
 \frac{(u-t^2/u)^2+t^2(u-1/u)^2}{(1-t^2)^2}
 \le u^2\left(\frac{1+t^2}{1-t^2}\right)^2 .
\]
Integrating gives the bound since \(0<t\le17/217\). Together these facts give a strictly negative coefficient of \(R^2\) in (2).

At any sufficiently small fixed \(R\), remove the origin with a shrinking cutoff, paying vanishing energy by linear vanishing there. Angular truncation converges in the gradient norm, leaves mode one fixed and has bounded weights for the other potentials. Cut off mode one alone near \(\rho=1\). Its linear zero gives convergence of the gradient and potential. Smooth each remaining radial function away from the origin, preserving the gap in mode one. All these approximations preserve strict negativity when sufficiently accurate. Division by \(i(\omega-n\Omega)\) mode by mode now gives a smooth input supported in the small disk. The temporal localization in [19-center](19-center.md) gives the claim.

## Geometry and rational coefficients

The following details derive the inputs to [17-critical.py](../experiments/17-critical.py). Work first in the linearly adjusted plane, writing physical position relative to the center as \(s(L\cos\phi+i\sin\phi/L)\). The normalized stream drop is
\[
 s^2/2+W_3s^3+W_4s^4+W_5s^5+W_6s^6+O(s^7).
\]
These coefficients can be expanded directly from the original stream. To specify all signs, set \(X=L\cos\phi,\ Y=\sin\phi/L\), and
\(P_j=((X+\sqrt3 Y)/2)^j+((X-\sqrt3 Y)/2)^j\).
Then
\[
 W_3=\frac{\sin z}{6\Omega_0}(P_3-X^3),\quad
 W_4=-\frac{CP_4+TX^4}{24\Omega_0},\quad
 W_5=-\frac{\sin z}{120\Omega_0}(P_5-X^5),\quad
 W_6=\frac{CP_6+TX^6}{720\Omega_0},\qquad \Omega_0=3C/(2\ell).
\]
Write \(a_0=\tan z\,\ell^{5/2}/12\), so \(a_0^2=(\ell-1)^3(\ell+3)\ell^3/(48D)\). The code uses \(a=a_0^2\), \(p=-W_3/a_0\) and its variable W5 equals \(W_5/a_0\), by continuous extension if necessary.

Let \(u^2/2\) be the normalized drop. Inverting the series and averaging the squared radius yields
\[
 r^2=\langle s^2\rangle=u^2+A_0u^4+B_0u^6+O(u^8),\quad
 A_0=\langle -2W_4+6W_3^2\rangle=1/16,
\]
\[
 B_0=\langle -2W_6+16W_3W_5+8W_4^2-80W_3^2 W_4+80W_3^4\rangle .
\]
Indeed the coefficient of \(u^j\) in \(s^2\) is \((2/j)[s^{j-2}](s/u)^j\) by series inversion, and odd powers average to zero. The equality for \(A_0\) follows from \(\beta=4A_0\) or the code's exact check. Differentiating \(u^2/2\) with respect to \(r^2/2\) gives \(\gamma=6A_0^2-3B_0\). All expansions are smooth with differentiated remainders by solving first for \(s/u\) using the implicit function theorem. Averaged functions are smooth in squared radius by evenness.

Put \(P=-W_3,\ Q=-W_4+5W_3^2/2-A_0/2\). Then \(s=r(1+rP+r^2Q+O(r^3))\). The uniform angle is determined by \(\theta_\phi=ss_r/r\), with \(\theta-\phi\) of mean zero, so
\[
 \theta=\phi+rJ+r^2K+O(r^3),\qquad J'=3P,\quad K'=4Q+2P^2,
\]
using mean-zero primitives. Indeed the map has area density \(r\) in the new coordinates, hence constant speed on each level. Invert the angle series. With \(w_0=L\cos\theta+i\sin\theta/L\), the position has
\[
 Z/r=w_0+r(Pw_0-Jw_0')+
 r^2\left(Qw_0-J(Pw_0)'+(JJ'-K)w_0'+J^2 w_0''/2\right)+O(r^3),
\]
where all functions on the right are evaluated at \(\theta\). In particular the first correction to \(Z/r\) is even under the half turn, giving the metric parity used above.

For the code, use Laurent polynomials in \(e^{i\theta}\), with \(\mathcal D=-i\partial_\theta\) multiplying by the mode number. The variables x,y represent \(\cos\theta,i\sin\theta\). The primitives j,b represent \(iJ/a_0,iK\). The three entries Z in the code represent the three position coefficients after division by \(L\), also removing \(a_0\) from the linear term. Thus U applies \(\mathcal D\) and V multiplies coefficient number \(j\) by \(j+1\) starting at zero. The function pair restores the removed factors and extracts degree two of the product with the second factor conjugated. The resulting A,G,C are the two diagonal entries of \(M_2\) and \(i\) times its off-diagonal entry. Therefore its operator norm is bounded by the sum of the absolute Laurent coefficients of
\[
                  (A+G)/2,\qquad (A-G)/2+C .
\]
For terms \(v\rho^i e^{im\theta},w\rho^j e^{in\theta}\) of (3), the ordered contribution to \(I\) is
\[
 \frac{vw}{i+j+2}\big(ij A_{n-m}+mn G_{n-m}+(mj-in) C_{n-m}\big),
\]
where \(i,j\) in this expression denote integer exponents.

## Exact sign checks

Run `python3 work/1970-6/experiments/17-critical.py` using only the standard library. All quantities are rational functions in \(\ell\). The code clears the two metric Laurent polynomials by \(\ell^2D\), and the second inequality of (4) by \(\ell^2D^2(\ell+1)^4\). This produces polynomials of degree at most 32, easily checked even with slack. Indeed \(p\) uses powers from \(-2\) to 0, \(W_5/a_0\) from \(-3\) to 1, \(W_4\) from \(-1\) to 3 and \(W_6\) from \(-2\) to 4. The numerator of \(a_0^2\) has degrees 3 through 7 with denominator \(D\). Hence \(D^2 B_0\) uses exponents from \(-2\) to 14, and the quadratically paired metric entries multiplied by \(D\) use exponents from \(-2\) to 8 including the outer factor \(L^2\). The angular Laurent indices have absolute values at most 12 by the displayed products.

For \(\ell=1+.17x\) the values at \(x=j/32\) therefore suffice for exact interpolation. Function bern uses forward differences in the basis \(\binom{32x}{j}\), then replaces powers \(x^j\) by their Bernstein coefficients \(\binom{i}{j}/\binom{32}{j}\). For each Bernstein index the sum of the absolute metric coefficients after clearing is strictly smaller than .035 times the corresponding denominator coefficient. This proves the first inequality of (4) by the triangle inequality. For the second inequality the negated cleared difference has zero coefficients at indices 0 and 1 and strictly positive coefficients thereafter, proving the strict sign on \(0<x\le1\). My run printed `All 33 Bernstein rows pass.`

The important audit points are the matched exterior solution, the sign of the mixed polar coefficient, and the degree bounds underlying interpolation.
