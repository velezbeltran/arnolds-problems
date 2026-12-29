# [1970-6](../../../catalog/1970/1970-6.json) · Gluing angular estimates by global moments

29 December 2026. **Candidate finite reduction.** This complements [20-brackets](20-brackets.md). Here the finite-dimensional variables come from radial primitives of projected gradients. Gluing across polygon boundaries uses only orthogonality to smooth global divergence-free fields. In particular a shift cost need not be charged separately at each seam. The test uses Gram matrices of ordinary functions, with no trace distributions or Green kernel. I prove convergence but have not verified the matrices on the outstanding phase range.

Use the basic torus, stream \(H_\phi\), and output form of [18-phase](18-phase.md), dividing area by \(2\pi\). Let \(K_0\) be compact in \(0\le\phi\le .56714,\ 0<\omega<\infty\), with \(\omega\le\omega_+\). Use [17-end](17-end.md) coordinates in each cell, and write \(X_c,P_c\) for the values at its center, \(Z\) for position, and angles increasing in flow time. Thus
\[
 dA/(2\pi)=\mu\,dX\,d\theta/(2\pi),\qquad
 \mu=xP/(2\pi),\quad P_n=2\pi n/\omega,\quad V_n=P_n/(P_n-P).
\]
Write \(D(U)=\int |U|^2dA/(2\pi)\) for vector fields, \(D_w\) for the same norm squared with weight \(w\). On mean-zero \(H^1\) functions set
\[
 F(h)=D(\nabla h)-\sum_{\rm cells}\int \mu\sum_{n\ne0}V_n |h_n|^2\,dX,
 \qquad h_n=\langle e^{in\theta}h\rangle_\theta .
\]
Admissibility means zero traces \(h_n=0\) where \(P=P_n>P_c\). A center equality imposes no trace. We use strict increase with positive derivative, including the finite positive derivative at the center in the \(X\) coordinate, from [18-hex-period](18-hex-period.md). Smooth angle sections on compact regular annuli can be obtained by flowing from a reflection axis as in 17-end. Center estimates used below are
\[
 |Z_\theta|=O(\sqrt{X-X_c}),\qquad |Z_X|=O(1/\sqrt{X-X_c}),
\]
uniform by the circular quadratic term at each center, the smooth orbit family in area radius and the regular section there. One can interpolate angle origins on compact annuli if necessary.

**Claim.** Strict positivity on all nonzero admissible outputs everywhere on \(K_0\) is equivalent to success of the matrix test below everywhere on \(K_0\) for one valid center cutoff \(\delta>0\) and one sufficiently large integer \(L\). Under strict positivity every sufficiently small \(\delta\) works for all sufficiently large \(L\) depending on \(\delta\). This still requires a parameter-uniform verification and does not decide cases with a genuine null vector.

## Two end estimates

For \(a\ge20\) the positive potential mass beyond \(a\) in a cell is at most
\[
 \frac{8.41}a D_{\{X>a\}}(\nabla h)
 +1.44 a\mu(a)\sum_{n\ne0}|h_n(a)|^2 .                         \tag{1}
\]
Indeed repeat 17-end with \(K=4X,\ v=e^{.36X}(1-e^{.65(X-b)})\) on the positive side of the pole \(b\), omitting the second factor for negative orders. For \(y=b-X>0\),
\[
 -\frac{(\mu Kv')'}{\mu v}
 \ge 4X\left[.36(.64-2.02/X)
    +\frac{.65}{e^{.65 y}-1}(.37+1.98/X)\right]
 \ge 1+1.04 X/y .
\]
Use \(1/(e^s-1)\ge1/s-1/2\). The constant term after substitution exceeds 1 at 20 and increases. This pays the potential by 17-end, whose bound \(|Z_X|\le1.45/X\) gives \(4(1.45)^2=8.41\).

More generally on \([B,a]\), \(20\le B<a\), suppose every pole to the right satisfies \(b-a\ge d_0>0\). For arbitrary absolutely continuous \(u_n\) on the interval with the required zeros there, the sum of the positive masses is bounded by
\[
  \int_B^a4X\mu\sum |u_n'|^2dX+
  1.44B\mu(B)\sum |u_n(B)|^2+
  (4/d_0)a\mu(a)\sum|u_n(a)|^2 .                              \tag{2}
\]
This follows by the same completed square, since \(v'(a)/v(a)\ge-1/d_0\) for exterior poles.

At any single regular contour with angular speed \(\Omega\) we have
\[
  \sum |n|\tanh(|n|\Omega/3)|h_n|^2\le 2 D_{\rm inside}(\nabla h). \tag{3}
\]
To see this, map the cylinder \(0\le t\le\Omega/3\) inwards by
\(z(\theta)+t\sigma\nabla H(z(\theta))/\Omega\), where \(\sigma=\operatorname{sign}(H+\cos\phi)\) and \(z\) is the contour. The Hessian norm is at most \(3/2\) by the tight frame of three covectors. After removing a common scale \(|\nabla H|/\Omega\) and an orthogonal matrix the differential has columns \((1+u,v),(0,1)\) with \(u^2+v^2\le1/4\). The ratio of singular values is at most 2, since squared Frobenius norm divided by determinant is at most \(2+.25/.5\). Each contour in the deformation stays embedded by the ambient Lipschitz perturbation of the identity with constant at most \(1/2\). The interior disks are nested by transversality. Indeed each slice admits a tubular neighborhood in which nearby slices form inward graphs with strictly positive inward velocity, and a finite chain of such intervals suffices. Thus the cylinder is embedded. Pullback costs a factor at most 2 in Dirichlet energy. Minimizing on the cylinder with the inner boundary free gives (3) by the elementary hyperbolic cosine extension mode by mode.

## Truncation

Use the center removal of 20-brackets, based on (1) of 18-phase. Choose \(0<\delta<\pi/\omega_+\) small enough for that lemma uniformly. Mark \(n\) when \(0<P_n-P_c\le\delta\). Subtract its coefficient inside its resonant disk to obtain \(g\). Let \(w=1/4\) on the removed disks and 1 elsewhere. Set \(\widetilde V_n=0\) for the marked order throughout \(P-P_c\le2\delta\), using \(V_n\) everywhere else. This discards only favorable terms beyond the removed disk. Thus
\[
 F(h)\ge D_w(\nabla g)-\sum_{\rm cells}\int\mu\sum_{n\ne0}
               \widetilde V_n |g_n|^2dX ,                       \tag{4}
\]
strictly if any nonzero term was removed. We impose no marked zero in the relaxation.

Take \(L\ge20,\ N=L^3,\ A=L^6\). In each polygon take a core
\[
 s=X_c+1/L\le X\le a,\qquad L\le a\le L+1 .
\]
Choose \(a\) at distance at least a fixed \(d_0>0\) from all regular poles. This is possible by the uniform upper bound on \(P'\) at the end and pole spacing in period. For example if \(J\) bounds their number on \([L-1,L+2]\), take \(d_0=1/(4J+4)\). Take \(L\) sufficiently large that on \(X\le s\) we have \(P-P_c<\delta/2\), and that \(P(a)<\pi N/\omega_+\). Partition each core into panels of width at most \(\Delta=e^{-4L}\) with every unmarked pole there a node. The very small mesh is merely for the convergence assertion. Any partition works for the sufficient condition with its actual errors.

Retain orders \(1\le |n|\le N\). For each panel \(I\) with left endpoint \(s_i\) use sample \(g_n(s_i)\) with signed coefficient
\[
 b_{in}=\int_I\mu\, [\widetilde V_n]_{-A}^A\,dX ,
\]
where brackets denote clipping. Also use \(g_n(a)\) with coefficient \(1.44a\mu(a)\). Here are explicit error allowances in units of \(D(\nabla g)\), taking maxima over cells. Write \(T=\sup_{\rm core}|Z_\theta|,\ M=\sup_{\rm core}|Z_X|\), and \(r=\max_I \sup_I\mu/\inf_I\mu\).

* Outside the core at the center take \((1+2(P_c+\delta)/\delta)\sup_{X\le s}|Z_\theta|^2\). This uses angular Poincaré and the separation from every remaining positive singularity.
* For the end take \(8.41/L\) plus
\[
 \frac{2.88a\mu(a)}{(N+1)\tanh((N+1)\Omega(a)/3)}
\]
by (1) and (3).
* For omitted orders in the core take \(2T^2/N^2\) by Parseval and \(V_n\le2\) there.
* Put \(C=2P(a)/\inf_{X\ge X_c}P'(X)\), and take \(A>2,\ C/A<d_0\). Where an unmarked multiplier exceeds \(A\) it has a pole \(b\) in the core since \(P_n<2P(a)\), \(V_n\le C/(b-X)\) and \(b-X<C/A\). For the marked order no positive part remains. Use
\[
 |g_n(X)|^2\le (b-X)\int_X^b|g_n'|^2 .
\]
An allowance \(C^2 M^2 r_*/A\) suffices by Parseval, where \(r_*\) bounds the ratio of any two densities in one core at distance at most \(C/A\). Clipping from below costs nothing for the lower test.
* For sampling take \(A(2Tq+q^2)\) with \(q=M\Delta\sqrt r\). Indeed the weighted \(L^2\) norm of the difference from left samples over all retained orders is bounded by \(qD(\nabla g)^{1/2}\) by Cauchy, and the original norm by \(TD(\nabla g)^{1/2}\).

Let \(\varepsilon\) be their sum. Uniformly for fixed \(\delta\), this tends to zero since \(T,C=O(L),\ M=O(\sqrt L)\), and \(r,r_*\to1\) by the bounded logarithmic derivative of \(\mu\). We have proved
\[
 F(h)\ \ge\ (1-4\varepsilon)D_w(\nabla g)
                         -\sum b_{in}|g_n(s_i)|^2,                \tag{5}
\]
including the terminal samples and all cells.

## The finite matrix

Replace \(\nabla g\) by an arbitrary complex Cartesian field \(U\in L^2\). For retained orders in each core set
\[
 A_n=\frac{i}{n}\langle U(Z)\cdot Z_\theta e^{in\theta}\rangle,\qquad
 B_n=\langle U(Z)\cdot Z_X e^{in\theta}\rangle,\qquad
 u_n(X)=c_n+\int_s^X B_n(Y)dY .
\]
Fix \(c_n\) by agreement of the unweighted averages of \(u_n,A_n\) on the first panel. Require

1. agreement of these averages on all other panels,
2. \(u_n=0\) at every unmarked regular pole of order \(n\) in the core,
3. orthogonality of \(U\) in unweighted area to both constant fields and all \(J\nabla e^{i\xi\cdot z}\) for reciprocal lattice vectors \(0<|\xi|\le L\), with \(J\) a quarter turn.

For gradients of the actual \(g\), integration by parts gives \(A_n=g_n,\ B_n=g_n'\), so all constraints hold and \(u_n=g_n\). For the sufficient direction one may add other divergence-free fields or omit any of these moment constraints.

Each sample \(u_n(s_i)\) and each constraint is a bounded linear functional given by integrals against ordinary fields. Form their joint Gram in \(D_w\), i.e. integrate the row kernels times the adjoint kernels against \(w^{-1}dA/(2\pi)\). Let \(S\) be the sample Gram after orthogonal projection onto the common kernel of the constraints. It is the Schur complement with a Moore–Penrose inverse for redundant rows. Require
\[
 1-4\varepsilon>0,\qquad
 \lambda_{\max}\!\left(S^{1/2}\operatorname{diag}(b)S^{1/2}\right)
                                                  <1-4\varepsilon . \tag{6}
\]
By polar decomposition this bounds the signed sample sum strictly below \((1-4\varepsilon)D_w(U)\) on nonzero fields obeying the constraints. This handles negative \(b\) as well. Thus (5) and strictness under nonzero deletion prove sufficiency, including \(g=0\).

## Why the relaxation converges

Fix \(\delta\) and take failures of (6) with \(L\to\infty\), passing to a convergent sequence in \(K_0\). Choose constrained fields of unit \(D_w\) with sample sum at least \(1-4\varepsilon\). The mark list can be fixed along a subsequence. At the limit allow either convention at a positive threshold equality and a mark of zero disk radius at \(P_n=P_c\) if inherited. The fields have a weak \(L^2\) limit \(U\). Global orthogonality implies \(U=\nabla g\) for a mean-zero \(H^1\) function by Fourier expansion. Since weights converge almost everywhere, weak lower semicontinuity gives \(D_w(U)\le1\).

On any compact regular subannulus the \(u_n\) have uniformly square-integrable derivatives in aggregate. Their differences from the panel averages of the \(A_n\) have aggregate weighted \(L^2\) norm at most \(qD(U_L)^{1/2}\), with \(U_L\) denoting the fields above. This follows from the panel constraints and the sampling argument. In particular each fixed \(u_n\) is bounded in \(H^1\) there, and after subselection converges locally uniformly to \(g_n\). Indeed testing the averages against smooth functions gives the same weak limit as testing \(A_n\), by smooth dependence and change of variables on compact annuli. All regular unmarked traces pass to the limit. On a compact annulus the high angular tail \(|n|>j\) has aggregate squared norm \(O(j^{-2}+q^2)\) by the same estimate and Parseval for \(A_n\), enlarging the annulus slightly for cut panels.

The samples may be replaced by \(u_n(X)\) against the clipped weights with \(o(1)\) error. In fact the aggregate norm is bounded by \((\sqrt r T+q)D(U_L)^{1/2}\), and the difference from left samples by \(qD(U_L)^{1/2}\). The positive part near any unmarked regular pole on compact annuli costs \(O(t)\) on an interval of radius \(t\) by the zero there and Cauchy. Only finitely many poles meet such annuli. Away from them compact convergence and the high-order estimate apply, with any moving cutoff boundary affecting a set of vanishing measure. Near the center the positive masses on \(s<X<X_c+t\) are \(O_\delta(t+\Delta+q^2)\) by the panel averages, angular derivative bound and the separation from remaining poles. Negative parts throughout can use Fatou.

At the graph end, Parseval and 17-end give
\[
 \int_9^a \mu X^2\sum |u_n'|^2\,dX\le C_1,\qquad
 \sup_{9\le X\le a}\mu X^2\sum |u_n(X)|^2\le C_2 .
\]
For the second use the uniform trace bound at 9 from the preceding compact estimates and Cauchy with
\(\int_9^X (\mu Y^2)^{-1}dY\le C_3/(\mu(X) X^2)\), since \(\mu(X)\asymp Xe^{-X}\). The terminal sample cost tends to zero. Formula (2) bounds the positive masses on \([B,a]\) by \(O(1/B)\) uniformly. This is why the terminal gap is useful in the convergence assertion.

Consequently the limiting mean-zero \(g\) satisfies
\[
 D_w(\nabla g)\le 1\le
             \sum_{\rm cells}\int\mu\sum_{n\ne0}\widetilde V_n|g_n|^2\,dX . \tag{7}
\]
In particular \(g\ne0\). This conclusion requires no marked trace.

Suppose now such failures occur for arbitrarily small \(\delta\), each with arbitrarily large \(L\). Take the resulting (7) along \(\delta\to0\), again with converging parameters. All previously marked neighborhoods shrink to centers. An unmarked pole can also approach a center from above in period. Pass to a subsequence fixing all such orders, at most one per cell by period spacing, necessarily in cells with no existing mark. In those cells apply the removal lemma to (7) at this shrinking pole, reducing \(w\) on its disk to \(1/4\) and setting the multiplier to zero through twice its period distance from the center. The required trace is available by the first limit. This preserves the inequality between the outer members of (7) and leaves a nonzero function, by strictness if anything was removed.

Normalize these modified functions to unit weighted gradient norm. All positive multipliers near centers are now uniformly bounded on some fixed neighborhood, and all exceptional weights and altered multipliers are confined to shrinking disks. Repeat weak compactness for their actual gradients. The compact annulus arguments apply directly to the actual coefficients, with exact zeros eventually at every pole tending to a regular pole. The center positive mass is uniformly \(O(t)\), by angular Poincaré. The graph tail bound follows again from (1) and the same Cauchy trace bound. Fatou on negative parts yields an admissible limit with gradient norm squared at most one and potential mass at least one. This contradicts strict positivity and proves the claim.

