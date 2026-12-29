# [1970-6](../../../catalog/1970/1970-6.json) · A bounded spatial operator criterion on closed surfaces

29 December 2026. Candidate theorem for every smooth steady incompressible Euler field \(X\) on a closed oriented Riemannian surface. There need be no global stream, and all harmonic directions are included. The condition below has no time horizon or temporal frequency. It gives a dichotomy with the conjugacy reference point fixed and a hierarchy of *finite* spatial matrix problems. I do not claim an algorithm that always stops on both sides, nor that checking the condition for arbitrary fields is easy.

## Criterion

On the real Hilbert space \(\mathcal H\) of square-integrable divergence-free fields use, on smooth fields,
\[
 L Y=[X,Y],\qquad
 \langle K Y,Z\rangle=\int dX^\flat(Y,Z)\,dA,\qquad
 a=\|\operatorname{sym}\nabla X\|_{L^\infty,\mathrm{op}} .
\]
Here \(K\) is the bounded skew-adjoint compression of multiplication by the vorticity times the oriented quarter turn. Write \(U(t)=(\phi_{-t})_*\) for pushforward by the inverse flow; \(U'(t)=LU(t)\) on smooth fields. It is a strongly continuous group, \(\|U(t)\|\le e^{a|t|}\) by deformation of lengths and preservation of area.

The following are equivalent:

1. There is no positive time conjugate to zero.
2. The positive times conjugate to zero do not have bounded gaps in the sense of [19-local-spin](19-local-spin.md).
3. There exists a bounded self-adjoint \(P\) on \(\mathcal H\), \(\|P\|\le2a\), such that
\[
        2\langle PY,LY\rangle\ \ge\
                         \|(P-K/2)Y\|^2                             \tag{1}
\]
for every smooth divergence-free \(Y\).
4. Such a \(P\) exists with **equality throughout** (1).

Whenever (3) holds there are largest and smallest solutions to the inequality in the quadratic-form order, both giving equality in (1). Every bounded self-adjoint solution satisfies the indicated norm bound even if it was not imposed. Conjugacy can be taken in smooth fields or any integer Sobolev order at least three. The all-fields quantifier in this result concerns the equivalence, not a universal assertion of conjugacy.

The construction uses the least cost of reaching a state. Compare [Willems, *Dissipative Dynamical Systems I*, Definition 5 and Theorem 2](https://homes.esat.kuleuven.be/~sistawww/smc/jwillems/Articles/JournalArticles/1972.1.pdf). Our cost need not be nonnegative for nonzero endpoints. I give the argument here, including the equality assertion in the presence of an unbounded transport generator.

## Index and square

With \(w=Y_t+LY\) consider the density
\[
                 j(Y,w)=\|w\|^2+\langle KY,w\rangle.
\]
For a smooth field \(Y\) vanishing at the two ends, the intrinsic index on the group applied to \(Y\circ\phi_t\) is exactly \(\int j\,dt\). In fact along particles set \(D=\partial_t+\nabla_X\) and \(A=\nabla X\), so \(w=DY-AY\). The integrand expands to the spatial integral of
\[
      |DY|^2-\langle(A+A^*)Y,DY\rangle+\langle A^2Y,Y\rangle .
\]
The cross term after integration in time supplies \(\langle(DA)Y,Y\rangle\). The particle identity \(DA+A^2=-\nabla^2 p-R(\,\cdot\,,X)X\) for pressure \(p\) therefore gives the mechanical index, as in [19-particle](19-particle.md). This also follows by taking the unconstrained action with pressure subtracted, whose pressure integral is constant on all area-preserving paths. For nonzero endpoints below use the cost \(\int j\) by definition without discarding boundary terms in that cost.

By the [fixed-start argument](../proofs/19-transport-index-audit.md), failure of bounded gaps implies nonnegative cost for every smooth compactly time-supported \(Y\). Indeed a negative test translates by steadiness and right invariance to every sufficiently long interval. The Sobolev Fredholm and nested-kernel arguments there apply on a closed oriented surface. In particular the cost is nonnegative on every continuous piecewise time-smooth path of smooth spatial fields from zero to zero on any finite interval. Extend by zero and smooth in time to see this, since the cost involves only one time derivative and first spatial derivatives.

For any bounded self-adjoint \(P\) one has the identity
\[
 j(Y,w)-\partial_t\langle PY,Y\rangle
   =\|w-(P-K/2)Y\|^2+
                  2\langle PY,LY\rangle-\|(P-K/2)Y\|^2 .          \tag{2}
\]
Thus (1) excludes nontrivial Jacobi fields vanishing at two ends: such a field has zero index, so \(w=(P-K/2)Y\). Applying \(U(t)\) gives a linear evolution with locally bounded coefficients and zero initial data. Uniqueness follows by Gronwall. Smooth fields suffice by the common-kernel argument. The same argument applies by density to any of the indicated Sobolev Jacobi fields. This proves (3) implies (1) in the list, and the other direct implications are immediate.

## Endpoint construction

Suppose all zero-to-zero costs are nonnegative. For a smooth state \(y\), take \(C(y)\) to be the infimum of costs of paths from zero to \(y\), over all finite durations and the piecewise smooth class above. It is finite. To see this, use on either side of time zero paths \(Y(t)=b(t)U(-t)y\), with \(b(0)=1\), zero at the other end. The skew term vanishes, and the infimum among such paths on a given interval is
\[
                    \left(\int\frac{dt}{\|U(-t)y\|^2}\right)^{-1}
\]
for \(y\ne0\), by Cauchy with equality. A return path bounds \(C\) below by minus its cost, by concatenation. Thus
\[
 -\left(\int_{-\infty}^0\frac{dt}{\|U(t)y\|^2}\right)^{-1}
       \le C(y)\le
       \left(\int_0^\infty\frac{dt}{\|U(t)y\|^2}\right)^{-1}.       \tag{3}
\]
A divergent integral gives a zero bound. In particular \(|C(y)|\le2a\|y\|^2\). At \(y=0\) the cost infimum is zero.

The infimum is homogeneous of degree two. Apply the parallelogram law to two almost minimizing paths, with initial zero intervals added to equalize their durations. This yields \(C(y+z)+C(y-z)\le2C(y)+2C(z)\), and using \(y+z,y-z\) instead gives the reverse. Hence polarization and the displayed bound give \(C(y)=\langle Py,y\rangle\) for a bounded self-adjoint operator of norm at most \(2a\) on the completion. For example the algebraic polarization is additive by the parallelogram identity and is locally bounded, so is real linear in each slot.

Concatenation implies \(C(Y(t))-C(Y(s))\le\int_s^t j\,dr\). Differentiate on a smooth path with arbitrary smooth initial data \(Y,w\). By (2) and density in the \(w\) slot we obtain (1). This proves the required converse already for the inequality. Conversely any bounded self-adjoint solution is dominated by \(P\) by (2) applied to paths from zero. The negative of the infimum of costs to return to zero gives the smallest solution, equivalently use time reversal with \((L,K)\) replaced by \((-L,-K)\) and negate the resulting largest solution. This proves (3)'s bounds for all solutions, in particular the norm bound.

## Why the extremal operators give equality

Fix smooth \(y\) and terminal time zero. The nonnegative defect
\[
                  d(y)=2\langle Py,Ly\rangle-\|(P-K/2)y\|^2
\]
need not be assumed continuous on the completed space. Take paths reaching \(y\) with costs tending to \(C(y)\), padded at the start to include \([-1,0]\). By (2) both integrals of the squared residual and of \(d(Y)\) tend to zero on that interval. In transported coordinates \(z(t)=U(t)Y(t)\) the residual estimate says
\[
           z'=U(t)(P-K/2)U(-t)z+o_{L^2_t\mathcal H}(1),\qquad z(0)=y .
\]
Hence \(z\) converges uniformly there to the solution of the displayed bounded linear equation without error. Write \(Y_*(t)\) for its transform back, and \(w_*=(P-K/2)Y_*\). The original \(Y\) converge uniformly and \(w\to w_*\) in \(L^2_t\mathcal H\). Therefore the integrated cost on **every** terminal segment \([s,0]\) tends to
\[
           \int_s^0 j(Y_*,w_*)\,dt=C(y)-C(Y_*(s)).
\]
Here we used the integral identity (2) before passing to the limit, so no continuity of \(d\) in the weak spatial norm is needed. Since \(y\) is smooth, \(Y_*(t)=U(-t)z_*(t)\) has a strong derivative at zero equal to \(-Ly+(P-K/2)y\). This follows by subtracting \(U(-t)y\) first. Differentiating the terminal identity at zero gives \(d(y)=0\), as required. Time reversal gives the other extremum.

## A finite spatial alternative

Choose increasing finite-dimensional spaces \(V_n\) of smooth divergence-free fields whose union is dense for the spatial \(H^1\) norm on smooth divergence-free fields. Such a sequence exists by separability. Form
\[
             W_n=V_n+L V_n+K V_n .
\]
These spaces consist of smooth fields by the smooth pressure projection on the closed surface. At stage \(n\) the variables are just a symmetric matrix \(P_n\) on \(W_n\), with \(-2a\le P_n\le2a\) in quadratic form order. Require the quadratic form
\[
     \|z\|^2+\langle Ky,z\rangle-2\langle P_n y,z-Ly\rangle
                    \quad (y\in V_n,\ z\in W_n)                      \tag{4}
\]
to be positive semidefinite. This is a finite linear matrix inequality. Either one stage is infeasible and there are bounded gaps, **or** every stage is feasible and no conjugate times occur. Indeed a full solution compresses to solutions by (2). Conversely extend finite solutions by zero and take a weak-operator convergent subsequence by the common bound and separability. Pass (4) to the limit on the nested union, approximating arbitrary smooth \(y\) in \(H^1\) to pass \(Ly\) in \(L^2\), and arbitrary \(z\in\mathcal H\) in \(L^2\). Minimization in \(z\) proves (1). This uses exact matrix inequalities; a floating-point failure of a feasibility solver is not a certificate.

## Consequences of transport growth

For any solution write \(T=P-K/2\). For smooth \(y\),
\[
             \partial_t\langle P U(t)y,U(t)y\rangle
                              \ge\|T U(t)y\|^2 .
\]
Integrated over any finite interval this holds for all \(y\in\mathcal H\) by density. The bounds (3) extend to such fields by first using finite integrals there. If both reciprocal integrals in (3) diverge, the same is true for every translate \(U(t)y\), giving \(T U(t)y=0\) identically. In particular the two-form \(\langle Ky,z\rangle\) vanishes on any pair of such fields by self-adjointness. The reciprocal divergence condition includes the growth bound \(\|U(t)y\|=O(\sqrt{1+|t|})\) in both directions.

For comparison, a field with zero stationary cost \(j(y,Ly)=0\) necessarily satisfies \(Ty=Ly\) by (2) with constant \(Y\). On the round sphere in the isometric stream description \(\mathcal H=\dot H^1\) modulo constants these operators are \(Lf=Xf,\ K=(-\Delta)^{-1}(J\nabla\zeta\cdot\nabla)\), where \(\zeta=\Delta H\) for \(X=J\nabla H\). For a rotation stream \(p=b\cdot x\), one has \(Kp=-Lp\) by the ambient component equation for \(X\). Thus \(Pp=Lp/2\) and the two reciprocal integrals cannot both diverge for \(p\) unless \(Lp=0\).

A quantitative necessary bound, valid for **every** pair \(y,z\in\mathcal H\), is
\[
 \boxed{\quad
  |\langle Ky,z\rangle|\,
    \int_{\mathbb R}\frac{dt}{\|U(t)y\|^2+\|U(t)z\|^2}\le\pi .
        \quad}                                                     \tag{5}
\]
Read this as automatic if the skew pairing is zero. Indeed \(U(t)\) preserves the pairing by flow invariance of vorticity and area. On a finite interval use \(Y(t)=U(-t)(b_1(t)y+b_2(t)z)\) where \(b\) traverses a unit circle starting and ending at the origin, with either orientation and an arbitrary rotation of the coefficient plane. Then \(w=U(-t)(b_1' y+b_2' z)\). The skew term integrates to \(-2\pi|\langle Ky,z\rangle|\) with suitable orientation. Average over the rotations of the coefficient plane; the kinetic integral averages to \(\tfrac12\int(\|U(-t)y\|^2+\|U(-t)z\|^2)\theta'(t)^2dt\) where \(\theta\) traverses \(2\pi\). Its minimum is \(2\pi^2\) divided by the finite reciprocal integral, by Cauchy. The calculation for nonsmooth fields follows by approximation on that finite interval in transported coordinates. Exhaustion proves (5). A strict violation on a finite interval gives that duration as an upper gap bound, in the sense that all longer intervals contain a time conjugate to zero.

In particular \(\|K\|\le2\pi a\) by using orthonormal pairs. A Killing field has \(a=0\), so either \(K=0\) and (1) holds with \(P=0\), or there are bounded gaps. More generally if **all** smooth fields obey the reciprocal divergence hypothesis the same alternative applies. For a closed surface \(K=0\) is equivalent to vanishing vorticity. Indeed testing against streams shows \(d\zeta=0\) by integration by parts and arbitrary local first derivatives. Stokes gives the constant zero on each component. Thus any irrotational steady velocity has no conjugate times, including on arbitrary closed surfaces. Conversely every nonzero-vorticity steady field with \(\|U(t)\|=O(\sqrt{1+|t|})\) has bounded gaps. The growth test does not provide a universal answer on flows with linearly stretching regular annuli or hyperbolic saddles.
