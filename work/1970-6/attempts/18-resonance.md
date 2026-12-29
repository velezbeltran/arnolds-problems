# [1970-6](../../../catalog/1970/1970-6.json) · Density with a nonzero temporal frequency

29 December 2026. **Candidate functional lemma.** For the equal triangular triples \(0\le\phi<\pi/2\) in [18-phase](18-phase.md), and for the basic square \(H=\cos x+\cos y\), fix any real \(\omega\ne0\). Write \(L=J\nabla H\cdot\nabla,\ D=i\omega+L\). I obtain the exact closed range description
\[
 \overline{D C^\infty}^{\,H^1}=
 \{h\in H^1:\ \int_0^{P_\gamma}e^{i\omega t}h(\gamma(t))\,dt=0
 \text{ on every regular circle with }\omega P_\gamma\in2\pi\mathbb Z\}.        \tag{1}
\]
All functions are complex. Spatial mean zero may be imposed on both sides by subtracting constants. Thus the use of admissible outputs in the stability argument loses no negative direction at any fixed positive frequency. Mere approximation does not transfer strict positivity from a dense subspace.

Here is the scope of the geometric argument. Assume a compact oriented surface with smooth Hamiltonian, with a finite separatrix graph of Morse saddles joined by open edges. Off this graph and finitely many nondegenerate centers assume a finite union of annuli foliated by regular circles. Require the period derivative in energy to be nonzero on each annulus, with finite nonzero one-sided limit at a center. At each graph end require, with \(E\) absolute energy distance to the critical value,
\[
 P=C\log(1/E)+O(1),\qquad EP'(E)\longrightarrow-C,\qquad C>0 .
\]
Circles near such an end traverse a fixed finite list of edge and saddle passages. These hypotheses hold by [18-hex-period](18-hex-period.md), [18-hex-low](18-hex-low.md) for the triangular family and the complete elliptic integral for the square. We use no matching between passage durations on distinct edges. The proof concerns (1), without a bound on the input norm.

## Local dual norms

Let \(T\in H^{-1}\) be a continuous complex-linear functional annihilating \(D C^\infty\). Every regular resonant integral in (1) belongs to this class by the trace theorem and integration by parts. We first show that the \(H^{-1}\) norm of every such functional is comparable to the square sum of its rescaled local norms away from the saddles.

Use disjoint Morse charts at the saddles with \(H-H_s=xy\) and
\(L=\lambda(x,y)(x\partial_x-y\partial_y)\), \(\lambda\) smooth and nowhere zero. Around each origin take a fixed multiple cover by annuli \(A_j\) of radii \(r_j=2^{-j}\), for all sufficiently large \(j\), for instance \(r_j/4<|(x,y)|<4r_j\). Use a finite cover of the rest by ordinary patches. Write \(\|T\|_j\) for the local operator norm on smooth tests compactly supported in \(A_j\) with norm
\[
 \|v\|_j^2=\int_{A_j}(|\nabla v|^2+r_j^{-2}|v|^2)\,dx\,dy .
\]
Use ordinary \(H^1\) on the finite patches. With a sum over all patches,
\[
        c_\omega\|T\|_{H^{-1}}^2\le\sum_j\|T\|_j^2\le C\|T\|_{H^{-1}}^2 . \tag{2}
\]
For the right inequality add arbitrary finite families of local tests. Their \(H^1\) norm squared is bounded by a constant times the sum of squared local norms by finite overlap. Take the dual bound.

For the left inequality test first on smooth \(v\) constant near every saddle. Such functions are dense by replacing a smooth function by its central value in shrinking disks, with the cutoff derivative paid by its first-order vanishing.
 Take a partition of unity with annular cutoffs \(\chi_j\) having derivatives of orders \(k\le2\) bounded by \(C r_j^{-k}\). Put \(v_0=\sum_j m_j\chi_j\), with \(m_j\) the mean on each annulus and zero on the finite patches. Near each center of the Morse charts this is the constant value of \(v\), so \(v_0\) extends smoothly. Then
\[
 \sum_j\big(\|\chi_j(v-v_0)\|_j^2+\|\chi_j L v_0\|_j^2\big)
       \lesssim\|v\|_{H^1}^2.
\]
Indeed on a rescaled annulus and its neighbors Poincaré controls the \(L^2\) difference from \(m_j\) and the differences of adjacent means by the gradient norm on a fixed enlargement. In both differentiated sums subtract the common \(m_j\) since the cutoffs sum to one. The rescaled vector field has uniformly bounded first derivatives and values. This proves the estimate with the finite outer transitions controlled by the ordinary norm. Use \(T(v_0)=-(i\omega)^{-1}T(Lv_0)\), evaluate both remaining terms by the partition and apply Cauchy. The partitions on these remainders are finite for each chosen \(v\). This proves (2).

## Regular orbit coefficients

On a compact regular band use the energy coordinate and normalized flow angle. Testing \(D\) on single angular coefficients shows that the corresponding distribution is annihilated by multiplication by \(\omega-n\Omega\), where \(\Omega=2\pi/P\). Only finitely many orders can resonate there, and each zero is simple. The only one-dimensional distribution killed by a coordinate is a multiple of the evaluation at zero, by subtraction and division of smooth tests. Smooth Fourier convergence thus identifies \(T\) on every such band as a sum of the corresponding resonant integrals. Near a center the same description on the punctured disk has no resonances sufficiently close to the center by strict monotonicity. An \(H^{-1}\) functional cannot be supported at a point, by logarithmic cutoff in two dimensions.

Denote the regular contributions by \(a_\nu \ell_\nu\), with \(\ell_\nu\) as in (1) and a fixed time origin on each circle. A change of time origin changes only the phase of \(a_\nu\). Ignore finitely many contributions, which can be subtracted at once. Group the rest by
\[
       2^{-k-1}<\rho_\nu=\sqrt{E_\nu}\le2^{-k}.
\]
There are boundedly many indices per group. Indeed consecutive energies on one end have ratio bounded below one and away from zero by the period derivative and constant period spacing. Moreover
\[
                         \sum_\nu |a_\nu|^2<\infty .             \tag{3}
\]
For each orbit choose one passage at a saddle, and on that passage the point \(|x|=|y|=\rho_\nu\). In a ball of sufficiently small fixed radius in coordinates divided by \(\rho_\nu\), the orbit is uniformly smooth with speed bounded above and below. No other resonant arc meets this ball, by the energy ratio on the same end and the fact that the chosen quadrant belongs locally to just one end. A nonnegative bump equal to one on a smaller ball has uniformly bounded rescaled norm and the absolute value of its resonant integral is bounded below, taking the radius small depending on \(\omega\) to control phase variation. Thus \(|a_\nu|\lesssim\|T\|_k\) in that saddle chart. Apply (2).

## A tail along an edge

For an integer \(J\) let \(T_J\) be \(T\) minus all contributions of groups \(k<J\). On the ordinary patches along an edge \(e\), and along its two end rays down through annuli \(j\le J-b\) for a sufficiently large fixed \(b\), there is the following representation:
\[
 T_J=B_{e,J}\ell_{e,0}
      +\sum_{k\ge J}\ \sum_{\nu\in k,\,e}
          a_{\nu,e}(\ell_{e,\nu}-\ell_{e,0}).                      \tag{4}
\]
Here each passage near the edge is counted separately. Use time measured from a common transverse section through the middle of \(e\) to define both \(\ell_{e,\nu}\) and \(\ell_{e,0}\), integrating \(e^{i\omega t}\) times the test in time on the nearby passage and the edge itself. Thus \(|a_{\nu,e}|=|a_\nu|\). Use disjoint narrow sectors at the rays, continued by ordinary strips along the edges. They can be chosen fixed in rescaled coordinates. The truncation near each saddle is made deep enough to cover the stated annuli while keeping every included passage close to its ray by choosing \(b\) large. The formula is local on tests supported in these open strips. It does not define \(\ell_{e,0}\) at a saddle.

On the rescaled annulus \(j\), one has
\[
          \|\ell_{e,\nu}-\ell_{e,0}\|_j\lesssim \rho_\nu/r_j.    \tag{5}
\]
For example along an \(x\)-ray the graphs are \(y=\pm E_\nu/x\) and \(y=0\), and \(|x|\asymp r_j\). The time differential is \(dx/(x\lambda)\). Integrating from the fixed section, the time difference at common \(x\) is \(O(E_\nu/r_j)\), by integrating \(O(E_\nu/x^2)\) from the entrance to the saddle chart and using smooth dependence before that. The rescaled densities and phases therefore differ by \(O(E_\nu/r_j^2)\) or less. The ordinary trace norm on the rescaled graphs is bounded. The integral of the difference of test values at corresponding points costs at most \(C\sqrt{E_\nu/r_j^2}\) times the local norm by the fundamental theorem in the transverse variable and Cauchy. This proves (5), including the other rays by exchange of variables. On ordinary strips use the same proof with \(r_j=1\).

By (3) and (5) the series of differences converges locally in the dual norm. Each difference annihilates \(D\) on these tests. Subtract the series from \(T_J\). The result is supported on the open edge by the regular-band description, and still annihilates \(D\). On a regular edge chart it depends only on the restriction of the test to the edge, since smooth tests vanishing there can be cut off in a shrinking transverse strip with \(H^1\) error tending to zero. The one-dimensional equation in time then gives a constant multiple of \(\ell_{e,0}\), by multiplying away the oscillatory factor and using the distributions with zero derivative. Overlaps give one common coefficient \(B_{e,J}\). This proves (4).

## Convergence along a subsequence

Write \(A_k=\sum_{\nu\in k}|a_\nu|\), square summable by the bounded group size. The error sum in (4) has local norm at most
\[
                      C\sum_{k\ge J}2^{j-k}A_k .
\]
Its squares summed over \(j\le J-b\) tend to zero by Cauchy and a geometric sum. The ordinary patch errors obey the same estimate at a fixed index.

For each edge use one annulus \(j=J-b\) at an end to bound its coefficient. The local norm of \(\ell_{e,0}\) on the sector has a uniform positive lower bound by a short bump on the ray as in (3). In expressing \(T_J\) there by subtraction from \(T\), only groups \(J-b-C_0\le k<J\) can contribute, since \(E_\nu=|xy|\lesssim r_j^2\). Each individual local norm is bounded uniformly by the trace theorem, since the rescaled hyperbolas in this fixed annulus are a bounded number of uniformly regular graphs where either \(|x|\) or \(|y|\) is comparable to \(r_j\). Hence
\[
 |B_{e,J}|\lesssim
  \|T\|_{J-b}+\sum_{k=J-b-C_0}^{J-1}A_k+
                 \sum_{k\ge J} 2^{J-k}A_k .
\]
This is square summable in \(J\) by (2), (3) and summable geometric weights. Since there are only finitely many edges, along a common subsequence
\[
                    J\sum_e |B_{e,J}|^2\longrightarrow0
\]
by divergence of the harmonic series. The norms of the edge integrals on the outer annular sectors are uniformly bounded by the same rescaling. Therefore (4) gives convergence of the sum of squared local norms of \(T_J\) to zero on all outer annuli and ordinary patches. In this step a partition into ray sectors and their complement has uniformly bounded rescaled derivatives. The complementary pieces away from the rays and the edge strips see no remaining support since \(|H-H_s|\gtrsim r_j^2\) there and \(b\) was chosen large. Ordinary patches away from the critical graph likewise see no support for large \(J\).

On the inner annuli \(j>J-b\), use the direct subtraction estimate
\[
         \|T_J\|_j\lesssim \|T\|_j+
                  \sum_{j-C_0\le k<J} A_k .
\]
The sum is empty when \(j\ge J+C_0\), so (2) and (3) imply convergence in square sum there as well. Applying the left side of (2) to \(T_J\) shows \(T_J\to0\) in \(H^{-1}\) along the subsequence. This proves that the entire annihilator lies in the norm closure of the span of the regular resonant integrals. Duality gives (1).

## Variant with stationary periods away from resonance

For (1) at a fixed frequency it suffices that all regular resonant zeros are simple and that each punctured center has a neighborhood without resonances. Indeed on a compact subannulus no infinite sequence of resonant levels is possible by compactness, bounded period and simplicity, and the only divisions in the local distribution argument are by nonvanishing smooth multipliers or at simple zeros. The tail proof does not use a period derivative outside neighborhoods of the graphs. These weaker hypotheses apply to [18-six](18-six.md) and [16-six](16-six.md) under the absence of an earlier annulus test, by the strict end derivatives and the center and regular-band upper bounds of [16-collars](16-collars.md).

In those two applications we may apply the continuous **upper bound** of the dual test with the same fixed trial primitive to smooth outputs converging in \(H^1\) to the constrained test. It is enough that the bound, consisting of energy, bounded linear pairings and the adverse multiplier allowance controlled by energy, stay strictly negative for a sufficiently close smooth output.

## Application to a transition

In the equal triangular case the absolute integral of the potential at fixed \(\omega\) is bounded on the admissible space by \(C_\omega\|h\|_{H^1}^2\), by the pole, center and graph estimates in 18-phase. Thus by Cauchy the form is continuous there. An admissible output with strictly negative form implies a smooth negative harmonic test by (1), hence conjugate times with bounded gaps by the compact temporal cutoff. At the conditional first transition of 18-phase, if \(\phi_*<\arctan C_*\), the nonzero nonpositive output obtained there must therefore have **zero** form. The result is a null direction in the constrained output space. It need not come from a periodic smooth input.

The most important checks are (2) for annular means, the common edge coefficient in (4), and the common truncation by absolute energy distance. Independent checks of the main density argument appear in [19-hex-cover](../proofs/19-hex-cover.md).

