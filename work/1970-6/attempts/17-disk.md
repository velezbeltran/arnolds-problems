# [1970-6](../../../catalog/1970/1970-6.json) · Extending the first hexagonal disk to frequency .49

29 December 2026. **Candidate computer-assisted extension of [20-hex](20-hex.md).** Use its equal triangular triple at phase zero, with the angular convention of [17-deltoid](17-deltoid.md). For every \(.49\le\omega<1.5\) the \(n=1\bmod6\) sector on \(\Omega>\omega\) has positive harmonic index for nonzero outputs with first angular coefficient zero at the outer resonance. No credit is needed from the other orders at that boundary. This note sharpens the coefficient estimates in the earlier scalar projection and changes its supersolution. Negative orders on the exterior still require [18-deltoid](18-deltoid.md); for positive orders \(n\ge7\) use the exterior version in 17-deltoid. No claim follows here for smaller frequencies.

## Angular coefficients

Set \(z=3-r,\ b=r^2(1+r)/4,\ B=zb,\ \delta=z^2/(4r^2),\ m=z^3(1+r)/(16r^3)\). Write \(F=2K(m)/\pi\), \(\Omega=\sqrt{3r^3}/(6F)\), and use angular averaging brackets. On one quarter interval let \(X=\sin^2 t\), with \(t\) distributed on \([0,\pi/2]\) with density \(2/(\pi F\sqrt{1-m\sin^2 t})\). Write
\[
 Y=1-\delta X,\quad a=b\langle Y\rangle,\quad p=B/(25\Omega^2),\quad
 D_0=\frac{(3-z/(1+r)+3z/r)b(\delta-m\langle X\rangle)}
              {r\sqrt{3r^3}(1-m)} .
\]
By (2) and the mixed-term estimate of 17-deltoid, the physical gradient matrix in \((H,\theta)\) has entries \(BY,\ \Omega\eta,\ \Omega^2(1+\eta^2)/(BY)\) and \(\eta^2\le D_0^2 X(1-X)\). The average of \(\eta\) times any function of \(Y\) vanishes by reflection.

Subtract \(1/25\) from the angular entry as in 20-hex. The residual matrix is positive by \(p<1/2\) below. Its energy on any gradient field bounds from below the inverse of the mean inverse matrix on the two first-order coefficients of that gradient, by testing the dual quadratic form on a single Fourier harmonic. The mean inverse is diagonal with entries
\[
 \frac1B\left\langle\frac1Y+\frac{\eta^2}{Y(1-pY)}\right\rangle,
 \qquad
 \frac B{\Omega^2}\left\langle\frac Y{1-pY}\right\rangle .
\]
For \(n\ne1\) in the same residue the angular reserve \(n^2/25\) strictly exceeds the potential \(n\Omega/(n\Omega-\omega)\) of [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6), since \(n\le-5\) or \(n\ge7\) and \(\Omega>\omega\).

To obtain computable upper bounds put \(Z=X-1/2\) and use
\[
 {\cal R}(c,d)=\frac1c\sum_{l=0}^3(-d Z/c)^l
              +\frac{(d Z/c)^4}{c-|d|/2}\ \ge\ \frac1{c+d Z},
              \qquad c>|d|/2 .
\]
This follows by taking the exact geometric remainder and decreasing its denominator. Take \(U={\cal R}(1-\delta/2,-\delta)\) and \(V={\cal R}(1-p(1-\delta/2),p\delta)\). Define
\[
 f_1=\langle U\rangle,\qquad
 f_2=\langle X(1-X)(U+pV)\rangle,\qquad
 f_3=\langle YV\rangle,\qquad
 P=\frac b{f_1+D_0^2 f_2},\quad T=\frac{\Omega^2}b(1/f_3+p).
\]
All the weights in these upper estimates are nonnegative, and \(1/(Y(1-pY))=1/Y+p/(1-pY)\). After restoring the first angular reserve the two lower coefficients are \(zP,T/z\).

## Radial comparison and certificate

Since \(-H_z=r\), the remaining form for the first order \(u\) is bounded below by
\[
 \int_0^{z_*}\left[\frac{zP}{r\Omega}|u'|^2+
 \frac r\Omega\left(\frac Tz-\frac{\Omega}{\Omega-\omega}\right)|u|^2\right] dz,
 \qquad \Omega(z_*)=\omega .
\]
Use the positive comparison function \(W(\Omega-\omega)\exp(\int_0^z q)\) from 20-hex, with
\[
 W=\sqrt{za}/\Omega,\quad
 q=\frac{z^3(176123+515500z-716990z^2+635587z^3-226418z^4)}
 {10^9(1-11z/20)^2}.
\]
For \(v=-\Omega'/\Omega,\ l=zW'/W,\ e=1+zP'/P+2l+z/r+zv\), use the same differentiated expressions
\[
 A_*=z^2(v'-v^2+2vq)+zev-zr^2/P,\qquad
 B_*=l-zl'-el+l^2+r^2T/P-z^2(q'+q^2)-zeq.
\]
The Sturm–Liouville operator on the comparison function divided by \((P/(zr\Omega))W\Omega\exp(\int_0^z q)\) is exactly \(A_*+(1-\omega/\Omega)B_*\). The check gives both \(A_*>0\) and \(A_*+(1-.49/\Omega)B_*>0\) on \(0<z\le z_c=2^{-44}\lfloor 1.55\cdot2^{44}\rfloor\), and \(\Omega(z_c)<.49\). Thus the expression is positive throughout the required interval by affine dependence. The ground-state identity gives the claimed strict sign by expanding the square of the derivative after division by the comparison function. The boundary terms vanish as in 20-hex: the logarithmic derivative has at most simple poles, the radial coefficient vanishes linearly at zero, and the first coefficient vanishes at the center and at resonance. For finite-energy coefficients take a center subsequence from \(\int |u|^2 dz/z<\infty\), and use \(|u|^2=o(z_*-z)\) at the resonance by Cauchy.

Run [17-disk.cpp](../experiments/17-disk.cpp), adapted from 20-hex.cpp, with its signed dyadic arithmetic in [20-grid.h](../experiments/20-grid.h) and assertions enabled.

    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
      work/1970-6/experiments/17-disk.cpp -o /tmp/hexagonal-disk
    /tmp/hexagonal-disk

All **775 panels** passed. The normalized Taylor jet arithmetic and enclosure checks follow 20-hex with these details.

* For \(c_n=\binom{2n}n/4^n\) the initial values of moment[k] approximate \(F\langle X^k\rangle=\sum_{n\ge0}c_nc_{n+k}m^n\), \(0\le k\le6\), by binomial expansion. On the complex disks of radius .1 about every panel point,
\[
 |m|\le 1.65^3(1+1.35)/(16\cdot1.35^3)<.28
\]
using that \((1+|r|)/|r|^3\) decreases. Thus the Cauchy error for normalized derivatives through degree eight from omitting \(n\ge40\) is below \(10^8(.28)^{40}/.72<2^{-44}\), paid by one unit of widening. After normalization, \(h[l][j]\) represents \(\langle Z^l X^j\rangle\) by the recurrence multiplying by \(X-1/2\). These moments implement the three displayed bounds directly.
* At zero \(P=a+O(z^4),\ T=\Omega^2/a+O(z^4)\) because the reciprocal errors are \(O(\delta^4)\), the variances of the affine denominators are \(O(\delta^2)\), and \(D_0=O(z^2)\). Thus the degree-three expansions in 20-hex still give \(A_*,B_*=O(z^4)\) as \(q=O(z^3)\).
* The panels end at \(j/500\) rounded down to the \(2^{-44}\) grid. On the first 25 panels, bound the fourth normalized derivative below by its midpoint value plus the fifth normalized derivative there times five times displacement, with sixth normalized derivative on the whole panel times fifteen times squared displacement. This proves positivity off zero by the cancellations. On the other panels bound each value by the midpoint series through degree three with a fourth derivative remainder over the panel. The endpoint frequency check uses the grid endpoint for \(155/100\), sufficient by monotonicity.

The coefficients were selected numerically. Only the integer enclosures enter the certificate.
