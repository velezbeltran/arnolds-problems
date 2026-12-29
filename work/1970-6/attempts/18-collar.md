# [1970-6](../../../catalog/1970/1970-6.json) · Weighted resonance collars

29 December 2026. **Candidate auxiliary proof.** In [17-deltoid](17-deltoid.md) let \(y=\Omega_c/\Omega\), \(x=|H+1|\), \(R_y=R_H|dy/dH|^2\), \(dI=\mu(y)\,dy=|dx|/\Omega\). The subscript on \(R_y\) denotes coordinate choice. For positive order \(j\), set \(R=j\Omega_c/\omega\), \(0<\omega\le.34\), with \(\Omega_c=1.5\) on the hexagon and \(.75\) on the triangles. The result concerns the singular multiplier only.

For a coefficient \(v\) with \(v(R)=0\), put \(s=R-y\). Then
\[
                 R_y/y^2\ge\min(.4(y-1),.70). \tag{1}
\]
Use \((N,\delta)=(50,.08)\) or \((150,.026)\). If \(R\le4N\) on the hexagon or \(R\le N\) on a triangle,
\[
 \int_{0<s<R/N}\frac y{s}|v|^2dI
 \le \delta\int_{0<s<R/N} R_y|v'|^2dI. \tag{2}
\]
For larger \(R\), put \(C=8\) on the hexagon and \(20\) on a triangle. Then
\[
 \int_{0<s<R/C}\frac y{s}|v|^2dI
 \le (N-1)\int_{1<s<R/C}|v|^2dI+
     \delta\int_{0<s<R/C}R_y|v'|^2dI . \tag{3}
\]
In both cases the remaining positive-side region has \(y/s\le N-1\). In (3) the inner part \(0<s<1\) alone satisfies (2) on that smaller range.

## Weights

In addition to (1) the check below gives, with \(g=d\log\mu/dy\),
\[
 \begin{array}{c|ccc}
 &y\text{ range}&R_y/y^2\text{ lower bound}&g\text{ bound}\\\hline
 \text{hexagon}&y\ge4.3&.60&g\ge-.62\\
 &y\ge175&.74&g\le-.58\\
 \text{triangle}&y\ge2.15&.60&g\ge-2.5\\
 &y\ge47&.74&g\le-2 .
 \end{array}
\]
Use \(\chi(s)=\mu(R-s)\) on \(0<s<a\) where \(a=R/N\) in (2) and \(a=1\) in (3). Thus \(\chi(s)/\chi(t)\le e^{k(s-t)}\) for \(0<t<s\), with \(k=.62,2.5\) respectively and \(ka\le2.5\). Cauchy from \(v(R)=0\) gives
\[
 \chi(s)|v(R-s)|^2
 \le\frac{e^{ks}-1}{k}\int_0^a\chi(t)|v'(R-t)|^2dt.
\]
Multiply by \(R/s\) and integrate. The factor is \(Ra\sum_{m\ge1}(ka)^{m-1}/(m!\,m)\le2.24 Ra\) by summing through 14 and bounding the tail geometrically. Since \(2.24/N<.6\delta(1-1/N)^2\), this proves the inner bounds.

On \(1\le s\le R/C\), complete the derivative square with flux \(F=-A(R-Cs)\), \(A=2.4,.6\) respectively. With derivative in \(s\) this gives a lower bound for \(\delta\int R_y|v_s|^2\chi\,ds\) by the integral of
\[
 (-F'-(\chi'/\chi)F-F^2/(\delta R_y))|v|^2\chi,
\]
since the boundary term \([\chi F|v|^2]\) is nonnegative. Write \(\gamma=.58,2\) respectively. As \(y\ge175,47\) respectively, the coefficient is bounded below by
\[
 \left(A\gamma-\frac{A^2}{.74\delta R}\right)(R-Cs)-AC
\]
using \(R(R-Cs)\le(R-s)^2\). This is at least \(R/s-N\). Indeed their difference is concave in \(s\). At \(R/C\) use \((1+A)C<N\), and at one use \((A\gamma-1)R+N-AC(1+\gamma)-A^2/(.74\delta)\), positive at the stated lower cutoffs for \(R\) and increasing. This proves (3).

## Exact interval verification

Set \(H=-1+\sigma x,\ \sigma=\pm1\), \(a=4-\sigma x,\ b=1/2+\sigma x,\ X=xy,\ u=1/y,\ W=-x y_x\). The period satisfies
\[
 (D y_H)_H+Hy=0,\qquad D=(H+1)(H-3)(H+3/2).
\]
Indeed substitute \(z=27(H+1)/(4H^3)\) and \(Hy\) into the differential equation in [18-hex-period](18-hex-period.md), then extend by continuity. Since \(\mu\) is proportional to \(y/|y_H|\), differentiation gives
\[
 g=u-\frac{1-\sigma x/a+\sigma x/b}{W}
       +\frac{\sigma(1-\sigma x)X}{abW^2},\qquad
 R_y/y^2=\frac{B W^2}{X^2+(r/3)(2X-\sigma r(1+r)W)^2}
\]
with \(B,r\) of 17-deltoid.

Run **python3 work/1970-6/experiments/18-collar.py**. This uses the integer interval class of [16-diagonal.py](../experiments/16-diagonal.py) and AGM enclosures of [18-deltoid.py](../experiments/18-deltoid.py). Let \(v=\operatorname{AGM}(1,\sqrt{1-m})\), \(p\) its logarithmic slope in the second input. As in 17-deltoid, \(u=A_0 v,\ W=L_0 X+F_0 p/(2A_0v)\). The ratio \(p/v\) decreases with the complementary modulus from \(2/\pi<.637\) by the integral of \(2\cos^2t/(\pi\sqrt{1-m\sin^2t})\). At the saddle use \(X\le\sqrt{x/c}/A_0\) with \(c=(1-m)/x\), since \(v\ge\sqrt{1-m}\). At a center, to test the second option in (1) when the constant .70 is unavailable, bound \((1-u)/B\) by
\[
 \frac{1-A_0^2}{B(1+A_0)}+A_0\frac mB [1/4,1]
\]
as in 17-deltoid. The code cancels common zeros before evaluation. It bisects at integer midpoints until all required comparisons pass. The run gave 77 triangle and 195 hexagon boxes. No numerical circle integration enters the estimates. The potentially sensitive points are the sign of the logarithmic derivative and the outer boundary flux.
