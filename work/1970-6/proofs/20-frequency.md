# 1970-6 · Frequency audit and a uniform angular tail · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · Candidate partial extension of [the frequency reduction](../attempts/16-symmetric.md) at \(H=\cos x+\cos y\). Use the notation and normalizations there. In particular \(h=(i\omega+L)f\) is a smooth mean-zero output, its angular factors are \(e^{-in\theta}\), and \(K_n=n K_0/\omega\), \(K_0=\pi/2\). Take \(\omega>0\) by conjugation. The index potential is the first sum subtracted in (4) of that note.

**Additional claim.** With no restriction on the other angular orders or on \(\omega\), the adverse potential from \(n>N\) is bounded by
\[
 \sum_{n>N}\int_{K_0<K<K_n}
 \frac{K_n}{K_n-K}|h_n|^2 m(K)\,dK
 \le C\frac{\log(2+N)}{N}\|\nabla h\|_2^2\quad(N\ge1).
 \tag{A}
\]
Sum both cells. In particular no variation made exclusively from large absolute angular orders can give a negative index, even with arbitrary interactions between those orders. This includes pairs \(n,n+4\) uniformly in temporal frequency for all sufficiently large \(n\). This is not a truncation theorem for the Dirichlet form: low-order outputs may interact through the metric with arbitrarily high orders. The remaining difficulty is to control such interactions together with the finite set of low-order adverse terms.

To prove (A) write \(P_{>N}\) for angular Fourier projection. Poincaré on the torus controls \(\|h\|_{H^1}\) by \(\|\nabla h\|_2\). We have, using (1) of the frequency reduction and \(\partial_\theta h=K Lh/K_0\),
\[
 \|P_{>N}h\|_2\le C\left(B/N+e^{-bB}\right)\|\nabla h\|_2
 \quad(B\ge2)
\]
by separating \(K\le B\) and its complement. Take \(B=2+b^{-1}\log(2+N)\). On \(K_n-K\ge1/2\), Cauchy–Schwarz using \(K_n/(K_n-K)\le1+2K\), the bound for \(Kh\) and this projection estimate proves (A) there. On collars \(0<K_n-K<1/2\), \(K_n>K_0+1\), Cauchy–Schwarz using (5) and the same projection estimate suffices. The remaining resonances \(K_0<K_n\le K_0+1\) use the logarithmic coordinate argument in the frequency reduction: the first sum under a square root there is bounded by \(C N^{-2}\|\nabla h\|_2^2\) since \(n>N\), and the second by \(C\|\nabla h\|_2^2\). This proves (A). At \(\omega=0\) use the projection estimate directly since the potential coefficient is one for every nonzero order. The same reasoning with conjugation covers negative frequencies after reflecting the labels. If an output has only orders of absolute value above \(N\), only the adverse terms in (A) can subtract from its full Dirichlet energy. No splitting of that energy into angular modes is used.

## Independent checks of the frequency reduction

I found no sign or uniformity failure in the high and low frequency arguments of [16-symmetric.md](../attempts/16-symmetric.md). In particular:

* The derivative at fixed angle on an eighth of the orbit costs \(O(ae^{K/2})\) from the initial position and \(O(|\tau|e^{-\gamma|\tau|}/K)\) from varying the flow time. Nearest-quarter-turn coordinates are essential for that first term. The symmetric images use time shifts or reflections fixed in angle, so no further derivative term is needed. At the center \(u=K-K_0\) gives \(|\partial_\theta P|=O(\sqrt u)\), \(|\partial_{\log u}P|=O(\sqrt u)\). This cancels the Jacobian \(du/u\) in the two logarithmic Hardy estimates.
* The resonance collars need only separate weighted comparisons on each half-unit interval. After applying Hardy, the sum of the integrals of \(|\partial_K h_n|^2\) on their respective collars is bounded by the sum over all modes at each fixed \(K\), even if different collars overlap. The zero required in Hardy is exactly \(h_n(K_n)=0\), independent of all other orders.
* At small frequency it is legitimate to retain the entire nonnegative order-zero term: none was used in estimating the adverse tail. Translation reverses time and negates the first Laplacian eigenspace, so the squared moduli for the two cells exchange \(n\) and \(-n\). The linear perturbation for that eigenspace cancels on the full symmetric radial cutoff. The higher eigenspaces have Laplace eigenvalues at least two and hence the claimed one-third bound in the inhomogeneous norm.
* Under \((x,y)\mapsto(y,-x)\), \(\sin x+i\sin y\) gains the factor \(-i\), precisely canceled by the first positive resonance's quarter-period phase. The limiting positive-cell multiplier is \(4(1+i)\pi\), from the arc parametrized by \(t\in(-\pi/2,\pi/2)\); the negative cell selects the conjugate combination by time reversal. For the cosine difference the second multiplier after division by \(K\) is \(-16i/\pi\), nonzero. Inversion fixes each corner modulo the periods. This is why the inversion-odd part has zero annular means, saving the full power of \(K\) required for the first harmonic. No numerical threshold is inferred from these checks.

## Subsequent sharp-frame estimate

I also read [the 37/50 argument](../attempts/16-axis.md) and reran
its script, obtaining 1899 accepted boxes. In the first-order
projection, the coordinate Fourier coefficients for the physical
velocity and action derivative carry a common ratio
\((\log q)'/2\), apart from the factors \(d_j\); the quarter shift
contributes \(\sin(j\pi/2)\) in the determinant. Dividing the averaged
squared lengths by the squared averaged determinant therefore gives
the stated expression for \(\mathcal A C\). At the test endpoints,
\(q\le0.318/(4\sqrt{1-0.318^2})<0.084\), and the stated majorant
for \((\mathcal A C-1)/z^2\) is below \(0.400138\). Likewise the second
arithmetic iterate at \(a=0.518\) is below \(0.739362\), and
\(2(1-0.518^2)/(0.74)^2<2.672301\).

The cross-term comparison with the projected first order uses
\(Z+Z^{-1}-2\mathbf1\) pointwise. Its average is a scalar matrix,
so the one angular phase in that order suffices even if the other
orders are arbitrary. For the radial payment the derivative
\(p'=-1.08g(1-a)/(1+a)^3\) gives exactly the last negative term
after dividing by \(g(1-a)\). In the frame argument the two extreme
values of \(\delta\) suffice by concavity; in the second endpoint
calculation the derivative at fixed \(Q\) is bounded above by
\(-(Q^2+1)Q/P^2-2Q+2P\le0\). No obstruction was found in these
comparisons. The script rerun is a reproducibility check, without
an independent implementation of the elliptic interval enclosures.
