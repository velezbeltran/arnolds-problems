# [1970-6](../../../catalog/1970/1970-6.json) · High eigenvalues on arbitrary flat tori

29 December 2026. **Candidate theorem.** On a flat two-torus let the reciprocal vectors \(k\) be defined by periodicity of \(e^{ik\cdot x}\). Write \(\sigma_2\) for the least radius of a ball centered at zero containing two independent reciprocal vectors. Every non-shear real Laplace eigenfunction of eigenvalue
\[
                       \lambda\ge 3.2\cdot10^9\,\sigma_2^2
\]
has a compactly time-supported negative index test for the corresponding Euler flow. Hence positive times conjugate to zero have bounded gaps by the separate endpoint argument in [the research draft](../paper.tex). In particular on any fixed flat torus only finitely many eigenspaces can have a non-shear exception. On any flat torus every non-shear eigenfunction has the asserted conjugacy on all sufficiently large homothetic covers. The numerical threshold is intentionally loose.

The argument has no dependence on multiplicities or arithmetic estimates for lattice points. It uses two facts specific to the plane. The squared mean acceleration can be evaluated by the uniqueness of a nonzero sum of two distinct unit vectors up to permutation. A determinant integral then prevents equality in a variance estimate even in the isotropic case. All integrals and norms below use area average. Euclidean matrix and tensor norms are Frobenius norms.

## Low-frequency criterion and geometry

Dilate lengths by \(\sqrt\lambda\) and normalize the stream \(H\) to have mean square one. Thus \(\Delta H=-H\). These changes keep the sign of the index after rescaling time. Indeed the spatial gradient and potential terms both have factor \(\lambda\) in the original variables, with transport scaled by \(\lambda\) times the original root mean square. Write
\[
 X=J\nabla H,\quad L=X\cdot\nabla,\quad P=\text{orthogonal projection onto the orbit-invariant functions}.
\]

It suffices to find \(g\) such that
\[
                 \|(1-P)g\|_2^2>\|\nabla g\|_2^2.                 \tag{1}
\]
This uses the low-frequency observation of [18-cover](18-cover.md) and the density lemma of [17-essential](17-essential.md). More explicitly, the latter note proves finiteness of the critical set for every non-shear eigenfunction and density of \(L C^\infty+(\ker L\cap C^\infty)\) in \(H^1\). Thus choose \(g=Lz+b\) satisfying the strict inequality with \(z,b\) smooth, \(Lb=0\). Its noninvariant part is \(Lz\) by skew symmetry. With \(f=z+b/(i\omega)\), the output \(h=(i\omega+L)f=g+i\omega z\) has harmonic index
\(\|\nabla h\|_2^2-\Re\langle Lf,h\rangle\)
by [Le Brigant–Preston, §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6). Its limit as \(\omega\downarrow0\) is strictly negative. For one such fixed \(\omega\) multiply the time harmonic by a dilated temporal bump and take the real or imaginary part with negative index. The leading index summed over these parts is the harmonic one times the squared bump norm, with the derivative-squared term of order inverse duration.

We will prove (1) whenever there are reciprocal vectors \(k_\nu=\rho_\nu e_\nu\) with \(|e_\nu|=1,\ 0<\rho_\nu\le\delta=1/40000\) and positive weights \(w_\nu\) such that
\[
              \sum_\nu w_\nu e_\nu e_\nu^T=I,\qquad\sum_\nu w_\nu=2.
\]

Take a shortest nonzero reciprocal vector \(a\) and a shortest one \(b\) independent of it after dilation, choosing sign so that \(c=a\cdot b\ge0\). Then \(2c\le|a|^2\) by comparison with \(b-a\), and \(|b|\le\sigma_2/\sqrt\lambda\) in terms of the original radius. Use
\[
 \det(a,b)^2 I=(|b|^2-c)aa^T+(|a|^2-c)bb^T+c(a-b)(a-b)^T
\]
and omit a zero coefficient. Each length is at most \(\sqrt2 |b|\), as required. The homothetic cover conclusion follows since its reciprocal radii shrink inversely with the covering scale.

## Pressure and the variance identity

For the acceleration \(A=LX\) and the stream coefficients \(H_p\) write
\[
 A=\nabla\big((|\nabla H|^2+H^2)/2\big),\qquad
 M=\sum_{|p|=1}|H_p|^2pp^T .
\]
The first identity follows by differentiating \(X=J\nabla H\) and using \(\Delta H=-H\). A nonzero frequency \(p+q\) has just one unordered pair on the unit circle, since \(p,q\) are the chord endpoints with prescribed nonzero midpoint. The coefficient when \(p\ne q\) is \(i(p+q)(1-p\cdot q)H_p H_q\), and when \(p=q\) it is zero. Hence
\[
 \int|A|^2=\sum_{p,q}|H_p|^2|H_q|^2(1+p\cdot q)(1-p\cdot q)^2
          =1-\operatorname{tr}(M^2)\le\tfrac12 .
\]
The first sum counts ordered pairs. Odd terms vanish by reflection and \(M\) has trace one. We also have \(\int |D^j X|^2=1,\ \int |D^j X|^4\le3\) for every integer \(j\ge0\).

Indeed the squared norm of \(D^jX\) has constant term one and each other Fourier coefficient is a sum of at most two products bounded by \(|H_p H_q|\). Apply Parseval and Cauchy.

For \(g_\nu=e^{ik_\nu\cdot x}\), put \(r_\nu=(1-P)g_\nu+2L^2g_\nu\). Skew symmetry gives the exact identity
\[
 \|(1-P)g_\nu\|^2=4\|Lg_\nu\|^2-4\|L^2 g_\nu\|^2+\|r_\nu\|^2 .
\]
Divide by \(\rho_\nu^2\) and sum with weights. The first term sums to 4. Since
\(L^2 g_\nu=(i\rho_\nu e_\nu\cdot A-\rho_\nu^2(e_\nu\cdot X)^2)g_\nu\),
we obtain
\[
 \sum_\nu w_\nu\left(\frac{\|(1-P)g_\nu\|^2}{\rho_\nu^2}-1\right)
 \ge \sum_\nu w_\nu\frac{\|r_\nu\|^2}{\rho_\nu^2}-12\delta^2.         \tag{2}
\]
Here \(\sum w_\nu(e_\nu\cdot X)^4\le|X|^4\). The residual term will make this inequality useful even when the pressure bound is an equality.

## A determinant test

Use the matrices and scalar
\[
 B=DA+I/2,\qquad K=\det DX,\qquad m=(1+|DX|^2)^{1/2}.
\]
We use matrix convention \((DA)_{ij}=\partial_j A_i\). By periodic integration,
\(\int\det B=1/4\), since both the trace and determinant of \(DA\) integrate to zero. The latter is the integral of the exact two-form \(dA_1\wedge dA_2\).

As \(DX\) is trace free and \(A\) a gradient,
\[
 B=(1/2-K)I+L(DX),\qquad L(DX)\text{ symmetric and trace free}.
\]
In particular \(\det B-1/4\le -K+K^2\le |DX|^2 m^2/2\).

Fix \(\epsilon=1/256\), \(a=\max(|X|,\epsilon m)\) and \(\chi=|X|^2/a^2\). To control the lost determinant integral near \(X=0\), put \(\Phi=X\min(1,\epsilon m/|X|)\) with value zero at zeros of \(X\). On \(|X|<\epsilon m\) its derivative is \(DX\). Elsewhere differentiating \(X/|X|\) gives a positive semidefinite projection divided by \(|X|\), and the variable threshold gives an error of at most \(\epsilon |Dm| |DX|\) in \(D\Phi:DX\). These Lipschitz chain rules hold almost everywhere, including on the equality set by locality. Therefore integration by parts using \(-\Delta X=X\) gives
\[
\begin{split}
 \int_{|X|<\epsilon m} m^2|DX|^2
 &\le \int m^2 D\Phi:DX+\epsilon\int m^2|Dm|\,|DX|\\
 &\le\epsilon\int (m^3|X|+3m^2|Dm|\,|DX|)<18\epsilon .
\end{split}
\]
Indeed \(|Dm|\le|D^2 X|\), \(\int m^4\le6\), and Hölder gives \(6^{3/4}3^{1/4}+3\sqrt{18}<18\). By Cauchy the set \(|X|\ge\epsilon m\) has area fraction at least \((1-2\epsilon^2)^2/3\), using \(\int m^2=2\).

With \(\operatorname{cof} B\) the cofactor matrix, put \(Z=(\operatorname{cof} B)X/a^2\). We conclude
\[
 \int BX\cdot Z=\int\chi\det B
 \ge \frac{(1-2\epsilon^2)^2}{12}-9\epsilon>.048.                  \tag{3}
\]
The following norm bounds will be used:
\[
 \||X||Z|\|_2<5,\qquad \|L(\bar g_\nu Z)\|_2<2.25/\epsilon .          \tag{4}
\]
In fact \(|X||Z|\le |B|\le m^2+|X||D^2 X|\), giving the first by the fourth moments. The cofactor operation is linear and norm preserving in two dimensions. The derivative of \(X/a^2\) with respect to \(X\) at fixed \(m\) has norm \(1/a^2\) (operator norm, using circular inversion outside the cutoff). The term from differentiation in \(m\) has norm at most \(2\epsilon|Dm|/a^2\). Thus
\[
 |LZ|\le |DB|+(|DX|+2\epsilon|Dm|)|B|/a,\qquad
 |DB|\le3|DX||D^2X|+|X||D^3X|.
\]
Since \(|B|/a\le m/\epsilon+|D^2 X|\), an upper bound for the second norm in (4) is
\(4\sqrt3+(1+2\epsilon)3^{1/4}(6^{1/4}/\epsilon+3^{1/4})+5\delta<2.25/\epsilon\).

## Conclusion

In distributions \(LPg_\nu=0\). Differentiating the other terms,
\[
 \Re\frac{\bar g_\nu Lr_\nu}{2i\rho_\nu}
    = e_\nu\cdot BX-\rho_\nu^2(e_\nu\cdot X)^3.
\]
Multiply by \(e_\nu\cdot Z\), integrate and sum with weights. Integration by parts is valid with Lipschitz \(Z\) by smooth approximation. The total cubic error is bounded by
\(\delta^2\int|X|^3 |Z|\le5\sqrt3\,\delta^2\),
using Cauchy on the weighted frame and then (4). Combining (3) and (4) gives
\[
 .047<\frac{2.25}{2\epsilon}\sum_\nu w_\nu\frac{\|r_\nu\|}{\rho_\nu}.
\]
Consequently the residual sum on the right of (2) exceeds \((.047\cdot2\epsilon/2.25)^2/2>12\delta^2\). Some \(g_\nu\) satisfies (1), proving the assertion.

All computations in this note are symbolic or elementary inequalities. The open verification points are the sharp pressure bound, the determinant cutoff and the use of the density and endpoint arguments. This does not classify low eigenvalues on general tori.

