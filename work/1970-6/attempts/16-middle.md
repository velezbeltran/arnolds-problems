# [1970-6](../../../catalog/1970/1970-6.json) · An intermediate frequency reduction

29 December 2026. Candidate uniform lower estimate on the basic equal triangular triple. It uses the notation and orbit geometry of [18-hex-low](18-hex-low.md), [18-hex-period](18-hex-period.md) and [20-band](20-band.md). Our assumptions are
\[
 0\le\phi\le .20,\quad 0<\omega\le.04,\quad
 d=\sqrt3/2,\quad l=\cos\phi,\quad k=\sin\phi.
\]
We prove strict positivity in the invariant sector and reduce the other two to estimates on a few scalar Gram entries. Those estimates require separate verification. No sign claim for the unresolved characters should be inferred until then.

### Conventions

Use area mean on the triangular torus, \(D(h)=\|\nabla h\|^2,\ Q(h)=D(h)-\|h\|^2\), \(V=8\pi^2/\sqrt3\). Denote the flow derivative by \(L\), orbit average by \(\Pi\), and \(B=iL^{-1}(1-\Pi)\) on its natural domain. Put \(P=2\pi y\) for the orbit period, so the eigenvalue of \(B\) on order \(n\ne0\) of \(L=-in/y\) is \(-y/n\). For a mean-zero admissible \(H^1\) output, i.e. \(h_n=0\) in trace at \(P_n=2\pi n/\omega\) when that circle exists, the form is
\[
 F=Q(h)+\|\Pi h\|^2-\sum_{n\ne0}
           \int b(t)|h_n|^2d\mu,\qquad
 t=\omega y/n,\quad b(t)=t/(1-t).
\]
Here \(\mu\) is normalized area and the sum includes all cells. The threefold rotation diagonalizes all forms involved.

### Period bounds

Write \(x=|H+l|\), \(p=\log(4/x)\ge0\). On the hexagon and the two triangles respectively
\[
 y\le (1.14,.67,.67)\max(p,4),\qquad
 d\mu=\frac{2\pi}V y\,dx\le .552\,y e^{-p}dp.
 \tag{1}
\]
For \(p\ge4\) use the logarithmic expansion after (6) in [20-band](20-band.md). On the hexagon \(v=l-x>.906\), and \(|z|=6.75x/v^3<.67\). The alternating sum is bounded by the initial logarithm \(p+3\log v\), since all \(d_j\le3\log3\) and that logarithm exceeds 3.7 (use \(x\le4e^{-4},\,l>.98006\)). As
\[
 (1-3/p)(1-v)\le (1-3/p)(.02+4e^{-p})<.029
\]
by endpoint products on the intervals separated at \(4,4.25,4.75,5.5,7,\infty\), the logarithm divided by \(v\) is at most \(1.033p\). On the triangles use \(v=l+x\), \(0<z<.43\) by monotonicity at fixed \(l\) up to \(x=4e^{-4}\). The initial logarithm divided by \(v\) is at most \(p/.98\) since \((p+3\log v)/v\) decreases, and the remaining factor is at most \(1+(2/9)(.43/.57)\). These give (1), using monotonicity of the periods away from the graph for \(p<4\).

For \(P\ge150\), (1) gives \(x<4\cdot10^{-9}\). The same series and one differentiation give
\[
 \begin{array}{c|cc}
 &x\text{ at most}&b_*=-x\,dP/dx\\\hline
 \text{hexagon}&4e^{-P/7.11}&[6.8,7.10]\\
 \text{triangles}&4e^{-2P/7.11}&[3.4,3.55].
 \end{array}
\]
Indeed \(|z|\le8x,\ |xz'|\le9x\), so the series differs from the initial logarithm by at most \(9x(p+5)\), with its \(x\partial_x\) derivative error at most \(11x(p+5)\), by geometric sums. The factor \(m/(d v)\) for the period, \(m=6,3\), has relative log derivative bounded by \(2x\). In particular the **summed** period density on all cells, using \(m_i(P)=xP/(Vb_*)\), is at most
\[
 m(P)=.0133 P e^{-P/7.11} .
\]

For the velocity \(X=J\nabla H\), \(|X|^2\ge .85x\) here. In fact set \(c_i=|\cos((u_i+\phi)/2)|\) and \(z_i=\tan((u_i+\phi)/2)\), in increasing order of \(c_i\). We have \(x=4c_1c_2c_3\) and \(|X|=(x/2)|\sum e_i z_i|\) with \(e_i\) the corresponding three unit phase directions. At least one \(c_i\) exceeds .4, since otherwise the three shifted phases would all be within \(2\arcsin .4\) of \(\pi\), whereas they sum to \(2\phi\) modulo \(2\pi\).

If \(c_2\ge .002\), then \(c_1\le1.25\cdot10^{-6}\) and \(|X|\ge .49x/c_1\). Otherwise \(c_3>.97\) by the phase sum. Then \(|z_i-z_3|\ge .99/c_i\) for \(i=1,2\), and
\(|X|^2\ge x^2((z_1-z_3)^2+(z_2-z_3)^2)/8\), proving the claim.

### Pole estimate

In this estimate let \(h=z+v\) be a sum of low modes \(z\) and the remaining \(v\). Put \(M=\|z\|_\infty\), \(W=\|v\|_8^2\). On the regions \(t>.96\) the entire contribution of
\[
 -b(t)|h_n|^2+t\big(|z_n|^2+2\Re(\bar z_n v_n)\big)
\]
to the integrated sum is bounded below by
\[
              -2.5\cdot10^{-6}M^2-.00035W-5\cdot10^{-9}D(h)
 \tag{2}
\]
times \((\omega/.04)^2\). Here are details. For \(R=P_n\ge157n\) use
\(m(.96R)\le1.3\cdot10^{-9}\) and \(m(R-.1)\le5.6\cdot10^{-10}\) at the worst endpoint. Since \(t\ge1\) makes \(b\) negative, the adverse off-collar part is confined to \(.96R\le P\le R-.1\). The multiplier there has \(L^1\) norm at most \(m(.96R)R\log(.4R)\), and \(L^{4/3}\) norm at most \(R(3\cdot 10^{1/3}m(.96R))^{3/4}\), below \(9\cdot10^{-7}\) and \(.00014\), respectively.

Multiply these by \(2M^2,2W\) using Hölder and the orbit average. On \(P>.96R\), the multiplier \(t\) has corresponding norms below \(1.2\cdot10^{-8}\), \(.0000012\) by integration using \(m(P)t^{4/3}\le m(.96R)e^{-(P-.96R)/8}\). Use factors \(2M^2,W\).

On \(R-.1<P<R\) use the normalized-angle derivative field \(\partial_P=(\nabla H/|\nabla H|^2)/(dP/dH)+qX\) with orbit mean \(q=0\), as in [16-collars](16-collars.md). The divergence gives
\(Lq=1/P-(\operatorname{div}(\nabla H/|\nabla H|^2))/(dP/dH)\),
of modulus below 1.05 by the difference of directional Hessians, bounded by 3 before division by \(|X|^2\). Thus \(\|q\|_\infty\le 1.05 P/4\) by integration of the Lipschitz bound from each point. Upon integrating by parts on the orbit,
\[
 |h_n'|^2\le .21 x\operatorname{avg}|\nabla h|^2+
             18 n^2\operatorname{avg}|h|^2
\]
since \(1.05(1+2\pi n/4)<3n\). Use Cauchy from the zero at \(R\). Integration of \(R/(R-P)\) times this squared difference costs at most \(.11 R\) times the integral of the derivative square, since \(m_i\) varies by a factor below \(1.1\).

This last contribution is bounded by
\[
 .11R\left(.84e^{-(R-.1)/7.11}D(h)+36n^2(M^2\delta+W\delta^{3/4})\right),
 \qquad\delta=.1m(R-.1)\le5.6\cdot10^{-11}.
\]
These inequalities give (2). In summing them one can extract \((157n/R)^2\), as each residual majorant multiplied by \(R^2\) is decreasing for \(R\ge157n\). At \(R=157n\) successive terms have ratio below .001 by exponential decay, even allowing a factor \(2^5\) for all powers and logarithms.

### Invariant sector

We use \(\|v\|_8^2\le6Q_1(v)\) for spatial frequencies \(\lambda\ge4\), where \(Q_1=D-2\|\cdot\|^2\), and \(\|v\|_8^2\le8Q(v)\) for \(\lambda\ge3\). Hausdorff–Young and Hölder give the bounds with constants \((\sum_\lambda(\lambda-j)^{-4/3})^{3/4}\), counted with multiplicity and \(j=2,1\) respectively. The function `sobolev` in [16-middle.py](../experiments/16-middle.py) checks the first, summing the six sectors \(m^2-mn+n^2,\ 0\le n<m\le10\) with inverse power integral tail from 10 using \(\lambda-2\ge(3/4-2/121)m^2\). For the second, add six terms \(2^{-4/3}\) to the first sum before raising to \(3/4\).

Write \(h=z+v,\ z=uH+a\sum\sin u_j,\ U=|u|,\ A=|a|\), where \(v\) has no first harmonic. Then \(M^2\le9(U^2+A^2)\). The two triangular means of \(\sum\sin u_j\) are \(\pm6l/b\) on triangles of area fraction \(b^2/(8\pi^2)\) with \(b=\pi\pm2\phi\) by direct integration. Since \(H\) is invariant and orthogonal to the other components,
\[
 \|\Pi h\|^2\ge1.5U^2+(.935A-\|v\|)_+^2
\]
using \(3l/\pi>.935\).

Only multiples of three occur on any orbit. On \(p\le16\) we have \(|t|\le.2432,\ |b|\le.322,\ b-t\le.079\). The terms \(t|z_n|^2\) cancel by opposite orders, since \(H\) has only order zero. This region therefore costs at most
\(.322\|v\|^2+.79A\|v\|+.1185A^2\).
On \(p>16\), of mass at most \(.552(1.14+2\cdot.67)17e^{-16}<2.63\cdot10^{-6}\), the orders with \(t\le.96\) cost at most 24 times the mass integral of \(|h|^2\). Add (2), and for the subtracted \(t\) terms use again the two norms of \(t\) on \(P>.96R\) above. The cost on \(p>16\) is below \(.0013(U^2+A^2)+.028Q(v)\).

Thus, with \(r=\|v\|\),
\[
 F\ge1.49U^2+1.62r^2+(.935A-r)_+^2-.79Ar-.121A^2,
\]
strictly positive except at zero by minimizing in \(r\).

### Nontrivial characters

In the character \(\zeta=\exp(2\pi i/3)\), identify the plane with the complex numbers, and put
\[
 P_0=-i\sum e_j\sin u_j,\quad R_0=\sum e_j\cos u_j,\qquad
 z_1=uP_0-iaR_0,\qquad h=z_1+v_3+v=z+v
\]
with \(\lambda=3\) component \(v_3\) and \(\lambda\ge4\) remainder \(v\). Take complex conjugates in the other character. Write \(U=|u|, A=|a|, Z=\|v_3\|\). As in [20-band](20-band.md) and [18-hex-low](18-hex-low.md),
\[
 \langle z_1,Bz_1\rangle=\pm(-2lU^2+2lA^2-4k\Re(\bar u a)),
 \qquad\|Bz_1\|^2=\frac{4\pi^2}9(U^2+A^2).
\]
The Fourier support of \(Bz_1\) lies on axis multiples \(j e_i\). Its first shell has norm \((4/3)\|z_1\|\), leaving at most \(1.32\sqrt{U^2+A^2}\) above the first.

Pointwise \(|BP_0|\le3.65,\ |BR_0|\le4p/3\) by the coordinate and logarithm primitives of [18-hex](18-hex.md), (7). The distances of vertices to the rotational centers are \(\sqrt{4\pi^2/3+16\phi^2/9}\) on the hexagon and \(2(\pi\pm2\phi)/3\) on the triangles, by taking centered phase coordinates and multiplying the Euclidean three-coordinate norm by \(\sqrt{2/3}\). The sum of the absolute logarithms equals \(p\).

There is a useful extra cancellation on \(\lambda=3\). Let \(L_{ij}\) map shell \(j\) into shell \(i\) by projection after applying \(L\). In either character \(L_{31}\) is onto, of singular values \(d/2,3/4\), and \(L_{11}\) is \(3/4\) times unitary. Indeed, use the orthonormal pairs
\[
 W_\pm=\sum e_j\exp(\pm iu_j)/\sqrt3,\qquad
 T_\pm=\sum e_j\exp(\pm i(u_{j+1}-u_{j-1}))/\sqrt3
\]
and their conjugates. The \(L_{11}\) entries come from the sums of distinct directions, of modulus \(d|\zeta-\bar\zeta|/2\) off diagonal with zero diagonal. The \(L_{31}\) entries come from differences, giving up to signs and ordering
\((d/2)\left(\begin{smallmatrix}-\zeta&\bar\zeta\\\bar\zeta&-\zeta\end{smallmatrix}\right)\).

Choose \(v_3=L_{31}g\) in the same character. Then
\[
 Bv_3=ig-BL_{11}g=-(1-\Pi_1)BL_{11}g
\]
where \(\Pi_1\) projects onto the first spatial shell, since \(Bv_3\) is orthogonal to that shell by self-adjointness and axis support. Indeed \(\Pi g=0\), and \(Lg\) has no other frequencies. Thus \(Bv_3\) only contains axis multiples above the first shell, and \(\langle z,Bz\rangle=\langle z_1,Bz_1\rangle\). By \(\|g\|\le2Z/d,\ \|L_{11}g\|\le\sqrt3Z\),
\[
 \|Bv_3\|\le\sqrt{3(4\pi^2/(9\cdot1.5)-16/9)}Z<1.86Z\quad(Z>0),
 \qquad |Bv_3|\le(5.66+\sqrt{2(3.65^2+(4p/3)^2)})Z .
\]

For \(t\le.96\) write \(\alpha=1\) if \(t<0\), otherwise \(\alpha=\max(1,(1+t/2)b(t))\). Completing a square gives
\[
 -b(t)|h_n|^2+t(|z_n|^2+2\Re(\bar z_n v_n))
 \ge-\alpha |v_n|^2-t^2 c(t)|z_n|^2,\qquad
 c(t)=\frac{\alpha-t}{\alpha-(1+\alpha)t}.
\]
The function \(c\) increases from \((1-t)/(1-2t)\) to the branch \(3/(1-t)\) when \(\alpha>1\).

Use \(t_*=\min(.96,.04 y)\) to majorize both coefficients, and Parseval in the orbit angle. The excess over \(\|v\|^2\) costs at most \(6\|\alpha(t_*)-1\|_{4/3}Q_1(v)\); the remaining quadratic cost divided by \(\omega^2\) is bounded by
\[
 1.288\|Bz\|^2+\int(c(t_*)-1.288)_+ |Bz|^2d\mu .
\]
Both excess integrals vanish for \(p\le4\). In the first term use \(\|Bz_1\|^2\) exactly and \(1.32\cdot1.86 Z\sqrt{U^2+A^2}\le1.32\cdot1.86 Z(U+A)\) for the mixed inner product.

[16-middle.py](../experiments/16-middle.py) evaluates upper bounds using (1) on intervals of length \(1/20\) for \(4\le p\le40\), increasing factors at the right end and \(e^{-p}\) at the left. Beyond 40 use \(10^{-8}\) for each integral by \(\alpha\le36,\ c\le75,\ |Bv_3|\le3pZ\) and integration of \(p^3 e^{-p}\). In the script the step exponential is bounded from above by the reciprocal of the tenth Taylor sum at \(1/20\), and roots rounded upward by integer comparison. Running `python3 work/1970-6/experiments/16-middle.py` gives

```
5681 5857710 7232678 544329 4302938 6376653 11067931
```

in millionths, for the excess coefficient of \(Q_1\) and the entries \(UU,AA,UA,UZ,AZ,ZZ\) of the quadratic cost divided by \(\omega^2\), respectively (count mixed entries twice). Adding (2) with \(M^2\le18(U^2+A^2)+12Z^2,\ W\le6Q_1(v)\), and \(D(h)\le2Q_1(v)+1.5(U^2+A^2)+3Z^2\), gives
\[
 \begin{split}
 F&\ge .99Q_1(v)+2Z^2+\omega\langle z_1,Bz_1\rangle
       +2\omega\Re\langle Bz,v\rangle-\omega^2 C,\\
 C&=6U^2+7.4A^2+1.2UA+8.8UZ+13AZ+11.3Z^2 .
 \end{split} \tag{3}
\]

### Completion against the resonances

Here are precise **conditional** input targets for the Gram estimates of 20. Use the traces \(T\) from [20-subcritical](20-subcritical.md), (4)–(7), so \(Th=0\). Use \(S\) zero on the constant and first shell, and the reciprocal of \(\lambda-1.1\) on shell three and \(\lambda-2\) above. Write \(r=.99,\ L_0=\pi/d,\ \epsilon=\omega/(dl),\ X=\epsilon\phi,\ \rho=\pi\epsilon/2\), and
\[
 D_*=\pi^2/12-\pi d/12,\quad J_+=4\pi/9+d/3,\quad J_-=2\pi/9-d/3,\quad
 g_a=2D_*L_0^2/(3l),\quad g_\pm=2\pi lJ_\pm/3.
\]
In the first character suppose
\[
 \left|Tz_1-
 \begin{pmatrix}
 L_0(\cosh X\,u+2d\sinh X\,a)/\cosh\rho \\
 l(\rho/\sinh\rho)(\sinh X\,u/d+2\cosh X\,a)
 \end{pmatrix}\right|
 \le .1\omega(U+A)
\]
componentwise and
\[
 TST^*=\omega^{-1}\operatorname{diag}(g_a,g_+)+
 \begin{pmatrix} E&H_1\\\bar H_1&G\end{pmatrix},
 \quad E\le1.7,\ |H_1|\le2.5,\ G\le2 .
\]

Require also
\[
 \Re(TSBP_0)_1\le-.15,\qquad
 |TSB(P_0,-iR_0)|\le
 \begin{pmatrix}2&.6\\.45&.45\end{pmatrix}
\]
entrywise. For the conjugate character retain just the triangular row. Assume
\[
 |Tz_1-2l\bar a|\le\omega(2U+A),\quad
 TST^*\le g_-/\omega+7,\quad
 |TSBz_1|\le1.3(U+A).
\]

Since \(Bz\perp v_3\), insert \(2r\omega\Re\lambda^*Th=0\) and complete the square in \(v_3+v\) in (3). For arbitrary row multipliers we get
\[
 \frac{F}\omega\ge \langle z_1,Bz_1\rangle+2r\Re\lambda^*Tz_1
 -r\omega\lambda^*TST^*\lambda-2\omega\Re\lambda^*TSBz
 -\frac\omega r\langle Bz,SBz\rangle+.119Z^2/\omega-\omega C.
\]
Here \(\langle Bz,SBz\rangle/r\le.41(U^2+A^2)+1.70(U+A)Z+1.75Z^2\), since \(Bv_3\) has projected squared norm at most \(1.86^2Z^2/2\) in the \(S\) metric, and the axis coefficients of \(Bz_1\) give the constant \((8/3)\sum_{j\ge2}j^{-2}(j^2-2)^{-1}<.4\) by summing through 20 then integral comparison. For \(TSBv_3\), multiply each row's Euclidean bound on its two coefficients by \(\sqrt2 Z\), using \(v_3=L_{31}g\) and \(Sg=0\).

Take \(\lambda=(L_0u/g_a,2la/g_+)\) for the first character. The factors are in \([.68,.695]\) and \([0,.567]\) respectively. The leading credit after subtracting the diagonal Gram poles equals \(rl(3U^2/(2D_*)+6A^2/(\pi J_+))\). In this credit the actual hyperbolic diagonal factors cost at most \(\omega(.35U^2+.06A^2)\) by \(1-\operatorname{sech}\rho\le\rho^2/2,\ 1-\rho/\sinh\rho\le\rho^2/6,\ \rho<1.852\omega\). The mixed hyperbolic terms contribute between 0 and \(4k\) to the coefficient of \(\Re(\bar u a)\) since \(X\le .0472\phi,\ k\ge .99\phi\). For the second character take \(\lambda=1.65\bar a\).

Substituting the assumed Gram bounds, with \(l\ge .98,\ k\le .2\), now gives the respective bounds
\[
\begin{split}
 F/\omega &\ge .18U^2+2.69A^2+2.45Z^2-.992UA-.585UZ-.630AZ,\\
 F/\omega &\ge 1.70U^2+.79A^2+2.45Z^2-1.284UA-.421UZ-.932AZ .
\end{split}
\]
Both are positive definite by elimination of \(Z\) first. When \(U=A=Z=0\), (3) directly suffices. Thus the stated Gram inputs would imply strict positivity for all admissible nonzero outputs in the specified rectangle.

