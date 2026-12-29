# [1970-6](../../../catalog/1970/1970-6.json) · Pendulum inverse and transfer

**Independent proof audit, 2026-12-29 UTC.** I checked the statement on p. 9 and Lukatskii's comment on p. 235. [The inverse](../attempts/18-cauchy.md) and [the transfer](../attempts/17-transfer.md) support the proposed upper bound for positive integer \(m,n\) on the square torus as \(c\downarrow0\). I found no blocking error. This check covers the upper bound for that family. I did not check a matching lower bound or the general variational problem. All checks below are analytic.

## Pole and turn

A direct twice-differentiated integral through the turn would be invalid. At fixed \(E\) and \(E+\cos w>0\), take a smooth cutoff near \(e=E\) independent of \(w\) in a sufficiently small angular neighborhood. On the cutoff support the pole sees a smooth numerator. Subtract its pole value before differentiating. On the complement use distributions in \(w\). Indeed
\[
 A_eq=\partial_w(2(e+\cos w)q_w)+\sin w\,q_w .
\]
The flux extends continuously by zero and the other term is locally integrable. Thus there is no jump mass. Multiplication by \(E-e\) cancels the principal value with coefficient one. This gives the factor two in (3).

I checked the subtraction near \(x=E+\cos w=0\) separately. With \(y=e+\cos w\), the two time integrals measured from the turn both have factor \(\sqrt{|y|}\,D(e,w)\) by the substitution \(e+\cos u=ty\). The even coefficients agree because \(\cos(i z)=\cosh z\). For \(0<x<d\) the negative-side scalar integral is
\[
 \int_0^d\frac{\sqrt v}{x+v}\,dv
 =2\sqrt d-\pi\sqrt x+2\sqrt x\arctan\sqrt{x/d}.
\]
The last summand is analytic in \(x\) at zero, as is the positive-side logarithmic expression in the note. Subtracting each coefficient at \(y=x\) gives a smooth divided difference by integration of its first derivative on the segment. Thus the only nonsmooth part is \(-\pi\sqrt x B(E,w)\), including the **full** smooth coefficient. The homogeneous correction has opposite odd part because \(W(E)=W_0(E)\cos(\omega l_E)\). No division by this cosine occurs at resonances. Substituting \(x=r^2/2\) now yields joint smoothness. At \(w=0,\pi\) compact energy support separates all turns from the endpoints. The local integrals from these endpoints are odd in the corresponding signed distances, giving smooth odd and even reflections respectively. At \(E=\pm1\) the correction vanishes on a neighborhood. At frequency zero the allowed derivative is the stated inverse square root and the forbidden derivative vanishes.

For a common exponential type in frequency one can apply Cauchy estimates only to the entire kernels \(\cos(\omega\sqrt z)\) and \(\sin(\omega\sqrt z)/\sqrt z\) on a fixed disk containing the compact set of arguments in its interior. Smooth chain factors including \(W_0\) need no analytic continuation. Outside compact energy ranges differentiation of the denominator gains one inverse power per energy derivative. Thus the two contour shifts have a common strip width independent of derivative order. Substitution of \(Y=\gamma e^{\beta|t|}\) in the last exponent leaves at most \(Y(\log\gamma/\beta+C'')+1/\beta\), strictly decreasing in \(Y\) for small fixed \(\gamma\).

## Trace, seam and index

An individual cutoff density need not give small critical trace norm. The second omitted primitive near the endpoint equals \(2\sin(y/2)\) for sufficiently small \(y\) at fixed cutoff scale, so the signed continuation is smooth. Beyond \(Z>2\delta\) direct differentiation gives the stated derivative bounds. Squared integrals are \(O(\sqrt\delta)\) and \(O(1/\sqrt\delta)\), including the analogous lower-end layer. Weak convergence and finite convex averaging therefore work. The extension costs \(O(|k|)\) per squared Fourier coefficient because its width is \(O(1/|k|)\) and \(|k|\ge1/2\). Fix the density and flattening width before time broadening.

Use ordinary scaled-time integrals throughout, even if the index elsewhere is written as a time mean. This preserves a fixed strictly negative margin as \(R\) grows. For fixed broadening length the cutoff error beats every power since \(\beta C_0>1\). At the outer seam the identity \(\sin(u/2)/\sin(u-\pi)=-1/(2\cos(u/2))\) gives the required smooth antiperiodicity. Inside, the error and its normal derivative are bounded in time norm by multiples of \(|x_*|^3/(\epsilon+|x_*|)\) and \(|x_*|^2/(\epsilon+|x_*|)+|x_*|^3/(\epsilon+|x_*|)^2\). The resulting \(O(\delta^{3/2})\) bound has a constant independent of the blending width. Differentiating the blend adds terms supported away from zero that vanish for fixed width as \(\epsilon\to0\).

Finally [Le Brigant and Preston, §2.3, pp. 5–6, (6)](https://arxiv.org/pdf/2304.05674v3) gives the index and negative-index implication. Periodic integration by parts gives the term \(-\lambda h(h-g_s)\), and the two sign changes in the reversed time variable give \(g_s=\partial_t P_*\). The physical integral differs from the scaled one by a positive factor. The mixed term tends to zero by Cauchy–Schwarz. Both shifted angles change by integer multiples of \(2\pi\) of matching parity around each original period, so the test descends and vanishes near both temporal endpoints. The smooth inverse suffices directly. No assertion concerning all zero-index fields is needed.
