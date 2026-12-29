# [1970-6](../../../catalog/1970/1970-6.json) · A quantitative center removal

29 December 2026. **Auxiliary candidate estimate** for the equal triangular triple at \(0\le\phi\le10^{-22}\), sharpening the center argument of [18-phase](18-phase.md). Normalize the center speed to one and use its conventions, conjugating and changing sign where necessary. Write \(D_0\) for the ordinary disk Dirichlet integral in the area polar coordinates \(r,\theta\), and \(D\) for the physical one. All integrals can use the same fixed area normalization. Let \(0<R\le10^{-100}\), \(n\ge1\) with interior resonance \(n\Omega(R)=\omega\). On this disk write \(h=v e^{in\theta}+g\), with \(v(R)=0\) and \(g\) orthogonal to this order on every circle. Then
\[
 D(h)-\int\frac{\Omega(r)}{\Omega(r)-\Omega(R)} |v|^2\,dA
 \ge (1-10^6R)D(g)+R^8D_0(v e^{in\theta}).                    \tag{1}
\]
In particular \(g\) can be continued by \(h\) across \(R\). This estimate concerns one order regardless of any other resonant zeros.

## Constants near the center

Use the normalized stream from 18-phase
\[
 H_c(z)=\frac23\sum_{j=1}^3(\cos(e_j\cdot z)-a\sin(e_j\cdot z)),\qquad
 a=\tan b,\qquad |a|\le2 .
\]
Here \(e_j\) are the three equiangular unit covectors, starting at the positive horizontal direction, and \(b\) is the common physical wave phase at the center. For the angular origin take zero on its reflection axis. The area coordinate map \(z=z(r,\theta)\) into the complex physical plane has expansion
\[
 z=r e^{i\theta}+\frac{a r^2}{12}e^{-2i\theta}
                 -\frac{r^5}{11520}e^{-5i\theta}+\mathcal E,\qquad
 |\mathcal E|\le 10^{70}(|a|r^3+r^6).                           \tag{2}
\]
The error holds also after any combination of up to four \(r\partial_r,\partial_\theta\) derivatives. The normalized speed is even analytic in \(r\).

Here are details to make the constants explicit. Put
\[
 F(\rho,\beta)=2(2-H_c(\rho e^{i\beta}))/\rho^2,\quad
 t=\rho\sqrt F,\quad r^2=\langle\rho(t,\beta)^2\rangle_\beta,
 \qquad \theta=\int_0^\beta \frac{\rho\rho_t}{r r_t}\,d\beta' .
\]
Complexify the scalar variables in these formulas, using \(\rho\cos(\beta-\arg e_j)\) in the plane products. On \(|a|\le4,\ |\Im\beta|\le.4,\ |\rho|\le10^{-3}\) the Taylor series gives \(|F-1|\le30|\rho|\) since each cosine direction has modulus below 2 and the linear terms sum to zero. Rouché's theorem on \(|\rho|=2|t|\) gives the unique small inverse for \(|t|\le10^{-4}\) and \(|\rho/t-1|\le100|t|\). Cauchy on \(|t'-t|=|t|\) gives \(|\rho_t-1|\le400|t|\) for \(|t|\le 10^{-5}\). Thus
\[
 |r/t-1|\le300|t|,\quad |r r_t/t-1|\le600|t|,\quad
 |\rho\rho_t/(r r_t)-1|\le1500|t| .
\]
These are analytic for the branches tending to one. Since the angle integrand has mean one, \(|\theta-\beta|\le 1.2\cdot10^4|t|\) by integrating over one period and the imaginary displacement. Again by Rouché, for \(|r|\le10^{-7},\ |\Im\theta|\le.2\), inversion gives \(|t|\le2|r|\) then \(|\beta-\theta|<.01\). The speed is \(t/(r r_t)\), even by shifting \(\beta\) by \(\pi\) and negating \(t,\rho\). The map \(z=\rho e^{i\beta}\) has modulus at most 1 throughout this domain.


The first nonradial term of \(H_c\) is \(a\rho^3\cos(3\beta)/12\) when \(a\ne0\), and \(-\rho^6\cos(6\beta)/11520\) when \(a=0\), by the trigonometric powers. In general a first term \(d_m\rho^m\cos(m\beta)\) gives \(d_m r^{m-1}\cos(m\beta)\) in \(\rho-r\) and \(d_m r^{m-2}\sin(m\beta)\) in \(\theta-\beta\), by the displayed construction and zero angular average. This yields the two coefficients of (2). For each subsequent degree \(j\), bound the coefficient at \(a=0\) by \(10^{7j}\) and the difference from zero parameter by \(|a|10^{7j}\) by Cauchy in \(a\). Angular differentiation costs at most \(4!\cdot10^4\) and scaled radial differentiation at most \(j^4\). Summing from degrees 6 and 3 respectively proves (2).

Put \(e=a^2 r^2+r^8,\ A=\langle |z_\theta|^2\rangle/r^2,\ G=\langle |z_r|^2\rangle\). As in 18-phase,
\[
 \begin{split}
 \|M-\mathrm{Id}\|&\le 100\sqrt e,\qquad |G-1|\le10^6 e,\\
 A&=1+a^2 r^2/24+30r^8/11520^2+E_A,\qquad
 |(r\partial_r)^j E_A|\le10^{80} r e\quad(0\le j\le2).
 \end{split}                                                       \tag{3}
\]
Here \(M\) is the physical Dirichlet matrix in the polar derivative frame. For the first bound use the columns \(z_r,z_\theta/r\) and their determinant one. For the expansion, \(A-1=\sum_m m(m-1)|z_m|^2/r^2\) exactly in angular Fourier coefficients by signed area. This kills the leading frequency and distinct displayed corrections in (2) have no mixed product. For the error bound use \(|m(m-1)|\le2m^2\), Cauchy and the derivative estimates on \(\mathcal E/r\), at most \(10^{72}r\sqrt e\) including one angular and up to two scaled radial derivatives. The explicit corrections divided by \(r\) have corresponding derivatives bounded by \(100\sqrt e\). The determinant identity \(\operatorname{tr}M-2=-\det(M-\mathrm{Id})\) gives the remaining assertion.


The averaged Laplacian identity of 18-phase gives
\[
 -3(A\Omega)'-r(A\Omega)''=r\Omega,\quad
 \Omega=1-(1/8+a^2/24)r^2+E_\Omega,\quad
 |(r\partial_r)^j E_\Omega|\le10^{34} r^4\quad(0\le j\le2).
\]
The remainder uses the analytic speed bound 2 at \(|r|\le10^{-7}\). Consequently \(-\Omega'/r\in[.24,.7]\) and
\[
 0<\frac{\Omega}{\Omega-\Omega(R)}\le\frac{9}{R^2-r^2}.
\]

## Comparison

The mixed derivative terms between the removed order and \(g\) occur only in \(M-\mathrm{Id}\). By Young they cost at most \(10^6 R D(g)\) plus \(e/R\) times the polar energy density of the single order, by (3). For \(n\ge2\) the radial comparison of 18-phase against \(r^n(R^2-r^2)\) gives the potential cost at most \(9/(4(n+1))\) times that order's ordinary disk energy. This proves (1) for these orders.

For \(n=1\), writing \(v=s e^{i\psi}\) with \(s=|v|\), the self mixed term is bounded by \(200\sqrt e\,s^2|\psi'|/r\). Use Young again to absorb this mixed term into half the phase derivative square and \(2\cdot10^4 e s^2/r^2\). One may work where \(s>0\), since weak derivatives vanish almost everywhere on the zero set. Thus it suffices to compare the scalar radial form for \(s\) with derivative and angular coefficients
\[
      A-B,\qquad G-B,\qquad B=2 e/R .
\]
Against \(w=r(\Omega-\Omega(R))\) its radial operator before the \(B\) subtraction is exactly
\[
 (G-A-rA')(\Omega-\Omega(R))/r+
 \Omega(3A'+rA'')+rA'\Omega'
\]
by the displayed identity above. The central term is at least \(10^{-5}e/r\) from (3), and the other terms together cost at most \(10^7R^2 e/r\). For the subtraction \(2e/R\), use \(|w|/r+|w'|+r|w''|\le10 R^2,\ |r e'|\le8e\), giving loss below \(300R e/r\).

The resulting operator value on \(w\) is at least \(10^{-6} e/r\). The comparison square therefore shows that the scalar remainder \(J\) satisfies
\[
 J\ge 10^{-6} R^{-2}\int_0^R r^6 s^2 r\,dr ,
\]
using \(w\le r R^2\), with the common angular and area factor suppressed. Boundary terms vanish as in 18-phase, by the zero trace at \(R\) and along an inner subsequence by \(\int s^2dr/r<\infty\).

For a gradient bound, let \(D_s=\int (|s'|^2+s^2/r^2)r\,dr\). On \(r<.01R\) the potential is paid by \(.001D_s\). On \(r>.99R\) use \(|s(r)|^2\le (R-r)\int_r^R|s'|^2\) to pay it by \(.1 D_s\). On the rest the potential is at most \(10^3/R^2\), while \(r^6\ge10^{-12}R^6\), so the loss is at most \(10^{21}R^{-6} J\). As both reduced coefficients exceed .99,
\[
              (1+10^{21}R^{-6})J\ge .88 D_s .
\]
This gives \(J\ge R^8D_s\). At least a quarter of the ordinary phase derivative square was also retained after Young's inequality. This proves (1).

