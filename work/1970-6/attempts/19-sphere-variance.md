# [1970-6](../../../catalog/1970/1970-6.json) · Orbit variance tests on the round sphere

29 December 2026. Candidate partial results for the smooth stationary case left by [19-sphere](19-sphere.md). No implication from the sign of vorticity alone is presumed. Normalize the sphere to radius one and use ordinary area. Put \(X=J\nabla H\ne0,\ \zeta=\Delta H\). The position vector is \(x\). Nonzero dipole is already treated in that note.

## A quantitative obstruction to absence

Suppose the critical set is finite. On the regular set let \(d\zeta=q\,dH\), and assume only \(q_+\in L^p\) for some \(p>1\); there is no integrability condition on \(q_-\). In particular smooth Morse data suffice, since at a nondegenerate critical point \(\nabla\zeta\) vanishes by differentiating \(X\zeta=0\) and inverting \(DX\), and \(v=|X|\) dominates distance. Write \(\bar x\) for the time average on each regular orbit, defined almost everywhere, \(L=X\cdot\nabla\) on scalars extended componentwise, and set
\[
 E=\int\zeta^2,\quad
 A=\int q|x-\bar x|^2,\quad
 D=\int |d(LX)|^2+q|LX|^2.
\]
Here \(LX\) is the ordinary ambient derivative, \(LX=-\nabla P-v^2x\) with \(P\) the pressure. In the definition of \(D\) the integral covers both terms. It is finite since \(q LX=(J\nabla\zeta\cdot\nabla)X\) almost everywhere.

**Unless positive times conjugate to zero have bounded gaps, necessarily**
\[
 D>0,\qquad A\ge E^2/D>0. \tag{1}
\]
Indeed one can replace the scalar inequality by the joint matrix test below. A simpler consequence, with no occurrence of \(q_-\) in the hypothesis, is bounded-gap conjugacy whenever
\[
 \int q_+\le E/\operatorname{Lip}(X)^2,\tag{2}
\]
where the Lipschitz constant is for ambient chord distance in both domain and range. It can also be replaced by the larger \((\pi/2)\sup |dX|\). This allows vorticity derivatives of both signs.

For the proof take any constant \(b\in\mathbb R^3\), \(f_*=b\cdot x\), \(u=Lf_*=b\cdot X\). Rotation invariance gives \(\Delta u=q u\) because \(u\) is the derivative of \(H\) along a Killing field. By [17-essential, §§2–3](17-essential.md) choose smooth \(f_j=f_*+\text{first integral}\), \(z_j\), with \(w_j=f_j-Lz_j\to0\) in \(H^1\). The time-dilated test \(af_j-a'(z_j+y)\), for arbitrary fixed smooth \(y\), gives conjugates with bounded gaps if
\[
 \int |d(w_j-Ly)|^2+q|Lz_j+Ly|^2<0.
\]
The orbit-averaging projection is contractive in every finite \(L^r\) by time-angle disintegration and Jensen. Hence \(Lz_j\to b\cdot(x-\bar x)\) in all such norms by Sobolev embedding. The positive part passes by Hölder, the negative by Fatou along an almost everywhere convergent subsequence. Thus in the absence of bounded gaps one must have
\[
 \int |d(Ly)|^2+q|b\cdot(x-\bar x)+Ly|^2\ge0 .\tag{3}
\]
In particular taking \(y=0\) proves finiteness of the negative integral.

Take \(b\) successively the coordinate axes and \(y=t b\cdot X\). The summed inequality reads
\[
 A+2t E+t^2D\ge0\qquad(t\in\mathbb R).
\]
Indeed \(\int q(x-\bar x)\cdot LX=-\int q|X|^2=E\) by time integration on each circle, \(LX\) having zero average and \(Lx=X\). Integrability also follows from smoothness of \(qX=J\nabla\zeta\). This proves (1). More generally the block matrix with diagonal blocks \(\int q(x-\bar x)^{\otimes2}\) and \(\int \nabla(LX)\nabla(LX)^t+q(LX)^{\otimes2}\) and mixed block \(-\int q X^{\otimes2}=\int \nabla X\nabla X^t\) must be positive semidefinite (ambient coordinates index the rows). In the nonzonal case the mixed block is positive definite since no nonzero rotation annihilates \(H\).

On each orbit the variance of \(X\), whose mean is zero, is at most \(\operatorname{Lip}(X)^2\) times that of \(x\), by averaging squared pairwise differences. Since \(q\) is constant on each orbit and \(\int q_- v^2\ge E\), this gives \(A\le\int q_+-E/\operatorname{Lip}(X)^2\). This proves (2). The argument also works directly with the smaller positive term \(\int q_+|x-\bar x|^2\).

Another consequence with no adverse weight on the right is
\[
 \left(\int q_+ |x-\bar x|^2\right)
 \left(\int |d(LX)|^2 + q_+|LX|^2\right)
 \ge \left(2E+\int q_+v^2\right)^2 .\tag{4}
\]
Indeed (1) gives \(\sqrt{AD}\ge E\). Ordinary Cauchy in the \(q_-\) measure gives \(\sqrt{(\int q_-|x-\bar x|^2)(\int q_-|LX|^2)}\ge \int q_-v^2=E+\int q_+v^2\). Add these two inequalities and use two-dimensional Cauchy. These tests can use pressure and the topological identity of [19-particle](19-particle.md): in particular
\[
 \int |LX|^2/v^2 = 2\pi\int_a^b\chi(\{B\le h\})\,dh
 +\int (v^2+P-b),\qquad B=P+v^2/2,\quad a=\min B,\quad b=\max B.
\]
The curvature identity alone controls an acceleration moment, not its derivative energy or its correlation with \(q_+\), so it does not yet supply a contradiction to (4).

## Strong velocity neighborhoods, without critical-set restrictions

For each fixed harmonic degree \(n\ge1\) there is \(\delta_n>0\) such that every smooth stationary Euler field with unit kinetic \(L^2\) norm whose velocity projection off degree \(n\) has \(L^2\) norm below \(\delta_n\) has bounded-gap conjugacy, with a common gap bound. In particular for zero dipole there exists an absolute \(\epsilon>0\) giving the conclusion for
\[
 \int\zeta^2\le(6+\epsilon)\int|X|^2 .
\]
No sign or bound on the vorticity derivative is needed here.

In fact the unit sphere of degree-\(n\) velocities is compact and every such velocity has a fixed smooth negative time test by [19-sphere](19-sphere.md). The material index on any fixed smooth Eulerian divergence-free test depends continuously on the stationary velocity in the **strong \(L^2\)** topology. The material derivative and base curvature terms use only the undifferentiated velocity. For the pressure term, integrate by parts twice in space to pair the pressure with a fixed smooth mean-zero scalar. Solve the scalar Poisson equation for that scalar, and use \(\Delta P=-\operatorname{div}\operatorname{div}(X\otimes X)\) to pair \(X\otimes X\) against a smooth Hessian. This is continuous because \(X\otimes X\) converges strongly in \(L^1\). A finite subcover supplies the uniform time and neighborhood, since the normalized projection onto the chosen band is close when the discarded norm is small. For the last assertion expand in degrees: after removal of the dipole, the enstrophy to kinetic energy quotient is the energy-weighted average of \(6,12,20,\ldots\), giving discarded squared norm at most \(\epsilon/6\) after normalization. Time rescaling removes the normalization, with gap bound inversely proportional to speed norm.

The general zero-dipole case remains unsettled by these arguments. In particular no uniform sign of \(A\) has been established when \(q\) is strongly positive on some levels and strongly negative on others.

**Extension to moving flows.** The last zero-dipole enstrophy assertion also holds for arbitrary smooth time-dependent Euler solutions on the round sphere. Normalize energy as above. Angular momentum, energy and enstrophy are conserved by the Euler equation and vorticity transport. At the start of any interval, choose the unit degree-two velocity \(V\) given by normalized projection. It is stationary. Over the common test duration \(T_*\) obtained by a finite subcover, smooth uniqueness in the energy estimate gives
\[
 \|X(t)-V\|_2\le e^{t\|\nabla V\|_\infty}\|X(0)-V\|_2 .
\]
Indeed the transport term in the difference equation integrates to zero, as does pressure. The gradient bound is uniform on the compact sphere of pure modes. The pressure duality argument works at every time, so the pressure and other index pairings on fixed tests are continuous in the uniform-in-time strong \(L^2\) metric. More explicitly take the finite cover by balls of radii \(r_j/2\) centered at pure velocities for which the respective fixed tests remain negative for paths in the concentric uniform-in-time balls of radii \(r_j\). Decrease \(\epsilon\) so the displayed estimate keeps the solution within \(\min r_j/2\) of its initial projection on \([0,T_*]\). Thus every interval of that length admits a negative test. The fixed-initial-time argument in [19-sphere](19-sphere.md) applies without stationarity. The same proof works at any fixed degree \(n\) for flows having no degrees below \(n\) throughout their lifespan, with \(6\) replaced by \(n(n+1)\).

In particular at \(n=3\) this applies to antipodally odd streams of zero dipole whenever the quotient is at most \(12+\epsilon_3\). Oddness persists by uniqueness under the orientation-reversing antipodal map with sign change of the stream. More generally any isometry symmetry group forces its forbidden harmonics to remain absent by the same uniqueness argument, with the sign of the stream changed for orientation-reversing symmetries. Allowing a dipole, there is also a uniform bound near the whole unit sphere in degrees one and two whenever
\[
 \int\zeta^2-2\|X_1\|_2^2 \le 6\|X-X_1\|_2^2+\epsilon\|X\|_2^2 ,
\]
where \(X_1\) is the dipole projection. This time use [19-sphere](19-sphere.md)'s explicit rotating solutions for the comparison trajectories, which have a common derivative bound along the compact family and negative tests on uniform finite intervals. The same relative energy proof uses \(\sup_t\|\nabla V(t)\|_\infty\) in the exponent. The hypothesis is conserved and forces the squared norm off degrees one and two to be at most \(\epsilon\|X\|_2^2/6\).

## A uniform spectral exclusion for arbitrary steady or moving data

The finite-spectrum classification gives a stronger compactness statement for general bands. For every integer \(N\ge1\) there are \(T_N,\delta_N>0\) such that for a smooth Euler solution of unit kinetic \(L^2\) norm on the round sphere, any open positive-time interval \(I\) of length \(T_N\) with
\[
 \frac1{T_N}\int_I\|\Pi_{>N}X(t)\|_2^2\,dt<\delta_N
\]
contains a time conjugate to the original time zero. Here \(\Pi_{>N}\) projects onto all velocity harmonics of degrees exceeding \(N\). In particular a stationary flow without conjugate times would have at least this much fractional energy in its high modes at **every** cutoff. The constants here need not be explicit or uniform in \(N\).

Choose \(T_N\) so every unit kinetic norm Euler solution supported throughout in degrees up to \(N\) admits a smooth negative test compactly supported in the open interval of this length. This follows by [19-sphere](19-sphere.md), including compactness of the classified unit families, or by finite-dimensional norm equivalence and time rescaling in the uniform bound there. A finite-spectrum solution initially defined only on that interval extends by the explicit classified trajectories.

If no such threshold exists, shift intervals to \((0,T_N)\) and take smooth solutions with vanishing integrated tail and no negative test there. For each of finitely many normalized low-mode basis vectors \(Y\), the coefficient derivative is \(\int\langle X,\nabla_X Y\rangle\), bounded by \(\sup|\nabla Y|\). Thus the low projections converge uniformly along a subsequence by Arzelà–Ascoli, and the full velocities converge strongly in spacetime \(L^2\) to a continuous finite-mode path. Products converge in spacetime \(L^1\). Hence that path satisfies the weak Euler equation against every smooth divergence-free test. Its low coefficients solve a polynomial ordinary differential equation and are smooth. The full equation then holds classically and the norm is one by strong convergence and continuity. A negative test for this limiting path remains negative along the sequence by the pressure duality calculation above, now with strong spacetime \(L^2\) convergence. This contradiction proves uniform existence of an interior negative test. The fixed-initial-time index argument gives the assertion on the original interval without changing the conjugacy reference point.

For \(N=2\), taking the discarded energy small at even one instant suffices by comparison to the corresponding projected exact solution over the next \(T_2\), as above. For larger \(N\) a projection at a single instant need not solve the full equation, so the general statement uses the time integral.

## High rotational symmetry at bounded enstrophy

Fix an enstrophy bound \(C\), still normalizing kinetic norm to one. There exist \(T(C),\delta(C)>0\) such that the interval conclusion above holds when the **mean squared \(L^2\) distance to zonal fields** is below \(\delta(C)\), allowing an independently chosen axis at each time. In particular every such smooth Euler flow initially invariant under one rotation of sufficiently high order \(m\) depending on \(C\) has uniformly bounded gaps. Indeed uniqueness preserves the symmetry. Only multiples of \(m\) occur in azimuth, hence the squared norm outside the zonal part is at most \(C/(m(m+1))\) by spectral decomposition.

The unit zonal fields of enstrophy at most \(C\), allowing weak \(H^1\) velocities, form a compact set in \(L^2\) by the spectral tail estimate, lower semicontinuity and compactness of the axis set. Each has a negative test in the pressure-duality index. In polar coordinates \(X=-\Omega(r)\partial_\theta\), \(\Omega\in H^1_{\rm loc}(0,\pi)\), and
\(\int\sin r\cos^2 r\,\Omega^2 dr<\infty\) by the angular covariant derivative. Choose an interval component of \(\Omega>\omega>0\) by local continuity, allowing reversal. In the [zonal test](19-sphere.md)
\[
 \int\sin^3 r\left((\Omega-\omega)^2|\chi'|^2
       -2\omega(\Omega-\omega)|\chi|^2\right)\,dr
\]
use interior cutoffs approaching one. At an interior root \(r_*\), Cauchy gives \(|\Omega(r)-\omega|^2\le |r-r_*|\int_{[r_*,r]}|\Omega'|^2\), with unsigned integration, so the derivative cost vanishes. At a pole use \(\sin^3r/\eta^2\le4\sin r\) in collar width \(2\eta\) and the integrability above. Each fixed test formula follows by smooth zonal approximation in \(L^2\), for instance by harmonic projections, using pressure duality. Hence one gets a strict negative test with finite temporal support by dilation and a common duration by compactness.

If the interval assertion failed at that duration, the coefficient compactness proof above and the uniform enstrophy tail give convergence along a subsequence in \(C_t L^2_x\), by diagonal extraction over all degrees. The limit is a continuous weak Euler path, zonal at every time since the union over axes is closed. Each such field has zero Euler acceleration after divergence-free projection by smooth zonal approximation. Thus every velocity coefficient is constant in time, yielding a single stationary member of the compact set and contradicting absence of a negative test along the sequence.
