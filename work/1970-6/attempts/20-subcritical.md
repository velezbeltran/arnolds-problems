# [1970-6](../../../catalog/1970/1970-6.json) · Quantitative low frequencies at nonzero phase

29 December 2026. **Candidate lower test.** Use the basic equal triangular triple of [18-phase](18-phase.md), with
\(0\le\phi\le.564,\ 0<\omega\le.005\).
Let \(l=\cos\phi,\ k=\sin\phi,\ d=\sqrt3/2\) and take
\[
 D_*=\pi^2/12-\pi d/12,\quad J_\pm= (\,4\pi/9+d/3,\ 2\pi/9-d/3\,)_\pm ,
 \qquad \sigma=3/(2D_*)-2,\qquad \tau=2+6/(\pi J_+).
\]
I obtain strict positivity of the output form on nonzero admissible mean-zero \(H^1\) outputs whenever
\[
               (\sigma l-11\omega)(\tau l-9\omega)>
                              (2k+2.4\omega)^2.                  \tag{1}
\]
For instance this includes the following closed upper endpoints by direct substitution and monotonicity.

| through phase | through frequency |
| --- | --- |
| .52 | .005 |
| .54 | .0035 |
| .55 | .0022 |
| .56 | .0009 |
| .564 | .0004 |

The sectors fixed by rotation and with character \(\bar\zeta\) pass throughout, independently of (1). This is a lower bound in a limited frequency range. It leaves the intermediate-frequency transition unresolved.

I use the two-row completion of [20-onset](20-onset.md), including the **actual** triangular resonances. The change here is quantitative. A mass adjustment on the higher spatial harmonics absorbs most of the adverse spectral remainder without reducing the Dirichlet term by a comparable amount. The Gram estimates are given below, with an integer certificate. All integrals on the torus are area means.


## Splitting off the first shell

Use \(\varphi=P_{\rm orb}/(2\pi)\) and the operator \(B=iL_{\rm flow}^{-1}\) with zero on the orbit means \(\Pi\). Let \(D(h)=\|\nabla h\|_2^2\) and \(Q(h)=D(h)-\|h\|_2^2\). We use
\[
 F(h)\ge Q(h)+\|\Pi h\|_2^2+\omega\langle h,Bh\rangle-
              1.25\omega^2\|Bh\|_2^2-.02\omega^2 D(h).           \tag{2}
\]
Here and below the inner product conjugates the first argument. At \(\varphi\le1/(5\omega)\) this follows termwise as in [18-hex-small](18-hex-small.md). For the rest use
\[
 \varphi\le 1.4\log\frac5{\min(x,.05)},\qquad x=|H+l|.
\]
Indeed in the logarithmic series of [20-band](20-band.md) for \(x\le.05\), take \(v=l\pm x\) on triangles and hexagon respectively. Then \(4v^3<5\). In the hexagon the series alternates, its ratio variable has absolute value below .68 and \(6/(2\pi d v)<1.4\). In the triangles the ratio variable is below .48, so the factor beyond the first term is at most \(1+(2/9)(.48/.52)\) and \(3/(2\pi d v)<.66\). Use monotonicity outside. With \(B_0=2\pi/d\) the area density in each cell is \(\varphi/B_0\) in \(dx\). Hence for \(t\ge6.5\) the area fraction with \(\varphi>t\) is at most
\[
                 C(t+1.4)e^{-t/1.4},\qquad C=3\cdot1.4\cdot5/7.25 .
\]


Through \(\varphi=1/(2\omega)\) the adverse Taylor remainder on that tail has multiplier at most .5. By \(\|h\|_8^2\le11D(h)\) as in [20-beyond](20-beyond.md), its cost is below \(.005\omega^2D(h)\), using the area fraction to power \(3/4\) at \(t=1/(5\omega)\ge40\); the ratio is maximal at 40.

For \(\varphi>1/(2\omega)\), put \(s=\pi/\omega\ge628\) and \(P=P_{\rm orb}\). Use the unit collars and absolute estimate of 20-beyond with lower cutoff \(s\) for the off-collar part. On any whole collar meeting this tail \(P\ge2s-1\). The bounds there \(x\le2.5 e^{-P/8.25}\) and \(m(P)\le .02P e^{-P/8.25}\) hold with **4.1** and **.031** in place of 2.5 and .02, since \(4l^3\le4\). The speed proof and derivative estimates there still hold. Thus with \(\chi=\mathbf1_{P\ge s}\) an upper bound on the loss divided by \(D(h)\) is
\[
 36\sup_{P\ge s}(P+1)x+
 \frac{12\cdot80\cdot11}{410^2}\|(1+P)^3\chi\|_{4/3}
 +33\|(1+P)\chi\|_{4/3}.
\]
The last term covers the off-collar absolute potential and first-order polynomial, and the first two use the same zero-trace argument as there. This is below \(.001\omega^2\) since the larger norm is at most \((1.1s^5e^{-s/8.25})^{3/4}\), again by exponential integration.


Decompose \(h=p+v\) by the first spatial shell and its orthogonal complement. Then
\[
 \|v\|_4^2\le1.75Q(v),\qquad D(v)\le1.5Q(v).
\]
For the first use Hausdorff–Young and \(\sum_{\Lambda>1}(\Lambda-1)^{-2}<3.05\). For example sum \(6\sum_{n=2}^{20}\sum_{j=0}^{n-1}(n^2-nj+j^2-1)^{-2}\) and bound the tail by \(12\int_{20}^\infty x^{-3}dx\). Also
\[
 |\langle v,Bv\rangle|\le16\|v\|_2^2+.09Q(v),\qquad
 \|Bv\|_2^2\le256\|v\|_2^2+3.3Q(v).
\]
Indeed \(\|(\varphi-16)_+\|_2<.051,\ \|(\varphi^2-256)_+\|_2<1.84\). Bound the integral of the \(j\)th power of the first positive part by
\(C e^{-16/1.4}1.4^j j!(16+1.4(j+1))\)
using the area estimate. For the second square combine powers four, three and two with coefficients \(1,64,1024\).


Put \(r=1-.1\omega-26\omega^2,\ \alpha=.13,\ Q_\alpha=Q-\alpha\|\cdot\|_2^2\).
Using \(\|Bh\|^2\le1.2\|Bp\|^2+6\|Bv\|^2\) in (2) gives
\[
 F(h)\ge r Q_\alpha(v)+\|\Pi h\|^2+
  \omega\langle p,Bp\rangle+2\omega\Re\langle Bp,v\rangle-
  \omega^2(1.5\|Bp\|^2+.02D(p)).
                                                               \tag{3}
\]
Here \(16\omega+1920\omega^2\le r\alpha\).

In the rotation-invariant sector put \(p=uH+aS,\ S=\sum\sin u_j\) in the notation of [18-critical](18-critical.md). We have \(BH=0,\ \langle S,BS\rangle=0\) and \(\|BS\|\le3\|\varphi\|_2<26\) by the tail estimate at 6.5. Also \(\|\Pi S\|\ge3l/\pi\). Indeed on the smaller triangle the three distances \(\beta_j=\pi-\alpha_j\) satisfy \(\sum\beta_j=b=\pi-2\phi\), with area fraction \(b^2/(8\pi^2)\). The mean of \(S\) there is
\(6\int_0^b (b-z)\sin(\phi+z)\,dz/b^2=6l/b\).
On the other triangle replace \(\phi\) by \(-\phi\) and reverse the sign of the mean. Since \(S\perp H=\Pi H\), we obtain
\(\|\Pi h\|^2\ge1.5|u|^2+(.8|a|-\sqrt{Q(v)/2})_+^2\).


In (3), \(r Q_\alpha(v)\ge .93 Q(v)\). The positive part squared is at least \(.32|a|^2-Q(v)/2\). The adverse terms cost at most \(.184 |a|\sqrt{Q(v)}+.026|a|^2+.001|u|^2\), proving strict positivity.

## Two trace estimates

For the other sectors write \(\zeta=e^{2\pi i/3}\), and
\[
 p=uP-i a R,\qquad P=-i\sum e_j\sin u_j,\qquad R=\sum e_j\cos u_j
\]
in the \(\zeta\) sector, conjugating the entire expression in the \(\bar\zeta\) sector. Write \(U=|u|,\ A=|a|\). We have \(D(p)=1.5(U^2+A^2)\). In the first case
\[
 \langle p,Bp\rangle=-2lU^2+2lA^2-4k\Re(\bar u a)
\]
and in the second the opposite, as in [18-hex-low](18-hex-low.md). Write \(S_\alpha\) for the inverse of \(Q_\alpha\) above the first shell, zero on the other modes. Then
\[
 \|Bp\|^2=(4\pi^2/9)(U^2+A^2),\qquad
 \langle Bp,S_\alpha Bp\rangle\le.30(U^2+A^2)
\]
by the signed axis coefficients of 20-band, summing both signs, since
\((8/3)\sum_{j\ge2}j^{-2}(j^2-1.13)^{-1}<.30\)
by direct summation through 20 and integral comparison.


Put \(L_0=\pi/d,\ \kappa=dl,\ \epsilon=\omega/\kappa\), and
\[
 g_a=2D_*L_0^2/(3l),\qquad g_\pm=2\pi lJ_\pm/3.
\]
For \(\zeta\), take the two rows \(\mathcal T=(a_\omega,i\widehat b_\omega)^t\) of 20-onset with the second multiplied by \(i\) as in 20-band. In particular the second row uses both actual triangular resonances of order 2. Then
\[
 \mathcal T p =
 \begin{pmatrix}
 L_0(\cosh X\,u+2d\sinh X\,a)/\cosh\rho \\
 l(\rho/\sinh\rho)(\sinh X\,u/d+2\cosh X\,a)
 \end{pmatrix}
   +O(10^{-8}\omega)(U+A),\quad X=\epsilon\phi,\quad \rho=\pi\epsilon/2 .
                                                               \tag{4}
\]
The \(O\) bound here is with constant one. My quantitative Gram estimates are
\[
 \mathcal T S_\alpha\mathcal T^*
 =\omega^{-1}\operatorname{diag}(g_a,g_+)+
       \begin{pmatrix} E&H_1\\\bar H_1&G\end{pmatrix},
 \qquad E,G\le .5,\quad |H_1|\le4,                              \tag{5}
\]
\[
 |(\mathcal T S_\alpha Bp)_1|\le1.1 U+.55 A,\qquad
 |(\mathcal T S_\alpha Bp)_2|\le .30 U+.55 A.                     \tag{6}
\]


For \(\bar\zeta\), take only the second type of row on the triangles, now order one, with the conjugate label weights and overall sign specified below. Its estimates are
\[
 |\mathcal T p-2l\bar a|\le17\omega(U+A),\quad
 \mathcal T S_\alpha\mathcal T^*\le g_-/\omega+15,\qquad
 |\mathcal T S_\alpha Bp|\le1.3(U+A).                            \tag{7}
\]
All rows vanish on admissible outputs, by the section phases as in 20-onset.

### Using the estimates

Since \(\mathcal T v=-\mathcal T p\), complete the square in (3) against \(f=Bp+r\mathcal T^*\lambda\). For arbitrary row multipliers this gives
\[
 F(h)/\omega\ge \langle p,Bp\rangle+
 2r\Re(\lambda^*\mathcal T p)
 -r\omega\lambda^*\mathcal T S_\alpha\mathcal T^*\lambda
 -2\omega\Re(\lambda^*\mathcal T S_\alpha Bp)
 -7\omega(U^2+A^2).                                               \tag{8}
\]
If \(p=0\) we already have strict positivity by (3) for a nonzero output. In (8) take
\(\lambda=(L_0 u/g_a,2l a/g_+)^t\)
in the first case. Their factors are at most .695 and .567. The leading two-row credit is
\(r(3lU^2/(2D_*)+6lA^2/(\pi J_+))\).
The linear mixed terms in (4) have nonnegative coefficients on \(\Re(\bar u a)\) with sum below \(4k\), by \(X\le .007\phi,\ k\ge.94\phi\).


For the diagonal terms use \(1-\operatorname{sech}\rho\le\rho^2/2,\ 1-\rho/\sinh\rho\le\rho^2/6\). Their loss is at most \(.07\omega(U^2+A^2)\) since \(\rho\le2.15\omega\). Using \(1-r\le.23\omega\), (5) and (6) now gives
\[
 F(h)/\omega\ge(\sigma l-11\omega)U^2+(\tau l-9\omega)A^2
                   -2(2k+2.4\omega)UA.
\]
For instance the extra off-diagonal coefficient after dividing by \(2\omega\) is bounded by \(4(.695)(.567)+.695(.55)+.567(.30)<2.4\), with room for (4)'s error. This proves (1).

For the conjugate use \(\lambda=2l\bar a/g_-\) with factor below 2.34. The leading credit is \(r\cdot 6l A^2/(\pi J_-)\). In addition to the last term of (8) and the original skew pairing the losses are at most
\[
 \omega\big[2(2.34)(17+1.3)A(U+A)+15(2.34)^2 A^2\big].
\]
Consequently the lower bound exceeds \(1.6U^2+1.3A^2-2(1.31)UA\) on nonzero pairs, as required.


## Green matrix for the actual traces

Use [20-band-kernel](20-band-kernel.md), initially with the inverse Laplacian for area means. To avoid confusion with harmonic amplitudes denote the weights by
\[
 a_0=1/(6\kappa),\qquad b_0=\epsilon/(12d).
\]
On the hexagon and triangles for the first character take precisely the weights there, measured in dimensionless section time \(x\), on the **actual** first hexagon and second triangle turns. The half-lengths are \(L=T_0/\epsilon,\ M=T/\epsilon\), where \(T_0=\pi/6,\ T=2\pi/3\). On the two triangles in the conjugate case use half-length \(2L\) and weight
\(i b_0 e_j\exp(i h\epsilon x)\)
for label \(j\), time sign \(h\). The total weight at vertex \(i_0\) in the straight comparison is \(-i e_{i_0}/3\) by summing the two signs at \(T=\pi/3\), and the value of the conjugated first harmonic there is \(2i l\bar a\bar e_{i_0}\). The time origin at every section is the same as for the straight rays. Rotation advances the section by one third-period on the triangles, so these label factors agree with the resonant weights. In the second character the total variation is \(T/d<1.21\).

### Matching and logarithmic errors

Use (1) of 20-beyond, here with \(.731\le\kappa\le d,\ C_{\rm ray}=2l/d\le 2.31,\ \epsilon<.007,\ L>76\). Those estimates persist, since their phase restrictions used only \(l>.844,\ |k|<.536\), the half-length lower bound, and the period series at small energy. Thus for a half of length \(J=L,2L,4L\) the position error from the two mapped terms is at most \(300Q^2\), \(Q=C_{\rm ray}e^{-J}\).


In each Green entry, passing to the linear rounded-to-straight log differences costs \(<10^{-8}\). In the estimates of 20-beyond the single-variable integration against the other ray has length at most \(4L\), used in place of 103. At a fixed ball of radius \(t h_0,\ t<.1\), centered at a moving point of scale \(h_0=C_{\rm ray}e^{-x}\), the same-vertex parameter length bound \(40t\) remains valid. For example the projected derivative is at least .26 times source scale by \(d/(2+2k)>.28\). The absolute \(300Q^2\) displacement then costs at most
\[
 \big[40L+80(1+\log(1+.1h_0/(300Q^2)))\big]\,300Q^2/h_0
\]
in integrated log. For the distortion \(\Psi\) of 20-beyond, small moving scales use at most
\((8000L+10^4(1+\log(h_0/D_0)))D_0\), \(D_0=Q^2/h_0\); integrating \(D_0\) gives at most \(Q\), and \(D_0\log(h_0/D_0)\) at most \(2Q\). Scales above .001 use the ball bound with displacement \(2\cdot10^3 Q^2\). For different vertices the only contact is at a common edge midpoint with scales above .3. These estimates, including smooth terms with derivative at most 10, are bounded in total by \(10^{13}(1+L)^2 e^{-L}\) with both motions and all \(144 B_0 a_0^2\) pair factors. This is below the stated tolerance.


For the **mixed** homogeneous comparison keep triangular rays straight. Indeed the angular row rounded linearly is still odd on opposite rays and the straight radial row even, giving zero. The error from rounding the triangle is negligible since \(Q_{\rm tri}/Q_{\rm hex}=e^{-3L}\). In detail the moving triangle point shifts by at most \(Q_{\rm tri}\); the angular half has scale \(h_0\ge Q_{\rm hex}\). Integrate in the triangular variable first with the ball bound \(40t\) centered at that angular point. This gives the same integrated log estimate with \(300Q^2\) replaced by \(Q_{\rm tri}\) and is covered by the preceding total bound.

For the triangular **diagonal**, the linear rounding costs less than .004. For each of the four rays at a vertex the adjacent ray in its triangular sector is uniquely specified, with angle \(\pi/3\). The two sectors are opposite. Rescale by the turn scale \(Q\) and let the two longitudinal radii be \(e^s,e^t\), \(s\ge t\ge0\). Before and after rounding the distance is at least \(d(e^s-e^t)\). For equal leading directions project perpendicular to the second direction, and within one sector with different leading directions project the larger one against the smaller leading direction, using \(e^{-t}\le e^t\). Opposite sectors are separated by at least \(2\pi/3\). Thus the absolute log change is bounded by
\[
     \log\left(1+\frac{2e^{-2t}}{d(e^{s-t}-1)}\right).
\]
Its double integral including the reversed ordering is below \(2(2/d)\sum_{j\ge1}j^{-2}<8\), by integrating in \(s-t\) and \(t\). More explicitly use \(\log(1+c y)\le c\log(1+y)\) for \(c=2/d\), then expand the log ratio to get a series in \((1-(1-e^{-2t})^j)/j^2\).


Each numerator integrates to half the harmonic sum through \(j\) by substitution, bounded by \((1+\log j)/2\), so their weighted sum is at most \(3/2<\sum j^{-2}\) by integration. Multiply by \(48 B_0 b_0^2\) for the Green entry.

Thus in the homogeneous formulas of 20-band-kernel use \(g_a/\omega\) plus an upper bound \(-1.49\cdot12B_0a_0^2\) in the angular diagonal. Indeed the odd \(m=1\) term alone gives this bound with at least .001 slack, all other displayed terms are negative, and the endpoint errors are below \(10^{-8}\) since \(L>76\). On the radial diagonals the min term is
\[
 48 B_0 b_0^2\int_0^{T/\epsilon}
          (\sin(T-\epsilon x)/\epsilon)^2 dx=g_\pm/\omega .
\]
In the conjugate case the sum of the two direction phases at one vertex is proportional to \(\cos(2\pi/3+\epsilon x)=-\cos(T-\epsilon x)\), giving the same square. The other even terms cost below .05 by
\(12B_0 b_0^2(8(T/\epsilon)\pi^2/24+1.203)\).
Thus .07 covers these and the radial rounding.


### Regular terms

For the first character the bounds used on the regular Green entries, including the separate edge contacts, are respectively
\[
              <6,\qquad |\cdot|<2.4,\qquad <.5.                   \tag{9}
\]
Use the separations, kernel continuations, C++ integer intervals and Gauss verification of 20-band-kernel with the following changes.

* Divide \([0,21]\) into 63 panels. The 16-point Gauss rule uses ellipse parameter 2.05 with maximum distance below .131. Thus the bound 200 on the analytically continued regular integrands there applies. Its inequalities for the real phase hold uniformly from 0 to .57 using \(|k|<.54,\ l>.84\). At a common vertex the two rays of equal edge sign but different labels have angle \(\pi/3\). Opposite signs have radii summing to at most half a lattice period. This gives the same upper bound \(1/2\) in lattice units on all such differences. The lattice series therefore remains valid after moving one radius as in that note. Use \(31000\) for the total absolute prefactors times integration volumes. Thus the error from both variables is below .011 by
\(31000\cdot8\cdot200\cdot2.05^{-32}/(1-1/2.05)\).
The integrable tails from 21 and from the actual cuts cost below .025, by the same bounds as 20-beyond with \(21\) in place of \(L\).


* At **fixed** \(\epsilon\) interpolate in \(\phi\) at the 11 Chebyshev roots of each interval of half-width .02 with centers .02, .06, ..., .54 and .55. Use the complex disk of radius .08 about the center, keeping both integration variables real. In this continuation \(|k|<.61\) and the bound 200 still holds. To check this, let \(t=e^{-x}\), write \(k_0,l_0\) for the center values, and use \(|k-k_0|<.081\). In
\[
 \partial_\phi r_s=\frac{2t(st-k)}{d(1-2sk t+t^2)}
\]
the denominator without \(d\) has modulus at least .82 times the central value since \(2t/(1-2s k_0 t+t^2)\le1/(1-k_0)\). Using \(|t-sk_0|/(1-2s k_0 t+t^2)\le1/(2l_0)\), the derivative is below 1.92, and below 1.6 times the central radius by the arctangent lower bound. Thus each radius changes by less than .154 and relatively by less than .13. The vertex separation vector changes by at most \(.16/d\). At distinct vertices off the same-edge contact the distance was at least .69, hence either complex plane factor changes relatively by less than .73. The same conclusion holds at a common vertex off same-ray contacts by the angles. For same-edge or same-ray contacts the divided-difference integrands there have denominator with real part at least \(.39(1+w^2)\), for real \(w\ge0\), and modulus at most \(1.61(1+w^2)\). Thus the continuous logarithms remain bounded as before. The lattice expansion needs modulus at most \(.681+(.308+.16/d)/B_0<.76\), and the regular part bound 2 holds there by the same coefficients.


  In the absolute derivative estimate one can use \(.081t/(1-2s k_0t+t^2)\le .081/(2(1-k_0))\). The interpolation remainder is below .046 by
\[
 (31000\cdot200)\frac{(.25)^{11}}{2^{10}(.75)^{12}},
\]
from the contour formula and the monic Chebyshev polynomial. The script verifies the sum of absolute interpolation weights below three. It measures the spread of all node intervals per panel about the midpoint of their common hull. Thus an allowance .30 covers three times the node quadrature errors, interpolation, truncation and the \(10^{-8}\) geometric allowances. The C++ nodes enclose \(\epsilon\) in \([0,.007]\), including both endpoints in every evaluation. For interpolation use the corresponding fixed value across the panel. The consumer verifies (9) with that allowance.

For the second character only the radial entry is required. We bound its regular part by 10.5 including contacts. In the decomposition of 20-band-kernel, the vertex weights have modulus \(1/3\). Their constant contribution is \(B_0(f_{00}-f_{01})/3\le 2.1\), since the self constant is below 1.32 and the other exceeds .5 by evaluating \(F\) at the shorter vertex distance in lattice units in \([.32,.5]\). The single regular functions are bounded by \(33 e^{-x}\), using the physical derivative bound 10 and \(r_s(x)\le3.3 e^{-x}\). In the same-vertex single use also \(|\log(r_s/(C_{\rm ray}e^{-x}))|\le10 e^{-x}\) by the radius quotient and the improved smooth derivative bound 2 from the lattice series there.


For the double functions use 200 through \(\max(x,y)=5\), then \(10^4 e^{-\max(x,y)}\). The latter bound follows already there from the proof in 20-band-kernel, since the more distant time moves its vertex by at most \(3.3e^{-5}<.023\), and \((1-e^{-x-y})^{-1}<1.01\). The single and double totals therefore cost at most
\[
 24B_0 b_0\cdot33+
 144 B_0 b_0^2(200\cdot25+2\cdot10^4\cdot6e^{-5})<7 .
\]
The extra contact term costs less than .001. The finite correction from the inverse Laplacian to \(S_\alpha\) is bounded above by
\[
 1.21^2\sum_{\Lambda>1}
           \frac{1+\alpha}{\Lambda(\Lambda-1-\alpha)}<4.2
\]
by the same shell summation as for the fourth norm (use \(13\int_{20}^\infty x^{-3}dx\) for the remainder). This proves the middle of (7). For its first part compare the row on the two first harmonics with vertex values using derivatives bounded by 3, \(12 b_0\cdot3\cdot3.3<17\omega\), and the exponentially small integral of the transverse displacement. For the last use the total row variation and the signed primitive coefficients. They give the bound
\[
 4\cdot1.21\sum_{j\ge2} 1/[j(j^2-1.13)]<1.3
\]
on either basis vector, by summing through 20 and integral comparison.


### Finite waves for the first character

Use the signed-wave recurrence in 20-band on the straight rows \(A_T,B\) there. For every span \(j\le10^8\), the actual row errors, including recurrence cuts, are less than \(10^{-12}\omega\). Indeed the first-row error through span \(j\) is at most \(40j C_{\rm ray} e^{-L}\) by the equal-time estimate in 20-beyond. It applies to every span with the same Lipschitz proof and the continuation from \(L\) cancels the vertex constants. The second row uses the triangular turn at \(4L\), again covered by this bound. The boundary errors in the recurrence use at most \(10^{10}e^{-4L}\) times 100 and the product
\(\prod_{j\le10^8}(1+2\epsilon/j)\le\exp(.014(1+\log10^8))<1.32\).
This gives (4) by the same formula as 20-band. It also gives the first-row bound 6 per wave, since the starting signed coefficient is at most 1.22, the geometric \(p_r\) there has modulus \(<1.185\), and \(3\cdot1.22\cdot1.185\cdot1.32<6\). The radial row has total variation below 2.42 in this sector.

For every \(j>10^8\) use \(6(1+\log(2j))\) for the angular row. Subtract the vertex constants at each vertex, which cancel by the opposite signs also on the actual time intervals, and integrate \(\min(2,4j e^{-x})\) on each half by (1) of 20-beyond and \(12 a_0<3\).


The script sums through span 20 and uses \(S_\alpha\) by subtracting the first shell and adding
\[
              \frac{1+\alpha}{\Lambda(\Lambda-1-\alpha)}
\]
on the rest. Beyond span 20 the sum of the positive correction factors is at most \(12.5\int_{20}^\infty x^{-3}dx=.015625\) by \(\Lambda\ge3j^2/4\). For (6) each axis term has modulus at most \(2/(3j)\) before the spatial multiplier. Thus including the preceding per-wave errors, it suffices to allow .62, .28, .13 in the angular, cross and radial entries of (5), and .04 per coefficient in (6), since \(4\cdot6\sum_{j>20}1/(j(j^2-1.13))<.031\). In each estimate the contribution above \(10^8\) is below \(10^{-8}\) by integrating \(10^3(1+\log(2x))^2/x^3\).

For each of the 282 phase intervals of length .002 the script encloses the quantities before these allowances. Use \(\epsilon\in[0,.007]\) and allow \(\alpha\) anywhere in \([0,.13]\). Signed powers use the midpoint and an enlargement of \(.002|j|\) per component for phase \(2j\phi\). The recurrence for \(K=\rho/\sinh\rho\) uses the same denominator error as 20-wide. The signed coefficients of \(Bp\) are
\(-2u/(3n)+2ia/(3|n|)\)
on the axes with the cyclic factors of 20-band. The cross terms in (5) and row coefficients in (6) are real on the chosen basis by reflection and conjugation, also on complete finite shells, as proved in that note.


The code uses (9) and incorporates the homogeneous upper bounds into the diagonal remainders. Its tests are
\[
 E<-.12,\qquad |H_1|<3.72,\qquad G<.37,\qquad
 |X_1|<1.06,\quad |Y_1|<.51,\quad |X_2|<.26,\quad |Y_2|<.51
\]
before allowances, where \(X_j,Y_j\) are the two coefficients on \(u,a\) in row \(j\) of (6). Hence (5) and (6) follow.

## Reproduction

Use [20-subcritical.py](../experiments/20-subcritical.py) and the frozen [20-band-green.cpp](../experiments/20-band-green.cpp) from the repository root, with assertions enabled and temporary paths available.

    check=work/1970-6/experiments/20-subcritical.py
    python3 "$check" --green > /tmp/green20s.cpp
    clang++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined \
      -fno-sanitize-recover=all /tmp/green20s.cpp -o /tmp/green20s
    /tmp/green20s > /tmp/green20s.txt
    python3 "$check" /tmp/green20s.txt

The C++ program takes approximately twenty minutes on one CPU in my run. One can split the rows using two optional integer arguments END START for a half-open block of node indices in \([0,165)\), concatenating in order.

I reproduced the full 165-row table with SHA-256 `212927fe7c5c1b53f2cb87c1f2ec95c41b94bd9d4e4bc7833be347ee9e616601`. All 282 Fourier intervals and 15 interpolation panels passed. Independent review of the analytic estimates and these checks is still needed.
