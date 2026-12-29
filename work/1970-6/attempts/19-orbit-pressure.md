# [1970-6](../../../catalog/1970/1970-6.json) · Scalar pressure bounds at equal first modes

29 December 2026. Candidate partial obstruction to a negative index
for the remaining first-frequency case in [Le Brigant–Preston, §6](https://arxiv.org/pdf/2304.05674v3#page=16).
I use the coordinator's suggested diagonal pressure coordinates and
positive ground state. The following orbit estimates are direct
calculations, without numerical assumptions.

Let \(\psi=\cos x+\cos y\), on the square torus of periods \(2\pi\).
Write \(r=(x+y)/2\), \(s=(x-y)/2\), \(h=\cos r\cos s\). In a lift of
each trajectory,
\[
 r'=-\cos r\sin s,\quad s'=\sin r\cos s,\quad
 r''=-\sin r\cos r,\quad s''=-\sin s\cos s.
\]
The pressure has Hessian eigenvalues \(\cos 2r,\cos 2s\). By the
[pressure identity](../proofs/19-transport-index-audit.md) the index is
twice the material integral of the sum of the two scalar forms
\[
 Q_u(y)=\int (|y'|^2-\cos(2u)|y|^2)\,dt,
 \qquad u=r,s,
\]
where \(y\) is the corresponding coordinate component of the variation
field along the particle. Take real smooth compactly time-supported
fields and extend by zero to all time. We may ignore the measure-zero
levels \(|h|=0,1\). Other levels are regular compact circles in each
cell, and \(h\) is constant along them. The two turning points of
\(r\) per circuit occur at \(s\in\pi\mathbb Z\), and conversely for
\(s\). This follows directly by solving \(\cos r\cos s=h\) in the
cell. On each closed interval \(J\) between consecutive turning times
of \(u\), set \(\phi=|\cos u|>0\). For
\(A=-d^2/dt^2-\cos(2u)\) one has
\[
 A\phi=-h^2\phi,\qquad Au'=0,\qquad A\sin u=(1-h^2)\sin u.
\]
Indeed \((u')^2=\cos^2u-h^2\) and \(u''=-\sin u\cos u\).

**Axis traces.** If the Eulerian variation has zero r-component on
\(s\in\pi\mathbb Z\) and zero s-component on \(r\in\pi\mathbb Z\)
at each time, the index is nonnegative, even for mixed harmonics.
For a stream this requires only vanishing normal derivatives on these
two axes, with no global reflection assumption. On each interval y
vanishes at both endpoints. Since \(u'\) has simple zeros there and no
others inside, integration by parts gives
\[
 Q_{u,J}(y)=\int_J (u')^2 |(y/u')'|^2\,dt\ge0.
\]
The boundary term \(y^2u''/u'\) tends to zero. In fact equality for
smooth fields forces \(y\) to be a constant multiple of \(u'\) on
each interval, with the same constant on adjacent intervals by
differentiability, hence zero by compact time support.

**Sharp bound without trace assumptions.** On each such interval
\[
 Q_{u,J}(y)\ \ge\ (1-h^2)\int_J y^2\,dt
 -\frac{(\int_J \phi y\,dt)^2}{\int_J\phi^2\,dt}.
\]
For the proof set \(p=\phi^2\) and decompose \(y=\phi(b+w)\), with
b constant and \(\int_J p w=0\). Since \(\phi'=0\) at both ends,
\[
 Q_{u,J}(y)=\int_J p |w'|^2-h^2\int_J y^2.
\]
To prove \(\int_J p |w'|^2\ge\int_J p w^2\), put
\(F(t)=\int_{\inf J}^t p w\). It vanishes at both ends. The function
\(Z=u'\) has one strict sign inside and solves
\(-(Z'/p)'=Z/p\) because \(Z'/p=-\tan u\). Thus
\[
 \int_J (F'^2-F^2)/p=\int_J (Z^2/p)|(F/Z)'|^2\ge0
\]
with vanishing endpoint terms as before. Integrating \(\int_J pw^2
=-\int_J Fw'\) and using Cauchy–Schwarz now proves the estimate.
Equality holds on the span of \(\phi,\sin u\), by their Neumann
conditions and distinct eigenvalues.

Consequently any negative test must have both a nonzero axis trace of
the indicated kind and a sum of squared projections onto the positive
ground states exceeding the integral of \((1-h^2)|Y|^2\), with
components and normalization taken consistently. These are separate
necessary conditions. The latter bound alone is insufficient. A nearly
constant translation on a long time interval can have a large ground
state projection on small central orbits, while its full spatially
integrated potential term is zero. The first unresolved step is to
control the projections and the discarded positive energy jointly
using incompressibility, or to construct a test using their imbalance.
