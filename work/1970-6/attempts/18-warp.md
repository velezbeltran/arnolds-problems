# [1970-6](../../../catalog/1970/1970-6.json) · Refined principal cap metric

29 December 2026. **Candidate estimate** for [17-anchor10](17-anchor10.md), using the formulas and notation of [18-cap](18-cap.md). Let \(G\) here denote the **inverse** metric, acting on the polar derivatives of the stream, and take angle zero at the maximum of \(u_1\), with increasing angle in the flow direction. For \(0\le\phi\le.56714\), \(0<y\le1.54\), the estimates are
\[
 \|G-\mathrm{Id}\|_{\rm op}\le .132\sqrt y,\qquad
 \left|(G_{11}-G_{22})/2+iG_{12}-.4\sin(\phi/3)\,r e^{-3i\theta}\right|
 \le .045\sqrt y .
\]
The file [18-warp.cpp](../experiments/18-warp.cpp) uses \(0\le v\le .64\), sufficient since \(4(.64)^2/(1+.192^2)^{3/2}>1.54\).

For orientation, use the sixth from the maximum of the first phase to the next reflection. At the start the middle lifted phase equals the smaller neighbor. At the end it equals the larger. Thus \(p\) increases from the smaller to the larger root. In this sixth we have
\[
 d\theta=\Omega\,Q\,dz/(d\sqrt g),\qquad
 dh=(v w+D_1)Q\,dz/(d\sqrt g),
\]
where \(h=v\eta\) with sign as in (8) of [18-high](18-high.md). The endpoint values of \(h\) vanish by reflection. Inverting the unit determinant physical metric gives
\[
 G_{11}=a/b,\qquad G_{12}=-A\eta/q=-3v a h/(\sqrt{A_0}m),
 \qquad G_{22}=(1+G_{12}^2)b/a.
\]
Indeed \(Z_\theta=\mathcal V/\Omega\) and \(dX/dr=r\Omega/q\). Thus the real and imaginary parts before subtracting the explicit harmonic, divided by \(v\), are
\[
 (\Delta/A_0-v\beta)(a+b)/(2ab)-9vab h^2/(2A_0m^2),
 \qquad -3a h/(\sqrt{A_0}m).
\]
The harmonic has amplitude \(.4\sin(\phi/3)\,r/v=1.6 c\sqrt{H_2/3}/A_0\) after division. The code compares the squared difference with \(.09^2/Q\) and tests (3) of 18-cap against \(.264^2/(Q+.264v\sqrt Q)\). Reflection conjugates both expressions in the complex difference, and the other sectors follow by rotation.

The series of 18-cap now retain degree 99. On the complex disk of radius .57 the same nonnegative majorant gives \(|\delta|\le1-.24/.43^{1/3}<.683\), hence \(|H_1|<16\) by the coefficient bound at radius .75. For \(s=.41/.57\) the divided tail and derivative tail are bounded by
\[
 (16/.57)s^{99}/(1-s)<7\cdot10^{-13},\qquad
 (16/.57)s^{99}(100-99s)/(1-s)^2<8\cdot10^{-11}
\]
respectively, within the existing allowances.

The code starts with 192 by 240 parameter rectangles and 128 panels per half of the sixth. On failure it subdivides that rectangle into four by six with 640 panels per half. The angle integration starts at each reflection endpoint as in the integration for \(h\), measuring unsigned distance in \(3\theta\). At the upper endpoint negate the cosine, retaining the sine. The midpoint Taylor evaluations of cosine and sine through degrees 30 and 31 at arguments of modulus at most 3.5 have remainders below \(10^{-14}\). Add the argument radius by the mean value theorem and \(10^{-12}\) for the Taylor remainders and rounding of this allowance. All other interval conventions are as in 18-high.

    clang++ -O3 -std=c++20 -ffp-contract=off -Wall -Wextra -Werror \
       -fsanitize=undefined -fno-sanitize-recover=all 18-warp.cpp -o /tmp/w18
    /tmp/w18

My run from the experiments directory printed success.

## Anisotropy through a larger radius

For \(0<y\le1.90\) and \(M=(G_{11}-G_{22})/2+iG_{12}\), a second run gives
\[
 |M|\le.148\sqrt y,\qquad
 |M-.45\sin(\phi/3)\,r e^{-3i\theta}|\le .042\sqrt y .
\]
Use \(v\le .709\) since \(4(.709)^2/(1+.192^2)^{3/2}>1.90\). In the two geometric bounds take \(s=.503/.57\), degrees through 210, replacing the indices \(99,100\) in the bounds by \(210,211\), respectively. The errors are below \(1.1\cdot10^{-9}\) and \(2.4\cdot10^{-7}\). Instead of (3) check the squared modulus directly. The following substitutions printed success.

    sed -e 's/N=99/N=210/' -e 's/t.b<.41/t.b<.503/' \
        -e 's/gain=I(8)/gain=I(9)/' -e 's/I(90)/I(84)/' \
        -e 's@I radial=.*@I radial=sq(re)+sq(im);@' \
        -e 's@I target=.*@I target=sq(I(296)/1000)/Q;@' \
        -e 's/M=192,N=240/M=256,N=384/' -e 's@I(64)/100@I(709)/1000@' \
        -e 's/test(128)/test(208)/' -e 's/test(640)/test(920)/' \
        18-warp.cpp >/tmp/warp190.cpp
    clang++ -I. -std=c++20 -O3 -ffp-contract=off -Wall -Wextra -Werror \
        /tmp/warp190.cpp -o /tmp/warp190
    /tmp/warp190
