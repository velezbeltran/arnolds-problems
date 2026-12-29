# [1970-6](../../../catalog/1970/1970-6.json) · One low-frequency phase crossing

29 December 2026. **Candidate strengthening of [20-onset](20-onset.md).** In the equal triangular triple on the basic torus, hold fixed
\[
                       \lambda=\omega/\cos\phi .
\]
For every sufficiently small \(\lambda>0\), on any fixed compact phase interval containing \(\phi_c\) in its interior and contained in \([0,\pi/2)\), there is exactly one phase \(\phi_*(\lambda)\) separating strict positivity of the admissible output form on nonzero mean-zero functions from existence of smooth negative harmonic tests. Positivity holds on the lower side, negativity on the upper side. At equality there is a one-dimensional complex nullspace and no negative test. Moreover \(\phi_*(\lambda)\) is continuous and
\[
            \phi_*(\lambda)=\phi_c-
            \frac{\Gamma\cos\phi_c}{\beta}\lambda+o(\lambda)
\]
with the constants of 20-onset. I do not claim monotonicity as \(\lambda\) varies, or a classification at the first transition over all frequencies.

The key point is a uniform twice differentiable reduction in the **phase** parameter. Little-oh control of the sign boundary alone would still allow arbitrarily many alternating signs. We use the threefold characters, resonant output spaces and normalizations of [18-hex-low](18-hex-low.md), [18-phase](18-phase.md) and [18-critical](18-critical.md). Use area averages for all physical forms and norms, in particular the matrix limit (7). Only a fixed neighborhood of \(\phi_c\) will require new comparisons.

## Transporting the parameter

Write \(a=\phi_c,\ l=\cos\phi,\ k=\sin\phi,\ s=H+l,\ x=|s|\), \(P\) for period and \(d=\sqrt3/2\). Fix a small closed phase interval about \(a\), on which all constants in the next sections can depend. Use a reference torus at \(a\). There are maps \(\Phi_\phi\) from reference to current tori, identity at \(a\), with the following properties.

1. They are equivariant under the dihedral symmetries of the three phases and bi-Lipschitz, and vary \(C^2\) in \(W^{1,\infty}\).
2. Regular orbits map to regular orbits, matching \(lP\) exactly in a fixed neighborhood of the graph \(s=0\). Away from that neighborhood \(P\) on the image of an orbit is bounded with two bounded phase derivatives.
3. With angles from corresponding reflection sections, let \(\theta\mapsto b_\phi(\theta)\) be the induced positive angle change, with \(b_\phi(0)=0\). Both \(b_\phi\) and \(b_\phi'\) have bounded first two phase derivatives, with \(b_\phi'\) uniformly positive. On the graph end, writing \(P\) now for reference period,
\[
 \partial_\phi^j (b_\phi-\theta),\quad
 \partial_\phi^j (b_\phi'-1)
                     =O(e^{-cP}),\qquad 0\le j\le2,              \tag{1}
\]
for some \(c>0\). After differentiating once in \(P\) a polynomial bound suffices and holds for these quantities.


Here is a verification. Use the field of [20-transfer](20-transfer.md), now locally near phase \(a\) with no smallness assumption at zero phase. The radial rate \(\rho(s,\phi)\) near the saddle graph is that of keeping \(lP\) fixed. By the logarithmic series in [20-band](20-band.md), on either side
\[
 \rho=-3ks/l+O(x^2(1+|\log x|)).
\]
The error estimate holds also under any fixed finite number of \(s\partial_s,\partial_\phi\) derivatives. Indeed at \(u=s/(4l^3)\), \(d lP/m=A(u,\phi)\log(1/|u|)+B(u,\phi)\) with analytic \(A,B\) equal to 1 and 0 at \(u=0\), respectively, where \(m=3,6\) counts the visits. Thus the logarithmic \(u\) derivative is bounded away from zero there. Near each center take \(\rho=s\,\partial_\phi\log|s_c|\), where \(s_c\) is its moving center value. Interpolate smoothly on the remaining regular bands. With \(u_j=e_j\cdot z-\phi/3,\ S=\sum\sin u_j\), integrate in phase the vector field
\[
 Y=X+J\frac{\nabla H}{v^2},\quad X=\frac{2}{3l}\sum e_j\cos u_j,\quad
 J=\rho+(k+2S/3)s/l,\qquad v=|\nabla H|.
\]
As in 20-transfer the material derivative \(D_\phi=\partial_\phi+Y\cdot\nabla\) gives \(D_\phi s=\rho\). The radial equation is one-dimensional and preserves the families of cells. Near the center the radial distance to the critical value changes by the same factor as that value, and smoothness of the limiting period with parameter follows from the center construction of 18-phase.

We detail regularity at the critical sets. Near a center at distance \(r\) the point is fixed, \(X=O(r),\ v\asymp r,\ J=O(r^2)\) by the choice of \(\rho\), since \(\nabla S\) also vanishes at the center. Thus \(Y=O(r)\) with spatial derivatives of each fixed order \(j\) bounded by \(C_j r^{1-j}\), also after ordinary phase derivatives. These estimates persist under material derivatives by the product rule. Near the graph \(x\le C v^2\), \(|S-3k|\le C v\), and \(v\) is comparable to distance to the vertex near each saddle, by nondegeneracy. Consequently \(J=O(xv)\) and \(\nabla J=O(v^2)\). The state derivatives of \(Y-X\) of order one are \(O(v)\), giving bounded derivatives across the vertices. At the regular arcs \(Y\) is \(C^1\) since \(x^2\log x\) extends \(C^1\) with zero value and derivative, and the linear rate is the same from both sides.


For clarity the graph estimates also hold after up to three material derivatives. One can induct on the number as follows. For smooth quantities vanishing at the moving vertices, such as \(S-3k\) and \(\nabla H\), each material derivative is \(O(v)\) with bounded spatial gradient. This follows by first differentiating along \(\partial_\phi+X\cdot\nabla\), which follows the vertices by direct substitution. All terms involving \(Y-X\) use only its lower material derivatives and their first spatial derivatives after expanding the product rule on the smooth quantities. In particular \(v^{-2}\) and its gradient have bounds \(O(v^{-2}),O(v^{-3})\) under the same derivatives. For a function of \(s,\phi\) only, apply \(\partial_\phi+\rho\partial_s\), preserving the logarithmic estimates above, and take the spatial derivative by \(\nabla s=\nabla H\). Applying these rules to \(J\), then to \(Y-X\), proves the induction, using \(D_\phi\nabla f=\nabla D_\phi f-(\nabla Y)^t\nabla f\) in column notation. In particular the divergence satisfies
\[
 D_\phi^j(\operatorname{div}Y+2k/l)=O(\sqrt x),\qquad
 \nabla D_\phi^j(\operatorname{div}Y+2k/l)=O(1+|\log x|)
                      \quad (0\le j\le2) .                      \tag{2}
\]
Indeed after cancellation as in (7) of 20-transfer, the remaining terms are a radial derivative \(O(x(1+|\log x|))\) and terms bounded by \(O(x/v)\), from \(s\nabla S\cdot\nabla H/v^2\) and \(J\operatorname{div}(\nabla H/v^2)\). A spatial derivative of the latter terms costs \(O(1)\) by the bounds just established and the formula for the divergence in terms of the Hessian and gradient.

These uniform bounds on material derivatives and one spatial derivative give property 1 by the variational equation for the flow on regular regions and integration in phase, with bounded third derivative providing the uniform Taylor remainder. The field is Lipschitz across the critical sets by continuity and the bounded first derivatives. The Jacobian is the exponential of the integral of the divergence. On each reference orbit divide it by its angular mean to get \(b_\phi'\), since the radial rate is angle independent. This proves property 3 by (2), since \(x\) is uniformly exponentially small in \(P\) and \(|Z_P|\) is bounded for reference position \(Z\) at the graph end by [18-hex-period](18-hex-period.md). The angle origin is preserved by reflection.


## Normalizing the resonant zeros

Work on the reference \(H^1\) space of the character \(h(\zeta z)=\zeta h(z)\), with squared norm \(D\) the gradient square. Orbit means vanish. Let \(K_\lambda\) be its closed subspace imposing the required zeros at the reference phase for \(\omega=\lambda\cos a\). The pulled-back spaces impose traces \(T_{n,\phi}=0\) instead, with weights \(b_\phi' e^{in b_\phi}\) in normalized reference angle. All such traces are on fixed orbits at
\(P_n=2\pi n/(\lambda\cos a)\)
for small enough \(\lambda\), by property 2. Only allowed positive orders are used. Suppress cell labels. The trace differences satisfy
\[
       \|T_{n,\phi}-T_{n,a}\|_{C^2_\phi((H^1)^*)}\le C e^{-c'P_n}
                                                                   \tag{3}
\]
with some \(c'>0\), by (1). To justify the use of a polynomial trace bound here, split each resonance into halves from sections to turns and into unit-time pieces. Each piece at distance \(r\) to the nearest vertex capped at a small fixed radius is, after scaling by \(r\), a bounded number of uniformly Lipschitz graphs with time densities bounded in their graph parameter, by the saddle charts of 18-hex-low or 20-band-kernel. Averages of \(|h|^2\) over such a piece are bounded by \(C(1+|\log r|)\|h\|_{H^1}^2\) in integral over time. Indeed the means on successively doubled disks differ by at most a constant times gradient norm on the larger disk by Poincaré. For the square-root logarithm bound use annular means instead on successive doubled annuli with bounded overlap, and Cauchy. The remainder on the piece is controlled by the ordinary trace inequality on the rescaled annulus after subtraction of its mean. Since \(|\log r|=O(1+P_n)\), the normalized trace integral against bounded weights has at most polynomial growth.

As in [18-critical](18-critical.md), choose one smooth scaled bump at a turn on each such orbit, supported in the same cell between the levels at half and twice its critical energy distance. Project to the character and normalize its \(T_{n,a}\) to 1, giving \(g_n\) with \(H^1\) norm \(O(P_n)\). The nonzero bound before normalization follows by taking a fixed nonnegative bump in the scaled turn coordinates with positive time integral on the limiting hyperbola arc. The phase varies by \(O(\lambda)\) there. Projection does not change the allowed trace because rotation is the prescribed cyclic time shift. Supports for different poles do not meet for small \(\lambda\), by logarithmic period growth with bounded constant remainder. Thus
\[
 R_\phi h=h-\sum_n g_n
     \frac{(T_{n,\phi}-T_{n,a})h}{T_{n,\phi}g_n}
\]
maps \(K_\lambda\) isomorphically to the pulled-back constrained space. Indeed the inverse uses the two trace systems interchanged, and the operator differs from identity by \(O_{C^2}(e^{-c''/\lambda})\) by (3), for some \(c''>0\).


## Controlling the form with two derivatives

Write \(Q_\phi\) for pullback of the physical gradient square minus the mass, and \(\mathcal A_{\phi,\lambda}\) for pullback of the output form after the additional substitution by \(R_\phi\). On \(K_\lambda\), in bounded form norm,
\[
                  \mathcal A_{\phi,\lambda}
                        =Q_\phi+O_{C^2_\phi}(\lambda).             \tag{4}
\]
The gradient and mass errors of this substitution have the exponential estimate just proved. For the potential, put \(t=\omega P_{\rm current}/(2\pi)\). After subtraction of mass the angular multiplier is \(t/(n-t)\), including \(-1\) on the absent mean. Its normalized convolution kernel on \(0<u<2\pi\) is
\[
                 -\frac{\pi t e^{it(\pi-u)}}{\sin\pi t}.
\]
This follows by integration against \(e^{inu}\) and agrees as an \(L^2\) Fourier series away from integer \(t\). In the pullback use \(u=b_\phi(\theta)-b_\phi(\theta')\) modulo \(2\pi\), on one fixed branch for almost every pair since the angle map is increasing. The angular measures acquire factors \(b_\phi'\), and the radial measure acquires the orbit average of the Jacobian. The substitution \(R_\phi\) and both its parameter derivatives map into the fixed reference character. The mean remains absent with the changed angular measure by equivariance.

For \(t\le1/2\) add 1 to the kernel, a zero contribution. Then it costs \(O_{C^2_\phi}(\lambda P)\), since the phase derivatives of \(t\) are \(O(\lambda)\) off the graph end and zero on that end. This split is phase independent for small enough \(\lambda\), as \(t\le1/2\) always holds off the graph end. For \(t>1/2\) subtract the term with nearest integer \(j\ge1\). The remainder is bounded, also with two phase derivatives, by \(C(1+t)^4\). Indeed write \(t=j+\delta\) and factor \(t e^{-iju}\). The remaining factor is
\[
 \frac1\delta-\frac{\pi e^{i\delta(\pi-u)}}{\sin\pi\delta},
\]
bounded with derivatives in \(u\) on \(|\delta|\le1/2\) by cancellation at zero. The removed term itself, outside \(|P-P_j|<1\), costs at most \(C(1+P)^4\) including differentiated weights. The integral estimates in these regions follow by Hölder with two \(H^1\)-to-\(L^4\) factors and the exponential tail of the radial measure. In the second region \(P\ge c/\lambda\), so the polynomial loss there still gives exponentially small errors.


On \(|P-P_j|<1\), write \(f_j(P)\) for the coefficient of \(R_\phi h\) with weight \(b_\phi'e^{ij b_\phi}\). It vanishes at \(P_j\), identically for a disallowed order. The zero persists under either phase derivative. Cauchy from the pole on each side and bounded density ratios on unit intervals give
\[
 \int\frac{P_j}{|P-P_j|}|\partial_\phi^i f_j|^2d\mu
           \le C P_j\int|\partial_P\partial_\phi^i f_j|^2d\mu ,
                  \qquad 0\le i\le2 .
\]
The integrals are over this collar. The angular weights with their phase derivatives are bounded uniformly by (1), and after a \(P\) derivative grow at most polynomially in \(P\). When the \(P\) derivative lands on the weight, summing therefore gives an exponentially small estimate by the fourth moment argument above. When it lands on \(R_\phi h\) or its phase derivatives, sum over the disjoint collars and use (5) of 18-hex-period with \(P_j\le C\lambda P^2\) there. This gives \(C\lambda D(h)\). Products and differentiated radial densities satisfy the same estimate by Cauchy. Differentiation in form norm follows by first truncating to bounded \(P\) and passing with two derivatives. In the last estimate the tail \(P>N\) has the improved factor \(C/N\) in place of \(C\lambda\), and on a finite set of collars the trace derivatives are ordinary bounded maps into radial \(H^1\) with the zero imposed. This proves (4).

## Lifting first harmonics

Let \(\mathcal P_\lambda\) be the gradient-orthogonal projection onto \(K_\lambda\). For every reference Lipschitz function \(h\) in this character,
\[
             \|(1-\mathcal P_\lambda)h\|_{H^1}
                         \le C\sqrt\lambda\,\|h\|_{\rm Lip}.        \tag{5}
\]
Here use the sum of supremum and Lipschitz constant. We prove the estimate to avoid an assumption of uniform differentiability of the projection as the poles accumulate. Normalize this sum to one.


In small fixed disks of radius \(r_d\) about each vertex multiply \(h\) by \(F(\xi)\) where \(\xi=(\lambda/d)\log(r_d/r)\) and \(r\) is distance to that vertex. Take \(F=1\) near zero, smooth and supported in \(0\le\xi<B<\pi/24\), with
\[
                       \int_0^B F(\xi)e^{\pm i\xi}\,d\xi=0 .
\]
Two real bumps at distinct interior points allow this choice. The gradient cost of the difference is \(O(\lambda)\) in squared norm, by the log-radius coordinate and the exponentially small support of the change. On each critical edge the weighted integral in time from one vertex to the other, with section time zero and multiplier \(e^{i\lambda\cos(a)t}\), is now \(O(1)\). Indeed near either endpoint the density in \(\log r\) is \(1/(d\cos a)\) in absolute value up to \(O(r)\), and the angle in the weight is \(\pm\xi+O(\lambda)\) by the straight-edge formula. Replace \(h\) by its vertex value up to \(O(r)\) and use the two moments.

Cancel each of these finitely many integrals exactly by adding \(O(\lambda)\) times a fixed smooth bump in \(\xi\in(0,B)\) times a smooth angular bump supported around the chosen ray and equal to one there. This is possible since its weighted integral on that edge is bounded below in modulus by \(c/\lambda\) for a positive radial bump. The squared gradient cost is again \(O(\lambda)\). Project to the character by rotation, preserving the zero integrals. The new function has Lipschitz norm at most \(C e^{dB/\lambda}\) and vanishes below radius \(r_d e^{-dB/\lambda}\) at each vertex.

Every actual resonance now has a trace error \(O(e^{-cP_n})\) for some \(c>0\). To see this compare to the critical edges in section time, stopping when the critical radius reaches half the last cutoff radius. With saddle scale \(q\asymp\exp(-d\cos(a)P_n/(2m))\), the relative displacement there and farther out is at most \(C q^2 e^{2dB/\lambda}\) by the ray charts of 20-band-kernel. The same estimate holds on the ordinary pieces by the normal graph bound. Both curves are inside the zero region on the omitted pieces, by radial monotonicity on the rays and the \(O(q)\) turn bound. Each critical edge integral vanishes with any common section factor. Even multiplying the displacement estimate by the Lipschitz bound leaves exponential decay since \(2\pi n/m\ge\pi/3>3B\). The errors are cancelled exactly by the disjoint normalized bumps \(g_n\), with exponentially small total norm. This proves (5).


## The crossing

Let \(E_\phi:\mathbb C^2\to H^1\) take \((u,v)\) to the pullback of \(uP-i vR\) in the first-harmonic notation of 18-critical. Here \(P\) denotes that harmonic, not period. Its columns and their first two phase derivatives have bounded Lipschitz norms by property 1. Use the fixed complement
\[
                      J_\lambda=K_\lambda\cap E_a^\perp
\]
in reference gradient inner product. By (5), \(K_\lambda\) is the direct sum of \(J_\lambda\) and the two columns of \(\mathcal P_\lambda E_\phi\), with bounded decomposition constants for phases sufficiently near \(a\). On \(J_\lambda\) the form (4) has a uniform positive lower bound in gradient norm by the second spatial eigenvalue and continuity at \(a\). Minimize over this complement at fixed column coordinates to obtain a two-by-two Hermitian matrix \(S_\lambda(\phi)\), **dividing the minimum by \(\lambda\cos\phi\)**. Then
\[
                         \|S_\lambda\|_{C^2_\phi}\le C .          \tag{6}
\]
Indeed \(Q_\phi\) annihilates the columns of \(E_\phi\) in both slots. Thus its restriction to the projected columns involves only the two projection errors, \(O_{C^2}(\sqrt\lambda)\) each by (5). The column-to-complement block costs \(O_{C^2}(\sqrt\lambda)\) and the inverse of the complement block is bounded with both derivatives by coercivity and (4). The Schur complement proves (6) and the minimizing correction has norm \(O(\sqrt\lambda)\) on bounded coordinate sets.

Every sequence tending to zero has a subsequence on which \(S_\lambda\to S\) in \(C^1\) on this smaller closed interval. At every fixed phase there,
\[
 S(\phi)\succeq M(\phi)=
 \begin{pmatrix}
 l(3/(2D_*)-2)&-2k\\
 -2k&l B_r
 \end{pmatrix},
 \quad D_*=\pi^2/12-\pi\sqrt3/24,\quad B_r=2+6/(\pi J),
 \quad J=4\pi/9+\sqrt3/6 .                                       \tag{7}
\]
Use the two independent constraints of 18-hex-low for the minimizing sequence. Their lower-bound argument applies since the physical outputs differ in \(H^1\) by \(O(\sqrt\omega)\) from \(uP-i vR\), the smallness there previously inferred from nonpositivity. Specifically the radial and angular lower costs are \(6l|v|^2/(\pi J)\) and \(3l|u|^2/(2D_*)\). Retain the exact first-harmonic skew term
\(-2l|u|^2+2l|v|^2-4k\Re(\bar u v)\)
from the primitives of 18-critical. The trace costs involve absolute squares only, so no operation taking the absolute value of the mixed term is required.

At \(a\), \(M\) is positive semidefinite of rank one with kernel vector \(q=(1,2\tan(a)/B_r)\). The negative tests of 18-critical at this fixed phase for all small frequencies imply that \(S(a)\) is singular, by (6)–(7). Thus \(S(a)q=0\). Since \(q^*(S-M)q\) is nonnegative with a minimum at \(a\),
\[
                     q^* S'(a)q=q^*M'(a)q=-\beta<0 .
\]
In particular the smaller eigenvalue has derivative \(-\beta/\|q\|^2\), independently of the limit matrix. The other eigenvalue is bounded below away from zero there. Compactness in \(C^1\) now gives a fixed neighborhood of \(a\) on which, for all sufficiently small \(\lambda\), the smaller eigenvalue of \(S_\lambda\) is simple and has derivative at most \(-\beta/(2\|q\|^2)\). Otherwise take a violating sequence of phases tending to \(a\) and use the derivative formula for a simple Hermitian eigenvalue along a converging subsequence. Since the eigenvalue tends to zero at \(a\), it has precisely one zero in this neighborhood. The other characters are strictly positive there for small \(\lambda\) by the strict complementary bounds of 18-hex-low, uniform as in 18-phase.


To extend to the rest of a compact interval, positivity below follows by the uniform low-frequency contradiction in 18-phase. For a sequence above the neighborhood take a limiting phase \(a'>a\) and repeat the bounded reduction (4)–(6) using \(a'\) as reference. The sharp upper construction of 18-hex-low at \(a'\) gives a strictly negative upper bound on the minimum divided by frequency on bounded column coordinates, since it realizes a strictly negative leading coefficient with bounded \(H^1\) outputs. Thus the smaller eigenvalue is bounded above by a negative constant there. By (6) this also holds along the phase sequence. This rules out any further crossing. Negativity of the form gives a smooth negative harmonic test by [18-resonance](18-resonance.md), and the Schur reduction gives the stated nullity at the unique zero.

For continuity of the boundary at fixed sufficiently small positive \(\lambda\), strict positivity at a nearby phase persists for nearby frequencies by the finite-frequency compactness argument in 18-phase. No positive center frequency is nearby for these small parameters. Strict negativity persists by testing a fixed smooth input. Bracketing the unique zero from the two sides gives continuity. Lastly apply the two strict statements of 20-onset at \(\omega=\lambda\cos\phi\), on either side of the claimed linear asymptote. They squeeze \((a-\phi_*(\lambda))/\lambda\) to \(\Gamma\cos(a)/\beta\), as asserted.

