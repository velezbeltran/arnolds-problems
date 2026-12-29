# [1970-6](../../../catalog/1970/1970-6.json) · Existence classification in nonnegative Gaussian curvature

29 December 2026. Candidate theorem for a connected closed oriented Riemannian surface of Gaussian curvature \(K\ge0\). The following are equivalent:

1. There is a nonzero smooth steady Euler velocity \(X\) with nonpositive sectional curvature in every plane through \(X\) on the volume-preserving diffeomorphism group.
2. There is a nonzero smooth steady Euler velocity \(X\) with no conjugate times and \(X(|X|^2)=0\).
3. The surface contains an isometrically embedded open rotational annulus \(dr^2+\phi(r)^2d\theta^2\), \(\theta\bmod 2\pi\), having an **interior** circle with \(K=0\).

In particular, when the zero-curvature set contains no such row, every nontrivial smooth steady flow of constant speed along trajectories has bounded gaps between positive times conjugate to zero. Isolated curvature zeros, even flat to infinite order, do not change that conclusion. This does not require one rotational metric to extend over the whole surface. The theorem places no restriction on stationary fields of varying speed in assertion 1, but that distinction matters for assertion 2.

The flat case follows from the usual parallel fields and annuli on flat tori. Otherwise Gauss–Bonnet gives a topological sphere. The necessity of \(X(|X|^2)=0\) in assertion 1 and the implication to no conjugacy follow from [16-surface](16-surface.md) and [19-curvature](19-curvature.md).

## Necessity and the zero-curvature pole

Suppose there is no annulus as in 3. The component description of 19-curvature gives an embedded rotational cylinder on each moving component of any nonzero flow in 2. Use area coordinate \(s\) with \(ds=\phi\,dr\), write \(R=\phi^2,\ X=\pm\Omega(s)\partial_\theta,\ \Omega>0\), so \(R'=2\phi_r,\ R''=-2K\), where primes now refer to \(s\). On this cylinder \(K>0\). At a nonpole end \(\Omega\to0\); at a pole \(\Omega\) has a smooth one-sided extension in \(s\). Indeed in geodesic polar coordinates the generator of the rotations is linear in geodesic normal coordinates and the smooth rotational velocity is a smooth even radial factor times that generator. Area is a smooth parameter in squared radius with nonzero derivative. The same polar expansion gives \(R(0)=0,\ R'(0)=2\) measuring area from the pole.

A positive interior maximum of \(\Omega\) yields bounded gaps by [19-exponential](19-exponential.md). Thus it suffices to treat a maximum \(M>0\) at a pole. We may assume \(\Omega\) strictly decreasing near \(s=0\). Indeed a repeated value or an increase from any smaller value before reaching a fixed lower value produces an interior local maximum or plateau, or one can shrink to a strictly decreasing interval starting at zero. More explicitly fix \(s_1\) with \(\Omega(s_1)<M\) and take \(s_0<s_1\) such that all values on \([0,s_0]\) exceed \(\Omega(s_1)\). Any \(0<s<t<s_0\) with \(\Omega(t)\ge\Omega(s)\) gives an interior maximum on \([s,s_1]\). If no such \(s_1\) exists, there is a plateau.

Let \(d(s)=M-\Omega(s)\), \(0\le d(s)\le Ls\) with \(L>0\). Choose \(0<c<c'<s_0\) with \(R(s)\gtrsim s\) and \(\Omega(s)\gtrsim1\) there and down to the pole. In (1) of 19-exponential use a cutoff equal to one up to \(c\), then zero from \(c'\) on. The pole cutoff passage there uses only the bounded rotational coefficients after multiplication by \(R\). After dividing by \(e^{2\lambda M}\) we obtain the necessary inequality
\[
 0\le \int_0^c e^{-2\lambda d(s)}
      [D(s)+K(s)R(s)-2\lambda K(s)R(s)\Omega(s)]\,ds
                  + O((1+\lambda)e^{-2\lambda d(c)}),
 \quad D=1-R'^2/4 .
\]
Here \(D(0)=0,\ D'=KR'\). Write \(F(\lambda)=\int_0^c K e^{-2\lambda d}\,ds\), positive for every \(\lambda>0\). The error is \(o(F)\) by comparison with a fixed interval strictly inside \((0,c)\). The normalized measures \(K e^{-2\lambda d}\,ds/F\) concentrate at zero. Thus the integral of \(KR\) with the exponential weight is \(o(F)\). The same holds for \(D\): for arbitrary small \(b<c\) the integral up to \(b\) is at most \(C b F\) by \(|D(s)|\lesssim\int_0^s K\), Fubini and monotonicity of \(d\); the remaining part is exponentially small relative to \(F\).

Consequently the displayed inequality for all large \(\lambda\) would force \(\lambda\mathbb E_\lambda s\to0\) for these probability measures. This is impossible. First \(-\lambda F'/F=2\lambda\mathbb E_\lambda d\to0\) by \(d\le Ls\), hence \(F\gtrsim\lambda^{-1/2}\) eventually by integration. But at least half the mass must then lie in \([0,1/\lambda]\) by Markov's inequality, forcing \(F\le2\|K\|_\infty/\lambda\). This proves necessity without a rate hypothesis on vanishing curvature or speed variation.

## Sufficient construction and the complementary disks

Given 3, center the annulus at a row \(r=0\) with \(K=0\). Every row separates into two disks and \(|\phi_r|\le1\) by Gauss–Bonnet on both disks. If \(|\phi_r(0)|=1\), monotonicity of \(\phi_r\) forces equality on an adjacent open interval where \(\phi_{rr}=0\). Work inside that flat interval instead. Otherwise shrink so \(|\phi_r|<1\) uniformly. Choose a closed subannulus \([-\delta,\delta]\) with zero curvature at its middle row in the selected coordinates. Take
\[
 X=-\Omega(r)\partial_\theta,\qquad
 \Omega=\exp[-A r^2/(\delta^2-r^2)]\quad (|r|<\delta),
\]
extended by zero on both disks. The radial pressure derivative is \(\phi\phi_r\Omega^2\), with separate constant extensions. On the open moving annulus put
\[
 Q=\phi_r+\frac{\phi_{rr}\Omega}{\Omega_r}
    =\phi_r-\frac{\phi_{rr}(\delta^2-r^2)^2}{2A\delta^2 r}.
\]
This is smooth at the middle row by \(\phi_{rr}(0)=0\). It equals \(\phi_r\) at both ends. For large \(A\), \(Q^2+\phi Q_r\le1\) everywhere, since \(Q\to\phi_r\) in \(C^1\) and \(\phi_{rr}\le0\) on the annulus with strict margin in \(|\phi_r|\). On the alternative flat interval it holds exactly.

Apply the instantaneous curvature test of 16-surface, (1) and (5). The middle row where \(\Omega_r=0\) is a null set; the continuous \(Q\) gives cancelling interface terms. For any smooth divergence-free test \(W=J\nabla D\), the remaining lower bound for the difference of the right and left sides of (1), in ordinary angular measure, is the energy on the two disks plus
\[
               \left[\phi_r(r)\int_0^{2\pi}
                   |D-\langle D\rangle_\theta|^2\,d\theta
                       \right]_{-\delta}^{\delta}.
\]
The disks have outward boundary curvature \(\phi_r(-\delta)/\phi(-\delta)\) on the lower side and \(-\phi_r(\delta)/\phi(\delta)\) on the upper side in the convex-positive convention. Thus every adverse term is paid by its disk using [Escobar, *The Geometry of the First Non-zero Stekloff Eigenvalue*, Theorem 1, pp. 545–546](https://doi.org/10.1006/jfan.1997.3116).

For clarity, the trace inequality in this use says that on a disk of \(K\ge0\) with constant positive boundary curvature \(k\), Dirichlet energy dominates \(k\int_{\partial}|D-\bar D|^2 ds\). One checks the estimate by minimizing with zero boundary mean and unit boundary norm. Compact trace and elliptic regularity give a smooth nonconstant harmonic minimizer with \(D_\nu=\sigma D\), energy \(\sigma>0\). The function \(|\nabla D|^2\) is subharmonic by Bochner. At a boundary maximum one has \(D_s(D_{ss}+\sigma^2D)=0\), writing \(s\) now for boundary arclength. If \(D_s=0\), the second tangential derivative inequality gives \(D_{ss}(D_{ss}+\sigma^2D)\le0\). In either case
\[
 0\le\tfrac12\partial_\nu|\nabla D|^2
    =-\sigma D(D_{ss}+k\sigma D)+(\sigma-k)D_s^2
    \le(\sigma-k)|\nabla D|^2 .
\]
This proves the needed estimate including equality. The boundary conversion is \(ds=\phi\,d\theta\). Hence the entire instantaneous form is nonnegative for all tests, proving 1.
