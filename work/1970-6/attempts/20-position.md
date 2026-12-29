# [1970-6](../../../catalog/1970/1970-6.json) · Position harmonics in the symmetric polygons

29 December 2026. **Candidate auxiliary result.** On the symmetric triangular triple of [17-deltoid](17-deltoid.md) these series give affine shifts in the gradient form. They do not give a sign test by themselves.

Take unit phase covectors \(e_j=e^{2\pi i(j-1)/3}\) identified with vectors in the plane. Let \(Z=x+iy\) be physical position relative to each polygon center. Write \(H+iQ=\sum e^{iu_j}\), phases in \((-\pi,\pi)\), \(r=\sqrt{2H+3}\). Advance \(\theta\) uniformly along \(J\nabla H\), with \(J\) the positive quarter turn. Take zero at maximum \(u_1\) on the hexagon and on the triangle with \(\sum u_j=2\pi\). Transfer to the opposite triangle by inversion. With \(m_d\) the parameter in 17 on the corresponding polygon, set \(K_d=K(m_d), K_d'=K(1-m_d)\) in elliptic parameter convention.

In \(Z=\sum_n Z_n e^{-in\theta}\) the only nonzero coefficients are
\[
\begin{array}{c|c|c|c}
 &n&\tau& Z_n\\ \hline
 \text{hexagon}&1\bmod6&\pi K_d'/(6K_d)&
 4\sin(n\pi/3)/(n\cosh(n\tau))\\
 \text{positive phase triangle}&-1\bmod3&\pi K_d'/(3K_d)&
 2\sin(2n\pi/3)/(n\cosh(n\tau)).
\end{array}
\]
On the negative triangle all signs reverse. For \(\overline Z\) reverse indices. On compact regular annuli the series converge with all fixed orders of derivatives and \(\partial_H Z_n=-n\tanh(n\tau)(\partial_H\tau)Z_n\).

## Single phase

Put \(X=\tan(u_1/2)\). Since \(\dot u_1^2=3(\sin u_2-\sin u_3)^2/4\), the fixed phase sum modulo \(2\pi\) gives
\[
 \dot X^2=\frac3{16}\big[4(1+X^2)-((H+1)X^2+H-1)^2\big].
\]
Set \(C=\sqrt{(3-r)(1+r)}/|1-r|\), \(M=(3-r)(1+r)^3/(16r)\).
Direct substitution gives the following with a new elliptic parameter \(m\), writing \(K=K(m), K'=K(1-m)\).
\[
\begin{array}{c|c|c|c}
 &m& X(u)& u\\ \hline
 r>1&M&C\,\operatorname{cn}(u\mid m)&2K\theta/\pi\\
 r<1&1/M&C\,\operatorname{dn}(u\mid m)&K\theta/\pi
\end{array}
\]
The second line describes the positive triangle. Speeds of \(u\) are \(\sqrt{3r}/2\) and \(\sqrt{3(3-r)(1+r)^3}/8\), respectively. Indeed \(C^2\) is the larger root in \(X^2\). The other root is \(-C^2(1-m)/m\) in the hexagon and \(C^2(1-m)\) in the triangle. Given an interior value of \(u_1\) there are exactly two points from interchanging \(u_2,u_3\), by their sum and cosine sum. Thus one scalar oscillation is one circuit. At the positive maximum \(u_2=u_3\), so \(Q<0\) in the hexagon and \(Q>0\) in the triangle. Direct substitution gives \(Q^2=(3-r)^3(1+r)/4\).

## Contour shift

Define \(\tau\) as \(\pi K'/(2K)\) or \(\pi K'/K\) respectively for now. Write \(D=du_1/d\theta=2X_\theta/(1+X^2)\). By the [Jacobi periods and quarter shifts, DLMF Tables 22.4.1 and 22.4.3](https://dlmf.nist.gov/22.4#iii), translation of \(\theta\) by \(2i\tau\) negates \(X,D\). At \(u+iK'\), \(\operatorname{cn},\operatorname{dn}\) equal \(-i\operatorname{dn}u/(\sqrt m\operatorname{sn}u)\) and \(-i\operatorname{cn}u/\operatorname{sn}u\) respectively. Poles of \(X\) are removable for \(D\). Poles of \(D\) in \(0<\Im\theta<2\tau\) with \(X=-i\) lie exactly at
\[
 \theta=i\tau+\pi/3,\ i\tau+2\pi/3\quad\text{in the hexagon},
 \qquad \theta=i\tau+2\pi/3\quad\text{in the triangle},
\]
modulo \(2\pi\). Their residues are \(+i\). Those with \(X=i\) have opposite real parts and residues \(-i\).

Indeed on the shifted line the squared conditions are respectively \(\operatorname{sn}^2 u=4r/(1+r)^2\) and \(\operatorname{sn}^2 u=(3-r)(1+r)/4\). In \(0<u<K\) the root is \(2K/3\). Substitution gives \(2\operatorname{cn}u\operatorname{dn}u=1-m\operatorname{sn}^4u\), hence \(\operatorname{sn}(2u)=\operatorname{sn}u\) by the [addition formula, DLMF 22.8.1](https://dlmf.nist.gov/22.8#E1). Reflection gives the listed points. They exhaust the poles since \(1+X^2\) has double poles at \(iK'\) modulo \(2K,2iK'\) in \(u\), and equal counts of zeros and poles with multiplicity.

Integrating \(D e^{in\theta}\) around the strip rectangle gives, for \(n\ne0\),
\[
 (1+e^{-2n\tau})(-in)(u_1)_n
   =-2i e^{-n\tau}\sum_{\gamma}\sin(n\gamma),
\]
with \(\gamma\) the positive pole real parts listed above. A third turn of angle rotates the hexagon clockwise by \(2\pi/3\), the triangle counterclockwise by \(2\pi/3\), by symmetry and orientation on a simple orbit. Thus \(u_2,u_3\) are the corresponding shifts by \(2\pi/3\) of \(u_1\). Projecting \(Z=(2/3)\sum e_j u_j\) selects the stated orders and doubles those coefficients, giving the formulas. In the hexagon even orders vanish by the sine sum.

Finally \(e^{iu_j}\) is obtained by the corresponding shift of \((1+iX)/(1-iX)\). At \(i\tau+2\pi/3\) only the first summand of \(H+iQ\) has a pole. Thus \(Q\) has nearest upper poles at height \(\tau\). Comparing with the \(\operatorname{cn}\) and \(\operatorname{dn}\) descriptions of \(Q\) in 17 proves the stated formulas using \(m_d\). This argument avoids assuming a modular transformation.


## Costs of the higher orders

Put \(f=\overline Z\). For each cell and order use the unnormalized action integral
\[
 c_n=\int (R|\partial_H f_n|^2+T n^2|f_n|^2)\,|dH|/\Omega ,
\]
where \(R,T\) are exactly the diagonal frame of [17-deltoid](17-deltoid.md). The bounds I obtain are
\[
 \sum_{\text{hex},\ n\ge5\ \text{or}\ n\le-7} c_n<.194,\qquad
 \sum_{\text{one triangle},\ n\ge4}c_n<.008,\qquad
 \sum_{\text{one triangle},\ n\le-2}c_n<.135.
\]
On either triangle, if \(\Omega\ge.56\) then \(\tau>1.14\) and \(\sum_{|n|\ge2}|n||f_n|^2<.064\).

Use \(m=m_d,\ K=K_d,\ g=\pi/(2K)\), and \(s=6,3\) respectively. Write \(\alpha,B,d,\delta=1-d\) as in 17. Put \(J=|\partial_H\log(m/(1-m))|\), so
\[
 rJ=
 \begin{cases}
 3/(3-r)-1/(1+r)+3/(3+r)+1/(r-1),&r>1,\\
 3/r-3/(3+r)+1/(1-r),&r<1.
 \end{cases}
\]
Then \(|\partial_H\tau|=g^2 J/s\) by the [complete integral derivative](https://dlmf.nist.gov/19.4#E1) and [Legendre relation](https://dlmf.nist.gov/19.7#E1), with modulus \(\sqrt m\). Thus
\[
 R|\partial_H\tau|^2=
 \frac{B\delta(g^2/s)^2}{\delta/J^2+(B(E/K-d)/(2\alpha))^2}.
\]
Near the hexagon center one may use \(R\le B\) directly.

Use [20-hex-cost.cpp](../experiments/20-hex-cost.cpp) with the adjacent [20-grid.h](../experiments/20-grid.h) and the dyadic arithmetic of [20-grid](20-grid.md).

    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
      work/1970-6/experiments/20-hex-cost.cpp -o /tmp/hexcost
    /tmp/hexcost

The program integrates by interval boxes in \(r\), with mass \(r\,dr/\Omega\). The two means with second arguments \(\sqrt{1-m}\) and \(\sqrt m\) give \(g\) and the complementary ratio for \(\tau\). For the first mean use its logarithmic derivative \(p\) in its second argument as in [16-wedge](16-wedge.md). Indeed \(E/K=1-m+mp\) by differentiating the complete integral. Put \(q=e^{-2\tau}\) by evaluating the exponential on a quarter argument then squaring twice. For every allowed order put \(y=q^{|n|}\). The density relative to action is
\[
 \frac{4c y}{(1+y)^2}
 \left[T+R|\partial_H\tau|^2\left(\frac{1-y}{1+y}\right)^2\right],
 \qquad c=12,\ 3
\]
respectively. For each progression of spacing \(s\), after direct evaluation of the initial terms the remaining series starting at \(y\) is bounded by \(4cy(T+R|\partial_H\tau|^2)/(1-q^s)\). The action integrals on the tested intervals are less than .192 for the combined hexagonal sum and .0075 and .1347 for the triangle sums. A checked run on Apple Clang 16 gave the floors of the positive and negative upper bounds times \(10^6\) as 157317 and 34568 for the hexagon, 7343 and 134585 for one triangle.

On excluded pieces bound the full summed density by two, the squared physical gradient of \(f\), by the pointwise frame and Parseval. When \(x=|r-1|<2^{-22}\), the formulas give \(1-m\ge x^2,\ \alpha>.8\). Then \(1/\Omega=sK/(\pi\alpha)\le 3(\pi/2-\log x)\) by integrating the derivative bound in [16-wedge](16-wedge.md). Hence each edge omission costs at most \(12\int_0^{2^{-22}}(\pi/2-\log x)\,dx<.000052\). When \(3-r<2^{-12}\) the hexagon has \(\Omega>1\), and when \(r<1/256\) the triangle has \(\Omega>.5\), directly by \(g\ge\sqrt{1-m}\) and \(\Omega=2\alpha g/s\). These two center omissions respectively cost at most \(6/4096\) and \(2/256^2\). This proves the stated bounds.

Finally the code verifies \(\tau>1.14\) in every triangle box that may meet \(\Omega\ge.56\), including the initial one by its speed estimate. As \(r\) decreases on the triangle, \(m\) decreases and \(\tau\) increases, so the same holds at smaller radii. In the omitted edge range \(\Omega<.56\) by \(1-m\le 10x,\ K\ge(\pi/4)\log(1/\sqrt{1-m})\) and \(\alpha<1\) there. The trace bound follows by including index 2 in absolute value and then every absolute index from 4 on, giving \(6q^2+3q^4/(1-q)\) with \(q=e^{-2.28}\).


The same check includes \(\Omega\ge .49\), with \(\tau>.945\) and trace sum below .134. For this extension retain the exact denominator of the first term and use \(6q^2/(1+q^2)^2+3q^4/(1-q)\) with \(q=e^{-1.89}\). The same omitted-edge estimate gives \(\Omega<.49\).
