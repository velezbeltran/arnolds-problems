# [1970-6](../../../catalog/1970/1970-6.json) · A common high frequency for the equal triangular triple

29 December 2026. **Candidate comparison.** In the setting of [18-hex-period](18-hex-period.md), on the basic torus of the equal-amplitude triangular triple, for
\[
                  0\le\phi\le .56714,\qquad |\omega|\ge 3/2
\]
I obtain strict positivity on all nonzero mean-zero \(H^1\) outputs satisfying the interior resonant zeros. This leaves the low and intermediate frequencies as separate problems. The comparison uses the end geometry in [17-end](17-end.md). The computational check is [18-high.cpp](../experiments/18-high.cpp). No evaluation of an elliptic inverse is needed.

## The angular reduction

Take positive frequency by conjugation. In each polygon let \(P\) be period, \(\Omega=2\pi/P\), \(\theta\) increasing uniformly with time, and use orders \(e^{-in\theta}\). Write \(E=H=\sum\cos u_j\) for the stream and \(Z\) for physical position. The subtracted potential on order \(n\) has multiplier \(V_n=n\Omega/(n\Omega-\omega)\). When \(n\Omega=\omega\) at an interior orbit, the coefficient has zero trace.

On the **whole** torus pay \(.23\|f\|_2^2\) using .23 times the Dirichlet integral of the mean-zero output \(f\). This uses the first eigenvalue one. Divide the remaining inequality by .77, so it suffices to pay
\[
                       V_n^*=(V_n-.23)/.77 .
\]
For \(n\le0\) put \(y=|n|\Omega\). Then
\[
       V_n\le y/(y+1.5)\le 1/9+(8/27)y<.23+.77y^2/4
\]
by the tangent at \(3/4\) and a quadratic discriminant. Thus every diagonal lower frame charging at least \(\Omega^2/4\) per unit angular derivative suffices simultaneously for all these orders. Also \(n=1\) has nonpositive potential since the maximum central speed is \(3/2\) and \(P\) increases strictly outwards by 18-hex-period. Only \(n\ge2\) with \(n\Omega>\omega\) needs further work. There use
\[
 t=\omega/(n\Omega-\omega),\qquad
 V_n^*<1+1.30t,\qquad
 n^2\Omega^2\ge\max(4\Omega^2,(9/4)(1+1/t)^2).             \tag{1}
\]

## Radial comparison

Write \(l=\cos\phi,\ k=\sin\phi,\ q=E+l,\ x=|q|\), \(x_c\) its center value, and
\[
 X=\log(x_c/x),\quad \mu=x/\Omega,\quad w=P_X/P.
\]
Angular averages have radial measure \(\mu\,dX\) up to a common factor and \(\mu'/\mu=w-1\). Choose the origin on any one reflection section. Reflection interchanges two phases, fixes a line and reverses time along a level. Consequently consecutive reflection sections are a sixth of a period apart, by the threefold rotation. A single orbit segment between such sections suffices throughout.

I use a frame
\[
 |\nabla f|^2\ge R|f_X|^2+(\Omega^2/B)|f_\theta|^2,\qquad 0<B\le4.       \tag{2}
\]
For \(0<X\le10\) choose the scalar flux \(d_f=C(X)-\beta(X)Xt\), with polynomials of degree seven below. Write \(z=Xt,\ \rho=X/R\). The required check is
\[
 \begin{split}
 0<&\ D+G z+J z^2+\frac{X}{B}
            \max(4\Omega^2,(9/4)(1+X/z)^2),\qquad z>0,\\
 D={}&X((1-w)C-C'-1)-\rho C^2,\\
 G={}&((2w-1)X+1)\beta+X\beta'+2\rho C\beta-1.30,\\
 J={}&\beta(w-\rho\beta).
 \end{split}                                                       \tag{3}
\]
Indeed \(t'=wt(1+t)\). On completing \(R|f_n'-d_f f_n/R|^2\), the boundary term is \([\mu d_f |f_n|^2]\). The remaining coefficient is bounded below by the expression in (3) divided by \(X\), by (1). No derivative of the frame coefficients is used.

At the center the flux is bounded for a fixed active order. One can take a sequence along which \(f_n\to0\), since the angular coefficient in (2) is bounded below by a positive multiple of \(1/X\) there. A pole in the open cell has zero trace and simple zero of the frequency denominator, so its boundary term vanishes by Cauchy applied to the integral of the locally square integrable derivative. This also holds at the junction below if it is the pole. The flux need only be used up to the pole, with the favorable potential beyond dropped. The arguments are on regular compact annuli followed by limits. The adverse integrals sum to a finite number by the estimates themselves. For absolute convergence on the other sides of the poles one can also use the end estimate in 18-hex-low (2), taking \(\omega\) fixed and collars of a sufficiently small fixed width in period. There are only finitely many remaining poles on compact regular ranges. If a pole occurs at a center, the simple pole in energy distance is integrable against the corresponding nonconstant squared coefficient by (2). Thus all comparisons apply to \(H^1\) coefficients.

## The end and the junction

Set \(Y=\log(4l^3/x)\), the variable called \(X\) in 17-end. Here \(Y-X\) is constant per polygon. On \(X\ge10\) we have \(Y\ge9.45\) and \(.98\le Y w\le1.02\). I claim that the choice
\[
                     B=4,\qquad R=.4Y^2
\]
works. With \(A=|\nabla H|^2\), we have \(|Z_\theta|^2=A/\Omega^2\). The sufficient condition
\[
                     Y|Z_X|/\sqrt{1-A/4}\le\sqrt{5/2}               \tag{4}
\]
follows below. Indeed then the sum \(R|Z_X|^2+(\Omega^2/4)|Z_\theta|^2\) is at most one, giving (2).

Use the chart \(b,c,w(b),t,t_0\) of 17-end, writing \(W=w(b)\) for its critical speed and writing \(s=\sin\phi\) with the local sign of that chart. On \(b\le.30\), use \(Y|Z_X|\le1.45\) and \(\sqrt A\le2.03 b\), which prove (4). On \(b\ge.30\) use \(S_c\ge.98 W,\ \sqrt A\le1.06 W,\ .22\le W<1.54\). With \(u=\sqrt3\,l|t_0|/2\) one has \(W=l^2/(\cosh u-s)\). Consequently
\[
 \frac{W|t_0|}{\sqrt{1-(1.06W)^2/4}}
 \le\sqrt{\frac{1+s}{(3/4)(1+\sqrt{1-(1.06)^2(1+s)^2/4})}}<1.15 .
\]
Use \(\cosh u\ge1+u^2/2\) and minimize the squared denominator divided by \(u^2\), then use \(s<.54\). By the bound on \(Z_X\) in 17-end, \(xY<.0031\), and \(d=\sqrt3/2\), the left side of (4) is at most
\[
 1.02\cdot1.06\cdot1.04\cdot1.15+
 \frac{1.02\cdot1.06\cdot1.54\cdot .004+
 (.0031/d)(1/(.98\cdot.22)+1.06(2.7\cdot1.54+2.3\cdot1.85/.22))}
 {\sqrt{1-(1.06\cdot1.54)^2/4}}<1.51 .
\]

On this end take \(d_f=.19Y^2-.33Yt\). The lower bound in (3), now using \(Y\) and after division by \(Y\), even without the angular term is at least
\[
 .09975Y^2-.5738Y-1-(.3232+.0165Y)t+.05115t^2>0 .
\]
The discriminant is negative for \(Y\ge9.45\). At \(X=10\) the incoming flux dominates the outgoing one for all \(t>0\). Here are the bounds used, with labels in the order of the five rows of the code.
\[
\begin{array}{c|cc|cc}
 &Y_{\min}&Y_{\max}& C(10)\ \text{at least}&\beta(10)\ \text{at most}\\ \hline
 0,1&9.45&10&20&.30\\
 2,3&10.70&12.09&28&.34\\
 4&12.07&12.85&32&.39
\end{array}
\]
The last two columns follow by summing the corresponding first and last eight coefficients. The first two follow by \(Y-X=3\log(|1-3c^2|/(1+c^2))\) for the parameter \(c\) below, using the physical split of the triangles at \(c=\sqrt3\). Thus no boundary loss enters at the junction.

## Period without inversion

Represent \(\alpha_i=u_i+\phi\) in \((-\pi,\pi)\) and let the center have \(\alpha_i=2\arctan c\). Reflect all phases and change the sign of \(\phi\), when necessary, to have \(c\ge0\). Use \(l,k\) with this choice of sign. Reflection here means changing the sign of all phase coordinates, preserving the Euclidean metric. The five closed intervals for \(c\) checked in the code are
\[
 [0,.12],\quad[.12,.192],\quad[1.15,1.375],\quad
 [1.375,1.7321],\quad[1.7321,2.9].
\]
The first two cover \(c=\tan(\phi/3)\) and the last three cover \(c=\tan((\pi\pm\phi)/3)\) with the original nonnegative phase, by the monotonicity of tangent and elementary endpoint bounds. The dividing point \(1.7321\) exceeds \(\sqrt3\) slightly, which is harmless by the bounds on \(Y\) in rows 2 and 3. Define
\[
 A_0=1+c^2,\quad Q=A_0^{3/2},\quad L=1-3c^2,\quad K=c(3-c^2),\quad
 m=e^{-X},\quad v=\sqrt{1-m}.
\]
With \(\sigma=1\) for the hexagon and \(-1\) for triangles, triple-angle identities give
\[
 l=\sigma L/Q,\quad k=\sigma K/Q,\quad q=\sigma\,4m/Q,\quad
 E_c=3\sigma/\sqrt{A_0}.
\]
In particular the speed at the center is \(|E_c|/2\).

Write
\[
 a=\frac4{3A_0},\qquad U=(1-a)e^{X/3}+ae^{-2X/3},\qquad
 U'=U/3-ae^{-2X/3}.
\]
Thus \(U^3=4E^3/(27q)\). Use the regular real solution
\[
 (1-U^3)F''-3U^2 F'-U F=0,\quad F(1)=1,\quad F'(1)=-1/3 .
\]
Then
\[
              \Omega=\frac{1.5\,e^{-X/3}}{\sqrt{A_0} F(U)},
       \qquad w=1/3+U' F'(U)/F(U).                                 \tag{5}
\]
Indeed at \(U>0\), \(F(U)=U^{-1}F_{\rm old}(1-U^{-3})\) by the period formula (2) of 18-hex-period, and substitution in its equation gives the displayed equation. Continue across \(U=0\) by regularity. The scalar equation and (5) also apply when the energy crosses the critical level of the other triangle.

## The middle phase chart

Work on a sixth where the three lifted angles are ordered, and rename the middle angle \(\alpha_1\). Use \(p=\tan(\alpha_1/2)\). The other two phases are \(-\arctan p\pm b\) modulo \(2\pi\). Thus from the energy,
\[
 \cos b=\frac{\sigma [2m(1+p^2)-L-Kp]}{Q\sqrt{1+p^2}},\quad
 |\dot p|=d\sqrt{U_1},\qquad
 U_1=\frac{(Lp-K)^2+4m(1+p^2)(L+Kp-m(1+p^2))}{Q^2}.               \tag{6}
\]
Here dots are physical time derivatives. For the second identity use the phase gradients of mutual inner product \(-1/2\), so
\(|\dot\alpha_1|=d|\sin u_2-\sin u_3|\). This never vanishes in the open sixth, since \(\sin b=0\) would give equal outside angles. In fact \(|\dot p|\) stays positive at the two endpoints of a regular sixth too. Endpoints are where the middle angle equals one neighbor. By the energy they satisfy
\[
              L(1-p^2)+2Kp-m(1+p^2)^2=0.                            \tag{7}
\]
These are the two roots straddling \(c\) in the hexagon, or the two positive roots straddling \(c\) on a triangle. Indeed the positive region of the stream distance on a reflection axis is given by \(L(1-p^2)+2Kp>0\). It is a single interval containing \(c\) for \(L>0\), and has one positive-axis component containing \(c\) for \(L<0\). The quotient of that expression by \((1+p^2)^2\) increases and then decreases there, since the only critical point in that polygon is its center and the gradient on the axis is axial. This also follows directly by differentiation. Continue from the center through all levels of the polygon, with no endpoint crossing through \(\pm\pi\) in the lifted phases.

To obtain the radial frame put \(N=\nabla H/A,\ \mathcal V=J\nabla H\), where \(A=|\nabla H|^2\). At fixed angle
\[
 Z_X=-qN+\eta\mathcal V,\qquad
                \dot\eta=w+q\operatorname{div}N.                     \tag{8}
\]
Indeed the divergence of \(Z_X\) in physical coordinates is \(\partial_X\log\mu=w-1\). Also \(\eta=0\) at every endpoint by reflection, since the endpoint moves along its axis. Reverse the interval of integration if necessary. Only \(\eta^2\) is used. For \(B>A\) a sufficient condition for (2) is
\[
      \rho\ge X\left(\frac{q^2}{A}+\frac{A\eta^2}{1-A/B}\right).       \tag{9}
\]
This follows by using the orthonormal normal and tangent basis in (8) and the two-dimensional determinant criterion for (2).

The formulas in the program avoid center cancellations. Write
\[
 \begin{aligned}
 J_0&=1+p^2,& g&=Q^2 U_1/v^2,\\
 W&=(Lp-K+2m J_0 p)/v,&
 M&=(L(2-p^2)+3Kp-2mJ_0)/v,\qquad N_0=W^2+3g .
 \end{aligned}
\]
In a frame with the first axis along \(\nabla u_1\), the gradient components \(g_1,g_2\) satisfy
\[
 g_1=-\sigma vW/(QJ_0),\quad g_2^2=3v^2g/(QJ_0)^2,\quad
 A=v^2 A_1,\quad A_1=N_0/(QJ_0)^2 .
\]
The Hessian entries satisfy \(H_{22}-H_{11}=\sigma v M/(QJ_0)\) and \(H_{12}=-p g_2/2\), by substituting the three phases. Thus
\[
 vq\operatorname{div} N
   =\frac{4mJ_0}{N_0^2}\big(M(W^2-3g)-6p W g\big)=D_1,              \tag{10}
\]
using \(A^2\operatorname{div}N=(H_{22}-H_{11})(g_1^2-g_2^2)-4H_{12}g_1g_2\).

Near the center use \(y=(p-c)/v\). Equation (7) after division by \(v^2\) has left side
\[
 A_0^2+4c A_0 v y+((2+6c^2)v^2-3 A_0)y^2
             -m v y^3(4c+v y).
\]
The center expressions used with \(\Delta=y^2-J_0\) are
\[
 \begin{aligned}
 g&=A_0^2 y^2-4(A_0^2+c A_0 v y+v^2\Delta)\Delta,\\
 W&=3A_0 y+6c v y^2+2v^2y^3-2v p J_0,\\
 M&=3c A_0 y-(L+2)v y^2+2v J_0 .
 \end{aligned}
\]
They extend regularly to \(v=0\). Elsewhere take \(y=p-K/L\) on the hexagon, \(y=p\) on a triangle. By (6), (8) and (10), the integrand in \(dy\) for \(v\eta\), up to an overall sign, is
\[
                  \frac{(vw+D_1)Q}{d\sqrt g},
\]
divided by a further \(v\) off the center chart. Put \(B=v^2 B_1\). The right side of (9) becomes
\[
      \frac X{v^2}\left(\frac{16m^2 J_0^2}{N_0}
             +\frac{v^2 A_1(v\eta)^2}{1-A_1/B_1}\right).             \tag{11}
\]
All these identities follow by substitution and use only one integral along a sixth orbit.

## Interval verification of (3)

In [18-high.cpp](../experiments/18-high.cpp), each row of the integer array coeff gives \(10^5\) times the coefficients of \(C,\beta\), respectively, in \(T_0,\ldots,T_7\) at \(X/5-1\), with \(T_j\) the Chebyshev polynomials. The code converts to powers about a fixed midpoint using their three-term recurrence and evaluates values and derivatives by Horner. Only the displayed integers are used. They were chosen by approximate optimization of (3).

### Period enclosures

At a Taylor center \(h\) for \(F\) write \(a_i\) for its coefficients, \(a_{-1}=0\). Substitution in the equation above gives
\[
 \begin{split}
 (1-h^3)(i+1)(i+2)a_{i+2}
   =3h^2(i+1)^2 a_{i+1}
        +h(3i^2+3i+1)a_i+i^2 a_{i-1}.
 \end{split}
\]
At \(h=1\) use this to determine \(a_{i+1}\) directly. For a radius \(r\), the code checks \(|a_0|,|r a_1|<8\), and
\[
 r+r^2/3<1\quad(h=1),\qquad
 (3h^2r+3|h|r^2+r^3)/|1-h^3|<1\quad(h\ne1).
\]
Therefore \(|a_i|r^i\le8\) by induction. Each evaluation checks \(|U-h|<.61r\). The function and derivative tails past degree 94 are respectively below \(2^{-60}\) and \(2^{-52}/r\) by summing the geometric majorants. The next centers and radii are only proposals. Each continuation starts by evaluating at its proposed center with the preceding certified series. The result is used in (5).

### Frames on parameter rectangles

The five parameter intervals use the binary64 endpoints in the program. The strict exterior margins and the shared internal endpoints cover the physical ranges. On each of the unit \(X\) intervals through 10 the routine prove bisects until both the frame and flux checks succeed, or reports failure at a depth limit. For clarity here is the interpretation of frame.

* Endpoint proposals are only used after the sign checks on opposite sides of (7) or its centered form, including the sign of the displacement from \(c\) and positivity on triangles. This encloses the endpoints by the root characterization above, using limits at \(X=0\).
* Pick a constant \(B_1>0\) on the rectangle by slightly increasing an upper estimate of the endpoint values of \(A_1\) and capping it so \(v^2 B_1\le4\). Only the cap and the ensuing whole-segment checks \(A_1<B_1,\ g>0\) are needed.
* On the center chart integrate from each endpoint to zero by linear subdivision. On the shifted hexagon chart check that zero is between the endpoints and use squared subdivisions to zero. On the unshifted triangle chart go from the lower endpoint to the upper by fourth-power subdivisions. These are fixed fractional positions applied to the interval endpoints, with adjoining panel endpoints shared. On each panel multiply the interval for the integrand of \(v\eta\) by the signed panel length, and add to the previous sum. The hull of the old and new enclosures covers all intermediate partial integrals too, since the enclosure of all integrand values also covers every partial average. Use this hull in (11). Set \(\rho\) to the largest upper endpoint over the panels. Thus (9) holds, and we take precisely this common \(\rho\) in (3). The construction gives a frame (2) on each rectangle with no continuity requirement. For a parameter belonging to a common edge either choice works.
* The factor \(X/v^2=X/(1-e^{-X})\) increases from one. Use endpoint evaluation when separated from zero, intersecting with \(1+X/2\le X/v^2\le1+X/2+X^2/12\). These bounds follow by the series for \(\sinh,\cosh\) in \((X/2)\coth(X/2)\).

### Scalar polynomial and rounding

The routine polytest receives lower bounds on \(D,G,J\), on \(M=4\Omega^2 X/B,\ K_1=(9/4)X/B\), and on \(X\). We require \(J>0\). Replace the maximum in (3) including its prefactor by any of the following affine lower bounds in \(z\).

* Use \(M\).
* Take a tangent of \(K_1(1+X/z)^2\) at a proposed positive point.
* Take a convex combination of these two bounds.

Convexity and monotonicity in \(X\) justify this even when the proposals are inaccurate. Each acceptance is by positive constant coefficient and either nonnegative linear coefficient or negative discriminant on the resulting quadratic. The search for a tangent or a weight need not give an enclosure.

Use IEEE binary64 with round to nearest and no contraction or fast arithmetic. Interval endpoints for elementary arithmetic and square root are widened by \(2^{-49}\) times the larger absolute computed endpoint plus \(2^{-400}\), as in inflate. This covers each individual rounding including rounding the padding and adding it. For example the two final endpoint roundings including a primitive operation cost at most \(4\cdot2^{-53}\) times this magnitude plus \(2^{-1000}\) in the small-number regime. Multiplication uses all four endpoint products and reciprocal checks separation from zero. Square root intersects the input with the nonnegative axis, using nonnegativity of the true argument. The initial elementary bounds for \(X/v^2\) computed directly on \([0,10]\) have extra \(2^{-39}\) padding. Exponentials are computed at \(1/16\) scale by degree 22 Taylor polynomials, with remainder below \(2^{-70}\) for argument at most \(3/4\) in modulus, then squared four times. Noninterval choices of phase boundaries, subdivision points, \(B_1\), Taylor centers and radii, tangents and mixing weights refer to the actual binary64 numbers chosen.

Run from the experiments directory with assertions enabled.

    clang++ -std=c++20 -O3 -ffp-contract=off -Wall -Wextra -Werror \
      -fsanitize=undefined -fno-sanitize-recover=all 18-high.cpp -o /tmp/high18
    /tmp/high18

My run gave 50 successful lines and in the five rows respectively 15957, 43907, 45355, 20559 and 33165 accepted rectangles. This is a candidate certificate for (3). The angular reduction then gives strict positivity since every nonzero coefficient has either a strict favorable comparison, or a strictly positive residual in its adverse region. This argument makes no assertion about the sign below the stated frequency.

