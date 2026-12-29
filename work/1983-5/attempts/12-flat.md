# [1983-5](../../../catalog/1983/1983-5.json) · Thirteen planar rational maxima

29 December 2026. Candidate proof of sharpness for the plane \(R=P+Q^2/D\) with positive definite homogenized quadratic denominator, \(P,Q\) of degrees four and three. This is the planar input needed for the reflected rank-two flag in [12-rational](12-rational.md). The last sections rule out two proposed pairings of this particular construction. They leave other planar inputs, unbounded general quadratic couplings and nonreflected lifts unresolved.

**Scope of the bounded-coupling exclusion.** For the original reflected lift defined below, use the \(x+3y\) matching with \(B(e)<0\), sufficiently large fixed \(m\), \(\delta\downarrow0\), \(\nu\to0\), \(S=\tau/\nu=o(\delta^n)\) for every fixed \(n\), and subsequent generic changes negligible in the indicated charts. No bounded sequence of quadratic couplings \(U+Vw\) can give 38 strict maxima along this sequence. The proof separates limiting cubics \(g\) by their degrees and by \(g(-1)\). For the triple root at zero use [15-remote](../proofs/15-remote.md) when the limiting gate vanishes through quadratic order, in place of the optional first rescaling below. The transverse-square argument uses [15-double-line](../proofs/15-double-line.md). At the pole \(g(-1)=0\), use [15-conic](../proofs/15-conic.md) for the nonvertical constant branch and the section “No vertical stationary line at the pole” for the vertical one. In the two nonvertical exceptions there the limiting axis gate is the same positive constant \(C\). Thus the projective reduction for linear \(g\) gives at most two negative-gate escapes in mixed directions, regardless of whether the reduced unit is constant. The pure \(w\) escape exclusion in that same section applies to both branches. These are the escape bounds needed by the residual count of 15-conic.

## The two outside maxima

Use coordinates \(X=(u,v)\), \(e=(\sqrt{.98},\sqrt{.02})\), and put
\[
 \ell=2\sqrt{1-\delta}\, e\cdot X,\quad D=1+\ell+|X|^2,\quad
 d=|X|^2-\ell^2/4,\quad q=u^2+m v^2 .
\]
For sufficiently small fixed \(\delta>0\), then sufficiently large \(m\), the height
\[
 R_*=-q^2d/D=-q^2+(1+\ell/2)^2 q^2/D
\]
has two separated Morse maxima away from zero.

First set \(v=w/\sqrt m\). The limit at large \(m\) is a positive constant times
\(-u^2(u^2+w^2)^2/(1+a u+u^2)\), \(a=2\sqrt{.98(1-\delta)}\).
On \(w=0\) the derivative has two simple negative zeros from \(6+5a u+4u^2\), since \(a^2>96/25\), and one gives a maximum. Its \(w\) curvature is strictly negative and the mixed entry zero.

For the other maximum divide by \(m^2\). The large-\(m\) limit is \(-v^4 d/D\). At \(\delta=0\), on \(X=t e\) near \(t=-3/2\) this has zero value and strictly negative normal curvature. Eliminate the normal variable. After dividing by \(\delta\) the limit of the reduced height is
\(-e_2^4 t^6/(1+t)^2\), by differentiating at the stationary graph. It has a Morse maximum at \(-3/2\). This proves the second assertion in the stated order of choices and with \(v\) bounded away from zero.

## Matching a quintic

Use the particular eight-maximum quintic \(f\) of [00-eight](../proofs/00-eight.md). Its top \(B\), ignoring a positive factor, in \(t=x/y\) has ascending coefficients
\[
 (64761116,1456736600,13794102582,2107455173,4657688,-11840423).
\]
A conjugate root pair gives the homogeneous positive quadratic \(q_0\) with
\(q_0(t,1)=|t-z|^2\), \(|z-(-7.772+3.322i)|<.001\).
Indeed, for the displayed polynomial divided by \(10^7\), at that center the absolute value is below 8, the derivative modulus exceeds 13000, and derivatives two through five have moduli below 10000 by substitution. The linear term dominates all others on the indicated circle.

Take a real linear identification of \((x,y)\) with \(X\) carrying \(q\) to \(q_0\). We can arrange that \(d\), up to positive factor, approaches \((x+2y)^2\) as \(m\to\infty\). Indeed the matrix in the coordinates \(u,\sqrt m v\) tends to \(\operatorname{diag}(1-.98(1-\delta),0)\), and the isometry identifying \(q,q_0\) allows arbitrary rotation. Write \(B=q C\) in the \(X\) coordinates, restoring the actual leading coefficient of \(f\).

For large \(m\) the positive-direction angular profile
\[
 \frac{C^6}{d^5 q^4}=\frac{B^6}{d^5 q^{10}}
\]
has three distinct strict positive peaks. In the limit \(d=(t+2)^2\), a half logarithmic derivative is
\[
 3 B'/B-5/(t+2)-5 q_0'/q_0 .
\]
Its signs at \(-10,-6,-3,-1,1,6\) are \(+,-,+,-,+,-\), by substituting the displayed coefficients and the .001 root enclosure. They persist for finite large \(m\), proving the assertion by maximizing on the three intervals. The functions are analytic and nonconstant, so each selected peak is isolated.

Thus \(f-\nu d q^2\) has eleven strict maxima for small positive \(\nu\). Eight persist from \(f\). In the chart rescaled by \(1/\nu\) the limit after multiplication by \(\nu^5\) is \(B-d q^2\). On any direction where \(B\ne0\) the nonzero radial optimum is \(5B/(6d q^2)\) in signed radius, with strictly negative curvature. Its value is a positive constant times the angular profile. The three strict peak witnesses persist as strict boundary gaps.

## The rational height

Fix these data. For small \(\tau>0\) set
\[
 P=-q^2+\tau^6(f-B)(X/\tau)/\nu,\qquad
 Q=(1+\ell/2)q+\tau C/(2\nu).
\]
The height \(P+Q^2/D\) tends to \(R_*\) on fixed compact sets. In the chart \(X=\tau Z\), after multiplication by \(\nu/\tau^6\), it tends to \(f(Z)-\nu d(Z)q(Z)^2\) by expansion. Thus the two remote and eleven inner witnesses coexist. An arbitrarily small generic change of the coefficients gives thirteen Morse maxima. The complex count 25 and saturation by the one-maximum escape of [12-rational](12-rational.md) imply that all stationary points are real and the other twelve are saddles.

## Transfer to the four-variable target

The same two outside maxima allow a sufficient ternary problem. Choose \(q(X,Y)>0\) definite homogeneous quadratic in \(X=(u,v),Y\) and \(d(X)\) positive definite. Write \(q_{\rm red}(X)=\min_Y q(X,Y)\). Suppose \(d\) has sufficiently large eigenvalue ratio relative to \(q_{\rm red}\). Put
\[
 T(X,Y)=-d(X)q(X,Y)^2+q(X,Y)C(X,Y)+P(X,Y)
\]
where \(C\) is a homogeneous cubic without \(Y^3\), and \(P\) has degree at most four. Write \(q(0,Y)=bY^2,\ [Y^2] C=A\cdot X\) and require
\[
 [Y^4]P+\tfrac14 A^t d^{-1} A <0
\]
where \(d^{-1}\) denotes the inverse matrix. Then \(T\) has at most **36 strict local maxima**, and attaining 36 suffices for 41 maxima of a four-variable quartic.

Indeed shear \(Y\) by a linear form of \(X\) so \(q=q_{\rm red}+bY^2\). Neither \(A\) nor the required coefficient of \(P\) changes. Use the first construction of this note to match \(q_{\rm red}\) and \(d\). For fixed small \(\delta\), the eigenvalue ratio of the constructed \(d\) relative to the constructed \(q\) is continuous in \(m\) and tends to infinity, so every large enough ratio occurs. An overall positive multiple of the height can absorb a scalar on \(d\); explicitly, if the model gives \(d_{\rm model}=\lambda d\) after identifying the two quadratic \(q_{\rm red}\)'s, replace \(T,C,P\) by \(\lambda T,\lambda C,\lambda P\). The sign inequality persists. Hence use \(D=1+\ell+|X|^2,\ d=|X|^2-\ell^2/4\) as before.

Take the rational input
\[
 R_\tau=-q^2+\tau^6 P(X/\tau,Y/\tau)
          +\frac{[(1+\ell/2)q+\tau C/2]^2}{D}.
\]
In the inner chart scaled by \(\tau\) the height divided by \(\tau^6\) tends smoothly to \(T\). On fixed compact sets away from the cluster the limiting two planar maxima at \(Y=0\) gain a negative \(Y\) direction by \(b>0\). Thus every finite collection of maximum witnesses supplies two more. On translating \(X\) to the center of the denominator, the quadratic lift coefficient satisfies
\[
 p=b^2-\tau^2[Y^4]P,\qquad a=bL/2+\tau A/2,\qquad \ell=L\cdot X.
\]
Consequently \(p>|a|^2\) for small \(\tau\) since \(|L|<2\). The [three-peak escape](12-rational.md) supplies three more maxima. The stricter inequality on \([Y^4]P\) is useful for coercivity but is not required for the transfer itself. In fact it is necessary for saturation: the limiting coefficient of \(Y^4\) in \(T\) at fixed \(X\) is \(-b^2d+bA\cdot X+[Y^4]P\). Its maximum is the displayed expression. If strictly positive at some \(X\), the corresponding coefficient at \(\tau X\) for \(R_\tau\) divided by \(\tau^2\) is also positive for small \(\tau\), contradicting the necessary strictness of the rational input. Equality can be excluded by first increasing \([Y^4]P\) slightly while preserving the compact witnesses.

This transfer does not construct the 36 maxima. One candidate special case is
\[
 T=P_4(X)+2(Y^2+q_0(X))Q_3(X)-D_0(X)(Y^2+q_0(X))^2,
\]
where \(q_0,D_0\) are quadratics with positive definite quadratic parts and \(D_0>0\); the subscripts on \(P_4,Q_3\) bound degrees. The leading \(q\) is \(Y^2+(q_0)_2\). The degree-five terms are divisible by \(q\), with the term from the linear part of \(D_0\) contributing a multiple of \(q^2\). Thus this has the required form. The coefficient of \(Y^4\) as a function of \(X\) equals \(-D_0(X)\), giving the strict inequality. On \(Y\ne0\), completion of the square gives the planar rational height \(P_4+Q_3^2/D_0\), with two maxima per maximum where \(Q_3/D_0>q_0\). On \(Y=0\) the planar sextic is \(P_4+2q_0Q_3-D_0 q_0^2\) with maxima lifting where \(Q_3/D_0<q_0\). Thus thirteen pairs and ten more would suffice. The activity signs and the simultaneous planar counts remain the obstacle.

### A barrier for pairing these examples

For the last special case write
\[
 R_1=P_4+Q_3^2/D_0,\qquad H=Q_3/D_0-q_0,\qquad R_0=R_1-D_0 H^2.
\]
The following argument supposes the thirteen pairs and ten additional strict maxima are achieved, with \(R_1\) strictly negative in its fourth part on every real direction. It shows that the exterior and interior maxima of the present construction cannot be paired using a fixed \(q_0\) as the pole approaches the real plane.

After arbitrary small generic perturbations preserving the witnesses, \(R_1\) has 25 real Morse critical points and \(H>0\) at all of them. Here are details for the sign assertion. The polynomial \(T\) is proper downwards: it is \(R_1-D_0(Y^2-H)^2\). At \(Y=0\) it gives the stationary points of \(R_0\), and elsewhere at most two lifts of each stationary point of \(R_1\). We may count these over the complex numbers with \(D_0Q_3=0\) cases checked separately. The rational lift with auxiliary \(t\) has 25 simple finite points avoiding \(D_0=0\) by the generic calculation in 12-rational; this excludes any extra points with \(D_0=Q_3=0\) since \(t=Y^2+q_0\) would be a stationary lift. Also \(R_0\) has at most 21 finite critical points. Indeed its degree-six top \(-(D_0)_2(q_0)_2^2\) has two distinct double roots, and the degree-five term vanishes at both. At each root the homogenized gradient intersection has multiplicity at least two: the columns of the linearization in the angular and homogenizing directions are both perpendicular to the radial vector by Euler's identity. The affine points are simple generically by varying the linear part of \(P_4\); the top has only finitely many projective zeros. Genericity also avoids \(H=0\) at the 25 rational points by varying the constant term of \(q_0\).

Thus 71 is the finite bound for the full critical set. In the reflected target these 36 maxima require 35 more stationary points, all of index two. This forces all the \(R_1\) lifts to be real, all the \(R_0\) points real with index one or two, and precisely one maximum of \(R_0\) with \(H>0\) since \(R_0\) has eleven maxima by Euler characteristic. No saddle can have \(H>0\).

**Superlevel condition.** At any level \(c\), at most one connected component \(U\) of \(R_1>c\) can contain a point with either \(H\le0\) or \(R_0>c\). Indeed if \(U\) meets \(H\le0\), maximize \(R_1\) on \(\overline U\cap\{H\le0\}\). This maximum lies in \(U\) on \(H=0\) with nonzero gradient, since every stationary point is in \(H>0\). The function \(R_0\) agrees there to first order and consequently takes strictly larger values in \(U\). Since \(R_0\le R_1\), maximizing \(R_0\) on \(\overline U\) gives an interior maximum in \(H>0\). The same conclusion is immediate if \(U\) lies entirely in \(H>0\) and contains a point with \(R_0>c\). The single available maximum proves the condition.

Use the examples of the first construction with \(m\) fixed sufficiently large, \(\delta\downarrow0\), and subsequent scales sufficiently small. This order also works: the first maximum persists uniformly for small \(\delta\) by the simple roots at \(\delta=0\) after the \(m\) rescaling. For the second use normal elimination directly at fixed \(m\) near \(X=-3e/2\), replacing the factor \(e_2^4\) by \(q(e)^2\). The angular form approaches a square as \(\delta\downarrow0\). The choices apply to either overall sign of \(Q_3\).

No pairing is possible if the coefficients of \(q_0\) stay bounded and \((q_0)_2(e)\) stays bounded below by a positive constant. Pass to a convergent subsequence of these quadratics. On the separating line \(1+\ell/2=0\) the limiting profile for fixed \(\delta\) is \(-q^2\le-1\) since \(m\ge1\), so a level such as \(-1/2\) separates the two sides. This remains true for sufficiently small subsequent perturbations: for fixed \(\delta\) the rational fourth part is strictly negative uniformly on the unit circle, hence there is uniform decay at infinity under small perturbations. But at each fixed \(t\ne-1\), on \(X=t e\) the profile tends to zero as \(\delta\downarrow0\) and \(Q_3/D_0\) tends to \(\pm q(e)t^2/(1+t)\). Take one large fixed positive \(t\) and one large fixed negative \(t\). Both have \(H<0\) by the quadratic lower bound against this linear growth. Thus there are two forbidden components, with strict margins. The argument survives the generic perturbations above. This leaves degenerating or unbounded choices of the reflecting quadratic and other, nonpaired lifts.

### Excluding even varying quadratic gates for this order of scales

In fact in the preceding fixed large \(m\), small \(\delta\) order, no positive-top quadratic \(q_0\) works, even with arbitrary dependence on the scales. This concerns the **specific** pair involving the 21-point plane sextic. It does not exclude other lifts of the thirteen-maximum example.

Suppose otherwise along a sequence \(\delta\downarrow0\) with the subsequent perturbations sufficiently small. Use \(P_4\to-q^2,\ Q_3\to\pm (1+e\cdot X)q,\ D_0\to|X+e|^2\), the separated witness limits and inner estimates specified below, and the strict radial decrease of \(R_1\) on \(|X|\ge4\). For each fixed \(\delta\) this decrease holds before the last perturbations since the radial derivative has the sign of
\(-[6+5\ell+4|X|^2]\).
It holds afterwards by compactness including radial infinity on dividing the derivative by the cube of the radius, taking the later scales small enough for each \(\delta\). Thus the order statement follows by choosing the perturbations and witness errors to tend to zero subject to these open bounds. We may make the generic perturbations used in the superlevel argument.

Use orthonormal coordinates \(t,v\) along \(e\) and perpendicular to it. Include the overall sign choice by writing
\[
 Q_3\to (1+t)q_*,\qquad q_* = K t^2+2Rtv+Wv^2=\pm q .
\]
In particular \(K\ne0,\ R\ne0,\ KW>R^2\), since both components of \(e\) are nonzero and \(m\ne1\). Write \(q_0=B[X]+g\cdot X+c_0\) with \(B\) positive definite. All these gate coefficients are allowed to vary. At least one \(R_1\) critical point tends to each of \(X=0\), \(X=-3e/2\), and a point off the \(t\)-axis different from \(-e\), by the principal cluster and the two exterior constructions. For the last, use the first, \(w\)-scaled maximum, which at \(\delta=0\) has nonzero transverse coordinate for all sufficiently large fixed \(m\), since its unscaled limit as \(m\to\infty\) is nonzero on the original \(u\)-axis. Each of the three has \(H>0\).

#### Escape of a negative-gate critical point

At an escaping real stationary point of \(R_0\) with \(H<0\), write \(r=|X|\) and \(\theta=X/r\). Radial differentiation of \(R_0=R_1-D_0H^2\) gives \(H_r>0\) and
\[
 0<-(R_1)_r\le 2D_0|H| H_r,\qquad
 H-rH_r=r^2 B[\theta]-c_0+J(\theta)+O(1/r)<0.
\]
Here \(J\) is the degree-zero coefficient of the expansion of \(Q_3/D_0\) on rays, uniformly bounded with convergent coefficients since the quadratic part of \(D_0\) tends to the identity. In particular \(c_0\) cannot tend to minus infinity.

If the gate coefficients are bounded, pass to subsequential limits, denoted by the same letters. Then \(r^2B[\theta]\) along the sequence is bounded, as are \(|H|\) and \(rH_r\). Hence \((R_1)_r/r^3\to0\), requiring \(\theta\to\pm e\) after a subsequence by the limiting fourth term \(-q_*^2 v^2/|X|^2\). From \(H/r\to0\) we obtain \(s=g\cdot e=K\), since the limiting linear growth of \(Q_3/D_0\) on this axis is \(Kt\). Also \(J(\pm e)\to-K\) by \(Kt^2/(1+t)\). But \(H>0\) at the selected stationary points gives \(c_0\le0\) and \(c_0-3s/2\le-9K/2\), using \(B\ge0\). These imply \(-K-c_0>0\) for both signs of \(K\) when \(s=K\). This contradicts the second inequality. Thus in the bounded case all twenty negative-gate stationary points stay bounded.

#### Bounded gate coefficients

At each fixed \(t\ne-1\) the limit along \(te\) has \(R_1=0\) and \(Q_3/D_0=Kt^2/(1+t)\). Close to \(-1\) on one side this ratio tends to minus infinity. On that side choose a fixed \(t\) so that \(H<0\) strictly in the limit. The other side, separated by the level barrier above, therefore has limiting \(H\ge0\) at every fixed \(t\) there. For \(K>0\) this other side extends to positive infinity, and for \(K<0\) it extends to negative infinity. Comparing the quadratic gate with the displayed ratio gives
\[
 B[e]=0,\qquad K(K-s)\ge0.
\]
Thus the limiting gate is \(s t+a(v)\) with \(a(v)=A v^2+bv+c_0,\ A\ge0\), and the limiting plane height is
\[
 G=-[q_*-(1+t)(s t+a(v))]^2-v^2(s t+a(v))^2 .
\]
We show that its gradient has finitely many affine complex zeros and their total multiplicity is less than twenty. This contradicts persistence of the twenty bounded zeros above, by conservation of local multiplicity.

First let \(s\ne K,\ A>0\). Any common irreducible gradient curve has constant polynomial value, since the derivative vanishes on its smooth part. Its square divides the polynomial minus that value, by differentiation in characteristic zero. The leading form of \(G\) is \(-A^2(t^2+v^2)v^4\), so the curve's highest part must be a power of \(v\). But \(G\) as a polynomial of \(t\) has constant nonzero leading coefficient \(-(K-s)^2\). Each factor of positive degree must then have constant nonzero leading coefficient in \(t\), incompatible with a highest homogeneous part which is a positive power of \(v\).

If \(s\ne K,\ A=0\), the top quartic up to sign factors into
\(q_*-(t\pm i v)(s t+bv)\).
A common zero of these binary quadratics requires \(v=0\) or \(s t+bv=0\), impossible by \(s\ne K\) and definiteness unless \(s=b=0\). Neither quadratic has a repeated root: the discriminant would give
\[
 b(2K-s)=2Rs,\qquad (2R-b)^2-s^2=4(K-s)W.
\]
But \(4R^2(K-s)/(2K-s)^2<W\) if \(K>0\), with the inequality reversed for \(K<0\), by \((2K-s)^2\ge4K(K-s)>0\) and \(KW>R^2\). Substituting \(b\) yields a contradiction in either case. For \(s=b=0,\ c_0\ne0\) the \(t\) derivative forces \(q_*=c_0(1+t)\) or \((q_*)_t=c_0\). The \(v\) derivative then leaves finitely many points, since on the second line its cubic leading term is nonzero by definiteness.

For \(K<0,\ s=b=c_0=0\) one must use a local argument instead. Near zero the function \(H\) has Hessian uniformly negative definite by the negative sign of \(q_*\) and convexity of the gate. In the exceptional case that still needs exclusion, \(s=b=c_0=0\), its local maximizer \(p\) tends to zero. Let \(M=H(p)\) for the sequence. There are two inner \(R_1\) critical points with norm bounded by \(C\tau\), mutual distance at least \(c\tau\), and \(H>0\). Here constants may depend on the previously fixed scales. To use uniform estimates one may choose the angular identification continuously for small \(\delta\), and fix the quintic and a sufficiently small \(\nu\) independently of \(\delta\) for the eight innermost maxima, by smooth persistence there. The additional angular peaks and witness error bounds may require taking \(\nu\) smaller as \(\delta\) decreases. In that case impose \(\tau/\nu\to0\) and use the same two innermost points from the quintic. The coordinate change and its inverse are bounded at fixed \(m\). Hence \(M\gtrsim\tau^2\) and \(|p|\lesssim\sqrt M\) by strict concavity, and \(H=0\) bounds a positive cap about \(p\) inside a ball of radius \(O(\sqrt M)\). On this ball \(R_1=O(M^3+\tau M^{5/2}/\nu+\tau^2 M^2/\nu^2)=o(M^2)\) by the construction, taking generic perturbations negligible even on the \(\tau\) scale. At the center \(R_0=R_1-D_0 M^2\), strictly below every boundary value. This forces a minimum, impossible. For \(K>0\), \(s=b=c_0=0\) was already excluded by the inequality at \(-3e/2\).

Finally if \(s=K\), write
\(p=2Rv-K-a,\ j=Wv^2-a\). Then
\[
 G=-(p t+j)^2-v^2(K t+a)^2.
\]
Here \(p(0)=-K-c_0>0\) as in the escape argument. A nonvertical stationary curve is impossible: elimination of \(t\) gives the nonconstant function
\(-v^2(p a-K j)^2/(p^2+K^2 v^2)\).
It is nonconstant since it vanishes at zero and \(pa-Kj=-K q_*(-a/K,v)\) is not identically zero by definiteness. A vertical stationary line \(v=v_0\) requires a double root of \(p^2+K^2v^2\) and \(p j+K v^2a=0\). As \(p(0)>0\) this forces a double root of one of \(p\pm i K v\). By the quadratic discriminant \(A>0,\ b=2R,\ v_0\) is purely imaginary nonzero, and \(p(v_0)=2p(0)\). But \(j=(p/K)a\) there, so comparison of imaginary parts using \(R\ne0\) gives \(2p(0)=-K\). This would require \(K<0,\ c_0=-K/2>0\), impossible.

For the resulting finite systems the total affine count is at most nine if \(A=0\). If \(A>0\), the degree-five homogenized derivatives have multiplicity at least six at the pure \(t\) point. Indeed in the \(t=1\) chart put weight one on \(v\) and weight two on the homogenizing coordinate \(w\). The homogenized \(G\) starts at weight at least four, as both \(w q_*-(w+t)(s t w+A v^2+b v w+c_0 w^2)\) and \(v(s t w+A v^2+b v w+c_0 w^2)\) start at weight at least two. The two equations thus start at weights at least three and four. Replacing \(w\) by \(z^2\) gives ordinary orders at least three and four, hence local intersection number at least twelve, and the substitution doubles multiplicity by freeness of rank two. This leaves \(25-6=19\) or fewer finite points. Local intersection counts apply as there is no common component, including at infinity. This contradicts the twenty bounded points.

#### Unbounded gate coefficients

Let \(M\) be the maximum of the norms of the three coefficient blocks of \(q_0\), with \(M\to\infty\), and take a limit \(q_0/M\to U\ne0\). The three selected points give \(U\le0\) at their limits. Write \(c=(-1,0)\). Then \(U(c)\le0\) by convexity, and
\[
 R_0/M^2\longrightarrow -|X-c|^2 U(X)^2 .
\]
If \(U\) is constant negative, \(c_0\to-\infty\), so all twenty negative-gate stationary points stay bounded by the escape inequality, impossible since the limiting quadratic has only one simple stationary point.

If \(U(c)<0\) and \(U\) is nonconstant, it has a positive value somewhere by convexity on the whole plane. Take a small fixed circle about \(c\) on which \(U<0\). There \(H>0\) for sufficiently large indices and \(R_0\) is bounded above by \(-\epsilon M^2\) for some fixed \(\epsilon>0\). Inside, \(R_0(c)/M^2\to0\). Outside, there is a fixed point with \(H<0\) and \(R_1\) bounded below independently of \(M\). Both sides must supply a positive-gate maximum of \(R_0\). Indeed if \(H>0\) throughout the inside, maximize \(R_0\) there. Otherwise, or for the exterior, maximize \(R_1\) on \(H\le0\) on the given side. The maximum is away from the separating circle, has \(H=0\) and admits strict increase of \(R_0\) as in the superlevel argument. It exceeds the boundary maximum of \(R_0\), by the indicated exterior test or, inside, since \(R_1\) at any \(H\le0\) point need not itself give that comparison but \(R_0(c)\) already does. More explicitly, the larger of \(R_0(c)\) and the strictly increased value suffices inside. The resulting interior maximum of \(R_0\) beats every point with \(H\le0\). This contradicts uniqueness.

It remains that \(U(c)=0\). By convexity and the two endpoint inequalities, \(U\) vanishes on the entire \(t\)-axis. Therefore \(U=A v^2+bv\) with \(A\ge0\), and \(b\ne0\) by the third off-axis point. If \(A>0\), the limiting scaled height has a simple stationary point at \(t=-1,\ v=-2b/(3A)\), by differentiating \(-v^4(Av+b)^2\) and noting the strictly negative \(t\) curvature. There \(U<0\), so it persists with \(H>0\) and strictly negative scaled value, whereas \(R_0(0)/M^2\to0\). This is impossible since the sole positive-gate stationary point must be global. To see globality, maximize \(R_1\) on \(H\le0\) and use the same agreement of first derivatives at the boundary.

Finally let \(A=0\) and set \(N=|g|\to\infty,\ r=N/\|B\|\to\infty\). In \(X=r Z\) pass to limits \(g/N\to h,\ B/\|B\|\to C\). Thus \(C\ge0\) is nonzero and \(|h|=1\). We have
\[
 \frac{q_0(rZ)}{rN}\longrightarrow V=Z^t C Z+h\cdot Z,\qquad
 \frac{R_0(rZ)}{r^4 N^2}\longrightarrow -|Z|^2 V^2 .
\]
At a real point \(Z\ne0\), \(H(rZ)/(rN)\to -V(Z)\).

The limiting polynomial has an isolated complex stationary point off \((Z\cdot Z)V=0\), with \(V<0\) if real. To prove it diagonalize \(C\) with eigenvalues \(\gamma_j\ge0\). The equations are
\[
 (\lambda I-2C)Z=h,\qquad
 3 Z^t C Z+2 h\cdot Z=0,\qquad \lambda=-V/(Z\cdot Z),
\]
the last relation following from the first two. If \(h\) is an eigenvector of positive eigenvalue \(\gamma\), take \(Z=-2h/(3\gamma)\). If \(h\) spans the kernel, use coordinates \(C=\operatorname{diag}(\gamma,0), h=(0,1)\). Set \(\lambda=2\gamma,\ Z_2=1/(2\gamma),\ Z_1^2=-1/(3\gamma^2)\). In both cases the systems are finite off the indicated divisor: at a pole of the linear inverse the remaining quadratic fixes the free coordinate up to sign, and away from poles substitution gives a nonzero rational equation.

Otherwise the eigenvalues are distinct and both components of \(h\) nonzero. The rational equation is
\[
 \sum_j h_j^2\frac{2\lambda-\gamma_j}{(\lambda-2\gamma_j)^2}=0.
\]
It has at least one finite zero, as it has a double pole at each positive eigenvalue doubled and a simple pole for a zero eigenvalue, and vanishes to order only one at infinity. Zero itself is not a root. An isotropic solution would require \(Z^t C Z=0\) as well by the equations, impossible for distinct eigenvalues. At any real solution the radial equation gives \(V=-Z^t C Z/2<0\), with strictness also following from \(\lambda\ne0\). This proves the claim in every case.

Local intersection conservation now gives either nonreal stationary points of \(R_0\), or positive-gate stationary points with scaled value bounded strictly below zero. The latter cannot be global since the origin has scaled value tending to zero. This completes the exclusion of unbounded gates.

## A generic obstruction for a quadratic reflection in the original lift

This section concerns a different pair, with a shared auxiliary variable \(w\) in the ternary lifts. It complements [00-tilt](00-tilt.md), which excludes **all** affine couplings for its prescribed scales. The obstruction here permits quadratic couplings but has exceptions on the limiting data.

Fix \(m\) sufficiently large and then take \(\delta\downarrow0\) as above. Use
\[
 G_1=P_4(X)+2w Q_3(X)-D_0(X)w^2,\qquad
 H=U(X)+V(X)w,\qquad
 F=G_1-(Y^2-H)^2,\qquad G_0=G_1-H^2
\]
with \(U,V\) of degrees at most two and one. Assume their coefficients have finite limits and use the same letters for those limits in statements about the limit. Take \(P_4,Q_3,D_0\) from the present thirteen-maximum construction with subsequent perturbations small enough to be \(o(\delta)\) in coefficients relative to \(-q^2,\pm(1+\ell/2)q,D\). In the coordinates \(X=te+v e^\perp\) write \(q_*=\pm q,\ K=q_*(e)\). Define the real cubic
\[
 g(t)=(1+t)U(te)+K t^2 V(te).
\]
If \(g\) has degree three, is square-free and has no zero at \(-1,-3/2,0\), then the lift cannot have 38 strict maxima for all sufficiently advanced indices. The condition thus covers a generic fixed quadratic coupling.

To check the count, the \(w^2\) coefficient in \(F\) is \(-(D_0+V^2)\). Its negative has positive definite homogenization. After completing its quadratic part in \(X\) to the identity, the vector coefficient of \(wY^2\) divided by two has squared norm less than one: for quadratic-part matrix \(M>0\) of \(D_0\) and slope \(l\) of \(V\) this norm is \(l^t(M+ll^t)^{-1}l<1\). Thus the rank-two escape applies. Both \(G_i\) have strictly negative leading forms off pure \(w\), since this holds for \(G_1\) in this order and a square is subtracted. As in 12-rational, for each fixed nonzero \(H\) a generic perturbation of \(P_4,Q_3\) suffices to give the 25-point count on both planes. For \(G_0\) simply replace \(P_4,Q_3,D_0\) by \(P_4-U^2,Q_3-UV,D_0+V^2\); freeness of the numerator polynomials is unchanged. Avoid \(H=0\) on the first stationary list as there. Thus saturation requires all these critical points real, all of \(G_1\) with \(H>0\), and just one of \(G_0\) with \(H>0\). The superlevel condition applies verbatim on the planar envelopes
\[
 R_1=P_4+Q_3^2/D_0,\quad R_0=R_1-\frac{D_0}{D_0+V^2} h^2,
 \qquad h=U+V Q_3/D_0 .
\]
Indeed the sign on the second plane is that of \(h\), since the value of \(H\) on the maximizing \(w\) there is \(D_0h/(D_0+V^2)\).

In the limit \(R_1=-q_*^2 v^2/[(1+t)^2+v^2]\). All roots of \(g\) must be real. Otherwise take a nonreal root \(t_0\) and work in three variables over the complex numbers. At \(v=0,\ w=Kt_0^2/(1+t_0)\), \(G_1\) is stationary and its Hessian has rank two with kernel tangent to the stationary curve so parameterized, since the \(w\) block is nonzero and the reduced \(v\) curvature is nonzero. Along the curve \(H=g(t)/(1+t)\) has a simple zero, hence \(G_0\) is stationary with invertible Hessian. This contradicts reality by persistence, even if \(D_0+V^2\) vanishes at that complex point.

On either side of \(-1\), \(h\) on the \(t\)-axis tends to \(g(t)/(1+t)\). It therefore has negative limiting values arbitrarily close to \(-1\) on one side. The superlevel barrier at \(-1/2\) forces all three simple roots to be on that same side: a simple root on the other gives negative values there too. The limiting sign at the marked point on that side, either \(t_*=-3/2\) or \(t_*=0\), is positive by the selected \(G_1\) maxima. Thus at least two of the three roots are entries into a positive interval in the direction toward \(t_*\). In fact, starting at the pole \(-1\) and going toward the infinite end, either one or three roots precede \(t_*\), and the stated count follows from alternation.

Each such entry forces a positive-\(H\) stationary point of \(G_0\). To see the sign, use coordinates \(t,h\) only after eliminating the transverse variable as follows. Near each selected root \(r\) the transverse \(v\)-curvature of \(R_1\) is strictly negative. Its reduced maximum \(J(t)\) is
\[
 J(t)=-\delta K^2 t^6/(1+t)^2+o(\delta)
\]
in the smooth topology, by first variation at \(v=0\). Its derivative has sign toward \(t_*\) there. At the maximizing graph put \(\eta(t)=h(t,v_1(t))\). Eliminating \(v\) instead in \(R_0\) gives \(J(t)-W(t)\eta(t)^2\), with \(W\) smooth and uniformly positive, and \(h(t,v_0(t))\) has the sign of \(\eta(t)\). Indeed in \(y=v-v_1(t)\) write \(R_1=J-Ay^2,\ h=\eta+C y,\ R_0=J-Ay^2-B(\eta+C y)^2\) with \(A,B>0\) smooth and \(C\) smooth. Treat \(\eta\) temporarily as an independent parameter. At \(\eta=0\) the normal Hessian is negative and the eliminated loss has quadratic coefficient \(AB/(A+BC^2)>0\), while \(h\) after elimination has linear coefficient \(A/(A+BC^2)>0\). This proves both assertions. The stationary point near the simple zero persists by the negative second derivative of the limiting reduced height. There
\[
 J'=(2W\eta'+W'\eta)\eta.
\]
The bracket has the sign of the limiting \(h\) derivative, namely toward \(t_*\) for either entry. Hence \(\eta>0\). The two required points contradict uniqueness.

### Multiple cubic roots away from the two marked positions

In fact square-freeness can be dropped in that statement. A nonreal root is necessarily simple. A real double root on the other side of the pole still contradicts the superlevel condition, since \(R_0\) there tends to zero. Thus all cubic roots lie on one side. There is now either a double root with the remaining simple root an entry toward \(t_*\), or a triple root which is itself an entry.

Near a repeated root of multiplicity \(k=2,3\) eliminate the transverse coordinate as above and absorb \(\sqrt W\) into \(\eta\), obtaining \(J-\eta^2\). In the limit \(\eta\) has multiplicity \(k\); all these reductions are analytic on a small complex neighborhood by the nonzero transverse Hessians and denominators. Therefore there are \(2k-1\) stationary points converging there by the argument principle. All must be real and simple. Orient the local variable toward \(t_*\), so \(J'>0\) and \((\log J')''\) is uniformly bounded on a fixed small interval. Every stationary point with negative gate satisfies
\[
 \eta<0,\qquad \eta'<0,\qquad 2\eta\eta'=J' .
\]
The first two conditions describe an interval, since \(\eta'\) is strictly monotone for \(k=2\), and strictly convex for \(k=3\) by the entry orientation. There
\[
 (\log(\eta\eta'))''
 \le -\tfrac12(\eta'/\eta)^2-\tfrac12(\eta''/\eta')^2+\eta'''/\eta'
\]
by twice differentiating and bounding \(\eta''/\eta\) by the two half squares. For \(k=2\) the middle negative term dominates the last one since \(|\eta''|\) is bounded below and \(\eta'\) uniformly small on a sufficiently small interval. For \(k=3\) the last term is arbitrarily negative on a sufficiently small interval. Consequently \(\log(2\eta\eta'/J')\) is strictly concave there, allowing at most two zeros. A double root therefore supplies at least one positive-gate stationary point in addition to the simple entry. A triple root supplies at least three. Either count is impossible.

### A cubic root at the exterior peak

The condition \(g(-3/2)\ne0\) can also be removed. If this root occurs, all roots lie left of the pole, by the same superlevel condition including the \(R_0\) test. Use \(J-\eta^2\) as just above. Now \(J'\) has a simple zero \(z\to-3/2\), with \(J'=\delta(z-t)A(t)\), where \(A\) is uniformly positive with bounded logarithmic derivatives through order two. Moreover \(\eta(z)>0\) by the \(G_1\) sign. Maximize on the component of \(\{\eta>0\}\) containing \(z\), clipped to a fixed small closed neighborhood, taking the closure. Neither a zero endpoint (by the derivative sign) nor a fixed outer endpoint (by the limiting loss \(\eta^2>0\)) can be maximal. This supplies a positive-gate point for any multiplicity.

For a simple root at the peak, a further entry away from the peak exists if the other two roots are distinct, by alternation starting negative at the pole. If they coincide the double-root bound already supplies the additional point. For a double root at the peak with limiting \(\eta\) positive on both sides, the remaining simple root is an entry toward the peak. If instead the limiting sign on both sides is negative, \(\eta\) is strictly concave locally. At a negative-gate stationary point one would need \(\eta'\) of the sign of \(t-z\), impossible by concavity and \(\eta(z)>0\). Thus all three nearby stationary points are positive-gate.

For a triple root reverse the local parameter if necessary so that \(\eta'''>0\) is bounded away from zero. The five nearby stationary points must include at least four negative-gate points. Such points satisfy \(\eta<0\) and \(\eta'\) of the sign of \(t-z\). These inequalities describe at most one interval. Indeed on the left the derivative must be negative, so the interval lies between the two zeros of \(\eta'\), which is strictly convex and positive at both fixed outer endpoints. On the right only the increasing branch after the second zero can apply, since \(\eta(z)>0\). A qualifying point on the right requires the local minimum to be right of \(z\), while one on the left requires it to be left of \(z\).

On this interval \(\log|2\eta\eta'/J'|\) is strictly concave. Here are the details. The denominator adds \(1/(t-z)^2+O(1)\) to its second derivative. On the right, \(\eta\) has three real zeros, one left of \(z\), one between \(z\) and \(t\), one beyond \(t\), and both zeros of \(\eta'\) are real. Factor out these zeros. The logarithmic derivatives of the remaining analytic units through order two are uniformly bounded, by division on a fixed small complex circle and convergence there to nonvanishing units after division. Thus the root between \(z,t\) absorbs the denominator term and the other roots dominate the bounded errors on a sufficiently small neighborhood. On the left with \(\eta''\ge0\), the logarithm of \(|\eta|\) has nonpositive second derivative and factoring the two zeros of \(\eta'\) suffices, since one lies between \(t,z\). On the left with \(\eta''<0\), use the earlier half-square estimate. Writing \(b\) for the intervening zero of \(\eta'\), Taylor expansion gives \(|\eta'(t)|\le(\sup\eta''')(b-t)^2/2\). Since \(\sup\eta'''/\inf\eta'''<3/2\) locally, \(\eta'''/\eta'\) alone dominates the denominator contribution. This proves strict concavity, leaving at most two negative-gate points and giving a contradiction.

### Cubic roots at the cluster

A simple root at \(0\) can also be allowed. All roots lie on the right side of the pole. At the simple root, for the sequence \(h(te)\) vanishes at some \(t\to0\). There \(R_0=R_1=o(\delta)\), by the coefficient estimates and the explicit unperturbed restriction to the axis. On any sufficiently small fixed circle centered at zero, \(R_0\le R_1\le-c\delta\) for some \(c>0\), by \(d\ge\delta|X|^2\). The disk supplies a positive-gate stationary point of \(R_0\). Indeed \(R_1\) on the closed negative side \(h\le0\) inside the disk attains its maximum in the interior of the disk, on \(h=0\). The first-order agreement argument then gives a larger \(R_0\) value and hence the claimed point. The remaining two roots supply either another simple entry or the double-root bound. If the root at \(0\) is double with \(h(te)\) limiting to a function positive on both sides near zero, then the limiting \(R_0\) is strictly negative on a sufficiently small fixed circle and zero at the center. Maximizing \(R_0\) in the disk gives a positive-gate point again, since if it were nonpositive-gate we could still maximize \(R_1\) on the closed negative side and strictly increase. The remaining simple root is an entry.

Here is a further exclusion for a particular angular matching. Use \((x+3y)^2\) instead of \((x+2y)^2\) in the quintic matching, with the identification fixed so that \(v=\lambda(x+3y)\) exactly at fixed \(m\), for some \(\lambda>0\). The same three-peak test applies with logarithmic derivative signs \(+,-,+,-,+,-\) at \(-10,-6.5,-4,-1,1,6\), respectively. Take \(\nu\to0,\ S=\tau/\nu=o(\delta)\), making the generic perturbations negligible also at the scale \(S\), for instance \(o(S^7)\) in coefficients. With this matching a double or triple root at zero is impossible if the limiting \(\partial_v h(0)\ne0\).

For the proof, write \(B=\kappa \mathcal B\) where \(\mathcal B(t,1)\) has the six displayed integer coefficients divided by \(10^7\), so \(\kappa>0\). Put \(\rho=\kappa S/\lambda^2\). On the scale \((x,y)=\rho(x',y')\), dropping primes and dividing by \(\lambda^2\rho^6\), the limiting height of \(R_1\) is
\[
 \mathcal B(x,y)-(x+3y)^2 q_0(x,y)^2.
\]
Indeed the \(\tau^6(f-B)/\nu\) terms contribute \(O(\nu)\) or smaller on this scale, and the cubic square correction in \(Q_3^2\) is smaller by \(O(S^2)\) after division. All these limits hold on compact complex sets with derivatives. Write \(l=x+3y,\ (x,y)=l(1-3r,r)\), and put \(b=\mathcal B(1-3r,r),\ a=q_0(1-3r,r)\). Two simple stationary points of this limiting height have respectively \(l<-20\) and \(l>0\), by the equations
\[
 3b'a-5ba'=0,\qquad l=5b/(6a^2).
\]
Here \(r\) lies in \((-.246,-.245)\) and \((.125,.126)\), respectively. The \(l\)-curvature is negative and the angular roots simple. Another useful fact is that
\[
 b'-c(a^2)'\quad\text{has a nonreal root for every }c\le-20\text{ or }c\ge0 .
\]
Indeed put \(u=b',\ w=(a^2)',\ T=u'w-uw'\). The two real roots of \(T\) are simple and lie respectively in \((-.669,-.668)\), \((.258,.259)\), with \(u/w\) strictly between \(-20\) and zero at each. The only real pole of \(u/w\) is simple, and \(u\) does not vanish there. Hence the number of real roots stays constant on each indicated ray, and at large \(|c|\) a nonreal pair persists from the two roots of \(a\).

For reproducibility the numerical inequalities in this paragraph need only rational interval substitutions. Refine \(z\) above to the disk of radius \(10^{-10}\) about \(-7.771754455532+3.321503785339i\) by the same linear dominance test (residual below \(10^{-7}\) on the center with the \(10^7\) divisor). At the first two angular intervals the endpoint signs are \(-,+\) and \(+,-\). One may check the signs of the angular derivative on each interval by shifting the polynomial to the midpoint before interval substitution. For \(T\) the endpoint signs are \(+,-\) and \(-,+\). In increasing order the coefficient signs of \(T(-1/4-r)\) are \(-----++\), and of \(T(r)\) are \(----+++\). For each successive pair \(p,q\) of \(-1/4,-1/8,-1/16,0\), all coefficients of \((1+r)^6T((p+qr)/(1+r))\) are negative. These checks and Descartes' rule suffice. At the pole \(a'=0\) one has \(u>26\).

Now use original coordinates and solve \(h=0\) for \(v=\psi(t)\) by the nonzero derivative. Then \(\psi(0)\to0,\ \psi'(0)\to0\) by the multiple-root assumption. If \(\psi(0)/(\lambda\rho)\to c\) is finite along a subsequence, the scaled zero curve tends to \(l=c\). The signs at the two indicated stationary points of \(R_1\) imply \(c\le-20\) or \(c>0\), according to the orientation of the gate, since both points must be on the same side. In particular \(c\ne0\). Restricting the limiting height to that line gives derivative \(c^5[b'-c(a^2)']\), with a nonreal zero. If instead \(|\psi(0)|/\rho\to\infty\), scale the original coordinates by \(|\psi(0)|\) and the height by its sixth power. The limiting zero curve is \(v=\pm1\), and the limiting height is \(-v^2q^2\). Again the restricted derivative has nonreal zeros by definiteness.

In either scaling by \(L=\rho\) or \(L=|\psi(0)|\), take local complex scaled coordinates along the graph and \(h/L\) transverse to it. These coordinates stay regular around each finite limiting root by the nonzero derivative. In \(R_0/L^6\) the loss term becomes \(L^{-4}(h/L)^2 D_0/(D_0+V^2)\), with coefficient apart from \(L^{-4}\) tending to a positive constant. Multiplying transverse stationarity by \(L^4\) gives a regular implicit solution \(h/L=O(L^4)\) with derivatives. The reduced height therefore converges analytically to the restriction just computed, up to a fixed positive scalar. Its nonreal stationary point persists by local zero counting. This contradicts the required full reality.

### Double root with vanishing transverse derivative

This remaining double-root case can be excluded as well. Keep the last matching and assume \(\partial_v h(0)\to0\). Write \(h_2\) for the limiting homogeneous quadratic Taylor term. The only case to check has \(h_2(e)<0\). There is a stationary point of \(R_1\) tending to zero along the \(e\)-axis direction, at distance comparable to \(S/\delta\). To see this use \(t=(S/\delta)T,\ v=St_1\), and divide the height by \(\delta(S/\delta)^6\). The limit is \(B(e)T^5-q(e)^2T^6\), since \(B(e)\ne0\) by the matching. In the \(t_1\)-derivative divide again by \(\delta\). The limit is affine in \(t_1\) with slope \(-2q(e)^2 T^4\), by expansion of \(d=\delta t^2+v^2\). All other contributions to that derivative come from differentiating smooth angular factors with a factor \(\delta\) and thus give at most a constant in \(t_1\) in the limit. The simple nonzero critical \(T\) and the affine equation give the claimed point by persistence. One may take the later perturbations arbitrarily small in these charts as well.

Set \(L=\max(\sqrt{|h(0)|},|\nabla h(0)|)\) for the sequence. Then \(L\to0\) and \(L\gtrsim S/\delta\) by positivity at this last point. On \(X=LZ\) take limits
\[
 h(LZ)/L^2\longrightarrow M=h_2(Z)+a\cdot Z+b,\qquad
 R_1(LZ)/L^6\longrightarrow -v^2q(Z)^2 .
\]
Here \((a,b)\ne0,\ b\ge0\), using positivity at a quintic witness of size \(O(\tau)\). If \(h_2\) is negative definite, the maximum of \(M\) is strictly positive, so a compact positive cap gives an interior minimum of \(R_0\), impossible. Explicitly \(R_0/L^4\) tends to a negative constant times \(M^2\), whose value is strictly smaller at the maximum of \(M\) than on a surrounding ellipsoid within the cap.

Otherwise \(h_2\) is not proportional to \(q\). On either complex isotropic line of \(q\), the polynomial \(M\) has degree two and a nonzero lower term, since neither the real quadratic \(h_2\) nor a nonzero real linear form can vanish identically on that line. Hence \(M=q=0\) has a nonzero nonreal point. The conic \(M=0\) is smooth there. Indeed a nonreal singular point would put both it and its conjugate on an affine singular line, forcing a real double line. Its coefficient would be negative by \(h_2(e)<0\), impossible since \(b\ge0\) and \((a,b)\ne0\). On this smooth complex curve the limiting restriction \(-v^2q^2\) has an isolated stationary point there, since \(v\ne0\) and the line is not a component. Eliminate the transverse coordinate \(h/L^2\) as above, now with penalty factor \(L^{-2}\). Local zero counting again forces a nonreal stationary point. This completes the double-root exclusion.

### Triple root with nonzero mixed quadratic term

For the same matching orient the \(t\) coordinate in the isometry so \(B(e)<0\), keeping \(v=\lambda(x+3y)\), \(\lambda>0\). Both choices of orientation are possible by reflection in the metric of \(q\). Suppose \(g=A t^3\), so \(A>0\) by the positive sign requirement left of \(-1\). Assume \(\nabla h(0)\to0\) and \(h_2=v(at+bv)\) with \(a\ne0\). We can exclude this case.

In fact \(L=\max(\sqrt{|h(0)|},|\nabla h(0)|)=O(S)\). Otherwise apply the same isotropic-line proof on a subsequence \(L/S\to\infty\). Here \(h_2\) is indefinite so cannot be proportional to \(q\) or the top of a double line. Write \(B_j=[t^2]h(te)\) for the varying Taylor coefficient at zero, with \(B_j\to0\). Put \(c=-B(e)>0,\ d_*=q(e)^2>0\). The outer angular point just obtained at \(t_* \sim -5cS/(6d_*\delta),\ v=O(S)\) imposes
\[
 B_j \ge (A+o(1))|t_*|-O(\delta).
\]
Indeed expand \(h\) at that point and divide by \(t_*^2\). The transverse quadratic error and the linear term cost \(O(S/|t_*|)=O(\delta)\) and the axial cubic tends to \(A\) by \(g/(1+t)\).

Set
\[
 r=\max(|B_j|,\sqrt\delta,S^{1/3}),\qquad
 (B_j/r,\delta/r^2,S/r^3)\longrightarrow (p,D,s).
\]
Then \(p,D,s\ge0\), their maximum is one and \(5cAs\le6d_*Dp\). At \(t=r u,\ v=r^2 w\), the limits on compact complex sets are
\[
 h/r^3\to p u^2+A u^3+a u w,\qquad
 R_1/r^8\to -csu^5-d_*u^4(w^2+Du^2).
\]
These follow directly from the Taylor expansion of \(h\), the formula for \(R_1\), and \(S=O(r^3)\). For \(u\ne0\) solve transverse stationarity of \(R_0\), multiplying its \(w\)-derivative after scaling by \(r^2\). The loss in \(R_0/r^8\) is \(r^{-2}(h/r^3)^2 D_0/(D_0+V^2)\), so the solution converges to \(w=-u(p+Au)/a\), with \(h/r^3=O(r^2)\). The reduced height tends analytically to
\[
 -csu^5-d_*u^6[D+(p+Au)^2/a^2].
\]
Moreover at any fixed nonzero limiting real \(u\) with \(p+Au\ne0\) the gate has the sign of \(p+Au\). Indeed the limiting value of \(r^{-2}(h/r^3)\) is \((-2d_*u^4w)/(2C a u)\) at the displayed \(w\), with \(C>0\) the limiting penalty coefficient \(D_0/(D_0+V^2)\).

Thus each nonzero root, counted with multiplicity, of
\[
 5cs=d_*x[6D+(p-Ax)(6p-8Ax)/a^2],\qquad x=-u
\]
must be real, and at most one can satisfy \(x<p/A\), by persistence and the unique positive-gate stationary point. If \(p=0\) then \(s=0,\ D=1\) and there is a nonreal pair. If \(p>0,\ s>0\), the right side is negative for negative \(x\), strictly increasing from \(x=p/A\) onward and already at least \(5cs\) there. Equality there gives a simple root. Thus at least two roots satisfy \(0<x<p/A\), impossible. If \(p>0,\ s=0,\ D>0\), the two roots of the bracket must lie strictly between \(3p/(4A)\) and \(p/A\) if real, also impossible.

Only \(p>0,\ s=D=0\) remains. There is already one positive-gate point from \(x=3p/(4A)\). To see another, set \(\sigma=S/B_j^2=o(r)\), \(t=\sigma u,\ v=\sigma B_j w\). Then
\[
 h/(\sigma^2 B_j)\to u^2+a u w,\qquad
 R_1/(\sigma^6 B_j^2)\to -cu^5-d_*u^4 w^2 .
\]
In fact \(S/\sigma=B_j^2\) makes the linear part of the scaled gate \(O(B_j)\), and \(\delta/B_j^2\to0\). The loss coefficient after this rescaling is now of order \(\sigma^{-2}\). The same elimination gives \(w\to-u/a\) and the reduced height \(-cu^5-d_*u^6/a^2\), with a simple negative nonzero critical \(u\). Its gate is positive by the transverse equation as before. The scales are disjoint, completing the contradiction.

### Some exclusions for a transverse square

Keep the orientation above. Suppose \(g=A t^3,\ A>0\), the limiting linear and constant terms vanish and \(h_2=bv^2,\ b\ne0\). Then \(L=O(S)\) by [15-double-line](../proofs/15-double-line.md). Impose from here on \(S=o(\delta^N)\) for every fixed \(N\), which is available in the specified order. Write \(\alpha_j=[t]h/S\), which is bounded. If \(\alpha_j\to0\), then
\[
 h(St,Sv)/S^2\longrightarrow bv^2,\qquad b>0 .
\]
To prove this, the limiting polynomial has form \(bv^2+\beta v+\gamma\). Any nonzero simple root gives a persistent nonreal stationary point by restriction as in the cluster argument. In fact in that calculation \(b'-c(a^2)'\), using the earlier univariate notation, has a nonreal root for **every** real \(c\). The ratio \(u/w\) tends to negative infinity at both ends of the left interval cut off by its real pole, and positive infinity at both ends on the right. Its left maximum is below \(-14\) and its right minimum is above \(-1\) by the same enclosures. Thus one side always misses \(c\) and the other contributes at most two roots counted with multiplicity. Nonreal \(c\) gives a nonreal line, where the restricted derivative still has degree four.

A double root \(v_0\ne0\) is excluded by the proof of [15-double-line](../proofs/15-double-line.md) with \(S\) replacing \(L\). The limiting height is now \(F_*=B-v^2 q^2\). Choose a nonreal zero of \(F_{*,t}(t,v_0)\), just shown to exist. The argument with the product of three transverse branches applies unchanged. In the possible cancellation test \(F_{*,t}\) has degree four instead of three, still below the degree five of \(DE\) when \(\rho>0\). This proves the stated convergence. The sign follows from the two angular witnesses with nonzero \(v/S\).

In fact the whole transverse-square case is impossible. Write
\[
 h=h(0)+S(\alpha_j t+\beta_j v)+B_j t^2+a_j t v+b_j v^2+O(|X|^3),
 \quad b_j\to b,\ a_j,B_j\to0,\quad\alpha_j\to\alpha .
\]
As above, \(h(0)=O(S^2)\), \(\beta_j=O(1)\). At the outer point \(t_*\sim-k S/\delta\), \(v=O(S)\), \(k=5c/(6d_*)>0\), positivity gives
\[
 B_j\ge(\alpha/k+o(1))\,\delta .
\]
Here \(S\) is smaller than every power of \(\delta\).

First solve \(h_v=0\) locally for \(v=\phi(t)\). This is \(O(S)+o(1)t+O(t^2)\) and
\[
 h(t,\phi(t))=O(S^2)+(\alpha+o(1))S t+P_j t^2+(A+o(1))t^3+O(t^4),
 \qquad P_j=B_j-a_j^2/(4b_j)+O(S).
\]
We exclude \(\alpha<0\). Choose the positive solution \(r\to0\) of \(2P_j r-3Ar^2=\alpha S\). Then \(S/r\to0\). Put \(M=r(S+r^2)\) and use \(t=r u,\ v=\phi(ru)+\sqrt M\, w\). Taking \(S/(S+r^2)\to\lambda\in[0,1]\), the scaled gate \(h/M\) tends to
\[
 \alpha\lambda u+\tfrac12[\alpha\lambda+3A(1-\lambda)]u^2
          +A(1-\lambda)u^3+bw^2 .
\]
At \((-1,0)\) it has value \((-\alpha\lambda+A(1-\lambda))/2>0\), vanishing gradient and nonzero Hessian with negative \(u\)-curvature. But \(R_1/M^2\to0\) smoothly in this chart. Indeed \(v=o(r)\), and \(R_1\) has contributions of sizes \(o(r^6),O(Sr^5),O(S^2r^4)\), all negligible since \(Sr^5/M^2\le r\) and \(S^2r^4/M^2\le r^2\). All these estimates hold on bounded complex sets, giving the derivative estimates too. Thus \(R_0/M^2\) has a persistent positive-gate stationary point with a positive Hessian direction. This contradicts the mandatory maximum there. The same proof excludes \(P_j>0,\ P_j/\sqrt S\to\infty\) for any \(\alpha\), by simply using \(r=2P_j/(3A)\), \(\lambda=0\).

If \(b<0\) we have \(\alpha\ne0\) by the preceding restriction at the \(S\) scale. Hence \(\alpha>0\), forcing \(P_j\gtrsim\delta\), already excluded. Take \(b>0\), and set
\[
 r=\max(\delta,|B_j|,a_j^2),\qquad
 (\delta/r,B_j/r,a_j/\sqrt r)\to(D,p,z).
\]
We have \(p\ge0,\ p\le z^2/(4b)\), the second inequality by the \(P_j\) exclusion. We may reverse \(v\) so \(z\ge0\).

For \(t=r u,\ v=t\sqrt r\, y\) one has
\[
 h/r^3\to u^2[T(y)+A u],\quad T(y)=p+z y+b y^2,
 \qquad R_1/r^7\to-d_*u^6(y^2+D).
\]
At each \(T(y)\ne0\) the zero of the limiting gate \(u=-T(y)/A\) is simple in \(u\). Eliminate \(u\) by stationary reduction as in the earlier restricted graph argument, with loss coefficient of order \(1/r\) for \(R_0/r^7\). Thus each root with \(T\ne0\) of
\[
 \Pi(y)=3(y^2+D)T'(y)+yT(y)
     =7b y^3+4z y^2+(p+6bD)y+3Dz
\]
gives stationary points counted with multiplicity by restriction. Each such root must be real, and each with \(T>0\) forces a positive gate. Indeed for negative \(u\) bounded away from zero the radial derivative of \(R_1\) with respect to \(u\) is positive. The unperturbed radial derivative has magnitude bounded below by a constant times \(r^6\delta\) in this chart, and all subsequent errors are smaller, including when \(y,D\) tend to zero. At the zero graph the scaled gate has \(u\)-derivative tending to \(A u^2>0\), so the \(u\)-stationary equation gives the asserted sign.

If \(z=0\) then \(p=0,\ D=1\), and the nonreal pair from \(7y^2+6=0\) has \(T\ne0\). Suppose \(z>0\). A common root of \(\Pi,T\) requires either a double root of \(T\) or \(y^2+D=0\). The latter is impossible unless \(y=D=p=0\). If \(D>0\), all three roots of \(\Pi\) must be negative real numbers. By their sum \(-4z/(7b)\) at least two lie in \((-z/(2b),0)\). There \(T'=z+2by>0\), so \(\Pi=0\) gives \(T>0\) at both, impossible. If \(D=0,\ p>0\) then \(y=0\) already supplies one such point. The quadratic \(7by^2+4zy+p\) supplies another inside that interval, since its value at the left endpoint is \(p-z^2/(4b)\le0\), its derivative there is negative, and its value at zero positive.

It remains \(D=p=0,\ z=1\). Put \(r_1=\max(|B_j|,|a_j|\sqrt\delta)=o(a_j^2)\), and use \(t=r_1u,\ v=(r_1^2/a_j)w\). Write \(B_j/r_1\to p_1\ge0,\ \delta a_j^2/r_1^2\to D_1\), with \(\max(p_1,D_1)=1\). Then
\[
 h/r_1^3\to u^2(p_1+A u)+u w,\qquad
 R_1/(r_1^8/a_j^2)\to -d_*u^4(w^2+D_1u^2).
\]
The \(b_jv^2\) term disappears since \(r_1/a_j^2\to0\). Eliminate \(w\) for \(u\ne0\) as before, using the diverging loss coefficient \(a_j^2/r_1^2\). The restricted height is \(-d_*u^6[D_1+(p_1+A u)^2]\). Its nonzero stationary roots solve
\[
 6D_1+(p_1+A u)(6p_1+8A u)=0.
\]
Both must be real, hence both negative, counted with multiplicity. At both use radial differentiation with \(w/u\) fixed. The scaled gate derivative along that radial coordinate tends to \(A u^2>0\), and the \(R_1\) derivative is strictly positive by the same \(r_1^6\delta\) lower bound. Both gates are therefore positive, the final contradiction.

### Vanishing quadratic part, first rescaling

Continue with \(g=A t^3,\ A>0\) and now let the limiting Taylor terms of \(h\) of degrees zero through two vanish. Use the auxiliary scale
\[
 N=\max(\|[h]_2\|,\|[h]_1\|^{1/2},|h(0)|^{1/3}),
\]
with \([h]_i\) the homogeneous Taylor terms. Then \(N\gtrsim S/\delta\) by positivity at the angular point \(t_*\sim-k S/\delta,\ v=O(S)\), since otherwise its leading gate value would be \(At_*^3<0\). In coordinates \(X=N Z\) write \(\widetilde S=S/N=O(\delta)\). With heights divided by \(N^6\) and gate by \(N^3\), pass to the limits
\[
 R_1\longrightarrow-v^2q^2,\qquad
 R_0\longrightarrow-v^2q^2-C M^2,\qquad
 M=q\Lambda+U_2+U_1+U_0 .
\]
Here \(C>0\) is the limiting penalty coefficient, the \(U_i\) are homogeneous of their indicated degrees with at least one nonzero, and the linear form \(\Lambda\) satisfies \(q(e)\Lambda(e)=A\). Indeed in the unscaled limit \(U=-V(0)q_*\) by cancellation of the quadratic Taylor term, so the cubic term is \(q_*[V-V(0)-V(0)t]\). Nonnegativity holds for \(M\) at \(t_0=-k\lim(\widetilde S/\delta)\), \(v=0\).

Put \(P(t)=M(te)\), a real cubic with positive leading coefficient. On fixed compact sets of the rescaled plane the scaled \(R_1\) has the expression
\[
 \frac{-q^2(\delta t^2+v^2)+\widetilde S(1+\sqrt{1-\delta}Nt)B}{D(NZ)}
       +o(\delta)
\]
with derivatives, using the unperturbed denominator \(D\) and the chosen small perturbations. Thus for \(t\ne0\) the normal reduction satisfies
\[
 J'(t)/\delta\longrightarrow-6d_*t^4(t-t_0).
\]
In particular on any fixed bounded interval away from zero the same local reduction as for \(g\) applies, with drift toward \(t_0\). A nonzero nonreal root of \(P\) is simple and excluded by the limiting Hessian. A simple entry toward \(t_0\) forces a positive-gate point. Likewise a nonzero double root supplies at least one by the logarithmic estimate, irrespective of the orientation of the quadratic zero. A nonzero triple root is itself an entry unless \(t_0\) coincides with it, since \(P(t_0)\ge0\). At equality with the nonzero marked point \(t_0\) one uses the exterior peak proof, again applicable since \(J'/\delta\) has a simple zero there. Hence if \(P\) has no zero at zero the same cubic argument excludes the case.

Suppose next zero is a simple root of \(P\). If \(t_0=0\), a small disk about zero supplies a positive-gate point by the previous argument. Indeed the gate on the axis vanishes at a point tending to zero, where the scaled first height is \(o(\delta)\), whereas on the circle the height is at most \(-c'\delta\) since \(\widetilde S=o(\delta)\). This and another entry or double root suffice. If \(t_0<0\) and \(P'(0)>0\), the other two roots enclose \(t_0\), since \(P<0\) just left of zero and at negative infinity. If distinct they both provide positive gates, including a possible root at the peak. If coincident they form a double root at the peak with negative signs on both sides, already excluded. If \(t_0<0,\ P'(0)<0\), the negative simple root is an entry toward \(t_0\) or equals it. A small disk at zero again supplies a second point. The limiting second height is strictly negative on its boundary. On the part of that boundary where the gate is nonpositive the first height is at most \(-c'\delta\), because the negative-axis intersection has strictly positive limiting gate, the positive-axis intersection has \(B(e)<0\), and away from the axis the first height has strictly negative limit. An axial gate zero tending to zero gives the needed interior test as before.

If zero is double and \([t^2]P>0\), the remaining negative root is an entry toward \(t_0\) or equals it. The limiting gate is positive at both axis ends of a sufficiently small disk, so \(R_1\) is strictly negative uniformly on the nonpositive-gate part of its boundary, and \(R_0\) is strictly negative on the entire boundary. Since \(R_0(0)\to0\), the interior comparison produces a second positive-gate point.

If zero is double and \([t^2]P<0\), then \(t_0=0\) and \(U_0=0\). If \(U_1\ne0\) use the nonzero transverse derivative argument above with \(\widetilde S\) in place of \(S\). Indeed \(\widetilde S=o(\delta)\), the two-scale graph limits are unchanged, and the scaled gate has nonzero normal derivative. If \(U_1=0\), apply the double-root isotropic argument with the rescaled gate. Its lower-order scale \(L\) is at least a constant times \(\widetilde S/\delta\) by the outer angular point, and \(L\to0\) as before. On scaling by \(L\) the cubic and higher terms of this gate become negligible compared with its quadratic term.

Only a triple zero at zero remains. Again \(t_0=0\) and a nonzero \(U_1\) is excluded by the transverse derivative proof. Therefore \(U_2\ne0\), \(U_2(e)=0\). If \(U_2=v(at+bv)\) with \(a\ne0\), the triple-root proof for the mixed quadratic applies in this rescaled plane. The isotropic-line argument gives lower Taylor coefficients \(O(\widetilde S^2),O(\widetilde S)\), and the cubic coefficient on the axis tends to \(A\). The scales \(\max(|B_j|,\sqrt\delta,\widetilde S^{1/3})\) and, when needed, \(\widetilde S/B_j^2\), are precisely the previous ones in the rescaled plane. The first height has the same leading terms there by the defining formulas, with the denominator now \(D(NZ)\to1\). The proof uses only \(\widetilde S=o(\delta)\). Generic error terms can be taken negligible in all these charts, since their original scales are bounded below by fixed multiples of \(S\).

Thus in the vanishing-quadratic case it remains to consider \(U_2=bv^2,\ b\ne0\). In particular the earlier transverse-square proof applies when \(\widetilde S=o(\delta^n)\) for every fixed \(n\), but this stronger condition does not follow automatically after the rescaling.

### A linear limiting axis polynomial

Here is a different exclusion for the same bounded-coupling setting, allowing degree loss at infinity. Suppose \(g\) has degree one and \(g(-1)\ne0\). The coefficient of \(t\) must be positive. Indeed close to the pole one side has negative limiting sign, forcing nonnegative limiting sign on the whole other half-axis by separation. On that half-axis the limiting \(h=g/(1+t)\) tends at infinity to the leading coefficient.

Use the projective coordinates \(t=1/\xi,\ v=y/\xi\), multiplying the heights by \(\xi^4\) and the gate by \(\xi^2\). All functions are analytic in a fixed neighborhood of zero since the denominators there are units. Eliminate \(y\) as in the finite cubic test. The reduced second height is \(J-\eta^2\) with gate sign equal to the sign of \(\eta\), and first height \(J\), where
\[
 J/\delta\to -q(e)^2/(1+\xi)^2,\qquad
 \eta\to \xi^2 U(\xi),\qquad U(0)>0 .
\]
These follow by first variation of the first height at \(y=0\) and the limiting gate on that axis. All convergences here are analytic. Stationarity is
\[
 -2\eta(2\eta-\xi\eta')=\xi J'-4J.
\]
The right side divided by \(\delta\) tends to a positive unit. The equation has no root at zero for each member of the sequence, by the strict negative fourth term after reduction. Unless \(U\) is constant it has at least five roots converging to zero by the argument principle.

At most two of these can have negative gate. Indeed put \(k=2\eta-\xi\eta'\). We require \(\eta<0,\ k>0\), so \(\xi\eta'<0\). On a small interval \(\eta''\) is uniformly strictly positive and \(\eta'''\) bounded. Hence this can occur on only one side of zero. After reflecting if needed take \(\xi>0,\ \eta'<0\). Then \(k'=\eta'-\xi\eta''<0\) and the inequalities hold on an interval. Also \(k\le-\xi\eta'\), \(k''=-\xi\eta'''\). Put \(\kappa=-\xi\eta'/k\ge1\). For \(c>0\) a lower bound for \(\eta''\) one gets
\[
 (\log k)''\le C\kappa/|\eta'|-\kappa^2(1/\xi+c/|\eta'|)^2\le-1/\xi^2,\qquad
 (\log(-\eta))''<0
\]
on a sufficiently small interval. Thus \(\log(-2\eta k/(\xi J'-4J))\) is strictly concave there, since the denominator has bounded logarithmic derivatives. This proves the two-root bound, contradicting full reality and the single available positive gate.

It remains to exclude constant \(U\). In the limiting unscaled plane this would give a transverse maximizing graph of the second height with constant value \(-C<0\) for all sufficiently large positive and negative \(t\). The graph satisfies \(v=O(1/t)\), since its scaled displacement in \(y\) is \(O(\xi^2)\) by the elimination. The numerator of the *negative* second height minus \(C\), after multiplication by \((1+t)^2+v^2+V^2\), is a real polynomial \(P\) of total degree at most six. At \(v=0\) it equals
\[
 g(t)^2-C[(1+t)^2+V(te)^2].
\]
This polynomial is nonnegative on both tails by the local maximizing property, and strictly negative at the real root of \(g\), since \(V(-e)\ne0\) by \(g(-1)\ne0\). Thus it is a quadratic with two distinct roots.

The graph is a stationary curve, so \(P\) has a squared irreducible real polynomial factor \(L(t,v)^2\) vanishing on it. Indeed restrict a factorization to the analytic graph, then differentiate to obtain multiplicity at least two, since coprime plane polynomials meet only finitely. Consequently \(L(t,0)\) is a nonzero constant by the distinct roots. As the total degree of \(L\) is at most three, its degree in \(t\) is at most two. If that degree equals two, \(P/L^2\) has total degree zero because \(L\) must contain \(v t^2\). This contradicts the quadratic restriction of \(P\). If it is one, for every sufficiently large real \(v\) the equation \(L(t,v)=0\) admits a real \(t\). This is impossible since the negative second height dominates \(v^2 q^2/[(1+t)^2+v^2]\), tending uniformly to infinity there. Degree zero would force a fixed \(v\) on the graph and hence \(v=0\), also impossible. This finishes the linear exclusion.

### Other degrees and the pole

For \(g(-1)\ne0\), degree zero is impossible by the superlevel test. The axial \(h\) tends to zero at both infinite ends, so the limiting \(R_0\) exceeds \(-1/2\) far out on both sides. For degree two the roots are real and on the negative side of the pole as in the cubic argument, using the same nonreal and superlevel exclusions. Here the limiting sign is negative at both ends of that half-axis since it is positive on the other half-axis and opposite at the two infinite ends. Thus the marked point lies between the two roots inclusive. Distinct roots supply two entries or one entry and one marked root, and a double root can only be at the mark with negative signs on both sides. The proofs above cover each case, including the double root at zero. The degree-three triple at zero with limiting vanishing quadratic Taylor part is excluded independently by [15-remote](../proofs/15-remote.md), without the secondary scale condition in the rescaling discussion.

Now suppose \(g(-1)=0\). Let \(c=-e,\ K=q_*(e)\). Then \(V(c)=0\), and write \(p=\nabla V\) for the limiting slope. The finite limiting value
\[
 C=U(c)+K p\cdot e
\]
of \(h(te)\) as \(t\to-1\) is strictly positive. A negative value violates the two-side barrier for \(h\) and a zero violates it for \(R_0\).

Use the \(G_0\) lift in the form
\[
 P'(X)+2 w Q'(X)-w^2 D'(X),\quad P'=P_4-U^2,\ Q'=Q_3-UV,\ D'=D_0+V^2.
\]
These primes designate polynomials. For the varying data let \(c_j\) be the center of \(D_0\), with minimum \(\delta_j\sim\delta\) and quadratic-part matrix \(M_j\to I\), and put \(v_j=V_j(c_j),\ p_j=\nabla V_j,\ k_j=1+p_j^t M_j^{-1}p_j\to k=1+|p|^2\). The center and minimum of \(D'\) are
\[
 c'_j=c_j-v_j M_j^{-1}p_j/k_j,\qquad
 d_j=\delta_j+v_j^2/k_j .
\]
Since \(Q_{3,j}(c_j)=O(\delta_j)\) and \(\nabla Q_{3,j}(c_j)\to K e\), Taylor expansion gives
\[
 B_j=Q'_j(c'_j)=-(C+o(1))v_j/k_j+O(d_j).
\]

At \(\xi=1/w\) near zero solve the \(X\) equations multiplied by \(\xi^2\). The normal Hessian is uniformly negative there. The solution is
\[
 X=c'_j+\xi Z_j+O(\xi^2),\qquad
 Z_j\to (I+pp^t)^{-1}(K e-U(c)p).
\]
All these expansions are analytic in a fixed disk. Write the reduced height as
\[
 J_j(w)=-d_j w^2+2 B_j w+T_j(1/w),
\]
where \(T_j\to T\) analytically. Along any escaping real stationary branch
\[
 H_j=(v_j w+C+o(1))/k_j .
\]
This follows from \(V_j(c'_j)=v_j/k_j\) and \(U(c)+p\cdot\lim Z_j=C/k\).

If \(T\) is nonconstant, the stationarity equation
\[
 D_j(\xi)=-d_j+B_j\xi-\tfrac12\xi^3 T_j'(\xi)=0
\]
has \(n\ge3\) roots tending to zero counted with multiplicity. All must be nonzero and real, and all but at most one have negative gate. The sum of the squares of the corresponding \(w_i\) is
\[
 \sum_{i=1}^n w_i^2=(B_j/d_j)^2+O(1).
\]
Indeed factor out the nearby zeros. The second logarithmic derivative of the remaining analytic unit is uniformly bounded by division on a fixed circle and convergence. For the full function at zero this derivative is \(-(B_j/d_j)^2\), since there is no quadratic coefficient. But \(v_j^2\sum w_i^2\le C^2+o(1)\) by the expansion of \(B_j\) and \(v_j^2\le k_j d_j\), whereas two negative gates alone require at least \(2C^2-o(1)\). Thus a pole exception is possible only when the limiting reduced height is identically constant near infinity.

### No vertical stationary line at the pole

We now exclude the constant case when the graph fixed by \(X\)-stationarity is \(X=c\) identically in the limit. We include the possibility of additional simultaneous stationary curves. The proof bounds the part of the all-real stationary list which can approach the vertical line or go to infinity.

First, for **every** gate in the preceding pole case, no negative-gate real stationary points can escape in the pure \(w\) direction. To see this, such points must have \(X\to c\): for bounded \(X\) this follows by dividing the two equations \(\nabla_X G_0=0\) by \(w^2\) and passing to the limit. For unbounded \(X\) use the homogeneous fourth term of \(G_1\) and of its subtracted square. A limiting real stationary direction with nonzero \(X\) must have zero fourth term by Euler, hence must have \(X\) parallel to \(e\) and \(w\) in the corresponding ratio from \(q_*\). If instead \(|X|=o(|w|)\), the equation divided by \(w^2|X|\) has leading term \(-2(I+pp^t)X/|X|\), impossible. Thus we distinguish pure \(w\) escape (handled next) from escape with \(X\) of comparable size, dealt with below.

At pure \(w\) escape let \(X_0,X_1\) be the two local solutions of \(X\)-stationarity at fixed \(w\) of \(G_0,G_1\), respectively, and write \(H=H_j(X_0,w)\). Then
\[
 w(X_0-X_1)=-H(p+o(1))
\]
by subtracting the gradient equations and integrating the \(G_1\) Hessian divided by \(w^2\) along the connecting segment, where it tends to \(-2I\). In addition \(w(X_1-c_j)\to K e\). At \(X_1\) the reduced \(w\) derivative of \(G_1\) satisfies
\[
 w(G_1)_w(X_1,w)=-2\delta_j w^2(1+o(1)).
\]
Indeed its reduced height has the expansion \(-\delta_j w^2+2Q_{3,j}(c_j) w+T_{1,j}(1/w)\) as before. The analytic remainder is \(O(\delta_j)\) with derivatives on a smaller disk by analytic coefficient dependence: the limiting height is identically zero near infinity from the stationary branch \(v=0,\ w=Kt^2/(1+t)\) through the pole. All perturbations of \(G_1\) are \(O(\delta_j)\).

Subtract \(2H w V_j(X_0)=2H(H-U_j(X_0))\) from the \(G_1\) derivative at \(X_0\). Expanding the latter at \(X_1\) gives
\[
 w(G_0)_w(X_0,w)=-2\delta_j w^2(1+o(1))
       -2H\big[(k+o(1))H-C+o(1)\big].
\]
Indeed \(\nabla_X Q_{3,j}(X_1)-w\nabla_XD_0(X_1)\to-Ke\), and the quadratic term from \(-wD_0\) contributes \(-2|p|^2 H^2+o(H^2)\). This expression is strictly negative for \(H\le0\).

For the vertical line put \(u=U(c)\). Its stationarity requires \(K e-u p=0\), so \(u\ne0,\ p=\gamma e,\ \gamma=K/u,\ k=1+\gamma^2,\ C=ku>0\). Use \(\xi=1+t\) as an affine coordinate in this paragraph. Define
\[
 A=U+\gamma q_*,\quad B=q_*-\gamma U=k q_*-\gamma A,\quad
 D=k\xi^2+v^2 .
\]
Then \(B(c)=0,\ A(c)=C\), and the limiting lift and envelope are
\[
 G_0=-(A^2+B^2)/k+2w\xi B-w^2D,\qquad
 R_0=-[A^2D+v^2B^2]/(kD).
\]
Thus \(\nabla A(c)=0\), so \(A=C+P(\xi,v)\) for a homogeneous quadratic \(P\). Put \(a=P(1,0)\). Then \(a\ge0\) since negative \(a\) gives axial zeros of \(R_0\) on both sides of the barrier. The axial limiting gate is \(A\). For \(a>0\) no real escape is possible with \(|X|\to\infty\), since even the candidate direction along \(e\) is strictly negative in the fourth term after subtracting the gate square. For \(a=0\) at most two negative-gate stationary points escape with \(|X|\to\infty\). Indeed the projective argument for a linear \(g\) applies with \(g=C(1+t)\): it bounds the number with negative gate by two even if the limiting unit \(U(\xi)\) of that argument is constant. Only this bound, not the nonconstancy argument, is needed.

We claim every finite real point on a complex stationary curve of this limiting lift has positive gate. On the vertical line this follows from \(u>0\). Off that line at a real point \(D>0\), so eliminate \(w\). A stationary curve has constant value \(-L/k\), and a real irreducible factor \(E\) with square dividing
\[
 Z=(A^2-L)D+v^2 B^2 .
\]
Indeed take the underlying complex curve factor and also its conjugate if distinct. We need consider only real factors having a real point away from the pole.

For \(a>0\) a real point off the pole requires \(L>0\). Indeed equality would give \(R_1=0\) and hence \(v=0\), incompatible with \(A=C+a\xi^2>0\) there. The top of \(Z\) is strictly positive in all real directions, as it is \(P^2D+v^2(kq_*-\gamma P)^2\) in the translated coordinates with the homogeneous part of \(q_*\). Hence \(E\) has even degree, necessarily two, and \(E(\xi,0)\) is quadratic. In
\[
 Z(\xi,0)=k\xi^2[(C+a\xi^2)^2-L]
\]
the only possible repeated root is zero, so \(L=C^2\) and \(E(\xi,0)\) is proportional to \(\xi^2\). If \(E\) is homogeneous it has no real nonzero zero. Otherwise its linear term is proportional to \(v\). But \(Z\) starts at order four at the origin and its fourth term contains \(2kCa\xi^4\), incompatible with such a squared factor.

If \(a=0\) and \(P\) has a nonzero \(\xi v\) coefficient, the numerator still has \(t\)-degree four and leading coefficient a positive constant times \(v^2\). However this situation is already excluded by the projective argument: the reduced height would need to be constant near infinity. Along \(v=0\) it is exactly \(-C^2/k\). To justify that a constant reduced height must agree with this value, observe that if it were strictly larger, the transverse maximizing graph would again force a squared factor \(E\), and \(L<C^2\). Such a factor cannot be a polynomial of \(v\) alone vanishing on the graph. If it is linear in \(t\), then for all large real \(v\) we get a point on the same level, impossible by \(R_0\le R_1\). If it is quadratic in \(t\), write \(Z=d(v) E^2\). Its leading coefficient in \(t\) shows the leading coefficient of \(E\) is either constant or proportional to \(v\). A constant forces \(d(v)\) divisible by \(v^2\), contradicting \(Z(t,0)\ne0\) as a polynomial. In the other case \(d\) is a positive constant so absorb its square root into \(E\). On each complex line \(D=0\) one has \(E=\pm vB\). The signs agree by conjugation, since \(E,B\) are real. Thus \(E=\pm vB+D J\) with \(J\) polynomial. Comparing \(E^2\) to \(Z\) and setting \(v=0\) gives \(C^2-L=k\xi^2 J(\xi,0)^2\), impossible. Thus the constant reduced graph has the axial value, forcing the axis itself to be transverse stationary by strict local concavity. This gives \(P_{\xi v}=0\) by differentiation of the envelope on the axis.

It remains \(P=bv^2\). The same squared-factor argument rules out every \(L\ne C^2\), since any factor of \(v\) alone giving a real horizontal line is impossible by growth in \(t\) for fixed nonzero \(v\) and by the axial value for \(v=0\). When \(L=C^2\),
\[
 Z=v^2[B^2+(2Cb+b^2v^2)D].
\]
On the axis off the pole the actual gate on the \(G_0\) graph is \(C/k>0\). An additional factor must have degree two in \(t\), by the same growth argument. Thus the bracket is a perfect square up to a constant. Comparing the leading and cubic coefficients in \(t\) shows the square can be written \((B+d(v))^2\). The difference then requires \(2d(v)B+d(v)^2=(2Cb+b^2v^2)D\). The coefficient ratio of \(t\) to \(t^2\) for \(B\) tends to zero as \(v\to0\), whereas it is two for \(D\). Hence \(b=0\). In this case \(B=0\) gives \(w=0,\ q_*=\gamma C/k,\ H=C/k>0\), proving the claim.

Finally the limiting complex gradient has at most 21 isolated affine points counted with multiplicity. The cubic \(G_{0,w}=2(\xi B-wD)\) is irreducible because \(D\) has two conjugate linear factors and cannot divide \(B\) (the latter has nonzero linear term at the pole). It has order at least two along the vertical line. A generic combination of the other two cubics is independent of it: on the graph of \(w\) the envelope is nonconstant. The projective intersection of these first two cubics therefore has degree nine, with the line contributing at least two by the orders on a generic transverse slice. Intersect the remaining degree at most seven of the cycle with the third independent gradient equation, omitting any curve components it contains. Bézout gives at most 21 for the isolated points, since none lie on the omitted components. Local multiplicity conservation and the exclusion of finite curve limits for negative gates now force at least \(24-2=22\) negative-gate points into this count, impossible.

## Unbounded coefficients with a nonvanishing normalized denominator on the relevant roots

Write the original gate as \(M_j(U_j+V_jw)\) with \(M_j\to+\infty\), \(U_j,V_j\) converging in coefficients. Here \(U,V\) designate these limits, and \(g(t)=(1+t)U(te)+Kt^2V(te)\) as before using the normalized pair. Assume
\[
 V(-e)\ne0,\qquad V(te)\ne0\quad\text{at every real root of }g.
\]
These hypotheses, in particular, hold for generic normalized limiting coefficients. We exclude saturation for degree at least two under these hypotheses. In degree one impose additionally that the slope of \(V(te)\) is nonzero.

Indeed the second envelope in the normalized notation is
\[
 R_0=R_1-\frac{D_0}{D_0/M_j^2+V_j^2}h_j^2,\qquad h_j=U_j+V_jQ_3/D_0 .
\]
The coefficient remains a positive analytic unit near all relevant real roots. The barrier excluding roots on the other side of the pole also works since \(h\) has the same sign and a root still gives \(R_0\to0\). Nonreal simple roots can be handled by the bordered stationary system
\[
 \nabla G_1=2\mu\nabla (U_j+V_jw),\quad U_j+V_jw=\mu/M_j^2 .
\]
At the limit on the stationary curve the solution has \(\mu=0\); its linearization is invertible since the kernel of the symmetric Hessian of \(G_1\) is one-dimensional and the gate derivative on it is nonzero. Thus these roots are excluded by persistence. All the local finite-root arguments through the transverse-square case apply unchanged, with positive analytic units on the requisite charts. In degree one the same unit property holds in the scaled projective chart since \(V(te)\) has nonzero slope. The at-most-two logarithmic bound still applies. If the reduced height were constant, a transverse maximizing graph as in the linear case would force a squared factor. The numerator of the negative limiting height minus this constant after clearing \(V^2\) has degree at most six and on \(v=0\) equals \(g(t)^2-C V(te)^2\), with \(C>0\). The same distinct-root argument applies since \(V\ne0\) at the real zero of \(g\). For the unbounded-line contradiction one may take any unbounded real sequence on that factor avoiding \(V=0\). If the factor itself were the line \(V=0\), this would contradict that its graph near the mixed end has \(V\ne0\).

### The remote argument with unbounded normalization

It remains under these hypotheses to treat \(g=A t^3,\ A>0\) when the limiting Taylor terms through degree two vanish. This is a singular analogue of [15-remote](../proofs/15-remote.md). Orient \(w\) so \(q_*=q\). Write
\[
 U=-V_0q,\quad V=V_0+p\cdot X,\quad
 p=(P,R),\quad V_0\ne0,\quad p\cdot e>V_0,\quad e=(E,F)
\]
in the original Cartesian coordinates. If \(p=0\) then \(V_0<0\). The limiting second envelope is
\(-q^2 |X|^2\) since its constraint fixes \(w=q\). We treat this special constant-denominator case separately below.

Suppose \(p\ne0\). Necessarily \(V_0>0\). Otherwise the normalized gate
\(-V_0 q+(V_0+p\cdot X)w\) has a stationary point with \(X\) the minimizer of \(q\) on \(p\cdot X=-V_0\), and \(w\) fixed by the multiplier. The gate is positive there and has invertible indefinite Hessian, by tangential definiteness and the nonzero mixed normal term. Hence \(G_0/M_j^2\) has a persistent positive-gate stationary point with a positive Hessian direction, impossible.

Away from \(V=0\), imposing the constraint \(w=V_0 q/V\) gives the limiting height
\[
 -q(X)^2\frac{[(p-V_0e)\cdot X]^2+V_0^2 v^2}{(V_0+p\cdot X)^2}.
\]
The numerator's final quadratic factor is positive definite. Nonzero radial stationarity off the zero factors gives \(p\cdot X=-3V_0/2\), with nonzero radial second derivative there. Write \(X=-3Y/2\). On \(p\cdot Y=V_0\) the reduced height is a negative constant times \(q(Y)^2 |Y-e|^2\). Put \(B=\operatorname{diag}(1,m)\), \(Y_c\) the minimizer of \(q\) on this line, \(n\) a unit tangent, \(Y=Y_c+s n\), and
\[
 q=q_c+\beta s^2,\qquad |Y-e|^2=\kappa^2+(s-b)^2,\quad
 \beta=n^t Bn,\qquad \kappa=(p\cdot e-V_0)/|p|.
\]
If these two real quadratics are not proportional then the three roots of the cubic obtained by removing \(q\) from the derivative must be real. No such root lies on either zero factor, and any nonreal one persists by the radial reduction. In particular \(b\ne0\), as otherwise the cubic would have a nonreal pair.

At every real root, put \(\lambda=q/(2|Y-e|^2)>0\). Then
\[
 (B+\lambda I)Y=\lambda(e+\mu p),\quad
 \mu=\frac{f(\lambda)}{p^t\lambda(B+\lambda I)^{-1}p},\qquad
 f(\lambda)=V_0-PE\frac{\lambda}{1+\lambda}-RF\frac{\lambda}{m+\lambda}.
\]
The normalized gate sign on the second graph is the sign of the limiting first-envelope gate \(h\) when nonzero. At each of these points we need \(h\le0\), since a positive gate is only allowed at the global maximum, whose value tends to zero by testing the origin. Here \(h=-q(X)V_0[1+(1+e\cdot X)/(2|e+X|^2)]\). At a possible \(X=-e\), at \(Y=2e/3\) the first denominator vanishes, but the constrained envelope has \(V=-V_0/2\ne0\), and the sign restriction can be read by clearing \(|e+X|^2\) first, allowing equality. More precisely in all cases
\[
 0\le 2-5 e\cdot Y+3|Y|^2=\mu V_0,
\]
where the equality follows by dotting the vector equation with \(Y\). Thus \(f(\lambda)\ge0\). At the first positive bounded root \(l_m\to5/2\) of the unmodified equation for \(G_1\) in 15-remote, the opposite sign gives \(f(l_m)\le0\). The numerator of \(f\) has positive constant and negative leading coefficient, hence all these \(\lambda\)'s satisfy \(\lambda\le l_m\).

If the two quadratics are proportional, their common center gives \(Y_c\) as a stationary point, with \(\lambda=\beta/2\). Homogeneity extends the proportionality from the line to
\[
 v^2+((p/V_0-e)\cdot X)^2=q(X)/\beta.
\]
Taking determinants and evaluating at \(e\) gives \(\beta=m/q(e)\to50\), impossible by the last bound.

Otherwise \(s=b\lambda/(\lambda+\beta)\), so the three roots counted with multiplicity solve
\[
 J(\lambda)=2\kappa^2-q_c/\lambda+b^2\beta(2\beta-\lambda)/(\beta+\lambda)^2=0.
\]
Indeed \(J=2|Y-e|^2-q/\lambda\), and the substitution is locally invertible since \(b\ne0\). By Rolle, \(J'\) has at least two positive zeros counted with multiplicity. Their equation is
\[
 q_c=b^2\beta\,\lambda^2(5\beta-\lambda)/(\lambda+\beta)^3 .
\]
The right side has its sole maximum for positive \(\lambda<5\beta\) at \(5\beta/4\). Thus \(\beta\le2+o(1)\) along any putative sequence \(m\to\infty\). Taking \(n_1>0\), this gives \(n\to(1,0),\ P=O(|R|/\sqrt m)\), whence \(V_0=O(|R|/\sqrt m)\) by \(f(l_m)\le0\), and \(\kappa^2=.02+o(1)\). But at \(\lambda=3.5\beta\) we have
\[
 \frac{q_c}{3.5\beta}+\frac{b^2}{13.5}
 \ \ge\ \frac{(Y_c\cdot n+b)^2}{3.5\beta+13.5}
 \ \ge\ \frac{.98+o(1)}{20.5+o(1)}
\]
by \(q_c\ge|Y_c|^2\). Thus \(J<0\) beyond its largest root, impossible. This excludes the remote case with \(p\ne0\).

If \(p=0\), use the scale \(\rho_j=\max(|\nabla V_j|,M_j^{-1})\to0\). Put \(X=Z/\rho_j,\ w=u/\rho_j^2\), and pass to \(\nabla V_j/\rho_j\to p',\ 1/(M_j\rho_j)\to a\). The limit of the second height multiplied by \(\rho_j^6\) is, after maximizing in \(u\),
\[
 -\frac{V_0^2 q(Z)^2|Z|^2}{a^2 |Z|^2+(V_0+p'\cdot Z)^2}.
\]
Indeed the terms involving \(P_4\) and \(Q_3\) vanish at this scale, and the \(u^2\) term from \(D_0\) survives. If \(a=0\), first maximize the quadratic in \(u\) with its diverging gate penalty, working away from \(V_0+p'\cdot Z=0\). Equivalently use denominator and numerator polynomials obtained by clearing \(1/(M_j\rho_j)^2\). At every nonzero real \(Z\) away from the denominator zeros, the normalized gate \(h_j\) multiplied by \(\rho_j^2\) tends to \(-V_0 q(Z)>0\). A persistent such stationary point would have strictly negative scaled height and hence cannot be global, by comparison with the origin.

When \(a=0\), the nonzero radial equation gives \(p'\cdot Z=-3V_0/2\), and the restricted polynomial \(q^2|Z|^2\) on that line has an isolated real minimum. Its radial Hessian is nonzero, so local multiplicity conservation gives the contradiction even for a degenerate minimum. For \(a>0\), after a linear change of coordinates, constant height scaling and dividing the denominator by its constant, the height has precisely the flat form of the radial conic analysis in [12-rational](12-rational.md): its numerator is the square of a definite quadratic times the positive quadratic obtained by subtracting the linear half-square from the denominator's quadratic part. If the normalized linear coefficient has squared norm below \(96/25\), that exclusion applies to the whole sequence after the same fixed changes of coordinates. In detail the scaled functions are quartic plus cubic squared over quadratic with coefficients converging to the flat input, directly by completing the square in \(u\), and have thirteen strict maxima. Otherwise the normalized linear coefficient is nonzero with squared norm strictly below four, and the scalar-equation proof there gives an isolated complex stationary point with \(q\ne0\). The same proof works here without the small-center assumption: the conic has positive radial constant, the rational equation has nonzero limit at infinity and genuine poles, and either an eigenline gives a solution or both components are active with distinct eigenvalues and no exceptional solution. The proportional case gives an eigenline. Even at equality \(96/25\) the solutions in this argument are isolated (the eigenline intersection is still finite by its nonzero quadratic coefficient, and an exceptional eigenvalue leaves at most a line in a real eigenvector direction). Use the full three-variable lift for these complex points, so no nonvanishing of the denominator there is needed. The convergence of the lift follows from the displayed scaling and \(a>0\). If nonreal they violate reality, and if real the preceding positive-sign argument applies. This completes the case \(p=0\).

### The remote case with \(V_0=0\)

In fact even the exception \(V_0=0\) in the preceding remote case cannot occur. Here the limiting normalized gate is \((p\cdot X)w\) with \(p\cdot e>0\), and \(U=0\). Normalize \(|p|=1\). The constraint has a second sheet \(p\cdot X=0\). At its points with \(w\ne0\) it is smooth, so isolated constrained stationary points persist, with their multipliers, by eliminating the transverse coordinate from the bordered system above.

Write \(X=s n\), \(n\) a unit normal to \(p\) chosen so \(a=e\cdot n\ge0\). Put \(b=e\cdot p>0,\ d=n^t Bn,\ r=p^t Bn/d\). On this sheet the reduced height after eliminating \(w\) is
\[
 -d^2 b^2 s^6/(1+2as+s^2).
\]
Its two nonzero stationary roots satisfy \(6+10as+4s^2=0\), and \(w=-2q\ne0\). No denominator zero occurs since the quadratic denominator has simple roots. Both points must be real, hence \(a^2\ge.96\). At either one the height is strictly negative, so the limiting multiplier must be nonpositive. To justify the global comparison here, test at an arbitrarily small fixed nonzero \(X\) with \(p\cdot X\ne0\), where the limiting second height is \(-q(X)^2\). Taking the \(p\)-component of \(\nabla G_1=2\mu\nabla((p\cdot X)w)\) gives
\[
 \mu/q=(3+2as)r/s+3b.
\]
For the larger \(u=-s>0\), \(u=(5a+\sqrt{25a^2-24})/4\) and \(3-2au>0\) since \(a<1\). Thus \(r\ge3bu/(3-2au)>0\).

Now \(n_1>0\) by \(a\ge\sqrt{.96}\). If \(p=(n_2,-n_1)\), positivity of \(b\) forces \(n_2>0\), giving \(r<0\). Hence \(p=(-n_2,n_1)\), with \(n_2>0\) by \(r>0\). As in 15-remote, the gate at the bounded root \(l_m\to5/2\) of the first profile gives
\[
 \frac{n_2 E}{1+l_m}\le \frac{n_1 F}{m+l_m}.
\]
Therefore along a putative sequence \(m\to\infty\), \(n\to(1,0)\), \(r\le3.5F/E+o(1)<.51\). Yet \(a\to E,\ b\to F\), and the displayed lower bound for \(r\) tends to \(3F(10E/7)/(3-20E^2/7)>2\). This is impossible.

### Allowing a normalized zero of \(V\) at a regular gate point

For the degree-two and degree-three arguments, one can replace \(V(te)\ne0\) at every real root by regularity of the limiting three-variable gate there, namely
\[
 \nabla H\ne0,\quad H=U+Vw
 \quad\text{at }(te,Kt^2/(1+t))\quad\text{when }g(t)=0 .
\]
The envelope loss coefficient stays bounded below on compact sets away from the pole. At simple real roots away from zero the bordered equations are regular as for simple complex roots. In coordinates \(t\) along the stationary graph and \(y\) normal to it write \(G_1=J(t)-|y|^2\) by the analytic positive square root of the loss matrix. The equation \(J'=2\mu H_t\) in these coordinates gives the sign directly for an entry. At a simple root equal to the exterior mark maximize on a small fixed box. A normalized gate zero on the stationary graph tends to the center by simplicity. On both \(t\) faces \(J\) lies below its value at the nearby gate zero by order \(\delta\), by the strict marked maximum of the limiting \(J/\delta\); the normal faces lose a fixed amount. The nearby \(G_1\) maximum has strictly positive gate. Thus the interior comparison gives a positive-gate stationary point.

At repeated roots away from zero the normal derivative of \(H\) is nonzero since the graph derivative vanishes. With \(H(t,0)=\eta(t)\) in these coordinates solve
\[
 y+\mu H_y=0,\qquad H=\mu/M_j^2
\]
for \(y,\mu\), treating \(\eta\) as a separate small parameter. The Schur complement has magnitude \(|H_y|^2+1/M_j^2\), bounded below. Consequently the reduced height is \(J-W\eta^2\), with \(W\) a positive analytic unit converging at the root to \(1/|H_y|^2\), and \(\mu\) has the sign of \(\eta\). The earlier logarithmic arguments follow since \(J'-2\mu H_t\) is the derivative of this reduced height. At a repeated root on the opposite side of the barrier a nearby point on the normalized gate zero set is obtained by regularity, so the second envelope still tends to zero there. The disk proof for a simple root at zero is unchanged.

For a repeated root at zero with \(V(0)=0\), regularity gives exactly the transverse derivative condition in the quintic slicing proof. In either scaling by \(L\) there, use the transverse coordinate \(u=h_j/L\). The scaled height apart from a fixed positive scalar has form \(F_j-u^2/(L^4 d_j)\), with \(d_j=M_j^{-2}+V_j^2/D_0\) bounded analytically but possibly tending to zero. Set \(u=L^4 d_j\mu\) and solve this equation together with \((F_j)_u-2\mu+L^4\mu^2(d_j)_u=0\). This is regular in \((u,\mu)\), even at zero limiting \(d_j\). The remaining equation is \((F_j)_t+L^4\mu^2(d_j)_t=0\) along the graph, converging to the required restricted derivative. The equations do not lose complex stationary points if \(d_j\) vanishes at a complex solution. Indeed before elimination the full bordered form has \(w=Q_3/D_0-\lambda V_j/D_0,\ h_j=d_j\lambda\) and the remaining spatial equations \(\nabla R_1-2\lambda\nabla h_j+\lambda^2\nabla d_j=0\), with \(\lambda=L^5\mu\). This proves the extension.

### When the quadratic polynomial dominates the auxiliary coefficient

Here is another partial exclusion for divergent gates. Write the actual couplings as
\[
 M_j U_j(X)+N_j W_j(X)w,\quad
 M_j\to\infty,\quad N_j\ge1,\quad K_j=M_j/N_j\to\infty,
 \quad U_j\to U,\quad W_j\to W .
\]
Take \(N_j\) as the maximum of one and the coefficient norm of the auxiliary coefficient. Assume the projective conic defined by \(U\) is nonsingular, its quadratic part \(U_2\) is nonsingular and \(U_2(e)\ne0\). Also require \(U(c)\ne0,\ c=-e\). In case \(N_j\to\infty,\ W(c)=0\), require that the line \(W=0\) be transverse to this conic at every finite real intersection and that the linear part of \(W\) have no common real projective zero with \(U_2\). These assumptions exclude only special limiting data. We show saturation impossible.

We must have \(U(c)>0\) by the superlevel condition on the axis near both sides of the pole. Use
\[
 h_j=U_j+K_j^{-1} W_j Q_{3,j}/D_{0,j},\quad
 d_j=N_j^{-2}+W_j^2/D_{0,j},\quad R_0=R_1-K_j^2 h_j^2/d_j.
\]
If \(W(c)\ne0\), then \(R_0(c)/K_j^2\to0\) since \(D_{0,j}(c)\to0\) and \(Q_{3,j}(c)/D_{0,j}(c)\) stays bounded. On a small fixed circle about \(c\), \(h_j\) is uniformly positive and \(R_0/K_j^2\) uniformly strictly negative. Inside, maximizing \(R_0\) gives a positive-gate maximum: if it were nonpositive-gate, first maximize \(R_1\) on the closed nonpositive side there and improve at its boundary by first-order agreement. Any fixed exterior point with \(U<0\) forces another positive-gate maximum outside by the same argument, since \(R_1\) at that point beats the boundary values of \(R_0\). If no such point exists, \(U\) is strictly positive everywhere by nonsingularity, with positive definite quadratic part. There can then be no nonpositive gate on the exterior at all since \(W_j Q_{3,j}/D_{0,j}\) grows at most quadratically there, uniformly. We check next that negative-gate stationary points cannot accumulate at \(c\) either.

This last fact holds for either value of \(W(c)\). Indeed if \(X\to c\), bounded \(w\) gives strictly positive normalized gate \(H=U_j+W_j w/K_j\). For \(|w|\to\infty\), use \(\lambda=M_j^2 H\), \(p_*=\nabla W_j/K_j+\nabla U_j(X)/w=o(1)\), and the \(G_1\) normal solution \(X_1\) from the pure escape argument. Integrating the \(G_1\) Hessian between \(X_1,X\) gives
\[
 w(X-X_1)=-\lambda(I+o(1))p_* .
\]
Taylor expansion of the \(w\) equation as before gives
\[
 0=-2\delta_j w^2(1+o(1))
     -2\lambda[H-U_j(X)+O(|p_*|)+\lambda(1+o(1))|p_*|^2].
\]
Here \(G_1\)'s \(w\)-derivative at \(X_1\) is estimated independently of the coupling. The expression in brackets is strictly negative when \(H\le0\), impossible.

It remains \(W(c)=0\). In the real radial chart \(X=r\theta\) at infinity, \(d_j\) tends to \(N_\infty^{-2}+W_1(\theta)^2\) where \(W_1\) is the linear part and \(N_\infty=\lim N_j\) after taking a subsequence. At any limiting direction where this is positive, negative-gate stationary points cannot escape. To see this put \(A_j=h_j/\sqrt{d_j}\); then \(A_j/r^2\) converges smoothly in the angular and inverse-radius chart to the quotient with numerator \(U_2\). The gradient equation divided by \(r^4\), using derivatives \(r\partial_r,\partial_\theta\), first forces \(U_2(\theta)=0\) by the radial component. The angular derivative of the limiting quotient there is nonzero, so the angular equation gives \(A_j/r^2=O(K_j^{-2})\). Now \((r\partial_r A_j)/r^2\to0\); the radial equation forces the limiting fourth part of \(R_1\) to vanish, so \(\theta=\pm e\), excluded. If instead \(d_j\to0\), then \(U_2(\theta)\ne0\) and \(N_j\to\infty\) by hypothesis. The stationarity equations imply
\[
 \partial_\theta \log d_j=2\,\partial_\theta h_j/h_j+O(d_j/K_j^2),
 \quad r\partial_r\log d_j=2r\partial_r h_j/h_j+O(d_j/K_j^2).
\]
The first gives \(|W_j/\sqrt{D_{0,j}}|=O(d_j)\) by simple angular vanishing of \(W_1\). The radial logarithmic derivative then tends to zero, since \(r\partial_r(W_j/\sqrt{D_{0,j}})=O(1/r)\), whereas the right side tends to four.

Consider bounded limits away from \(c\). At a point with \(U\ne0\) and limiting \(d>0\), the scaled height \(R_0/K_j^2\) tends to \(-U^2/d\) with \(d\) constant on each ray *from \(c\)* since \(W(c)=0\). For a negative gate, \(U<0\). At radial stationarity this quadratic in the ray parameter has a strict minimum, since its value is below \(U(c)\). Thus \(-U^2/d\) has positive radial curvature, impossible for a maximum. If \(U\ne0\) and \(d_j\to0\), the same logarithmic derivative equation in a direction transverse to \(W=0\) gives \(|W_j/\sqrt{D_{0,j}}|=O(d_j)\). In that direction \(d_j''\) tends to a strictly positive number, so
\[
 \partial^2\log(h_j^2/d_j)=-d_j''/d_j+O(1)
\]
at the stationary point, and the log derivative of order one is \(O(d_j/K_j^2)\). Hence \(R_0\) has positive curvature in that direction as well.

Consequently all twelve negative-gate maxima must tend to the real conic \(U=0\). Near each such limit use coordinates \((s,h_j)\) with \(s\) tangential. The scaled multiplier \(m=K_j^2 h_j/d_j\) is bounded by the stationary equation
\[
 (R_1)_{h_j}=m(2-h_j(d_j)_{h_j}/d_j).
\]
Indeed the parenthesis tends to two if \(d\ne0\). At \(d=0\) take \(s=W_j\) by transversality, so \((d_j)_{h_j}/d_j\) is bounded there too. Substitution \(h_j=K_j^{-2} d_j m\) gives a regular implicit solution of the normal equation, also on a uniform small complex chart. The tangential equation \((R_1)_s-2m(h_j)_s+K_j^{-2}m^2(d_j)_s=0\) in these coordinates reduces in the limit to stationarity of \(R_1\) restricted to the conic. The normal second derivative is negative at the nearby stationary points, as the loss has second derivative \((2+o(1))K_j^2/d_j\) there. Only the real charts are used for the sign.

For precision, on the complex projective conic the limiting restricted function \(-v^2 q^2/[(1+t)^2+v^2]\) is rational. It cannot be constant: a nonzero constant would require \(U(t,0)\) to divide \((1+t)^2\), impossible by \(U(c)>0\) and \(U_2(e)\ne0\), and the zero function is excluded if the conic has a real arc. There are at most six distinct poles of total order at most twelve, since the two points at infinity have prospective order four each and the affine denominator contributes at most four more orders (homogenize to degree six). Hence there are at most sixteen critical points off the poles counted with multiplicity, by differentiating the rational function on a projective line, equivalently counting the zeros and poles of its differential. The sum of the local stationary multiplicities at real affine points is therefore at most sixteen. This alone bounds the total number of real stationary points *near the conic*, but to bound the maxima one must also check alternation.

On a real oval all stationary points of the reduced function alternate maxima and minima. On each of the at most two open components of a real hyperbola, there is at most one more maximum than minimum on any compact interval containing all limiting critical points along that component. These counts apply uniformly to the perturbed stationary reductions: use a smooth tubular chart of any such compact arc with \(h_j\) as normal coordinate. At any \(d=0\) limit choose its transverse coordinate curves to keep \(W_j\) fixed there as above, interpolating in regions where \(d\) is bounded below. The small implicit solution with bounded multiplier is unique on overlaps for a fixed choice of transverse direction, and gives a smooth reduced function on the compact arcs. Its simple stationary points are precisely the nearby stationary points with bounded multiplier since the normal derivative vanishes on the graph; their simplicity uses the negative normal second derivative and the assumed Morse condition. Near each limiting critical point use analytic coordinates for the local multiplicity bound, choosing these coordinates in the tubular chart near each such point. These charts can be joined, for example by flowing a normal vector field with \(dh_j=1\), fixed as specified near each critical point and each \(d=0\) point. On the remaining compact portions the limiting tangential derivative is bounded away from zero. The total possible number of maxima is therefore at most \((16+2)/2=9\), contradicting the required twelve.

### Unbounded normalization at the pole

Write the gate as \(M_j H_j=M_j(U_j+V_jw)\) as in the nonvanishing case above. We now assume
\[
 V(c)=0,\quad p=\nabla V\ne0,\quad
 C=U(c)+K p\cdot e>0,\qquad c=-e.
\]
In fact \(C>0\) is necessary if \(a=p\cdot e\ne0\). A negative value violates the separation condition on the two sides of the pole, and a zero value when \(a\ne0\) gives limiting \(R_0=-h^2/a^2\to0\) along the axis on both sides. Write \(D_{0,j}=\delta_j+(X-c_j)^t B_j(X-c_j)\), \(p_j=\nabla V_j,\ v_j=V_j(c_j),\ k_j=M_j^{-2}+p_j^t B_j^{-1}p_j\to k=|p|^2\).

**Pole test.** At fixed \(w\) near infinity the limit of the normal stationary reduction must have constant height. This time the limiting problem is stationarity of \(G_1\) *subject to* \(H=0\). In particular a necessary test on the first derivative is
\[
 Z\cdot \left[\tfrac12\nabla P_4(c)+\tfrac12\nabla^2 Q_3(c)Z-
                 (C/k)\nabla U(c)\right]=0,\qquad Z=K e-(C/k)p.
\]
Here \(P_4,Q_3\) denote limits. To see this, set \(\xi=1/w,\ \lambda=M_j^2 H_j,\ \omega=\xi\lambda\) and solve
\[
 B_j(X-c_j)=\xi\nabla Q_{3,j}+\tfrac12\xi^2\nabla P_{4,j}
           -\omega(p_j+\xi\nabla U_j),\qquad
 V_j+\xi U_j=M_j^{-2}\omega .
\]
The bordered linearization at zero is uniformly invertible by \(k>0\). At \(\xi=0\) the solution is \(X_j^*=c_j-B_j^{-1}p_j v_j/k_j,\ \omega_j^*=v_j/k_j\). Its first derivatives tend to \(Z,C/k\) respectively. If the limiting solution has \(X=c+Z\xi+Z_2\xi^2+\cdots\), then \(p\cdot Z_2=-\nabla U(c)\cdot Z\) by the constraint. Substituting in \(\xi^2G_1\) gives the displayed test at cubic order.

In the varying reduction the height is
\[
 -d_j w^2+2L_j w+T_j(1/w),\quad
 d_j=\delta_j+v_j^2/k_j,\quad
 L_j=Q_{3,j}(X_j^*)-\omega_j^* U_j(X_j^*)
     =-(C+o(1))v_j/k_j+O(d_j).
\]
Indeed use \(\xi^2G_1-2\omega(V_j+\xi U_j)+M_j^{-2}\omega^2\) before substitution. It is stationary in both eliminated variables, so its constant and linear coefficients follow by direct evaluation. The analytic terms \(T_j\) converge on a uniform disk. At any escaping point on this graph \(\lambda=(v_jw+C+o(1))/k_j\). Thus the logarithmic second derivative argument under “Other degrees and the pole” applies without change, forcing constant limiting \(T\). Moreover **no** negative-gate escape is possible on this graph. The proof in “No vertical stationary line at the pole” now replaces the old \(H\) by \(\lambda\) and \(k\) by \(|p|^2\), because the differentiated penalty is \(2\lambda\nabla H_j\) and \(H_j=\lambda/M_j^2\). In particular the last two terms of the radial derivative are \(-2\lambda[(k+o(1))\lambda-C+o(1)]\). Any purely vertical escape, meaning \(|X|=o(|w|)\), lies on the graph: the first bordered equation bounds \(\omega=O(1+|X|)\) since \(p_j+\xi\nabla U_j\to p\). Unbounded \(X\) is then impossible by dividing both equations by \(|X|\) and using the same invertible limiting matrix. Bounded \(X\) forces \(X\to c,\ \omega\to0\).

### Constant combination and transverse squares in the constrained problem

The following extends the preceding exclusion to two families passing the pole test. Use \(s=1+t,\ Q=q_*(X)=K t^2+2Ltv+Nv^2\) in the rotated frame, where \(L\ne0\) and \(KN-L^2>0\). Put
\[
 H=C+d v^2+a(sw-Q)+b v w,\qquad a\ne0,\ C>0 .
\]
We exclude saturation for *all* these normalized limits. Here \(H=U+Vw\) and \(V=as+bv\). The proof does not require convergence rates for the gate.

If \(b\ne0\), intersect \(v=w=0\) with \(H=0\), so \(aKt^2=C\). At either root use \(H,v,w\) as local coordinates since \(H_t\ne0\). The limiting first height is
\[
 G_1=-\frac{(H-C-dv^2-bvw)^2}{a^2}-v^2w^2 .
\]
On \(H=0\) the Hessian in \(v,w\) at zero has negative determinant from the mixed term, and the multiplier for \(\nabla G_1=2\lambda\nabla H\) is \(C/a^2>0\). Thus both points persist by the bordered equations with \(H_j=\lambda/M_j^2\), since the constrained Hessian and the normal coordinate are regular. Nonreal roots are impossible, and real roots give two positive gates, also impossible. This argument would still apply locally if \(dv^2\) were replaced by any function vanishing to second order in \(v\).

Let \(b=0\), set \(A=C+dv^2\) and use
\[
 F=-A^2/a^2-v^2w^2,\qquad G_1=F+2AH/a^2-H^2/a^2.
\]
We count negative-multiplier solutions first at bounded \((s,v,w)\), allowing infinite limits of \(\lambda\). For finite limits \(H=0\), and \(\lambda\le0\) cannot equal \(A/a^2\). Indeed that would give \(\nabla F=0\), requiring \(v=0\) (then \(A=C\)) or \(w=0,\ dA=0\). In the latter case \(A=0\) would imply \(Q=0\), hence \(X=0\) and \(A=C\). Thus use the parameter \(\rho=1/[2(\lambda-A/a^2)]\) including zero for infinity. After multiplication by units and addition of multiples of the last equation, the limiting equations are
\[
 H_s=0,\qquad H_v=\rho F_v,\qquad H_w=\rho F_w,\qquad \rho H=0 .
\]
This equivalence needs care at infinity. Multiply the first three original equations by \(\rho\) and the fourth after writing it as \(H_j-\lambda/M_j^2=0\) by \(\rho\) too. In the limit the terms from \(H\nabla A\) and \(H\nabla H\) in the first three are multiples of \(\rho H\). The varying equations so obtained are analytic at \(\rho=0\).

The first equation gives \(w=Q_s\), leaving for \(H=0\) the conic
\[
 B(s,v)=K s^2+(d/a-N)v^2+2Lv+C/a-K=0 .
\]
The other two imply \(F_v H_w-F_w H_v=0\) of degree at most four after substitution. On each conic component the latter determinant does not vanish identically. Indeed generically \(s\ne0\), hence \(H_w\ne0\) and the determinant's vanishing implies the restriction of \(F\) has zero derivative along that curve (use \(H_s=0\)). If the conic is irreducible, the reduced expression
\[
 -A^2/a^2-4v^2(Ks-K+Lv)^2
\]
has nonzero coefficient of \(s\) modulo \(B\). On a line component write \(s=\alpha v+\beta\), possible since \(K\ne0\). Constancy would require \((K\alpha+L)(K\beta-K)=0\) by the cubic term. If \(K\alpha+L=0\), the fourth term gives \(d=0\) and the second forces \(K\beta-K=0\). If \(K\beta-K=0\), the second term gives \(d=0\) and the fourth forces \(K\alpha+L=0\). Both would make \(Q=C/a\) on the line \(Q_s=0\), impossible since \(N-L^2/K\ne0\).

At the real solutions under consideration \(F_v,F_w\) cannot vanish together on \(H=0\). If they do, the same calculation as above leaves \(v=0\) or \(w=d=0\). The two multiplier equations then require \(s=0\). When \(v=0\), \(H_v=2aL\ne0\); when \(w=d=0\) both derivatives \(Q_s,Q_v\) must vanish, inconsistent with \(s=0\). Thus one multiplier equation eliminates \(\rho\) regularly. Counting local multiplicities, the factor \(H\) in \(\rho H\) contributes at most eight by the preceding plane intersection. The factor \(\rho\) contributes at most one since \(\nabla H=0\) reduces to \(s=0,w=Q_s,(d/a-N)v+L=0\). This is either empty or a simple point. The local counts add by the product rule for intersection with a divisor on a complete intersection curve, or by perturbing the two factors independently to have disjoint simple intersections. Local conservation thus gives at most nine bounded negative-gate critical points.

For escape, pure \(w\) is impossible by the pole argument. Divide by a scale \(r=|X|\to\infty\) with \(w=O(r)\). Divide the first height by \(r^4\), the normalized gate and multiplier by \(r^2\). If the scaled multiplier stays bounded, the limiting top gate vanishes, so contraction of the limiting gradient equation with the scaled point gives zero fourth part of \(G_1\). Thus \(X\) is asymptotically along \(e\) and \(w/t\to K\). In that chart the scaled second envelope has a unit denominator since \(a\ne0\), and the axial normalized gate is \(C\). The projective two-root bound in “A linear limiting axis polynomial” applies, giving at most two negative gates.

An unbounded scaled multiplier forces the gradient of the quadratic part of \(H\) to vanish, so \(d/a=N,\ t/v\to0,\ w/v\to2L\). Use \(\xi=1/v,\ y=(t/v,w/v)\), with \(g_j=\xi^4G_{1,j},\ h_j=\xi^2 H_j,\ \mu=1/(2\xi^2\lambda)\). The stationary equations in this chart are
\[
 (h_j)_y=\mu(g_j)_y,\quad
 2h_j-\xi(h_j)_\xi=\mu(4g_j-\xi(g_j)_\xi),\qquad
 \mu h_j=M_j^{-2}/2 .
\]
At the limiting point \(\xi=\mu=0,\ y=(0,2L)\), the \(y\)-Hessian of the gate is invertible by the term \(a y_1 y_2\). Its \(\xi\)-derivative there is \(2aL\ne0\) and the height \(g_0\) there is strictly negative. Solve the first three scalar equations for \(y,\xi\) in terms of \(\mu\); the radial row has zero \(y\)-derivative and \(\xi\)-derivative \(2aL\). On the limiting solution \(h=4g_0\mu+O(\mu^2)\). Hence the last equation has limiting order two, giving at most two additional escapes. In all cases the total is at most thirteen, below the required 24.

### Nonvertical pole test for nonzero axial slope

Still in the unbounded normalization, suppose \(V(c)=0,\ a\ne0\). We exclude saturation when the first projected coefficient \(Z\) is nonzero. In the notation of the preceding two sections put \(A=U+aQ,\ V=as+bv,\ L_*=bs-av,\ k=a^2+b^2\). The limiting stationary branch is a constrained stationary curve on \(H=0\) of value \(-C^2/k\). Indeed this is the constant term by the expansion of the normal solution, and stationarity along \(w\) follows by differentiating the constant constrained value with the two normal equations. Consider first \(Z\ne0\), so the planar projection has a nonzero tangent.

If \(V\mid U\) the branch lies on \(V=0\) since the other factor of \(H\) is \(w\) plus an affine polynomial. On this line the first height reduced in \(w\) is \(-v^2Q^2/(s^2+v^2)\), nonconstant by definiteness and \(a\ne0\). This contradicts stationarity on the branch. Otherwise \(V\ne0\) generically along the branch, and eliminating \(w\) gives a repeated irreducible factor through zero in
\[
 (A^2-C^2)V^2+(L_* A+k v Q)^2.
\]
This follows also by resolving the two residuals \((sw-Q,vw)\) along \((a,b),(b,-a)\). The initial term is a nonzero square by \(Z\ne0\).

The unbounded-curve argument of [15-conic](../proofs/15-conic.md) applies with its \(D\) replaced by \(V^2\). Indeed the bound \(A=O(1),\ v=O(1/|n|)\) still follows since \(|V|\le\sqrt k|n|\), \(n=(s,v)\). If a cubic square occurs, \(V^2\) divides one difference between the square root and \(\pm(L_* A+k vQ)\), since \(V\) does not divide \(L_* A+k v Q\) by \(V\nmid U\). The coefficient comparison in that argument therefore still gives \(A=C\). A line gives \(b=0,\ A=C+dv^2\) as before, and an unbounded irreducible conic is impossible. Both surviving families were excluded above.

For a compact conic write its equation in ray coordinates \(n=r(x,y)\) as \(r^2 Z_2+r\ell=0\) with \(Z_2\) positive definite. Use \(V,L_*\) on the direction and \(B=L_* A+k y Q\). At \(r=-\ell/Z_2\) let \(f=Z_2^2 A,\ g=Z_2^2 B/V\). The identity implies \(g\) is polynomial and
\[
 f^2+g^2=C^2 Z_2^4,\qquad V f\, Z_2 A_r+g\, Z_2 B_r=0.
\]
If \(f,g\) are coprime, the latter identity gives \(V Z_2 A_r=\gamma g,\ Z_2 B_r=-\gamma f\) with constant \(\gamma\) by degree. At \(y=0\), \(g=b f/a,\ f\ne0,\ B_r=b A_r\), forcing \(\gamma=0\). Hence \(Q_r=A_r=0\) identically there on the conic. If they share a root, it is a root of \(Z_2\), where \(y\ell\ne0\), so both homogeneous quadratic parts vanish by substitution and the definition of \(B\). In both cases those parts are proportional to \(Z_2\). Normalize \(Z_2\) to the quadratic part of \(Q\) (which may be negative definite).

Write
\[
 A=C-\ell A_1/Z_2,\quad Q=K-\ell Q_1/Z_2,\quad
 C L_*+kKy=h\ell ,
\]
where \(A_1,Q_1\) are linear, and the last identity follows at \(\ell=0\), with \(h\ne0\) by \(Z\ne0\). Then \(B Z_2=\ell(h Z_2-L_* A_1-k yQ_1)\). If \(A_1=0\), \(B\) vanishes identically, impossible at \(y=0\) by the last formula. Otherwise
\[
 (B Z_2/V)^2=\ell A_1(2C Z_2-\ell A_1).
\]
At the root of \(\ell\) the third factor is nonzero. Thus \(A_1=u\ell\) for a nonzero scalar \(u\), and
\[
 S^2=u(2C Z_2-u\ell^2),\qquad V S=h Z_2-u L_*\ell-k y Q_1
\]
for a nonzero real linear form \(S\). If \(S=\beta V\), evaluation at \(\ell=0\) gives \(\beta=2Cu/h\). Hence \(u L_*\ell+k yQ_1=h u\ell^2/(2C)\). At \((1,0)\) this forces \(b=0\) since \(h\ell=Cb\) there. But then \(\ell\) is proportional to \(y\), forcing \(Q_1\) proportional to \(y\), whereas \(Q_1\) is the original linear part of \(Q\) at the pole minus \(\ell\).

Otherwise evaluate radial stationarity at the real root of \(S\). There \(V\ne0,\ B=0,\ A\ne0,\ \ell\ne0\). Thus \(Z_2 A_r=0\) there. This linear polynomial is a multiple of \(\ell\) since \(A_1=u\ell\) and the quadratic part of \(A\) is proportional to \(Z_2\). It vanishes identically. Radial stationarity now gives \(B_r=0\) identically as well, hence \(Q_r=0\) on the conic. This means \(\ell=-Kx-Ly\). Completing the square in \(Z_2=K x^2+2Lxy+Ny^2\), the rank-one identity for \(S^2\) forces \(S(1,0)=0\), since the remaining \(y^2\) coefficient is nonzero. Hence \(B(1,0)=0\) with \(A(1,0)\ne0\), giving \(b=0\). This again contradicts \(h\ell=C L_*+kKy\).

#### Vertical constrained branch

If \(Z=0\), then \(b=0,\ C=aK>0\). The pole expansion gives only the vanishing of the first derivative of the projected curve. If the projection is nonconstant, the repeated factor argument still applies except that the initial square is zero. We handle both possibilities directly. At \(n=0\) we have \(U=0\). From the limiting bordered equations, expanding to order \(\xi^2\) gives
\[
 Z_2=\tfrac12\nabla P_4(c)-(C/k)\nabla U(c)-p\omega_2,\qquad p\cdot Z_2=0
\]
where \(Z_2,\omega_2\) here denote the second coefficients. Thus \(Z_2=-(C/k)\operatorname{proj}_{p^\perp}\nabla A(c)\). The order-two term of the constant reduced height is \(|Z_2|^2\): expanding \(G_1\) gives \(-|Z_2|^2-2(C/k)\nabla A(c)\cdot Z_2\) using the constraint at order three. Hence \(Z_2=0\) and \(A_v(c)=0\). The axial derivative \(A_s(c)\) need not vanish, so this case requires separate treatment.

Write \(A=C+\beta s+D s^2+Fsv+dv^2,\ H=U+asw,\ U=A-aQ\). Here \(D\ge0\) by separation at the two ends, and \(U(0,v)=2aLv+(d-aN)v^2\) has only simple roots. At \(s=v=0\) the \(v\) equation gives \(\lambda=C/a^2>0\), excluding the vertical line from the finite nonpositive-multiplier limits.

**Escapes.** The pure \(w\) and quadratic-kernel arguments above still work. The quadratic gradient vanishes off zero only for \(d=aN,\ t=0,\ w=(2L-F/a)v\). At \(v=1\) the linear coefficient is still \(2aL\), including the contribution of \(Fsv\), so there are at most two kernel escapes. For bounded scaled multiplier, mixed escape requires \(D=0\). When \(\beta\ne0\) the projective reduction under “A linear limiting axis polynomial” now has a simple zero of \(\eta\), since the scaled axial gate is \(\xi^2(C+\beta(1+1/\xi))\). The limiting stationarity equation has order two, giving at most two more escapes.

Suppose \(D=\beta=0\). On \(s\ne0\) the negative constrained height multiplied by \(a^2\) is
\[
 W=A^2+v^2 U^2/s^2 .
\]
The transverse maximizing graph of the height at the mixed end must have constant \(W=W_*\le C^2\) by the projective two-root argument and comparison at \(v=0\). Strict inequality would force a squared irreducible factor in
\[
 P=(A^2-W_*)s^2+v^2 U^2.
\]
This factor cannot depend only on \(v\) since \(v\to0\) but \(P(s,0)\) is nonzero as a polynomial. A factor linear in \(s\) gives real points for large \(v\), impossible by \(W\ge a^2 v^2Q^2/(s^2+v^2)\). Thus it is quadratic in \(s\). The leading coefficient of \(P\) in \(s\) is \((F^2+a^2K^2)v^2\). Since \(P(s,0)\) is nonzero the quotient by the squared factor must be constant, so \(P=E^2\) for real \(E\). Since \(U(0,v)\) is not identically zero, \(s^2\) divides one of \(E\pm vU\). Writing \(E=\pm vU+s^2J\) gives \(C^2-W_*=s^2J(s,0)^2\), impossible. Thus \(W_*=C^2\) and the strict transverse extremum gives \(W_v(s,0)=0\), forcing \(F=0\). This was excluded as a transverse square.

**Stationary curves.** Now \(D>0\) or \(\beta\ne0\). Real points on a fixed level of \(W\) stay bounded since otherwise \(v=O(1/|s|)\) and \(A\) bounded, impossible. No complex stationary curve of \(W\) on \(s\ne0\) passes through a real point there, as follows. A curve has constant value \(W_*\ge0\), giving a squared factor of \(P\).

For \(W_*>0,\ D=0,\ \beta\ne0\) the leading coefficient in \(s\) of \(P\) is \((\beta+Fv)^2+a^2K^2v^2\). Hence the coefficient of \(s^2\) in a squared-factor base of \(s\)-degree two must be constant (the leading polynomial is square-free). Impossible since \(P(s,0)=s^2[(C+\beta s)^2-W_*]\) has at most one repeated root of multiplicity at most three. Real linear-in-\(s\) factors and real horizontal lines are excluded by boundedness. Nonreal factors through real points can be taken with their conjugates throughout.

For \(W_*>0,\ D>0\) the top degree of \(P\) is positive in all real directions by the sum of squares. A real squared-factor base of degree at most three with a real zero thus has degree two, with definite quadratic part. At \(v=0\) its roots must both be repeated in \(P\), hence are \(0\) and \(s_0=-\beta/(2D)\ne0\): a repeated root away from zero must be the vertex of the axial quadratic, and zero alone cannot have multiplicity four unless \(\beta=0,\ W_*=C^2\). In that exception the initial term of order four contains \(2CDs^4\); a conic with restriction proportional to \(s^2\) and real nonzero points has linear term proportional to \(v\), impossible in that initial term.

With two distinct roots the conic passes through zero and has linear term proportional to \(s\), since the initial term of \(P\) is a nonzero multiple of \(s^2\) or \(s^3\). Repeat the compact conic argument above with \(C^2\) in the norm identity replaced by \(W_*\), \(V=ax,\ L_*=-ay\). The same coprime or common-root argument gives quadratic parts proportional to that of \(Q\). Normalize the conic to \(Z_2=Kx^2+2Lxy+Ny^2,\ \ell=h x\). On it \(A=C-\gamma x^2/Z_2\) for some \(\gamma\), since \(A_v(c)=0\). At \((1,0)\) the second square in \(W\) vanishes and \(A\ne0\), so constancy requires zero angular derivative of \(A\). Since \(L\ne0\), this forces \(\gamma=0\), contradicting \(A(s_0,0)=C-\beta^2/(4D)\).

For \(W_*=0\) use \(P=(sA+i vU)(sA-i vU)\). A common factor through a real point on \(s\ne0\) must divide both \(A,Q\), since \(v\nmid A\). This forces \(A\) proportional to \(Q\) by conjugation, contradicting \(A_v(c)=0,\ Q_v(c)\ne0,\ A(c)>0\). A repeated factor in one cubic must be a line. A repeated real line is impossible by boundedness. A repeated nonreal line through a real point must meet \(v=0\) there since \(W=0\) implies \(v=0\). Its cubic gradient vanishes there, forcing \(U=0\) by the imaginary part, hence \(s=1,\ A=A_s=A_v=0\). The initial form of order two is the real quadratic part of \(A\), impossible for the square of a nonreal line through the point.

**Finite count.** On \(H=0,\ s\ne0\), clearing derivative denominators gives
\[
 E_1=s^3AA_s+v^2U(sU_s-U),\qquad E_2=s^2AA_v+vU(U+vU_v).
\]
Their degrees are at most six and five and their orders at zero at least four and three. If relatively prime, their isolated intersection count away from zero is at most \(30-12=18\). If they share a factor it has degree at least two after taking conjugates since a common real line is impossible and \(s\nmid E_1\). Removing their common part thus leaves at most twelve isolated intersections. Local multiplicities agree with those of the finite bordered system on \(s\ne0\) by regular elimination of \(w,\lambda\).

At \(s=0,\ v=v_0\ne0,\ U(0,v_0)=0\), the \(w\) equation forces \(w=0\). Use \(s,w\) as coordinates on \(H=0\), solving for \(v\). Substitute \(U=-asw\) in \(E_2/s\). Its \(w\) derivative at the point is \(-a v_0^2 U_v\ne0\), so solve it for \(w=w(s)\). This equation is equivalent to \(W_w=0\) with \(W=A^2+a^2v^2w^2\) on the lifted chart; the unit relating them extends across zero by \(v_w=-as/U_v\). Along this graph \(E_1=s^3(dW/ds)/2\). An identically vanishing derivative here would give a real stationary curve on \(s\ne0\), already excluded. Thus the lifted local multiplicity is bounded by the intersection count of \(E_1,E_2\) at \((0,v_0)\), since \(v(s,w(s))\) is a branch of \(E_2=0\) and there \(\partial_v E_2=v_0^2 U_v^2\ne0\) at the point.

An infinite multiplier at a bounded point requires \(\nabla H=0\), hence \(s=0,\ U_v=0\); then \(U\ne0\), and there is at most one such center. It is simple by the mixed \(s,w\) coefficient and \(U_{vv}\ne0\) whenever \(U_v=0\) on \(s=0\). Dividing the bordered equations by the multiplier gives multiplicity one. Local conservation gives at most \(18+1+2+2=23\) negative-gate stationary points, a contradiction.

### Purely transverse normalized slope with positive pole value

Now \(a=0,\ V=bv,\ b\ne0,\ C=U(c)>0\). Again saturation is impossible. Here \(Z\ne0\), and the nonvertical pole proof still works with two changes. First \(V\nmid U\) follows at once from the pole value. The unbounded curve argument still gives \(A(s,0)=C\) on the entire axis by growth, so \(v=0\) cannot be a component because \(L_* A+k vQ=b s C\) there. The cubic square comparison still gives \(A=U=C\) identically. For a compact conic, at \((1,0)\) one now has \(V=0,\ f=0,\ g\ne0\) since \(B=bf/Z_2^2\) there. Thus the coprime case still forces \(\gamma=0\). The subsequent case \(S\parallel V\) is impossible since it would force \(b=0\) by the same evaluation of the linear identity. If \(S\) is not proportional to \(V\), the radial argument gives \(S(1,0)=0\) and hence proportionality anyway. Thus only \(U=C\) remains.

For bounded negative-multiplier solutions an infinite multiplier requires \(v=w=0\), impossible since \(H=C+bvw\) is positive there. A finite limit on \(H=0\) has \(vw=h_0=-C/b\). The other residual \(Y=sw-Q\) cannot vanish, since then \(\lambda=C/b^2>0\) by regularity. The \(s\) equation requires \(w=Q_s\), so \(s=1+(w-2Lv)/(2K)\) and \(v=h_0/w\). On this curve
\[
 Y=w+w^2/(4K)-Lh_0/K+(L^2/K-N)h_0^2/w^2 .
\]
Its derivative has at most four roots with multiplicity, since the pole at zero can be cleared by \(w^3\). The preceding eliminations are regular, so this also bounds nearby negative-gate critical points by local conservation.

Pure vertical escape was excluded above. Mixed escape with bounded scaled multiplier again forces \(X\) asymptotic to the axis and \(w/t\to K\). At \(\xi=1/t\) with normal variables \(y=(v/t,w/t)\), put \(g_j=\xi^4 G_{1,j},\ h_j=\xi^2 H_j\). The limiting normal Hessian of \(g\) is negative definite at \((\xi,y)=(0,0,K)\), and \(\partial_y h=(bK,0)\). Thus the repeated-root bordered normal reduction under “Allowing a normalized zero” applies directly in these coordinates. The scaled multiplier tends to zero since the limiting first gradient vanishes. The scaled gate on the limiting first stationary graph is \(C\xi^2\), giving the same two-root bound by the linear-axis logarithmic argument.

For unbounded scaled multiplier, \(y\to(0,0)\) by the kernel of the top quadratic. Again use \(\mu=1/(2\xi^2\lambda)\) and the three chart equations above. At this point \(g(0,0)=-K^2\) and \(h=C\xi^2+b y_1y_2\). Eliminate \(y\) using the normal equations, with invertible off-diagonal Hessian. At \(\mu=0\) the critical value of \(h_j\) in \(y\) is exactly a quadratic \(A_j+B_j\xi+C_j\xi^2\) tending to \(C\xi^2\), since the normal equations then solve an affine system. Hence at \(\mu=0\) the radial equation has left side \(2A_j+B_j\xi\) and right side zero. Its derivative in \(\mu\) after moving the right side to the left tends to \(4K^2\) at the origin (the limiting normal center is independent of \(\xi\)). Analytic implicit solution therefore gives
\[
 \mu=(2A_j+B_j\xi)D_j(\xi)
\]
with \(D_j\) converging analytically to a unit. This follows by dividing out \(\mu\) from the difference of the equation and its value at zero. Set \(d_j=\max(|A_j|,|B_j|,M_j^{-2})\) and pass to a subsequence with normalized limits \((A',B',E')\). The last equation divided by \(d_j\) now tends to
\[
 (2A'+B'\xi)D(\xi)C\xi^2-E'/2=0.
\]
Its left side is nonzero as a germ and has order at most three. Thus at most three such escapes occur, yielding a total bound of nine instead of 24.

In fact \(C>0\) is automatic in this last case too. If \(C\le0\), choose on each side of the pole \(v=-\operatorname{sgn}(bK)s\sqrt{|s|}\). The limiting normalized first-graph gate there is
\[
 C+O(|s|)-|bK|\sqrt{|s|}(1+o(1))<0
\]
while \(R_1\to0\) as \(s\to0\). Taking two fixed small opposite values of \(s\) and then passing to the varying data violates the superlevel separation. This completes the unbounded case \(V(c)=0,\ \nabla V\ne0\).

### Singular gate at an ordinary double root

Here \(M_j\to\infty,\ V(c)\ne0\). Consider a limiting **cubic** \(g\) with a simple root supplying a positive gate by the earlier entry or marked-root argument, and a double root at \(t=r\notin\{0,-1,-3/2\}\). Suppose \(\nabla H=0\) on the first stationary graph at this double root and the Hessian of the limiting quadratic \(H=U+Vw\) is nonsingular. We exclude saturation also in this case. All actual stationary points near the double root must have negative gate since the simple root uses the positive slot. Moreover their three-dimensional Hessians can have at most one positive direction, since on this side the fourth variable contributes a negative square.

Use local analytic coordinates with \(G_{1,j}=J_j(t)-|y|^2,\ y\in\mathbb R^2\), orienting \(t\) toward the mark. Here \(J'_j/\delta\) tends analytically to a strictly positive function. If the limiting axial gate \(\eta(t)=H(t,0)\) is positive on both sides, the following elementary argument suffices. Consider the portion of the small interval from the last zero of \(\eta_j=H_j(t,0)\) to the right endpoint, or the full interval if there are no zeros. Maximize \(G_{0,j}\) in a fixed small closed normal disk over that interval. The maximum tends to the limiting peak value since \(\nabla^2 H\) is indefinite (the \(w^2\) coefficient is zero and the \(w\) row nonzero). Indeed the actual gate has a zero arbitrarily near the double point, or use the last axial zero if present. The fixed outer faces lose a uniform amount by nonvanishing axial gate there and the normal loss. The moving left face at an axial zero cannot maximize since \(J'_j>0\) and the penalty has zero first derivative there. At an interior maximizer with negative gate, the segment toward the first graph at fixed \(t\) reaches a gate zero with strictly larger height. This contradiction handles the positive-side case.

Now \(\eta''(r)<0\). Translate to the nearby center of \(H_j\) by the implicit function theorem. At the limiting center, by a linear shear in \(t\) and orthogonal normal coordinates, preserving the normal loss, the gate quadratic part becomes
\[
             -x^2+\gamma y^2+\rho z^2,\qquad
             \gamma>0,\quad \rho\ne0,\quad \rho\le\gamma .
\]
We have used the negative axial coefficient, rescaling the oriented axial variable, and indefiniteness. Denote by \(R_j\) the largest of \(1/M_j\), the square root of the absolute value of the critical value of \(H_j\), and the size of the first height gradient at that center. Dilate all three coordinates about it by \(R_j\), divide both gate and first height by \(R_j^2\) after subtracting the constant from the first height. We obtain analytic limits on compact sets along a subsequence,
\[
 h=c_0-x^2+\gamma y^2+\rho z^2,\qquad
 f=2\beta x-y^2-z^2+2d y+2e' z,\qquad
 \epsilon=\lim (M_jR_j)^{-2}.
\]
Here \(\beta\ge0\) and \(c_0,\beta,d,e',\epsilon\) are not all zero. The axial variable changes the old \(t\) by a positive constant times \(R_j x\), and varying \(y,z\) may change it by a linear form times \(R_j\). We write \(h_j,f_j,\epsilon_j\) for these scaled data. The stationary equations are
\[
                   \nabla f_j=2\lambda\nabla h_j,\qquad h_j=\epsilon_j\lambda .
\]
Any isolated limiting solution must be real, with multiplier nonpositive, by local conservation and the existing positive-gate point elsewhere.

If \(\beta=0\), the limiting first graph is \(y=d,z=e'\); use the original axial coordinate scaled by \(R_j\) and the original translated normal coordinates here, undoing the shear. Its axial gate is a concave quadratic with maximum \(c_0+\gamma d^2+\rho(e')^2\). A negative maximum gives nonreal simple solutions at \(\lambda=0\), and a positive one gives a simple entry on the left with positive multiplier for large \(j\). For a zero maximum, if \(\epsilon>0\) or \((d,e')\ne0\) the repeated-root normal argument applies. Indeed the normal Schur complement at zero multiplier is nonzero by the positive penalty denominator or nonzero normal gate derivative. The reduced height is the first height minus the square of the axial gate times a positive analytic unit. Its derivative has three nearby zeros counted with multiplicity, of which at most two have negative gate by the earlier logarithmic concavity bound. In this scaling the axial derivative of the first height is still positive, tends to zero and has bounded logarithmic derivatives, since it is a fixed positive multiple of \(J'_j/R_j\) on a rescaled interval. The remaining case \(\epsilon=d=e'=0\) would force all data zero.

Now \(\beta>0\). If \(\epsilon=c_0=0\), use \(\nu=1/\lambda\) at zero. Solve \(\nabla h_j=\nu\nabla f_j/2\) for the three spatial variables by the invertible gate Hessian. Their value at \(\nu=0\) is zero in the centered coordinates. The remaining equation
\[
                    \nu h_j-\epsilon_j=0
\]
has no quadratic coefficient since \(h_j\) is stationary there. Its limit has order at least three and is not identically zero. Indeed the limiting spatial solutions are
\[
 x=-\beta\nu/2,\qquad y=d\nu/(\nu+2\gamma),\qquad
 z=e'\nu/(\nu+2\rho),
\]
and the first term in the gate is unbounded at large \(\nu\) while the others stay bounded. Hence at least three roots tend to zero, all necessarily real negative since \(\epsilon_j>0\). Factor out these roots on a small fixed disk. The remaining analytic unit has uniformly bounded first two logarithmic derivatives at zero. Vanishing of the quadratic coefficient therefore implies that the second elementary symmetric sum of the reciprocal roots is \(O(1+\sum|\nu_i|^{-1})\). This is impossible since the roots have common sign and every reciprocal diverges in magnitude.

For \(\epsilon=0,\ c_0\ne0\), the same equation has one simple root tending to zero. When \(\rho>0\) it is forbidden. A positive \(c_0\) gives positive multiplier. A negative one gives diverging negative multiplier and the Hessian of the scaled penalized height, divided by \(2|\lambda|\), tends to \(\nabla^2 h\) with two positive directions. Here the rank-one subtraction after division tends to zero because \(\nabla h_j=O(1/\lambda)\) and \(\epsilon_j\lambda\to c_0\ne0\).

For finite nonzero multipliers set \(u=-1/(2\gamma\lambda),\ t_0=\rho/\gamma\). Eliminating the variables gives
\[
 F(u)=c_0-\beta^2\gamma^2 u^2+
 \frac{\gamma d^2u^2}{(u-1)^2}+
 \frac{\rho(e')^2u^2}{(u-t_0)^2}+\frac{\epsilon}{2\gamma u}=0 .
\]
The polynomial \(P=u(u-1)^2(u-t_0)^2F(u)\) has degree seven with negative leading coefficient and sum of roots \(2+2t_0\). All its roots must be real and nonnegative. Away from zero and the poles every root corresponds to an isolated solution by the elimination. At distinct poles cancellation is possible only if the corresponding linear coefficient \(d\) or \(e'\) vanishes. Then the other coordinates are determined, and the remaining gate equation is quadratic with nonzero leading coefficient in the free coordinate. These are isolated solutions even at a double zero, so a negative pole cannot be a root. At coinciding poles \(t_0=1\) the extra polynomial roots are positive regardless.

If \(t_0<0\), \(d\ne0\) since otherwise the double root 1 contradicts the sum. There is exactly one root \(z>1\) since \(P(1)>0\) and the sum is less than two. The logarithmic derivative at 1 gives
\[
 \sum_{u_i\ne z}\frac{u_i}{1-u_i}
             =\frac{2-z}{z-1}+\frac{2t_0}{1-t_0}.
\]
Indeed \(P'(1)/P(1)=3+2/(1-t_0)\). The left side is at most \(f_0(2-z+2t_0)\), where \(f_0(x)=x/(1-x)\), by superadditivity for nonnegative arguments of sum below one. This is strictly less than the displayed right side by \(f_0'\ge1\) and \(t_0<0\), a contradiction.

Finally \(0<t_0\le1\) and \(\epsilon>0\). No root can lie in \((0,t_0)\). Each such limiting root attracts its full multiplicity of roots of the scalar equation for the varying data obtained by solving the three gradient equations, since the spatial Hessian of \(f-2\lambda h\) is invertible there. Those actual roots are real and simple by reality and the Morse condition. At the first such cluster, \(F\) is positive just before it by the term at zero. Thus the first nearby root has negative derivative in \(u\), hence also in \(\lambda\). But with \(A=\nabla^2(f_j-2\lambda h_j)\) the scalar derivative in \(\lambda\) is \(2\nabla h_j^t A^{-1}\nabla h_j-\epsilon_j\). A negative derivative leaves the inertia unchanged on subtracting \(2\nabla h_j\nabla h_j^t/\epsilon_j\) from \(A\), by the rank-one determinant formula throughout the subtraction. Here \(A\) has two positive directions, forbidden.

Consequently \(7t_0\le2+2t_0\), so \(t_0\le2/5\). If \(e'\ne0\), the logarithmic derivative \(P'(t_0)/P(t_0)=3/t_0+2/(t_0-1)>0\) contradicts all roots being greater than \(t_0\). If \(e'=0\), delete the two roots \(t_0\). The remaining five positive roots have sum two, so \(d\ne0\), and exactly one root \(z\) exceeds one by the sign there. The logarithmic derivative of the quotient at one is three, giving
\[
              \sum_{\text{other four}}\frac{u_i}{1-u_i}
                       =\frac{2-z}{z-1}.
\]
Strict superadditivity on those four positive arguments of sum \(2-z<1\) contradicts this equality. This finishes the ordinary singular double-root exclusion.

### Completing the low degrees at \(V(c)\ne0\)

Degree zero is impossible since \(g/(1+t)\) must be nonnegative at both marked points \(t=-3/2,0\). In degree one the leading coefficient is positive by separation. Write
\[
    V=V_0+a t+bv,\qquad h(t,0)=C+K V(c)/(1+t),\qquad C>0 .
\]

First suppose \(a\ne0\). The only case left in the earlier linear argument is when \(g,V(t,0)\) share their root. As \(g(-1)=K V(c)\), then \(g(t)=K V(t,0)\) and \(U(t,0)=K(1-t)V(t,0)\). The same projective two-root bound still forces the reduced graph of the negative constrained height at infinity to have constant value \(W_*>0\). Where \(V\ne0\) that height is
\[
 W=\frac{[(1+t)U+QV]^2+v^2 U^2}{V^2},\qquad Q=K t^2+2Ltv+Nv^2 .
\]
The axial value is \(K^2\). Equality \(W_*=K^2\) would force the transverse derivative to vanish on the whole axis near infinity by the strict normal extremum. Differentiating gives
\[
 (1+t)U_v(t,0)+2Lt V(t,0)+(K t^2-K)b=0 ,
\]
which fails at \(-1\). Thus \(W_*<K^2\). A real irreducible factor \(E\) through the stationary graph has square dividing \(V^2(W-W_*)\) and is not a factor of \(V\). The restriction at \(v=0\) is \((K^2-W_*)V(t,0)^2\), so \(E(t,0)\) has degree at most one. As before a factor of \(t\)-degree one would supply real points for arbitrarily large \(v\), and one of degree zero would force the graph on the axis. The remaining possibility has \(t\)-degree at least two, hence total degree three by the axial restriction, forcing the whole polynomial to be a constant times \(E^2\). On \(V=0\) this polynomial equals \(((1+t)^2+v^2)U^2\). The line does not contain the pole, so the quadratic on it has distinct roots, contradicting a square unless \(V\mid U\). In the latter event \(V\mid E\), also impossible.

Now \(a=0,\ V_0\ne0\). Write \(U=C+K V_0-KV_0t+f v+Btv+d v^2\). If \(B+bK\ne0\), the scaled two-root argument still applies using the bordered normal reduction at the mixed direction. The normalized gate has nonzero transverse derivative there, equal to \(B+bK\) in the scaled \(v\) coordinate, while the scaled axial gate on the first graph is \(C\xi^2+O(\xi^3)\). The constant-height contradiction of the earlier linear argument applies directly since \(V(t,0)=V_0\ne0\) at the root and along the asymptotic graph \(v=O(1/t)\).

Suppose \(B=-bK\). Then
\[
 H=C+V(v)y+f_1 v+d v^2,\qquad y=w-K(t-1),\qquad f_1=f-bK .
\]
The constant \(U(0)=C+K V_0\) is nonnegative by the marked sign. It cannot vanish. Otherwise \(\partial_t h(0)=C>0\). At the exterior angular witness \(t_*\sim-c_*S/\delta,\ v=O(S)\) with \(c_*>0\), positivity forces \(R_j=h_j(0)\gtrsim S/\delta\). On dilating by \(R_j\to0\) the first envelope divided by \(R_j^6\) tends to \(-v^2 Q^2\) and the gate divided by \(R_j\) to \(1+C t+\partial_v h(0)v\). This line meets a complex isotropic line of \(Q\) transversely at a nonreal point with \(v\ne0\). The planar penalty denominator \(D_0/M_j^2+V_j^2\) is a unit there after scaling. Eliminating the transverse coordinate by the nonzero gate derivative, as in the quintic slicing argument with penalty of order \(R_j^{-4}\), produces a stationary point near that isolated restricted double zero, impossible.

Finally \(C+K V_0>0\). On either complex isotropic line \(Q=0,\ t=\tau v\) we have \(w=0\) on the zero residual locus. Intersect with \(H=0\), obtaining
\[
 C+K V_0+(f-K V_0\tau)v+(d-bK\tau)v^2=0 .
\]
The linear coefficient is nonzero since \(\tau\) is nonreal. Each simple root gives a nonreal stationary point by the bordered equations with zero multiplier: the two residuals \(sw-Q,vw\) have independent gradients, with common kernel tangent to this line, and the gate derivative along the line is nonzero.

A double root \(v_*\) must be nonreal because a real nonzero root would require \(V(v_*)=0\) by the imaginary part, and then the imaginary part of the derivative is \(-bK v_* \operatorname{Im}\tau\ne0\). Eliminate \(w\) via the gate, writing \(y=-(C+f_1v+dv^2)/V(v)\). The two residuals form a vector \(t A+B_0\), where
\[
 A=(y-2Lv,Kv),\qquad B_0=(y-K-Nv^2,v(y-K)).
\]
At \(v_*\), \(y=K-K\tau v_*,\ y'=-K\tau\). The determinant of \(A,B_0\) has order two since it equals
\[
 v[(y-K)^2-2Lv(y-K)+KNv^2],
\]
and the other isotropic factor is nonzero there. The bilinear square \(A\cdot A\) has order at most one: in case of a zero its vanishing factor has derivative \(-K\tau-2L\pm iK\), with real part \(-L\ne0\). Off that zero, eliminating \(t\) gives the square of the determinant divided by \(A\cdot A\), a nonconstant function with an isolated critical point at the given parameter. On the exceptional fiber itself the derivative in \(v\) of the squared residual is a nonzero quadratic in \(t\) if the leading coefficient vanishes simply. This proves isolation also in that case. Regular gate elimination and local conservation again contradict reality. Thus no degree-one case survives.

### A shorter exclusion for singularities away from the cluster

In fact the ordinary double-root calculation can be bypassed. Suppose \(V(c)\ne0\) and the limiting normalized gate is singular at a stationary-graph root \(r\ne0\). Thus \(r\ne-1\), \(V=a(t-r)+bv,\ a\ne0\) and \(H=0,\nabla H=0\) at \((t,v,w)=(r,0,K r^2/(1+r))\). The root is at least double. Write \(g=(t-r)^2(C+D t)\), \(U(0)=C r^2\), \(C\ge0\). Also \(D\ge0\) since a negative leading coefficient gives negative gate on both axial tails. If \(C=0\), then \(D>0\) since \(V(c)\ne0\); the axial gate has a simple zero at zero with positive derivative. The last cluster argument (exterior angular witness and linear gate scaling) applies since \(V(0)\ne0\), a contradiction.

Suppose \(C>0\). At each nonzero intersection \(Q=U=0\) in the complex plane, \(w=0\) gives both residuals \(sw-Q,vw\) zero. A simple intersection forces a nonreal stationary point as above. Therefore either \(U=C r^2+\gamma Q\) or \(U=M^2-\gamma Q\) where \(M\) is real affine, \(M(0)=\sqrt C |r|\), with nonzero linear part. Indeed restricting \(U\) to either conjugate isotropic line of \(Q\) gives a constant or a quadratic with repeated root. In the latter case take the linear part of \(M\) from that of \(U\) divided by \(2M(0)\), so \(U-M^2\) vanishes on both lines.

In the square case \(M(r,0)\ne0\), since otherwise \(\gamma=0\) by \(U(r,0)=0\), contrary to \(U_t(r,0)=-aKr^2/(1+r)\ne0\). Thus \(\gamma\ne0\), and \(V\) does not vanish at either conjugate intersection of \(M=Q=0\), since vanishing at both would imply proportionality to \(M\). Eliminate \(w\). The numerator of the negative constrained height factors as
\[
 P_+P_-,\qquad P_\pm=(s\pm i v)M^2+(V-\gamma(s\pm i v))Q.
\]
There is no common curve component through either point since \(vV\ne0\) there and \(U=Q=0\) has isolated intersections. A repeated component in either factor through such a point must be a line since the degrees are at most three. The gradient of that factor must then vanish there, hence \(V-\gamma(s\pm i v)=0\) there. For the same sign this coefficient is nonzero at the conjugate point since \(v\gamma\ne0\). The conjugate point is therefore smooth on the cubic, and the remaining linear factor must pass through it and be tangent there to \(Q=0\). That line contains the origin, impossible since \(P_\pm(0)=C r^2\ne0\). Consequently each critical point is isolated, since any complex critical curve would be contained in its zero level with multiplicity at least two. Local conservation excludes the square case.

We are left with \(U=C r^2-CQ/K\). The axial derivative condition gives \(aK r=2C(1+r)\), hence \(D=C(1+2/r)\). Thus \(r>0\) or \(r\le-2\). The latter fails at the mark \(-3/2\) since \(C-3D/2>0\). For \(r>0\) the double root has positive axial gate on both sides, giving a positive-gate maximum by the fixed normal disk argument at the beginning of the ordinary double-root calculation (indefiniteness suffices there). The other root \(-C/D\) is in \((-1,0)\), a simple entry with \(V\ne0\) there. This produces the forbidden second positive gate. No nonsingular Hessian hypothesis is needed.

### Cluster reductions with vanishing normalized denominator

Assume \(V(c)\ne0\) and a singular gate at the cluster, so \(V(0)=0,\ U(0)=0,\ \nabla U(0)=0\), and \(V=at+b_1v\) with \(a\ne0\). Use the same matching and scale choices as in the bounded argument. Write \(d_j=M_j^{-2}+V_j^2/D_{0,j}\).

The following substitution applies to each regular restricted-graph argument. Suppose scaled heights \(F_j=R_1/l_j\), scaled gates \(u=h_j/k_j\) converge analytically, \(u\) being a regular coordinate in the chosen chart, and \(\epsilon_j=l_j/k_j^2\to0\). The penalized scaled height is \(F_j-u^2/(\epsilon_j d_j)\). Substitute \(u=\epsilon_j d_j m\) and solve this equation with
\[
 (F_j)_u=2m-\epsilon_j m^2(d_j)_u .
\]
This is regular regardless of zeros of the analytic bounded \(d_j\); the tangential equation tends to the derivative of the restricted height. The full lift equations at complex zeros of \(d_j\) hold with multiplier \(l_j m/k_j\) as in the regular-gate proof. At real points \(m\) has the sign of the gate.

This excludes all double roots at zero. If the axial limiting gate is positive on both sides, use the normal disk maximum argument of the ordinary double root, or the fixed-disk argument at the cluster. In the latter argument a gate zero tends to zero by indefiniteness, and the boundary strictly loses in the limit since the loss coefficient is bounded below. To ensure the maximum on the negative side of \(h_j\) stays interior when needed, one can instead maximize in the full three-dimensional lift: the zero found by indefiniteness need not lie on the first stationary graph. The following specifies the boundary comparison. On a small fixed sphere about the origin in the lift, the limiting first height vanishes only on its axial ridge, where the gate is strictly positive. Thus both the first height on the nonpositive-gate part and the penalized height on the whole sphere lie uniformly below zero. The near-zero gate-zero point exceeds both bounds. If the penalized maximum were nonpositive-gate, maximize the first height on the closed nonpositive side there and use first-order agreement to improve it, a contradiction. This gives the second positive gate in addition to the simple entry.

For a negative axial double root use the scale \(L\gtrsim S/\delta\) above. The nondefinite case is excluded by the regular substitution with \(\epsilon_j=L^2\) at the isotropic intersection. In the negative definite case choose a positive maximum of the limiting scaled gate and enclose it by a fixed oval of strictly negative gate. On the actual positive component inside, the boundary height is of size \(O(L^6)\) by gate vanishing. The value at the peak is at most \(-c L^4\) by the uniform upper bound on \(d_j\); an interior minimum follows, impossible. No constant limiting denominator is needed.

Likewise the mixed case of a triple root is excluded. The \(L=O(S)\) argument again uses the regular substitution. In the two further charts take respectively \(\epsilon_j=r^2,\sigma^2\). The limiting equations, including the multiplier sign, are the same as in the bounded argument since \(2m\) converges to the normal derivative of the scaled first height with respect to the scaled gate. A triple root with vanishing quadratic part was already covered by the unbounded remote calculation.

#### Repeated transverse line with small denominator

Here is a replacement for the product argument of [15-double-line](../proofs/15-double-line.md) at a transverse square. Use its normal form on scale \(L\) (including the case of the scale \(S\) itself), denoting by \(t_0\) a nonreal stationary point of the restriction at a real nonzero \(v_0\). In the local variable \(w=v-a_j(t)\), with \(a_j\to v_0\), the scaled problem takes the form
\[
 J=\epsilon F-\frac{H^2}{d},\qquad H=w^2-\Delta(t).
\]
Indeed if \(h_j/L^2=B_j H\), let \(\sigma=\max(M_j^{-1},|V_j(0)|,L)\), \(d=d_j/(\sigma^2 B_j^2)\), \(\epsilon=L^2\sigma^2\). Then \(d\) tends analytically to a nonzero sum of squares of a real affine function of \(t,w\) and a real constant, up to a fixed positive factor. On \(w=0\) this is not identically zero since \(a\ne0\). Its only possible nonreal zeros there are simple. By the cited normal form \(\eta=\|\Delta\|\gtrsim L\) and \(\Delta/\eta\to D(t)\) a nonzero polynomial after passing to a subsequence. In particular \(\epsilon=o(\eta^2)\).

If \(D(t_0)\ne0\) solve near either simple branch directly. Use \(w=\sqrt\eta\,z,\ H=d\,\epsilon m/\sqrt\eta\) and the equation
\[
                  F_w-4zm+(\epsilon/\eta)d_w m^2=0 .
\]
In the first equation after division by \(\eta\), the term \(\epsilon/\eta^{3/2}\) tends to zero, so the limiting solutions \(z=\pm\sqrt D\) are regular. The remaining equation \(F_t+2m\Delta'/\sqrt\eta+(\epsilon/\eta)d_t m^2=0\) tends to \(F_{*,t}(t,v_0)=0\). This multiplier calculation is valid even at \(d=0\), by returning to the original gate and absorbing the unit \(B_j\) in the multiplier. More explicitly for \(H=d\lambda\) the original scaled gate equals \(B_j d\lambda\); differentiating \(B_j H\) and \(B_j^2d\) cancels the two terms involving \(dB_j\) in the stationary equations. Hence a nonreal critical point persists.

Assume \(D(t_0)=0\). Write \(d_*(t,w)\) for the limiting denominator, \(d_0(t)=d_*(t,0)\). In case \(d_0(t_0)=0\), shear \(t\) by a fixed real multiple of \(w\) so that both first partials of \(d_*\) are nonzero there, possible by the simple zero. This leaves \(w\) unchanged; in the sheared coordinates \(\Delta\) is evaluated at \(t+\kappa w\) for some constant \(\kappa\), and \(H_w=2w+O(\eta)\). Clear the two equations as
\[
 W=\epsilon d^2 F_w-2dHH_w+H^2d_w,\qquad
 T=\epsilon d^2 F_t-2dHH_t+H^2d_t .
\]
The limiting \(W\) is \(w^3[-4d_*+w(d_*)_w]\). On sufficiently small disks about \(t_0,0\), for each \(t\) there are therefore three nearby \(w\) roots, with a fourth exactly in the simple denominator-zero case. In that case the additional branch in the limit is a simple graph \(w=w_*(t)\) with a simple zero at \(t_0\), since the derivatives of the bracket are \(-4(d_*)_t,-3(d_*)_w\) there.

Take the product of \(T\) over these roots, holomorphic in \(t\) as in 15-double-line. On a small circle around \(t_0\) avoid all zeros of \(d_0,D,F_{*,t}(t,v_0)\) and
\[
                         D^2d_0'-2d_0DD'.
\]
The last function is nonzero as a germ since \(D^2\) has order at least two and \(d_0\) order at most one. On this circle the three small roots divided by \(\sqrt\eta\) tend as a set to \(0,\pm\sqrt D\), by the normal equation divided by \(\eta^{3/2}\). At the two outer roots \(H=O(\epsilon/\sqrt\eta)\) by solving \(H(2dH_w-H d_w)=\epsilon d^2 F_w\); hence \(T/\epsilon\to d_0^2 F_{*,t}(t,v_0)\). At the central root \(T/\eta^2\to D^2d_0'-2d_0DD'\). At the additional root when present \(T\to w_*^4(d_*)_t(t,w_*)\). All these limits are uniform on the circle. Thus the argument principle for the product divided by \(\epsilon^2\eta^2\) gives a common zero, and in the extra-root case at least ten counted with multiplicity from the two derivative factors, four powers of \(d_0\) and four of \(w_*\). The product counts local intersection multiplicities by Weierstrass division, or by perturbing the two equations to simple intersections while retaining the nonvanishing boundary product.

If the denominator stays nonzero this suffices. In the extra-root case any spurious common zeros require \(d=H=0\) since \(d_t\ne0\). The total multiplicity of this latter pair is two in a small neighborhood by the limit \(H=w^2,\ d_0'(t_0)\ne0\). At each such zero, unless a genuine bordered solution already exists, the two quadratics \(W,T\) in \((d,H)\) with coefficients frozen there have no common projective zero. Indeed a finite ratio \(H/d\) would solve the multiplier equations, and an infinite ratio requires \(\nabla d=0\). Consequently the local multiplicity of \(W,T\) is four times that of \(d,H\). To see this, freezing the coefficients by straight interpolation preserves a lower bound by a positive multiple of \(|d|^2+|H|^2\) for the norm of the resulting pair on a small neighborhood. The frozen homogeneous quadratics have local degree four by Bézout, and complex local degrees multiply under composition. At most eight spurious intersections are therefore possible. A genuine stationary point with nonreal coordinates persists in every case.

Consequently \(L=O(S)\) in the transverse-square case and, when \(\alpha_j\to0\) in that earlier argument, the same conclusion \(h(St,Sv)/S^2\to b v^2,\ b>0\) holds. This uses the product argument just proved for a nonzero repeated root and the regular substitution for simple roots.

#### Completing the transverse square

Continue with the notation \(\alpha_j,\beta_j,P_j,B_j,a_j,b_j,\phi(t)\) of “Some exclusions for a transverse square”. We change the two early exclusions in that argument, so they also cover the present singular penalty. All the later eliminations on regular zero graphs use the substitution at the beginning of this cluster section.

First \(\alpha<0\) is impossible for either sign of \(b\). Put \(k=\operatorname{sgn}b\), and take the positive solution
\[
             2P_j k r+3Ar^2=-\alpha S .
\]
Then \(r\to0,\ S/r\to0\). With \(M=r(S+r^2)\), use \(t=r u,\ v=\phi(ru)+\sqrt M\, w\), \(\lambda=\lim S/(S+r^2)\). As in the earlier expansion,
\[
 h/M\to U(u)+bw^2,\quad
 U(u)=\alpha\lambda u+p u^2+A(1-\lambda)u^3,\qquad
 2pk+3A(1-\lambda)=-\alpha\lambda,\qquad R_1/M^2\to0.
\]
At \(u=k\), \(U\) has strict extremum of sign \(-k\), with curvature of sign \(k\). For \(\lambda>0\), \(-k U\) is positive between zero and a further simple zero on that side, and negative on each adjacent side of this interval. Thus there is a compact sign component for \(-k h>0\) around \((k,0)\), since \(kb>0\); on its boundary \(R_0=R_1=o(M^2)\) while the value at \((k,0)\) is at most \(-c M^2\). This forces a forbidden minimum. If \(\lambda=0\), then \(P_j\) has sign \(-k\) and \(|P_j|\gg\sqrt S\). The same compact sign conclusion may fail at the double zero \(u=0\), so use the next comparison.

Whenever \(\lambda=0\) in this construction, or \(P_j>0,\ P_j\gg\sqrt S\) with any bounded \(\alpha_j\), put \(r=|P_j|/A,\ M=r^3\), using the same coordinates. Then \(U=A u^2(u+q)\) with \(q=\operatorname{sgn}P_j\). Set
\[
 \sigma=\max(M_j^{-1},|V_j(0)|,r),\qquad
 d_j/\sigma^2\to d_*(u)=\epsilon^2+(\beta+\gamma u)^2
\]
on compact sets, with the three coefficients not all zero since the axial slope is nonzero and \(v=o(r)\). If \(d_*(0)=0\), the scaled height \(\sigma^2 R_0/M^2\) tends near \((-q/2,0)\) to
\[
                    -\frac{(U(u)+bw^2)^2}{\gamma^2u^2}.
\]
This has a nondegenerate stationary point there with positive \(u\)-curvature. If \(q=1\) its gate is positive, already impossible. If \(q=-1\) this is the case \(k=1,\ b>0\) from \(\lambda=0\), so the \(w\)-curvature is positive as well, giving a forbidden minimum.

If \(d_*(0)>0\) and \(qb<0\), use the strip in \(u\) between \(-q\) and 0, truncated at sufficiently large fixed \(|w|\), and minimize the height on its closed part \(q h\ge0\). The large-\(|w|\) faces miss this set. On the face \(u=0\) the scaled loss tends uniformly to zero on this set, since \(q h/M\) is bounded above by \(o(1)\) there and \(d_j/\sigma^2\) stays positive. At the other end choose the face a little beyond \(-q\), so it misses the set as well. The rest of the boundary has zero gate. At \((-q/2,0)\) the scaled height is uniformly negative, again forcing a minimum. This finishes the \(\lambda=0\) case since there \(q=-k\).

Hence \(\alpha\ge0\). For \(b<0\) this forces \(\alpha>0\) by the nonzero angular witnesses in the repeated-line argument, whence \(P_j\gtrsim\delta\), excluded as just shown with \(q=1\). For \(b>0\) we still need to exclude \(P_j>0,\ P_j\gg\sqrt S\) when \(d_*(0)>0\). In this case near the origin of the last chart \(U+bw^2\) has a strictly positive quadratic part. A small fixed disk boundary has positive gate and uniformly negative scaled height, while the scaled height at zero tends to zero. This gives one positive-gate maximum in the disk. Indeed any nonpositive side is compact in the interior, so maximizing \(R_1\) on it and then improving by first-order agreement precludes the maximum of \(R_0\) being there. This maximum tends to \((0,0)\) in the chart, thus \(t=o(P_j)\).

Use now the earlier chart \(r'=\max(\delta,|B_j|,a_j^2),\ t=r' u,\ v=t\sqrt{r'}\,y\) with parameters \(D,p,z\) as there. We have \(p\ge z^2/(4b)\) by the present sign of \(P_j\), and \(P_j=O(r')\). If \(p=0\), then \(z=0,D=1\), giving the nonreal pair already noted. If \(p>0\), the cubic \(\Pi\) has at least one root with \(T>0\), or a nonreal root with \(T\ne0\). Indeed for strict inequality \(T\) is strictly positive on the real axis. At equality, \(z\ne0\), and the only real zero of \(T\) is a simple zero of \(\Pi\) since the term \(3(y^2+D)T''\) is positive there. Thus the regular zero graph gives either a nonreal point or a further positive gate with \(t\) comparable to \(r'\), disjoint from the disk maximum.

This proves the \(P_j\) exclusion. The rest of the earlier cubic argument (including \(r_1\)) now applies with the regular substitution. The radial sign conclusions hold even when the radial derivative tends to zero: the real equation is \((F_j)_u=m(2-\epsilon_j m(d_j)_u)\) with the factor in parentheses uniformly positive. Thus the transverse-square case is impossible also with singular limiting gate.

Combining the cases excludes every divergent sequence normalized by \(M_j\) whose limiting \(V\) is not identically zero. The case \(V\equiv0\), where the coefficients of \(U\) dominate in norm, still has exceptions to the conic argument above.

### Reducing the quadratic-dominant exceptions

Return to \(M_jU_j+N_j W_jw\) with \(K_j=M_j/N_j\to\infty\), \(U\not\equiv0\). The barrier implies \(U(c)\ge0,\ U_2(e)\ge0\), and the cluster gives \(U(0)\ge0\). In fact the only remaining limiting possibilities are

* positive constant or square of a real affine function,
* linear through zero with strictly negative \(t\)-coefficient,
* a homogeneous quadratic.

To see the reduction, take \(Q=q_*\) as above. Every nonzero isolated complex intersection \(U=Q=0\) at which \(U\) is smooth gives an isolated stationary point of the limiting bordered equations at \(w=\mu=0\). In detail restrict \(G_1\) to the local curve \(U=0\) times the \(w\)-line. At this intersection \(v\ne0,\ (s,v)\ne(0,0)\) where \(s=1+t\). If \(D=s^2+v^2\ne0\), elimination leaves \(-v^2Q^2/D\), nonconstant with a critical zero. If \(D=0\) and the intersection is simple, the two residuals \(sw-Q,vw\) have independent differentials on the constraint, giving a nonsingular Hessian. If \(D=0\) and the intersection is multiple, the tangent of the constraint is the isotropic line of \(Q\) through the point. Thus \(D\) has a simple zero along it (the affine line of \(D=0\) does not contain the origin). At the point the tangential equation is therefore \(-D'w^2=0\). On the punctured curve the eliminated height is nonconstant with a zero of order at least three at the point. This proves isolation also in the last case. As the constraint gradient is nonzero this proves isolation including the multiplier. Local persistence contradicts reality.

If \(U(0)>0\), the isotropic-line argument above now gives \(U=U(0)+\gamma Q\) or \(U=A^2-\gamma Q\) for real affine nonconstant \(A\). In the latter case \(\gamma\ne0\) would give smooth nonzero intersections and is excluded. In the former case \(\gamma K>0\) gives a strictly positive quadratic dominating the correction everywhere away from \(c\) and no negative stationary point at \(c\) by the earlier escape test. Thus only the constant remains.

If \(U(0)=0\) and its linear part is nonzero, that part does not vanish on either isotropic line, so any nonzero intersection would be simple. It follows \(U=U_1+\gamma Q\). Vanishing \(U_t(0)\) is excluded by the transverse quintic slice with the small-denominator substitution above. Positive \(U_t(0)\) is excluded by the exterior angular witness \(t\asymp-S/\delta,\ v=O(S)\) (here the signed notation means \(t<0\) and \(|t|\asymp S/\delta\)). It forces \(h_j(0)\gtrsim S/\delta\), and the restriction on that scale to the limiting gate line not through zero has stationary zeros at the nonreal zeros of \(Q\), persisting by the same multiplier substitution. Thus \(U_t(0)<0\).

It remains to exclude \(\gamma K>0\) in this last case. Then \(U(c)>0\), and \(U=0\) is a smooth ellipse. The earlier quadratic-dominant proof applies except possibly at tangencies with \(W=0\) when \(N_j\to\infty,\ W(c)=0\). Even at these points every negative maximum has bounded multiplier \(m=K_j^2h_j/d_j\). Otherwise take a unit constant direction along the level lines of \(W_j\) and differentiate along it, using primes. We have \(d_j'/d_j,d_j''/d_j=O(1)\), \(h_j''\) uniformly positive, and
\[
 h_j'=\tfrac12 h_j d_j'/d_j+O(1/|m|).
\]
The full gradient equation with \(\nabla h_j\) bounded below implies \(|h_j|\gtrsim\sqrt{d_j}\), since \(\nabla d_j=O(\sqrt{d_j})\). Consequently \(1/|m|=O(|h_j|/K_j^2)\), and
\[
 R_0''=O(1)-m(2h_j''+O(|h_j|))>0,
\]
impossible. With bounded \(m\) the same implicit equations as before work in arbitrary regular \(h_j\)-coordinates, since \(h_j/d_j=m/K_j^2\). This gives the previous conic count without the transversality assumption. In particular the normal second derivative at bounded multipliers is still negative, since \((h_j/d_j)\nabla d_j=O(K_j^{-2})\). This proves the claimed reduction.

### Excluding the remaining linear gate

Use precisely the quintic of [00-eight](../proofs/00-eight.md), with subsequent perturbations small also in the \(X=\tau Z\) chart. Write \(l=x+3y,\ r=y/l,\ v=\lambda l\), \(\lambda>0\), as in the angular calculation. In these coordinates the linear \(U\) through zero with \(U_t<0\) must be a **positive** multiple of \(y+d l\). Indeed \(B(-3,1)>0,\ B(e)<0\) fixes the sign of \(y\) along \(+e\) as negative. Normalize the first-graph gate \(h_j\) by this positive multiple.

We have \(d\ge .14\). In fact the first remote maximum tends as \(m\to\infty\) in the original unrotated coordinates to a negative point on the first axis, with second coordinate times \(\sqrt m\) tending to zero. There \(v>0\), so \(l>0\). In the isometric coordinates \((u,\sqrt m\,v_{\rm orig})\) the covector \(l\) is proportional to \((-e_2,e_1/\sqrt m)\). Thus the direction of this maximum tends to the minimizer of \(q_0\) at fixed positive \(l\), giving
\[
 r\to-\frac{-3-\operatorname{Re}z}{|3+z|^2}<-.14 .
\]
This strict bound holds for fixed sufficiently large \(m\) in the limit of the later scales. Gate positivity at that maximum proves the claim.

Set \(C_j=h_j(0)\) in this normalization. By the inner stationary point tending in \(\tau\)-coordinates to the tenth box of 00-eight we have
\(\liminf C_j/\tau\ge 1+3d-10^{-19}(1+4d)>1/.71\).
In the coordinates divided by \(C_j\), the limiting gate zero line is \(y+d l=-1\). Divide \(R_1\) by \(S C_j^5+C_j^6\). Passing to a subsequence gives one of the following restrictions to this line up to positive factors.

* For \(C_j/\tau\) bounded, putting \(k=\lim\tau/C_j\), use \(k^5 f(x/k,y/k)\). We have \(d\le .246\) by the negative \(l\) witness on the angular scale with \(-.246<r<-.245\), since \(C_j=o(S)\).
* Otherwise only the homogeneous quintic and the sextic survive. Use \(\mathcal B-k l^2 q_0^2\), \(k\ge0\), or just \(-l^2 q_0^2\). This follows directly from the expansion of \(P+Q_3^2/D_0\), the quintic coefficient being \(\kappa S\) and the sextic coefficient \(-\lambda^2\) before rescaling. The last pure sextic has nonreal stationary points at the zeros of \(q_0\).

In both polynomial families the restricted derivative has a nonreal zero. Here is an exact verification. Put \(a=q_0(1-3r,r), b=\mathcal B(1-3r,r), z_1=r+d\). On the line \(l=-1/z_1\), multiply the derivative with respect to \(r\) by \(-z_1^6\) in the first case or \(-z_1^7\) in the second. Multiply also by \(169148900/10^7\) in the first case. We get respectively
\[
 g=\frac{169148900}{10^7}\sum_{n=1}^5(-k z_1)^{5-n}(z_1 f_n'-n f_n),\qquad
 p=z_1^2 b'-5z_1 b+k(z_1(a^2)'-6a^2),
\]
where \(f_n=f_n(1-3r,r)\) denotes the homogeneous degree \(n\) part. The projective change preserves nonreality. For either real polynomial \(P\), all roots real would imply \(\operatorname{Im}(P'\overline P)\le0\) throughout the upper half-plane by logarithmic differentiation.

Run `python3 work/1983-5/experiments/12-line.py` from the root without optimization. The [certificate](../experiments/12-line.py) finds a strictly positive value for every parameter pair. For \(g\) use \(d=(.14+.246u)/(1+u), k=.71w/(1+w)\), \(u,w\ge0\), and multiply the test by \((1+u)^{10}(1+w)^8\). For \(p\) take \(d=.14+u,\ k=(1+u)w\), degrees at most \(4,2\) in \(u,w\). Dividing coefficients by the corresponding binomial factors gives the Bernstein control values after division by \((1+u)^m(1+w)^n\) in the respective degrees and compactifying each half-line to the unit interval by \(s\mapsto s/(1+s)\). The code bisects alternating parameters by repeated midpoint averaging, testing all coefficients at once for each listed upper half-plane point. The two outputs are 1 and 96 terminal rectangles. Each has one test with every control value above \(10^{-11}\).

Only \(p\) uses an approximate root. The script verifies radius \(10^{-28}\) by linear dominance. For \(|r|\le1\) the coefficient one-norm of \(a\) is below 100 and its error below \(10^{-25}\), so \(a^2\) has coefficient error below \(10^{-22}\). After division by \((1+u)^2(1+w)\) the values of \(p,p'\) at the test points are bounded by \(10^7\) by direct triangle inequalities, and their errors by \(10^{-19}\), since \(|z_1|\le2(1+u)\). Thus the normalized test error is less than \(10^{-11}\).

Finally in the scaled coordinates use \(h_j/C_j\) as transverse coordinate. The penalty coefficient apart from the reciprocal of \(d_j\) tends to infinity since \(K_j^2 C_j^2/(S C_j^5+C_j^6)\to\infty\). The bounded analytic denominator poses no problem by the multiplier substitution of the regular-gate section even at complex zeros. The nonreal stationary point therefore persists in the full system, excluding this case.

### Homogeneous quadratic limits with distinct lines

Suppose \(U\) is homogeneous quadratic, not proportional to \(Q\), with two distinct projective zeros. Necessarily \(U(e)>0\), since at a simple axial zero small transverse changes on either side of the pole would give negative values at height above \(-1/2\) on both sides. Restrict \(R_1=-v^2Q^2/[(1+t)^2+v^2]\) to each line of \(U=0\). Away from zero and the denominator every isolated stationary point persists with multiplicity. In local coordinates \((h_j,r)\) use \(h_j=K_j^{-2}d_j m\) and \(R_{1,h_j}-2m+K_j^{-2}m^2(d_j)_{h_j}=0\). These implicit equations for \((h_j,m)\) are regular even if \(d_j\to0\), and the remaining equation tends to the restricted derivative. These are lifted equations by the multiplier substitution above. Real multipliers have the gate sign.

On a nonreal line \(v=zt\), \(Q(1,z)\ne0\), the radial derivative has roots
\[
                   6+10t+4(1+z^2)t^2=0 .
\]
Even at \(z=\pm i\) one remains, and none can be at a denominator zero since this would be a multiple denominator root. This contradicts reality. A vertical line \(t=0\) would give nonreal roots by direct differentiation as well. Thus we have real slopes \(z_1<z_2,\ 0<|z_i|\le1/\sqrt{24}\), and write \(U=t^2u(z)\).

For each slope take the radial root with larger \(x=-1/t\), so \(x=1-a,\ 0<a\le1/6,\ z^2=a(1-3a)/2\). At distinct radial roots this is a minimum by differentiating \(-1/[x^4((x-1)^2+z^2)]\) times a positive constant. Thus its limiting multiplier must be nonpositive, since the unique positive-gate stationary point must be a maximum. Indeed restriction of the actual second height to the small normal graph retains the positive radial curvature, the loss there being \(K_j^{-2}d_jm^2\). At a double radial root a positive multiplier would give two positive-gate real points by persistence and simplicity, likewise impossible.

The multiplier sign is that of \(-L(z)/u'(z)\), with \(A(z)=q(1,z)>0\) in the rotated coordinates and
\[
                 L(z)=A'(z)+\frac{2a}{z(1-a)}A(z),
\]
by logarithmic differentiation of \(-R_1\) at fixed \(t\). The second coefficient extends smoothly at zero. For large \(m\) in \(q\), \(L\) has just one zero \(z_*\) on the interval, simple with sign increasing through zero near \(-1/7\). Indeed \(A/m\to e_1^2(z+1/7)^2\), and the absolute value of \(2a/[z(1-a)]\) is at most two by the displayed relation. Thus \(L/m\) converges uniformly to a function with the stated strict signs off its single zero and in \(C^1\) nearby. At \(z_*\) the radial root is simple, and angular stationarity is simple after eliminating the radial variable. Thus \(R_1\) itself has a persistent stationary point there, requiring \(u(z_*)\ge0\).

If \(u\) has negative leading coefficient the required signs are \(L(z_1)\ge0,\ L(z_2)\le0\), impossible. Otherwise they force \(z_1\le z_*\le z_2\), so \(u(z_*)\ge0\) forces equality at one end. There the limiting multiplier vanishes, but the actual multiplier is positive. Indeed along the radial stationary graph using \(h_j\) as angular variable, the limiting height has strictly negative second derivative since \(L\) increases through zero. Here the radial direction at the stationary point agrees with the constant-gate direction by \(U=t^2u(z)\). The actual critical coordinate \(h_{*,j}\) is strictly positive by the first gate sign. The radial equation differs from first-height stationarity by \(O(K_j^{-2}m^2)\), now writing \(m\) for the multiplier. Hence
\[
          2m=c_j(h_{*,j}-K_j^{-2}d_j m)+O(K_j^{-2}m^2)
\]
with \(c_j\) bounded above and below by positive constants. Thus \(m>0\), impossible at the radial minimum.

Only positive multiples of \(q\) and signed squares remain among homogeneous quadratics.

### Positive definite quadratic and the shrinking negative cap

Suppose \(U=q\) after rescaling. Every negative-gate maximum tends to zero since the pole is excluded by \(U(c)>0\), and outside any fixed neighborhoods of zero and the pole the gate is positive, uniformly including infinity. On a fixed disk near zero \(h_j\to q\) analytically. Let \(z\) denote its minimum point and \(-a^2<0\) its minimum. Then \(a\to0,\ z\to0\), and the negative set in the disk is contained in a ball centered at \(z\) of radius \(C a\). Use \(h=h_j,\ d=d_j,\ K=K_j\) locally and let \(L\) be the supremum norm of the Hessian of \(R_1\) on this ball.

At any negative maximum write \(m=K^2 h/d\). Then \(|m|\lesssim L\). Indeed the Hessian of the loss is
\[
 \frac{2K^2}{d}(\nabla h-h\nabla d/d)^{\otimes2}
               +2m\nabla^2 h-(m^2/K^2)\nabla^2d .
\]
We have \(\nabla^2d\ge -Cd I\) by completing the square in the derivatives of \(W_j^2/D_{0,j}\) on this disk, where \(D_{0,j}\) is a positive unit. On a unit vector killing the first term, the remaining upper bound is \(-c|m|\) since \(m^2d/K^2=|m||h|\). Hence the assertion. The gradient equation implies \(|\nabla R_1(z)|\lesssim La\). In fact \(|\nabla d|\lesssim\sqrt d\) and \(|m|\sqrt d/K^2=\sqrt{|mh|}/K\lesssim a\), using bounded \(L\). Thus \(R_1\) varies by \(O(La^2)\) on the ball. Since the loss vanishes at the boundary of the negative cap, a strictly larger loss at the center would force a forbidden interior minimum. Consequently
\[
               \Lambda=K^2a^2/d(z)\lesssim L .
\]
In particular \(a/\sqrt{d(z)}\to0\), so \(d(z+aX)/d(z)\to1\) analytically on every bounded complex set by the squared affine formula. Also \(h(z+aX)/a^2\to q(X)-1\).

Take \(R=\max(|z|,\tau)\), so \(a=O(R)\) by positivity at a witness of size \(O(\tau)\). If \(R=O(\tau)\), the \(\tau\)-scale first height in units \(S\tau^5\) tends to \(f\). Otherwise on scale \(R\) in units \(R^6+S R^5\) the limit is a positive combination (allowing either coefficient to vanish) of \(B\) and \(-v^2 q^2\). These assertions hold analytically on compact sets directly by expansion, assuming the later perturbations negligible also at the inner scale. Denote the relevant height unit by \(E\). In both cases \(L\lesssim E/R^2\), so \(a^2\lesssim E/R^2=o(R^2)\). At the scaled center the limiting gradient vanishes. The possible Hessians there are all nonzero:

* The inner \(f\) has only Morse points by the exact certificate. Pure \(B\) has none away from zero (its one-variable polynomial is square-free, also following from the simple roots of \(a\) and the four simple real roots below with the radial values nonzero).
* For a mixture, after a constant rescaling the nonzero real critical points are Morse by the angular test. In fact \(3b'a-5ba'\), with \(a,b\) as in the linear test, has the factor \(a\) since \(a\mid b\); four sign changes are obtained on \((-.322,-.321),(-.246,-.245),(.125,.126),(.339,.340)\) by direct substitution using the stated root enclosure. This exhausts the degree six. The direction \(l=0\) cannot be critical by the nonzero \(B\) there. On the four intervals \(b\ne0\), for instance by Taylor evaluation about their midpoints.
* For pure \(-v^2q^2\), stationarity away from zero forces \(v=0\), and the Hessian has rank one.

Therefore \(L\asymp E/R^2\), and after subtracting the central first height and dividing by \(La^2\) the second height in cap coordinates tends to
\[
       b\cdot X+\tfrac12 X^t A X-\lambda(q(X)-1)^2,\qquad
                   \lambda=\lim\Lambda/L,\quad A\ne0 .
\]
Here \(b=0\) is impossible when \(A\) is invertible, since a first-height stationary point would persist inside the negative cap. If \(\lambda>0\), this polynomial has isolated real stationary points even over the complex numbers locally, with total multiplicity at most nine by Bézout. Indeed take \(q=|X|^2\) and diagonalize \(A\). The two equations are linear in the coordinates for fixed \(s=X_1^2+X_2^2\), with diagonal entries \(A_i-4\lambda(s-1)\). Away from their zeros substitution gives a nonidentical rational scalar equation by behavior at infinity. At a zero a free coordinate is fixed up to two choices by \(s\) unless both entries vanish and \(b=0\), already excluded. Thus at most nine stationary points can persist in the bounded cap, contradicting twelve maxima. The same applies for \(\lambda=0\) with \(A\) invertible.

It remains \(\lambda=0\) at the rank-one limit, where \(|z|\gg S\) and \(v(z)=o(|z|)\). Eliminate the transverse variable by stationarity in the cap chart. The first height has a regular normal solution throughout every fixed bounded tangential disk after scaling, since its limit is linear plus a strictly negative square in the normal variable. The second height's normal solution differs by \(O(\Lambda/L)\). Thus the reduced second height differs from the reduced first by \(-(\Lambda/L)(P_4+o(1))\) analytically, with \(P_4\) the restriction of \((q(X)-1)^2\) to the limiting normal stationary line, a quartic of positive leading coefficient.

For the reduced first height in physical coordinates write \(J(t)\), \(t_0=t(z)\). On a fixed small complex disk about \(u=1\) we have
\[
 J(t_0 u)=-\delta q(e)^2 t_0^6 u^6+S B(e)t_0^5 u^5+
                  o(A_*),\qquad A_*=\delta |t_0|^6+S|t_0|^5.
\]
Indeed in the \(|t_0|\)-scale chart the unperturbed ridge has nonzero normal curvature. Evaluation on the axis gives the stated two terms by expansion and the normal correction is \(O(|t_0|^6(\delta+S/|t_0|)^2)\). The normal solution agrees with the cap solution by local uniqueness. Thus the second and third Taylor coefficients of \(J(t_0+a x)\), taken together in absolute value, are at least \(c A_*(a/|t_0|)^3\), since the two derivative orders separate the powers five and six. The rest starting at order four is \(O(A_*(a/|t_0|)^4)\) on bounded disks. Normalize the tangential derivative in cap units by the larger of \(\Lambda/L\) and the largest absolute nonconstant coefficient through degree three of \(J(t_0+a x)/(La^2)\). It converges along a subsequence to a nonzero polynomial of degree at most three: if the loss survives, its cubic derivative term cannot cancel, and otherwise a first-height coefficient survives. Hence at most three zeros occur on bounded real intervals for large indices by local zero counting. This completes the positive definite exclusion.

### An affine square with bounded residual coefficients

The negative sign for a homogeneous square is already impossible: even for the transverse square use fixed small changes of the transverse variable at two axial points on opposite sides of the pole. Thus only positive squares of real affine forms (including constants) remain.

Suppose \(U=L^2\) with \(L\) affine nonconstant and \(L(0)\ne0\). Use coordinates \(r\) along its real zero line and \(n=L(X)\). By completing the actual gate square in \(n\) after the positive rescaling by \(\sqrt{M_j}\), take the new coordinate \(y\) so
\[
 H_{\rm actual}=y^2+p_j(r)+V_j(r)w-\beta_j w^2,\qquad
 n=o(1)(1,r,w)+O(M_j^{-1/2})y.
\]
Here the first term in the expression for \(n\) denotes an affine expression with coefficients tending to zero, \(p_j\) has degree at most two, \(V_j\) is affine and \(\beta_j\ge0\). These symbols are local. Suppose these three residual coefficients stay bounded. We exclude saturation.

In these coordinates the limiting negative of \(G_0\) is
\[
        P=(Q-sw)^2+v^2w^2+(y^2+p+Vw-\beta w^2)^2
\]
with \(s=1+t,\ v,\ Q=q_*\) restricted to \(L=0\), and \(p,V,\beta\) the residual limits. Write \(D=s^2+v^2\). The positive or negative definite \(Q\) on the line has two simple nonreal zeros. At either such \(r_0\) use \(w=0,\ y^2=-p(r_0)\), a stationary point. On the branch with gate zero this point is isolated: the remaining two equations are stationarity of \((Q-sw)^2+v^2w^2\), reducing away from \(D=0\) to the nonconstant \(v^2 Q^2/D\). At \(D=0\) the root is simple if nonreal, so the radial equation in \(r\) gives at most two \(w\)'s. Thus if \(p(r_0)\ne0\) the isolated nonreal point persists. Otherwise \(p=\gamma Q\), and it suffices to check isolation also on the other branch \(y=0\).

A stationary curve there through this point lies in the zero level, so the two-variable polynomial \((Q-sw)^2+v^2w^2+(\gamma Q+Vw-\beta w^2)^2\) has a repeated factor. A vertical one would require divisibility of the coefficient of \(w\), which has just a simple zero at \(r_0\) unless \(s=\gamma V\) identically. In this exceptional case the \(w^2\) coefficient at \(r_0\) can vanish only if \(D+V^2\) is proportional to \(Q\). In fact a vertical repeated factor is impossible even then: for \(\beta>0\) the \(w^4\) coefficient is constant nonzero, and for \(\beta=0\) the \(w^2\) coefficient is a nonzero real quadratic of degree at most two so cannot have a double nonreal zero. For generic real \(r\) the polynomial is strictly positive on the real \(w\)-axis by \(v Q\ne0\). Thus a nonvertical repeated factor is impossible in degree two. In degree four it forces two conjugate double roots in \(w\) for generic real \(r\), hence a perfect square
\[
                    (u Q-Vw+\beta w^2)^2,\quad u^2=1+\gamma^2,
\]
by comparing the cubic and constant coefficients (take a subsequence of identical sign). Choose the sign of \(Q\) positive here by also changing \(w\) to \(-w\) if needed. Comparing linear and quadratic coefficients gives
\[
 s=(\gamma+u)V,\qquad D=2\beta(\gamma+u)Q=\lambda Q .
\]
In particular \(u>0\). The line misses \(c\), and it is not parallel to the axis \(v=0\). At the axial point \(w=s/\lambda,\ v=0\), the only possible real zero of the two residuals on this line, \(\gamma Q+Vw-\beta w^2=(u+\gamma)Q/2>0\). Hence the quadratic inside the perfect square is strictly positive everywhere on the real plane, with positive definite quadratic part: completing the \(w\)-square leaves \(u Q-s^2/[2\lambda(u+\gamma)]\ge (u+\gamma)Q/2\). Its square has one simple real stationary point. On the zero-gate branch the radial height is \(v^2Q/\lambda\). Its derivative has degree at most three and \(D>0\) on the real line. Thus all real stationary points of the limiting system are isolated also over the complex numbers locally, with total local multiplicity at most seven. Indeed the \(y\)-equation is the product of \(4y\) and the gate. Local intersection multiplicities add over these factors. On the gate branch one eliminates \(w\) by \(D>0\), then uses the cubic derivative and the monic quadratic in \(y\).

To finish, all 24 negative-gate points would have to stay bounded in this chart. Near \(c\) they are excluded by \(U(c)>0\). Elsewhere \(|w_1|=|Q_3/D_0|=O(1+|X|)\). In the new coordinates at \(w=w_1\), gate negativity gives \(|y_1|\lesssim1+|X|\). Thus an escaping \(X\) has direction parallel to \(L=0\), and \(n=o(|X|)\). Moreover \(|H_{\rm actual}(X,w_1)|\lesssim (1+|X|)^2\). Completing the square in \(w\) at fixed \(X\) gives
\[
       |w-w_1|\le |H_{\rm actual}(X,w_1)|/(2\sqrt{D_0}),
\]
so \(|w|,|y|\lesssim1+|X|\) since the slope of \(y\) in \(w\) has squared magnitude \(\beta_j\). At such an escape divide the coordinates by \(|X|\). The limit must be stationary for the degree-four top of \(P\), hence on its zero set by Euler. This is impossible already for the first two squares since the line direction is not axial. All negative points therefore remain bounded, contradicting the multiplicity bound. This settles the remaining square exception for bounded residuals.

### Unbounded residual coefficients at the affine square

Take \(A_j=\max(\|p_j\|,\|V_j\|,\beta_j)\to\infty\) in the preceding completion, divide those three coefficients by \(A_j\), and rescale the completed \(y\) by \(\sqrt{A_j}\), reusing the letters. Then \(A_j/M_j\to0\) by the assumed dominant square. In particular
\[
 H_j=y^2+p_j(r)+V_j(r)w-\beta_j w^2,\quad
 n=\alpha_j(r,w)+b_j y,\quad b_j\asymp\sqrt{A_j/M_j}\to0
\]
with \(\alpha_j\) affine tending to zero. The actual gate is \(A_jH_j\). Denote the transformed first height by \(F_j\). Use the stationary equations in \((r,w,y,\mu)\) of
\[
            T_j=F_j-2\mu H_j+\sigma_j^2\mu^2,\qquad \sigma_j=1/A_j .
\]
Here \(F_j\to F=-(Q-sw)^2-v^2w^2\), with the same line restrictions as before. Every stationary point at finite \(j\) corresponds exactly to a second-height stationary point.

Again take a nonreal \(r_0\) with \(Q=0\), and \(w=\mu=0,\ y^2=-p(r_0)\). On the limiting branch \(\mu=0\) this point is isolated by the same argument as before. Thus \(p=\gamma Q\) or else we are done. On \(y=0\) the remaining constraint is \(P=\gamma Q+Vw-\beta w^2=0\). If it is smooth at the point, the only way to lose isolation is for \(F\) to vanish identically on its local curve. A nonvertical such curve would give
\[
          \gamma(s\pm iv)^2+V(s\pm iv)-\beta Q=0.
\]
Hence \(V=-2\gamma s,\ \beta Q=-\gamma D\), with \(\beta>0\) and \(\gamma Q<0\) at real points. The line misses \(c\). In the original coordinates the coefficient of \(w\) in the actual gate, normalized by its coefficient norm, tends up to scale to \(L\). Indeed in undoing the completed square its normal slope has magnitude comparable to \(\sqrt{A_jM_j}\) since \(\beta>0\), and the residual \(A_j V_j\) is of smaller order. Thus the positive pole maximum argument applies. There is also a negative first-graph point tending to a fixed point of the line with \(v\ne0\): take \(y=0\) and solve \(w=Q_{3,j}/D_{0,j}\) by regular substitution since \(n_w\to0\). Its limiting normalized gate is \(\gamma Q\,v^2/D<0\). This forces a second positive maximum outside a small fixed circle about the pole as before.

There remain just two failures of regular isolation, a singular constraint \(P=-\beta w^2,\ \beta>0\), or a vertical curve \(P=\gamma Q,\ \gamma\ne0,\ D=\lambda Q\). We count zeros near the nonreal critical line in each.

**Local degree convention.** Let \(z\) denote one complex parameter, and \(x\) the other complex variables. Consider a limiting critical curve \(x=x_0(z)\) on a disk, isolated as a set in a small tube there, with the transverse Hessian invertible on its boundary circle. For nearby potentials, on the circle solve the transverse equations near the graph and take \(g(z)\) to be the derivative of the reduced potential there. Provided this never vanishes, the number of critical points with multiplicities in the tube equals the count for the limiting potential plus a small linear term \(\epsilon z\), **plus** the winding of \(g\). For clarity, use the Brouwer degree of the full complex gradient at zero. The outer tube wall has no zeros throughout a small deformation. On the parameter circle away from a small neighborhood of the graph the full gradient is likewise separated from zero. Near the graph the transverse equations themselves give complex coordinates by invertibility. Thus on this face one may replace the last component by its value at transverse zero, interpolating while keeping the other components fixed and using a cutoff away from that zero. The change in degree between the two boundary maps is the change of winding in this last component: interpolate between the two maps on a thin added annular collar, fixing the transverse coordinates in these charts. Outside the chart one may use the small deformation of the original maps, with those cutoffs. All zeros of the interpolating map in the collar have transverse coordinate zero, where its degree reduces to the planar annulus degree by the identity in the transverse coordinates. The inner scalar boundary map is constant \(\epsilon\). This gives the formula including its sign, by additivity of degree. The potentials here are holomorphic for each endpoint, so a positive count forces a critical point. We use sufficiently thin tubes so \(r\) stays nonreal throughout.

**Singular constraint.** Take \(z=\mu\). The limiting critical line has \(r=r_0,\ w=y=0\). It is isolated as a set on any bounded disk: for \(\mu\ne0\) stationarity gives \(y=0\), hence \(w=0\) and \(r=r_0\), and for \(\mu=0\) use isolation for \(F\). Solving first in \(r\) is regular since \(F_{rr}=-2Q'^2\ne0\). The transverse quadratic terms after this elimination are
\[
                 (2\beta\mu-v(r_0)^2)w^2-2\mu y^2 .
\]
The two distinct singular parameters are \(0,\mu_*=v(r_0)^2/(2\beta)\). Use a disk containing both. With a small linear perturbation \(\epsilon\mu\) there are four nearby points. Two have \(\mu=0,\ w=0,\ y^2=\epsilon/2\), and two have \(y=0,\ w^2=-\epsilon/(2\beta)\) with \(r\) determined by \(F_r=0\) and \(\mu\) by \(F_w+4\mu\beta w=0\), tending to \(\mu_*\). All are simple.

Complete the \(w\)-square in the varying constraint to write \(H_j=y^2+a_j(r)-\beta_j w^2\) by an affine shift tending to zero. At \(w=y=0\) write \(r_j\to r_0\) for the nearby solution of \(F_{j,r}=0\) after this shift. Set
\[
 \eta_j=\max\big(|a_j(r_j)|^{1/2}, |a_j'(r_j)|,\sigma_j,
                         |F_{j,w}(r_j,0,0)|, |F_{j,y}(r_j,0,0)|\big).
\]
It tends to zero and is positive. On compact parameter sets off the two poles subtract \(F_j(r_j,0,0)\), put \((r-r_j,w,y)=\eta_j(\rho,W,Y)\), and divide the potential by \(\eta_j^2\). The limit after a subsequence is
\[
 -(Q'\rho-s W)^2-v^2 W^2+
       B W+C Y-2\mu(a+b\rho+Y^2-\beta W^2)+\sigma^2\mu^2 ,
\]
where the line quantities are evaluated at \(r_0\) and \(a,b,\sigma,B,C\) are the corresponding normalized coefficients. At least one is nonzero. Also \(b/Q'\) is real: the coefficient limit of \(a_j/\eta_j\) is a real quadratic proportional to \(Q\), since both its value and derivative are bounded at the varying nonreal \(r_j\) and its value tends to zero. Boundedness of the coefficients follows by injectivity of evaluation with derivative on real quadratics at a nonreal point.

The limiting transverse critical value is
\[
 -2\mu a+(\sigma^2+b^2/Q'^2)\mu^2
 -\frac{(B-2\mu b s/Q')^2}{4(2\beta\mu-v^2)}
 +\frac{C^2}{8\mu}.
\]
It is nonconstant. Otherwise the quadratic coefficient at infinity forces \(\sigma=b=0\), and then the poles and linear term force \(C=B=a=0\). Regular transverse elimination therefore gives convergence of \(g_j/\eta_j^2\) to its derivative on circles avoiding poles. This rational derivative has winding at least \(-3\) on a sufficiently large fixed circle. Indeed its denominator divides \(\mu^2(\mu-\mu_*)^2\); winding \(-4\) would require a constant nonzero numerator over that denominator, impossible since the simple residues of such a fraction are nonzero. Thus the degree is positive.

**Vertical curve.** Take \(z=w\), \(P=\gamma Q,\ D=\lambda Q\). The critical graph has \(r=r_0,\ y=0\),
\[
                \mu=\mu_0(w)=(2s w-\lambda w^2)/(2\gamma)
\]
with \(s=s(r_0)\ne0\). It is isolated on compact disks by the same branch decomposition, and the transverse Hessian is invertible off \(0,w_*=2s/\lambda\) since \(Q'\ne0\). Adding \(\epsilon w\) gives four points. Indeed \(y=0\) would give \(r=r_0,\ F_w=0\), impossible. Thus \(\mu=0\), and \(F+\epsilon w\) has one nearby critical point at each of the two limiting values, by \(F_{ww}=0,\ F_{rw}\ne0\) there. In each case \(r\ne r_0\), giving two simple solutions for \(y\).

In the varying potentials at \(y=0\) first solve the \(r,\mu\) equations. This is regular throughout any fixed disk by the limiting off-diagonal entry \(-2\gamma Q'\). Call the critical value \(E_j(w)\). Away from the two poles further elimination of \(y\) gives
\[
             g_j(w)/b_j^2=E_j'(w)/b_j^2+
                  \frac{d}{dw}\left(\frac{B(w)^2}{8\mu_0(w)}\right)+o(1),
\quad
 B(w)=2s w Q_n-D_n w^2
\]
at \(r_0,n=0\). Indeed the linear \(y\)-coefficient divided by \(b_j\) tends to the normal derivative \(B\) and the quadratic coefficient tends to \(-2\mu_0\). The expansion is analytic on compact sets off the poles. At \(w_*\) we have \(B(w_*)\ne0\): \(D-\lambda Q\) vanishes on the line but has nonzero normal derivative there at \(r_0\). Otherwise the remaining real affine factor would vanish at that nonreal parameter, hence on the whole line, impossible since \(D-\lambda Q\) is negative at \(c\) and positive at the origin. Thus the displayed derivative has a double pole at \(w_*\) and is regular at zero.

Here \(E_j'/b_j^2\) is holomorphic on any fixed disk for sufficiently large \(j\), and satisfies a nonzero polynomial relation of uniformly bounded degree in argument and value. Indeed the graph near the solution is cut out by the two polynomial stationarity equations and the equation for the partial \(w\)-derivative divided by \(b_j^2\), of uniformly bounded degrees. Its curve component has bounded degree by Bézout, and projection to two coordinates does not increase degree, as is seen by slicing with a generic line. Normalize a relation to coefficient norm one and pass to a nonzero limit. Choose a large circle enclosing both parameters and avoiding the zeros of the leading nonzero coefficient in the value variable of this limiting polynomial. On a small closed annulus there all bounded roots of the limiting polynomial lie inside a fixed radius. By uniform convergence the selected branch either tends uniformly to infinity or stays uniformly bounded after a subsequence: every fixed larger compact range of moduli is eventually avoided, and the annulus is connected. In the first case \(g_j\) has the winding of a holomorphic function, nonnegative. In the second, by the maximum principle and compact convergence on a slightly smaller disk, the limiting derivative sum has only the one double pole, which cannot cancel. Shrink the circle slightly avoiding its zeros. This gives winding at least \(-2\). Both cases give positive local degree, completing the exclusion of the affine square off the origin.

### A homogeneous square with bounded residuals

The same completion works when \(L(0)=0,\ L(e)\ne0\). The line misses \(c\), and its direction is nonaxial. Suppose again the residuals \(p_j,V_j,\beta_j\) stay bounded. As before all 24 negative points remain bounded in the completed coordinates. The gate-zero stationary branch contributes total real local multiplicity at most 14: after eliminating \(w\) by \(D>0\) the derivative of \(v^2 Q^2/D\) has numerator of degree at most seven, and the gate is monic quadratic in \(y\).

On the other branch \(y=0\), the real stationary points of
\[
   A(r,w)=(Q-sw)^2+v^2w^2+(p+Vw-\beta w^2)^2
\]
are isolated over the complex numbers locally. For \(\beta=0\), eliminate \(w\) by \(D+V^2>0\), obtaining a rational function that grows to infinity since it dominates \(v^2 Q^2/D\). For \(\beta>0\), the degree-four top is positive definite. A stationary curve through a real point would force \(A-C\) to have a repeated factor for some real level \(C\). A real line factor is impossible by the top sign. A repeated nonreal line also gives its conjugate, and a repeated quadratic exhausts the degree. Hence \(A-C\) would be a square, necessarily \((\beta w^2-Vw+B)^2\) by comparison in \(w\). This gives \(B=D/(2\beta)-p,\ D V=2\beta s Q\), impossible since \(D\) has nonreal roots, \(s\) only real roots and \(Q\) is a nonzero multiple of \(r^2\) with origin at \(r=0\). Bézout therefore bounds the real local multiplicities on this branch by nine. The product rule gives at most \(14+9=23\) in all, a contradiction.

### Two pole exclusions for nonconstant squares

Take \(U=L^2\) with \(L\) affine nonconstant and \(L(c)\ne0\). If the actual auxiliary coefficient does not tend to zero, on a subsequence \(W\not\equiv0\); write \(b=\lim N_j^{-2}\).

If \(W(c)\ne0\), there is one positive-gate maximum near the pole as before. Choose orthogonal coordinates centered at \(c\), with a common dilation such that \(L=L(c)(1+x)\), and write \(W/W(c)=1+g x+h y\). Away from \(c\) the limiting negative second height in units \(K_j^2\) is up to a positive factor
\[
  \frac{(1+x)^4}{b'+(1+g x+h y)^2/(x^2+y^2)},\qquad b'\ge0 .
\]
On the stationary branch \(y=h x^2/(1+g x)\) it is \(x^2(1+x)^4/(1+2g x+kx^2)\), \(k=g^2+h^2+b'\). If \(h^2+b'>0\), take a maximum between \(-1\) and zero. Its derivative numerator after removing axial factors is \(2kx^3+5gx^2+(3+g)x+1\), which at \(1+gx=0\) equals \(2(h^2+b')x^3\). If \(h=b'=0\), take a root of \(2gx^2+3x+1=0\), possibly nonreal. None is forbidden unless \(g=1\), in which case use \(-1/2\). The point is isolated since the transverse stationary equation is simple (in the complex case \(h=0\)) and the restricted function is nonconstant. Persistence forces a nonreal point or another positive gate.

Suppose \(W(c)=0\). Let \(c_j\) be the center of the first denominator, \(\delta_j=D_{0,j}(c_j),\ u_j=W_j(c_j)\). Thus \(\delta_j\sim\delta,\ Q_{3,j}(c_j)=O(\delta_j)\). Write \(g\) for the unit gradient direction of \(W\). In \(X=c_j+r(g+y g^\perp)\) the height \(R_0/K_j^2\) is analytic in \(r,y,u_j/r,\delta_j/r^2\) near zero, converging analytically in these independent arguments. Indeed \(D_{0,j}/r^2\) has limit \(1+y^2+\delta_j/r^2\) in this notation, \(W_j/r=u_j/r+\nabla W_j\cdot(g+y g^\perp)\), and \(Q_{3,j}/r\) uses only the extra term \((Q_{3,j}(c_j)/\delta_j)r(\delta_j/r^2)\). Thus in the last two arguments \(u,v\) the limiting height is
\[
            -L(c+r(g+y g^\perp))^4
                  \big/\left(b+\frac{(|\nabla W|+u)^2}{1+y^2+v}\right).
\]
Eliminate \(y\) by its nonzero second derivative. Both first derivatives in \(u,v\) remain nonzero at zero. At \(u=v=0\) the reduced limit has nonzero linear coefficient in \(r\) if \(\nabla L\cdot g\ne0\), otherwise nonzero quadratic coefficient since the pure \(r\) derivatives vanish but the mixed \(r,y\) derivative is nonzero.

Call the actual first two coefficients at \(u=v=0\) \(a_j,b_j\). Choose \(\rho_j\to0\) by balancing
\[
 \max(|a_j|\rho_j,|b_j|\rho_j^2)
          =\max(|u_j|/\rho_j,\delta_j/\rho_j^2).
\]
Subtract the constant at zero, divide by this common size and put \(r=\rho_j z\). On complex compact annuli the reduced heights tend along a subsequence to a Laurent polynomial with powers in \(\{-2,-1,1,2\}\) and both signs of powers present. This follows by analytic Taylor expansion since the common size tends to zero and dominates a fixed multiple of \(\rho_j^2\). Applying \(z\,d/dz\) gives at least two nonzero roots counted with multiplicity. Both persist, and if real have positive gate since \(h_j\to U(c)>0\) in this chart. This is impossible.

There is a simpler test if the actual auxiliary coefficient tends to zero. Set \(w=M_j z\), divide the actual \(G_0\) by \(M_j^2\), and center and normalize its quadratic denominator by affine changes approaching translation to \(c\). This gives
\[
          A_j(X)+2 z B_j(X)-(d_j+|X|^2)z^2,\qquad
      A_j\to-L(c+X)^4,\quad B_j\to0,\quad d_j>0,\ d_j\to0.
\]
At \(\xi=1/z\) near zero the spatial equations solve regularly as \(X=\xi\nabla B_j(X)+\xi^2\nabla A_j(X)/2\). In the limit \(X=\xi^2 a+O(\xi^4)\) with nonzero real \(a\). The remaining equation
\[
          \xi B_j(X)-d_j-X\cdot X=0
\]
therefore has four nearby roots with multiplicity, all nonzero. None can give a real negative-gate point by the pole escape exclusion since \(U(c)>0\). This again contradicts saturation. In particular all homogeneous squares except the axial \(U\propto v^2\) are excluded.
