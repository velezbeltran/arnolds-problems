# [1970-6](../../../catalog/1970/1970-6.json) · Local negative index for nonorthogonal waves

29 December 2026. **Candidate proof.** On any flat two-torus let \(p,q\) be independent reciprocal covectors of squared length \(\lambda\), \(d=\det(p,q)\), \(\alpha=p\cdot q/\lambda\ne0\). Let \(u,v\) be the corresponding phases. For the stream \(A(\cos u+\cos v)\), \(A\ne0\), there are negative-index smooth variations supported in any prescribed neighborhood of one maximum of \(\cos u+\cos v\). In particular conjugate times to zero have bounded gaps, regardless of the period lattice. This includes first eigenfunctions on nonsquare rhombic tori where stationary negativity is impossible. The test degenerates at orthogonality.

## Index and comparison with earlier work

Use [Le Brigant–Preston §2.3, Proposition 1, (6)](https://arxiv.org/pdf/2304.05674v3#page=6) or [Preston, Corollary 9, (41)](https://arxiv.org/pdf/2206.09537#page=12) on the local disk. With time scaled by \(Ad\), the transport is
\[
 L=\sin v\,\partial_u-\sin u\,\partial_v .
\]
For a complex compactly supported local stream \(f\), \(h=(i\omega+L)f\), the sign of the harmonic index is that of
\[
 \mathcal E=\int\left(|h_u|^2+|h_v|^2+2\alpha\operatorname{Re}(h_u\overline{h_v})
                   -\operatorname{Re}(h\overline{Lf})\right)du\,dv .
\]
Indeed the physical gradient tensor is \(\lambda\left(\begin{smallmatrix}1&\alpha\\\alpha&1\end{smallmatrix}\right)\), the eigenvalue is \(\lambda\), and the area Jacobian is constant. Multiplication by a real smooth compact temporal envelope \(a\), after modulation by \(e^{i\omega t}\) in scaled time, gives the sum of the two real indices proportional to
\(\mathcal E\int a^2 + D_\alpha(f)\int(a')^2\),
where \(D_\alpha\) denotes the integrated gradient term. All cross terms contain \(aa'\). Dilation produces strict negativity for one real test on every sufficiently long interval. This gives conjugate times by the fixed-initial-point Wronskian argument of [the team paper](../paper.tex).

For \(p=(m,n),q=(m,-n)\) the equal-amplitude sum is \(2\cos(mx)\cos(ny)\). [Preston's Theorem 6](https://arxiv.org/pdf/2206.09537#page=6) proves positivity for the radial criterion of Theorem 1, derived using a single rotating factor in [equation (60), p. 18](https://arxiv.org/pdf/2206.09537#page=18). The present test contains counter-rotating components. For \(m\ne n\) the broad interpretation of the final sentence of Theorem 6 as excluding arbitrary single-cell variations would contradict the test below. The stated inequality for the restricted radial functional is unaffected.

## Local computation

In a chart centered at \(u=v=0\) use
\[
 x=\frac2\epsilon\sin(u/2),\quad y=\frac2\epsilon\sin(v/2),\quad
 z=x+iy,\quad r^2=|z|^2,\quad \delta=\epsilon^2/8,\quad \omega=1-\delta .
\]
Exactly \(Lz=-i\Omega z,\ Lr^2=0\), with
\[
 \Omega=\cos(u/2)\cos(v/2)
  =\sqrt{1-2\delta x^2}\sqrt{1-2\delta y^2}=1-\delta r^2+O_{C^1}(\delta^2)
\]
on the closed unit disk. Fix real \(b\) and a smooth cutoff \(\chi(r^2)\) vanishing near and outside \(r=1\). Put
\[
 f=\left[z-\frac{i b\delta}2(1-r^2)\bar z\right]\chi(r^2).
\]
This extends by zero smoothly on the physical torus. For fixed cutoff, as \(\epsilon\to0\),
\[
 Lf\to-iz\chi,\qquad
 \frac{h}{-i\delta}=\left[\frac{\Omega-\omega}{\delta}z+
           i b\,\frac{\omega+\Omega}{2}(1-r^2)\bar z\right]\chi
   \longrightarrow W=(z+i b\bar z)(1-r^2)\chi
\]
in \(C^1\). Since \(du\,dv=\epsilon^2\,dx\,dy/\Omega\), \(\partial_u=\epsilon^{-1}\cos(u/2)\partial_x\) and likewise for \(v\),
\[
 \lim_{\epsilon\to0}\frac{\mathcal E}{\epsilon^2\delta}
 =\frac18 D_\alpha^{xy}(W)-\int_{r<1}(1-r^2)r^2\chi^2\,dx\,dy .
\]
The angular cross term in the potential integrates to zero. Take cutoffs equal to one on \(r^2\le1-2\eta\), zero on \(r^2\ge1-\eta\), with derivative \(O(1/\eta)\). As \(\eta\to0\) the limit field converges in \(H^1\) to \(P+bS\) on the disk, with
\[
 P=z(1-r^2),\qquad S=i\bar z(1-r^2).
\]
The factor \(1-r^2\) pays for the cutoff derivative. No uniform bound for the derivative of the unweighted input is needed.

Write \(M=\int_{r<1}r^2(1-r^2)\,dx\,dy=\pi/6\). Both fields have zero boundary data. Since \(-\Delta P=8z,\ P_{xy}=-2i\bar z\), and \(S=i\overline P\), the real bilinear gradient pairings are
\[
 D_\alpha^{xy}(P)=D_\alpha^{xy}(S)=8M,\qquad
 D_\alpha^{xy}(P,S)=4\alpha M .
\]
Thus the iterated limit is \(M(b^2+\alpha b)\). Taking \(b=-\alpha/2\) gives \(-\pi\alpha^2/24\). First fix a sufficiently small \(\eta\), then take \(\epsilon\) sufficiently small. This proves the claim without a boundary resonance assumption.

A crude uniform duration bound is \(C|\alpha|^{-4}/|Ad|\). Indeed with \(|b|\le1/2\) the cutoff costs \(O(\eta)\) in the limiting form by the bounded gradients on its transition. At positive \(\delta\) the scaled output differs from \(W\) by \(O(\delta)\) in value, with derivative \(O(\delta)\) off the transition and \(O(\delta/\eta)\) on it. The error in the scaled form is therefore \(O(\delta+\delta^2/\eta)\) by direct expansion. Choose \(\delta=\eta=c_0\alpha^2\) with a sufficiently small absolute \(c_0\). The test may be repeated by pullback from the phase torus for this uniform bound, avoiding any chart-size condition. Then \(-\mathcal E\gtrsim\alpha^6,\ D_\alpha(f)\lesssim1/\eta\). The temporal dilation above gives the stated estimate.

## Unequal amplitudes

On any such torus, now also allowing \(\alpha=0\), take \(H=\cos u+c\cos v,\ 0<c<1\). The exact primitive \(Lf_*=\sin v\) and the density of the sum of the range and the invariants in [16-low-frequency](16-low-frequency.md) hold on the ordinary phase torus. Pull the resulting smooth functions back by the finite cover. The normalized measure pushes forward to phase probability measure and the physical gradient norm squared divided by \(\lambda\) is bounded by twice the phase gradient norm squared. In the two-factor test from the team paper, \(Q_\lambda(\sin v)=0\), and the coefficient after dividing by \(\lambda\) is \(D_\alpha(f-Lz)-\|Lz\|^2\) in phase probability normalization. Thus arbitrarily small phase \(H^1\) error still gives strict negativity. This argument needs no claim about density on the physical cover itself. At equal amplitudes and perpendicular waves, finite covers of a square that are not themselves square require separate work.
