# [1970-6](../../../catalog/1970/1970-6.json) · One real nome fixes the normalized period data

29 December 2026. **Candidate identity**, auxiliary to the triangular first eigenvalue problem. In the notation of [20-signed](20-signed.md), it reduces the period at prescribed phase to a cubic. No sign conclusion on harmonic outputs follows alone.

Let \(E\) vary over the regular orbits of the three equal waves \(H=\sum\cos u_j\), with \(\sum u_j=-\phi\) modulo \(2\pi,\ |\phi|<\pi/2\). Put \(l=\cos\phi,\ d=\sqrt3/2,\ \Omega=2\pi/P\) for the physical angular speed with unit spatial wave vectors, and \(q=ab\in(-1,1)\) for the signed nome of 20-signed. Define
\[
 A=\sum_{m\in\mathbb Z}(-q)^{m^2},\qquad B=\sum_{m\in\mathbb Z}(-q)^{3m^2}.
\]
With \(\delta=1\) on the hexagon and \(-1\) in each triangle,
\[
 C=\frac E\Omega=\delta(3B^3/A-A^3/B),\qquad
 D=\frac{E+l}{\Omega^3}=\delta\frac4{27}(9B^4-A^4)A^5/B^3.
 \tag{1}
\]
In particular \(l=D\Omega^3-C\Omega\). The choice among possible positive roots must respect the polygon.

## Proof

First specialize to the symmetric hexagon. By the identification \(a=-b=e^{-\tau}\) in [20-signed](20-signed.md) in the notation of [20-position](20-position.md), \(q=-e^{-2\tau}\). Equation (2) of [20-physical](20-physical.md) gives

\[
 \sqrt{2E+3}=3B^2/A^2,\qquad\Omega=3B/(2A^3).
\]
Substitution proves (1) on an interval of negative \(q\).

The Weierstrass invariants in 20-signed show that
\[
 I=C^4-6CD,\qquad J=C^6-9C^3D+27D^2/2
\]
are functions of \(q\) alone and analytic for \(|q|<1\). Indeed
\(g_2/\Omega^4=4I/3,\ g_3/\Omega^6=-8J/27\)
are invariants of the period lattice rescaled by \(\Omega\). The generators of this lattice are \((\sqrt3/4)(2\pi,\eta+iB_0)\) where \(q=e^{i\eta-B_0}\), in the notation of (2) of 20-signed. The usual absolutely converging sums of reciprocal fourth and sixth powers are single-valued holomorphic functions of \(q\ne0\) since adding \(2\pi\) to \(\eta\) leaves the lattice fixed. They stay bounded at zero by summing horizontally first (row \(m\ne0\) contributes \(O((|m| B_0)^{-3})\) in absolute value for \(B_0\ge1\)). Thus both are analytic there by removable singularities. The expressions on the right of (1) are real analytic on \((-1,1)\) by positivity of the theta sums (for positive \(q\), use Poisson summation of the Gaussian). Inserting them in \(I,J\) gives exactly the same functions by continuation from the symmetric hexagon, since replacing both signs has no effect.

At the symmetric elliptic centers \((C,D)\) tend to \(\delta(2,32/27)\), by the speeds \(3/2,3/4\) and energies \(3,-3/2\), and \(q\to0\) by 20-position. The Jacobian determinant of \((I,J)\) at either pair equals \(-2048/9\). Local uniqueness therefore gives (1) for orbits on an open set near each symmetric center, by continuity at regular orbits.

To continue to all regular orbits in each cell, \(P\) and the \(U_j\) of 20-signed are analytic in the two parameters by regular return of the analytic flow, starting at the simple extremum on the reflection line. This also holds on a regular orbit sharing an energy value with a critical point in another cell. Put
\[
 t=U_1/\sqrt3=(a-b)/(1-q),\qquad r=-2U_2/U_1=(a+b)/(1+q).
\]
Then \(q\) is the unique solution in \((-1,1)\) of
\(r^2(1+q)^2-t^2(1-q)^2=4q\). Indeed its quadratic roots are reciprocal, or the equation is linear since \(|r|,|t|<1\); the selected root is simple and analytic. This argument also covers \(q=0\), using the limiting formulas of 20-signed. The regular parameters on each of the three disks form a connected region between the graph energy and the center value. Thus (1) extends throughout.

## A direct coefficient rule

Let \(Z=\exp(iu_1),\ \zeta=e^{2\pi i/3}\). Write \(Z_n=\langle Z e^{in\theta}\rangle\). Put
\[
 W_{-n}=W_n=i\frac{a^n\zeta^n-b^n\zeta^{-n}}{1-q^n},\quad n>0,
 \qquad W_0=\frac{-iW_1-\sum_{j\ne1}jU_j W_{1-j}}{U_1}.
\]
Then \(Z_n=R W_n,\ R=-\delta\,2\Omega/d\). In particular one can also recover the speed from \(|R|^{-2}=\sum |W_n|^2\), and the phase from \(Z(0)Z(2\pi/3)^2=e^{-i\phi}\).

Indeed the equation for the first phase gives
\[
 (dZ/d\theta)^2
 =\frac{d^2}{4\Omega^2}
 [Z^4-4(E+e^{i\phi})Z^3+(4E^2-6)Z^2-4(E+e^{-i\phi})Z+1].
\]
The two simple poles of \(Z\) per period cell have residues \(\pm2\Omega/d\) by the leading term and the vanishing residue sum. They are precisely the poles of \(du_1/d\theta\) with residue \(i\) in 20-signed. After the same signed convention as there, their exponentiated positions in the strip are \(a\zeta,\ b\zeta^{-1}\). Integrating \(Z e^{in\theta}\) around the cell gives \(Z_n=R W_n\) for one of the two residues \(R\), and \(Z'=iu_1'Z\) gives the zeroth coefficient by using order one.

To fix the sign, \(\Im Z_1/U_1=-R/(2\sqrt3)\). By continuity the quotient has constant sign on each disk family since \(U_1>0\) and \(\Omega>0\), also through \(q=0\) by the limiting value. Near the symmetric centers its sign is that of the derivative of \(\sin u\) at the limiting phase \(0,\pm2\pi/3\), respectively. This follows by integration by parts using monotonicity of \(u_1\) on \((0,\pi)\). This proves the stated choice of \(R\).

## A monotone inversion for fixed energy

A convenient way to avoid choosing a cubic branch is to prescribe energy first. Put \(r=(A/B)^4\). Then
\[
 \frac E{\sqrt[3]{E+l}}
 =\sqrt[3]{27/4}\ \frac{3-r}{[r^2(9-r)]^{1/3}}\qquad(0<r<9)
\]
using real cube roots. The right side decreases strictly from \(+\infty\) to \(-\infty\) since, after clearing positive factors in its derivative, the numerator is
\(-3r(9-r)-2(3-r)(9-r)+r(3-r)=-54\).
The ratio \(r\) decreases strictly from 9 to 0 as \(q\) increases from \(-1\) to 1. For positive \(q\), use the [Jacobi product, DLMF 20.5.4](https://dlmf.nist.gov/20.5.E4) for \(A/B\), leaving the factors \((1-q^n)^{1+\boldsymbol1_{n\text{ odd}}}\) for \(n\ge1,\ 3\nmid n\). For negative \(q=-e^{-t}\), put
\(\Theta(t)=\sum e^{-tn^2},\ m(t)=-t\Theta'(t)/\Theta(t)\). The logarithmic derivative of \(A/B\) in \(\log t\) is \(m(3t)-m(t)<0\). Indeed \(m\) decreases since for \(t\ge\pi\) the Gaussian distribution on integers gives \(m'=\mathbb E(n^2)-t\operatorname{Var}(n^2)\le\mathbb E(n^2)(1-t(1-\mathbb E(n^2)))<0\) using \(\mathbb E(n^2)<.1\) by geometric summation. For smaller \(t\), Poisson summation gives \(m(t)=1/2-m(\pi^2/t)\) and the same derivative sign, also giving the stated endpoint at \(q=-1\).

