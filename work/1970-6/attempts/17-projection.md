# [1970-6](../../../catalog/1970/1970-6.json) · Secondary projection certificate details

29 December 2026. **Companion estimates for [17-cross](17-cross.md).** These justify [17-cross.h](../experiments/17-cross.h) in the six-row computation when using Fourier orders through physical radius 64. The sufficient analytic energy entry here is \(E-.001\) before the separate error allowances for the variational comparison. Thus its real value is below \(E\) everywhere. Values outside the parameter set of the variational comparison are relevant only for interpolation.

## Complex estimates

Write \(h=.787+.037x,\ t=.195(1+y),\ t=t_*\) in the preceding notation. Allow either \(x\) or \(y\), but only one at a time, to vary in the closed Bernstein ellipse of log radius .652 about \([-1,1]\), with the other in \([-1,1]\). Then both \(E-.001\) and \(\mathcal W X\) have holomorphic extensions to neighborhoods of these sets satisfying
\[
 |E-.001|<20000,\qquad |\mathcal W X|<10^{11}
\]
on the indicated modes. We first justify the geometric parameter bounds by the auxiliary computation [17-ellipse.cpp](../experiments/17-ellipse.cpp) in the experiments directory:

    clang++ -O3 -std=c++20 -fsanitize=undefined -fno-sanitize-recover=all 17-ellipse.cpp -o /tmp/e17
    /tmp/e17
    862 accepted

The file includes the same real interval functions as 17-cross.cpp. Check the two rectangles
\[
 (\Re h,\Im h,\Re t,\Im t)\in
 \begin{cases}
 [.741,.833]\times[0,.026]\times[0,.39]\times\{0\},\\
 [.75,.824]\times\{0\}\times[-.044,.434]\times[0,.137].
 \end{cases}
\]
These and their conjugates contain the required sets since \(\cosh(.652)<1.221,\ \sinh(.652)<.700\). For a complex square root use \(x+iy\) with \(x=\sqrt{(|z|+\Re z)/2}\), \(y=\Im z/(2x)\), checking positivity of \(\Re z\) throughout. With \(A=\sqrt{1+t^2}\), \(u=1/A-(2h-A)/(1-t^2)\),
\[
 D=4/A^2-4uA,\quad \sigma=\sqrt{3D}/4,\quad
 v=2\sigma A/3,\quad C=\frac{2D\sqrt{1+v^2}}{u A^2\sqrt{1-uA}}.
\]
The last identity follows from \(pq=D/u^2,\ (p-q)/4=k/u+t,\ k+ut=t/A\). Recursively split a widest coordinate to verify
\[
 \begin{array}{c|cc}
 &\Re &|\Im|\\\hline
 \sigma &[.470,.770]&\le.155\\
 v &[.300,.585]&\le.110\\
 C &[3.5,35]&\le25 .
 \end{array}
\]

Take \(\theta=\arctan v,\ \alpha_0=\pi-2\theta\) by continuous branches. Then \(|\Im\theta|\le\operatorname{atanh}(.11)<.111\) and \(.29<\Re\theta<.54\) by averaging the arguments \(\arctan(\Re v/(1\pm\Im v))\), or by the double-angle formula. We have \(.060<|\epsilon|<.103,\ |\log(C/R)|<7.4,\ |L|<34,\ |\Im(2\epsilon L)|<1.53\). Also \(X_*=((-1+it)/A)^m\) by parity, with modulus below \(\exp(128\operatorname{atanh}(.137))<5\cdot10^7\). For the projection series replace conjugation by the expression with the signs of the explicit imaginary units reversed. Each parenthetical reciprocal difference in \(J_j\) is bounded by 2.5 and the phase has modulus below 2.2. The angular cosine costs at most \(\exp(.111j)\). The sum of the weighted absolute factorial terms before the factors 2.5 and 2.2 is bounded by
\(\exp(2\cdot1.12\exp(.111))<13\)
by summing the two powers independently. These estimates give the stated projection bound.

For energy, define
\[
 H(a)=\frac{\pi\sinh(\epsilon(\pi/2-a))}{\epsilon\cosh(\pi\epsilon/2)},
 \qquad S_w(a)=\tfrac12\sum_{\pm}
       \frac{e^{-w\pm ia}}{1-e^{-2w\pm2ia}} .
\]
Then \(E\sigma^2/(2B_0)\) continues as
\[
 \frac{2L H(0)+(\sin(2\epsilon L)/\epsilon)H(\alpha_0)}4
 -2\int_0^\infty\!\!\int_0^\infty
 \frac{\sin(\epsilon s)}\epsilon
 \left[S_{s+t}(0)\cos(\epsilon t)
       +S_{s+t}(\alpha_0)\cos(\epsilon(2L-t))\right]\,ds\,dt .
\]
For real parameters use the cosine series of \(H\) from 18-local and two ordinary Laplace transforms for \(1/(j^2+\epsilon^2)\) and the real part of \(1/(j+i\epsilon)\) with phase. Interchanging sum and integral is justified by comparison to \(\sum j^{-3}\). For complex parameters \(S_w(\alpha_0)\) is bounded by \(1.5e^{-w}\) since \(|1-r e^{\pm 2i\Re\alpha_0}|\ge .90\) for \(r\ge0\), and \(S_w(0)\le e^{-w}(1+1/(2w))\). Thus absolute convergence is uniform, with the integral including its factor 2 bounded by
\[
 2\int_{s,t>0} s e^{-.897(s+t)}
        (1+1/(2(s+t))+1.5\cdot 2.5)\,ds\,dt <16 .
\]
As \(|H(0)|,|H(\alpha_0)|<6\), the bounds prove the energy claim. This continuation avoids using the real oscillatory sum off its real domain.

## Fixed-point evaluation at the real nodes

Assume the including routine supplies \(p,q,\sigma,A,t\) within \(10^{-19}\) in absolute value, \(\pi,\omega,d\) within \(10^{-25}\), the \(2^{108}\)-scale real fixed-point functions of the checker, and its signed shifts. Assume the input row has the stated \(2^{77}\) scale and the \(m\)-moment has phase multiplier \(-i\). Use secondary_node after setting the geometry, then energy17 and subtract17. For all real nodes in the interpolation rectangle the following absolute errors suffice:
\[
 \begin{array}{c|c|c}
 &\text{target}&\text{error}\\\hline
 \mathrm{energy17} & E-.001 & .000002\\
 \text{change in row 4 (zero based)}
          & i\mathcal W X & 10^{-12}.
 \end{array}
\]
The header requires nonnegative \(m\) and signed \(n\) with \(m+n\) even, \(0<m^2+3n^2\le4\cdot64^2\). In particular \(|n|\le73\). No sign test is performed by this header alone.

Here is the real energy truncation. In the first fraction of \(E\), sum the term with denominator \(j^2\) exactly using
\[
 \sum_{j>0\ {\rm odd}}\frac{\cos(ja)}{j^2}=
       \pi^2/8-\pi a/4,\qquad 0\le a\le\pi .
\]
This follows by taking \(\epsilon\to0\) in \(H(a)/4\). For the remaining difference and the second fraction take odd \(j\le511\). In the omitted terms retain the contribution \(-2\sum j^{-3}\) of the second fraction, approximated by \(-1/(2\cdot512^2)\). In the brackets before the prefactor the following bounds apply.

* The midpoint replacement error on \([512,\infty)\) for \(x^{-3}\) with width 2 is at most \(4/512^4\), by the second derivative bound on each panel. The replacement of \(j/(j^2+\epsilon^2)^2\) by \(j^{-3}\) costs at most \(4\epsilon^2\sum_{j>511}j^{-5}\) with the summand factor 2 included.
* With \(L<20,\ \epsilon<.1,\ |\sin(2\epsilon L)/\epsilon|<17\) here, the first fraction has tail error bounded by \(.57\sum_{j>511}j^{-4}\).
* The oscillatory tail in the second fraction has absolute value bounded by \(2(513^{-3}+.1\cdot513^{-4})/.55\). Indeed the partial sums of \(\cos(j\alpha_0)\) over consecutive odd indices have modulus \(\le1/\sin\alpha_0\). Both real coefficients decrease in absolute value to zero since the factors are \(j/(j^2+\epsilon^2)^2\) and \(1/(j^2+\epsilon^2)^2\).

Even taking all integer indices in the first two bounds and multiplying by \(2B_0/\sigma^2<59\), the total is below .0000018. Here one may use the node assertions \(.5<\sigma<.75,\ 1/3<v<.6,\ 7<C<32\), with \(10^{-12}\) slack for representation errors.

The projection is easier at radius 64. Use \(|K|R/2\le1.12\). In the series omit \(j\ge27\) and radial index \(a\ge20\), dropping absolute factorial weight below \(10^{-25}\) by the first omitted term and the geometric ratio on each tail. For each reciprocal expand through power 22 in \(i\epsilon\), with error below \(2\cdot10^{-23}\) since the denominators before this expansion are positive integers and \(\epsilon\le.0961\). The omitted projection is below \(10^{-19}\). Here tab17 caches the real coefficients of the reciprocal differences with their signed factorial weights. For each geometry use Horner followed by the phase multiplication, deferring \(i^j\) until the angular recurrence. Indeed after multiplication by \(-i\) the second conjugated term in the formula for \(\mathcal W\) has positive sign, and the remaining sign in both terms is \((-1)^{(j-1)/2}\). The two angular factors are obtained from powers of \(e^{-i\beta}e^{\pm i\theta}\), taking their real parts. The center phase uses powers of \((-1+it)/A\). Only the subtracted projection is shifted down by 31 bits.

For clarity the following error budget for the remaining arithmetic is generous. Scalar rounding in multiplication, positive root, or division costs at most \(2^{-108}\). On the real row use the node assertions above, \(A\in[.99,1.1]\), \(1\le q\le p\le13\) (up to \(10^{-12}\) slack), and \(|t|\le.4\). The bound on \(p\) is also asserted by the including code. At a nonzero Fourier order the unscaled length used to form angular directions is at least 2. The arctangent, log and trigonometric evaluations in this header each have error below \(10^{-22}\) at their supplied arguments. For arctangent the five half-angle steps reduce to modulus \(<1/8\), followed by the alternating series through degree 39 with factor 32. For log the four square roots reduce the hyperbolic series argument below \(1/5\) with the series through degree 57 and factor 32. For sine and cosine use their Taylor errors through degree 45 and 44 respectively on \([-2,2]\). In these recurrences the scalar rounding allowance \(10^7\cdot2^{-108}\) suffices by summing the errors in the at most 200 operations with amplification below \(10^4\) (the log arguments here are \(2\) and \(C/(2R)\) between 99 and 458). In particular successive square roots and half-angle maps have real derivative at most 1 on the inputs, and successive series powers after reduction contract. With \(z=2\epsilon\log(C/R)\), the code uses \(\cos(2\epsilon L)=-\cos z\), \(\sin(2\epsilon L)=\sin z\).


More explicitly \(\epsilon,v\) have errors below \(10^{-19},2\cdot10^{-19}\) respectively by the input bounds. The relative error of \(C\) is below \(3\cdot10^{-18}\) by its product expression in the header (\(p,q\ge 1-10^{-12}\)). The log error is thus below \(4\cdot10^{-18}\), the phase shift and the two unit vectors of angle \(\pm\theta\) have errors in complex modulus below \(2\cdot10^{-18}\), the center unit below \(4\cdot10^{-19}\). Iterating the products gives errors below \(10^{-16}\) at all used center powers and angular powers in the projection. This uses \(128\) and \(25\) powers respectively, with fewer than \(4\cdot2^{-108}\) absolute rounding error per complex product. In the cache the errors of the signed factorial weights are below \(10^{-28}\), since the recurrence factors after the first multiplication are below 1 and there are at most 45 steps with states below 2. The reciprocal power coefficients of each radial order also cost below \(10^{-28}\) from division, so even summing 19 errors per coefficient and using the contracting Horner sum costs below \(10^{-24}\) per angular order. As the sum of the absolute factorial weights is below \(\exp(2.24)<10\), and the derivative of each reciprocal with respect to \(\epsilon\) is at most 1, combining phase and angular errors and the final \(2/\sigma\) factor costs below \(10^{-12}\), including both component shifts.

For the energy \(L\) has error below \(10^{-16}\); the angle cosine recurrence, through power 511, has error below \(10^{-14}\) by the same unit-vector estimates. Even treating each error in a cosine, \(L,\epsilon,\sin z/\epsilon,\cos z,\arctan v\) as \(10^{-13}\), and each rounding as a further \(10^{-25}\), the total after the multiplier \(<59\) is below \(10^{-7}\). Indeed in the first sum use the bound \(100/j^2\) on each partial derivative of the initial fraction, and \(100/j^3\) in the second. The two analytically summed base terms and prefactor together cost less than \(10^{-8}\) by the displayed formulas. All the scalar products before summation stay below the signed limit \(2^{19}\) in units of \(2^{108}\) (the largest integer in a denominator is \(511^2\) before adding \(\epsilon^2\)). The accumulated angular sums are much smaller by the absolute bounds above. This completes the header estimates conditional on the stated inputs.
