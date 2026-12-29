# [1970-6](../../../catalog/1970/1970-6.json) · A sharp angular-momentum bound on the round sphere

29 December 2026. **Candidate theorem.** Let \(X(t,x)\) be a smooth incompressible Euler flow on the unit round sphere, not necessarily stationary. Write
\[
 M=\int_{S^2} x\times X(t,x)\,d\mu(x),\qquad
 I=8\pi/3,\qquad \Omega=M/I .
\]
Here \(d\mu\) is ordinary area. Suppose \(M\ne0\). Every open interval in positive time of length **greater than** \(2\pi/|\Omega|\) contains a time conjugate to zero along the flow. Unless \(X=\Omega\times x\) is the rigid rotation, every open interval of **equal** length also contains such a time. In particular at fixed nonzero angular momentum the rigid rotation uniquely maximizes the first conjugate time, attaining this bound.

The rigidity comparison uses [Preston, Example 1](https://arxiv.org/pdf/2206.09537), where the complete rigid spectrum is given, with the rigid existence result credited to Misiołek. The book comment mentions spherical rotation on [pp. 235–236](../../../book/arnolds-problems.pdf#page=249). The theorem here uses the projection of an arbitrary velocity on the infinitesimal rotations. It leaves zero angular momentum open and makes no priority claim.

## Kinetic action of a time-dependent rotation

Use \(K_b(x)=b\times x\), writing \(\widehat b\) for its matrix. Each \(K_b\) is Killing and divergence-free. Thus \(M\) is constant, by pairing Euler's equation against every \(K_b\) and integrating by parts (the pressure disappears and the covariant derivative of a Killing field is skew). Also \(\int |K_b|^2=I |b|^2\) by rotational symmetry.

Let \(\eta\) be the fluid flow. On an interval \([t_0,t_1]\) vary it by left composition with \(g_s(t)=\exp(s\widehat B(t))\) for a real vector path \(B\) zero at the two endpoints. In the rotating frame the particle velocity is the original velocity plus \(g_s^{-1}\partial_t g_s\) acting on the original position. Matrix expansion gives
\[
 g_s^{-1}\partial_t g_s=s\widehat{B'}-\tfrac12s^2\widehat{B\times B'}+O(s^3).
\]
Rotation preserves the norm and \(\eta\) preserves area. Hence the index of the variation \(K_B\circ\eta\) is exactly
\[
 \int_{t_0}^{t_1}(I|B'|^2-M\cdot(B\times B'))dt
 =I\int_{t_0}^{t_1}\left(|B'-\tfrac12\Omega\times B|^2-\tfrac14|\Omega\times B|^2\right)dt.
\]
For \(B=e^{(t-t_0)\widehat\Omega/2}b\sin(\pi(t-t_0)/(t_1-t_0))\) with \(b\ne0\) perpendicular to \(\Omega\), the index is strictly negative at all longer lengths, and zero at the threshold. A smooth compact approximation preserves strict negativity on any longer open interval. By the fixed-initial-point Fredholm and Wronskian argument in [the team paper](../paper.tex), this forces a time conjugate to zero in the interval, without translating the initial point. That argument uses a smooth geodesic on a closed surface and requires no stationarity.

## Equality

Suppose the threshold interval contains no such time. Apply the Wronskian argument on a compact subinterval containing the support of each interior test, including the nested-kernel step for smooth conjugacy in the team paper. Thus the full index is nonnegative on fields compactly supported there. It remains nonnegative on smooth fields vanishing at its endpoints by approximation, using cutoffs since those fields vanish at least linearly. Thus *every* displayed threshold variation is Jacobi on the open interval. Indeed by polarization it pairs to zero with all interior test fields, so the Jacobi equation follows by integration by parts and the nondegenerate kinetic pairing.

Here is the equation for a rotation field along an arbitrary Euler geodesic. In the family \(g_s(t)\eta(t)\), the first variation of particle acceleration, after pulling back by the rotation, is
\[
 K_{B''}+2\nabla_X K_{B'} .
\]
For a direct verification differentiate the ambient Euclidean second derivative of \(g_s(t)\eta(t,x)\), multiply by \(g_s^{-1}\) and project to the tangent plane at \(\eta(t,x)\). The projection is the sphere's covariant acceleration, and the two derivatives of the rotation contribute exactly the displayed terms. The area-preserving acceleration is the divergence-free projection of this field in Eulerian coordinates. Pullback by the rotation preserves gradients and divergence-free fields. Its derivative at the geodesic is the Jacobi operator, with no derivative-of-frame term since the original projected acceleration is zero. Thus a Jacobi variation forces the displayed field to be a gradient. Equivalently use the derivative of constrained first variation tested against arbitrary compactly supported divergence-free fields in this rotating frame.

Writing \(Jv=x\times v\), one has \(\nabla_X K_b=(b\cdot x)JX\), \(\operatorname{curl} K_b=2 b\cdot x\), and \(\operatorname{curl}((b\cdot x)JX)=b\cdot X\) by divergence freedom. Taking curl gives
\[
 B''\cdot x+B'\cdot X=0.
\]
At the threshold, the displayed paths solve \(B''=\Omega\times B'\). Their initial derivatives range over \(\Omega^\perp\), and their derivatives at each later time still span that plane by rotation. Consequently \(X-\Omega\times x\) is pointwise parallel to \(\Omega\). But it is tangent to the sphere and therefore zero off the equator \(\Omega\cdot x=0\), hence zero everywhere by continuity. Smooth Euler uniqueness extends the identity in both directions in time. This proves strictness for all other flows.

For the rigid rotation the Jacobi times read off from the sine solution in [Preston, Example 1, pp. 8–9](https://arxiv.org/pdf/2206.09537#page=8) are \(\pi j l(l+1)/(|m||\Omega|)\) for integers \(j,l\ge1\), \(1\le |m|\le l\), with first time \(2\pi/|\Omega|\). Thus the bound is sharp.

## Local Killing fields

For steady flows a local version works on any closed surface. Suppose two smooth divergence-free fields \(U,V\) are Killing on a neighborhood of the closure of \(\{X\ne0\}\), and
\[
 \int\langle X,[U,V]\rangle\,d\mu\ne0 .
\]
Then there are bounded gaps between times conjugate to zero. In fact for any real temporal path \(Y=a(t)U+b(t)V\) vanishing at the endpoints, vary the trajectory by the time-dependent spatial map given at each fixed \(t\) by the small-parameter flow of \(Y(t)\). That map preserves volume globally and is an isometry near the support for small parameter. In the frame of the map the added velocity at first order is \(Y_t\) and its second derivative in the parameter is \([Y,Y_t]\), as follows by expanding the spatial flow to order two in a chart and multiplying its time derivative by the inverse spatial differential. On the stagnant complement the original velocity is zero and the second variation is simply \(|Y_t|^2\), even where the map is not isometric. Thus the index is
\[
 \int\|Y_t\|_2^2dt+
 \int (ab'-ba')dt\int\langle X,[U,V]\rangle d\mu.
\]
Here the bracket is the vector-field bracket, which for rotations satisfies \([K_b,K_c]=-K_{b\times c}\), consistent with the global calculation. Traverse a smooth compactly supported loop of nonzero oriented area in the sign making the second term negative. Time dilation decreases the first term and preserves the second. This argument also works on a neighborhood of an isolated moving patch if both test fields vanish near every other moving patch.

For example on a disk of constant nonzero curvature, Killing fields of the model with nonzero pairing with the velocity can be used when the moving support is compactly contained in an isometrically embedded disk. The local Killing algebra is spanned by brackets: in geodesic polar coordinates \(dr^2+\phi(r)^2d\theta^2\) at curvature \(K\ne0\) take
\[
 U=\cos\theta\,\partial_r-(\phi'/\phi)\sin\theta\,\partial_\theta,
 \quad V=\sin\theta\,\partial_r+(\phi'/\phi)\cos\theta\,\partial_\theta,
 \quad T=\partial_\theta.
\]
They extend smoothly over the pole as stream fields of smooth multiples of \(\phi\sin\theta,\phi\cos\theta\) and the radial primitive of \(\phi\). Direct differentiation using \(\phi'^2+K\phi^2=1\) gives the Killing equation and \([T,U]=-V,[T,V]=U,[U,V]=-K T\). Cut off their streams in a stagnant collar to obtain global admissible fields. This applies to nonaxisymmetric compact steady flows as well, subject to the stated momentum pairing.

## Every real spherical harmonic, including arbitrary mixtures of equal degree

**Candidate theorem.** For every nonconstant real Laplace eigenfunction on the round two-sphere, the associated stationary Euler geodesic has times conjugate to zero with bounded gaps. This includes arbitrary linear combinations in a single eigenspace, not just the separated basis functions. The preceding angular-momentum test alone gives no information in degrees larger than one.

Compare [A. Suri, *Conjugate points along spherical harmonics*, Theorem 3.4, Remark 3.6 and §4](https://arxiv.org/pdf/2402.10578#page=16). That work uses separated harmonics and also treats Coriolis effects. Its Remark 3.6 identifies a remaining order-one case in degree two for that argument and discusses the obstruction to the Misiołek test for zonal modes. Here the equation is ordinary Euler and the functions are real. No claim of priority is made.

### Rotation primitives

Let \(H\) be the stream, \(\Delta H=-\lambda H\), \(\lambda>0\), and \(L=J\nabla H\) acting on functions. On the round sphere let \(f_*\) be a linear coordinate function with \(u=Lf_*\ne0\). Such a coordinate exists since these differentials span the cotangent space. By antisymmetry \(u\) is the derivative of \(H\) under an infinitesimal rotation up to sign. Since rotations are isometries, \(\Delta u=-\lambda u\).

Suppose first that \(H\) has finitely many critical points. By the isolated-point density argument in [17-essential, §2](17-essential.md), choose smooth real \(f=f_*+b\), \(Lb=0\), and \(z\) with \(w=f-Lz\) as small as desired in \(H^1\). Indeed that proof uses local regular cylinders, arc probes in shrinking coordinate balls with radii proportional to the gradient, and zero capacity of finite sets, unaffected by a smooth metric on a compact surface. Since \(Lf=u\), skewness gives \(\|f\|_2\|Lu\|_2\ge\|u\|_2^2\), a uniform positive lower bound on \(\|f\|_2\) and hence on \(\|Lz\|_2\) once the error is small.

For the time-dependent stream \(g=af-a'z\) with real temporal bump \(a\), the index is
\[
 (\|\nabla w\|_2^2-\lambda\|Lz\|_2^2)\int (a')^2+
 \|\nabla z\|_2^2\int (a'')^2.
\]
Use [Preston, Corollary 9, (41)](https://arxiv.org/pdf/2206.09537#page=12) with \(g_t+Lg=a u+a'w-a'' z\). The coefficient of \(a^2\) is zero. The cross term \(-\lambda\langle u,z\rangle aa''\) after temporal integration by parts adds \(-\lambda\langle f,Lz\rangle\) to the coefficient \(\|\nabla w\|^2+\lambda\langle w,Lz\rangle\), as in [16-low-frequency](16-low-frequency.md). Thus the first coefficient is strictly negative with fixed smooth generators, and temporal dilation proves the result.

### Algebraic lemma on the critical set

For completeness the following argument rules out exceptional critical curves except in the zonal case. Let \(P(x,y,z)\) be a real homogeneous harmonic polynomial of degree \(n\ge1\) whose restriction is \(H\). Write \(q=x^2+y^2+z^2\). If there are infinitely many critical points on the sphere, the three homogeneous entries of
\[
 (x,y,z)\times\nabla P
\]
have a common irreducible complex curve in the projective plane, different from \(q=0\). Indeed the real critical directions are infinite even after identifying antipodal points. Factor any nonzero entry (if all vanish then \(H\) is constant). One irreducible factor contains infinitely many such directions and divides all entries by the finite intersection property of relatively prime plane curves. The latter follows also by working in affine charts and clearing denominators in a Bézout identity over the rational function field of one variable. Denote the factor by \(F\). It cannot be \(q\) since \(q\) has no real projective zeros.

The smooth complex conic \(q=0\) meets \(F=0\), by restricting \(F\) to the quadratic parametrization of the conic, giving a nonzero binary form of positive degree. Rotate the real axes to put one intersection point at \([1:-i:0]\). This is possible since a null vector has real and imaginary parts of equal length and orthogonal. In the chart \(s=x+iy\ne0\), set
\[
 u=z/s,\qquad v=q/s^2,\qquad P=s^n H_*(u,v).
\]
Here \((x-iy)/s=v-u^2\). The point is \((u,v)=(0,0)\). The conic is parametrized at \(s=1\) by \(z=u, x-iy=-u^2\), with the missing point \([1:i:0]\) at infinity. The restriction \(h(u)=H_*(u,0)\) represents the binary form of degree \(2n\) on this conic.

In these coordinates harmonicity gives
\[
 H_{*,uu}+(4n-2)H_{*,v}-4vH_{*,vv}=0. \tag{6}
\]
Indeed the Euclidean Laplacian is \(4\partial_s\partial_{x-iy}+\partial_z^2\) in the independent linear variables \(s,x-iy,z\), and substitution cancels the mixed derivatives. Thus the coefficient of \(v^j\) in \(H_*\) is that of \(v^{j-1}\) differentiated twice in \(u\) and divided by \(-j(4n+2-4j)\). In particular \(h\) is not identically zero.

Along \(F=0\) in this chart we have
\[
 H_{*,u}=0,\qquad 2v H_{*,v}=n H_* . \tag{7}
\]
Indeed \(\nabla P\) is proportional to the position vector. In the \(u\) direction at fixed \(s,v\) the differential of \(q\) vanishes, and the second equation follows by Euler homogeneity and differentiation in \(v\). Hence \(h(0)=0\). Write \(m\ge1\) for its order there. Conjugation identifies the root at zero with the missing point at infinity, with equal multiplicity because \(P\) is real. Consequently \(m\le n\).

Use weights one and two for \(u,v\). By (6), the lowest weighted part of \(H_*\) has degree \(m\), and its value at \((x,1)\) is a polynomial \(G(x)\) of degree \(m\) with nonzero leading coefficient. The weighted part itself is \(v^{m/2}G(u/\sqrt v)\), interpreted polynomially. Substituting into (6) gives
\[
 (1-x^2)G''-2(n-m+1)xG'+m(2n+1-m)G=0.
\]
The polynomials \(G,G'\) have no common root. Away from \(\pm1\) this follows by uniqueness of the regular equation or comparison of vanishing orders. At either singular point, a zero of positive order \(j\) would have leading coefficient at order \(j-1\) multiplied by \(\mp2j(j+n-m)\ne0\).

Take points on \(F=0\) approaching the origin with \(v\ne0\). They exist by continuity of polynomial roots, since the local polynomial for \(F\) at \(v=0\) has an isolated root at zero. Along these points \(|u|/\sqrt{|v|}\) stays bounded: otherwise along a subsequence \(H_{*,u}/u^{m-1}\) tends to the nonzero leading coefficient of \(h'\), by the weighted expansion, violating (7). Choose square roots \(w^2=v\), and pass to a subsequence with \(u/w\to x\). Divide the first equation of (7) by \(w^{m-1}\) and the second by \(w^m\). The limits give
\[
 G'(x)=0,\qquad (m-n)G(x)-xG'(x)=0 .
\]
Since there is no common root, \(m=n\). This exhausts the \(2n\) roots of the binary form between the point and its conjugate. Hence \(h(u)\) is a nonzero multiple of \(u^n\), and (6) implies that \(P\) is a linear combination of \(z^{n-2j}q^j\). Its restriction is zonal. This proves the lemma without a genericity hypothesis.

### Completion

A zonal stream generates a rotation with speed constant along each trajectory. The strictly positive curvature result of [19-curvature](19-curvature.md) gives conjugate times with bounded gaps, including angular speeds with arbitrary sign changes. Equivalently on the unit sphere take any interval where \(\Omega>\omega>0\) after a possible reversal of the velocity. For \(\phi=\sin r\), the order-one radial test of (4) there has potential \(-2\omega\phi^3(\Omega-\omega)\). Cut off the constant radial multiplier near resonant endpoints or poles. The derivative cost tends to zero while the potential integral is strictly negative. This completes the spherical harmonic result.

## Two extensions of the rotation primitive

**Uniformity at fixed degree.** On the unit sphere in any given real spherical harmonic eigenspace of positive degree (unit \(L^2\) stream norm), there is one finite gap bound valid for every stream. Indeed a strictly negative smooth time-supported test persists for all nearby streams by the material index formula and continuity of the steady pressure Hessian (here \(P=-(|\nabla H|^2+\lambda H^2)/2\)). Take the largest length in a finite subcover by compactness and use stationarity to translate the test. This does not estimate the growth of the bound in degree.

**Monotone vorticity and a Killing symmetry.** More generally let a smooth stationary stream \(H\) on a connected closed oriented surface have a finite critical set and \(\nabla H\cdot\nabla\Delta H\le0\). Suppose the surface admits a Killing field \(K=J\nabla f_*\) with a single-valued smooth potential and \(KH\not\equiv0\). Then times conjugate to zero have bounded gaps. This includes every nonconstant stream with these critical-set and monotonicity hypotheses on a round sphere, because some rotation moves it.

Indeed set \(L=J\nabla H\), \(M_0=J\nabla\Delta H\) as derivations. We have \(u=Lf_*=-KH\) and \(M_0 f_*=-K\Delta H=\Delta u\) by Killing invariance of the Laplacian. Both derivations annihilate any invariant of \(L\) by collinearity on the dense regular set and continuity. The positive semidefinite form \(Q(z)=-\int (M_0z)(Lz)\) has symmetric polarization by collinearity, without needing a bounded ratio near critical points. Choose \(f=f_*+b\), \(Lb=0\) and \(z\) by the same density theorem. In the two-generator calculation above the slow coefficient becomes \(\|\nabla w\|^2-Q(z)\), by precisely the integration by parts in [17-essential, §3](17-essential.md). Cauchy gives
\[
 Q(z)Q(u)\ge\left|\int (M_0u)Lz\right|^2
 =\left|\|\nabla u\|^2-\int (M_0u)w\right|^2 .
\]
Since \(u\) has mean zero and is nonzero, this remains bounded below by a positive constant as \(w\to0\). The slow coefficient is strictly negative for some smooth generators, as required.

## Classification of steady polynomial streams on the round sphere

**Candidate theorem.** A nonconstant real polynomial restricted to the unit sphere is the stream of a steady Euler flow if and only if it is either zonal about some axis or a single spherical harmonic up to an additive constant. Consequently **every nonzero stationary Euler flow with finite spherical harmonic stream expansion on the round sphere** has times conjugate to zero with bounded gaps. No sign assumption on the vorticity derivative is needed. The assertion is about the ordinary unforced Euler equation. There is no claim here about infinite spectral expansions or about rotating-frame stationary equations.

The forward implication is the issue. The converse follows from the eigenfunction equation or the rotational form of the field, and the conjugacy conclusion follows from the earlier two cases in this note. Below is a direct proof of the classification.

### Polynomial dependence on a single generator

Complexify the unit sphere to the affine quadric with coordinate ring
\[
 \mathcal A=\mathbb C[s,t,z]/(st+z^2-1),\qquad s=x+iy,\quad t=x-iy.
\]
It is a domain with fraction field \(\mathbb C(s,z)\), as seen by eliminating \(t\) after inverting \(s\). The real sphere is Zariski dense: at every \(-1<z<1\), a Laurent polynomial in \(s\) vanishing on the circle \(|s|^2=1-z^2\) vanishes identically. Give \(\mathcal A\) the minimal total degree of a polynomial representative. Leading symbols lie in \(\mathbb C[s,t,z]/(st+z^2)\). This follows directly since a degree reduction is possible precisely when the top homogeneous part is divisible by \(st+z^2\). The latter cone ring is a domain by irreducibility, so degrees add on nonzero products.

Let \(H\) be the stream, of degree \(n\ge1\), and put
\[
 G=(\Delta_{S^2}+n(n+1))H.
\]
Then \(G\) is polynomial of degree strictly less than \(n\) unless zero. In fact on a homogeneous representative of degree \(j\) the spherical Laplacian is the ambient Laplacian minus \(j(j+1)\) times the representative, restricted to the sphere. If \(G\) is constant we are done by subtracting that constant divided by \(n(n+1)\) from \(H\). Assume \(G\) nonconstant.

By stationarity \(dH\wedge dG=0\) on the real sphere and hence on the quadric. Thus \(H,G\) are algebraically dependent. For instance in the chart \(s,z\) the nonzero rational derivation \(H_s\partial_z-H_z\partial_s\) kills both. If they were independent, \(\mathbb C(s,z)\) would be a finite algebraic extension of \(\mathbb C(H,G)\); differentiating minimal polynomials in characteristic zero would make the derivation identically zero.

The field \(\mathbb C(H,G)\) can be studied on one affine line on the quadric. Choose a real regular point \(p\) of \(H\) on the unit sphere and real orthonormal tangent vectors \(a,b\) there. The line \(p+\xi(a+ib)\) lies on the complex quadric for every complex \(\xi\). The restriction \(h(\xi)\) of \(H\) is a nonconstant polynomial by its derivative at zero. Denote the restriction of \(G\) by \(g\). Restriction identifies \(\mathbb C(H,G)\) with \(\mathbb C(h,g)\). Indeed it identifies \(\mathbb C(H)\) with \(\mathbb C(h)\), and the irreducible minimal polynomial of \(G\) over the former remains irreducible under that field isomorphism, with \(g\) a root.

Here is an elementary polynomial-generator argument. Write \(E=\mathbb C(h,g)\), let \(D=[\mathbb C(\xi):E]\), and let \(m(T)\) be the monic minimal polynomial of \(\xi\) over \(E\). It divides \(h(T)-h(\xi)\) in \(\mathbb C(\xi)[T]\). After scaling the latter to be monic, both monic factors have coefficients in \(\mathbb C[\xi]\) by Gauss's lemma. The product has total degree equal to its \(T\)-degree. Hence the same holds for each factor, in particular \(m\) has total degree \(D\). At least one coefficient \(u(\xi)\) of \(m\) is nonconstant. Thus
\[
 D\le [\mathbb C(\xi):\mathbb C(u)]\le\deg u\le D.
\]
The middle upper bound follows by the polynomial equation defining \(u\). Therefore \(E=\mathbb C(u)\), and \(h=P(u),\,g=Q(u)\) with polynomials \(P,Q\), since any finite pole in a reduced rational expression would pull back to a finite pole in \(\xi\).

Transfer \(u\) back to the rational function \(U\) on the quadric. It is integral over \(\mathcal A\) by \(P(U)=H\). In fact \(U\in\mathcal A\). The localizations obtained by inverting \(s\) or \(t\) are Laurent polynomial rings with an additional polynomial variable, hence integrally closed. Their intersection is \(\mathcal A\): if \(s^a U,t^b U\) belong to \(\mathcal A\), \(a>0\), then \(t^b(s^a U)\) vanishes modulo \(s\). Multiplication by \(t\) is injective in \(\mathcal A/(s)=\mathbb C[t,z]/(z^2-1)\), so \(s^a U\) is divisible by \(s\). Induct on \(a\). We have proved
\[
 H=P(U),\qquad G=Q(U),\qquad
 d=\deg U,\quad k=\deg P,\quad n=kd,\quad 1\le\deg Q<k .
\]
In particular \(k\ge2\). All degrees here follow by additivity in the cone ring. The generator may be complex.

### Repeated roots at infinity

The leading symbol of \(H\) on the projective null conic is a nonzero scalar times the \(k\)-th power of the leading symbol of \(U\). These are binary forms of degrees \(2n\) and \(2d\) respectively, as in the critical-set proof. Since \(H\) is real, the roots of the latter occur in conjugate pairs of equal multiplicity, even though \(U\) may be complex. The conic has no real point. In particular each multiplicity is at most \(d\).

Choose any root of the symbol of \(U\), of multiplicity \(m\), and rotate the real axes as before to put it at \([1:-i:0]\). We show that \(m=d\). In the chart \(s\ne0\) of the *affine* quadric put
\[
 w=1/s,\qquad u=z/s,\qquad t/s=w^2-u^2,
 \qquad V(u,w)=w^d U,\quad S(u,w)=w^n H.
\]
Thus \(V,S\) are polynomials, and \(V(u,0)\) has a root of order \(m\) at zero. Assume \(m<d\) and let \(j\) be the **total** order of \(V\) at \((0,0)\), so \(1\le j\le m<d\). Write \(V_j\) for its first homogeneous term. The first homogeneous term of \(S\) is a nonzero scalar multiple of \(V_j^k\), of degree \(N=kj<n\). Indeed the terms of \(P\) of degree \(i<k\) give order at least \((k-i)d+ij>N\). Likewise \(w^nG\) has order strictly greater than \(N\) since \(\deg Q<k\).

On the affine chart the equation for \(S\) is exactly
\[
 w^2 S_{uu}+2n w S_w-w^2 S_{ww}=w^nG .
\]
To check it apply the sphere Laplacian to a term \(s^{n-r}S_r(z/s)\), with \(S_r\) the coefficient of \(w^r\) in \(S\). This homogeneous extension away from \(s=0\) has ambient Laplacian \(s^{n-r-2}S_r''(z/s)\), since it is independent of the ambient linear variable \(t\). The spherical eigenvalue shift contributes \(r(2n+1-r)\) times the term. These two contributions give the displayed equation, also for negative integer homogeneity.

The operator preserves total degree in \(u,w\). At degree \(N\), writing \(V_j^k=w^N B(u/w)\), the equation becomes
\[
 (1-x^2)B''-2(n-N+1)xB'+N(2n+1-N)B=0.
\]
The polynomial \(B\ne0\) must have degree exactly \(N\): the leading coefficient at a smaller degree \(b\) would be multiplied by \((N-b)(2n+1-N-b)>0\). It has only simple roots by the same regular and singular point test as in the preceding lemma. But \(B=V_j(x,1)^k\) is a perfect power of positive degree with \(k\ge2\). This contradiction proves \(m=d\).

There are now exactly two conic roots, exchanged by conjugation, with multiplicities \(d,d\). In the rotated coordinates the leading symbol of \(U\) is proportional to \(z^d\) modulo the cone equation: its conic restriction is proportional to \(u^d\) in the chart \(s=1\). Hence every rotation about this axis preserves the leading symbol. For such a rotation let \(\widetilde U\) be the rotated generator. If \(\widetilde U-U\ne0\) has degree \(e<d\), then
\[
 \deg(P(\widetilde U)-P(U))=(k-1)d+e<n,
\]
by factoring the difference and using the identical nonzero top symbols. Applying \(\Delta_{S^2}+n(n+1)\) preserves this smaller degree, with a nonzero leading coefficient. Yet by rotation invariance its result is \(Q(\widetilde U)-Q(U)\), of degree at most \((k-2)d+e\) if nonzero. This is impossible. Thus \(U\) and \(H\) are zonal about that axis. This completes the classification.

**Verification scope.** Hand proof. The only new algebraic input beyond the critical-set calculation is the common polynomial generator and the use of the affine chart at infinity. The finite harmonic expansion is equivalent to polynomial restriction by decomposition of homogeneous polynomials into harmonic terms times powers of the squared radius. No priority assertion is intended.

## Time-dependent classification with finite spectrum

**Candidate extension.** Let a nonzero smooth solution of ordinary incompressible Euler on the round two-sphere have a finite spherical harmonic expansion at each time in some open time interval. Then it is either stationary zonal, or its stream, modulo additive constants, is
\[
 D(x)+H_n(t,x),\qquad D=-\Omega\cdot x,\qquad
 \partial_t H_n+(1-2/[n(n+1)])\{D,H_n\}=0
\]
for one \(n\ge2\), where \(H_n\) is a real spherical harmonic of degree \(n\), of arbitrary shape, and \(\Omega=M/I\). Thus all these solutions have times conjugate to zero with bounded gaps. Indeed for nonzero momentum apply the angular-momentum theorem and otherwise use the stationary result above. The displayed family is the usual degree-one background plus a rotating eigenspace profile. See [Suri, §4.3](https://arxiv.org/pdf/2402.10578#page=24) for related Rossby–Haurwitz waves and conjugate-point tests. The issue here is completeness under the finite-spectrum assumption. The proof below also gives a second proof of the stationary polynomial classification without the polynomial-generator argument.

### Reduction and leading symbols

Normalize the stream to mean zero. By the Baire category theorem there is an open subinterval on which the degrees are uniformly bounded: the sets on which all coefficients above a specified degree vanish are closed and their countable union covers the interval. On a smaller subinterval assume exactly the same degrees occur throughout, for example by choosing a time with the maximum possible number of active degrees and using continuity. Proving the stated formula there suffices, since each asserted solution has a global explicit continuation and smooth Euler evolution is unique in both directions.

The linear part \(D\) is time independent by angular momentum conservation, since all other eigenmodes are orthogonal to rotations in the kinetic metric. Write the remaining stream as \(H\), with degrees at least two. The equation, with \(\{f,g\}=J\nabla f\cdot\nabla g\), is
\[
 \partial_t\Delta H+\{D,(\Delta+2)H\}+\{H,\Delta H\}=0.\tag{8}
\]
If at most one degree occurs in \(H\), this gives the claimed formula. Otherwise denote its two largest degrees by \(n>m\ge2\), and put \(G=(\Delta+n(n+1))H\) of degree \(m\). The bracket \(\{H,G\}\) has degree at most \(n\), since the first two terms of (8) preserve the degree bound. A rotation of coordinates depending smoothly on time adds an infinitesimal rotation on \(\Delta H\) to (8), also preserving that bound.

Use the same chart \(s=x+iy,\ u=z/s,\ w=1/s\), and set
\[
 S=w^n H=\sum_j w^j S_j(u),\qquad T=w^m G=\sum_j w^j T_j(u).
\]
Here and below a subscript \(j\) on \(S,T\) denotes a polynomial coefficient, not differentiation. The shifted Laplacian and bracket give
\[
 \begin{split}
 j(2n+1-j)S_j+S_{j-2}''&=T_{j-(n-m)},\\
 (nS-w S_w)T_u-(mT-w T_w)S_u&=0\bmod w^{m-1},
 \end{split}\tag{9}
\]
where negative subscripts are zero. The first equation uses the affine chart calculation above. For the second, \(\{u,w\}\) is \(i w^2\) up to orientation, so the expression on the left is the bracket times \(w^{n+m-1}\) up to a nonzero scalar. Its divisibility follows from the degree bound. In particular \(T_0^n\) is proportional to \(S_0^m\), by logarithmic differentiation. This is a relation of the leading binary forms on the conic. Their roots occur in conjugate pairs as before.

Fix a root at \([1:-i:0]\) by a real rotation. Write \(l\) for its multiplicity in the symbol of \(H\) and \(t_0=ml/n\) for that in \(G\). The key triangular consequence is
\[
 \operatorname{ord}_{u=0} S_j\ge l-j,\qquad
 \operatorname{ord}_{u=0} T_j\ge t_0-j
 \quad (0\le j\le m-2).\tag{10}
\]
For \(S_j\) with \(j>0\) this follows by induction in the first equation of (9), since
\(t_0+n-m\ge l\). In the \(j\)-th coefficient of the second equation, all terms except
\[
 nS_0 T_j'-(m-j)S_0'T_j
\]
have order at least \(l+t_0-j-1\), using also the newly obtained bound for \(S_j\). Any order \(b<t_0-j\) of \(T_j\) would therefore require cancellation \(nb=(m-j)l\). But \((m-j)l/n=t_0-jl/n\ge t_0-j\), impossible. This proves (10). The bound for \(S_j\) continues at least through \(j=n-2\) by the first equation alone, since then \(j-(n-m)\le m-2\).

### A nonzonal leading symbol is impossible

Suppose the leading symbol has more than one conjugate pair of distinct roots. Work on a smaller open time interval where their number and multiplicities stay fixed. This can always be done if such a time exists: take a time of maximal distinct root count and use continuity of the roots with multiplicities in disjoint disks. Each root then varies smoothly by the implicit function theorem for the derivative of order one less than its multiplicity in a local chart. Track one of the roots with \(l\le n/2\) by a smooth rotation. Such a rotation is obtained by using the normalized real and imaginary orthogonal parts of a smooth null representative as frame vectors.

In the coordinates \(s,z\), where the other complex linear coordinate is \((1-z^2)/s\), write \(H,G\) as finite Laurent polynomials in \(s\) with polynomial coefficients in \(z\). Their largest exponents are respectively
\[
 N=n-l,\qquad M_0=m-t_0 .
\]
Indeed a term \(w^j u^b\) of \(S\) gives \(s^{n-j-b} z^b\). Thus (10) gives the upper bound, attained by \(S_0\) and not canceled by terms with \(j>0\) as these have smaller \(z\)-degree at the same exponent. Terms \(j\ge n-1\) give exponent at most one. The same reasoning applies to \(T\) through \(j=m-2\), with the remaining terms giving exponent at most one. In particular \(N>M_0\ge1\).

Let \(f(z),g(z)\) be the coefficients at \(s^N,s^{M_0}\). The polynomial \(f\) has degree \(l>0\), and \(G=(\Delta+n(n+1))H\) has no term of exponent \(N\). Therefore
\[
 (1-z^2) f''-2(N+1)z f'+(n-N)(n+N+1)f=0.
\]
This follows from the Laplacian on \(s^N f(z)\), or the homogeneous decomposition already used. As before, all roots of \(f\) are simple, with no roots at the two singular points.

For \(M_0\ge2\), the coefficient at \(s^{N+M_0}\) of \(\{H,G\}\) must vanish. Indeed in the tracked frame the time derivative has largest exponent at most \(N\), since the bound holds throughout the interval and the spherical Laplacian preserves each azimuthal order. Each infinitesimal rotation increases the largest exponent by at most one. To check the latter use \(\{s,z\}=\pm i s\) and the three generators \(s,z,(1-z^2)/s\), of exponents \(1,0,-1\). Thus the other terms of the equation have largest exponent at most \(N+1\). At the top exponent the bracket gives
\[
 N f g'-M_0 f'g=0.
\]
This would imply \(g^N\) proportional to \(f^{M_0}\), impossible at any simple root of \(f\) since \(0<M_0<N\).

The only remaining possibility \(M_0=1\) requires \(m=2,\ t_0=1,\ l=n/2\), hence even \(n\). Then \(H\) has only the even degrees \(n,2\). Its bracket with \(G\) is antipodally odd, while its time derivative, Laplacian and infinitesimal rotations in (8) preserve evenness. The bracket vanishes identically, giving the same impossible top coefficient. This excludes every nonzonal leading symbol.

### One conjugate pair

Now at each time choose the axis putting the two roots at zero and infinity, with \(l=n,t_0=m\). The same induction (10) shows that exponents above zero in \(H\) can only come from \(j\ge n-1\), and consequently the only possible such term is a *constant multiple of \(s\)*. Reality makes the negative azimuthal orders its conjugate. These are degree-one spherical harmonics. Since the degree-one part was removed, \(H\) is zonal at that time. The same conclusion follows for \(\Delta H\), so the nonlinear bracket vanishes.

By (8), each active homogeneous harmonic of degree \(k\ge2\) evolves by rotation about \(\Omega\) at rate \(1-2/[k(k+1)]\) relative to that generator. Their axes must agree as unoriented lines at every time. Indeed a nonconstant harmonic invariant under two nonparallel rotation generators would be constant, since those generators and their bracket generate all rotations. With two distinct rates, differentiating the common unit axis after consistent sign choices gives \(\Omega\) parallel to it or zero. In either case the entire stream is stationary zonal. This completes the time-dependent classification.

**Checks and scope.** The proof uses the full vorticity equation, not a projection to a Galerkin truncation. Initial finite spectrum alone is insufficient for the argument. The time-dependent moving-root strategy was independently suggested by reviewer 16. The two-degree parity case and triangular coefficient bounds are essential, since a bound on total degree alone would not control the rotating-frame time derivative in the leading azimuthal mode.

## Exceptional times and a uniform bound for moving profiles

The preceding classification applies already if times of degree at most some fixed \(N\) have an accumulation point in the lifespan. Consequently a smooth solution outside the classified families has at most countably many times of finite spectrum, and only finitely many times of any fixed degree bound on each compact interval.

Here are details avoiding any general analyticity assumption on the Eulerian evolution. The degree bound holds at the accumulation point by continuity. Put this time at zero, and let \(\zeta_0\) be the vorticity there. For \(N\ge1\) form recursively
\[
 (j+1)\zeta_{j+1}=-\sum_{p+q=j}\{\Delta^{-1}\zeta_p,\zeta_q\}.
\]
All coefficients have mean zero by the bracket integral and degree at most \(N(j+1)\) at index \(j\), by induction. The latter follows because the bracket of two polynomial restrictions of degrees \(a,b\) has degree at most \(a+b-1\), and inversion of the spherical Laplacian preserves the degree bound. Use a fixed integer \(s\ge3\), with the Sobolev norm defined by powers of \(1-\Delta\), and write \(A_j=\|\zeta_j\|_{H^s}\). Product estimates and the two-derivative gain of mean-zero inversion give
\[
 \|\{\Delta^{-1}\zeta_p,\zeta_q\}\|_{H^s}
 \le C_s A_p\|\zeta_q\|_{H^{s+1}}
 \le C'_s N(q+1) A_p A_q .
\]
The last estimate is the eigenvalue bound on the finite band. Thus \(A_{j+1}\le C_s'N\sum_{p+q=j} A_p A_q\). By the Catalan recursion, \(A_j\le A_0(4C_s'N A_0)^j\), treating zero separately. The convergent power series solves vorticity transport by coefficient comparison, with absolute convergence also in every higher Sobolev norm on smaller intervals since the degree bound only costs polynomial factors in \(j\). Its mean-zero stream recovers the Euler velocity uniquely on the sphere. Smooth uniqueness identifies it with the original solution. The projection of this analytic series to all degrees above \(N\) vanishes at the accumulating times, hence identically near zero. The classification now applies.

Fix a common degree bound \(N\) and normalize the nonzero stream by zero mean and unit \(L^2\) norm. There is a uniform gap bound for all the classified trajectories of this degree, even time-dependent. Their initial states form a compact set: zonal profiles are parametrized by the unit axis and finitely many Legendre coefficients with fixed squared norm, and the other profiles form finitely many unit spheres in sums of the dipole space and a single eigenspace. Each family is invariant under time shift, and the displayed explicit solutions depend smoothly on their data along each family. Every trajectory admits a smooth strictly negative test supported inside some finite positive interval. That same test in Eulerian coordinates stays negative for nearby data in its family by continuity of the mechanical formula, including the pressure from the fixed mean-zero Poisson equation. Take a finite subcover in each family, then the largest of these interval lengths. Since the flow at any starting time belongs to the same normalized family, a negative test fits every interval of that length. The fixed-initial-point Wronskian argument gives the claimed uniformity.

## Arbitrary smooth meridional dependence

**Further candidate theorem.** Suppose at every time of some nonempty open interval the stream of a smooth Euler solution on the round sphere has only finitely many azimuthal orders about some axis. Neither the axis nor the bound need be fixed in advance, and the meridional profiles are arbitrary smooth functions. Unless the velocity vanishes identically, positive times conjugate to zero have bounded gaps. For zero dipole the solution is stationary and either zonal or a single spherical eigenspace. For a fixed axis the same classification as in the finite-degree proof applies, allowing arbitrary smooth zonal profiles as an additional stationary family. Thus in particular a smooth **steady** finite-azimuthal stream is zonal about some axis or a spherical eigenfunction plus a constant. No assumption on critical sets or vorticity derivatives occurs here.

### Fixed axis

It suffices to work on a subinterval, by Euler uniqueness. For a fixed bound take the largest positive azimuthal order \(M\) occurring anywhere, and a smaller open interval on which this order is present. If there is none, the bracket vanishes. Use \(s=x+iy,\ z=x_3\) as earlier and write the positive orders as \(s^j h_j(z,t)\). The coefficients are smooth on \(-1<z<1\) and smooth through the endpoints after division by \(s^j\) in this representation. Indeed on a polar disk the \(j\)-th component has Taylor terms \((x+iy)^j(x^2+y^2)^l\); Taylor expansion with differentiated remainder to arbitrary order gives the endpoint assertion since \(1-z^2=x^2+y^2\). Negative orders are conjugates of the positive ones. The order-\(j\) coefficient of the Laplacian is
\[
 L_j h=(1-z^2)h''-2(j+1)z h'-j(j+1)h ,
\]
where primes denote \(z\)-derivatives.

Order \(2M\) of the vorticity equation forces
\(h_M(L_M h_M)' - h_M' L_M h_M=0\).
Consequently \(L_M h_M=-\lambda h_M\) for a single constant at each time. To justify continuation, take a nonzero interval of \(h_M\). At any endpoint interior to \((-1,1)\), ordinary differential equation uniqueness implies the zero is simple. The other side is therefore nonvanishing nearby and the constants agree by differentiating the eigenvalue equation through the zero. Continuing the original fixed-coefficient eigenvalue equation on the maximal such interval cannot stop at any interior point by the same argument. Smoothness on the sphere now gives \(\lambda=n(n+1)\) with \(n\ge M\), and \(h_M\) is a scalar multiple of the \(M\)-th derivative of the Legendre polynomial of degree \(n\). This follows by the spherical harmonic decomposition or by differentiating the Legendre equation. The eigenvalue is constant in time on the chosen interval by the continuous Rayleigh quotient and discreteness. In particular the time derivative of the leading vorticity coefficient is a scalar multiple of \(h_M\).

Put \(G=(\Delta+\lambda)H\) for the **whole** stream \(H\), with no dipole removed. Its order \(M\) vanishes and the nonlinear bracket is \(\{H,G\}\). Write \(g_j\) for the corresponding coefficients.

If \(n>M\), \(h_M\) has at least one simple interior zero by Rolle's theorem from the distinct interior Legendre roots (alternatively orthogonality to lower-degree polynomials via Rodrigues' formula). If \(J\) is the largest positive order of \(G\) at any time, then \(0<J<M\), and order \(M+J\) gives
\[
 M h_M g_J'-J h_M' g_J=0 .
\]
On any component off the roots, either \(g_J=0\) or \(g_J^M\) is proportional to \(h_M^J\). Every component has a simple root at one end, incompatible with a nonzero smooth solution of fractional vanishing order \(J/M\). Thus \(G=g_0\). Order \(M\) then forces \(g_0'\) constant because its product with \(h_M\) equals a scalar multiple of \(h_M\), by the time derivative above and \(\{s,z\}=\pm i s\). So \(G\) is of degree at most one, and \(H\) is supported in degrees \(0,1,n\).

If \(n=M\), \(h_M\) is a nonzero constant in \(z\). Descend \(j=M-1,\ldots,0\). In order \(M+j\), the only term involving any still unknown coefficient of \(G\) is a nonzero scalar times \(M h_M g_j'\). Every other bracket term has polynomial coefficients by induction: the factor from \(G\) has order larger than \(j\) and at most \(M-1\), so the factor from \(H\) also has order larger than \(j\). Use the two-monomial bracket formula preceding this section. The time derivative term is absent except at \(j=0\), where it is constant in \(z\). Thus \(g_j\) is polynomial. Since \(s^j g_j\) is a polynomial restriction, the equation \((\Delta+\lambda)(s^j h_j)=s^j g_j\) and spectral decomposition make \(s^j h_j\) a finite spherical polynomial as well. Its coefficient \(h_j\) is polynomial by the separated spherical harmonic formula. This completes induction, with a uniform finite bound on degrees since there are finitely many additions, products, differentiations and integrations, and inversion only adds a possible homogeneous mode of degree \(M\). Apply the preceding finite-degree classification.

### Allowing the axis to move

Nonzero dipole is settled by the angular-momentum test, so suppose the dipole vanishes. A Baire argument first gives an open subinterval and a fixed order bound \(m\): for each bound, the set of times admitting such an axis is closed by compactness of rotations and continuity of the stream. If any time is zonal, uniqueness already gives a stationary zonal solution. If all times have degree at most \(2m\), use the previous finite-degree proof. Otherwise choose an active homogeneous harmonic of degree \(l>2m\) and a smaller interval on which it remains nonzero. Its restriction to the null conic has a unique antipodal root pair of multiplicity at least \(l-m\) each, namely the required axis. Indeed in an adapted frame the order-\(j\) term has null monomial \(s^j z^{l-j}\) for \(j\ge0\), and the conjugate for \(j<0\). In a local conic parameter at the pole where \(s\ne0\) this vanishes to order \(l-j\), and at the other pole to order \(l+j\). The total root degree is \(2l<4(l-m)\), so two such pairs are impossible. These poles determine the unoriented real axis since either null line is spanned by a complex vector with orthogonal equal-length real and imaginary parts, whose common real normal is the axis.

Shrink to an interval on which this pair has constant multiplicity, by taking its minimum attained on the interval and separating the roots into disjoint neighborhoods. Continuity of roots with multiplicity ensures that the distinguished pair persists there, since no other cluster has enough multiplicity. Applying the implicit function theorem to one derivative below the multiplicity, as in the finite-degree proof, gives a smooth axis and a smooth adapted frame.

In this frame call the stream \(H\), with its mean set to zero. The equation is
\[
 \partial_t\Delta H+\{F,\Delta H\}=0,\qquad F=H+C,
\]
where \(C\) is a time-dependent degree-one stream accounting for the frame velocity. Indeed the derivative of a rotated scalar adds a rotation generator, and the Laplacian commutes with rotations. Again take a maximal active positive order \(M\) and restrict to where it persists.

For \(M\ge2\) the top coefficients of \(F,H\) coincide. Repeat the preceding proof with \(G=\Delta H+\lambda F\) and bracket \(\{F,G\}\). The only alteration in solving for the lower \(h_j\) is a known degree-one term \(\lambda C\). Thus the degree remains uniformly bounded.

For \(M=1\) write \(s f\) for the order-one term of \(F\), where \(f=h_1+c\) and \(c\) is constant in \(z\). It is nonzero as a function since \(H\) has zero dipole. Order two now gives the Wronskian of \(f\) and \(L_1 h_1\) equal to zero. Hence \(L_1 h_1=-\lambda f\) with one constant in \(z\). The continuation argument still works: \(L_1 f=-\lambda f-2c\), so at a zero with zero derivative the second derivative is nonzero if \(c\ne0\), and differentiating the proportionality twice matches the constants across it. For \(c=0\) the simple-zero argument applies. Projection onto degree one yields \(\lambda c=0\), and \(\lambda=0\) is impossible by injectivity of the Laplacian on positive orders. Thus \(c=0\). The fixed-axis coefficient proof now applies with \(G=\Delta H+\lambda F\) exactly as for \(M\ge2\). Returning to the inertial frame preserves the finite degree bound. This proves the assertion.

### Moving axes with nonzero dipole also give the same classification

Only the step \(M=1\) used zero dipole. If order one has no component of degree exceeding one throughout the interval, \(h_1\) is a nonzero scalar independent of \(z\). In case \(f\ne0\) the Wronskian conclusion holds with a possibly complex constant \(\lambda=2h_1/f\); here it is simpler to use the order-one equation directly, including \(f=0\). Write \(H_0,F_0\) for the zonal parts. Then
\[
 -2\dot h_1\ \pm i \big(f (\Delta H_0)' +2h_1 F_0'\big)=0 .
\]
When \(f=0\) this forces \(H_0'\) constant. Otherwise it gives \((\Delta+2h_1/f)H_0\) affine in \(z\). Thus \(H_0\) is a sum of a dipole and at most one higher degree, and the degree bound is uniform after shrinking the interval: if a higher degree is present at any time, it stays present on a smaller interval and pins the coefficient \(2h_1/f\) there.

In the remaining case shrink to keep a component at some degree \(n>1\) in order one. Now \(f\ne0\) and the Wronskian argument gives \(L_1h_1=-\lambda f\) with \(\lambda=n(n+1)\) by projection to that component. Therefore \(f\) is an affine complex function of \(P_n'(z)\), with nonzero slope, where \(P_n\) is the Legendre polynomial. Also \(G=\Delta H+\lambda F\) is zonal, and the order-one equation becomes
\[
 -\lambda\dot f\ \pm i f G_0'=0 .
\]
Consequently \(|f(z,t)|\) is independent of time for every \(z\). The squared modulus of an affine complex function of the real variable \(P_n'(z)\) fixes the modulus of its slope and the real part and modulus of the ratio of constant to slope. By continuity that ratio is fixed, even if real. Thus \(\dot f\) is a scalar multiple of \(f\). Again \(G_0'\) is constant and all degrees are bounded by \(n\). This gives the complete same alternatives as for a fixed axis without any dipole restriction.

### Accumulation times, including arbitrary moving axes

In fact a fixed bound \(m\) on azimuthal order need only hold at a sequence of distinct times accumulating inside the lifespan, with completely unrelated axes. Outside the classified families, times of finite azimuthal order about **any** axis are at most countable, with only finitely many for a fixed bound on any compact time interval. This strengthening and the use of analytic harmonic coefficients were also pursued independently by reviewer 16.

**Analyticity of each moment.** Here is a direct smooth-data argument. Restart particle labels at any interior time. Regard the flow map \(\eta\) and its time derivative \(v\) as ambient \(\mathbb R^3\)-valued \(H^s\) functions on the sphere for a fixed integer \(s\ge4\). For sphere-valued \(\eta\) close to the identity use pointwise orthogonal projection \(P_\eta=1-\eta\eta^t\) to identify a fixed tangent field \(W\) with \(P_\eta W\) along \(\eta\). This is an isomorphism near the identity. The pulled-back covariant derivative of a field \(b\) along \(\eta\) is
\[
 A_\eta b=P_\eta\,db\, (d\eta)^{-1}:T_{\eta(x)}S^2\longrightarrow T_{\eta(x)}S^2 .
\]
In ambient matrix notation use the left inverse \(((d\eta)^*d\eta)^{-1}(d\eta)^*\) on the tangent image. All these formulas extend real analytically to an open neighborhood of the identity in ambient \(H^s\), mapping derivatives to \(H^{s-1}\), by the Sobolev algebra property and the inverse series near the identity. Traces and skew parts are taken in ambient coordinates (the normal is killed), using \(J_\eta b=\eta\times b\).

Let \(\Pi_0\) subtract the fixed area mean componentwise. Define the bounded operator on \(H^s\) tangent fields
\[
 \mathcal D_\eta W=\Pi_0\left(
 \operatorname{tr}A_\eta(P_\eta W),\
 -\operatorname{tr}(J_\eta A_\eta(P_\eta W))\right).
\]
At the identity this is divergence and curl, an isomorphism onto two mean-zero \(H^{s-1}\) functions by solving two scalar Poisson equations and using absence of harmonic one-forms. Its inverse is therefore analytic near identity by the operator Neumann series. For the actual area-preserving trajectory this pair computes the pullback of divergence and curl because subtraction of the mean does nothing. Divergence of Euler gives \(\Delta P=-\operatorname{tr}((\nabla X)^2)-|X|^2\) on the unit sphere, and \(\operatorname{curl}\nabla P=0\). Hence the actual solution satisfies the ambient ordinary differential equation
\[
 \dot\eta=v,\qquad
 \dot v=-|v|^2\eta-
 P_\eta\mathcal D_\eta^{-1}\Pi_0
 \left(-\operatorname{tr}((A_\eta v)^2)-|v|^2,\ 0\right).
\]
The normal acceleration is the first term. The right side has no loss of derivatives and is analytic on an open set of the fixed Banach space. Local analyticity in time follows, for instance by complexifying the convergent series and applying Picard iteration on a sufficiently small complex time disk with bounded Lipschitz constant on the chosen ball. Uniqueness identifies its real restriction with the trajectory. For any polynomial tangent field \(Y\), the velocity coefficient \(\int v\cdot Y(\eta)\,d\mu\) is thus analytic. This proves analyticity of all stream harmonic coefficients by taking rotated gradients of polynomial harmonics. This argument does not require the Eulerian field to be analytic as a spatial function.

**Eliminating the axis.** For a finite truncation through degree \(N>m\) restrict each degree \(l>m\) to the null conic as a binary form of degree \(2l\). An axis with all orders at most \(m\) exists exactly if these forms share a point with multiplicity at least \(l-m\) in each degree, ignoring identically zero forms. Indeed the opposite point is automatic by reality. In adapted axes the two vanishing orders read off the extreme azimuthal indices, since the different orders give distinct powers in a conic parameter. Each separated harmonic contributes a nonzero leading coefficient by the Legendre formula. Equivalently take all homogeneous partial derivatives of order \(l-m-1\) of the respective forms. They must share a projective zero, by Taylor expansion in coordinates centered at that projective point and homogeneity.

Raise the resulting forms to common degree \(D=N+m+1\) by including their products with **all** monomials of the missing degree. This preserves the common zero condition. For the resulting forms \(F_i\), take the linear map
\[
 (G_i)\longmapsto \sum_i G_iF_i
\]
from tuples of binary forms of degree \(D-1\) to binary forms of degree \(2D-1\). It fails to be onto exactly when there is a common zero. One direction follows by evaluation. Otherwise choose one nonzero form and a linear combination avoiding each of its finitely many roots, possible by avoiding finitely many proper hyperplanes. These two forms are coprime, so the corresponding two-input map is injective by divisibility and hence surjective by equal dimensions \(2D\).

Thus vanishing of finitely many analytic maximal minors detects the order bound with arbitrary axis. It persists from the accumulating times to the entire connected time interval for each \(N\). For each fixed time the admissible axes for these truncations are nested nonempty compact sets, hence have common intersection. The moving-axis classification applies. Countability follows by taking the union over integer bounds.
