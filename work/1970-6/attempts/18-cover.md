# [1970-6](../../../catalog/1970/1970-6.json) · Equal amplitudes on every proper phase cover

29 December 2026. **Candidate proof.** On a flat torus with reciprocal lattice \(\Lambda^*\), take independent \(p,q\in\Lambda^*\) of squared length \(\lambda\), phases \(u,v\), and stream \(A(\cos u+\cos v)\), \(A\ne0\). If \(N=[\Lambda^*:\mathbb Zp+\mathbb Zq]>1\), conjugate times to zero have bounded gaps. There is no parity assumption. This concerns actual conjugacy. It leaves the sign of the stationary criterion undecided for some covers.

## Relaxation using two temporal factors

Use \(L=\sin v\,\partial_u-\sin u\,\partial_v\), normalized area, \(D(h)=\|\nabla h\|_2^2/\lambda\) in physical space, and \(\Pi\) the projection in \(L^2\) to functions constant along flow lines, given off the critical set by time averaging on regular circles. It suffices to exhibit \(h\in H^1\) with
\[
 D(h)-\|(1-\Pi)h\|_2^2<0 . \tag{1}
\]
Either the real or imaginary part of a complex witness suffices.

In fact \(LC^\infty+(\ker L\cap C^\infty)\) is dense in \(H^1\) by the argument of [16-low-frequency](16-low-frequency.md), here on the physical torus at equal amplitude. To check the hypotheses, the critical set consists of centers, saddles and open separatrix edges when one includes the entire critical levels. Regular orbits in each square cell are closed ovals. Any smooth test supported in an interior annulus is the sum of its smooth invariant orbit average and \(L\) applied to a smooth primitive, by integrating the zero-average part in time. Thus an annihilator in \(H^{-1}\) is supported on the critical levels. In flow boxes along an edge it sees only the trace, since cutting a smooth function vanishing on the edge to transverse width \(\varepsilon\) costs \(O(\sqrt\varepsilon)\) in \(H^1\). Invariance makes it a constant multiple of time measure on the open edge. Near one saddle endpoint place identical nonnegative annular bumps dilated by \(4^{-j}\) in a narrow sector meeting only that branch. Each has bounded \(H^1\) norm and time integral bounded below by a positive constant since speed is at most proportional to distance. The sum of \(m\) disjoint bumps has norm \(O(\sqrt m)\). The edge coefficient must vanish. Finally logarithmic cutoffs at the finitely many vertices and centers remove those points, proving density. This argument uses no lifting of stream primitives through a seam.

Approximate a real witness by \(Lf+b\), with smooth \(f,b\) and \(Lb=0\). Since \(\Pi(Lf+b)=b\) and \(\Pi\) is an \(L^2\) contraction, fix an approximation with \(D(Lf+b)<\|Lf\|_2^2\). In time rescaled by \(A\det(p,q)\), take the real stream \(g=a b+a'f\) for a smooth compactly supported temporal bump \(a\). Then
\[
 g_t+Lg=a'(b+Lf)+a''f,\qquad Lg=a'Lf .
\]
Consequently [Le Brigant–Preston, §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6) gives index proportional with positive factor to
\[
 [D(b+Lf)-\|Lf\|_2^2]\int (a')^2+D(f)\int(a'')^2 ,
\]
since \(\langle b,Lf\rangle=0\). Dilation gives negativity on every sufficiently long interval, hence the claim by the Wronskian argument of [the team paper](../paper.tex). Constants in streams can always be subtracted. The argument requires only convergence of \(b\) in \(L^2\), even when \(\Pi h\) has jumps.

## Witness

In the plane with coordinates \(r=(u+v)/2,\ s=(u-v)/2\), the physical period lattice is a sublattice \(\Gamma\) of \(\pi\mathbb Z^2\) of index \(2N\). Indeed the phase lattice has index \(N\) in \(2\pi\mathbb Z^2\), and the indicated linear change has absolute determinant \(1/2\). On each tile centered at \(\pi(j,k)\) and of side \(\pi\), the stream divided by \(A\) is \((-1)^{j+k}2\cos r_0\cos s_0\) in centered coordinates. In these coordinates
\[
 D(h)=\mathop{\rm avg}\left(\gamma |h_r|^2+(1-\gamma)|h_s|^2\right),
 \qquad \gamma=|p+q|^2/(4\lambda)\in(0,1).
\]

Choose a character of \(\pi\mathbb Z^2/\Gamma\) with generating values \(e^{i\rho},e^{i\sigma}\) distinct as a pair from \((1,1),(-1,-1)\). Both excluded pairs descend, and there are \(2N>2\) characters. Put \(a_\rho=\sin(\rho/2),\ b_\rho=\cos(\rho/2)\) and likewise for \(\sigma\). Set
\[
 h=e^{i(j\rho+k\sigma)}
   (a_\rho\sin r_0-i b_\rho)(a_\sigma\sin s_0-i b_\sigma).
\]
Each factor has endpoint values \(-i e^{\pm i\rho/2}\) or \(-i e^{\pm i\sigma/2}\), so the traces match, including at vertices. The piecewise smooth function lies in physical \(H^1\). Both centered axis reflections separately preserve time measure on an oval and reverse flow direction, whence
\(\Pi h=-e^{i(j\rho+k\sigma)}b_\rho b_\sigma\).
Using that the tile average of either squared sine or squared cosine on its own coordinate is \(1/2\), we obtain
\[
\begin{aligned}
 D(h)&=\tfrac14 a_\rho^2a_\sigma^2+
 \tfrac12[\gamma a_\rho^2 b_\sigma^2+(1-\gamma)b_\rho^2 a_\sigma^2],\\
 \|(1-\Pi)h\|_2^2&=\tfrac14 a_\rho^2a_\sigma^2+
 \tfrac12[a_\rho^2 b_\sigma^2+b_\rho^2 a_\sigma^2].
\end{aligned}
\]
Their difference is strictly negative precisely outside the two excluded pairs. This proves (1).

Together with [18-angle](18-angle.md), the only two-wave case left for conjugacy on arbitrary flat tori is the primitive orthogonal equal-amplitude case, a square up to rotation and scaling. No priority claim is intended for the relaxed criterion. Independent checks should focus on the density application to a discontinuous invariant projection and the phase-lattice count.
