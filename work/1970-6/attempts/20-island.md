# 1970-6 · An obstruction for one angular mode · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · Printed pp. 9 and 235 · Candidate partial result on the remaining equal first modes in [Le Brigant–Preston v3, §6](https://arxiv.org/pdf/2304.05674v3#page=16).

On the standard square torus let \(H=\cos x+\cos y\), \(X=\sin y\,\partial_x-\sin x\,\partial_y\). The claim concerns smooth compactly time-supported variations whose stream is supported in one open cell \(H>0\) or \(H<0\). For **one complex angular mode** in the flow-time angle, the index (summed over real and imaginary parts) is nonnegative. For **one real odd angular harmonic** both the sine and cosine coefficients are free, and the index is nonnegative. In particular the first rotating harmonic near a resonant circle cannot yield a negative test, even arbitrarily close to the cell center. Mixed harmonics remain unresolved, including the two opposite signs for even angular order. This does not exclude conjugate points.

## Cell coordinates

It suffices to consider \(H>0\) by translation and time reversal. Use the enclosed area divided by \(2\pi\) as action \(I\), increasing outward from zero. Write \(r=H/2\), \(0<r<1\), and \(\Omega\) for \(2\pi\) divided by the orbit period. The levels are smooth closed ovals by the two graphs \(x=\pm\arccos(H-\cos y)\). Choose the angular origin on the positive \(x\) axis, increasing in the direction of the flow with constant speed \(\Omega\) on each orbit. Thus \(X=\Omega\partial_\phi\) and \(H'=-\Omega\) with prime denoting \(d/dI\), by the coarea formula and \(d\tau=ds/|\nabla H|\) for flow time. Area measure is \(dI\,d\phi\). Reflection across that axis reverses \(\phi\), and a quarter turn translates it by \(\pm\pi/2\).

Denote angular averages by an overline, and set
\[
 A=\overline{|\nabla I|^2},\qquad J=\int_0^I H(v)\,dv.
\]
The divergence theorem applied to \(-\Delta H=H\) gives \(A=J/\Omega\): indeed the flux \(\oint|\nabla H|\,ds=2\pi J\) equals the integrated squared speed in flow time. Also \(\overline{\nabla I\cdot\nabla\phi}=0\) by reflection and \(\overline{|\nabla\phi|^2}\ge1/A\) by the unit absolute Jacobian and Cauchy–Schwarz. Thus the Dirichlet integral divided by \(2\pi\) of \(u(I)e^{in\phi}\) is at least
\[
 \int (A|u'|^2+n^2|u|^2/A)\,dI.
\]
For odd \(n\) the opposite modes have zero mutual Dirichlet pairing by the quarter turn. This is the point where the restriction on real harmonics enters.

## Frequency inequality

We need the following estimate on the entire cell:
\[
 -(A\Omega')'-2\Omega'\ \ge\ \Omega,\qquad \Omega'<0. \tag{1}
\]

Here is a derivation including the period formula. The quarter period is
\[
 \int_0^{\arccos(2r-1)}\frac{dy}{\sqrt{1-(2r-\cos y)^2}}
 =\int_0^{\pi/2}\frac{d\theta}{\sqrt{r+(1-r)^2\sin^2(2\theta)/4}}
 =K((1+r)/2,\sqrt r)
\]
by \(\sin(y/2)=\sqrt{1-r}\sin\theta\), where
\[
 K(a,b)=\int_0^{\pi/2}\frac{dt}{\sqrt{a^2\sin^2t+b^2\cos^2t}}
 =\int_0^\infty\frac{dz}{\sqrt{(z^2+a^2)(z^2+b^2)}}.
\]
The second identity follows by \(z=b\cot t\). In the latter integral substitute \(w=(z-ab/z)/2\). The result is half the corresponding integral on the real line for \(((a+b)/2,\sqrt{ab})\), hence exactly \(K((a+b)/2,\sqrt{ab})\). Iterating preserves the integral and gives a common positive limit of the arithmetic and geometric iterates by monotonicity. Thus
\[
 \Omega=g(r)=\operatorname{AGM}(1,r)=\frac{\pi}{2K(1,r)}.
\]
The function \(g\) is smooth on the positive axis by the integral. It is concave since both iterates are concave in \(r\), using that the geometric mean is increasing and concave in both positive arguments jointly (by Cauchy–Schwarz). By symmetry and homogeneity \(g'(1)=1/2\), so \(g'(r)\ge1/2\) for \(r\le1\), here taking derivatives in \(r\).

We claim \(g'(r)(g(r)+r)\ge g(r)\). In fact differentiating the first iteration
\(g(r)=\tfrac{1+r}{2}g(2\sqrt r/(1+r))\) gives
\[
 (1+r)g'(r)\ge g(r)+\frac{1-r}{4\sqrt r}.
\]
It suffices to show \((1-r)(g+r)\ge4\sqrt r g(1-g)\). Put \(s=\sqrt r\); we have \(g\ge s\). At \(g=s\) the difference is \(s(1-s)^3\). Its derivative in \(g\) is at least \(1-4s+7s^2>0\), proving the claim. Now \(r'=-\Omega/2\), \(A\Omega'=-Jg'(r)/2\), so
\[
 -(A\Omega')'-2\Omega'=(r+g)g'(r)-J\Omega g''(r)/4\ge g.
\]
This proves (1).

## The index at each time frequency

Use [Le Brigant–Preston §2.3, Proposition 1, equation (6)](https://arxiv.org/pdf/2304.05674v3#page=6). The index is the integral in time of \(\|\nabla h\|^2-\operatorname{Re}\langle h,Xf\rangle\), with \(h=f_t+Xf\). Take the temporal Fourier transform with frequency convention \(e^{-i\omega t}\). On mode \(n\ne0\) set \(\sigma=\omega/n\); the transformed output coefficient is \(u=in(\Omega-\sigma)\widehat f_n\). By Plancherel and the metric bound it suffices to show
\[
 \int\left(A|u'|^2+\frac{n^2}{A}|u|^2-
              \frac{\Omega}{\Omega-\sigma}|u|^2\right)dI\ge0.
\]
The apparent singularity is removed by the vanishing of \(u\) at resonance. Where \(\Omega<\sigma\) the integrand is nonnegative. On the inner interval \(\Omega>\sigma\) take
\[
 v=\exp\left(\int_{I_0}^I\frac{dt}{A(t)}\right),\qquad
 w=(\Omega-\sigma)v
\]
with any fixed interior basepoint. Then \(w>0\) and
\[
 -(Aw')'+w/A=\big(-(A\Omega')'-2\Omega'\big)v\ge \Omega v.
\]
Substitute \(u=w(u/w)\) and integrate by parts. The lower bound for the integral on this interval is \(\int Aw^2|(u/w)'|^2\) plus the endpoint difference of \(A(w'/w)|u|^2\). At an interior resonance the boundary contribution vanishes by the simple zero of \(\Omega-\sigma\) and \(u=O(\Omega-\sigma)\). At the cell boundary the test vanishes by compact support. At the center the inner interval can occur only when \(\sigma<1\); there \(A=O(I)\), \(\Omega'\) is bounded, and \(A w'/w=1+A\Omega'/(\Omega-\sigma)\) is bounded. Continuity of the test at the center forces \(u\to0\) for nonzero angular order. Thus the endpoint terms vanish, proving the inequality. Mode zero is immediate since \(Xf=0\).

**Checks and limitations.** Hand derivation. No numerical step is needed. The inequality controls a diagonal angular sector. The inverse metric has off-diagonal Fourier couplings between orders differing by a multiple of four, so the argument cannot be summed over arbitrary angular modes.

## Removing the support condition for a finite set of angular orders

In fact, take any globally smooth test compactly supported in time. Suppose that within each cell it involves only a fixed finite set of angular orders, no two congruent modulo four. The sets on the two cells may differ. The index is still nonnegative. To see this choose the time transform at any fixed frequency. Its output \(h\) remains smooth and involves the same angular orders in each cell. By the quarter turn their mutual energy pairings vanish, so the preceding proof applies provided the endpoint at the separatrix is controlled.

On a regular open edge choose one transverse section with coordinate \(r=|H|/2\) and fixed flow times \(j=0,1,\ldots,m-1\) from that section, where \(m\) is the number of orders including zero (adjoin it if absent). All these transported points depend smoothly on \(r\) down to zero. The values of \(h\) on this finite list of points tend to the same limit \(b\): the angular displacements tend to zero as \(j\Omega\), and each angular coefficient is bounded by the global supremum. Thus each value differs from \(b\) by \(O(r)\) by smoothness. Subtract \(b\) from the zero order. The resulting vector of coefficients, including the unimodular factors at the section, is recovered from those differences by inverting the Vandermonde matrix with columns \((e^{inj\Omega})_{0\le j<m}\). Its determinant is bounded below in modulus by a positive constant times \(\Omega^{m(m-1)/2}\) for all sufficiently small \(r>0\), since the orders are distinct. Its minors are bounded. In particular each nonzero coefficient is \(O(r\Omega^{-m(m-1)/2})\).

The integral for \(K(1,r)\) gives \(\Omega^{-1}=O(1+|\log r|)\) by splitting at \(t=r\) and using \(\sin t\ge2t/\pi\). Divergence as \(r\to0\) follows by monotone convergence. Concavity gives \(0<g'(r)\le g(r)/r\) since \(g(0+)=0\). Thus the endpoint factor \(1+A\Omega'/(\Omega-\sigma)\) for a nonempty inner interval reaching the separatrix (necessarily \(\sigma\le0\)) is \(O(1+1/r)\). Its product with the squared nonzero coefficient tends to zero, as required. The zero mode directly contributes nonnegative energy. The edge set has area zero, and this argument is applied to each cell separately with no integration by parts across edges.

In particular a real test with zero angular mean plus one odd angular harmonic in each cell is covered, as is the same test with an arbitrary additional order-zero component. The obstruction does not cover arbitrary functions with those quarter-turn symmetries, since the same symmetry type can contain infinitely many different angular orders.

## Harmonic vector components

The missing spatially constant vector fields cannot themselves create negativity or couple to the stream tests in the index. For each constant vector \(b\), the field \(B(\eta)=b\) on the volume-preserving diffeomorphism group generates target translations, which are isometries for the flat \(L^2\) metric. Its metric dual is locally exact: in a neighborhood of \(\eta_0\), differentiate the integral of \(b\cdot(\eta-\eta_0)\) in a small local lift of the difference to the plane. Hence the covariant derivative of \(B\) is both skew by the Killing identity and symmetric by closedness, so \(B\) is parallel. In particular it is a parallel Jacobi field along any geodesic and has zero Jacobi curvature operator there. Decompose a variation into its spatial mean \(b(t)\) and orthogonal part. Parallelism preserves orthogonality of the latter under time covariant differentiation, and curvature symmetry eliminates the other mixed term. The mean contributes only the area times \(\int |b'(t)|^2\,dt\). The remaining divergence-free field in Eulerian coordinates has a periodic stream by the ordinary Fourier decomposition on the flat torus.
