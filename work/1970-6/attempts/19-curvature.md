# [1970-6](../../../catalog/1970/1970-6.json) · Nonpositive curvature on a flat two-torus

29 December 2026. **Candidate theorem.** Let \(X\) be any smooth steady incompressible Euler field on any flat two-torus, with the usual kinetic metric on its area-preserving diffeomorphism group. Then
\[
 \langle\!\langle\widetilde R(Y,X)X,Y\rangle\!\rangle\le0
 \quad\text{for every divergence-free }Y
 \qquad\Longleftrightarrow\qquad X(|X|^2)=0.
\]
Such flows have no conjugate points. The converse to this last implication is not claimed. There is no analyticity, isolated-zero or global stream assumption. The flow may have countably many nonconcentric nested circular annuli of motion separated by stagnant regions, as well as straight shear bands.

The comparison is with [Preston, *Nonpositive curvature on the area-preserving diffeomorphism group*, Proposition 3.1, Theorems 3.3, 5.3 and concluding questions](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Nonpositive_Curvature.pdf). In particular the paper asks about removing global stream, isolated and nondegenerate zero, and analyticity hypotheses. The following proof addresses the flat torus. It uses a pointwise-in-time inequality and a disk trace estimate to allow variations which freely cross every interface.

## The instantaneous form and necessity

Write \(\nabla_X X=-\nabla P\), and let \(\Pi\) be the orthogonal projection onto divergence-free fields. For smooth divergence-free \(Y,Z\), put
\[
 J(Y,Z)=\int\left(|Z+\nabla_X Y|^2-\nabla^2 P(Y,Y)\right)d\mu.
\]
Its minimum over \(Z\) is the negative of the curvature numerator above. Indeed the ambient space of maps to the torus has flat kinetic metric. The normal second fundamental form on the area-preserving subgroup is \((1-\Pi)\nabla_U V\) by differentiating a right-invariant field. Gauss gives the curvature numerator
\[
 \int\langle-\nabla P,\nabla_Y Y\rangle\,d\mu
 -\|(1-\Pi)\nabla_X Y\|_2^2,
\]
and the integral is \(\int\nabla^2 P(Y,Y)\) by divergence freedom. Equivalently this follows by projecting the material derivative in the second variation. The minimizing \(Z=-\Pi\nabla_X Y\) is smooth by the torus Fourier formula. Thus the desired curvature condition means precisely \(J\ge0\) for all pairs. The calculation works on smooth fields and extends to the usual Sobolev tangent spaces by density. Right invariance transports the curvature inequality along the steady geodesic. A Jacobi field vanishing at two times has zero integrated index, whereas nonpositive curvature forces this index to dominate the squared covariant derivative integral. Hence the field is identically zero.

For any smooth first integral \(f\), take \(Y=fX\). The numerator becomes \(\|\Pi(f\nabla P)\|_2^2\), since \(\nabla_Y Y=-f^2\nabla P\) and \(\nabla_X Y=-f\nabla P\). In particular nonpositivity implies \(df\wedge dP=0\). Use the globally defined Bernoulli function \(f=P+|X|^2/2\). Its differential is \(-\iota_X dX^\flat=-\zeta\iota_X d\mu\), with \(\zeta\) vorticity. Thus \(XP=0\), equivalently \(X(|X|^2)=0\), wherever \(\zeta\ne0\), also on the closure by continuity.

We justify extension across the interior of the irrotational set. First observe that on any regular open patch with \(X(|X|^2)=0\), the trajectories are locally parallel lines or concentric circular arcs. Indeed in a local stream coordinate \(H\), both \(|\nabla H|\) and \(\Delta H=\zeta\) depend only on \(H\), by the speed condition and steady vorticity transport. The unit normal \(N=\nabla H/|\nabla H|\) is locally a gradient, hence \(\nabla_N N=0\), and \(\operatorname{div}N\) depends only on \(H\). Thus each level arc has constant signed curvature, and its normal offsets are levels since \(N H\) depends only on \(H\).

Consider a connected component \(U\) of the interior of \(\{\zeta=0\}\). Both components of \(X\) are harmonic there by curl and divergence. If \(U\) is the torus they are constant. If \(X\) vanishes on its entire boundary the maximum principle gives zero inside. Otherwise take a regular boundary point and a small connected flow box with transverse coordinate \(H\). Vorticity therein is a function of \(H\) alone. The open irrotational part is a union of strips corresponding to open intervals in that coordinate. At least one strip belonging to \(U\) has an endpoint inside the box, since the boundary point is approached from \(U\) and is not interior to \(\{\zeta=0\}\). Its endpoint level is approached by levels with nonzero vorticity, since otherwise the interval could be extended. On each approaching level speed and signed curvature are constant across the box by the preceding patch argument. By smoothness this remains true on the endpoint arc. Thus the arc is straight or circular with constant nonzero speed.

On the strip side the stream is harmonic. Its value and normal derivative on the arc agree with an affine function for a line or a constant plus a multiple of log distance from the center for a circle. Their difference extends by zero across the arc as a distributionally harmonic function, by the two matching traces and integration by parts. It therefore vanishes locally by harmonic regularity and uniqueness. This gives the speed condition on a nonempty open subset of \(U\), hence on \(U\) by real analyticity of its harmonic velocity components. This proves necessity.

## Structure under the speed condition

Each connected component of \(\{X\ne0\}\) has in the universal plane the local geometry just proved. A connected lift is either straight with fixed direction or circular with fixed center by agreement on overlaps. Each trajectory is complete with constant nonzero speed and is the entire line or circle. A straight component therefore has constant pressure there. A circular lift is an open round annulus \(a<r<b\), allowing \(a=0\), with \(X=-\Omega(r)\partial_\theta\). No nonzero lattice translation preserves this lift, since its center would change. Distinct translates are disjoint, so \(b\) is at most half the shortest nonzero lattice length, as otherwise two equal-radius circles intersect. Its open outer disk embeds in the torus. At each positive boundary radius \(\Omega=0\) by maximality of the component. At a center \(\Omega\) stays bounded by smoothness and vanishing of the field there.

The filled outer disks of distinct circular components are disjoint or nested, with the smaller disk contained in the inner hole of the other in the nested case. To see this lift intersecting outer disks to intersecting disks in the plane. Slightly smaller outer circles lying inside the annuli cannot intersect. Two overlapping disks whose boundary circles cross transversely would violate this, so one contains the other. The inner disk's annulus is connected and disjoint from the containing annulus, hence lies in its closed hole, and the same holds for its circular convex hull. Equal disks would give overlapping annuli. A straight orbit cannot enter such a disk, since its lifted line would cross the annulus. Tangencies at boundary points need no identification of boundary data. On the stagnant set \(\nabla^2 P=0\) almost everywhere, since the smooth vector \(\nabla P\) vanishes there and at its density points also has zero derivative.

## The annular identity

Work on one such filled disk, lifting the smooth divergence-free fields to the plane. Choose smooth streams \(Y=J_0\nabla f\), \(Z=J_0\nabla g\), with \(J_0\) positive quarter-turn. No boundary condition is imposed. For a circle of radius \(R\) define
\[
 S_R(g)=R^{-1}\int_{\partial B_R}|g-\operatorname{mean}_{\partial B_R}g|^2\,d\ell
       =2\pi\sum_{m\ne0}|g_m(R)|^2
\]
by angular Fourier series. Write \(S_0=0\). The contribution of the annulus to \(J(Y,Z)\) is at least
\[
 S_b(g)-S_a(g). \tag{1}
\]
For the calculation fix order \(m\), writing \(f,g\) now for the two coefficients. Put \(D=g-im\Omega f\), \(E=g'-im\Omega f'\) where primes denote radial derivatives. In the rotating polar frame \(Y=(-im f/r,f')\), and
\[
 Z+\nabla_XY=(-imD/r+\Omega f',\ E+im\Omega f/r).
\]
The Hessian of pressure has eigenvalues \(\Omega^2+2r\Omega\Omega',\Omega^2\) since \(P'=r\Omega^2\). Thus after angular integration, dropping \(2\pi\), the contribution is the integral in \(dr\) of
\[
 r|E|^2+m^2|D|^2/r
 +2\Omega\operatorname{Re}[-im(D\bar f'+E\bar f)]
 -2m^2\Omega\Omega'|f|^2 .
\]
The last two terms integrate to \(2\operatorname{Re}\int -im\Omega'f\bar D\,dr\). Indeed \(D'=E-im\Omega'f\), and the total derivative discarded is \((2\Omega\operatorname{Re}(-imD\bar f))'\), zero at the positive ends and with zero limit at a center for \(m\ne0\). For nonzero \(m\) complete the square to obtain
\[
 \int_a^b \left(r|E-D/r|^2+(m^2-1)|D|^2/r\right)dr
 +[|D|^2]_a^b.
\]
At the positive boundaries \(D=g\), while at zero both nonconstant coefficients vanish. The mean order contributes \(\int r|g'|^2dr\). This proves (1), with Parseval justified by smoothness, or by first working on subannuli and taking limits.

## Filling gaps between nonconcentric disks

For an open round disk \(B\) of radius \(R\) and finitely many disjoint open subdisks \(B_j\) of radii \(R_j\), define \(S_B\) by its own boundary and center. Then
\[
 S_B(g)\le\int_{B\setminus\bigcup B_j}|\nabla g|^2d\mu+\sum_j S_{B_j}(g). \tag{2}
\]
To prove this let \(u\) be harmonic on the outer disk with outward derivative \((g-\operatorname{mean}_{\partial B}g)/R\). It is smooth up to the circle by the explicit harmonic Fourier extension with coefficients \(g_m(R)/|m|\) for \(m\ne0\). On **any** disk \(C\) of radius \(s\) and center \(z\) where \(u\) is harmonic,
\[
 s\int_{\partial C}|\partial_\nu u|^2d\ell
 =\int_C|\nabla u|^2d\mu+
 \tfrac12\int_C(s^2-|x-z|^2)|\nabla^2u|^2d\mu.\tag{3}
\]
Indeed normal and tangential derivatives have equal boundary squared norms by the Fourier series. Use \(\Delta|\nabla u|^2=2|\nabla^2u|^2\), integrate against the displayed weight, and apply Green's formula twice. For each nested subdisk its weight is bounded by the outer weight there, by the triangle inequality or by checking their affine difference on the smaller circle. Consequently (3) implies
\[
 \int_{B\setminus\bigcup B_j}|\nabla u|^2+\sum_j R_j\int_{\partial B_j}|\partial_\nu u|^2
 \le R\int_{\partial B}|\partial_\nu u|^2=S_B(g).
\]
By Green's formula on each disk separately,
\[
 S_B(g)=\int_B\nabla u\cdot\nabla g
 =\int_{B\setminus\bigcup B_j}\nabla u\cdot\nabla g
 +\sum_j\int_{\partial B_j}(g-\operatorname{mean}_{\partial B_j}g)\partial_\nu u .
\]
Cauchy gives (2). This proof allows tangencies, and equality of a child and its parent is trivial.

## Assembly

First retain only finitely many circular components. On their annuli use their actual contributions to \(J\). On every omitted circular component replace the integrand by \(|Z|^2\). Keep the straight components unchanged. This is only a truncation of an integral and requires no assertion about smoothness of a truncated vector field. In each retained outer disk with no descendants the hole contributes \(\int|\nabla g|^2\ge S_a(g)\) by (2). Thus its full contribution is at least \(S_b(g)\). Inductively apply (2) on each inner hole with the maximal retained subdisks there, and combine with (1). Streams chosen on different lifted disks agree on inclusions up to constants after choosing compatible lifts, which do not affect the estimates. This proves nonnegativity on all maximal retained disks. Elsewhere the terms are nonnegative pointwise almost everywhere by the straight and stagnant descriptions. There are at most countably many open components. Exhaust them by finite selections and use dominated convergence, since both the true integrand and \(|Z|^2\) are bounded. This proves sufficiency.

In particular a smooth compactly supported angular speed in a small Euclidean disk, extended as zero velocity outside, gives a nonconstant-pressure example on the flat torus. Its radial pressure primitive is constant outside and can be normalized to zero there. Disjoint annuli can be placed at different centers inside stagnant holes. This illustrates why the earlier analytic classification does not persist verbatim.

**Checks and limits.** Hand proof. The estimate controls arbitrary smooth tangent fields including harmonic parts. It proves no conjugacy under the speed condition. Failure of that condition implies a positive curvature direction, which alone does not prove conjugacy. The argument uses flatness in both parts and gives no corresponding equivalence on curved surfaces.

## Shorter necessity on arbitrary closed oriented surfaces

Reviewer 16 independently supplied the following argument, which avoids the irrotational continuation and works without flatness. On a curved surface add the term \(-\langle R(Y,X)X,Y\rangle\) to the integrand of \(J\), by the ambient sectional curvature term in Gauss. On any regular flow box take a local stream \(H\), a real compact smooth cutoff \(a\), speed \(v=|X|\), and \(b=-Xa+a(XP)/v^2\). Use test streams
\[
 f_n=a\sin(nH)/n,\qquad g_n=b\sin(nH)/n
\]
for \(Y,Z\). Since \(XH=0\), also after differentiation along \(X\) the error in \(Y=a\cos(nH)X+O(n^{-1})\) remains \(O(n^{-1})\). Hence
\[
 Z+\nabla_XY=a\cos(nH)\left(\frac{XP}{v^2}X-\nabla P\right)+O(n^{-1}).
\]
The ambient curvature term tends to zero by alternation. The mean of the squared oscillation is one half in the integral by integration by parts in the regular coordinate \(H\). Consequently
\[
 2\lim J(Y,Z)=\int a^2\left(|\nabla P|^2-(XP)^2/v^2-\nabla^2P(X,X)\right)
 =\int a^2 v X^2v ,
\]
using \(XP=-v Xv\). Thus \(X^2v\ge0\) on the regular set. The bounded speed is convex in time on each complete nonzero trajectory, hence constant. Conversely if speed varies, a patch with \(X^2v<0\) supplies infinitely many positive curvature directions, even a positive-definite subspace of unbounded dimension. Choose disjoint smaller patches there and one smooth pair with negative \(J\) in each. Every nonzero finite linear combination of the pairs has negative \(J\) by disjoint support. Minimizing over \(Z\) gives the assertion for the span of their \(Y\)'s. This concerns the curvature operator, with no automatic implication of negative index.

Verification update. Reviewer 16 independently recovered the square in (1) and checked the disk gluing. The argument above is preferable to the longer necessity proof when stating the theorem.

## A relevant prior statement and its scope

Reviewer 16 pointed out [Khesin, Lenells, Misiołek and Preston, *Curvatures of Sobolev metrics on diffeomorphism groups*, Theorem 5.1(2)–(3), p. 16](https://arxiv.org/pdf/1109.1816#page=16). Part (2) already states the flat higher-dimensional criterion. Part (3) states a dichotomy in flat dimension two between positive maximum sectional curvature and plane parallel or purely rotational fields, with proof by reference to Preston. The following qualifications matter.

* On the steady flat torus a *componentwise* reading of the two exceptional geometries is consistent with the present proof. A requirement of a single global choice is too strong. Place a nontrivial smooth shear supported in a narrow horizontal strip on a square torus and a smooth circular vortex in an embedded disk disjoint from its closure. Choose both profiles supported away from their positive-radius or strip boundaries. The accelerations add with no cross terms, and the pressure is the radial primitive on the disk, constant elsewhere. There are both nontrivial straight and circular orbits. The theorem above gives no positive direction. There is a zero direction by taking a nonzero field supported in a stagnant open patch, so the supremum is exactly zero.
* Taken for arbitrary fields, without stationarity, the literal assertion has an additional issue even locally. Add a nonzero constant vector \(C\) on the flat torus to a compact circular vortex \(X\). The Gauss numerator for each \(Y\) is unchanged. Indeed \((1-\Pi)\nabla_Y(X+C)=(1-\Pi)\nabla_Y X\) and \((1-\Pi)\nabla_{X+C}(X+C)=(1-\Pi)\nabla_X X\), since \(\nabla_C X\) is divergence-free. Yet \((X+C)(|X+C|^2)\) need not vanish. In Cartesian coordinates \(X=\Omega(r)(-y,x)\), \(C=(c,0)\), its value at \((r,0)\) is \(2cr^2\Omega\Omega'\). Select a radius where this is nonzero. Neither listed local form is possible there. The earlier cited Preston structure theorem has stationarity and additional hypotheses. No classification of nonsteady fields is asserted here.

## Geometry on arbitrary closed surfaces without assumptions on the zero set

Suppose \(M\) is a connected closed oriented surface and \(X\) is smooth, steady and satisfies \(X(|X|^2)=0\). The following extends the regular geometry behind [Preston's Theorem 3.3](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Nonpositive_Curvature.pdf). If the flow is not identically zero, there are only the following alternatives.

* \(X\) is a nonzero parallel field on a flat torus.
* The entire surface is a rotational cylinder closed by a translation of the angular variable at the two ends, with no zeros.
* Every connected component of the nonzero set is an embedded open cylinder \((a,b)\times S^1\), with \(a,b\) finite. The metric and velocity take the form
\[
 dr^2+\phi(r)^2d\theta^2,\qquad X=-\Omega(r)\partial_\theta,\qquad \phi,\Omega>0.
\]
At each endpoint either \(\phi=0\), \(|\phi'|=1\) and the cylinder closes at a pole, or \(\phi>0\) and the limiting circle is a smooth immersion with \(\Omega=0\). Both kinds of endpoint lie in the zero set. No assertion of embeddedness or disjointness of limiting curves is required.

Here is a proof including the possible infinite-length and nonclosed-orbit issues. On the regular set write \(v=|X|\), \(T=-X/v\), and choose the unit normal \(N\) so \((N,T)\) is positive. Then \(Tv=0\) and \(\operatorname{div}T=0\). In this orthonormal frame
\[
 \nabla_N T=\nabla_N N=0,\qquad \nabla_T N=\kappa T,\qquad
 [N,T]=-\kappa T,\quad \kappa=\operatorname{div}N.
\]
The vorticity \(-(Nv+\kappa v)\) is constant along \(T\), as is \(Nv\) by the bracket. Thus \(T\kappa=0\).

Every \(T\)-orbit is complete because \(v\) is a fixed positive constant there. Normal flow for short time maps such orbits to such orbits, stretching their length parameter by the factor \(\exp\int\kappa\,dr\), constant along the row by the bracket. More explicitly start at \(p\), flow by \(T\) for time \(t\), then by \(N\) for time \(r\). The resulting map has derivatives \(N\) and \(\phi T\), where \(\phi(0)=1\), \(\partial_r\phi=\kappa\phi\). This follows from the variational equation for the normal flow, and constancy of \(\kappa\) along each row gives independence of \(t\). There is a common short interval in \(r\) for all \(t\) by compactness of the level \(\{v=v(p)\}\). The construction continues uniformly over every compact subinterval of the maximal normal interval through \(p\), by the same argument at a positive minimum of \(v\) along that compact normal segment. Both forward and inverse normal maps preserve periodicity, so periodic and nonperiodic orbits each fill open subsets of the regular set.

If the initial orbit is nonperiodic, every open strip of positive transverse width around it has infinite parameter area since \(t\in\mathbb R\). Finite area of \(M\) forces two distinct parameter points to have the same image. They must have different \(r\)'s since each row is nonperiodic. Their values of \(v\) and \(\kappa\) coincide. Taking arbitrarily small strips proves \(Nv=N\kappa=0\) at \(p\) by Rolle's theorem. Applying this on the whole component, both functions are constant there. A component of positive constant speed has no boundary and is the whole surface. Integration of \(\operatorname{div}N\) gives \(\kappa=0\), hence the frame is parallel, proving the first alternative.

For a periodic orbit use angle \(\theta\) of period \(2\pi\), rescaling the initial \(\phi\) by the orbit length divided by \(2\pi\). Each row is a simple closed curve, since the inverse normal flow prevents earlier returns. The normal cylinder covers its whole regular component. Indeed its image is open and saturated by rows. At any regular limit point a short normal tube of its closed orbit is foliated by the same full rows. An intersecting row can therefore be flowed normally back to the limit orbit, and maximality of the normal interval places that orbit in the image. If different rows meet they coincide, and the normal flow returns to the original row after a positive length. The first return length exists by the initial tube and closedness of return times, with the normal flow extended by the repetition. The return map on the row is a constant-stretch orientation-preserving self-diffeomorphism, hence a rotation. This gives the second alternative by compactness of the resulting mapping torus.

Otherwise the open cylinder is injective, so \(\int\phi\,dr<\infty\). Its normal curves are geodesics and \(\phi''=-K\phi\), where \(K\) denotes Gaussian curvature along a normal curve. An infinite endpoint is impossible. Choose \(k>0\) with \(|K|\le k^2\). At least one unit of length from each finite endpoint, \(|\phi'/\phi|\le k\coth k\), by comparing the positive function on both unit intervals to the solution of \(y''=k^2y\) with matching value and derivative. Indeed the positive kernel for the zero-data equation gives \(\phi\le y\) in each direction. Thus the closed rows would have uniformly bounded geodesic curvature toward the infinite endpoint but arbitrarily small lengths by integrability of \(\phi\). This cannot happen on a compact smooth surface. A sequence of shrinking loops lies along a subsequence in a single relatively compact coordinate chart with uniformly controlled metric and Christoffel symbols. In arc length the coordinate velocities are bounded below in norm and have bounded derivatives, so on a short enough loop their integral cannot vanish.

At either finite endpoint the geodesic exponential gives a smooth limiting map and the Jacobi equation extends \(\phi\) smoothly. The common limiting speed must be zero or the normal construction would continue. If \(\phi>0\), the limiting map is a regular immersion and \(\Omega=v/\phi\) extends smoothly to zero using the tangential component of \(X\). If \(\phi=0\), all angles meet at one point and \(\phi'\ne0\) by Jacobi uniqueness. The outgoing unit directions there trace the unit circle with speed \(|\phi'|\) by the derivative of the Jacobi field at the pole. This is a covering of degree of magnitude one, since two identical directions would give coincident geodesics at equal small distance, contradicting injectivity. Thus \(|\phi'|=1\), and the angular speed extends smoothly along a ray by division by the simple zero, since \(X\) vanishes at the pole. This proves the structure statement.

## Strictly curved closed surfaces

Two consequences of the preceding structure are independent of any conjectured curved gluing rule.

**1.** On a connected closed oriented surface with nowhere zero curvature, *every* nonzero smooth steady flow has a positive sectional curvature direction. Compare [Preston, Propositions 6.4 and 6.5](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Nonpositive_Curvature.pdf). Here arbitrary zero sets and negative curvature are included.

To prove this, suppose the curvature operator is nonpositive. By the oscillatory argument speed is constant on trajectories. A rotational mapping torus with \(\phi''=-K\phi\) of strict constant sign is impossible by periodicity. Choose any regular component as in the structure proof. Reversing both coordinates and the sign of the velocity if needed preserves every curvature sign. We recall a local square also obtained by reviewer 16. Use streams of compact support on a subannulus and order one with \(D=g-i\Omega f\), \(E=g'-i\Omega f'\). The curved version of \(J\) in angular average is
\[
 \int\left(\phi|E|^2+|D|^2/\phi+2\operatorname{Re}\big[i(\phi'\Omega)'D\bar f\big]\right)dr.
\]
Indeed replace \(r\) by \(\phi\) in the two frame denominators and \(\Omega\) by \(\phi'\Omega\) in the connection terms of the annular calculation. The radial pressure Hessian is \((\phi'^2+\phi\phi'')\Omega^2+2\phi\phi'\Omega\Omega'\), and the ambient curvature correction cancels \(\phi\phi''\Omega^2\). Compact support kills the total derivative. Complex fields represent the sum for their two real parts.

At any interior zero of \(\Omega'\), the coefficient \((\phi'\Omega)'=\phi''\Omega\ne0\). Fix a real smooth compact \(D\) equal to one there and take \(f\) a purely imaginary bump of width \(\epsilon\), height \(L/\epsilon\) and sign making the cross term negative, setting \(g=D+i\Omega f\). Then \(E=D'+i\Omega'f\). Its extra squared cost is \(O(L^2\epsilon)\) while the cross term tends to a strictly negative multiple of \(L\). First choose \(L\) large then \(\epsilon\) small, a contradiction. Hence \(\Omega\) is strictly monotone, and we measure radius from its higher endpoint, so \(\Omega'<0\). This endpoint must be a pole since every nonpole endpoint has \(\Omega=0\).

Write \(b=\phi'+\phi''\Omega/\Omega'\). Completing the square in \(E\) and integrating by parts yields
\[
 \int\left(\phi|E-bD/\phi|^2+\big((1-b^2)/\phi-b'\big)|D|^2\right)dr.
\]
For any compact \(D\) the square may be killed by choosing \(f\) via \(i\Omega'f=bD/\phi-D'\). Thus \(\phi b'+b^2\le1\) everywhere in the open annulus. In the coordinate \(d\tau=dr/\phi\) the pole is at \(-\infty\), so \(b\le1\) everywhere. Indeed a value greater than one forces finite backward blowup by \(db/d\tau\le1-b^2\).

If \(K>0\), then near the pole (at radius zero) \(\phi'=1+O(r^2)\), \(-\phi''\ge c r\) and \(\Omega\) stays bounded below. Since \(|\Omega'|\) is bounded, \(b>1\) there, impossible. If \(K<0\), then \(\phi''>0\), so \(\phi'>1\) on the entire interior, the far end is not a pole, and \(\Omega\) must tend to zero there. Yet \(b\le1\) implies \(-\Omega'/\Omega\le\phi''/(\phi'-1)\), bounded near that finite endpoint. Again impossible.

**2.** On a connected closed oriented surface of strictly positive curvature, every nonzero smooth steady flow of constant speed along trajectories has actual conjugate times with bounded gaps. This uses a test of the type in [Preston, Theorem 1 and (6)](https://arxiv.org/pdf/2206.09537#page=3), including the case of a flat maximum of angular speed.

Choose a regular component as above. Use a temporal frequency \(\omega\) and stream \(f=\phi\chi e^{i\theta}\) compactly supported in its open cylinder. The harmonic index in angular average is
\[
 \int\left\{\phi^3(\Omega-\omega)^2|\chi'|^2+
 \left[\phi(1-\phi'^2)(\Omega-\omega)^2-K\phi^3(\Omega^2-\omega^2)\right]|\chi|^2\right\}dr.\tag{4}
\]
Indeed in the preceding compact-support expression take \(g=i\omega f\) and integrate the mixed derivative of \(|\chi|^2\) by parts. Equivalently substitute \(w=\phi(\Omega-\omega)\) in the radial stream formula, using \(\zeta=-2\phi'\Omega-\phi\Omega'\). The differential residual is \((1-\phi'^2)(\Omega-\omega)/\phi+\phi''(\Omega+\omega)\), giving (4) after multiplication by \(\phi w\).

The maximum \(M>0\) of \(\Omega\) exists on the completed compact interval. The ratio \((1-\phi'^2)/\phi^2\) is bounded, also at a pole by \(\phi''=-K\phi\) and \(|\phi'|=1\) there. Choose \(0<\omega<M\) sufficiently close to \(M\). On \(\Omega>\omega\) the coefficient of \(|\chi|^2\) is strictly negative by the positive minimum of \(K\) and the factorization \(\Omega^2-\omega^2=(\Omega-\omega)(\Omega+\omega)\). Choose one interval component of this open set, and approximate the indicator by smooth interior cutoffs with derivative \(O(1/\epsilon)\) within width \(O(\epsilon)\) of the two ends. The first term costs \(O(\epsilon)\) at a resonant end, by Lipschitz regularity of \(\Omega\), and \(O(\epsilon^2)\) at a pole by the cubic weight. A nonpole cylinder endpoint cannot be in the closure of the selected interval since \(\Omega=0\) there. The potential has strictly negative integral. Temporal localization and the fixed-initial-point implication are as in [19-center](19-center.md). Only the existence of one component is needed.

**Additional constant-curvature check.** A smooth rotation supported inside a geodesic disk of constant nonzero curvature, with a stagnant collar, also yields a negative test if \(\int\phi^3\Omega\,dr\ne0\). Here the polar metric is that about the disk center, \(\Omega\) is allowed either sign and the ambient surface outside the collar need not be rotational. Take \(\chi=1\) over the support and taper to zero in the stagnant collar, approximating at the center as above. Formula (4) applies across zeros by its direct material derivation. Since \(1-\phi'^2=K\phi^2\), the potential is exactly \(-2K\omega\phi^3(\Omega-\omega)|\chi|^2\). Thus the linear coefficient in \(\omega\) is nonzero and the remaining cost is quadratic, proving the claim by a small frequency of the correct sign. This includes single-signed compact disk vortices in negative curvature. In the zero-curvature limit that linear coefficient vanishes, consistent with the gluing theorem.
