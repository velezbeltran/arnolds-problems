# [1970-6](../../../catalog/1970/1970-6.json) · Convergent lower tests across first-mode transitions

29 December 2026. **Candidate reduction to finite matrices.** Consider equal triangular triples on their basic torus in [18-phase](18-phase.md). The result below is conditional on its center lemma, the period estimates of [18-hex-period](18-hex-period.md) and [18-hex-low](18-hex-low.md), and for one implication the density result [18-resonance](18-resonance.md). This gives a lower test complementary to finite smooth negative tests. It does not locate a transition or prove monotonicity in phase.

Use area average throughout. Write \(D(g)=\int|\nabla g|^2\), restricting to mean-zero complex \(H^1\). Let \(K\) be any compact subset of
\[
 0\le\phi<\pi/2,\qquad 0<\omega<\infty,
\]
with \(0<\omega_-\le\omega\le\omega_+\). In each polygon \(c\) use orbit period \(P\in(P_0,\infty)\), increasing outward, and angle \(\theta\) increasing in flow time. The center period \(P_0\) depends on the polygon and phase. With \(T_n g=\int g e^{in\theta}d\theta/(2\pi)\), write
\[
 d\mu=m(P)dP,\qquad m(P)=\frac{P}{V|P'(E)|},\qquad
 P_n=\frac{2\pi n}{\omega},\quad V_n=\frac{P_n}{P_n-P},
\]
where \(V\) is physical area, \(E\) the stream value and \(V_0=0\). The output form and admissibility conditions are
\[
 F(g)=D(g)-\sum_c\int\sum_n V_n |T_n g|^2d\mu,\qquad
 T_n g(P_n)=0\quad(P_n>P_0).
\]

**Claim.** Strict positivity of \(F\) at every point of \(K\) on all nonzero admissible outputs is equivalent to success everywhere on \(K\) of the finite matrix test below, with one sufficiently small disk threshold \(\delta>0\) and one sufficiently large integer \(N\). More precisely, under strict positivity every sufficiently small \(\delta\) works for all sufficiently large \(N\) depending on \(\delta\). Failure for arbitrarily small \(\delta\) and arbitrarily large \(N\) gives an actual nonzero admissible output with \(F\le0\) somewhere on \(K\). At each parameter a negative value of \(F\) is detected separately by a finite input Fourier polynomial by 18-resonance and smooth Fourier approximation. The remaining distinction concerns genuine zero directions. The matrix condition still ranges over \(K\). Its coefficients use scalar bounds, quadratures and finite Gram matrices. No numerical estimates uniform over a transition interval are claimed here.

## Removing center terms

Choose \(\delta<\pi/\omega_+\). If \(0<P_n-P_0\le\delta\), mark this order in its cell and remove the coefficient \(T_n\) on the entire disk \(P<P_n\), extending the subtracted term by zero. There is at most one mark per cell. We require \(\delta\) small enough to validate (1) of 18-phase on every such disk. A uniform choice exists on \(K\) since only bounded orders can be marked, the area radii tend to zero uniformly, and the lemma is uniform in the given parameter range. A numerical application would need to check its disk inequalities or give a certified threshold.

Write \(U\) for the union of these disks and \(a=1-3\mathbf1_U/4\). The resulting \(g\) is mean zero and admissible, since the removed coefficients have zero trace at the boundary. For an original admissible \(h\) we have
\[
 F(h)\ge D_a(g)-\sum_c\int\sum_n \widetilde V_n|T_n g|^2d\mu,\qquad
 D_a(g)=\int a|\nabla g|^2,                                      \tag{1}
\]
where \(\widetilde V_n=0\) for the marked term inside its disk and \(V_n\) otherwise. The inequality is strict if any removal was nonzero. In particular it suffices to prove strict positivity of the right side for nonzero admissible \(g\). We will allow the marked coefficient of \(g\) inside its disk to be arbitrary. This relaxation costs nothing in the final compactness argument.

## A scalar bound for clipping

The finite potential \(B_N\) is formed as follows. Take \(R_N=\pi N/\omega_+\) and use zero on \(P>R_N\). For \(P\le R_N\), clip \(\widetilde V_n\) to \([-N^2,N^2]\) on \(|n|\le N^2\), and put 1 on all remaining orders. Values at isolated poles can be chosen arbitrarily. The last sum is given by Parseval minus finitely many terms. We take \(N\ge2\) sufficiently large that \(R_N>2+\max P_0+\delta\) and \(R_N/(N^2-1)<\min(1,\delta/2)\).

Here are scalar quantities giving the one-sided error
\[
 \sum_c\int\sum_n\widetilde V_n |T_n g|^2d\mu
 \le B_N(g)+e_N D(g),\qquad e_N\longrightarrow0                   \tag{2}
\]
on admissible \(g\), uniformly for fixed \(\delta\). For physical Fourier frequencies \(\xi\) put \(C_4=(\sum_{\xi\ne0}|\xi|^{-4})^{1/2}\). Young's convolution inequality on the square \(g^2\) and Hölder give \(\|g\|_4^2\le C_4 D(g)\). One may use \(C_4=4\) as an upper bound since the shell of span \(j\) in the triangular reciprocal lattice has \(6j\) points and squared length at least \(3j^2/4\), and \(\sum_{j\ge1} j^{-3}<3/2\).

In each cell put \(v(P)=\min|\nabla H|\) on the orbit, and set
\[
 A=\frac{1}{|P'(E)|^2v^2},\qquad
 B=\left(1+\frac{\omega_+^2(P+1)^2}{4\pi^2}\right)
                    \frac{81}{|P'(E)|^2v^4}.
\]
For \(0<P_n-P<1\) one has
\[
 |\partial_P T_n g|^2\le 2A\langle|\nabla g|^2\rangle+
                                  2B\langle |g|^2\rangle,         \tag{3}
\]
using angle average and a suitable smooth choice of phase origin. Indeed write the coordinate vector at fixed angle as \(Y+qX\) where \(X=J\nabla H\), \(Y=\nabla H/(P'(E)|\nabla H|^2)\). Change angle origin by a function of \(P\) to make \(q\) have time mean zero. Divergence in area \(m(P)dP\,d\theta/(2\pi)\) shows \(Xq=\langle\operatorname{div}Y\rangle-\operatorname{div}Y\). In \(\operatorname{div}Y\) discard its orbit-constant term from differentiating \(1/P'\), leaving an absolute bound \(9/(|P'| v^2)\) by the three unit waves. Integrate \(q Xg\) by parts. The square mean of \(Xq+in(2\pi/P)q\) is at most \((1+n^2)\langle|Xq|^2\rangle\) by time Poincaré. This proves (3) first on compact regular bands, hence on each interval needed below. Only the modulus and a zero of \(T_n g\) matter for this argument.


Use the nonnegative envelope
\[
 Z=\left(1+\frac{\omega_+}{2\pi}\right)
  \mathbf1_{P\ge P_0+\delta/2}\,(P+1)^2
 (N^{-2}+\mathbf1_{P\ge R_N-1})
 \frac{\sup_{\max(P_0,P-1)\le s\le P}m(s)}{m(P)} .
\]
An admissible choice in (2) is
\[
 e_N=\frac1N+2\|ZA\|_\infty+
 C_4\big(2\|ZB\|_{L^2(d\mu)}+
           \|(1+P)\mathbf1_{P>R_N}\|_{L^2(d\mu)}\big),             \tag{4}
\]
with norms over the disjoint union of cells. Indeed on the retained region \(|V_n-1|\le1/N\) for \(|n|>N^2\), and \(\|g\|_2^2\le D(g)\). Dropping negative potentials on the omitted region or raising them at a lower clip can only increase the potential. The omitted positive part is bounded by \(1+P\) except on \(0<P_n-P<1\). All adverse errors left are covered by collars \(P_n-\tau_n<P<P_n\) at unmarked regular resonances, where \(\tau_n=1\) for \(P_n\ge R_N\) and \(P_n/N^2\) otherwise. Cauchy from the zero, then changing integration order, bounds a collar by
\[
 \int_{P_n-\tau_n}^{P_n} \frac{P_n}{m(P)}
 \left(\int_{P_n-\tau_n}^{P} m(s)\,ds\right)
 |\partial_P T_n g|^2\,d\mu .
\]
The sum of these prefactors extended by zero is at most \(Z\), by the maximum number of periods in an interval of length one. Apply (3), Hölder and the bound for \(\|g\|_4\).

Near the saddle graph the period estimates give uniform exponential decay of \(m(P)\), bounded ratios on length-one intervals and \(|P'|\asymp1/|H+\cos\phi|\). The Morse charts give \(v^2\gtrsim |H+\cos\phi|\). Thus \(A\) decays exponentially there and \(B\) grows at most quadratically. On the remaining compact bands above \(P_0+\delta/2\) the scalar quantities are uniformly bounded. This proves the claimed uniform convergence. The same proof has a useful local version. On \(P>L\) the adverse positive part of \(B_N\) costs \(o_{L\to\infty}(1)D(g)\), uniformly for large \(N\), **even if only the first \(N\) regular zeros per cell** (orders \(1\le n\le N\)) are imposed. Indeed a collar of width 1 meeting \(P\le R_N\) has \(P_n\le R_N+1\) and hence \(n\le N\) for large \(N\). Use width 1 in (3)–(4) with the corresponding envelope supported on \(P\ge L\) and the factor in parentheses \(N^{-2}+\mathbf1_{P\ge R_N-1}\) replaced by 1. For clarity, restrict the lower limit in the collar estimate to \(L\) if necessary. All orders assigned potential 1 are harmless in this estimate.

## Finite matrix

Choose integer \(M=N^4\). Let \(P_M\) denote spatial Fourier projection to \(0<|\xi|\le M\), and \(u=P_M g\). On vector fields let \(P_M^{\rm v}\) include all modes \(|\xi|\le M\), including constants. The constant component of the gradient is prescribed to be zero. Let \(T\) collect all traces \(T_n(P_n)\) of orders \(1\le n\le N\) on regular resonances in all cells. Define their tail Gram matrix \(W\) for the Dirichlet norm by
\[
 W=T(I-P_M)(-\Delta)^{-1}T^* .
\]
It is positive definite. A combination supported on a finite union of disjoint regular circles cannot be a smooth function unless zero, and the separate oscillatory densities are nonzero. Constants are annihilated. To evaluate \(W\), integrate the ordinary mean-zero Green function on pairs of circles and subtract the finite Fourier sum. Its logarithmic diagonal is integrable. Equivalently use the \(H^{-1}\) trace norms by smooth regularization. The minimal total squared gradient norm of a lift with projection \(u\) and \(Tg=0\) is
\[
 J_M(u)=D(u)+(Tu)^*W^{-1}(Tu).
\]
This is attained by the adjoints of the traces in the tail Dirichlet space with coefficients \(-W^{-1}Tu\).

Put \(b=a-1/8\). On the finite vector Fourier space let \(G_M=P_M^{\rm v} b^{-1}P_M^{\rm v}\), a multiplication compression with inverse as a finite matrix. By weighted Cauchy–Schwarz, or taking the supremum over vector fields \(v=P_M^{\rm v} v\) of \(2\Re\langle\nabla g,v\rangle-\int |v|^2/b\),
\[
 D_a(g)\ \ge\ \tfrac18 D(g)+
            \langle\nabla u,G_M^{-1}\nabla u\rangle .
\]
The potential norm as an \(L^2\) operator is at most \(N^2\), so \(|B_N(g)-B_N(u)|\le2N^2 D(g)/M\). The proposed test requires \(e'_N=e_N+2N^2/M<1/8\) and
\[
 (1/8-e'_N)J_M(u)+
    \langle\nabla u,G_M^{-1}\nabla u\rangle-B_N(u)>0
                       \qquad (u\ne0).                           \tag{5}
\]
All entries depend on \(\delta,\phi,\omega\) as well as \(N\). This suffices by (1)–(4), including the case \(u=0\) by the positive reserved coefficient of \(D(g)\).


## Failure sequence

Fix \(\delta\). Suppose (5) fails for \(N\to\infty\) at points of \(K\). Take the minimizing lifts above, normalized by \(J_M(u)=D(g)=1\). Pass to a subsequence with parameters converging in \(K\), and lifts converging weakly in \(H^1\) and strongly in \(L^2\) to \(g_*\). All regular resonant coefficients of \(g_*\) vanish. Indeed each fixed regular limiting resonance is included eventually and the trace converges. In a fixed band chart the normal displacement of the curves tends uniformly to zero, giving a trace difference tending to zero by transverse Cauchy–Schwarz. The time densities converge smoothly and weak trace convergence on the fixed curve suffices.

Pass also to fixed mark choices along the sequence, allowing either choice at distance exactly \(\delta\) in the limit, and treating a mark collapsing onto a center as an empty disk. Write \(a_*,\widetilde V_{*,n}\) for the limiting choices. Disk indicators converge almost everywhere. For each fixed finite vector polynomial \(v\) take the lower bound
\[
 2\Re\langle\nabla g,v\rangle-\int |v|^2/b
\]
on the compressed gradient term. Taking the supremum at the limit gives at least \(\int b_*|\nabla g_*|^2\). All vector polynomials are available, and the bound follows by density.

For the potential, the local version of (4) controls the saddle tails. Near centers the positive multipliers are bounded for fixed \(\delta\) on \(P-P_0<\delta/2\), since any nearer adverse pole is marked and its inner potential is zero. The \(L^4\) bound makes this positive contribution uniformly small upon shrinking the center disks. On compact regular bands there are only finitely many relevant poles. A collar of width \(\varepsilon\) about any one costs \(O(\varepsilon)\) for the positive term by the zero and (3), with a band-dependent bound. The remaining positive terms converge by strong \(L^2\) convergence in regular charts, since bounded multipliers converge almost everywhere and the Fourier transform in angle is unitary. The absolute values of the negative terms have the lower bound given by Fatou's lemma, by first using finitely many modes on compact sets off their poles. Thus
\[
 \limsup B_N(g)\le
      \sum_c\int\sum_n\widetilde V_{*,n}|T_n g_*|^2d\mu .
\]
The right side is well-defined by the regular-zero estimates and the center angular inequality as in 18-phase. Since \(B_N(u)-B_N(g)\to0\), failure now yields
\[
 0\ge \tfrac18(1-D(g_*))+D_{a_*}(g_*)-
           \sum_c\int\sum_n\widetilde V_{*,n}|T_n g_*|^2d\mu .     \tag{6}
\]
In particular \(g_*\ne0\). We have obtained a nonpositive vector for the relaxed marked form, with **all** regular zeros.

Suppose this happens along \(\delta\downarrow0\), again taking a convergent subsequence of parameters. The already marked disks shrink to centers. For any unmarked interior resonance tending to a center, remove its coefficient on its disk now by 18-phase (1). For large indices this does not overlap an existing mark in the same cell, since at most one order can approach each center. The resulting functions remain admissible. They are nonzero by the strict center inequality and have nonpositive form with weight \(1/4\) on the union of original and new disks, and zero multiplier for the corresponding inner modes. Normalize them to \(D=1\).

Take another weak \(H^1\), strong \(L^2\) limit \(g_0\). This time near a center the only multipliers that could become unbounded have no positive part, because every interior pole approaching it has its inner term erased. The saddle estimate is independent of small \(\delta\) there. The same band and trace arguments give the upper bound by the true potential at the limit. The gradient lower bound is \(1/4+(3/4)D(g_0)\) by lower semicontinuity off arbitrarily small center disks. Hence
\[
             0\ge F(g_0)+\tfrac14(1-D(g_0)).
\]
This excludes zero and proves the claim. Taking the limits in this order avoids any uniform strict gradient margin for the disappearing first harmonic at the symmetric center.

## Fixed-size criterion on positive phases

There is a stronger result if \(K\) stays in **positive** phases, still bounded away from \(\pi/2\). On such \(K\) a continuous Hermitian matrix \(\mathcal K(\phi,\omega)\) of one fixed finite size distinguishes all three outcomes. Its entries are uniform limits of finite tests, with both upper and lower approximations. Write \(\lambda_{\max}\) for the largest eigenvalue.

* \(\lambda_{\max}<1\) means strict positivity.
* \(\lambda_{\max}=1\) means nonnegativity with a nonzero admissible null vector.
* \(\lambda_{\max}>1\) means a negative smooth harmonic test exists.

Thus after restricting the unresolved phases to a compact positive interval strictly below \(\arctan C_*\) and using the uniform frequency exclusions of 18-phase, the criterion involves only maximizing a continuous scalar function over a compact frequency interval. The restriction on phases is available for the first transition conditional on the symmetric strict result and [18-critical](18-critical.md). This assertion is qualitative concerning the sizes of those intervals.

### Coercive shift

Uniformly on positive phases in \(K\), every center has normalized speed
\(\Omega(r)/\Omega(0)=1-\beta r^2+O(r^3)\)
in area radius, with \(\min\beta>1/8\). Indeed by 18-phase (2) the excess over \(1/8\) is a positive constant times the squared tangent of the common central phase. Its vanishing would require \(\phi\equiv0\bmod\pi\). Choose \(1/8<\beta_*<\min\beta\), put \(t=(8\beta_*)^{-1/2}<1\) and \(\alpha=1-t\). Take \(\delta_0\) small enough that on all possible marked disks to that threshold the gradient metric in area polar coordinates dominates \(t\) times the Euclidean polar metric, and \(-d(\Omega/\Omega(0))/d(r^2)\ge\beta_*\). These requirements use the smooth center expansions with their differentiated remainders. Then on a disk of radius \(R\) marked for order \(n\),
\[
 \int_{P<P_n} V_n|T_ng|^2d\mu
 \ \le\ (1-\alpha)\int_{P<P_n}|\nabla g|^2 .
\]
In fact \(V_n\le1/(\beta_*(R^2-r^2))\), and the radial comparison factor \(4(n+1)\ge8\) in 18-phase applies to the zero trace. Here the right integral uses full area average restricted to the disk. Importantly this estimate keeps the entire original function.

For this section only use \(a_\delta=1-(1-\alpha)\mathbf1_{U_\delta}\), and \(F_\delta=D_{a_\delta}-\widetilde V_\delta\), abbreviating the full potential pairing by its symbol. Use \(F_0=F\). At \(0<\delta\le\delta_0\) either marking choice at equality is permitted. The comparison gives on the true admissible space
\[
 F\ge F_\delta\ge F_{\delta_0}
       \ge (3\alpha/4)D-N_0^2\|\cdot\|_2^2
\]
where at \(\delta_0\) include equality and choose \(N_0\) with \(e_{N_0}\le\alpha/4\) at that threshold throughout \(K\). Set \(\Lambda=N_0^2\) and let \(P_{\rm low}\) project to the **fixed** scalar spatial modes \(0<|\xi|\le2N_0/\sqrt\alpha\). Then
\[
 R_\delta(g)=F_\delta(g)+\Lambda\|P_{\rm low}g\|_2^2
              \ \ge\ (\alpha/2)D(g).                              \tag{7}
\]
For fixed parameters these are continuous forms on the closed admissible space by the pole, center and graph estimates in 18-phase.

### The matrix and continuity

For a vector \(y\) in this finite low space define
\[
 \langle y,\mathcal K y\rangle=
 \sup_{g\ {\rm admissible}}
 \left(2\sqrt\Lambda\,\Re\langle y,P_{\rm low}g\rangle-R_0(g)\right).
                                                                    \tag{8}
\]
By (7) this is the Gram matrix of the low rows times \(\Lambda\), in the Hilbert norm \(R_0\). The map \(\sqrt\Lambda P_{\rm low}\) from this Hilbert space has squared singular values given by the nonzero eigenvalues of \(\mathcal K\), with multiplicities. Subtracting its squared norm from \(R_0(g)\) gives \(F(g)\), proving the three assertions by finite rank and 18-resonance.

Restricting (8) to \(g=(i\omega+L)f\) with \(f\) a mean-zero spatial Fourier polynomial through radius \(j\) gives increasing continuous lower matrices \(\mathcal K_j^-\). They converge pointwise by 18-resonance and smooth approximation. Indeed the input form is computed directly in physical Fourier coefficients and has no poles, and \(i\omega+L\) is injective since resonant regular orbits have area zero. For continuity from above take converging parameters and unit low vectors \(y\), and maximizing outputs, bounded in \(H^1\) by (7). Pass to a weak limit as for (6). Besides preserving traces this gives
\[
 \liminf R_{\delta_i}(g_i)\ge R_0(g_*)
                         \quad\text{if }\delta_i\to0               \tag{9}
\]
for admissible outputs of bounded norm. To check (9), mark also all unmarked orders approaching an interior resonance at a center whenever their pole lies inside the cell and tends to its center. By the disk inequality this only lowers the form. All marked disks shrink away, and the last compactness argument after (6) applies, now without subtracting any component. In particular (9) applies with \(\delta_i=0\), proving upper semicontinuity in (8). The continuous lower matrices give the reverse semicontinuity. Hence \(\mathcal K\) is continuous, and the lower matrices converge uniformly by monotonicity on \(K\) times the compact unit sphere.


### Upper matrices

With threshold \(\delta>0\) use (5) now taking the reserved fraction \(\alpha/2\) in place of \(1/8\), \(b=a_\delta-\alpha/2\), and adding \(\Lambda\|P_{\rm low}u\|_2^2\) to the left-hand quadratic form. Call the resulting form \(R_{\delta,N}^+(u)\), and take \(M\) large enough to include the low space. In (8) replace \(g\) by unrestricted \(u=P_Mu\) and \(R_0\) by \(R_{\delta,N}^+\). When this finite form is positive definite and \(e'_N<\alpha/2\), the resulting matrix \(\mathcal K^+_{\delta,N}\) dominates \(\mathcal K\) by (2), (5) and (7). In particular the low linear term is unchanged by projecting an admissible \(g\) to \(u\).

For fixed \(\delta\), eventually \(R_{\delta,N}^+\ge(\alpha/4)J_M\) throughout \(K\). Otherwise repeat (6) with \(J_M(u)=1\). The lower limit is at least
\[
 \tfrac\alpha2(1-D(g_*))+R_{\delta,*}(g_*)\ge\alpha/2
\]
by (7), allowing either mark at equality and ignoring empty disks. This contradicts the upper bound \(\alpha/4\). Thus lifts of maximizing vectors in the upper matrix formula are uniformly bounded in \(H^1\). At fixed \(\delta\), for any converging sequence of parameters and unit vectors as \(N\to\infty\), the upper limit of the quadratic values is bounded by (8) at the limiting parameters with \(R_{\delta,*}\) instead of \(R_0\), by the same argument. Finally let \(\delta\downarrow0\). These last suprema have upper limit at most the true limiting value by (9) and (7). Compactness and continuity therefore prove
\[
 \lim_{\delta\downarrow0}\limsup_{N\to\infty}
       \sup_K\|\mathcal K^+_{\delta,N}-\mathcal K\|=0 .
\]
No continuity of the upper matrices at a marking cutoff is needed. The norm difference between a valid upper matrix and any lower matrix also gives a directly observable upper bound on their errors.

## Remaining scope

This gives fixed-size continuous data on compact positive-phase bands, conditional only on the indicated analytic inputs, with no need for a simple crossing or a unique null vector in order to define the criterion. The bounds here are conservative. I have no verified numerical phase interval for the first transition, no proof that the largest eigenvalue crosses one only once after maximizing in frequency, and no effective sizes for the global low and high frequency exclusions. The upper matrices at their crude prescribed resolutions could be very large.

