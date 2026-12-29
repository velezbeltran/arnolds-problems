# [1970-6](../../../catalog/1970/1970-6.json) · Fixing the velocity and area form

29 December 2026. Candidate proof. Fix a smooth nowhere-zero field \(X\) preserving a smooth area form \(\mu\) on a connected closed oriented surface. A realization means a smooth Riemannian metric of area form \(\mu\) making \(X\) steady Euler.

* If there is no periodic orbit, every realization is irrotational and has no conjugate times, even on finite covers.
* If there is a periodic orbit, all orbits are periodic. There is a flat realization without conjugate times, and there are realizations with bounded-gap conjugate times arbitrarily close to that one in the smooth topology.
* If the minimal periods vary, the same fixed \(X,\mu\) admit **two arbitrarily close realizations with opposite outcomes and identical pressure and vorticity**. They differ only by twist and are isometric locally by velocity-preserving maps. For each prescribed integer \(k\ge2\) one can arrange no conjugate times on every connected cover of degree below \(k\), but bounded-gap conjugacy on a cyclic cover of degree \(k\).

Thus even a prescribed smooth profile with degenerate critical sets admits the twist phenomenon of [19-rotation](19-rotation.md). The flat approximation and the matching of pressure and vorticity in the last two assertions are separate conclusions.

## Orbit alternatives

The surface is a torus by Poincaré–Hopf. Without periodic orbits, every smooth first integral is constant: a regular value of a nonconstant one would have a compact one-dimensional fiber carrying a nonvanishing tangent velocity. In particular steady vorticity is constant, hence zero by Stokes. The claim follows by [19-particle](19-particle.md). Here the assertion concerns any existing realization.

Suppose a periodic orbit exists. It is essential, since a contractible embedded orbit would bound a disk and its tangent velocity would have winding number one in a disk trivialization, impossible for a nonvanishing extension. The closed nowhere-zero form \(\iota_X\mu\) annihilates this cycle. Its periods therefore form a discrete cyclic group, nonzero since a real primitive would have extrema. Integration modulo the positive generator gives a submersion to a circle. All fibers are connected: transport them around the base using a vector field projecting to unit speed. The return permutation on fiber components is transitive by connectedness, and a loop of winding one exists by the choice of generator, forcing a single component. Thus all orbits are periodic.

There are global smooth coordinates \(s\bmod S,\theta\bmod 2\pi\) with
\[
 d\mu=ds\,d\theta,\qquad X=-\Omega(s)\partial_\theta,\qquad\Omega>0 .
\]
Indeed select a smooth section by joining a point to its inverse return image in a fiber, constant near the endpoints of the joining path in the transport trivialization. Use normalized orbit time from the section, with negative sign, as angle. The period is smooth by integrating the smooth inverse velocity in each local fiber trivialization. Divergence freedom makes the area density independent of angle, so absorb it into the increasing transverse coordinate \(s\).

## Pressure, vorticity, and the flat limit

Take any smooth positive \(C(s)\) and any real \(\Theta\), with metric
\[
 C^{-1} ds^2+C(d\theta-\Theta\,ds/S)^2 .
\]
In the untwisted local angle and radius \(dr=ds/\sqrt C\) this is the torus of [19-rotation](19-rotation.md), with \(\phi=\sqrt C\) and twist \(\Theta\). Write primes for \(s\)-derivatives throughout this note. The area is unchanged, and
\[
 P'=\tfrac12 C'\Omega^2,\qquad \zeta=-(C\Omega)',\qquad
 B=-\int_0^S \frac{C'\Omega}{C}(C\Omega)'\,ds, \tag{1}
\]
where \(B\) is the flux test coefficient there. The pressure primitive exists whenever \(C\) is a function of \(\Omega\), or \(\Omega\) is constant. Constant \(C\) gives a flat parallel shear and constant pressure. For variable \(\Omega\) take \(C=1+\eta\Omega\), \(\eta>0\), and for constant \(\Omega\) take any nonconstant \(C\) arbitrarily close to one. Both give \(B<0\) and hence bounded-gap conjugacy. This proves the flat approximation assertion.

## A freely prescribed period function

Now \(\Omega\) is an arbitrary nonconstant smooth positive periodic function. Put
\[
 C=A C_0,\qquad C_0=\frac{1+\varepsilon p(\Omega)}{\Omega}
\]
for constants \(A,\varepsilon>0\). Choose a smooth real \(p\) and a number \(\alpha_0>\max\Omega\) with
\[
 \int p'(\Omega)\Omega'^2 ds>0,\qquad
 \int \frac{p'(\Omega)\Omega'^2}{(\Omega-\alpha_0)^2}ds<0 .\tag{2}
\]
Here \(p'\) denotes derivative in its argument. Require also that its support lie inside two small disjoint intervals of regular values. Such intervals exist by Sard and compactness. Use a positive bump in the lower interval and a negative bump in the upper one for \(p'\). Both have positive absolute mass against \(\Omega'^2 ds\), and the second weight in (2) is strictly larger on the upper interval. First balance the masses, then slightly decrease the negative one. Equation (1) gives \(B=A\varepsilon\int p'(\Omega)\Omega'^2 ds+O(A\varepsilon^2)>0\) for sufficiently small \(\varepsilon\).

Let \(w=\Omega-\alpha,\ g=w f\) in the test (1) of [19-rotation](19-rotation.md). Write \(p(\Omega)''\) below for the second \(s\)-derivative of the composition. The transformed order-\(m\) form divided by \(A\) is
\[
 \int\left[
 C_0 |g'|^2+\left(\frac{m^2}{A^2 C_0}+
 \varepsilon\frac{p(\Omega)''}{\Omega-\alpha}\right)|g|^2
 \right]ds .\tag{3}
\]
Indeed the two derivative potentials combine into
\((C\Omega')'+(C'\Omega)'=(C\Omega)''\) before scaling. At a root use \(|g|^2/w=w|f|^2\), including intervals of roots.

There is a constant \(D\) independent of \(\alpha,A,\varepsilon\) and the phase, such that the absolute integral of the last potential without its factor \(\varepsilon\) is bounded by
\[
 D\int (|g'|^2+|g|^2)\,ds \tag{4}
\]
on each period for profiles with a single-period unitary phase. Enlarge the two support intervals within regular values by a fixed margin. If \(\alpha\) is outside the corresponding enlarged interval its denominator on that support is bounded below. Otherwise on each lifted monotone arc over the enlarged interval there is a zero of \(g\) at the root, and the reciprocal denominator is at most a constant times reciprocal distance to that root. Integrate using \(|g(s)|^2\le |s-s_*|\int_{\rm arc}|g'|^2\). There are only finitely many arcs by compactness and regularity. The same bound summed over periods holds for a phase imposed only after \(d\) periods: choose the transverse seam away from the enlarged arcs. For interior frequencies \(\alpha\in\operatorname{range}\Omega\), the \(L^2\) term in (4) is controlled by the derivative term uniformly even on repeated periods, by dividing the line at the repeated copies of any one root. Thus for small \(\varepsilon\) these frequencies cannot give negativity.

For periodic \(g\) at exterior frequencies define
\[
 \lambda=\sup_{\alpha\notin\operatorname{range}\Omega,\,g\ne0}
 \frac{-\int_0^S(C_0|g'|^2+\varepsilon p(\Omega)'' |g|^2/(\Omega-\alpha))ds}
 {\int_0^S |g|^2/C_0\,ds}.
\]
Then \(c\varepsilon\le\lambda\le C_1\varepsilon\) with positive constants independent of small \(\varepsilon\). The upper bound follows from (4), and the lower from \(g=1,\alpha=\alpha_0\) by integration by parts and (2). For a periodic order the exact condition for a negative test is \(m/A<\sqrt\lambda\). The same threshold holds on repeated periods by folding the modulus as in [19-rotation](19-rotation.md).

## Twist and covering degree

Fix \(k\ge2\). Choose sufficiently small \(\varepsilon>0\) depending on \(k,\Omega,p\), and set
\[
 A=(1+1/(2k))/\sqrt\lambda,\qquad \Theta=2\pi/k .
\]
A \(k\)-fold transverse cover admits the periodic order-one negative test. For every \(d<k\) check the cover multiplying both periods by \(d\), as it covers every connected degree-\(d\) cover. The order \(m=j/d,\ j\ge1\), has phase \(e^{ij\Theta}\) after the \(d\) periods. If trivial then \(m\ge k/d>1+1/(2k)\), ruling out a negative test. Otherwise
\[
 \int |g'|^2 ds\ge (2\pi/(Sdk))^2\int |g|^2 ds
\]
on this longer interval by shifted Fourier series, so (4) excludes negativity uniformly for sufficiently small \(\varepsilon\). The flux coefficient stays positive. This proves the covering assertion.

Keep \(A,C_0\) fixed and vary the twist continuously between zero and \(2\pi/k\). At zero there is an order-one negative test on the base itself, and at the other end there are no conjugate times. By connectedness there are arbitrarily close parameter pairs with opposite outcomes. Formula (1) shows the pointwise agreement of pressure with fixed mean, and of vorticity. Local identification by the untwisted angle preserves \(X\) as claimed.

## Existence of an irrotational realization without periodic orbits

Here are details to make the first alternative nonvacuous in every case. Let \(\sigma=\iota_X\mu\). Its period group is dense in \(\mathbb R\), since otherwise circle integration or a real primitive would contradict the hypotheses. On the universal cover take \(du=\sigma\). The lift of any smooth field with \(\sigma(V)=1\) is complete and its flow identifies the cover with \(\mathbb R\times\{u=0\}\). Thus this level is connected and a line. Each level is a single \(X\)-orbit by completeness and nonvanishing. Using the \(V\)-orbit through one point as section, the coordinates \(u,t\) given by \(X\)-time from that section are global. Deck transformations act by
\[
 (u,t)\mapsto(u+c,t+b(u))
\]
since they preserve \(X\) and \(\sigma\).

Every invariant probability measure lifts to a locally finite deck-invariant measure, necessarily \(\nu(du)\,dt\) by translation invariance in time (evaluate rectangles and use translation invariance of the measure in their time coordinate). The deck shifts force \(\nu\) invariant under a dense group of translations, hence all translations by testing on compactly supported continuous functions. This proves unique ergodicity with normalized area. Choose a smooth closed form \(\beta_0\) with \(\int\beta_0(X)\mu=\int\beta_0\wedge\sigma>0\) by the nondegenerate torus pairing. The time averages of \(\beta_0(X)\) converge uniformly to their positive space average: otherwise empirical measures on a sequence of arbitrarily long orbit segments have an invariant weak limit violating uniqueness. For a sufficiently long finite time let \(\beta\) be the average of the pullbacks of \(\beta_0\) by the flow. Then \(\beta\) is smooth closed and \(\beta(X)>0\). The metric
\[
 (\beta^2+\sigma^2)/\beta(X)
\]
has area \(\mu\) since \(\beta\wedge\sigma=\beta(X)\mu\), and \(X^\flat=\beta\). Thus \(X\) is steady Euler with \(P=-|X|^2/2\), as required.

## The constant-period case and a stretching consequence

For **every** realization in the constant-period case, absence of conjugate points is equivalent to irrotationality. In particular matching vorticity cannot switch the answer there.

More generally take any steady smooth Euler field on a connected closed oriented surface, now allowing zeros. If it has no conjugate times and is not irrotational, its flow map has derivative growing at least linearly on some open set for all sufficiently large times. In fact on every annular family of regular periodic streamlines with nowhere vanishing vorticity differential the angular speed is strictly monotone except possibly for one nondegenerate turning point.

Here are details. In area coordinates \(ds\,d\theta\) on such an annulus write \(X=-\Omega(s)\partial_\theta\), \(\Omega>0,\ \zeta=\zeta(s)\). With \(w=\Omega-\alpha\) the harmonic index of \(f(s)e^{i\theta}\) for compact real \(f\), up to the angular factor, is
\[
 \int\left\langle |d(w f e^{i\theta})|^2\right\rangle ds
 -\int \zeta' w f^2 ds .
\]
This is the stream identity in [19-circle](19-circle.md), from [Preston, Corollary 9, (41)](https://arxiv.org/pdf/2206.09537#page=12), with \(k=\zeta'/\Omega\). It uses the actual inverse metric, which need not be rotational. If \(\Omega'=\Omega''=0\) at a point taken as zero, use \(f=F(s/\rho)\) for a nonzero smooth compact bump and \(\alpha=\Omega(0)-c\rho^2\). On its support \(w=c\rho^2+o(\rho^2)\), \(w'=o(\rho)\). Divide the index by \(\rho^3\) and take the limit to obtain
\[
 c^2\langle |ds|^2\rangle_{s=0}\int |F'|^2
 -c\zeta'(0)\int F^2 .
\]
This is negative for small \(c\) of the sign of \(\zeta'(0)\), giving bounded-gap conjugacy. At a nondegenerate critical point, if \(\Omega''\zeta'>0\), approach the critical value from the side outside the local range and set \(f=F/w\) with a fixed smooth bump nonzero at the critical point. The energy stays fixed and the subtracted term tends to positive infinity by the quadratic Taylor expansion. Thus every critical point under absence is simple with \(\Omega''\zeta'<0\). The sign of \(\zeta'\) is fixed, so there can be at most one.

If \(\zeta\) is nonzero it is nonconstant by Stokes. There is a point with \(d\zeta\ne0,\ X\ne0\), since \(X\) cannot vanish on an open set where \(d\zeta\ne0\). A nearby regular value of \(\zeta\) yields a closed regular level, though care is necessary if there are stationary points elsewhere on that level.

Indeed on a regular level collar \(X=aJ\nabla\zeta\), and divergence freedom gives \((J\nabla\zeta)a=0\). Thus \(a\) is constant on each row, so the component meeting the chosen nonzero patch has a smaller collar of moving circles. Taking normalized orbit angle and absorbing the transverse area density as above supplies the needed coordinates. Under absence choose a smaller closed subannulus with \(|\Omega'|\) uniformly positive. The flow map there is \((s,\theta)\mapsto(s,\theta-t\Omega(s))\), giving the asserted lower bound by uniform metric equivalence. This proves in particular the constant-period assertion. It also shows that a non-irrotational steady field on any such surface has bounded-gap conjugacy if the derivative of its flow is sublinear along a sequence of times in even a single \(L^p\) norm, \(1\le p\le\infty\): either the preceding negative tests apply on the regular collar, or that collar alone forces linear growth.
