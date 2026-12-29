# 1970-6 · The full first quarter-turn character above frequency 2/5 · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · Candidate computer-assisted result on the equal first modes in [Le Brigant–Preston §6](https://arxiv.org/pdf/2304.05674v3#page=16). This strengthens [the one-coefficient projection](20-inverse.md). It allows arbitrary interactions, including infinite series, inside one symmetry class.

**Claim.** On the square torus take \(H=\cos x+\cos y\), \(X=\sin y\,\partial_x-\sin x\,\partial_y\), \(h=(X-i\omega)f\), with \(f\) a smooth complex spatial stream. On either cell use \(I\) for enclosed area divided by \(2\pi\), \(\phi\) increasing in flow direction, \(g\) the angular speed, and \(u_j\) the coefficient of \(e^{ij\phi}\) in \(h\). As before the cell's temporal index divided by \(2\pi\) is
\[
 \int\left(\overline{|\nabla h|^2}-\sum_j\frac{jg}{jg-\omega}|u_j|^2\right)dI
\]
by [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6), with a bar for angular average. Restrict to \(j\equiv1\pmod4\), a separate class by quarter-turn symmetry. For \(2/5\le\omega\le37/50\) the integral is nonnegative. The companion estimate [16-axis](16-axis.md) deals with higher frequencies, with the conjugate convention for time and angle. At negative frequencies conjugate the angular orders. Other characters in this frequency band and lower frequencies are separate questions.

The new part of the proof is a positive lower bound in the inner disk \(g>\omega\), namely
\[
 \tfrac15 |u_{-3}(I_1)|^2+\tfrac3{25}|u_5(I_1)|^2,
 \qquad g(I_1)=\omega. \tag{1}
\]
No condition is imposed at \(I_1\) beyond \(u_1=i(g-\omega)f_1\), hence \(u_1(I_1)=0\). The outer region uses [19's positive-order comparison](19-exterior.md) and the negative-order argument in §5 below.

## 1. A lower bound using six coefficients

Use the [elliptic notation](20-schur.md) and [inverse projection](20-inverse.md). Thus \(r=|H|/2\), \(r'=-g/2\), \(T=1/g, U=rT, z=U(T^2-U^2)\), \(q=e^{-2t}\), \(d/dI=-(2z)^{-1}\partial_t\). Primes denote action derivatives until §5. The metric in gradient coordinates is
\(\mathcal G=\left(\begin{smallmatrix}M&B_0\\B_0&C_0\end{smallmatrix}\right)\)
of determinant one, where \(M\le M_*=2(T^2-U^2)\).

Write \(b=(h_I,-i h_\phi)^{\mathsf T}\). Keep its three two-component Fourier coefficients at orders \(1,-3,5\):
\[
 x=(u_1',u_1)^{\mathsf T},\qquad y_j=(u_j',j u_j)^{\mathsf T}\quad(j=-3,5),\qquad y=(y_{-3},y_5)^{\mathsf T}
\]
with the last notation denoting stacking. Set \(d=1/49\). For all other orders in the class the subtracted multiplier is at most \(d j^2\), since \(j\le-7\) or \(j\ge9\) and \(0<\omega/g<1\). Therefore first subtract \(d|h_\phi|^2\) everywhere, then restore \(d\) on the second entry of each retained coefficient.

The modified metric on \(b\) is \(G=\left(\begin{smallmatrix}M&i B_0\\-i B_0&C_0-d\end{smallmatrix}\right)\). It is positive since \(D=49-M_*>0\), verified below. Its inverse has the matrix upper bound
\[
 G^{-1}\le
 \begin{pmatrix} C_0&-i B_0\\i B_0&M\end{pmatrix}+
 \frac1D\begin{pmatrix}B_0^2&-iB_0 M\\ iB_0M&M^2\end{pmatrix}=:W(\phi)
\]
by replacing the exact denominator \(49-M\) in the rank-one term. Let \(\mathcal W\) have two-by-two blocks \(\overline{W(\phi)e^{i(k-j)\phi}}\) for rows and columns indexed in order \(1,-3,5\). Then
\[
 \overline{b^*Gb}\ge (x,y)^*\mathcal W^{-1}(x,y).
\]
Indeed for an arbitrary vector-valued trigonometric polynomial \(a\) supported at those three orders, the right side of \(\overline{b^*Gb}\ge2\operatorname{Re}\overline{a^*b}-\overline{a^*Wa}\) can be maximized over its six coefficients. This estimate uses the full metric, without setting the other Fourier coefficients of \(h\) to zero.

## 2. Total derivatives and boundary values

Set \(\ell=-(1-r)^3\), \(c_{-3}=-1/5, c_5=-3/25\). Add to the integrand the derivative of
\[
 \sum_{j=-3,5}\left(2\ell\operatorname{Re}(u_1\overline{u_j})+c_j |u_j|^2\right).
\]
At the center all three coefficients vanish by continuity. The value at \(I_1\) is the negative of (1), so it suffices to prove that the modified integral is nonnegative. Overestimate the potentials for orders \(-3,5\), divided by \(j^2\), by \(\mu_{-3}=5/(45+6T)\), \(\mu_5=1/20\) respectively, using \(2/5\le\omega<g\). Define
\[
 B_j=\begin{pmatrix}0&\ell/j\\\ell&\ell'/j\end{pmatrix},\quad
 N_j=\begin{pmatrix}0&c_j/j\\c_j/j&d-\mu_j\end{pmatrix},\quad
 B=(B_{-3}\ B_5),\quad N=\operatorname{diag}(N_{-3},N_5).
\]
Except for the first potential \(g|u_1|^2/(g-\omega)\), a lower bound is now
\[
 (x,y)^*\mathcal W^{-1}(x,y)+2\operatorname{Re} x^*B y+y^*N y+d|u_1|^2.
\]

Put \(\mathcal Z=\mathcal W+\operatorname{diag}(0_{2\times2},N^{-1})\). We check that the leading determinant of order four is negative and the determinant of order six positive. These signs imply the quadratic part in \(y\) is positive definite. In detail, let \(C\) be the Schur complement in \(\mathcal W\) of the top two-by-two block. The quadratic part is \(C^{-1}+N\). Adding just \(N_{-3}\) to the first two coordinates of \(C^{-1}\) gives determinant ratio \(\det N_{-3}\det(C_{11}+N_{-3}^{-1})>0\) by the four-row sign. It can introduce at most one negative eigenvalue since \(N_{-3}\) has exactly one. Thus the new matrix is positive definite. Adding \(N_5\) gives total determinant ratio \(\det N\det(C+N^{-1})>0\) by the six-row sign, and the same argument applies.

Minimizing in \(y\) therefore yields the real symmetric matrix
\[
 \mathcal H=\operatorname{diag}(0,d)-BN^{-1}B^{\mathsf T}
 +\mathcal L^{\mathsf T}\mathcal Z^{-1}\mathcal L,
 \qquad \mathcal L=\binom{\mathbf1_2}{-N^{-1}B^{\mathsf T}}.
 \tag{2}
\]
For instance if \(p=\mathcal W^{-1}(x,y)\), stationarity gives \(p_y=-Ny-B^{\mathsf T}x\), so \(\mathcal Z p=\mathcal Lx\); substitution gives (2). Reality follows from reflection of the even diagonal and odd off-diagonal metric entries with the indicated imaginary factors.

## 3. Radial comparison

Write \(\mathcal H=Y^{-1}\left(\begin{smallmatrix}X_*&Z\\Z&F\end{smallmatrix}\right)\), \(E=X_*/Y\) with \(Y>0\) as below. We check \(E>0\). Write \(a=1-r\) and
\[
 \beta=1+\frac{a^2}{100000}
 (-23013+389511 a-1694918a^2+3623766a^3-3892789a^4+1628515a^5).
\]
As in [20-inverse §3](20-inverse.md) set
\[
 R=-(Eg')'-2\beta g'-g,\qquad
 S=F/Y-\beta^2/E-\beta'-(Z/Y)'.
\]
It suffices to check \(R>0\), \(R+(g-2/5)S>0\). Indeed \(R+(g-\omega)S\ge0\) by interpolation. The comparison function \(w=(g-\omega)\exp(\int^I\beta/E)\) gives
\[
 -(Ew')'+(F/Y-(Z/Y)'-g/(g-\omega))w\ge0 .
\]
Completing the square with \(u_1/w\) leaves the endpoint difference of
\((Z/Y+\beta+Eg'/(g-\omega))|u_1|^2\). At the center \(Z/Y=O(1), E=O(q)\) by the series check. At resonance all coefficients are smooth except for the explicit simple pole canceled by \(u_1\). Thus the difference vanishes. All radial integrations can be done first on compact subintervals, with the indicated endpoint terms then taken to the limit.

## 4. Integer verification of the six signs

Run [20-disk.py](../experiments/20-disk.py) from the repository root with
```
python3 work/1970-6/experiments/20-disk.py
```
It uses integer arithmetic only. The radial polynomial was chosen after numerical optimization, which is not used in verification. Since \(g>2/5\) gives \(T<5/2\), the terms through \(q^4\) in \(\theta_3\) yield \(q<57/200\).

### Matrix entries

Put \(V=4T, \alpha=2zV, L=-T_t\). For \(j>0\) let \(s_j=\operatorname{csch}(4jt)=2q^{2j}/(1-q^{4j})\). The cosine moments of \(M,4z^2 C_0\) at frequency \(4j\) and sine moment of \(\alpha B_0\) are
\[
 A_j=16j s_j,\quad
 C_j=2A s_j\coth(4jt)-16j s_j(1+2s_j^2),\quad
 B_j^*=16(T\partial_t s_j+L s_j).
\]
Here \(A=\overline M\); use \(A_0=A,C_0^*=4z^2\overline{C_0}, B_0^*=0\) for zero moments. These formulas follow by replacing the shift four with \(4j\) in the telescoping calculation of [20-schur §1](20-schur.md), and using the corresponding Fourier moment of \(\Delta I\). In particular the telescoping difference sums to \(4j\). Only moments through frequency eight are needed for the matrix entries, but the three products \(M^2, (\alpha B_0)^2, \alpha M B_0\) require full convolutions.

For example the cosine moment of \(M^2\) at \(4w\) for \(w=1,2\) is
\[
 2A A_w+2\sum_{j\ge1} A_j A_{j+w}+\mathbf1_{w=2} A_1^2.
\]
For the sine series squared the same formula uses zero mean and a **minus** sign on the last term. For the sine moment of the mixed product use
\[
 A B_w^*+\sum_{j\ge1}(A_j B_{j+w}^*-A_{j+w}B_j^*)+\mathbf1_{w=2} A_1B_1^*.
\]
The zero moments are given by Parseval and oddness. In the implementation, each pair \(i=2j(2l+1), k=2(j+w)(2p+1)\), \(l,p\ge0\), contributes factors \(32j q^i,32(j+w)q^k\) for the two A terms and \(32(L-2iT)q^i,32(L-2kT)q^k\) for the B terms. Thus the finite loops compute all coefficients below the chosen degree, without truncating the angular metric before forming products.

Let \(h_*=45+6T, p_1=49 h_*, p_2=8820, p=p_1p_2\). The inverses of the two \(N_j\) have bottom-right zero, off-diagonals \(15,-125/3\) respectively, and upper-left entries
\[
 225(245-h_*)/p_1,\qquad 15625\cdot29/p_2.
\]
Define
\[
 K=\operatorname{diag}(\alpha,1,\alpha p_1,1,\alpha p_2,1),\quad
 \mathcal M= D K\mathcal Z K,\quad
 J=90 T^3,\quad \mathcal B=J K\mathcal L,
 \quad Q_0=49p J^2(\operatorname{diag}(0,d)-BN^{-1}B^{\mathsf T}).
\]
For the \(\mathcal W\) part the cosine moments before the extra factors \(p_i\) come from \(D V^2 C_j\) plus the square of the scaled sine series for radial-radial entries, and \(D A_j\) plus the cosine moments of \(M^2\) for angular-angular entries. The radial-angular entry at row order \(j\) and column order \(k\) uses the sine moment of \(\alpha B_0(D+M)\) multiplied by \(\operatorname{sgn}(k-j)\). The signs follow from \(-i\overline{B_0 e^{i(k-j)\phi}}\). Also
\(J\ell=-90(T-U)^3\), \(J\ell'=-135(T-U)^2\).
These scalings make the matrix coefficients integral.

Let \(d_4,d_6\) be leading determinants of \(\mathcal M\). The scalings preserve their signs. Set \(Y=49p J^2 d_6\). Writing \(b_i\) for column \(i\) of \(\mathcal B\), the numerator matrix in (2) has entries
\[
 (Q_0)_{ij}d_6-49p D\det
 \begin{pmatrix}\mathcal M&b_j\\ b_i^{\mathsf T}&0\end{pmatrix}.
\]
The program forms determinants by ordinary last-row expansion and checks agreement of both off-diagonal expressions as well as the vanishing orders required at the center.

### Radial signs and power-series bounds

Write \(B_0^\#=100000 T^7\) and \(W_*=B_0^\#\beta\); abbreviate \(B_0^\#\) as \(P\) here. Clearing positive factors and using \(\partial_t=-2q\partial_q\) gives
\[
 \begin{split}
 R_*&=4z^3 T^2Y^2 P R/g\\
 &=X_*Y P(TL z_t-z(TL_t+2L^2))
 -((X_*)_tY-X_*Y_t)P T L z\\
 &\quad +4z^2 W_*Y^2TL-4z^3 T^2 Y^2P,\\
 S_*&=2zX_*Y^2P^2 S\\
 &=2zX_*Y P^2 F-2z W_*^2 Y^3
 +X_*Y^2((W_*)_tP-W_*P_t)
 +X_* P^2(Z_tY-ZY_t),\\
 H_*&=5 X_* P R_*+2z^2 T^2(5-2T)S_* .
 \end{split}
\]
In particular \(H_*\) has the sign of \(R+(g-2/5)S\).

The script checks \(D,-d_4,d_6,X_*,R_*,H_*\) with first nonzero powers \(0,4,6,7,16,23\) and positive integer leading coefficients. Retain powers below 2200, remove the initial power and multiply coefficients by \(2^{128}\). Apply the [coefficient comparison](20-schur.md) with \(b_i\) replaced successively by \(b_i+\lfloor7 b_{i-1}/2\rfloor\) for increasing \(i\) starting at one. The last coefficient stays nonnegative after each pass, so the old polynomial is at least \((1-7q/2)\) times the new polynomial by subtraction. After \(1,2,3,2,3,30\) passes respectively all coefficients are nonnegative. Dividing by the initial scaling, each normalized truncated polynomial is at least \((1/400)^{30}\).

For detail on discarded tails, the following conservative absolute bounds suffice. At radius \(0.75\), \(|T|,|U|\le49, |z|<2.4\cdot10^5, |D|<10^4, |\alpha|<10^8\), and \(|A|<5000, |4z^2\overline{C_0}|<10^6\) by the original series bounds \(32\sum n^2 |q|^n,32\sum n^4 |q|^n\). Also \(\sum_{j\ge1}|A_j|<140\) by \(47\sum j(9/16)^j\), and \(|C_1|,|C_2|<10^7\) by the displayed formulas. The derivative \(\partial_t\) costs at most 100 for a radius loss of \(0.02\) by Cauchy's estimate. At radius \(0.73\), \(\sum |B_j^*|<10^7\) by the same absolute series majorants and differentiation. Thus the first three moments of each product are bounded by the products of the corresponding absolute series sums.

On radius \(0.73\), \(p_1,p_2\) have magnitude below \(10^5\); the two first-entry numerators in \(N_j^{-1}\) have magnitude below \(10^6\). By substitution every entry of \(\mathcal M\) is bounded by the product of row and column weights \(10^{16}\) on radial indices and \(10^5\) on angular indices. One can use weight \(10^8\) for a border: \(|J|<1.1\cdot10^7\), \(|J\ell|,|J\ell'|<10^8\), so the radial and angular border entries are below \(10^{24},10^{13}\). Thus the six-row and seven-row determinants are below \(10^{129},10^{147}\) respectively by the permutation formula. The entries of \(Q_0\) are below \(10^{32}\), giving \(|X_*|,|Y|,|Z|,|F|<10^{165}\). Since \(|P|<10^{18}\), \(|W_*|<10^{23}\), one further differentiation and substitution gives a common bound \(10^{650}\) for the six tested functions on radius \(0.70\). Consequently every normalized omitted tail has absolute value at most
\[
 10^{650}(200/57)^{23}(57/140)^{2200}/(1-57/140)<(1/400)^{30}.
\]
This completes the inner estimate (1).

## 5. Exterior estimates

Use the sharp frame of [16-axis](16-axis.md) and its notation in this section only. Thus \(K=K_0/g\), \(K_0=\pi/2\), \(E=-r K_r\), \(m=Kr/E\), and \(dI=2m\,dK/K_0\). Primes now denote \(K\)-derivatives. The full Dirichlet energy over \(K\ge K_1=K_0/\omega\) dominates the sum of
\[
 \int_{K_1}^\infty (R|u_j'|^2+j^2 T|u_j|^2)\,dI,
 \quad R^{-1}=2r^2/((1-r^2)E^2)+2/K^2,
 \qquad T=K_0^2/(2(1-r^2)K^2).
\]
This follows from a pointwise frame estimate, so the lower endpoint may be arbitrary. The order-one potential is nonpositive on the exterior. By [19-exterior](19-exterior.md) the other positive orders cost at most \(0.105 |u_5(I_1)|^2\) in total above their diagonal energies. The remaining terms are \(j=-l\), \(l=3,7,11,\ldots\), with multiplier \(lK_0/(lK_0+\omega K)\).

As in [19-negative](19-negative.md), complete the square \(R|u_j'-B u_j/R|^2\). For bounded piecewise smooth continuous \(B\), the resulting lower potential is
\[
 l^2T-B^2/R-B'-(m'/m)B,
\]
at boundary cost \(2m(K_1)B(K_1)|u_j(K_1)|^2/K_0\). The upper endpoint term is zero since \(u_j\) is bounded and \(m\to0\). We use \(-m'/m\ge1-1/K\), from \(E\le1\) and \(E_r\le0\), and \(E\ge\pi/4, K\sqrt r\le K_0\) as in [the period estimates](16-resolvent.md).

For \(l\ge7\) choose \(B=(l/7)(1-K_1/K)\), with zero boundary cost. After dividing by \(l/7\), the adverse multiplier is at most \(11/(11+0.4K)\). The favorable expression dominates
\[
 46/K^2+(1-K_1/K)(1-1/K).
\]
Indeed \(2r^2K^2/E^2\le8\), \(49K_0^2/2>60\), and the costs from \(2/K^2\) and \(B'\) are at most \((2+3.93)/K^2\) at \(l=7\); larger \(l\) increase the favorable quadratic part after division. For \(K\le9\) this bound exceeds one, using \(K_1<3.93\). For \(K\ge9\) it is at least \(1-4.93^2/(4\cdot46)>11/(11+3.6)\).

For \(l=3\) choose \(c=2.55\), \(B=\max(0,1-c/K)\). For \(K\le c\) already \(9T\ge11.1/K^2>1\). For \(K\ge c\), use
\[
 r\le e^{K_0-K}\le4.82 e^{-K}<0.38,\qquad E\ge0.90.
\]
The first bound follows by integrating \(E\le1\), and for the second use the positive binomial series for the integral defining \(E\) in [16-resolvent](16-resolvent.md), retaining
\(E\ge(\pi/4)(1+z/8+3z^2/64+25z^3/1024)\) with \(z=1-r^2\). Consequently
\[
 \frac{2m B}{K_0}\le\frac{9.64 e^{-c-1}}{1.57\cdot0.90}<1/5,
 \qquad
 \frac{2r^2 B^2}{(1-r^2)E^2}\le
 \frac{2(4.82 e^{-c-1}/c)^2}{(1-0.38^2)\,0.90^2}<0.01,
\]
since \((K-c)e^{-K}\le e^{-c-1}\). The exponential bounds here follow, for example, by the Taylor series through degree 20 with a geometric upper tail. It remains to check
\[
 \frac{8.55-2(1-c/K)^2}{K^2}
 +(1-1/K)(1-c/K)-0.01-\frac{4713}{4713+400K}>0 .
\]
Call the polynomial obtained by multiplying by \(K^4(4713+400K)\) \(p(K)\). For an exact check, the coefficients in ascending powers of \(p(4.9+x)\) are bounded below by \((9152,11209,109063,53232,8234,396)\). Those of \((1+x)^5p((2.55+4.9x)/(1+x))\) are bounded below by \((117032,616757,1049534,588457,19419,9152)\). These two substitutions cover the required half-line for \(x\ge0\). This completes the exterior comparison, with cost below (1).

**Verification and remaining scope.** The algebraic signs for the inner disk passed the exact script. The outer argument also depends on the separate sharp frame and positive-order exterior certificates linked above. A preliminary numerical implementation of the inner comparison used the wrong sign in the second block of \(\mathcal L\) and an extra factor of \(T\) in \(J\ell'\); both discrepancies were found by comparing the expanded matrix to direct angular quadrature and were corrected before the final integer checks. The proof is restricted to one character. The other first-order character and the class containing both second orders do not follow by complex conjugation alone at the same positive temporal frequency.

## 6. Strictness and the trace domain

For use in [18-merge](18-merge.md) and [18-angle-scale](18-angle-scale.md), the same result holds **strictly** for a nonzero \(H^1\) cell output in this character with all regular resonant coefficients vanishing on their circles. The output need not be presented as \((X-i\omega)f\).

Indeed, at the center each fixed nonzero order has finite
\(\int (I|u_j'|^2+|u_j|^2/I)\,dI\) by the nonsingular polar metric comparison, or by the sharp diagonal frame in §5 near \(K=\pi/2\). Here \(I\asymp K-\pi/2\) with derivative bounded above and below. Thus in \(-\log I\) it belongs to \(H^1\) on a half-line and tends to zero. At each ordinary resonance the zero trace implies \(|u_j(K)|^2/|K-K_j|\to0\) by Cauchy–Schwarz on the local derivative. In §5 one can drop the upper endpoint term \(m B|u_j|^2\) for negative orders since \(B\ge0\), or take a sequence tending to infinity on which it vanishes by integrability. These observations justify the integrations on compact annuli with endpoint limits. No trace at the separatrix is required for this cell estimate.

The inner unretained multipliers are strictly below \(j^2/49\) for \(g>\omega\). For order one the radial remainder is strictly positive on the open disk by the two strict signs \(R>0,\ R+(g-2/5)S>0\) and interpolation. With \(u_1=0\) the remaining retained block in §2 is positive definite. Thus equality after charging (1) forces the entire inner output to vanish. In the exterior [19-exterior](19-exterior.md) gives strictness for \(5,9,\ldots\), the negative-order inequalities of §5 are strict, and the potential for order one is favorable. All adverse contributions can be summed by the same comparisons with finite gradient energy and the two finite boundary charges. Equality therefore also forces vanishing in the exterior. A divergent favorable contribution would only increase the form.
