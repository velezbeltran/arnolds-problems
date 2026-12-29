# [1970-6](../../../catalog/1970/1970-6.json) · Smooth surface curvature and stagnant interfaces

29 December 2026. **Candidate criterion.** This calculation extends
[19-curvature](19-curvature.md) and the surface part of
[16-curvature](16-curvature.md). It is a test for nonpositive curvature
in every section through a smooth steady incompressible flow \(X\)
on a connected closed oriented surface \(M\). It includes harmonic
test fields and does not assume analyticity, isolated stagnation,
or disjoint regular boundaries. The global condition is one explicit
trace/energy inequality on a single divergence-free field. Where
the metric is globally rotational on a sphere, \(\Omega'\ne0\) almost
everywhere and \(Q\) in (5) extends as a bounded \(C^1\) function
on the meridian, it reduces to the scalar differential test of
[Preston, Theorem 5.3](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Nonpositive_Curvature.pdf).
This does not turn the curvature condition into an equivalence for
absence of conjugate points.

## Criterion

Nonpositivity requires \(X(|X|^2)=0\) by [16-curvature](16-curvature.md).
Assume this from now on. The zero field and a parallel field on a flat
torus have nonpositive curvature. Otherwise use the regular component
description at the end of [19-curvature](19-curvature.md). In each component
\[
 ds^2=dr^2+\phi^2d\theta^2,\qquad X=-\Omega\partial_\theta,\qquad
 \phi,\Omega>0,\quad\theta\bmod 2\pi.
\]
The transverse parameter may close up with a rotation of the circle.
Say the component is separating if one, hence every, row separates
the ambient surface. Put \(v=\Omega\phi\), \(b=\Omega\phi'\),
\(A=v'-b=\phi\Omega'\), \(C=b'\).

The following three conditions together are necessary and sufficient.

1. On each nonseparating component \(\phi'=0\).
2. On each separating component \(C=0\) almost everywhere in the set \(A=0\).
3. For each smooth divergence-free \(W\) on the whole surface, write
\(W=J\nabla D\) on each separating cylinder, where \(J\) denotes positive
quarter turn. Let \(D^\circ=D-\langle D\rangle_\theta\). Then
\[
 \sum_{\mathrm{separating}}
 \int_{A\ne0}\left|D^\circ_r-\frac C A D^\circ\right|^2d\mu
 +\sum_{\mathrm{nonseparating}}\int_{A\ne0}|t^\circ|^2\,d\mu
 +\|\operatorname{proj}_{\mathcal F}\langle t\rangle_\theta\|_2^2
 \le\int_M |W|^2d\mu . \tag{1}
\]
On nonseparating cylinders \(t\) denotes the unit tangential
component of \(W\), and \(\mathcal F\) is the subspace on their
union consisting of
\[
 A\langle Z\cdot\partial_r\rangle_\theta
\]
as \(Z\) runs through smooth global divergence-free fields.
It is finite dimensional, since \(2\pi\phi\langle Z\cdot\partial_r\rangle_\theta\)
is the period of \(\iota_Z d\mu\) along the row and hence depends only
on its cohomology class. Also \(A\) is bounded uniformly by
\(2\|\nabla X\|_\infty\) as seen below. The projection term
accounts for global flux constraints across the whole collection,
including any twisted cylinder covering the surface.

Here \(d\mu\) is the metric area element, the same on both sides.
Use nonnegative integrals prior to any finiteness conclusion.
The stream \(D\) exists on each indicated open cylinder by divergence
freedom and zero flux across any separating row. Its constant is immaterial.
In particular the right side includes all the energy in stagnant regions.
The left side can be checked through a scalar quadratic form after
constraining the traces shared across cylinders. No global stream for
\(X\) or \(W\) is needed.

## Derivation

The Gauss numerator in [16-curvature](16-curvature.md) is nonpositive
for every smooth divergence-free \(Y\) exactly when
\[
 \mathcal A(W,Y)=
 \int_M\left(|W+\nabla_Y X|^2-B(Y,Y)\right)d\mu\ \ge0
 \quad\text{for all smooth divergence-free } W,Y, \tag{2}
\]
where \(B=\operatorname{Hess}P+R_X\). Indeed minimize over \(W\) by
orthogonal projection. The use of \(\nabla_Y X\) instead of
\(\nabla_XY\) is also permitted by the divergence-free bracket.
In the stagnant set both \(\nabla X\) and \(\nabla^2P\) vanish almost
everywhere by density points and the steady equation.

Use the orthonormal frame \(N=\partial_r,T=\phi^{-1}\partial_\theta\),
writing \(Y=yN+zT,\ W=wN+tT\). Since
\(\nabla_Y X=bz N-v'y T,\ P'=vb,\ K=-\phi''/\phi\), the diagonal
entries of \(B\) are \(2bv'-b^2,b^2\) and the mixed entry vanishes.
Thus the integrand in (2) is
\[
 |W|^2+A^2 y^2-2v'ty+2bwz. \tag{3}
\]
If a row does not separate, there is a smooth divergence-free \(W\)
with nonzero flux through it, hence the same flux through every row
of that cylinder. For instance choose a smooth simple closed transverse
curve crossing the row once by closing an arc in the connected
complement. In a thin tubular neighborhood use the closed one-form
\(\chi(s)ds\) with transverse coordinate \(s\) and interior bump of
integral one, extended by zero. Contract with area to define \(W\).
Now take \(y=0,\ z\) an arbitrary function compactly supported in
the interior interval, constant on each row. This is divergence-free.
The only term depending on \(z\) in (3) is linear, so \(b=0\),
proving condition 1. Conversely then (3) is a square plus \(w^2\).

On a separating cylinder write \(Y=J\nabla f\) as well. Thus
\(y=-f_\theta/\phi,\ z=f_r,\ w=-D_\theta/\phi,\ t=D_r\).
In particular \(y\) has zero circle mean. Integrating the last two
terms of (3) and using periodicity gives
\[
 \int(-2v'ty+2bwz)\,d\mu
 =-2\int y\left(A D^\circ_r-C D^\circ\right)\,d\mu. \tag{4}
\]
Indeed the part after removing \(-2Aty\) is twice the integral
of \(b(D_r f_\theta-D_\theta f_r)\,dr\,d\theta\). Integration
by parts gives the bulk term \(-2\int b' D^\circ f_\theta\,dr\,d\theta\).
The boundary term \(2b\int D^\circ f_\theta\,d\theta\) vanishes at
both ends. At a limiting immersed circle \(b\to0\) and both
factors are bounded. At a pole \(b\) is bounded and each factor
is \(O(\phi)\), by boundedness of the fields and the angular
primitive. The coefficients extend along each fixed interval by the
regular component description. This proves (4) on each such cylinder.

At fixed \(W\) write \(y=\bar y+y^\circ\) for circle mean and
fluctuation. On separating cylinders \(\bar y=0\). On nonseparating
cylinders (3) has \(b=0\) and hence additional mean cost
\(\int(A^2\bar y^2-2A\bar y\bar t)\,d\mu\) beyond the \(W\)-energy.
Its infimum over global fields is minus the squared projection term
in (1). On both types the fluctuation cost is
\[
 \int (A^2|y^\circ|^2-2y^\circ F)\,d\mu,\qquad
 F=A D^\circ_r-C D^\circ \ \text{or}\ F=A t^\circ
\]
respectively. Completing the square gives exactly the other two
subtractions in (1) provided \(F=0\) almost everywhere on \(A=0\).
This proves sufficiency by summing the bounds, since the costs on the
left of (1) are summable and the original smooth integrand is bounded.

For necessity, start with a fixed smooth global \(Y_0\) attaining the
optimal mean projection above. We may add any compactly supported
zero-circle-mean radial fluctuation \(z_0\) on finitely many cylinders:
integrate \(-\phi z_0\) in angle and use the resulting stream, extended
by zero. Cut a twisted cylinder along one row if necessary, losing
only a null set. With \(y_0\) the radial component of \(Y_0\), put
\[
 z_0=\chi (F-A^2 y_0^\circ)/(A^2+\delta).
\]
These are allowed smooth tests for smooth compact radial cutoffs
\(0\le\chi\le1\). As \(\delta\downarrow0\) and cutoffs increase to
one along a finite-component exhaustion, the gains
\(2z_0(F-A^2y_0^\circ)-A^2 z_0^2\) increase pointwise to the full
squared gain \(|F-A^2y_0^\circ|^2/A^2\) on \(A\ne0\), and to infinity
on \(A=0,\ F\ne0\). Thus the latter set must have measure zero.
Testing \(D\) with radial bumps times \(\cos\theta\) on successive
compact subintervals proves condition 2. The baseline component
integrals sum absolutely by the original smooth formula (2), as do
the separated mean terms. Monotone convergence of the gains therefore
gives exactly (1). This flux correction incorporates reviewer 14's
observation that the square on a nonseparating component can consume
some of the tangential \(W\) energy.

## Scalar reduction and coupling

Use conformal time \(d\tau=dr/\phi\) and \(Q=(\Omega\phi')'/\Omega'\)
where \(\Omega'\ne0\). For angular order \(m\ne0\), writing \(D_m=d\),
the difference of the two sides, right minus left, restricted to
a regular interval where \(\Omega'\ne0\), divided by \(2\pi\), is
\[
 [Q|d|^2]+\int(m^2-Q^2-\partial_\tau Q)|d|^2\,d\tau . \tag{5}
\]
Indeed subtract \(|\partial_\tau d-Qd|^2\) from
\(|\partial_\tau d|^2+m^2|d|^2\) and integrate. In particular
\(Q^2+\phi Q'\le1\) is necessary on each such interval. If the
intervals fill a sphere up to a null set and \(Q\) extends as a
bounded \(C^1\) function in \(r\) across the whole meridian,
this inequality is sufficient too, since the endpoint terms at
the poles vanish. This recovers the scalar mechanism behind
Preston's rotational criterion. On the flat torus the gluing result
of [19-curvature](19-curvature.md) pays the boundary terms for
arbitrary holes using harmonic extension.

## A failure of purely local gluing

On a sphere put an isometrically Euclidean annulus \(1<r<2\),
\(\phi=r\), with \(X=-\Omega\partial_\theta\) there and zero elsewhere.
Use \(\Omega=\exp(-1/((r-1)(2-r)))\) in the annulus. This smooth
steady field has \(P'=r\Omega^2\) there, with pressure constant
on each cap. We have \(Q=1\) except at the middle radius, with
a removable extension there. Thus every local scalar test passes.
For an order-one real trace \(D=\chi(r)\cos\theta\) with \(\chi=r\)
near \(1\), \(\chi=0\) near \(2\), the right side of (1) minus
its left side **on this annulus** equals \(-\pi\) by (5).

Take the inner cap to be the coordinate unit disk in
\(x=r\cos\theta,\ y=r\sin\theta\) with metric
\(dx^2+\eta(r)^2dy^2\), where \(0<\eta\le1\) is smooth,
one near \(r=1\), constant less than one near zero.
This matches the annulus in a collar. The outer cap can be any
smooth filling agreeing in a collar, obtained for example by
continuing \(\phi\) as a positive function and then decreasing
linearly with slope \(-1\) to a pole. Extend \(D\) by \(x\) on the
inner cap and by zero on the outer. Then \(W=J\nabla D\) is smooth.
The remaining energy on the caps is \(\int_{x^2+y^2<1}\eta\,dx\,dy<\pi\).
Thus (1) fails and some sectional curvature is positive. With a
Euclidean inner cap instead, the usual harmonic Fourier extension
pays every inner trace charge and all sectional curvatures through
\(X\) are nonpositive, by (5). The two examples have identical
geometry and dynamics throughout the moving set and in a neighborhood
of its closure. The distinction is confined to a stagnant region.

**Review target.** Verify the zero-flux restriction, sign in (4),
and compactly supported elimination of \(y\) at radii on which \(A=0\).
The criterion still requires a global quadratic-form comparison when
many components interact. There is no claim that every smooth patch
satisfying just the scalar differential test can be glued.

## A switch of conjugacy by changing only a stagnant cap

For this comparison modify the annular angular speed in **both**
metrics to
\[
 \Omega(r)=(3-2r)\exp[-1/((r-1)(2-r))],\qquad 1<r<2 .
\]
Use the same zero extension. The two moving subannuli rotate in
opposite directions, separated by the stagnant circle \(r=3/2\).
All preceding curvature calculations remain valid: in the second
subannulus one may reverse both coordinates to put the field in the
earlier orientation convention, or simply use signed angular speed
throughout the Euclidean annulus. Since \(Q=1\) off the finitely many
critical radii in increasing \(r\), the charges at the shared boundary
cancel. In particular the Euclidean inner cap still gives nonpositive
curvature and hence no conjugate points.

Choose real \(\omega>0\) sufficiently small that there are radii
\(r_+,r_-\) in \((1,2)\) with \(\Omega(r_+)=\omega\) and
\(\Omega(r_-)=-\omega\). For \(m=\pm1\) take smooth cutoffs
\(\chi_m(r)\) one below \(r_m-\delta\), zero above \(r_m+\delta\),
with derivatives \(O(1/\delta)\). Consider the complex stream
\[
 f=\sum_{m=\pm1}r\chi_m(r)e^{im\theta}.
\]
Extend by \(2x\) in the inner cap and by zero in the outer cap.
This is a global smooth stream. For the time-harmonic variation
\(e^{i\omega t}J\nabla f\), the index per unit time is (2) with
\(Y=J\nabla f,\ W=J\nabla(i\omega f+Xf)\) and Hermitian norms,
by \([X,J\nabla f]=J\nabla(Xf)\) and the material index formula.
On the annulus its value on each order, with \(f_m=r\chi_m\), is
\[
 2\pi\int_1^2(\omega-m\Omega)^2 r|f_m'-f_m/r|^2\,dr
 +2\pi\omega^2[|f_m|^2]_1^2 .
\]
Indeed use the annular square of [19-curvature](19-curvature.md)
with \(g_m=i\omega f_m\), valid also with signed angular speed
since it uses no division by \(\Omega\). On the support of \(\chi_m'\)
the factor \(\omega-m\Omega\) is \(O(\delta)\), so the two integrals
cost \(O(\delta)\) in total. The combined boundary charge is
\(-4\pi\omega^2\). The entire remaining cost is on the inner cap and
equals \(4\omega^2\int_{x^2+y^2<1}\eta\,dx\,dy<4\pi\omega^2\).
Thus the index per unit time is strictly negative for small \(\delta\).
Both signs of angular speed are used so that the inner trace can be
real, allowing the cheap extension through the cap.

Multiply by a smooth compact temporal bump \(a(t/T)\). The real and
imaginary indices sum to the above negative number times
\(T\int a^2\), plus \(T^{-1}\int(a')^2\|\nabla f\|_2^2\),
since the mixed terms integrate to zero. One real test therefore has
negative index on every sufficiently long interval. The surface
Fredholm and fixed-initial-time argument after (gap) in the
[manuscript](../paper.tex) applies to this sphere. Thus with the
modified inner cap the geodesic has conjugate times to zero with bounded
gaps. This yields opposite conjugacy behavior under a metric change
confined to the stagnant set, while the two steady velocity fields
agree identically in the fixed coordinates and the metrics agree in
a whole neighborhood of the closure of the moving set.

## A fixed surface and even a fixed area form

One may take the two cap metrics in the last construction to be
\(dx^2+dy^2\) and
\[
                  \eta(r)^{-1}dx^2+\eta(r)dy^2 .
\]
The second is conformal to the metric above, has the same area form as
the first, and leaves the Dirichlet cost of \(2x\) unchanged. Thus
velocity, pressure (including its global mean normalization), vorticity
and area form agree pointwise under the switch. The metrics can be
arbitrarily close in the smooth topology by taking
\(\eta=1-\varepsilon h\) for any nonzero smooth nonnegative radial
bump supported in the open unit disk and letting \(\varepsilon\downarrow0\).

Equivalently take a **single** smooth closed oriented surface having
two disjoint coordinate disks of radius larger than two with
Euclidean metrics there except for the anisotropic inner cap in the
second. Such a metric can be constructed on a surface of any genus by
a partition of unity. Use the specified signed angular speed in one
disk, zero everywhere else, and compare the field obtained by using
it in the other disk instead. These flows even admit a conjugacy
by a smooth area-preserving diffeomorphism agreeing with the coordinate
identification near both moving annuli. To avoid any extension theorem,
choose the two coordinate disks inside one large Euclidean chart at
opposite centers, with the anisotropic alteration above preserving
coordinate area. Prescribe the Euclidean metric throughout the chart
up to the alteration and out beyond the support of the taper before
extending the metric to the rest of the surface. Rotate by \(\pi\) in this large chart out to a
circle containing both closed disks, then taper the rotation angle
smoothly as a function of radius to zero inside the chart. This
radius-dependent rotation preserves the coordinate area form, and
the half-turn preserves the radial angular-speed formula. It is joined
to the identity by scaling the rotation angle.

For the first flow nonpositive curvature follows from the Euclidean
disk estimate alone, since outside that disk the field is zero.
For the second flow the negative test is supported inside its own
disk. The two associated geodesics on the same group with the same
metric therefore have opposite conjugacy behavior even though their
Eulerian velocities are conjugate under an area-preserving map which
is isometric on a neighborhood of their moving supports.
