# 1970-6 · All interactions in the first resonant disk down to frequency 1/2 · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · Candidate computer-assisted result extending [the first-order projection in 16-axis](16-axis.md). This concerns the equal first modes in [Le Brigant–Preston, §6](https://arxiv.org/pdf/2304.05674v3#page=16). The argument does not assume a finite angular truncation.

**Claim.** On the square torus let \(H=\cos x+\cos y\), \(X=\sin y\,\partial_x-\sin x\,\partial_y\), \(h=(X-i\omega)f\) with \(f\) smooth complex and \(1/2\le\omega<1\). Work in either cell with action \(I\), angular variable \(\phi\) increasing along the flow and angular speed \(g\). In the quarter-turn class of angular orders \(j\equiv1\pmod4\), the integral of
\[
 |\nabla h|^2-\operatorname{Re}(h\overline{Xf})
\]
over \(g>\omega\) is nonnegative **without any support assumption or boundary condition on the other orders**. This is the temporal Fourier integrand in [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6). Conjugation gives the counterpart for the opposite convention used in [16-axis](16-axis.md). The other classes and exterior of the disk require their own estimates.

## Projecting the inverse metric

Use the [angular metric of 20-schur, §1](20-schur.md). Write
\[
 \mathcal G=\begin{pmatrix}M&B_0\\ B_0&C_0\end{pmatrix},
 \quad M=|\nabla I|^2,\quad C_0=|\nabla\phi|^2,\quad
 M C_0-B_0^2=1,
\]
and let bars denote angular averages. Thus \(\overline M=A\), \(\overline{C_0}=C/(4z^2)\), with \(r=|H|/2, T=1/g, U=rT, z=U(T^2-U^2)=dI/d\log q\). The elliptic nome is \(q=e^{-2t}\). On each orbit
\[
 M\le M_*:=2(T^2-U^2)
\]
by \(|\nabla H|^2=2-\cos^2x-\cos^2y\le2(1-r^2)\). Denote the order-one coefficient of \(h\) by \(u\). For every other order in the class the potential multiplier is bounded by
\[
 \frac{jg}{jg-\omega}\le\mu j^2,\qquad
 \mu=\frac{2}{18+3T}.
\]
Indeed negative orders have \(|j|\ge3\), \(\omega/g\ge T/2\); positive orders have \(j\ge5\), \(\omega/g<1\). Thus we may subtract \(\mu|h_\phi|^2\) and restore \(\mu|u|^2\) before estimating the first potential. The modified metric
\(G=\mathcal G-\operatorname{diag}(0,\mu)\) is positive since \(1-\mu M_*>0\) on this disk, certified below.

For \(b=e^{-i\phi}(h_I,h_\phi)^{\mathsf T}\), Cauchy–Schwarz gives
\[
 \overline{b^*Gb}\ge\bar b^*\left(\overline{G^{-1}}\right)^{-1}\bar b,
 \qquad \bar b=(u',iu)^{\mathsf T}.
\]
Indeed subtract \(G^{-1}(\overline{G^{-1}})^{-1}\bar b\) from \(b\) inside the nonnegative quadratic form and expand. By reflection the averaged inverse is diagonal. Its first entry is
\[
 \overline{\frac{C_0-\mu}{1-\mu M}}
 =\frac{C}{4z^2}+\mu\overline{\frac{B_0^2}{1-\mu M}}
 \le \frac C{4z^2}+\frac{\mu\overline{B_0^2}}{1-\mu M_*}.
\]
The second entry obeys
\[
 \overline{\frac{M}{1-\mu M}}\le
 \frac A{1-\mu A}+\frac{\mu\overline{(M-A)^2}}{(1-\mu A)^2(1-\mu M_*)},
\]
by exact subtraction of the constant and linear terms at \(A\). These are upper bounds on the inverse, hence give lower bounds after inversion. Put
\[
 \begin{gathered}
 d=18+3T,\quad D=d-2A,\quad \Delta=d-2M_*,\quad
 V_A=\overline{(M-A)^2},\quad V_B=64 z^2 T^2\overline{B_0^2},\\
 X_*=64 z^2 T^2\Delta,\quad Y=16 C T^2\Delta+2V_B,\quad
 F=D\Delta+4V_A,\quad G_*=AD\Delta+2d V_A.
 \end{gathered}
\]
The angularly averaged density is therefore at least
\[
 E |u'|^2+\left(\frac F{G_*}-\frac g{g-\omega}\right)|u|^2,\qquad E=X_*/Y.
 \tag{1}
\]
In particular the term \(\mu|u|^2\) has been included in \(F/G_*\). No estimate on the higher-order radial derivatives is required at the boundary of this disk.

## The full variance sums

The metric moments in (1) are analytic series. For every \(j\ge1\), put \(a_j=\overline{M\cos(4j\phi)}\). The telescoping sum for \(a\) in [20-schur.md](20-schur.md) with shift \(4j\) gives
\[
 a_j=16j\operatorname{csch}(4jt)=32j q^{2j}/(1-q^{4j}),
 \qquad
 2z\overline{B_0\sin(4j\phi)}=\frac{T(a_j)_t-a_j T_t}{4jT}.
\]
The second identity follows by the same divergence formula there. The other moments vanish by reflections and quarter turns, and \(L=-T_t\). Hence Parseval gives
\[
 \begin{split}
 V_A&=2048\sum_{j,k\ge1}j^2 k q^{4jk},\\
 V_B&=2048\sum_{j,k\ge1}
 \left(16j^2 T^2 k(2k^2+1)/3-8j TL k^2+L^2 k\right)q^{4jk}.
 \end{split}
\]
In detail \(V_B=2\sum_{j\ge1}((T(a_j)_t+La_j)/j)^2\); the products at exponent \(4jk\) before the common factors use the pairs of odd numbers \(2l-1,2k-2l+1\) for \(1\le l\le k\), whose products sum to \(k(2k^2+1)/3\). The series converge locally absolutely for \(|q|<1\).

## Radial inequality

Put \(x=25(1-r)/21\). The following rational polynomial was chosen by numerical optimization, but only exact signs are used:
\[
 \beta=E/A+x^2(1446-6993x+48635x^2-81525x^3+55003x^4)/10000.
\]
Define
\[
 R=-(E g')'-2\beta g'-g,\qquad S=F/G_*-\beta^2/E-\beta'.
\]
It suffices to show
\[
 \Delta>0,\qquad R>0,\qquad R+(g-1/2)S>0. \tag{2}
\]
Indeed \(R+(g-\omega)S\ge0\) by interpolation, so \(w=(g-\omega)\exp(\int^I\beta/E)\) is positive on the inner disk and satisfies
\[
 -(Ew')'+(F/G_*-g/(g-\omega))w\ge0 .
\]
Substitution of \(u=w(u/w)\) into (1) gives nonnegative terms and the endpoint difference of \((\beta+Eg'/(g-\omega))|u|^2\). The order-one trace vanishes at the resonance since \(u=i(g-\omega)f_1\), while at the center \(u\to0\) and the multiplier stays bounded by \(E\le4z^2/C\le A=O(I)\), using the angular determinant inequality. This proves the desired integral inequality conditional on (2).

## Exact certificate of (2)

Run [the integer check](../experiments/20-inverse.py) with
```
python3 work/1970-6/experiments/20-inverse.py
```
Here \(T=(1+2\sum_{j\ge1} q^{j^2})^2\), so \(T<2\) implies \(q<103/500\) by the terms through \(q^4\) inside the square. Set
\[
 J=10000(21T)^6,\quad P_0=J(\beta-E/A),\quad
 V=Y A J,\quad W=X_*J+Y A P_0.
\]
In particular \(P_0\) is a polynomial in \(T,U\), and \(\beta=W/V\). Use \(d/dI=-(2z)^{-1}\partial_t\) with \(\partial_t=-2q\partial_q\). Clear denominators as follows:
\[
 \begin{split}
 R_*&=4z^3T^2Y^2 A J R/g\\
 &=X_* Y A J\big(TL z_t-z(TL_t+2L^2)\big)
 -((X_*)_tY-X_*Y_t)A J TLz\\
 &\quad +4z^2 W Y TL-4z^3T^2Y^2 A J,\\
 S_*&=2z X_* V^2 G_* S\\
 &=2z X_* V^2 F-2z Y W^2 G_*+X_*G_*(W_t V-W V_t),\\
 H_*&=R_*X_*A J G_*+z^2 T^2(2-T)S_*.
 \end{split}
\]
Thus \(H_*\) has the sign of \(R+(g-1/2)S\) when \(\Delta>0\), since the remaining denominators are then positive.

The program checks the first 1000 coefficients of \(\Delta,R_*,H_*\) by the integer polynomial method of [20-schur §3](20-schur.md), with first nonzero powers \(0,7,11\). After removing that initial power, use the integer multiplier \(2^{256}\) and replace the coefficient list \(b\) recursively by \(d_0=b_0\), \(d_j=b_j+\lfloor24d_{j-1}/5\rfloor\). Each step maintains nonnegative last coefficient. Thus the old polynomial dominates \((1-24q/5)\) times the new one on this interval by direct subtraction. All coefficients are nonnegative after \(1,4,23\) steps respectively, so the original normalized truncated polynomials are at least \((7/625)^{23}\), using their positive integer constant coefficients before scaling.

For the discarded analytic tails, at radius \(0.6\) the absolute series bounds give
\[
 |T|,|U|\le16,\quad |z|<10^4,\quad |A|,|C|<10^5,
 \quad |D|<10^6,\quad |\Delta|<3000,\quad |V_A|<10^7 .
\]
Here use \(\sum j^k x^j\le k!/(1-x)^{k+1}\) for \(k\ge1\). Each of the three series coefficients of \(T^2,TL,L^2\) in \(V_B\), summed absolutely there, is bounded by \(32768\sum j^6(0.6)^j<2\cdot10^{10}\) by grouping divisors. The derivative \(\partial_t\) costs at most a factor of 40 for radius loss \(0.05\) by Cauchy's estimate. At radius \(0.55\), \(|V_B|<10^{16}, |X_*|<10^{16}, |Y|<10^{17}, |F|<10^{10}, |G_*|<10^{15}, |J|<10^{20}, |P_0|<10^{23}, |V|<10^{42}, |W|<10^{46}\). At radius \(0.5\) a further differentiation and substitution give a common bound \(10^{170}\) on the three tested functions. Their normalized omitted tails are bounded by
\[
 10^{170}(500/103)^{11}(103/250)^{1000}/(1-103/250)<(7/625)^{23}.
\]
This verifies (2). All three integer checks passed. The proof leaves the exterior and the other quarter-turn characters to separate arguments. The next issue for this approach at smaller frequencies is the loss in replacing the inverse-metric moments by variance estimates.
