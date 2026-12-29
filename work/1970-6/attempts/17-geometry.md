# [1970-6](../../../catalog/1970/1970-6.json) · Polynomial disk metric

29 December 2026. **Candidate auxiliary certificate.** Use the principal hexagon, phase, orientation and coordinates of [17-cap](17-cap.md). Set \(u=\sqrt{y}\), \(Z\) equal to complex position from the center, \(s=\sin(\phi/3)\), \(d=\cos(\phi/3)\). For \(0<u\le1.5,\ 0\le s\le.188\) the physical Dirichlet integral divided by \(2\pi\) uses measure \(du\,d\theta/(2\pi u)\), derivatives \((u\partial_u,\partial_\theta)\), and matrix
\[
 G=\frac\Omega2\begin{pmatrix}|Z_\theta/u|^2&-\Re(\bar Z_\theta Z_u/u)\\
 -\Re(\bar Z_\theta Z_u/u)&|Z_u|^2\end{pmatrix},\qquad\det G=1
\]
since the physical area Jacobian is \(2u/\Omega\). I obtain
\[
 \operatorname{tr}G\le 2.304,\qquad G\ge.58I,\qquad
 \|G-\widehat G\|_{\rm op}\le.0015 .                                      \tag{1}
\]
The middle bound follows from the first and determinant. Define \(\widehat G\) by adding the following to \(I\). Use Fourier coefficients in \(e^{-3ij\theta}\) for \(0\le j\le4\) and conjugate symmetry. With \(r=u/1.5,\ v=s/.188\), take the triple of coefficients for positions \(11,12/i,22\) from
\[
 r^{j+2\mathbf1_{j=0}}v^{j\bmod2}
 \sum_{i=0}^6\sum_{\ell=0}^2 c_{ji\ell}r^{2i}v^{2\ell}
\]
with triples in [17-fit.h](../experiments/17-fit.h) divided by \(10^8\). The fitting process has no role in verifying the estimate.

## Geometric derivation

By [20-signed](20-signed.md), only \(n=1\bmod3\) occur in position, with
\[
 Z_n=2\sqrt3\,\operatorname{sgn}(n)\,
 \frac{a^m-(-b)^m}{m(1-(-ab)^m)},\qquad m=|n|.
\]
Here \(a,b>0\) with **the second parameter negated** from that note, since \(H^3<27(H+\cos\phi)/4\) (the difference increases to zero on the top branch, and is negative at the other endpoint). The parameters are continuous by the oval construction. Reflection gives
\(Z(0)=4\arcsin(u w_+),\ Z(\pi)=-4\arcsin(u w_-)\).
Restricting \(H\) to the horizontal axis gives
\[
 4w_\pm^2[d(3-2u^2w_\pm^2)\pm2suw_\pm c_\pm]=1,\qquad
 c_\pm=(1-u^2w_\pm^2)^{1/2}.
\]
On \([.25,.35]\) the left side brackets 1 and increases strictly, as the signed derivative of \(u\) with respect to physical displacement in the respective direction is
\(D_\pm=w_\pm(3-4u^2w_\pm^2)(dc_\pm\pm suw_\pm)>0\). Continuation from the center selects these roots. Already at \(.349\) the left side exceeds one, since \(4(.349)^2(.982(3-2(.525)^2)-2(.188)(.525))>1\), so the starting enclosure need only contain \([.25,.349]\).

Set \(A=a/u,\ B=b/u,\ P=A+B,\ Q=A-B\). Equating the odd and even sums of the position series to the half difference and half sum of horizontal extrema gives
\[
 \begin{split}
 S&=\frac{\arcsin(u w_+)+\arcsin(u w_-)}{\sqrt3 u}
   =\frac{P}{1+ab}+U,\\
 T&=\frac{\arcsin(u w_-)-\arcsin(u w_+)}{\sqrt3 u^2}
   =\frac{PQ}{2(1-a^2b^2)}-V .
 \end{split}
\]
Here \(U,V\) sum \(Z_n/(2\sqrt3 u)\) over odd \(m>1\) and \(Z_n/(2\sqrt3 u^2)\) over even \(m>2\), respectively. By \(Z_1=O(u)\) both \(A,B\) stay bounded at the center. The equations give limits \(P=1/(3\sqrt d),\ Q=s/(3\sqrt3 d^{3/2})\), using
\[
 \frac{w_--w_+}u=\frac{2s(w_+^3c_++w_-^3c_-)}
 {d(w_++w_-)(3-2u^2(w_+^2+w_-^2))}.
\]
The checker verifies that the map
\[
 P'=(S-U)(1+ab),\qquad Q'=2(T+V)(1-a^2b^2)/P'
\]
sends \(.31\le P\le.47,\ |Q|\le.11\) strictly inside itself. Thus the actual pair stays inside by continuity. Iterations enclose that pair with no convergence assumption.

Differentiate position with respect to \(a,b\), obtaining the rows
\[
 C_n=\frac{2\sqrt3\operatorname{sgn}n}{(1-(-ab)^m)^2}
 (a^{m-1}(1-b^{2m}),(-1)^{m+1}b^{m-1}(1-a^{2m})).
\]
Let \(J_o=\sum_{m\ {\rm odd}} C_n,\ J_e=\sum_{m\ {\rm even}} C_n/u\). The checker verifies positive determinant of these rows, so the parameters are differentiable by local inversion. Solve
\[
 \binom{J_o}{J_e}\binom{a'}{b'}=
 \frac1{2D_+D_-}\binom{D_-+D_+}{(D_--D_+)/u}.
\]
Set \(X_n=n Z_n/u,\ W_n=C_n(a',b')^t\). Averaging the clockwise Jacobian gives \(\Omega/2=1/\sum X_nW_n\). The true metric coefficient triple at \(j\) is
\[
 \frac\Omega2\sum_n
 \left(X_nX_l,\ \frac{W_n X_l-X_n W_l}2,\ W_n W_l\right),
 \qquad l=n+3j.
\]

## Verification

[17-geometry.cpp](../experiments/17-geometry.cpp) uses adaptive rectangles in \(s,u\). The functions in [17-affine.h](../experiments/17-affine.h) store constant and two shared linear coefficients plus independent absolute error, at scale \(2^{44}\). Products put all quadratic and unshared errors into the independent radius. Division with positive divisor chooses the affine quotient by matching constant and linear terms, then bounds its residual divided by the lower endpoint. The five-unit allowance times the divisor center covers the constant and two linear truncations.
 Square root uses the same residual argument for squaring, dividing by a lower bound for the sum of true root and approximation. The square root of the center is floored with exact integer correction, and eleven units times that root suffice for the three coefficient errors. Signed 128-bit temporaries and the component cap \(2^{59}\) are used throughout, with checked subdivision and a sanitizer replay.

* Enclose \(w_\pm\) by isolating the factor \(4w_\pm^2\) and iterating 17 times. Use the arcsine series through degree 47 and its two-point divided difference with \(|u w_\pm|\le.525\). For the latter the tail is at most \(.525^{48}/(1-.525^2)\) since division by \(2k+1\) cancels the number of divided powers. Sixteen rounding units also cover both tails for the sum normalized by \(u\).
* Perform 16 map steps. Keep \(m\le20\), using \(a,b\le.436,\ A,B\le.291\). The omitted tails fit \(200000\) units each by summing \(2(.291)\cdot.436^{m-1}/(m(1-.436^{2m}))\) for odd and the same with \(.291^2\cdot.436^{m-2}\) for even.
* The narrowed bounds \(a,b\le.370,\ A,B\le.247\) suffice for the derivative and metric steps with \(m\le31\). Each derivative row sum has tail below \(18000\) units by summing \(4\cdot.37^{m-1}\), or \(4\cdot.247\cdot.37^{m-2}\) after division by \(u\). The check \(|a'|,|b'|\le1\) then gives tails below \(10^{-10}\) for each of \(X,W\) in sequence \(\ell^1\).
  The truncated norms are checked below 10. Thus \(180000\) units cover the omitted Jacobian terms. Since \(\Omega/2<1\), \(10^{-7}\) suffices for all resulting convolution tails together.
* Sum absolute trace coefficients and, separately, the largest absolute row sum of each difference coefficient. Include both signs of nonzero shifts. The bounds checked are \(2.303\) and \(.001499\), leaving the stated tail allowance.

A C++20 run with undefined behavior sanitizer passed 10874 rectangles.
