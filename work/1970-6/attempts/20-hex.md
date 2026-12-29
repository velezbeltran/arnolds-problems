# [1970-6](../../../catalog/1970/1970-6.json) · The principal hexagonal disk

29 December 2026. **Candidate partial result.** At the equal triangular triple with phase zero, use the principal hexagonal cell of [17-deltoid](17-deltoid.md). This note proves strict positivity for the angular residue \(n\equiv1\pmod6\) on the disk \(\Omega>\omega\), for \(.56\le\omega<1.5\), with zero first trace at its outer resonance. There is no cost at this boundary and no condition there on other orders. This uses the mixed term estimate of that note. Complementary regions and smaller frequencies need separate arguments.

## Inverse metric compression

Write \(z=3-r\), so \(-H_z=r\). All derivatives here are in \(z\). Use the hexagonal formulas of 17, in particular
\[
 m=\frac{z^3(1+r)}{16r^3},\qquad
 B=zb,\quad b=r^2(1+r)/4,\quad \delta=z^2/(4r^2),\quad
 \Omega=\frac{\sqrt{3r^3}}{6 F},\quad F=2K(m)/\pi .
\]
The speed decreases since \(m\) increases. We work through \(z=\lfloor 1.42\cdot2^{44}\rfloor/2^{44}\), where the speed is below .56 by test. Write \(X=\mathrm{sn}^2\) with the argument of 17 and use brackets for angular mean. Put
\[
 U=F\langle X\rangle,\quad M=1-\delta U/F,\quad
 L=1/(8\sqrt{1-m}),\quad p=B/(25\Omega^2).
\]
In particular \(1-E/K=mU/F\). The law of \(X=\sin^2 t\) on a quarter period is uniform measure on \(t\in[0,\pi/2]\) reweighted by \(1/(F\sqrt{1-m\sin^2t})\). Hence \(\operatorname{Var}X\le\langle(X-1/2)^2\rangle\le L\) and \(\langle X(1-X)\rangle\le L\). For \(A=B(1-\delta X)\) and the mixed term \(\eta\), use
\[
 \eta^2\le D_0^2 X(1-X),\qquad
 D_0=\frac{(3-z/(1+r)+3z/r)b(\delta-mU/F)}
 {r\sqrt{3r^3}(1-m)}.
\]
This is \(CB(E/K-d)\) of 17 since \(m'/m=3/z-1/(1+r)+3/r\). Reflection makes the mean of \(\eta\) times any function of \(A\) zero.

In coordinates \((H,\theta)\) the contravariant gradient matrix has entries \(A,\Omega\eta,\Omega^2(1+\eta^2)/A\). Subtract \(1/25\) from the angular entry. The remaining matrix is positive definite since \(p<1/2\) by test. On all other orders in this residue the removed term more than pays the potential \(n\Omega/(n\Omega-\omega)\), at most \(7/6\) for \(n\ge7\) and strictly below one for \(n\le-5\).

Retain the first Fourier coefficient of the two derivatives. A lower bound for the residual energy is the inverse of the angular mean of the inverse residual matrix applied to those coefficients, by testing the dual quadratic form against one Fourier harmonic. The mean is diagonal with entries
\[
 m_1=\left\langle\frac1A+\frac{\eta^2}{A(1-pA/B)}\right\rangle,
 \qquad m_2=\frac B{\Omega^2}\left\langle\frac{A/B}{1-p A/B}\right\rangle .
\]
Define
\[
 a=bM,\qquad
 P=\frac{a}{1+L(\delta^2/M+M D_0^2/(1-p))/(1-\delta)},
 \qquad T=\frac{\Omega^2}{a}\left(1-\frac{p\delta^2L}{M(1-p)}\right).
\]
Then \(1/m_1\ge zP\) and \(1/m_2+1/25\ge T/z\). Indeed \(Y=A/B\) has mean \(M\) and variance at most \(\delta^2L\). Expand its reciprocal about the mean with exact remainder \((Y-M)^2/(M^2Y)\). For the second mean expand \(Y/(1-pY)\) with remainder \(p(Y-M)^2/((1-pM)^2(1-pY))\), then use \(1/(x+t)\ge1/x-t/x^2\) for positive \(x\) and nonnegative \(t\). The first angular reserve has been added back in this second inequality.

## A radial supersolution

For the first coefficient \(u\) it remains to lower bound
\[
 \int_0^{z_*}\left(\frac{zP}{r\Omega}|u'|^2+
 \frac r\Omega\left(\frac Tz-\frac{\Omega}{\Omega-\omega}\right)|u|^2\right)dz ,
 \qquad \Omega(z_*)=\omega .
\]
Here the density is \(r/\Omega\) by the substitution from \(H\). Put
\[
 W=\sqrt{za}/\Omega,\qquad
 q=10^{-6}z^3\sum_{j=0}^{10} c_j z^j,\quad
 (c_j)=(114,631,504,381,279,201,144,102,73,51,36).
\]
The test function is \(w=W(\Omega-\omega)\exp(\int_0^z q)\). To verify it set
\[
 v=-\Omega'/\Omega,\quad l=zW'/W=(1+za'/a)/2+zv,\quad
 e=1+zP'/P+2l+z/r+zv ,
\]
\[
 A_*=z^2(v'-v^2+2vq)+zev-zr^2/P,\qquad
 B_*=l-zl'-el+l^2+r^2T/P-z^2(q'+q^2)-zeq .
\]
Differentiation gives
\[
 \frac{z^2}{(zP/(r\Omega))W\Omega\exp(\int_0^z q)}
 \left[-\left(\frac{zP}{r\Omega}w'\right)'
 +\frac r\Omega\left(\frac Tz-\frac{\Omega}{\Omega-\omega}\right)w\right]
 =A_*+(1-\omega/\Omega)B_* .
\]
Both \(A_*\) and \(A_*+(1-.56/\Omega)B_*\) are strictly positive off zero by the check below. Affine dependence in \(\omega\) and \(.56\le\omega\le\Omega\) prove strict positivity of the residual. The ground state identity, expanding the square with \(u/w\), proves the desired sign. For smooth fields at zero \(u=O(\sqrt z)\), and the linear resonant zero at the outer end kills the boundary term as well. More generally an \(H^1\) output has \(\int_0^\epsilon |u|^2 dz/z<\infty\) by the angular estimate in 17, hence a sequence with \(u\to0\) at the center. At the outer end \(|u|^2=o(z_*-z)\) by Cauchy from the trace. Thus \((zP/(r\Omega))|u|^2w'/w\) vanishes along the needed sequences. The scalar contribution is strictly positive for \(u\ne0\). If \(u=0\), strictness follows on every other order from the angular reserve.

## Dyadic checks

Run [20-hex.cpp](../experiments/20-hex.cpp) with [20-grid.h](../experiments/20-grid.h) in the same directory, using the signed 128-bit dyadics and assertions of [20-grid](20-grid.md).

    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
      work/1970-6/experiments/20-hex.cpp -o /tmp/firsthex
    /tmp/firsthex

A checked run on Apple Clang 16 passed all 142 panels. The code uses normalized derivatives through order eight by ordinary Taylor polynomial multiplication, division by coefficient matching, and square root by coefficient matching with positive constant term. Differentiation loses one order. Only orders through six are used for expressions involving two derivatives.

The elliptic sums use \(F=\sum c_j^*m^j,\ U=\sum c_j^*(2j+1)m^j/(2j+2)\), with \(c_j^*=(\binom{2j}j/4^j)^2\), by integrating powers of \(\sin t\) in the defining integral. On complex disks of radius .1 centered at any panel point,
\[
 |m|\le1.52^3(4.1)/(16\cdot1.48^3)<.28 .
\]
Cauchy's estimate for the terms from index 40 on, through normalized derivative eight, gives \(10^8(.28)^{40}/.72<2^{-44}\), the one-unit widening in the code.

To see the cancellation at zero, through degree three
\[
 \Omega^2=9/4-9z/4+3z^2/4-3z^3/32+O(z^4),\quad
 a=9-33z/4+19z^2/8-7z^3/32+O(z^4).
\]
Since \(P=a+O(z^4), T=\Omega^2/a+O(z^4)\) these give
\(l=1/2+z/24+z^2/96+13z^3/3456+O(z^4)\),
\(e=2-z^2/72-z^3/96+O(z^4)\).
Substitution gives \(A_*,B_*=O(z^4)\).

Each panel endpoint is \(j/100\) rounded down on the common grid. For each of the two tested expressions let \(f_j\) be its normalized derivative of order \(j\). On the first five panels the program proves \(f_4>0\) using midpoint values \(f_4,f_5\), enclosing \(f_6\) on the whole panel. At displacement \(d\) the enclosure is \(f_4+5df_5+15d^2 f_6\). The preceding cancellation proves the strict value sign for every positive point of these panels. On all remaining panels the program bounds the value by midpoint Taylor expansion through degree three with fourth derivative remainder over the entire panel. All intervals include their endpoints.

