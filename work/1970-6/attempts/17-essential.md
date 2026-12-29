# [1970-6](../../../catalog/1970/1970-6.json) · Essential streamlines and generic Laplace eigenfunctions

29 December 2026. **Candidate proof.** This extends the primitive and slow-time argument of [16](16-low-frequency.md) and [18](18-fundamental.md) beyond the two-wave class. The new ingredients are a primitive from a regular annulus, a density argument allowing degenerate critical points, and a two-dimensional spectral support argument. There is no priority claim.

**Criterion.** On any oriented flat two-torus let \(H\) be a smooth real steady Euler stream with finitely many critical points. Suppose
\[
 \nabla H\cdot\nabla\Delta H\le0
\]
and some connected level component is a regular noncontractible circle. Then the Euler geodesic admits a compactly time-supported smooth negative index test, hence conjugate points. The same negative test can be translated in time. For the resulting bounded-gap conclusion use the separate Wronskian argument in [the team's paper](../paper.tex).

In particular this applies to **every non-shear Laplace eigenfunction with an essential regular level circle**. For a prescribed finite set of equal-length nonzero wave vectors spanning the plane, taking arbitrary real sine and cosine coefficients, the criterion applies on an open dense set of full Lebesgue measure in coefficient space. This covers generic multiwave compositions. The argument does not decide all exceptional compositions, including first modes of equal absolute amplitudes where the regular circles are contractible.

## 1. A primitive for a translation derivative

Put \(L=\{H,\cdot\}\), \(M=\{\Delta H,\cdot\}\), using the area bracket in positive flat coordinates. Steadiness gives \(L\Delta H=0\). At regular points \(M=qL\) for a scalar \(q\le0\); no uniform control of this scalar near a critical point is assumed. Both operators are skew on smooth functions.

Take a thin annulus of nearby level circles around the given circle, using the flow of \(\nabla H/|\nabla H|^2\). On it choose the one-form \(\xi=\chi(H)dH\), where \(\chi\) is a smooth bump in the interior of the value interval with integral one. Extend by zero. This closed form has nonzero periods. Indeed an essential embedded circle on a torus is nonseparating, so one may join the ends of a crossing arc by a path outside the open annulus. Equivalently one may pair \(\xi\) by exterior product with a parallel one-form having nonzero integral along the essential circle, and integrate over the annulus.

Let \(\alpha\) be the constant one-form with the same periods on both generators of the torus. Choose a smooth periodic \(f_*\) with \(df_*=\alpha-\xi\), possible by path integration. In oriented orthonormal coordinates set \(v=(\alpha_y,-\alpha_x)\). Then
\[
 u=Lf_*=\partial_v H,\qquad Mf_*=\partial_v\Delta H=\Delta u.
\]
Here \(\xi\) contributes zero to both operators. The function \(u\) is not identically zero, since otherwise translation in the nonzero direction \(v\) would preserve the critical set, which is finite and nonempty. The mean of \(u\) is zero. In particular \(J=\int|\nabla u|^2>0\).

## 2. Density with isolated critical points

On a compact surface with finitely many critical points of a smooth Hamiltonian, the space
\[
 L C^\infty + \{b\in C^\infty:Lb=0\}
\]
is dense in \(H^1\). We include the details for the flat torus. A distribution \(D\in H^{-1}\) annihilating both terms vanishes in an annulus of regular circles. Indeed a compactly supported smooth function there splits into its smooth time average and a derivative along the flow. One obtains a compactly supported primitive of the remainder by integrating in time from a smooth section, since the integral over each period is zero. Consequently \(D\) is supported on the finite set of critical levels, and vanishes also near any regular circle on such a level.

On the regular locus of a critical level take a flow box with transverse coordinate \(s=H-H_0\) and time \(t\), meeting no other critical level. A smooth test vanishing at \(s=0\) may be multiplied by a cutoff in \(|s|<2\epsilon\), one on \(|s|\le\epsilon\), with unchanged pairing. Its new \(H^1\) norm is \(O(\sqrt\epsilon)\) by the factor \(s\). Thus the distribution depends only on the trace. Since it annihilates time derivatives, it is a constant multiple of time measure on that arc. The constant agrees on overlaps along a connected regular component.

Every such component which is not a circle has a critical point in its closure. Otherwise its closure consists of regular points. Near each of those the level is one connected graph, so the component is closed, compact and a circle. Choose points \(x_j\) in a noncompact component converging to a critical point \(x_*\), with distances to \(x_*\) decreasing by factors of at least four. Around each take a ball of radius
\[
 r_j=\delta |\nabla H(x_j)|.
\]
For fixed sufficiently small \(\delta>0\), these balls are disjoint since \(|\nabla H(x_j)|\le C\operatorname{dist}(x_j,x_*)\). Throughout each ball the gradient differs from its central value by at most one tenth of that value by the uniform Hessian bound. For large \(j\) the balls avoid other critical levels. In the concentric ball of half radius the part of the level lies in the chosen component. To see this, choose coordinates in the direction of the central gradient and its perpendicular. In the square of half side \(r_j/2\) the gradient-direction derivative is positive and dominates the transverse derivative by a factor of at least nine. The two opposite normal faces have opposite signs for \(H-H_0\), so the level in that square is a single graph.

Nonnegative smooth bumps supported in the half-radius balls and one on their quarter-radius balls have uniformly bounded \(H^1\) norm by rescaling in dimension two. Their orbit time integrals are bounded below by a fixed positive number since the speed is at most \(1.1|\nabla H(x_j)|\) and the level crosses the inner balls. A nonzero constant on this component would give pairings growing at least linearly in the number of disjoint bumps while their summed norm grows at most as its square root. Thus all the constants vanish. Finally a finite set of points supports no nonzero \(H^{-1}\) distribution in two dimensions. Smooth tests may be cut off between radii \(\epsilon^2\) and \(\epsilon\) by a fixed smooth profile of normalized log radius, with squared gradient cost \(O(1/|\log\epsilon|)\). This proves density. The variable radii avoid any assumption on tangent directions or critical orders.

## 3. The time-dependent test

Choose \(f=f_*+b\) with \(Lb=0\), and smooth \(z\) such that \(w=f-Lz\) has arbitrarily small \(H^1\) norm. Then \(Lf=u\), \(Mf=\Delta u\) since \(Mb=0\) on the regular set and hence everywhere. By [Le Brigant and Preston, §2.3 Proposition 1, equation (6), p. 6](https://arxiv.org/pdf/2304.05674v3#page=6), for a real time-dependent test stream \(g\) the index is
\[
 I=\int\left(\|\nabla h\|_2^2+\langle Mg,h\rangle\right)dt,\qquad h=g_t+Lg,
\]
using cyclic integration of the bracket. For a real compactly supported temporal function \(a\), set
\[
 g=af-a'z,\qquad h=a u+a'w-a''z.
\]
The coefficient of \(a^2\) vanishes by \(Mf=\Delta u\), and all terms of odd total derivative order integrate to zero. The coefficient of \(aa''\) is \(-2\langle\nabla u,\nabla z\rangle-\langle Mf,z\rangle=\langle Mf,z\rangle\). After time integration by parts the result is
\[
 I=\left(\|\nabla w\|_2^2+\langle Mz,Lz\rangle\right)\int(a')^2\,dt
     +\|\nabla z\|_2^2\int(a'')^2\,dt .
\]
To see strict negativity of the first coefficient for a suitable choice, let \(Q(y)=-\langle My,Ly\rangle\). This nonnegative form has symmetric polarization \(-\langle My,Lx\rangle\) by pointwise collinearity. It involves only smooth products, even if \(q\) is unbounded. Therefore
\[
 Q(z)Q(u)\ge |\langle Mu,Lz\rangle|^2
   =|J-\langle Mu,w\rangle|^2
\]
because \(\langle Mu,f\rangle=-\langle u,\Delta u\rangle=J\). Making \(w\) tend to zero first shows \(Q(u)>0\), then gives a fixed positive lower bound on \(Q(z)\). Freeze a pair with \(\|\nabla w\|_2^2<Q(z)\) and dilate any nonzero compactly supported temporal bump. The two terms then scale as inverse duration and inverse duration cubed respectively. The index is negative at sufficiently large duration.

## 4. Finite critical points for a non-shear eigenfunction

Take angular coordinates on the torus so a Laplace eigenfunction is a finite sum of Fourier terms with exponents on one origin-centered ellipse. A real non-shear eigenfunction has centrally symmetric support spanning the plane. View its coordinate derivatives as Laurent polynomials in the two unit characters. Their common zeros in the complex algebraic torus are finite unless both derivatives share a nonunit factor. Indeed, after clearing monomials, relatively prime polynomials remain relatively prime as polynomials in the second variable over the rational function field of the first. A Bézout identity after clearing denominators gives a nonzero polynomial in the first variable in their ideal. Each of its finitely many nonzero roots leaves only finitely many common roots in the second variable, since two identically zero specializations would give a common linear factor.

Suppose a common Laurent factor has at least two terms. Choose a nonzero real linear functional on exponents maximizing on at least two terms of this factor, by exposing an edge or taking a normal to a segment. The maximum on the spectral support is strictly positive, attained at one or two exponents because a line meets the ellipse in at most two points. If two, the exponents are linearly independent since they lie on the same strictly positive supporting line. Take a constant directional derivative killing just one of these maximizers if there are two, preserving the sole maximizer otherwise. The exposed part of this derivative is now a monomial. But exposed parts multiply in Laurent products, and a nonmonomial cannot divide a monomial. This contradiction proves the claim. In the clearing step above one removes any individual monomial factors, which are units on the algebraic torus.

## 5. Full-measure statement

Use one representative per opposite pair of wave vectors in the prescribed support. Pass to the flat quotient by **all common periods of these characters**, a finite quotient since two vectors are independent. On that quotient the real sine and cosine coordinates separate points. For the family \(H_c\) with coefficient vector \(c\in\mathbb R^d\), the map \((c,x)\mapsto dH_c(x)\) in a parallel frame is a submersion, since variations of each sine-cosine pair produce all multiples of its wave vector. Thus its zero set is a smooth manifold of dimension \(d\). Sard's theorem applied to the projection onto coefficient space excludes a null set, leaving only nondegenerate critical points. Indeed the derivative of this projection is onto precisely when the spatial Hessian is invertible, by the parameter surjectivity.

Near such a coefficient the finitely many critical points continue smoothly, with no new ones by compactness. The derivative of any pairwise critical-value difference in direction \(\delta c\) is the difference of the two evaluations of \(H_{\delta c}\). This is a nonzero functional by separation of points. The equalities therefore lie in smooth hypersurfaces locally. A countable subcover gives a null exceptional set. The surviving simple Morse condition is open, hence open dense and full measure on this quotient model.

A simple Morse function on a torus has a regular nonseparating level circle. In detail the graph obtained by collapsing connected level components has first Betti number one, with circle fibers inside each edge by [Izosimov, Khesin and Mousavi, Proposition 3.3(iv),(vi), p. 2395](https://numdam.org/item/10.5802/aif.3066.pdf#page=12). Take an interior point on a graph cycle away from all critical heights. Its preimage cannot separate the surface. Otherwise the two open complementary sides, saturated because every other fiber is connected, would disconnect the graph with that one point removed. Hence the circle is essential. Every component of its lift under the finite torus covering is essential as it maps with nonzero degree to that circle, which has infinite order in the fundamental group. The lift has finitely many critical points and satisfies the criterion since \(\Delta H_c=-\lambda H_c\), \(\lambda>0\).

**Verification scope.** This is a hand proof. The geometric implication from a negative smooth index test uses the team's separate argument for the Euler exponential. The full-measure claim concerns freely varying sine and cosine coefficients on one fixed shell. No claim is made about constrained phase families.

## 6. A sign-changing alternative

Retain the geometric hypotheses of the criterion. If the scalar \(q\) defined by \(M=qL\) is bounded on the regular set, the pointwise sign can instead be replaced by a single integrated inequality. Let \(P\) be time averaging separately on every regular orbit, defined almost everywhere, and require
\[
 \int q\, |(1-P)f_*|^2<0.
\]
Indeed the finite critical levels have area zero by regular flow boxes and finiteness of the critical set. Each remaining level component is a circle. Coarea and time averaging show that \(P\) is the orthogonal projection in area \(L^2\) onto orbit-invariant functions. It annihilates \(Lz\) and fixes \(b\). Thus the density construction gives
\[
 Lz=(1-P)(f_*-w)\longrightarrow(1-P)f_*
 \quad\text{in } L^2.
\]
Boundedness of \(q\) gives convergence of \(\langle Mz,Lz\rangle\) to the stated negative quantity. On each regular orbit \(f_*\) has derivative \(\alpha(X_H)\) in time, so the centered expression measures the variance of a parallel transverse coordinate along a lifted period. It is independent of the chosen annulus cutoff for the same constant cohomology representative because two primitives with the same flow derivative differ by an invariant. No automatic sign for arbitrary steady vorticity is asserted.
