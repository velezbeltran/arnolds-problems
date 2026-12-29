# [1970-6](../../../catalog/1970/1970-6.json) · Phase interval through .564

29 December 2026. **Candidate extension** to [20-wide](20-wide.md), using its notation and that of [20-band](20-band.md) and [20-band-kernel](20-band-kernel.md). Here
\[
 .564\le\phi\le .5655,\qquad \omega=.015 .
\]
I retain the three-row test, with a more accurate position estimate, a lower-cost correction near the vertices and a shifted dual square. The separate arithmetic data and replay instructions are at the end.

## Matching the rounded turns

Write \(L=T_0/\epsilon,\ M=4L\) for the half-lengths of 20-band-kernel. We have
\[
 .731<\kappa<.733,\quad \epsilon<.02056,\quad 25.52<L<25.56,
 \quad q_0=C e^{-L}<1.65\cdot10^{-11},\quad q_*=C e^{-M}<10^{-44}.
\]
The sections near the midpoints of all successive edges are at exactly equal time intervals by reflection and rotation as in [20-high](20-high.md). For any required resonance of order \(n\) with \(m\) turns, write \(J=\pi n/(m\epsilon)\), \(Q=C e^{-J}\). On a half-passage use dimensionless time \(0\le x\le J\) measured from the section. Let \(q^2=|H+l|/(d^2 l)\) on the orbit. Then
\[
 |\log(q/Q)|\le 10^5 Q^2(1+|\log Q|).
\]
Indeed in the logarithmic period series of 20-band, for \(Q/2<q<2Q\) we have \(|z|\le15|H+l|\), and the tail starting at index 1 is bounded by \(2|z|(\log(27/|z|)+4)\) inside the sum. Substituting \(v=l\) in the leading term changes its logarithm by at most \(4|H+l|\), its prefactor relatively by at most \(2|H+l|\). Thus half the period times \(\kappa/m\) differs from \(\log(C/q)\) by at most the stated error. This brackets the desired period by monotonicity.

At the vertex use the unit edge directions \(\mathbf a,\mathbf b\), signs \(s,s'\) of their rays, and coordinates \(\mathbf a u+\mathbf b y\). I claim the following approximation uniformly over the whole half-passage, with absolute error at most \(300 Q^2\),
\[
       \mathbf a r_s(x)+\mathbf b r_{s'}(2J-x).                      \tag{1}
\]
For the proof use the smooth signed factor \(f\) of \(q^2=uy f(u,y)\). Each first derivative has modulus at most \(3/(2d^2l)<2.5\), by the mixed derivative average. On the axis \(u=r_s(x)\), writing \(h=C e^{-x}\),
\[
 f(u,0)=-r_s'(x)/r_s(x)\in[.5,1.2],\quad
 .56h\le r_s(x)\le1.41h,\quad |r_s(x)-h|\le3h^2.
\]
These follow from the arctangent bounds in 20-band-kernel and \(r_s'=-h/(1-2sk e^{-x}+e^{-2x})\), integrating the latter from infinity for the upper radius bound. The section is \(u+y\mathbf a\cdot\mathbf b=r_s(0)>1.15\). Down to \(u=Q/2\) the graph has \(0\le y\le2.1 q^2/u\), by the derivative bound and continuation from the axis. These estimates use at most \(2q^2\) extension beyond the section's critical coordinate, where the same lower bound .5 may be relaxed to .4999.

The actual time density against \(-du/u\) is \(1/(f+y f_y)\), differing from the critical one by at most \(45q^2/u\). Section adjustment costs at most \(5q^2\). Thus time error up to \(u\) is at most \((45+5u)q^2/u\). Since the critical logarithmic speed is bounded by 1.21, this gives \(|u-r_s(x)|\le80q^2\), and covers \(x=J\) before the graph cut. At the section one may continue the critical formula slightly past \(x=0\) in this calculation. Now \(u\ge .999Q,\ y\le2.11Q\). In \(y=q^2/(u f)\), replacing \(f\) by 1 costs at most \(17 q^2\) by \(|f-1|\le2.5(u+y)\). Replacing \(u\) by \(h\) then costs at most \(90q^2\), using \(u\ge .55h\), and changing \(q^2\) to \(Q^2\) costs at most \(q^2\) after division by \(h\). Finally \(|r_{s'}(2J-x)-Q^2/h|\le3 Q^2\). This proves (1).


## Logarithmic comparisons

Apply (1) with \(Q=q_0\) to row \(A\). Here are error bounds per Green entry among \(A,A_T,B\), with the factor \(B_0\) included. Only the changes involving \(A\) are needed. In this section \(h=C e^{-x}\) is a length scale.

* Moving from the actual to the mapped curve (1) costs less than .0011. For a moving point of scale \(h\), the other variable on a half-ray at this vertex has parameter length at most \(40t\) in any ball of radius \(th,\ t\le .1\), about either position. Indeed the radius from the vertex on actual, mapped and straight pieces lies between \(.53h\) and \(1.8h\), by the critical bounds above, using \(|\mathbf a\cdot\mathbf b|=.5\) and \(r_s/h\to1\) at small scales (split at \(h=.001\)). Thus the other scale there is at least \(.23h\). Projection perpendicular to the transverse axis has absolute derivative at least \(.26\) times the other scale, by \(r'_s\) or \(u(f+y f_y)\) (use the bound for \(r'_s\) and \(|u-r_s|\le80q^2\) in the latter). Use \(\delta=300Q^2\). The absolute change of log distance is bounded by \(\log(1+\delta/r)\) for the smaller distance \(r\). Integration against the other variable of length at most 103 gives
\[
 \frac{\delta}{h}\left[1030+80(1+\log(1+.1h/\delta))\right]
       \le 5000\delta/h.
\]
Here \(1030\) bounds the part truncated at radius \(.1h\), and integrating the ball estimate handles the singular remainder. Integrating in \(x\) gives at most \(5000\cdot300 Q\). The factor \(2\cdot12\cdot4 B_0a^2<38\) includes both motions. For distinct vertices distances below .1 occur only near the shared edge midpoint by the separation estimates of 20-band-kernel, and then both scales exceed .3. The same argument there costs at most \(10^5\delta\) per moving point, including the smooth parts. All smooth changes elsewhere cost at most \(10\delta\) pointwise.


* In the difference between mapped and straight interactions use the linear homogeneous log alone as in 20-wide. This costs less than .0005. To see it, start with the two linear rays at the same vertex and the signed coordinate map \(\Phi\) of that note. On radius .025 it has second derivative bounded by 10 by differentiating the arctangent in the signed argument \(h\) (the axis derivative is \(1/(1-2sk h/C+(h/C)^2)\), and each coordinate projection has norm \(1/d\)). Hence
\[
 |\Psi(u,v)|\le20(|u|+|v|),\quad
 |\nabla_u\Psi|\le50(|u|+|v|)/|u-v|,
 \qquad \Psi=\log\frac{|\Phi u-\Phi v|}{|u-v|}.
\]
The gradient bound follows by comparing the two log gradients using \(\|D\Phi-I\|\le10|u|\) and the reciprocal distance bound from the segment between \(u,v\).

Move the first linear point \(u\) of scale \(h<.001\) by \(D=Q^2/h\) in its other direction. If the second point \(v\) has scale below .01 the whole comparison is local. At distance \(r=|u-v|\ge .25h,\ r\ge2D\), the gradient bound gives a change below \(2000D\). At \(r\ge .25h,\ r<2D\) the value bound suffices since \(h\le8D\). For \(r<.25h\) use \(\min(200h,500hD/r)\), by the same two bounds splitting at \(2D\). The second variable has length in \(r<th\) at most \(10t\) for \(t\le.25\), by projection perpendicular to its transverse direction, since its scale is at least \(.375h\). Integrating these estimates gives at most \(2.5\cdot10^5 D+10^4 D\log(h/D)\) against the second variable. For second scales at least .01 use the direct bound \(2000D\) from distance to the vertex on both linear and physical rays. The estimates allow the second variable already rounded. Use \(\int D\,dx<Q,\ \int D\log(h/D)\,dx<2Q\), with the same factor 38. Moving scales \(\ge.001\) give negligible changes by the preceding ball argument with displacement \(2\cdot10^3 Q^2\), for linear rays as well. Finally the smooth parts and the different-vertex interactions on moving scales below .001 cost at most \(20D\) per pair pointwise by distance, contributing less than .00001.


* The bounds \(10^3 e^{-x},10^4 e^{-\max(x,y)}\) on the single and double regular integrands of 20-band-kernel hold already for \(x\) or \(\max(x,y)\ge20\), respectively, by the same difference quotients. Thus extending from \(L\) costs less than .0004 per entry. The double bound is \(144 B_0 a^2\cdot2\cdot10^4(L+1)e^{-L}\), the singles use \(2\cdot36 B_0 a\cdot10^3 e^{-L}/3\), and the separate same-edge contact tail contributes less than \(10^{-7}\) by integrating the exponentials.

On a physical Fourier wave of span \(j\le256\) use \(A_T\) in place of \(A\) with error at most \(40j Q\). Indeed the integral of transverse displacement in (1) is below \(2Q\) per half and the straight continuation beyond \(L\) costs at most \(2Q\) in integrated distance from the vertex. Vertex values cancel exactly in the continuation. The weight per half is \(a\) and the spatial frequency has norm at most \(j\).

## Arithmetic of the first three rows

In \(AA\) the omitted endpoints cost less than \(10^{-6}\), by \(e^{-L}<9\cdot10^{-12}\) and the homogeneous series of 20-band-kernel. The \(A,A_T\) one-sided turn costs at most \(12B_0a^2\cdot60\epsilon^2<.117\) plus less than .01 for extending the rays. For the latter multiply
\[
 10(L/2)e^{-L/2}+100\int_{L/2}^\infty(1+s)e^{-2s}ds
\]
by \(4\cdot12B_0a^2\) to allow both signs and sides. The increase in the leading term for \(A_T,A_T\) is in \((1690,1750)\), with the same endpoint and denominator allowance 100.


In \(BB\) use the even-mode contribution
\[
 12B_0 b^2 \frac{4}{\epsilon}\frac{\pi^2}{24}(T+d/6)
\]
up to .0006. In fact \(\sum_{m>0\ {\rm even}} c'_m/m^2=-\pi^2/72\). The endpoints and denominator replacement cost at most
\(12B_0 b^2(1.203+4\epsilon(T+d/2)\pi^4/1440)\)
using the even sums of \(m^{-3},m^{-4}\). With the preceding geometry, subtraction to give \(D'=A_T-A\) therefore yields \(|M_{13}|<.15,\ |M_{23}|<.01,\ 1350<M_{33}<2300\), including the small finite-wave corrections detailed below.

Use the regular quadrature of 20-band-kernel with phase disk of radius .01 centered at .56475. All analytic bounds persist since \(|k|<.55\), \(|\epsilon|<.021,\ |\partial_\phi\epsilon|<.014\), and the continuing cosine still has modulus below 1.01. Interpolate at eleven equally spaced points of the target interval. As in 20-wide the interpolation error is at most
\(1.2\cdot10^7(.075)^{11}/(.925)^{12}<.000014\)
and the absolute sum of the weights is below 40 by the script. Charge \(40(4\cdot10^{-5}+10^{-5})\) for quadrature and truncation at 30. Thus .005 per computed entry covers all these and the geometric errors with over .0009 left.


The recurrence for the finite waves in 20-band now uses \(\rho<.0324\), remainder \(<10^{-7}\) after \(1+\rho^2/6\) for \(\sinh\rho/\rho\), and cut error \(<10^{-33}\) through span 256 by \(10^4e^{-M}\) and the same product bound. In powers of the phase \(2j\phi\) the midpoint enlargement is \(.00006 j\) in each real coordinate, doubled on the wider bands, for \(j>0\) and likewise by conjugation. Retain the row bound 100 by the same harmonic sum. The finite-wave errors cost below \(10^{-5}\) per entry including the first shell and forcing after division, using the bound \(40j q_0\),
\[
 \sum_{\Lambda>1} \frac{j}{\Lambda(\Lambda-1)}
 \le 16 \sum_{j\ge2}j^{-2}<16
\]
by shell counting, and the signed axis coefficients of \(z\). For the latter, use \(j/(\Lambda-1)\le1\) and the harmonic sum on each axis.

The program verifies \(390<P_1<420,\ 180<Q_1<210,\ |H|<3,\ |(r-E_0l_0)_j|<6\), with notation from 20-band. The separate solution of these two equations has norm below .7, the block inverse norm is below \(1/176\) and the Schur denominator exceeds 1349. Thus \(|\lambda_3|<10^{-4}\) by third forcing below \(10^{-5}\). The enlargement \(10^{-6}\) per component more than covers ignoring this equation and the forcing errors, since the entry errors fit inside .005. The tested bounds are
\[
 |\lambda_1|<.605,\quad |\lambda_2|<.231,\quad
 |\lambda_2| b+10^{-4}a<.032\omega.
\]


The high gradient energy \(D(U_{>N})\) equals
\[
 \lambda^t M\lambda+2\lambda^t\mathcal T S_N z+
 \langle z,S_Nz\rangle-D(U_{\le N})+\|U_{\le N}\|_2^2
\]
by the multipliers of \(S_N\). The script's **Du** replaces \(M\lambda\) by the forcing, omits the third components and tests the result below 140. Thus use \(D(U_{>N})<150\). To bound the errors in the finite coefficients of \(U\), divide \((.605+.0001)40j q_0\) by \(\Lambda-1\), giving \(<2\cdot10^{-9}\) per coefficient, hence errors below \(10^{-6}\) in norm and .0003 in gradient norm. In particular the error in **Du** is below .01. Using the tail estimates of 20-band the program verifies
\[
 D(U_{\le N})<46,\quad \|U\|_2<1.83,\quad \|U\|_4<10.01.
\]
The same expansion in that note gives
\[
 Q(U)-2\Re\langle iZ,U\rangle+
 \langle p,J_0p\rangle/\omega-\|Z\|^2 \le {\rm lead}+.0061 .
\]
The .001 included in **lead** covers the omitted third-equation terms and finite-wave errors (terms involving \(\lambda_3\) after using the forcing have coefficients bounded by 1). The last .0061 bounds \(2\sqrt{150}\sqrt{8(1+A_p^2)/(9N^3)}\).


## Remaining constraints

Follow the turn correction of 20-wide. The straight charges in \(h_0\) have the same logarithmic density bound \(.24\omega^2\) against \(dr/r\), using them up to \(e^{70}q_*\). On radius \(e^{62}q_*\) the gradient of everything else is below \(e^{-45}/q_*\) by the estimates in 20-band, since \(q_0>e^{-26}\), the omitted sources are at least \(e^{70}q_*/2\) away and the finite polynomials have gradient below \(10^{15}\). Bound (3) there holds unchanged using fewer than 3000 weighted pieces, as do \(|H|\le2\omega^2\) through radius \((1+5q_*)q_*\) and \(|\nabla H|\le2\omega^2/q_*\) through \(q_*/2\) for the difference \(H\) from the vertex value.

For the inner cutoff put \(s=\log(q_*/r)\) and multiply \(H\) by a function equal to 1 through 31, linear to 0 at 32, and zero thereafter. Add on \(2\le s\le30\) the function
\[
                       (1-|s-16|/14)W(\theta).
\]
As in 20-band choose \(W\) at the four ray angles to annul the remaining integral toward the vertex on each omitted half-ray with its own phase weight. The initial integral costs less than \(2.42\omega^2/\kappa\) by the value bound over log-length .70 and the derivative bound thereafter, with time density within \(10^{-10}\) of its limiting value. The triangle integrates in modulus to at least \(13/\kappa\) because the phase varies from its midpoint by at most .29. Thus \(|W|\le .20\omega^2,\ |W'|\le .40\omega^2\) by linear angular interpolation.


This change costs less than \(2\omega^4\) in squared gradient. In fact the triangle costs at most
\((6\pi/V)(.2^2/7+.4^2\cdot28/3)\omega^4\)
with torus area \(V\), and the deep taper and deletion have gradient norm at most \(10 e^{-31}\omega^2\). The function remains in the character, with (3) of 20-band valid at doubled constant. All three charges are preserved. The modified difference vanishes inside \(e^{-32}q_*\).

For the first remaining turns at \(Q=q_*\), compare with the straight halves at equal section time. Put \(s=J-x\). Through \(0\le s\le60\) use the linear rounded and straight pair (4) of 20-band. The radii are at least \(.9q_*\) so the cutoff does not intervene. Errors in units of \(q_* e^s\) are below \(10^4 q_* e^s<10^{-13}\) by (1) and the critical radius formula. Their effect on \(h_0\) integrated over the half-turn is below \(.001\omega^2\). Indeed integrate the local logarithms on each of four source rays using the same ball argument as above with parameter length 71 and ball bound \(10t\) for radius \(t q_* e^s,\ t\le.1\). This gives less than \(10^{-8}\) change per source ray before multiplying by density, with the remaining gradient term smaller. For \(s>60\) compare directly to the critical half at equal time. Relative displacement (in units of radius capped at .01) is at most \(2\cdot10^5 e^{-2s}\) by (1) and the axis bounds. Integration of (3) of 20-band gives less than \(.001\omega^2\) as well.

Thus the four-ray estimate 13 of 20-wide gives the bound **\(9\omega^2\) per whole turn** using \(2\cdot .24\cdot13/.731<8.54\).


Later orders have \(Q/q_*\le e^{-76.5}\) and successive ratios at most \(e^{-76.5}\). Use the telescoping vertex constants and the zero omitted-ray integrals of 20-band. For \(h=C e^{-x}\ge q_*/4\) the preceding displacement estimate and (3) there bound the error per half by
\[
 \frac{2\cdot10^{12}\cdot450}{\kappa}\int Q/h\,dx
 \le 6\cdot10^{15}Q/q_* .
\]
Below \(q_*/4\) both points and the joining segment stay inside radius \(q_*/2\), where the modified gradient is at most \(10\omega^2/r\). They are both in the constant region for \(h<e^{-32}q_*/4\). Hence the further error is at most \(10^9\omega^2 e^{64}(Q/q_*)^2\) by integrating the square of \(Q/h\). These bounds form negligible geometric tails.

Use the same disjoint bumps as 20-wide. Chart derivative errors here are below \(10^{-40}\). The first twelve still avoid the inner change entirely (radius \(\ge .54q_*\)) and later ones lie in the constant regions. Their total squared gradient cost before the negligible tail is at most
\[
       12\cdot .16 (9\kappa/.99)^2\omega^4<86\omega^4 .
\]
Consequently \(D(\Delta h)\le90\omega^4\), and \(\|\Delta h\|_2<10^{-42},\ \|\Delta h\|_4<10^{-20}\) by the same supremum bound \(100\omega^2\) and support estimate. The cross term is again negligible by the distributional identity of 20-band. Thus \(h=p-\omega Y\) is admissible, \(D(h)<3\) by orthogonality of \(p,U\), and \(\|Y-U\|_2+\|Y-U\|_4<10^{-17}\).


## Tail of the potential

Use the period bounds (6) of 20-band with 2.87 in place of 2.86 as in 20-wide. In the notation of 20-brackets write \(P=P_{\rm orb}\) and \(x=|H+l|\). On \(P\ge417\), first \(x<10^{-16}\) by (6). Then \(x\le2.5e^{-P/8.25}\) by the logarithmic series above, since \(m/\kappa<8.22\) and \(4l^3<2.42\). The same derivative bounds \(3/x\le|P'|\le9/x\) hold by summing the differentiated tail. Thus
\[
 m(P)=P/(V|P'|)\le.02P e^{-P/8.25}
\]
in each cell, with the same density ratio bound 6 at distance one as in 20-wide.

Here the minimum squared speed exceeds \(.5x\). Order the cosine moduli as in 20-band. If the second exceeds .001 use the transverse derivative bound there. Otherwise the two vanishing phases place us within .003 of each axis in oblique coordinates \(u,y\) of the corresponding vertex. There \(f>.985\) and \(f+uf_u,f+y f_y>.977\). The squared speed is \(\kappa^2\) times the squared length of the combination of unit axis directions with coefficients \(u(f+yf_y),-y(f+u f_u)\). Thus it is at least \(.977^2\kappa^2 u y\) by their angle, which suffices since \(f<1.015,\ l>.844\).


Thus on the unit collars in 20-brackets we can use
\[
 A\le3x,\qquad B\le36(1+\omega^2(P+1)^2/(4\pi^2))\le80(P/410)^2 .
\]
Also \(\|h\|_8^2\le11D(h)\le33\) by Hausdorff–Young and Hölder, since
\(\sum_{\Lambda>0}\Lambda^{-4/3}\le6(4/3)^{4/3}(1+3/2)\)
by span counting. For the periods \(P\ge2\pi/\omega\), the absolute potential on the collars costs less than .0002 in units of \(\omega^2\). Indeed, by the same zero-trace argument as 20-wide the bound is
\[
 \frac{36}{\omega^2}\sup_{P\ge417}(P+1)x\,D(h)
 +\frac{12\cdot80\cdot33}{410^2\omega^2}
     \|(1+P)^3\mathbf1_{P\ge417}\|_{4/3}.
\]
The norm is bounded by \((.66\cdot417^5 e^{-417/8.25})^{3/4}\), using the exponential density, with the factor 11 from integration after bounding \(P/417\) by \(e^{(P-417)/417}\). Also \(\|(1+P)\mathbf1_{P\ge417}\|_2<8\cdot10^{-8}\) by the analogous bound with power three. Off the collars the absolute multiplier is at most \(1+P\). Here use \(L^8\) again with
\(\|(1+P)\mathbf1\|_{4/3}\le \|(1+P)^3\mathbf1\|_{4/3}/417^2\)
on the same set.


## Shifted dual square

Use any trigonometric polynomial \(f\) in the same character with absolute coefficient sum at most 1000. In the dual square of 20-wide on \(P<2\pi/\omega\), use \(g=iZ-i\omega f\) in place of \(iZ\). Then \(\|g\|_4\le19\), and \(\|h\|_4\le5\) by 20-brackets. The ordinary terms to restore on the omitted periods cost at most
\[
 8\cdot10^{-8}
 \left(\frac{25}{417\omega^2}+\frac{25}{2\pi\omega}
 +\frac{190}{2\pi}+19^2(1/417+\omega/(2\pi))\right)
\]
in normalized units by the preceding \(L^2\) estimate and \(|J_0|\le P/(2\pi)\) orbitwise. Thus allow .001 altogether including the absolute potential, the negligible \(Y-U\) and associated cross terms.

Write \(V_1=Y+iZ,\ W=V_1-(L_{\rm flow}+i\omega)f\), where \(L_{\rm flow}\) denotes transport. Since \(J_0p=iZ\), the ordinary square contributes the extra \(\|g-iZ\|_2^2\). Collecting the skew terms gives
\[
 \frac{F(h)}{\omega^2}
 \le {\rm lead}+.0061+90\omega^2+.001+
 \omega\left(\langle V_1-i\omega f,J_0(V_1-i\omega f)\rangle+
                  \omega\|f\|_2^2\right).
\]


Since \(J_0 L_{\rm flow} f=i f\), the parenthesis is bounded by
\[
 \Re\langle2V_1-(L_{\rm flow}+i\omega)f,i f\rangle+
          12\|W\|_2^2+.004\|W\|_4^2.
\]
In fact the last two terms majorize \(\langle W,J_0 W\rangle\) by
\[
 \|(R_--12)_+\|_2^2
 \le (6\cdot2.87/7.25)e^{-15}(.8)^2(24+6\cdot.8)<.004^2,
\]
using (6) of 20-band as modified above and area density \(\mathscr R/B_0\) per cell.

The script chooses \(f\) on span 44, using the same rotation and spatial shift rules as 20-wide, with the additional diagonal \(i\omega\) and midpoint phase enlargement \(.00002|\sum m_j|\) doubled on wider bands. The trial is a rational polynomial regardless of optimization accuracy. Verify the pairing through span 45, and the residual norms by the same method as there with \(D(U_{>256})\le150\). Add the squared tail bound to the squared low norm in \(L^2\) by orthogonality. Allow .005 on the computed skew cost, using absolute coefficient sum below 1000 on the trial and the finite coefficient error \(2\cdot10^{-9}\), hence total absolute coefficient error below .0004 and \(L^2\) error below \(10^{-6}\). The script checks bounds 1 and 9 on the two computed residual norms. It checks \({\rm lead}+\omega\,{\rm cost}<-.032\) throughout. Consequently
\[
 F(h)/\omega^2<-.032+.0061+90\omega^2+.001+.005\omega<0 .
\]
This gives a negative test under the same density and index results as 20-wide. It makes no assertion of sharpness for the phase interval.


## Reproduction

Use [20-beyond.py](../experiments/20-beyond.py) with the unchanged [20-band-green.cpp](../experiments/20-band-green.cpp), from the repository root with assertions enabled, using available temporary paths.

    check=work/1970-6/experiments/20-beyond.py
    python3 "$check" --green > /tmp/green20b.cpp
    clang++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined \
      -fno-sanitize-recover=all /tmp/green20b.cpp -o /tmp/green20b
    /tmp/green20b > /tmp/green20b.txt
    for j in 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
    do
        python3 "$check" /tmp/green20b.txt "$j" || exit 1
    done

The first four bands divide [.564,.5642] equally and the last thirteen divide [.5642,.5655] equally. The source specialization changes just the frequency, phase grid and loop bounds as in 20-wide. My table SHA-256 was `fcad8523af4821c2ddec97959b0a5ca0d8fe3c5b217069e815d3ad1b8c0642a2`. The first band's final upper diagnostic was −.0411734. All printed decimals are diagnostic only.
