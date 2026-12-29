# [1970-6](../../../catalog/1970/1970-6.json) · A pressure–vorticity test on any closed surface

29 December 2026. Candidate proof. Let \(X\) be a smooth steady Euler field on a closed oriented Riemannian surface, \(P\) its pressure, \(J\) the positive quarter-turn and \(\zeta\) given by \(dX^\flat=\zeta\,d\mu\).

**If \(\zeta\,dP(JX)\ge0\) everywhere, then there are no conjugate times, including on every finite cover with the lifted metric and flow.** No stream, symmetry or constant-speed hypothesis is needed. This extends the sufficient sign test in [19-rotation](19-rotation.md). It includes constant pressure and irrotational flows. There are examples with nonconstant speed along trajectories on surfaces of every genus.

## An exact particle identity

Allow first a time-dependent Euler solution. Use material differentiation \(D=\partial_t+\nabla_X\) along any particle and set
\[
 A U=\nabla_U X,\qquad B U=\nabla_U\nabla P+R(U,X)X.
\]
The particle index for endpoint-zero \(Y\) is
\(\int (|DY|^2-\langle BY,Y\rangle)\,dt\). Integrating over particle labels gives the fluid index for divergence-free Eulerian \(Y\). Indeed subtracting pressure from kinetic energy changes the constrained action by a constant, and each particle is then stationary even without the constraint. The variational equation for the particle family gives
\[
 DA+A^2=-B
\]
because spatial derivatives of the flow map form an invertible family of Jacobi fields with \(DZ=AZ\). Also \(\operatorname{tr} A=0\), \(A-A^*=\zeta J\), and \(D\zeta=0\) by vorticity transport.

Take **any** nonzero transported vector \(Z\) with \(DZ=AZ\) along the particle and put
\[
 T=Z/|Z|,\quad N=JT,\quad \kappa=\langle AT,N\rangle,\qquad
 S=A+\zeta\, T\otimes N^\flat .
\]
Then \(S\) is symmetric, \(DT=\kappa N,\ DN=-\kappa T\). The identity is
\[
 \int (|DY|^2-\langle BY,Y\rangle)\,dt
 =\int\left(|DY-SY|^2-2\zeta\kappa|\langle Y,N\rangle|^2\right)dt.\tag{1}
\]
In fact \(A-S=-\zeta T\otimes N^\flat\), so \(D(A-S)=\zeta\kappa(T\otimes T^\flat-N\otimes N^\flat)\). In this frame both \(A,S\) have trace zero and \(A^2-S^2=-\zeta\kappa\,\mathrm{Id}\). The result follows by integrating the cross term of the square.

In particular if each particle admits a transported direction with \(\zeta\kappa\le0\) throughout the time interval, no Jacobi field of the fluid vanishes at both ends except zero. Indeed (1) is positive for each nonzero endpoint-zero field by uniqueness for the first-order equation \(DY=SY\). This is a particlewise argument, so choices of directions need not depend smoothly on the particle. For a steady flow on every nonstationary trajectory use \(Z=X\), giving
\[
 \kappa=-dP(JX)/|X|^2 .
\]
At almost every zero of the velocity, \(\nabla X=0\) by differentiability at density points. These particles are stationary and their pressure Hessian is zero by the Euler equation. Integration now proves the stated theorem. The argument concerns the complete variation space of the area-preserving diffeomorphism group, including harmonic fields.

## What a scalar test characterizes

For a complete nonstationary trajectory of a steady flow set \(v=|X|\). The particle form is nonnegative on **all** compact time intervals exactly when
\[
 \int v^{-2}\bigl(|V'|^2-2\zeta\kappa |V|^2\bigr)\,dt\ \ge0 \tag{2}
\]
for every smooth compactly supported scalar \(V\). To see this write \(Y=v U T+v^{-1}V N\). Since \(v'/v=\langle AT,T\rangle\), (1) is (2) plus
\[
 \int v^2 |U'-2\kappa V/v^2|^2dt .
\]
For any fixed \(V\), integrate \(U'=2\kappa V/v^2\) starting at zero, then cut off the final constant over a long interval at arbitrarily small squared cost because \(v\) is bounded above. Thus (2) is necessary as well as sufficient for unrestricted particle variations. For a periodic trajectory it is enough to test (2) on one period with periodic boundary conditions. Periodic negative tests can be repeated and tapered, and a compact test folds to a periodic one by taking the square root of the sum of the squares of its translates by periods, as in [19-rotation](19-rotation.md), followed by smooth approximation. This scalar equivalence alone does not produce divergence-free negative tests.

## Examples with nonconstant speed

On any closed oriented surface insert an annulus with metric \(dr^2+\cosh^2 r\,d\theta^2\) around a separating simple circle, \(-2<r<2\). Such a metric is prescribed on a slightly larger annulus and smoothly interpolated with any background metric outside. Set
\[
 X=\Omega\partial_\theta,\qquad
 \Omega=\exp[-2r^2/(1-r^2)]\quad (|r|<1),\qquad \Omega=0\quad (|r|\ge1).
\]
The pressure derivative is \(\cosh r\,\sinh r\,\Omega^2\), and the vorticity is \((\cosh r\,\Omega'+2\sinh r\,\Omega)\). Since \(-\Omega'/\Omega=4r/(1-r^2)^2>2\tanh r\) on \(0<r<1\), the sign condition is strict on \(0<|r|<1\) and holds everywhere by symmetry and extension.

Put \(s=\sinh r\) and use \(ds\wedge d\theta\) as area form. Preserve \(X\) and change the metric in a compact subinterval of \(0<r<1\) to
\[
 \frac{1+B_0^2}{C}\,ds^2+2 B_0\,ds\,d\theta+C\,d\theta^2,\qquad
 C=1+s^2+\epsilon h(s)\cos\theta,\qquad
 B_0=\epsilon\frac{(\Omega h)_s}{\Omega}\sin\theta
\]
for a nonzero smooth compact bump \(h\) there, extending the perturbation by zero. Area and vorticity are unchanged: \((\Omega C)_s-(\Omega B_0)_\theta=(\Omega(1+s^2))_s\). The Bernoulli function \(P+|X|^2/2\) can be left unchanged because its differential is \(-\iota_X dX^\flat\), also unchanged. Thus the same velocity solves steady Euler with new pressure, and the strict sign persists on the compact perturbation support for sufficiently small nonzero \(\epsilon\). Now \(X(|X|^2)\) is nonzero somewhere. In particular the oscillatory necessity argument in [19-curvature](19-curvature.md) gives positive sectional curvature directions, even though the stronger particle index is positive for all nonzero endpoint-zero variations on every moving trajectory.

## Rigidity and limitation on nonnegative curvature

If the steady particle form is nonnegative on almost every trajectory at all durations, necessarily
\[
 \int_M K|X|^2\,d\mu\le0,
\]
with equality only if \(B=0\) identically. Indeed along each trajectory take an orthonormal parallel frame \(e_i\) and tests \(Y_i=h(t/L)(I+\epsilon B)e_i\) for a fixed compactly supported smooth nonzero real \(h\). Sum their indices and integrate over initial labels. After division by \(L\int h^2\), terms involving differentiated cutoffs tend to zero by boundedness, and area preservation gives the remaining inequality
\[
 0\le\int_M \big(\epsilon^2|\nabla_X B|^2
 -\operatorname{tr}B-2\epsilon\operatorname{tr} B^2-
 \epsilon^2\operatorname{tr}B^3\big)d\mu .
\]
Use \(\operatorname{tr}B=\Delta P+K|X|^2\), first taking \(\epsilon=0\), then small positive \(\epsilon\) in the equality case. Conversely \(B=0\) makes the particle form nonnegative directly.

Consequently on a surface with \(K\ge0\) the sufficient sign test holds exactly for constant-pressure fields. Necessity follows since equality gives \(K|X|^2=0\), whence \(B=\nabla^2P=0\), forcing constant pressure. In particular on a flat torus the particle method cannot cover even the compact circular vortices of [19-curvature](19-curvature.md) unless trivial. On that torus the constant-pressure steady fields are parallel shears: each moving trajectory is a full straight line and two nonparallel lifted lines would intersect. All velocities are thus parallel to a fixed direction, and divergence freedom makes the coefficient invariant in that direction.

For the sign hypothesis alone rigidity also follows immediately by tracing (1)'s matrix identity:
\[
 \Delta P+K|X|^2=2\zeta\kappa-\operatorname{tr}S^2
 =-2\zeta\,dP(JX)/|X|^2-2|\nabla_{X/|X|}X|^2
\]
on the moving set. Thus \(\Delta P\le0\) there for \(K\ge0\), and the same holds everywhere by continuity and constancy on stagnant interiors.

## A topological identity on the base

On any connected closed oriented surface \(M\), set \(H=P+|X|^2/2\), \(a=\min H,\ b=\max H\). With \(T=X/|X|\) where defined, one has the exact formula
\[
 \boxed{\displaystyle
 \int_{X\ne0}|\nabla_T X|^2\,d\mu+
 \int_M K(b-P)\,d\mu
 =2\pi\int_a^b \chi(\{H\le h\})\,dh .} \tag{3}
\]
On the right only regular values are used. No Morse hypothesis appears. This is independent of the pressure–vorticity sign condition.

Indeed \(J\nabla H=\zeta X\). By the trace calculation above the first integral equals \(\int\zeta\kappa-\tfrac12\int K|X|^2\), with \(\zeta\kappa\) defined to be zero at stagnant points. On a regular level take the boundary orientation of the sublevel, with unit tangent \(U=J\nabla H/|\nabla H|\). Its signed geodesic curvature satisfies
\[
 |\nabla H|\langle\nabla_U U,JU\rangle=\zeta\kappa .
\]
The right side is bounded and vanishes where \(\nabla H=0\). Thus coarea, including absolute integrability, and Gauss–Bonnet give
\[
 \int\zeta\kappa\,d\mu
 =\int_a^b\left(2\pi\chi(\{H\le h\})-
 \int_{H\le h} K\,d\mu\right)dh.
\]
Fubini and \(b-H+|X|^2/2=b-P\) give (3).

In particular on **any flat torus**, every smooth steady field is either a parallel shear or has a regular Bernoulli sublevel with a disk component. Indeed vanishing of the first integral implies \(\nabla_X X=0\), giving parallel shear as above. Otherwise some regular proper sublevel has strictly positive Euler characteristic, and some component with boundary must be a disk. Its boundary is a contractible periodic trajectory. Conversely parallel shears have no contractible periodic trajectories. Thus absence of such trajectories implies absence of conjugate times. This uses neither a global stream function nor rationality of the flux. Compare [Gui, Xie and Xu, Theorem 1.1(B), pp. 5–6 and §1.2.2](https://arxiv.org/pdf/2601.08647#page=5), which proves the contractible-streamline dichotomy for a periodic strip via total curvature decomposition. Formula (3) uses the Bernoulli function on the closed surface.

More generally if \(K\ge0\) and the flow has nonconstant pressure, the same disk conclusion holds since \(P\le b\). For \(K>0\) every nonzero steady flow satisfies the disk conclusion, because \(b-P\ge |X|^2/2\). In either disk one can take an actual local stream primitive on the entire disk and find a stagnant point in the interior by an extremum, since the stream is constant on the boundary and has nonzero differential there.
