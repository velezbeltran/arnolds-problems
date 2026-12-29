# [1970-6](../../../catalog/1970/1970-6.json) · Real coefficient inversion with a guarded nome

29 December 2026. **Candidate auxiliary certificate.** [20-pairphase.h](../experiments/20-pairphase.h) supplies the signed pair \(a,b\) of [20-signed](20-signed.md). Inputs and outputs except the cell index are signed integers in units \(2^{-58}\). For \(c=0,1,-1\) set
\[
 \beta=(2\pi c-\phi)/3,\qquad
 E=-\cos\phi+4\cos^3\beta\,e^{-p}.
\]
For negative phase use the reflection of 20-signed by negating the phase lifts and changing cell sign, then shifting angle by \(\pi\), giving the pair \((-b,-a)\) and leaving the nome unchanged. Pass exact dyadics \(p,\phi\) in the asserted ranges (including \(10^{-8}\le p\le25,\ |\phi|\le.20\)) and a signed approximation to \(q=ab\) with absolute error at most \(2^{-58}\) for those same inputs. Use C++20 with signed 128-bit extension, 64-bit long long and assertions enabled. The call

    phase20::compute(c,p,phi,q,a,b);

on **successful return** gives each of \(a,b\) with absolute error below \(5\cdot10^{-13}\). The proof does not assume a continuous inverse will be well-conditioned at a limiting center. Failed checks would have to be resolved separately in any application.

## Endpoint equation

Write \(C=|\cos\beta|,\ S=C\tan\beta\). At extrema of \(u_1\) the other phases are equal, by the reflection argument in 20-signed. Write \(y=\tan((\beta-u_1)/4)\). The trigonometric product for \(H+\cos\phi\) gives
\[
 \big(C(1-y^2)-2Sy\big)(C+Sy)^2=C^3e^{-p}(1+y^2)^2 .          \tag{1}
\]


The branch from zero uses both linear-in-trigonometric factors positive. Each of the positive and reflected negative rays reaches its first zero before \(y\) has magnitude 2. Indeed for \(C\ge.99\) the first factor already changes sign before this bound. For the two triangles \(C<.56,\ |S|>.82\) and one of the factors vanishes before magnitude one. The left side divided by \((1+y^2)^2\) decreases strictly outwards until then. Differentiating gives
\[
 -\frac{2y(C+Sy)(3-y^2)}{(1+y^2)^3}.
\]
The central branch terminates before \(|y|=\sqrt3\) by the same bounds. Let the roots be \(y_+,-y_-\) with both \(y_\pm>0\). The larger root magnitude is \(y_+\) when \(S<0\) and \(y_-\) when \(S>0\), because the odd part of the left side is \(-2Sy^3\).

Put \(z=|q|,\ r=\max(a,-b),\ s=z/r\) and \(\alpha=|\arctan y_+-\arctan y_-|\). The endpoint identity (3) of 20-signed gives
\[
 F(r,z)=\sum_{j\ge0}
 [A(r^2 z^{2j})-A(s^2 z^{2j})]=\alpha,\qquad
 A(t)=\arg(1+te^{i\pi/3}).
\]
Here \(r\in[\sqrt z,1]\). When \(S<0\) use \((a,b)=(r,q/r)\). When \(S>0\) use \((-q/r,-r)\). At \(S=0\) on the hexagon either rule agrees.



The function \(F\) increases strictly in \(r\), with \(F(\sqrt z,z)=0,\ F(1,z)=\pi/6\) by telescoping. At \(z=0\) use the continuous limits with \(r>0\). Both \(r,s\) increase with \(z\) at fixed \(\alpha\). Indeed for \(z\le t<1\)
\[
 F(t,z)=A(t^2)+\sum_{j\ge1}
   [A(t^2 z^{2j})-A(z^{2j}/t^2)].
\]
The derivative in \(\log z\) is nonpositive term by term since \(xA'(x)=(\sqrt3/2)x/(1+x+x^2)\) is increasing through one. Use \(F(s,z)=-\alpha\) for the other magnitude. Consequently it suffices to invert at the two endpoint values of \(z\), even when the given nome is zero. In the latter case the smaller signed entry ranges over the symmetric enclosure given by the larger \(s\).

## Short test for the sign

Set \(w=e^{i\pi/3}\). Compute
\[
   B=1+\sum_{j\ge1} z^{j(j-1)}
               [w^j r^{2j}+w^{-j}s^{2j}].
\]
Its argument is \(F(r,z)\). To see this for \(0<z<1\), the nonvanishing-at-one Laurent product
\(P(t)=\prod_{j\ge0}(1+tz^{2j})(1+z^{2j+2}/t)\)
satisfies \(P(z^2 t)=t^{-1}P(t)\). Its Laurent coefficients are therefore a common positive constant times \(z^{j(j-1)}\). Positivity follows by evaluating at one. Set \(t=wr^2\). The argument claim follows and extends to \(z=0\) directly.


Thus the sign used by the code is the sign of
\[
  2\Im B\,(1+y_+y_-)-2\Re B\,|y_+-y_-|.                      \tag{2}
\]
This remains valid for \(z\le r<\sqrt z\), where \(F\in[-\pi/6,0]\). For a lower bracket below \(\sqrt z\) one may simply declare a negative sign.

## Arithmetic verification

All internal units are \(Q^{-1}=2^{-104}\) except for integer indices and the final conversion. The multiplication helper splits each numerator at bit 52. It omits a nonnegative low product below one output unit, then rounds the cross terms down. Error is below two units. The elementary constant \(D/Q\) is within one unit of \(\sqrt3/2\) by squaring. For range safety, the parameters and trigonometric and endpoint values passed to multiplication have magnitudes below 40. In the series, \(r\le1,\ z\le.921\) and whenever division is taken \(z\le r\) is checked. Hence even the crude bounds 131 on the partial doubled real sum and 66 on the partial imaginary sum suffice. The Newton iterates below remain below 3. Products of two scaled numbers of magnitudes below 256 have high-product numerators bounded by \((257\cdot2^{52})^2<2^{121}\), and the cross sum is smaller. All other additions and shifts, including the input conversions, are within signed limits.

The subroutine for (1) proposes its point by binary search and then checks the signs at offsets
\(g=2^{-66}\) if \(p<.1\), \(2^{-57}\) otherwise. For clarity, all following error counts through the end of this paragraph are in internal units.


The trigonometric Horner sums at \(|\phi/3|\le.067\) have tails below one unit by the first omitted terms. Their per-stage rounding losses, including the error below three units in the argument square, are at most eight with previous errors attenuated by at least half. Thus after the final sine factor and angle addition the errors in \(C,S\) are below 100. The exponential polynomial has tail at most \((25/64)^{23}/23!\) in ordinary units, below one internal unit. Its error before squaring is below ten since each stage adds at most three units and attenuates by at least half. Six squarings cost less than 1000 units total by doubling with two units added at each step (the argument is negative and the exact exponential at most one). The error in \(C^3 e^{-p}\) is below 1500. Substitution on \(|y|\le2\) gives error below \(10^5\) by multiplying these bounds by the factors in (1), each of \(C+Sy,C(1-y^2)-2Sy\) being computed to within 800. This suffices for the sign tests with threshold \(10^6\). If a factor tests nonpositive the point is already beyond its first zero or within 800 units in factor value, where the right side is still greater than \(10^{-12}\) in ordinary units. These checks prove error at most \(g\) in both proposed magnitudes.

For the nome test normalize the numerator and denominator in \(z/r\) by doubling until the denominator \(d_0\in[1/2,1]\). The residual of \(x\mapsto x(2-d_0x)\) measured by \(|1-d_0x|\) is squared up to \(8/Q\) rounding, starting at most \(1/2\). After eight iterations it is below \(20/Q\), by iteration of this inequality, and the quotient error is below \(50/Q\).


Retain through index 32. The tail has modulus below \(2\cdot.921^{1056}/(1-.921^{66})<10^{-35}\). The squared ratio has error below \(110/Q\), so its powers have errors below \(4000/Q\) by multiplying at most 32 times. For the powers \(z^{j(j-1)}\) the successive factors \(z^{2i}\) have errors at most \(4i/Q\), giving total errors below \(3000/Q\). Early termination when a stored factor is zero gives the same bound for all later factors by monotonicity of the exact powers. Summation gives errors below \(2\cdot10^6/Q\) in each doubled component. In ordinary units
\(\sum_{j\ge1}.921^{j(j-1)}<3.2\) by the first 16 terms and geometric tail. Thus \(|2\Re B|<14.8,\ |2\Im B|<11.1\) by bounding the difference of the two powers by one in the imaginary part. In (2) the sine numerator error is at most \(2g\), the cosine one at most \(2.61g\), since both roots have checked magnitudes below 1.3. For the imaginary coefficient use the sharper \(|2\Im B|<5.55\) from \(2|\sin(j\pi/3)|\le\sqrt3\). The aggregate error is then below
\[
 (14.8\cdot2+5.55\cdot2.61)g+10^7/Q<60g.
\]
Here the tests that shortcut from a rounded square below \(z-4/Q\) are valid since that square is within two internal units. At the upper test the square is checked to exceed \(z+4/Q\).


At either endpoint of the nome enclosure the success of the two final sign checks gives error below \(4.01\cdot10^{-14}\) in the stored \(r\), using the initial bracket width and 60 bisections **only** to bound the distance between the two unpadded endpoints. The stored quotient gives error below \(4.02\cdot10^{-14}\) in \(s\). Indeed for the exact radius \(r_*\) and proposed \(r\),
\[
 |z/r-z/r_*|\le |r-r_*|\,r_*/r
\]
by \(z\le r_*^2\) and \(r\ge1/150000\). At zero nominal nome the second component is enclosed symmetrically from the upper endpoint. Finally the asserted spread of each pair of proposals is below \(8\cdot10^{-13}\). Taking the midpoint, truncating to the output unit and assigning signs therefore gives the promised error.

