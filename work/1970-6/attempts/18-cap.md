# [1970-6](../../../catalog/1970/1970-6.json) · Metric of the first triangular cap

29 December 2026. **Candidate estimate** for [17-anchor](17-anchor.md). In the principal hexagon of the basic triangular equal triple let
\[
 y=3\cos(\phi/3)-H,\quad I=\int_0^y\frac{dY}{\Omega(Y)},\quad r=\sqrt{2I}.
\]
Use the uniform time angle \(\theta\) measured from a reflection section, so physical area is \(r\,dr\,d\theta\). In the frame \((\partial_r,r^{-1}\partial_\theta)\) let \(G\) be the matrix of the metric. For \(0\le\phi\le.56714\) and \(0<y\le .81\), I obtain
\[
                  \|G-\mathrm{Id}\|_{\mathrm{op}}\le .105\sqrt y.    \tag{1}
\]
The same bound holds for the inverse since \(\det G=1\). Below, (1) follows from the rational middle-phase formulas of [18-high](18-high.md) and a short interval check in [18-cap.cpp](../experiments/18-cap.cpp). It concerns the cap geometry, independently of the sign estimate.

## Centered coefficients

Use \(c=\tan(\phi/3)\in[0,.192]\), \(A_0=1+c^2,\ Q=A_0^{3/2},\ d=\sqrt3/2\), \(x_c=4/Q\), \(v=\sqrt{y/x_c},\ \nu=v^2,\ m=1-\nu,\ q=m x_c,\ X=-\log m\). We check the larger rectangle \(0\le v\le.464\), since \(4(.464)^2/(1+.192^2)^{3/2}>.81\).

Use the centered variable \(z=(p-c)/v\) in 18-high, where \(p=\tan(\alpha_1/2)\) for the middle angle. Let
\[
 J=1+p^2,\qquad U=z-z^3/J,\qquad T=c+vU,\qquad
 \Delta=-2cU+v(T^2/3-1),\qquad a=1+v\Delta/A_0.
\]
Then with \(A=|\nabla H|^2,\ N=\nabla H/A,\ D_1=vq\operatorname{div}N\) we have
\[
 \begin{split}
 A&=12\nu a/A_0^2,\\
 D_1&=\frac m{3(A_0a)^2}\left[c(-9A_0+(11+3c^2)\nu)U
                +v\big(-2-c^2+3c^4+2\nu+(3+c^2-10\nu/3)T^2\big)\right].
 \end{split}                                                        \tag{2}
\]
One check is by substitution in (10) of 18-high. Alternatively write \(S=\sum\sin u_i\), \(l=\cos\phi,\ k=\sin\phi,\ F=S-3k\). Then
\[
 QF/4=( (1-3c^2)p-c(3-c^2))/J-mp=-3c+\nu T.
\]
The first identity follows from (6) there and the second by expanding the cubic \((p-c)^3\). Use
\(A=a_0+F^2/4,\ a_0=3lq-3q^2/4\),
\(\nabla H\cdot\nabla S=-(H+3l/2)S-3kH/2\), by the phase inner products. Thus
\[
 A^2\operatorname{div}N=(2.5q-l)A-(2q+l)a_0+(9/4)kq F,
\]
giving (2).

## The area radius

Write \(P_0=2\pi/\Omega_c,\ \Omega_c=3/(2\sqrt{A_0})\), \(H_1(\nu)=P/P_0\) and \(H_2(\nu)=\int_0^1H_1(t\nu)\,dt\). Set
\[
 w=\partial_X\log P=mH_1'/H_1,\qquad
 b=\frac{H_2}{H_1^2}=1+\nu\beta.
\]
Then \(r^2\Omega^2=12\nu b/A_0^2\). Let \(h=v\eta\) from (8) of 18-high. With a possible overall sign it is obtained by integrating
\[
                    (v w+D_1)Q/(d\sqrt g)\,dz
\]
from either reflection endpoint, with \(g\) given in the center chart there.

In the area frame the angular diagonal entry is \(a/b\) and the absolute off-diagonal entry is \(A|\eta|/q\), since \(dr/dX=q/(r\Omega)\). The trace in excess of two, divided by \(\nu\), is therefore
\[
          \frac{(\Delta/A_0-v\beta)^2}{ab}+
                 \frac{9ab h^2}{A_0m^2}.                           \tag{3}
\]
The code checks (3) below \(.0441/(Q+.21v\sqrt Q)\). This proves (1) since \(t=.105\sqrt y=.21v/\sqrt Q\), and \(\lambda+\lambda^{-1}-2\le t^2/(1+t)\) for \(\lambda\ge1\) is equivalent to \(\lambda\le1+t\).

## Series and verification

Use the regular solution \(F_0\) of (5) of 18-high. Then
\[
 H_1=(1-\nu)^{-1/3} F_0(1-\delta),\qquad
 \delta=1-(1-4\nu/(3A_0))(1-\nu)^{-1/3}.
\]
For its expansion through degree 34 use ordinary polynomial multiplication, composition by Horner, and the recurrence
\[
 p_i=\frac{(3i^2-3i+1)p_{i-1}-(i-1)^2p_{i-2}}{3i^2},
       \qquad p_0=1,\quad p_{-1}=0
\]
for the coefficients of \(F_0(1-\delta)\) in \(\delta\). The coefficients of \(\delta\) in \(\nu\) are nonnegative throughout this range of \(c\). On the complex disk of radius .45, \(|\delta|\le1-.4/.55^{1/3}<.52\). By the center recurrence bound of 18-high, \(|p_i|(.75)^i\le1\), so \(|H_1|<5\) there. Cauchy gives coefficient bounds \(5(.45)^{-i}\). Use \(0\le\nu\le.216\), hence ratio at most .48. Summing the geometric tails gives errors below \(10^{-7}\) for both \((H_1-1)/\nu\) and \((H_2-1)/\nu\) and below \(10^{-5}\) for \(H_1'\). The formula for \(\beta\) subtracts the two divided remainders after multiplying the former by \(1+H_1\), in the order
\(( (H_2-1)/\nu-(1+H_1)(H_1-1)/\nu )/H_1^2\).

Use the interval conventions of 18-high. The check subdivides \(c,v\) uniformly into 160 and 240 intervals. On each half of the sixth, from an enclosed reflection endpoint to \(z=0\), use 128 equal subdivisions. On each, add the signed length times the interval for the integrand to enclose the next value of \(h\), and take the hull of the successive enclosures to bound (3) throughout that panel. Run in the experiments directory.

    clang++ -std=c++20 -O3 -ffp-contract=off -Wall -Wextra -Werror \
       -fsanitize=undefined -fno-sanitize-recover=all 18-cap.cpp -o /tmp/cap18
    /tmp/cap18

My run printed success.


## Larger disk

A second bound is
\[
        \|G-\mathrm{Id}\|_{\mathrm{op}}\le .115\sqrt y,\qquad 0<y\le1.13 .
\]
Use \(v\le.548\), so \(\nu<.301\). The term of degree 70 is now the last retained term. The same Cauchy argument uses ratio at most \(.301/.45\), with errors below \(2.1\cdot10^{-11}\) and \(1.5\cdot10^{-9}\) for the divided remainder and derivative, respectively. Thus the code's existing tail allowances still suffice. In (3) check the bound \(.0529/(Q+.23v\sqrt Q)\). I obtained success with these substitutions in the experiments directory.

    sed -e 's/N=34/N=70/' -e 's/t.b<.216/t.b<.301/' \
        -e 's/I(441)/I(529)/' -e 's/I(21)/I(23)/' \
        -e 's/I(464)/I(548)/' -e 's/M=160,N=240,n=128/M=240,N=400,n=240/' \
        18-cap.cpp >/tmp/large18.cpp
    clang++ -I. -std=c++20 -O3 -ffp-contract=off -Wall -Wextra -Werror \
        -fsanitize=undefined -fno-sanitize-recover=all /tmp/large18.cpp -o /tmp/large18
    /tmp/large18
