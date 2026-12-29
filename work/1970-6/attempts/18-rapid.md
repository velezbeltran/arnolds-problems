# [1970-6](../../../catalog/1970/1970-6.json) · Collar geometry at a nonzero triangular phase

29 December 2026. **Candidate auxiliary estimate** for the basic equal-amplitude triangular triple with \(|\phi|\le.20\). Use the uniform angular coordinate measured from a reflection section, such as the maximum of \(u_1\). Put \(y=1/\Omega\), \(dI=\mu(y)\,dy=|dH|/\Omega\) and \(g=\partial_y\log\mu\). For \(y\ge2.88\) on any of the three cells I get
\[
 y^2|Z_y|^2<2.4,\qquad
 |g|\le\begin{cases}1.3&\text{hexagon},\\3.3&\text{triangle}.\end{cases}
\]
For \(y\ge20\) the respective bounds include \(g\le-.8,\ -1.6\). Here \(Z\) is physical position at fixed time angle. The choices of reflection section differ by constant angular shifts or reversals, so the estimates apply to the angles in [20-rapid](20-rapid.md). In particular angular Parseval gives
\(\sum_n y^2|h'_n(y)|^2\le 2.4\langle|\nabla h|^2\rangle\).
The result uses [18-high](18-high.md) and [17-end](17-end.md).

## Compact radial range

In the notation of 18-high put \(X=\log(x_c/x)\), \(w=y_X/y\). Then
\[
 \mu=x/w,\qquad g=-\Omega(1+w'/w)/w,\qquad
 y^2 |Z_y|^2\le \rho/(Xw^2)
\]
by the frame there. For \(0\le X\le10\), the check [18-rapid.cpp](../experiments/18-rapid.cpp) covers \(c\in[0,.067]\) or \([1.49,2.04]\), enclosing the physical parameters by \(c=\tan(|\phi|/3)\) and \(\tan((\pi\pm\phi)/3)\). It checks \(y<20\) and skips panels with \(\Omega>25/72\), which include all panels at \(X<2\). To evaluate \(w'\) use (5) of 18-high,
\[
 w'=U''F'/F+(U')^2(F''/F-(F'/F)^2),\qquad
 U''=U/9+ae^{-2X/3}/3 .
\]
For a local period series with code radius \(r\), the second derivative error after degree 94 is at most
\(8r^{-2}\sum_{i\ge95}i(i-1)(.61)^{i-2}<2^{-46}r^{-2}\)
by the same recurrence bounds and geometric summation. Use the other interval conventions there unchanged. My run in the experiments directory gave 614 and 3649 accepted boxes respectively.

    clang++ -I. -std=c++20 -O3 -ffp-contract=off -Wall -Wextra -Werror \
        -fsanitize=undefined -fno-sanitize-recover=all 18-rapid.cpp -o /tmp/rapid18
    /tmp/rapid18

## The end

For \(X\ge10\), write \(Y=\log(4l^3/x)=X+3\log(|1-3c^2|/(1+c^2))\ge9.9\), \(l=\cos\phi\). By (1) of 17-end,
\(y^2|Z_y|^2\le(1.45/.98)^2<2.4\).
Let \(m=6,3\) respectively, \(d=\sqrt3/2,\ a=2\pi d l/m,\ D=ay\). By the period estimates there
\[
 |D-Y|<.014,\qquad |D'-1|<.016,\qquad |D''|<.009 .
\]
For the last estimate use \(D=N/(1-r)\), \(r=4l^2\sigma e^{-Y}\), \(z=-27\sigma e^{-Y}/(1-r)^3\) in that expansion. Then \(|r|<.000201,\ |z|<.00136,\ |z'/z|\le1.001,\ |(\log|z|)''|<.001\). Each bracket \(Y+3\log(1-r)-d_j\) is bounded by \(Y+.001\) and its first two derivatives by \(1.001,.001\). Hence
\[
 |N''|\le .001+\frac29\sum_{j\ge1}|z|^j
   [(1.004 j^2)(Y+.001)+2.005j+.001]<.0048 .
\]
Here use \(|z|\le .00136e^{9.9-Y}\) and sum geometric series and their derivatives at the left endpoint. Differentiating \(N=(1-r)D\) twice adds at most \(.000201(2.032+9.914)\) before dividing by \(1-r\), proving the third bound.

Finally
\[
               -g=\frac a{D'}(1+D''/D'-D'/D).
\]
Use \(.888<a<.907\) on the hexagon and twice these endpoints on a triangle. This gives the asserted absolute bounds. For \(y\ge20\), \(D\ge17.76\), so the right side is at least
\((a/1.016)(1-.009/.984-1.016/17.76)\),
proving both decay estimates.
