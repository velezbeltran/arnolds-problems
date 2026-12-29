# [1970-6](../../../catalog/1970/1970-6.json) · Surface and cap audit

29 December 2026. Independent review of [16-surface](../attempts/16-surface.md). Book pp. 9 and 235 and locations.csv checked. This concerns the general question about steady flows. The specific geometry here is a smooth sphere with a flat annulus.

**Verdict.** I found a substantive budget error in 6cae642631527336b4cff08875125e9499c117440043a292ffd5c912604202f1, repaired in 92930f7e6b2cdda6582d2b25ca68e49c16fc3dc85c61ee7a9da020f6dbe7bd15. The revised criterion and the change of actual conjugate behavior pass this review. I have not checked any later small-parameter time estimate. Qualify the opening scalar comparison by the meridian and extension assumptions in the scalar section. A smooth angular speed with no constant intervals need not have derivative nonzero almost everywhere.

## General geometry and diagnosis

The regular cylinders in [19-curvature](../attempts/19-curvature.md) are consistent with the hypotheses. In the oriented frame, divergence freedom and constant speed on trajectories give geodesic normals and a bracket proportional to the tangent. Constancy of vorticity along each trajectory then makes the normal stretch rate a function of the transverse variable. In the nonperiodic case overlaps of arbitrarily thin normal strips are unavoidable by area, and their distinct transverse parameters force zero normal derivatives of both speed and stretch rate. In the periodic case the return gives a mapping torus or an injective cylinder. Bounded Gaussian curvature controls the logarithmic derivative of the row length away from the ends by the one-dimensional Jacobi comparison. An infinite end would give arbitrarily short closed rows of bounded geodesic curvature, impossible in a fixed chart. Jacobi continuation at a finite end allows either an immersed boundary or a simple pole. Neither endpoint argument in (4) needs disjoint embedded circles.

For separating rows the flux of a smooth global divergence-free field vanishes by Stokes, so the stream exists on the cylinder. For a nonseparating row the dual transverse loop realizes unit flux. In (3) this forces b=0 by the unrestricted rowwise tangential test. The frame calculation checks: the radial pressure entry is (vb)' and adding the ambient curvature term subtracts v²φ''/φ, giving 2bv'−b². In (4) the residual mixed term is twice b times the Jacobian of D and f. Its bulk part is −2b'D° f_θ, hence +2CyD° in area measure. Endpoint traces vanish as stated because b tends to zero at a stagnant circle, and the two angular primitive factors are O(φ) each at a pole.

**Error and repair.** In a nonseparating component the original proof used nonnegativity of w²+(t−Ay)² as if the full energy w²+t² remained available for the separating costs. It need not. One can cancel nonconstant t by radial fluctuations on A≠0 and reduce its mean by global flux. The revised two subtractions in (1) account exactly for this. The possible mean profiles A⟨y⟩ form a finite-dimensional space because the row integrals depend only on the class of the closed contraction with area. Each profile is square integrable since A is uniformly bounded. Choose an optimizer first. Fluctuation corrections are independent compactly supported zero-mean radial components, realized by angular primitives and extension by zero. This also works on a twisted cylinder after deleting one row of zero area. For the baseline y₀, the additional gain is 2zG−A²z², G=F−A²y₀°. The specified z=χG/(A²+δ) increases the gain monotonically to the optimal value as χ increases to one and δ decreases to zero. On A=0 and F nonzero this diverges. Original integrated component terms are absolutely summable by the smooth formula (2), and mean terms are integrable separately, justifying exhaustion without bounds on derivatives of the corrections. Compact cosine streams detect condition 2. This fixes both directions of the criterion.

## Independent index calculation on the sphere

On the Euclidean annulus the angular derivative ratio is 1 away from the finite critical radii, for signed angular velocity in increasing r. The opposite orientation on the second moving cylinder changes both parameter signs consistently. The internal charges at 3/2 cancel. For angular order m≠0 the right minus left contribution to (1), divided by 2π, is
$$
 [|D_m|^2]_1^2+(m^2-1)\int_1^2 |D_m|^2\,dr/r .
$$
On the ordinary inner disk the harmonic extension energy divided by 2π is |m||D_m(1)|², paying every negative charge. Remaining terms are nonnegative. Changing the inner metric only where the flow vanishes is smooth because η is constant near the center and one near the seam. For D=x the inner energy is exactly ∫η dx dy. Thus the static comparison is strict for a nontrivial reduction of η. Pressure is constant on both caps, with separate constants allowed. The moving region is unchanged and divergence freedom still holds.

To check actual conjugacy independently use [Le Brigant–Preston, Proposition 1, equation (6), p. 6](https://arxiv.org/pdf/2304.05674v3#page=6). The sphere has a global stream, with ψ'=−rΩ on the annulus and zero derivative on the caps. For one order m=±1 put F=rχ_m real, w=ω−mΩ, ζ=−2Ω−rΩ'. Then the stream variation h has radial coefficient iwF after removing its time phase. Summing real and imaginary parts gives the Hermitian form. Per 2π, the annular gradient part is
$$
 [w^2F^2]_1^2 + \int_1^2 r |(wF)'-wF/r|^2\,dr .
$$
Expansion and integration by parts give the same boundary term plus
$$
 \int_1^2 \bigl(rw^2|F'-F/r|^2-(3w'+rw'')wF^2\bigr)\,dr .
$$
The vorticity term is −m∫ζ(wF²)'=m∫ζ'wF². Since mζ'=3w'+rw'', the potential cancels exactly. All discarded endpoint terms vanish by flatness of Ω there. Two distinct angular orders are orthogonal in the annulus. On the inner cap add them **before** taking energy, obtaining the stream 2x and energy 4ω²∫η dx dy. On each transition band w=O(δ) and χ'_m=O(δ⁻¹), so the net index per unit time is
$$
 -4\pi\omega^2+4\omega^2\int_{x^2+y^2<1}\eta\,dx\,dy+O(\delta).
$$
For each fixed ω in the common interior speed range this is strictly negative for small δ. Fix the cutoffs before increasing temporal support. Multiplying by a real translated compact bump a((t−t₀)/T) leaves the negative term times T∫a² and adds the finite gradient cost times T⁻¹∫(a')². Mixed time terms vanish by ∫aa'=0. At least one real field therefore gives negative index on every sufficiently long interval.

[Ebin–Misiołek–Preston, Theorem 1, p. 2](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Singularities.pdf#page=2) applies to either closed sphere, with no flatness assumption. The fixed-initial-time argument following (gap) in [paper.tex](../paper.tex) uses precisely this index-zero property. On any interval with no times conjugate to zero the fixed Jacobi tensor F is invertible in the strong Sobolev norm. Writing the compact test as FZ and integrating the Wronskian identity gives nonnegative index, a contradiction. No assertion about invertibility in the weak norm is needed. The nested closed conjugate sets on compact subintervals and finite-dimensional nested kernels supply a common smooth field. Thus bounded gaps refer to conjugacy to time zero, even on late intervals. With the Euclidean cap, nonpositive sectional curvature forces any two-endpoint Jacobi field to vanish by the integrated index identity.

## Scope of earlier statements

[Khesin–Lenells–Misiołek–Preston, Theorem 5.1(3), p. 16](https://arxiv.org/pdf/1109.1816#page=16) concerns flat two-dimensional base manifolds. Neither smooth sphere here is flat globally. The theorem addresses curvature signs, and does not by itself imply the existence of a conjugate time from one positive direction. [Preston, Theorem 5.3, p. 15](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Nonpositive_Curvature.pdf#page=15) gives the scalar rotational mechanism. Neither its regularity assumptions nor global rotational geometry can be silently imposed on the changed cap. No assertion about historical priority follows from this comparison.
