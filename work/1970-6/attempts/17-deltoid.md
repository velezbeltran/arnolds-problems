# [1970-6](../../../catalog/1970/1970-6.json) · An exact frame on the symmetric triangular cells

29 December 2026. **Candidate reduction.** The following pointwise diagonal lower bound is sharp among such bounds with the specified angular coefficient. The intended application is the fully symmetric triangular triple \(h=1,k=0\) of [17-hex](17-hex.md). The scalar comparison still needed at the end is substantive. In particular this is not a claim of index positivity.

Use unit phase covectors with pairwise inner products \(-1/2\), and let \(u_1+u_2+u_3=0\). Write
\[
 H+iQ=\sum_{j=1}^3 e^{iu_j},\qquad L=J\nabla H\cdot\nabla,\qquad
 r=\sqrt{2H+3},\quad
 4a=(3-r)^3(1+r),\quad 4b=(r+3)^3(r-1).
\]
The regular hexagonal cell has \(1<r<3\), and each triangular cell has \(0<r<1\). Use as coordinates \(H\) and an angle \(\theta\) increasing uniformly along the flow, started at a maximum of \(|Q|\) and with increment \(2\pi\) in a full period. Put
\[
\begin{array}{c|ccc}
 &\alpha&m&\Omega=L\theta\\\hline
 r>1&\sqrt{3(a+b)}/4&a/(a+b)&\pi\alpha/(6K)\\
 r<1&\sqrt{3a}/4&(a+b)/a&\pi\alpha/(3K)
\end{array}
\]
where \(K,E\) are the complete elliptic integrals of parameter \(m\), so \(K=\int_0^{\pi/2}(1-m\sin^2 v)^{-1/2}dv\) and \(E\) uses exponent \(1/2\). Define
\[
 B=\frac{r^2(3-r)(1+r)}4,\qquad
 d=\begin{cases}
 3(r-1)(r+3)/(4r^2)&r>1,\\
 (1-r)(3+r)/((1+r)(3-r))&r<1 ,
 \end{cases}\quad
 \delta=1-d,\quad C=\frac{|dm/dH|}{2\alpha m(1-m)}.
\]
Then the pointwise gradient bound is
\[
 |\nabla f|^2\ \ge\ R|f_H|^2+T|f_\theta|^2,\qquad
 R=\frac{B}{1+C^2 B^2(E/K-d)^2/\delta},\qquad
 T=\Omega^2/B.                                                   \tag{1}
\]
Neither \(T\) nor \(R\) can be increased at fixed \(H\) with the other unchanged.

## Cubic coordinates

Expanding dot products, using \(\sum_{i<j}e^{i(u_i+u_j)}=\overline{H+iQ}\), gives
\[
 A=|\nabla H|^2=(9-3H^2+6H+Q^2)/4,\quad
 |\nabla Q|^2=(9+H^2-6H-3Q^2)/4,\quad
 \nabla H\cdot\nabla Q=-r^2Q/2 .
\]
Their Gram determinant is
\[
 (LQ)^2=\frac3{16}(a-Q^2)(Q^2+b).
\]
The phase geometry here can be seen from \(H+1=4\prod\cos(u_j/2)\). In \(-\pi<u_j<\pi\) the sum constraint modulo periods gives one hexagon of sum zero and two triangles of sums \(\pm2\pi\). The only interior critical points are the three centers, by equality of the three sines. Each regular circle continues from the corresponding center through the cell. For fixed \(H,Q\) with nonzero Gram determinant the three exponentials are the roots of a cubic with the indicated sum, pairwise sum and product one. All six permutations give distinct points in one cell, since the sum of the principal representatives is unchanged. This also identifies the multiplicity of the oscillation on one circle.

Use Jacobi functions \(s=\operatorname{sn}(u),\ c=\operatorname{cn}(u),\ j=\operatorname{dn}(u)\) of parameter \(m\), with argument \(u=\alpha\theta/\Omega\), so \(s=\sin\psi,\ c=\cos\psi,\ j^2=1-ms^2,\ d\psi/du=j\) and \(\psi(0)=0\). The differential equation and multiplicity give \(Q=\sqrt a\,c\) on the hexagon with positive starting value, and \(Q=\pm\sqrt a\,j\) on the triangles. The periods of these scalar functions are \(4K,2K\) respectively, repeated three times in a full orbit. This proves the formulas for \(\Omega\). On an adjacent quarter interval \(0<u<K\),
\[
 X=s^2,\qquad A=B(1-\delta X).
\]
Reflection and repetition of the scalar profiles suffice for estimates involving absolute mixed terms.

## The mixed term

Let \(\eta=(\nabla H\cdot\nabla\theta)/\Omega\), so \(|\nabla\theta|^2=\Omega^2(1+\eta^2)/A\) by the determinant. On the quarter interval put
\[
 Z(u)=\int_0^u j(v)^2\,dv-(E/K)u .
\]
Taking derivatives in \(m\) at fixed \(u/K\) gives
\[
 c_m=\frac{s j Z}{2m(1-m)}-\frac{s^2 c}{2(1-m)},\qquad
 j_m=\frac{s c Z-s^2 j}{2(1-m)}.
\]
Indeed, for the incomplete integral \(F(\psi,m)\) defining \(u\), the derivative at fixed \(\psi\) is
\[
 F_m=\frac{\int_0^u j(v)^2\,dv}{2m(1-m)}
      -\frac{F}{2m}-\frac{s c}{2(1-m)j}
\]
by differentiating both sides in \(\psi\); apply this also to \(K\) and differentiate \(F/K\).

At \(Q=\sqrt a\), the tangency relation gives \(-r^2/2=B a'/(2a)\), primes meaning \(H\) derivatives. Substituting the preceding derivatives into
\[
 |\eta|=|{-r^2Q/2}-A Q_H|/|LQ|
\]
gives in both cells
\[
 |\eta|=C B\,|\delta s c j-(1-\delta X) Z| .                 \tag{2}
\]
For explicit algebra, \(a'=-(3-r)^2,\ b'=(r+3)^2\); on the hexagon \(a'm(1-m)/(4m')=B(\delta-m)\) and on the triangles it equals \(-Bd\). Use \(B-A=a X/4\) or \(am X/4\), respectively, and \(|LQ|=\alpha\sqrt a\,s j\) or \(\alpha\sqrt a\,m s c\). On other quarter intervals the sign changes are immaterial. In particular \(m<\delta<1\) since the first displayed identity is positive on the hexagon and \(B<a/4\) on the triangles.

## An integral estimate for (2)

Write \(\langle\cdot\rangle\) for uniform averaging of \(v\) from 0 to \(K\), and \(Y=s(v)^2\). Then
\[
 Z=m s c j\left\langle\frac{Y}{1-mXY}\right\rangle .
\]
To verify this without an addition formula use \(P(t)=t(1-t)(1-mt)\). Differentiating the proposed right side and dividing by \(m\) gives the average of
\[
 D(X,Y)=\frac{P'(X)Y}{1-mXY}+\frac{2mP(X)Y^2}{(1-mXY)^2}.
\]
Here \(D(X,Y)-D(Y,X)=Y-X\) by expansion, and the average of \(D(Y,X)\) is zero since it is the \(v\)-derivative of \(X\sqrt{P(Y)}/(1-mXY)\). Thus the derivatives agree and both functions start at zero.

Consequently
\[
 |\eta|=CB\sqrt{X(1-X)}\,\frac{U(X)}{\sqrt{1-mX}},\qquad
 U(X)=(1-mX)\left\langle\frac{\delta-mY}{1-mXY}\right\rangle>0.
\]
We claim \(U(X)\le U(0)\sqrt{1-mX}\). First,
\[
 U(0)=E/K-d,\qquad U(1)=1-m-d\, E/K .
\]
For the second formula use \(\langle1/j^2\rangle=E/((1-m)K)\), obtained by the change \(v\mapsto K-v\), which sends \(j\) to \(\sqrt{1-m}/j\) by substitution in the angle integral. The same symmetry and arithmetic-geometric mean give \(E/K\ge\sqrt{1-m}\), hence the claim at \(X=1\).

For \(n\ge1\) compare the negative coefficients of \(X^n\) in \(U\) and \(\sqrt{1-mX}\). Their ratio is
\[
 \frac{\left\langle(\delta-mY)(1-Y)Y^{n-1}\right\rangle}
 {\pi^{-1}\int_0^1 y^{n-3/2}(1-y)^{1/2}\,dy}
 =\frac{\pi}{2K}\operatorname{avg}_n\frac{\delta-my}{\sqrt{1-my}},
\]
where the average has weight \(y^{n-3/2}(1-y)^{1/2}\). The denominator identity follows from the binomial coefficients by integration by parts. These ratios decrease with \(n\) because the averaged function decreases and the successive weights differ by a factor \(y\). Thus the series of \(U(0)\sqrt{1-mX}-U(X)\) has zero constant term, then at most one transition from positive to negative coefficients. It is nonnegative at 1 and hence throughout \([0,1]\), by weighting the earlier coefficients more heavily. All series converge absolutely there since \(m<1\).

## The diagonal comparison

We have proved \(\eta^2\le D_0^2 X(1-X)\), \(D_0=CB(E/K-d)\), sharp as \(X\to0\). We need \(D_0\sqrt d\ge\delta\). It suffices to use \(E/K\ge\sqrt{1-m}\) again. On the hexagon this reduces by substitution to
\[
 6\sqrt{r(r+3)(r-1)}\le r^2+12r-9 ,
\]
whose squared difference is \((r-3)^4\). On the triangles it reduces to
\[
 (3-r)\sqrt{(1-r)(r+3)}+4r\sqrt3
 \le (r+3)\sqrt{(1+r)(3-r)} .
\]
The difference of the two radical terms, right minus left, is positive by squaring. Squaring the comparison of this difference to \(4r\sqrt3\) leaves \(27-18r^2-r^4\ge(9-r^2)^{3/2}\sqrt{1-r^2}\), whose squared difference is \(64r^6\).

For \(X>0\) the matrix condition with \(T=\Omega^2/B\) is
\[
 \frac1R\ge \frac1A\left(1+\frac{\eta^2}{\delta X}\right).
\]
The right side is at most \((1+D_0^2(1-X)/\delta)/(B(1-\delta X))\), decreasing in \(X\) by the preceding inequality and sharp at the zero endpoint in the limit. This proves (1). At \(X=0\) one has \(\eta=0,\ A=B\), forcing the angular coefficient as well.

## Outstanding scalar estimates

For the temporal index [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6), an output \((i\omega+L)g\) of angular order \(e^{-in\theta}\) with coefficient \(v(H)\) has the following scalar expression in the lower bound after summation over orders:
\[
 \int \left(R|v'|^2+
   \left(n^2T-\frac{n\Omega}{n\Omega-\omega}\right)|v|^2\right)
   \frac{|dH|}{\Omega}.
\]
Set the potential term to zero at \(n=0\); \(v\) vanishes at resonances. To prove positivity one would still need radial comparisons, potentially a sharper angular projection at the center, and matching across the three cells. The approach of [16-axis](16-axis.md) for the square provides a model. No scalar sign is assumed here.

## A positive-order certificate

Here is a subsequent **candidate computer-assisted proof** for all the positive orders except \(n=1\) on the hexagon, at \(\omega\ge .49\). Use the sign convention in the preceding section. The subtracted potential can be paid with the indicated fraction \(\gamma\) of the diagonal energy (1), on each order separately.

| Cell | Orders \(n\) | \(\gamma\) |
|---|---|---:|
| hexagon | \(2,3,4,6\) | 1 |
| hexagon | \(5\) | .85 |
| hexagon | \(7,\ldots,10\) | 1 |
| hexagon | \(n\ge11\) | .85 |
| each triangle | \(1\) | .90 |
| each triangle | \(2,3\) | 1 |
| each triangle | \(n\ge4\) | .85 |

The hexagonal rows \(n\ge7\) and triangular rows \(n\ge4\) hold at all positive frequencies. The hexagonal rows \(n\ge7\) also apply on just the exterior \(\Omega\le\omega\) for \(\omega\ge .49\), without a boundary charge. This last feature is needed for a separate treatment of the first hexagonal order jointly with the other orders of its residue class.

### Notation and identities

In the remainder write \(x=|H+1|\), \(\sigma=\operatorname{sgn}(H+1)\), so \(x\) increases from the boundary toward the center. Use the dimensionless period \(u=\Omega_c/\Omega\) where \(\Omega_c=3/2\) on the hexagon and \(3/4\) on the triangles. Put
\[
 z=1/u,\quad w=x z_x/z,\quad W=w/z,\quad M=(1-z)/B,\quad
 H_0=B x^2/(Rz^2).
\]
One simplification of (1) is
\[
 R=\frac{B}{1+(r/3)[r(1+r)p+2]^2},\quad
 p=\partial_H\log u=-\sigma w/x.
\]
Indeed \(K_m/K=(E/K-1+m)/(2m(1-m))\) by the incomplete derivative above. Hence \(CB(E/K-d)=(B/\alpha)|p+2/(r(1+r))|\), using
\(\alpha'/\alpha+m'(\delta-m)/(2m(1-m))=2/(r(1+r))\).
Also \(B^2/(\alpha^2\delta)=r^3(1+r)^2/3\). In particular
\[
 H_0=(x/z)^2+\tfrac r3[2x/z-\sigma r(1+r)W]^2.
\]

Let \(a_0=\sqrt{1-m},\ v=\operatorname{AGM}(1,a_0),\ p_0=d\log v/d\log a_0\). Write \(A_0=\alpha/\alpha_{\rm center}\) in each polygon, with central values \(9/2,9/8\). Then \(z=A_0v\) and \(w=xL_0+F_0 p_0/2\), where
\[
\begin{array}{c|ccc}
 & A_0^2& L_0 & F_0\\\hline
 r>1 & r^3/27 & 3/(2r^2) & (3-r)^2(1+r)/(2r^2(r+3))\\
 r<1 & (3-r)^3(1+r)/27 & 2/((3-r)(1+r)) & 8r/(9-r^2)
\end{array}
\]
by logarithmic differentiation, \(F_0=x\partial_x\log(1-m)\). In particular \(z_x>0\) on the open cells. For completeness the AGM identity follows by applying \(y=(t-ab/t)/2\) in
\(\int_0^\infty[(t^2+a^2)(t^2+b^2)]^{-1/2}dt\).
This replaces \(a,b\) by \((a+b)/2,\sqrt{ab}\), using the even integral in \(y\). Iteration and the tangent substitution give \(K=\pi/(2v)\).

### Scalar square

On the adverse portion \(u<U=n\Omega_c/\omega\) put \(t=u/(U-u)>0\), so the subtracted potential is \(1+t\). Outside this portion the potential is nonpositive. The measure in \(x\) is proportional to \(u\,dx\). Given \(C_0(u), b_0(u)\) define the real flux
\[
 d_0=x(-C_0+b_0t).
\]
Complete the radial square with \(v_x-d_0v/R\), where \(v\) now denotes an angular coefficient. It suffices to prove
\[
 n^2 T-\gamma^{-1}(1+t)-d_0^2/R-(u d_0)_x/u\ge0 .             \tag{3}
\]
The remaining boundary term is \([ud_0|v|^2]\) in the increasing \(x\) direction. At the interior resonance it vanishes because the coefficient has zero trace and the flux has only a simple pole. This holds also for \(H^1\) coefficients there by Cauchy from the zero. At the center the flux is bounded for fixed \(U>1\), and the coefficient vanishes for smooth outputs. With finite diagonal energy one may take a sequence approaching the center with coefficient tending to zero since \(T\) has a simple pole in radial energy distance. If \(U\le1\) there is no adverse portion.

Use the following choices, with \(j=(c z)^d\) in this paragraph only:
\[
 b_0=(u-1)\beta,\qquad \beta=\beta_c-\frac{\beta_d}{1+j},\qquad
 (c,d,\beta_c,\beta_d)=
 \begin{cases}(6,6,.65,.30)&\text{hexagon},\\
 (4,4,2.05,.65)&\text{triangle}.
 \end{cases}
\]
Thus \(b_0'=\beta-(1-z)d\beta_d j/(1+j)^2\) in \(u\). For each row below take
\(1000 C_0=P+Q_0(u-m_0)+D_0(u-m_0)^2\)
with \(m_0=1\) unless indicated.

| Cell | Order | \(P\) | \(Q_0\) | \(D_0\) |
|---|---:|---:|---:|---:|
| hexagon | 2 | 744 | −161 | 35 |
| hexagon | 3 | 1048 | 248 | 42 |
| hexagon | 4 | 1138 | 583 | 0 |
| hexagon | 5 | 1840 | 546 | 24 |
| hexagon | 6 | 2190 | 463 | 36 |
| hexagon | 7, 11 | 0 | 830 | 100 |
| triangle | 1 | 1240 | 161 | −3870 |
| triangle | 2 | 2370 | 895 | 1280 |
| triangle | 3 | 3600 | 600 | 1500 |
| triangle | 4 | 4800 | 0 | 1750 |

For hexagonal \(n=3\), additionally subtract \(340(u-5)_+^2\) from \(1000 C_0\). For the \(7,11\) row only, set \(m_0=3.1\) and replace \(u-m_0\) by its positive part. The continuous flux is piecewise smooth. Since \(u\le1.5/.49<3.1\) at the artificial upper endpoint \(\Omega=\omega\), the flux there is nonnegative, proving the exterior assertion once (3) is checked.

### Exact interval check

Multiply (3) by \(B z^2\), put \(Y=M\beta,\ C_1=z^2 C_0,\ C_2=z C_0'\) (derivative in \(u\)) and \(\xi=Bzt\). The result is \(D+G\xi+J\xi^2\), where
\[
\begin{split}
 D&=n^2\Omega_c^2 z^4+B\big((1-w)C_1-z^2/\gamma-w C_2\big)-H_0 C_1^2,\\
 G&=-z/\gamma-(1-2w)(1-z)\beta+w b_0'+2H_0Y C_1,\\
 J&=Y(W-H_0Y).
\end{split}
\]
Here \(xt_x=-wt(1+t)\). For hexagonal \(n=7,11\) and triangular \(n=4\) check all \(\xi\ge0\). Increasing \(n\) with unchanged \(\gamma\) preserves the inequality for all \(\xi\ge0\), covering the stated infinite ranges. For other orders there is no test if \(n\Omega_c z/.49\le1\), and otherwise it is enough to use
\(\xi\ge B z/(n\Omega_c z/.49-1)\).

Run **python3 work/1970-6/experiments/17-positive.py**. The [script](../experiments/17-positive.py) uses the endpoint routine of [18-deltoid.py](../experiments/18-deltoid.py) and the integer intervals of [16-diagonal.py](../experiments/16-diagonal.py) in units \(S^{-1}=10^{-36}\), with outward rounding. The run gave **378 triangle and 1663 hexagon intervals**. The two closed \(r\) ranges are bisected at integer midpoints whenever any test fails, with a hard failure at the depth cap. On boxes spanning \(u=3.1\) both expressions for the 7 and 11 orders are tested. Likewise both expressions for hexagonal order three are checked across \(u=5\).

Here are endpoint details that matter in verifying the arithmetic.

* In the script \(a=a_0,\ c=(1-m)/x,\ A=A_0,\ V=(1-A_0^2)/B,\ mB=m/B\), with common zeros canceled before evaluation. The routine endpoint returns enclosures for \(v,p_0\). For positive input the geometric and arithmetic iterates bound the AGM. Their logarithmic derivatives enclose \(p_0\) since one more step takes convex combinations (the geometric step takes their mean), and the limiting AGM as a function of the two current iterates has nonnegative logarithmic derivatives summing to one by monotonicity and homogeneity.
* The quantity \(p_0/v\) decreases as the complementary modulus \(a_0\) increases. Indeed the derivative identity above gives
\[
 p_0/v=\frac{2}{\pi}\int_0^{\pi/2}
            \frac{\cos^2 y}{\sqrt{1-m\sin^2 y}}\,dy.
\]
At zero complementary modulus the limit is \(2/\pi<.637\). Thus the code encloses \(W=L_0(x/z)+F_0(p_0/v)/(2A_0)\) even on the boundary, using \(0\le x/z\le\sqrt{x/c}/A_0\) there since \(v\ge a_0\). The variable H in the script is \(H_0\).
* For \(M\) intersect the direct quotient when available with \(V/(1+A_0)+A_0 (m/B)[1/4,1]\), since \(a_0\le v\le(1+a_0)/2\) implies \(m/4\le 1-v\le m\). This removes the center singularity from \(Y\).
* The routine check uses lower bounds for \(D,G,J\) and requires a strictly positive lower bound for \(J\). In integer units the smallest point of the lower quadratic on the enlarged half-line is approximated by the maximum of its left endpoint and the floor of the unconstrained minimizing argument. At an endpoint minimum this is exact. Otherwise the loss in the polynomial multiplied by \(S^3\) is at most the lower integer numerator of \(J\), by completing the square. The test reserves twice this amount.

All constants were chosen after numerical exploration. The exact check only certifies (3) in the stated scalar ranges. In particular it neither proves the mixed-order estimate at \(n=1\) on the hexagon nor bounds any negative order.

