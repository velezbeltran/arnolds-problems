# [1970-6](../../../catalog/1970/1970-6.json) · Localizing the curvature form

29 December 2026. **Candidate ancillary result.** This calculation treats
the kinetic curvature operator, which is stronger than a test for conjugate
points. It complements the flat surface proof in [19-curvature](19-curvature.md).
The sign criterion on a flat base in dimensions at least three is already
stated by [Khesin, Lenells, Misiołek and Preston, Theorem 5.1(2), p. 16](https://arxiv.org/pdf/1109.1816#page=16).
The argument here gives a sharp upper curvature value on curved bases too.
Compare the questions in [Preston, §7, p. 21](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Nonpositive_Curvature.pdf#page=21).
No priority assertion is intended.

## Statement

On a closed connected Riemannian manifold \(M\), let \(X\) be a nonzero
smooth divergence-free field, \(\Pi\) the orthogonal projection onto such
fields in the \(L^2\) Hodge decomposition (using the closed subspace of
weakly divergence-free fields), and
\[
 (1-\Pi)\nabla_X X=-\nabla P,\qquad
 B_p(y,y)=\nabla^2 P(y,y)+\langle R(y,X)X,y\rangle .
\]
Use the sign convention of positive curvature on the unit sphere.
If \(\dim M\ge3\), the supremum of the sectional curvatures of all
two-planes through \(X\) in the group of volume-preserving diffeomorphisms
is exactly
\[
 \frac{\max_{p\in M}\lambda_{\max}(B_p)}{\|X\|_{L^2}^2}. \tag{1}
\]
The same supremum holds upon imposing any finitely many additional
\(L^2\)-orthogonality conditions on the other vector. If \(X\) is steady,
all these curvatures are nonpositive exactly when
\[
 \nabla P=0\quad\text{and}\quad
 \langle R(y,X)X,y\rangle\le0\quad\text{for all }p\in M,\ y\in T_pM.
\]
Such a steady flow has no conjugate points. In dimension two,
nonpositivity for a steady field always implies \(X(|X|^2)=0\).
This necessary condition does not require isolated critical points,
a global stream or flatness.

## Oscillatory test

For any smooth divergence-free \(Y\), the ambient kinetic Gauss formula
[(5.2), pp. 15–16](https://arxiv.org/pdf/1109.1816#page=15) gives
\[
 C_X(Y)=\langle\!\langle\widetilde R(Y,X)X,Y\rangle\!\rangle
 =\int_M B(Y,Y)\,d\mu-\|(1-\Pi)\nabla_Y X\|_2^2. \tag{2}
\]
Indeed the normal quadratic form on \(X\) is \(-\nabla P\). Its pairing
with \(\nabla_Y Y\) yields the Hessian by integration by parts.
The two mixed normal forms agree since the Lie bracket is divergence
free. The expression is continuous in \(Y\) for the \(L^2\) norm at fixed
smooth \(X\). Replacing \(Y\) by its component perpendicular to \(X\)
does not alter the numerator. This proves the upper bound in (1).

Fix \(p\), a unit vector \(y\in T_pM\) and a unit covector \(\xi\)
annihilating \(y\). Take a coordinate function \(\varphi\) with
\(d\varphi(p)=\xi\) and two smooth amplitudes \(a,b\) tangent to its
levels, with
\[
 a(p)=y,\qquad b(p)=\nabla_y X-\xi(\nabla_y X)\xi^\sharp .
\]
For any real cutoff \(\chi\) compactly supported in this chart construct
a smooth divergence-free packet with leading term
\(\chi a\cos(n\varphi)\). In coordinates with positive volume density
\(m\) set
\[
 U^i_n(a)=m^{-1}\partial_j
 \left[\frac{m\chi\sin(n\varphi)}{n}
       (a^i V^j-V^i a^j)\right],
 \qquad V=\nabla\varphi/|d\varphi|^2.
\]
Extend by zero. Antisymmetry gives zero divergence and the error in the
leading term is uniformly \(O_\chi(1/n)\). The same construction applies
to \(b\). Thus for \(Y=U_n(a)\) the normal norm in (2) is bounded above
by \(\|\nabla_Y X-U_n(b)\|_2\). The packets tend weakly to zero by
ordinary integration in the coordinate \(\varphi\); their products with
the same phase average with the factor \(1/2\). First take
\(n\to\infty\), then shrink the cutoff supports to \(p\). The resulting
lower bound for the supremum of \(C_X(Y)/\|Y\|^2\) is
\[
 B_p(y,y)-|\xi(\nabla_y X)|^2. \tag{3}
\]
Indeed one may first normalize at fixed cutoff and then impose
orthogonality to \(X\) and any finite family of smooth divergence-free
fields by subtracting projections of norm \(o_\chi(1)\). Even for
arbitrary \(L^2\) constraints use a fixed finite collection of smooth
divergence-free fields mapping onto the range of the constraint map on
smooth divergence-free fields and subtract their linear combination
via a fixed right inverse.

For dimension at least three choose \(\xi\) annihilating both \(y\)
and \(\nabla_y X\). Taking a maximizer of \(B\) proves (1). For a
steady field \(\nabla_X X=-\nabla P\). Nonpositivity implies
\[
 X^2 P=\nabla^2P(X,X)-|\nabla P|^2\le-|\nabla P|^2 .
\]
The pressure on each complete trajectory is bounded and concave, hence
constant, and this inequality gives \(\nabla P=0\). The base curvature
condition follows from (1). Sufficiency follows directly from (2).
Along the steady geodesic the Jacobi index then bounds the integral of
the squared covariant derivative below by right invariance. Zero index
for a Jacobi field vanishing at two times forces it to vanish identically.

## The surface specialization

On any dimension at least two take \(v=|X|>0\) on a regular patch,
\(y=X/v\), and any unit \(\xi\) annihilating \(X\). The lower bound
(3) multiplied by \(v^2\) is at least
\[
 \nabla^2P(X,X)-|\nabla P|^2+(XP)^2/v^2
 = X^2P+(XP)^2/v^2=-v X^2 v ,
\]
where the last identity uses \(XP=-v Xv\). Thus all-curvature
nonpositivity implies \(X^2 v\ge0\) on the regular set. A nonstationary
trajectory cannot hit a critical point in finite time by uniqueness.
Bounded convex speed on each complete trajectory must be constant.

An alternative proof of this last implication on a surface uses a local
stream \(H\) for \(X\). For every real smooth compactly supported \(\chi\)
in the patch, use streams \(\chi\sin(nH)/n\) and
\((-X\chi+\chi XP/v^2)\sin(nH)/n\) for \(Y,Z\). Then
\[
 Z+\nabla_X Y=\chi\cos(nH)((XP/v^2)X-\nabla P)+O_\chi(1/n).
\]
The curvature of the base contributes \(o(1)\) since \(Y\) is parallel
to \(X\) in leading order. Consequently twice the limiting instantaneous
form from [19-curvature](19-curvature.md) equals
\(\int\chi^2 v X^2 v\,d\mu\). This also proves the speed condition.
The converse on a flat torus requires the separate annular and disk
inequalities of that note.

**Review target.** Check the use of an upper estimate for the normal
norm when obtaining a lower bound on curvature, the availability of a
second orthogonality at dimension three and the compactness assumption
in the pressure argument. Positivity in some planes alone gives no
assertion of conjugacy.
