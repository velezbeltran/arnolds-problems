# [1970-6](../../../catalog/1970/1970-6.json) · Time scale near a right angle

29 December 2026. **Conditional candidate.** In [18-angle](18-angle.md) assume \(p,q\) form a reciprocal basis, \(\alpha=p\cdot q/\lambda\to0\), \(\alpha\ne0\), with the two absolute amplitudes equal to \(|A|\). Assuming strict positivity of the square-torus temporal inequalities for nonzero mean-zero \(H^1\) outputs with all regular trace zeros, the first conjugate time satisfies
\[
 |A\det(p,q)|T_{\rm first}\asymp |\alpha|^{-4}.
\]
The upper bound is unconditional in the local argument. The lower bound uses strictness at fixed positive frequencies, as in [18-merge](18-merge.md). Checking that assumption for the remaining square-torus certificates is a separate obligation.

## Harmonic concentration

Use the phase torus, normalized measure and rescaled time of 18-angle. For each real temporal frequency \(\omega\) write \(h=(i\omega+L)f\), with \(f\) of mean zero. Write \(D\) for the squared ordinary phase gradient norm, \(D_\alpha\) for the perturbed one in that note and \(E_\alpha=D_\alpha(h)-\operatorname{Re}\langle h,Lf\rangle\). The only perturbation is the cross derivative. Fix a sufficiently small constant \(d_0>0\), and let \(B=(1-d_0,1)\). Off \(B\cup(-B)\), for small \(|\alpha|\),
\[
 E_\alpha\gtrsim \min(1,|\omega|)D(h). \tag{1}
\]
For \(\omega\in B\) put \(\sigma=1-\omega\), and on the two cells use action \(I\), angular speed \(g(I)\), \(y=1-g(I)\), and angular expansion in \(e^{-ij\theta}\) as in 18-merge. Take the order \(j=1\) restricted to \(0<y<\sigma\), extended by zero, on each cell. Write \(u\) for this pair of radial coefficients and \(v\) for what remains of \(h\) after their removal. Set
\[
 D_y(u)=\int_0^\sigma (2y|u'|^2+|u|^2/(2y))\,dy,\qquad
 w_\sigma(y)=\sqrt y\,(\sigma-y)
\]
using Euclidean norm for pairs. Let \(u_\parallel\) be the projection in \(D_y\) onto \(w_\sigma\) times constant pairs. Then
\[
 E_\alpha\ge c\left[D(v)+D_y(u-u_\parallel)+\sigma D_y(u)\right]
               -C\alpha^2 D_y(u) . \tag{2}
\]
The negative-frequency statement follows by conjugation.

Here are details supporting these bounds.

* Near zero (6)–(7) of [16-symmetric](16-symmetric.md) control the full squared gradient off the first spatial eigenspace and \(|\omega|\) times the gradient on it, by splitting the positive remainder in half. The perturbation pairs the first spatial eigenspace with nothing since all its mixed second derivatives vanish. At large frequency use the high-frequency coercivity in the same note.
* On compact positive bands use the argument of [18-merge, compactness and payment inside a shrinking disk](18-merge.md), at **exactly** \(c=1\) in that note. At a limiting frequency \(m\in\mathbb N\) approached from below, remove order \(m\) inside the shrinking resonance on both cells. The remainder has uniform coercivity by that compactness argument. For \(m\ge2\) the removed order has uniform coercivity by the \(2(m+1)>4\) radial comparison. Its mixed gradient with the remainder costs \(O(I_*)\) times their gradient norms, with \(I_*\) the outer action. Other limiting frequencies or approach from above need no removal. This proves (1) by compactness and \(|D_\alpha-D|\le|\alpha|D\). The same argument gives uniform coercivity of \(v\) on a sufficiently short band \(B\).
* For \(m=1\), 18-merge gives an unperturbed lower bound \(c\sigma D_y(u)\) on the removed order itself. Here \(g(I)=1-I/4+O(I^2)\) smoothly and \(I_*\asymp\sigma\). To see the stronger distance term, use \(y\) as coordinate. The unperturbed energy of the removed order, up to a common constant of normalization, equals
\[
 D_y(u)-4\int_0^\sigma |u|^2/(\sigma-y)\,dy + O(\sigma) D_y(u).
\]
Indeed \(I=4y+O(y^2)\), the metric is polar to relative error \(O(y)\), and the multiplier is \((1-y)/(\sigma-y)\). The leading form is nonnegative by the radial square with ground state \(w_\sigma\), since \(-(2yw_\sigma')'+w_\sigma/(2y)=4w_\sigma/(\sigma-y)\). Its kernel consists exactly of those ground states by the square identity on interior subintervals and approximation with zero outer trace. The leading form controls \(D_y(u-u_\parallel)\) uniformly. Scale to \(\sigma=1\), where the weighted potential embedding is compact by interior compactness and the bounds \(O(\epsilon)D_y\) on the two endpoint intervals of length \(\epsilon\), from the angular term and outer zero trace respectively. A weakly converging normalized sequence perpendicular to the ground state with leading form tending to zero would attain equality at its nonzero weak limit, impossible. Combining a sufficiently small fraction of this distance bound with the \(c\sigma D_y\) bound absorbs its \(O(\sigma)\) error.
* The perturbation on the removed order alone vanishes exactly by a quarter turn, preserving the order up to phase and changing the sign of the mixed derivative pairing. The cross term between it and \(v\) in the full form is bounded by \(C(\sigma+|\alpha|)\sqrt{D_y(u)D(v)}\), by angular orthogonality of the polar part, the metric error above, and diagonality of the potential. Absorb this into half the remainder bound at cost \(C(\sigma^2+\alpha^2)D_y(u)\). This proves (2) by reducing \(d_0\).

## The moving endpoint

Consider a nonzero real stream test of nonpositive index supported in a time interval of length \(T\). Take its time origin at the midpoint. Its transform gives \(h\) as above. A zero output would imply the stream is zero by transport uniqueness with zero initial data. By Plancherel, (1)–(2) and reality, we may normalize \(\int_B D_y(u)\,d\omega=1\). Then
\[
 \int_B \big[D(v)+D_y(u-u_\parallel)+\sigma D_y(u)\big]\,d\omega+
 \int_{\mathbb R\setminus(B\cup(-B))}\min(1,|\omega|)D(h)\,d\omega\le C\alpha^2 .
 \tag{3}
\]
Use the fixed operator on both cells
\[
 Rh=\sqrt y\,\partial_y h_1-h_1/(2\sqrt y),\qquad 0<y<d_0 ,
\]
extended by zero as a function of \(y\in\mathbb R\). Its \(L^2_y\) norm is controlled by \(\sqrt{D(h)}\) by the near-polar metric. Put \(M(\omega)=\sin(\pi\omega/2)\sin(\pi(\omega+1)/4)\). Thus \(M(1)=1\), \(M(0)=M(-1)=0\). As a function of \(\sigma=1-\omega\),
\[
 F(\sigma,y)=M(\omega)Rh
\]
has Fourier support in the dual variable \(t\) contained in \([-S,S]\), \(S=T+4\), by finite translation of the temporally supported output. Since \(Rw_\sigma=-y\) inside the disk and \(D_y(w_\sigma)=2\sigma^3/3\), (3) gives a pair-valued \(a\) supported in \(0<\sigma<d_0\) such that
\[
 V(\sigma,y)=a(\sigma)\frac{y}{\sigma^{3/2}}\mathbf1_{0<y<\sigma},
 \quad \|F-V\|_2^2\le C\alpha^2,\quad
 c\le\int|a|^2\le C,\qquad \int \sigma|a|^2\le C\alpha^2. \tag{4}
\]
Indeed take \(a\) from \(M R u_\parallel\) on \(B\). On \(-B\) the multiplier squared is \(O((1+\omega)^2)\), absorbed by (3) and reflection. Its zero at zero controls the other low frequencies. The extension at \(y=\sigma\) contributes no derivative mass since \(w_\sigma\) vanishes there.

We prove \(S\gtrsim|\alpha|^{-4}\). All Fourier transforms below use unitary normalization. Set \(w(y)=\min(\sqrt{y_+},K|\alpha|)\) for a large fixed \(K\), and \(P_S\) the orthogonal projector onto \(|t|\le S\) in the dual of \(\sigma\). Then
\[
 \|(1-P_S)w V\|_2^2\le \|w(V-F)\|_2^2\lesssim K^2\alpha^4. \tag{5}
\]
On the other hand the partial Fourier transform in \(y\), dual variable \(\xi\), satisfies
\[
 \sqrt{2\pi}\,\widehat{wV}(\sigma,\xi)
 =-\frac{e^{-i\xi\sigma}}{i\xi}A(\sigma)+\mathcal R,\qquad
 A(\sigma)=a(\sigma)w(\sigma)/\sqrt{\sigma},\quad
 |\mathcal R|\le\frac{C|a(\sigma)|}{|\xi|}
                       \min(1,1/(|\xi|\sigma)).
\]
Indeed integrate \(yw(y)\) once by parts on \((0,\sigma)\); its derivative has integral \(\le\sigma^{3/2}\), supremum and total variation \(\le C\sqrt\sigma\). The second bound follows by integrating that derivative again, including its possible jump. By the moment in (4), \(\|A\|_2^2\ge c/2\) for fixed sufficiently large \(K\).

On \(|\xi|\ge MS\), \(M>1\) now a constant, the leading term after \(1-P_S\) has squared integral at least \(c/(2MS)\). Indeed at opposite signs of \(\xi\) the discarded windows for the transform of \(A\) are disjoint, so at least one full copy of the mass remains in the combined pair. The squared integral of the remainder is bounded by
\[
 \frac{C}{MS}\left(\int_0^{\epsilon/S}|a|^2\,d\sigma+
                      (M\epsilon)^{-2}\right)
 \le \frac{C'}{MS}\left(\epsilon+\alpha^2+(M\epsilon)^{-2}\right).
\]
For the last inequality note \(\int |V(\sigma,y)|^2\,dy=|a(\sigma)|^2/3\), use (4), and apply Cauchy–Schwarz in \(t\) to obtain \(\sup_\sigma\|F(\sigma,\cdot)\|_2^2\le C S\|F\|_2^2\). First choose \(\epsilon\) small, then \(M\) large, then \(|\alpha|\) small. The reverse triangle inequality gives a lower bound \(c'/S\) in (5), proving the duration estimate.

Finally a finite-endpoint Jacobi field supplies a nonpositive test by [18-index](../proofs/18-index.md), using the material separation of constant fields. The stream may be zero-extended in time. Spatial smoothness also follows from the compatible Sobolev index-zero differentials: the induced map of cokernels from \(H^{k+1}\) to \(H^k\) has dense image, hence is onto by finite dimension, forcing equal kernels by the index and inclusion. Thus a nonzero kernel direction is smooth. This completes the conditional lower estimate.

## Simultaneous perturbation of amplitudes and angle

The same argument gives a joint estimate. Keep the primitive phases and write the amplitudes as \(A,cA\) with \(b=1-c>0,\ N=1+\log(1/b)\). As \(b,|\alpha|\to0\), under the same strict square hypothesis and the [17-merge](17-merge.md) upper construction,
\[
 |A\det(p,q)|T_{\rm first}\asymp\min(N^2,|\alpha|^{-4}),
\]
interpreting the second term as infinite at zero.

For the upper estimate, a negative orthogonal test remains negative for one of itself and its reflection in the \(u\) coordinate accompanied by time reversal. The reflection reverses transport, so this operation flips just the off-diagonal metric contribution. This yields \(C N^2\). When \(N\ge|\alpha|^{-2}\), \(b\le e^{1-|\alpha|^{-2}}\) and the local test of 18-angle is still negative with the same bounds. Indeed its input has \(H^2\) norm at most polynomial in \(1/|\alpha|\) by the fixed smooth rescaled cutoff and explicit formula. Changing the transport by \(O(b)\) in smooth coefficients changes the harmonic form by at most \(O(b)\) times that squared norm, negligible compared with the margin \(\gtrsim|\alpha|^6\).

For the lower bound set \(\sigma=1-\omega/\sqrt c,\ y=1-g_c(I)/\sqrt c\), and \(B=\{0<\sigma<d_0\}\). Apply [18-merge](18-merge.md) as follows. Off \(B\cup(-B)\), replace the right side of (1) by
\[
 [a\min(1,\omega^2)-C N^{-4}]D(h) .
\]
Indeed the very low frequency bound in that note retains a fixed positive coefficient on the squared gradient off the first eigenspace, absorbing the angle perturbation. The scalar weight \(\nu\min(1,N\nu)^2-C'\nu^2\) for small \(\nu=|\omega|\) dominates \(a'\nu^2-C''N^{-4}\) by completing a square for \(N\nu<1\). Elsewhere use the high-frequency and compactness arguments there, with uniform coercivity after removing any shrinking modes and the fixed radial gain at integers at least two. In (2) replace \(\alpha^2\) by \(\alpha^2+b\). The one-mode comparison in 18-merge gives \(c_1\sigma-Cb\) times the radial energy. The reference metric and potential errors in the distance comparison become \(O(\sigma+b)\) by smooth dependence of the normalized frame and \(I=(4+O(b))y+O(y^2)\). Perturbing that frame by the angle changes its leading energy on order one by at most \(C|\alpha|b D_y\), since this contribution vanishes at \(c=1\) and the normalized frame changes by \(O(b)\) at fixed \(y,\theta\). The remaining mixed term has size \(O(\sigma+b+|\alpha|)\) times the two gradient norms. All constants above are uniform by the same sequential compactness argument as in 18-merge.

Suppose \(1\le T=o(\min(N^2,|\alpha|^{-4}))\) and the index is nonpositive. Write \(U=\int_B D_y(u)\), \(H=\int_{\mathbb R\setminus(B\cup(-B))} D(h)\), and \(P\) for the left side of (3) with the off-band weight replaced by \(\min(1,\omega^2)\). Then
\[
 P\le C N^{-4}H+C(\alpha^2+b)U,\qquad
 H\le C T^2P+C U .
\]
For the second inequality, outside \(|\omega|<\epsilon/T\) the off-band mass costs at most \(C_\epsilon T^2P\); inside, by temporal support it is at most \(C\epsilon(H+P+U)\), so fix small \(\epsilon\) and absorb. Hence \(P\le C(\alpha^2+N^{-4})U\). A nonzero test has \(U>0\), allowing normalization to one. Use the multiplier in (4) with argument \(\omega/\sqrt c\), whose zero at zero pays the squared weight. Equations (4)–(5) and the Fourier argument now hold with \(\sqrt{\alpha^2+N^{-4}}\) replacing \(|\alpha|\), using \(S=T+4\) also after the change of frequency variable. Thus
\(T+4\gtrsim(\alpha^2+N^{-4})^{-2}\gtrsim\min(|\alpha|^{-4},N^8)\),
a contradiction. This also covers bounded durations by zero extension.
