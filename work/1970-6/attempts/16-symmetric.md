# [1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 · A frequency reduction for the two equal first modes

**Candidate partial result.** On the square \(2\pi\)-torus let \(H=\cos x+\cos y,\ L=\{H,\cdot\}\). For every real \(\omega\), every smooth complex spatial stream \(f\) of mean zero and \(h=(i\omega+L)f\), put
\[
 E_\omega(f)=\|\nabla h\|_2^2-\operatorname{Re}\langle h,Lf\rangle .
\]
There are constants \(0<\delta<D<\infty\) independent of \(f\) such that
\(E_\omega(f)\ge0\) for \(|\omega|\le\delta\) and \(|\omega|\ge D\).
This includes all spatial harmonics, allowing arbitrary superpositions. The first unresolved step is the remaining compact band of temporal frequencies. This note gives no claimed sign on that band.

This is the temporal Fourier form of the stream index [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6). For a smooth test compactly supported in time, Plancherel expresses its index as the integral of these forms on its temporal transform. Conversely a strict negative value at nonzero frequency gives a negative test by multiplying \(e^{i\omega t}f\) by a fixed smooth temporal bump dilated by a sufficiently large factor, then taking a real or imaginary part. This addresses the remaining case after [the unequal-mode argument](16-low-frequency.md).

## Orbit coordinates and derivative bounds

By complex conjugation it suffices to use \(\omega>0\), since at zero the mean-zero Poincaré inequality gives the result. Write \(s=(x+y)/2,\ t=(x-y)/2\), so
\[
 H=2\cos s\cos t,\qquad L=-\cos s\sin t\,\partial_s+\sin s\cos t\,\partial_t.
\]
The two cells of the torus, up to their edges, are the image of \((-\pi/2,\pi/2)^2\) and its translate by \(T:(x,y)\mapsto(x+\pi,y+\pi)\). This translation reverses \(L\). Use coordinates \(a=|H|/2\), \(0<a<1\), and orbit time \(\tau\), with zero time at \(s=\arccos a,t=0\) in the positive cell and at its translate in the other. The quarter period is
\[
 K(a)=\int_0^{\arccos a}\frac{dt}{\sqrt{\cos^2t-a^2}}
 =\int_0^{\pi/2}\frac{dv}{\sqrt{\cos^2 v+a^2\sin^2 v}} .
\]
The first expression follows by following one quadrant, the second by \(\sin t=\sqrt{1-a^2}\sin v\). The positive-cell quarter turn \(J:(x,y)\mapsto(y,-x)\) is time \(K\) there. Write \(K_0=\pi/2,\ \Omega=K_0/K,\ \theta=\Omega\tau\). Then \(L=\Omega\partial_\theta\). Up to a constant the area element in either cell is \(da\,d\tau=m(K)dK\,d\theta\), \(m(K)=K|da/dK|\), since \((H,\tau)\) has Jacobian of absolute value one.

The function \(K\) decreases smoothly from infinity to \(K_0\), with nonzero derivative also at \(a=1\). Near zero
\[
 K=\log(1/a)+O(1),\quad -K'(a)\asymp 1/a,\quad m(K)\asymp K e^{-K}.
\]
Indeed, in the second integral put \(u=\pi/2-v\). Near \(u=0\) its integrand is \((u^2+a^2)^{-1/2}(1+O(u^2))\), and the magnitude of its \(a\)-derivative is comparable to \(a(u^2+a^2)^{-3/2}\). Thus \(m\) is comparable to a constant near \(K_0\) and has bounded ratios on intervals of length at most two throughout its domain. Every fixed power of \(K\) is integrable in area. In particular
\[
 \|Kh\|_2\le C\|h\|_{H^1},\qquad
 \|\mathbf1_{K\ge B}h\|_2\le C e^{-bB}\|h\|_{H^1}\quad(B\ge2)
 \tag{1}
\]
for some \(b>0\), by Hölder and the two-dimensional \(H^1\) to \(L^4\) embedding.

Let \(P(K,\theta)\) denote physical position in either cell. For \(K\ge K_0+1/2\),
\[
 K|\partial_K P|\le C .
 \tag{2}
\]
To prove it near \(a=0\), split each orbit into eight arcs, with angle measured relative to the nearest quarter turn, so \(0\le|\tau|\le K/2\). On the first such arc \(0\le t\le s\), \(\sin s\ge\sqrt{1-a}\), and \(\dot t=\sin s\cos t\). The endpoint \(t=s\) occurs at \(K/2\) by reflection. Hence \(\pi/2-t\le C e^{-\gamma\tau}\) for some \(\gamma>0\) by comparison with the scalar linear equation. Both components of the velocity are bounded by \(\cos t\). The initial derivative in \(a\) of the physical position is bounded, and the spatial derivative of the physical velocity has operator norm at most one. At fixed \(\tau\) the derivative in \(a\) is therefore \(O(e^{|\tau|})\). At fixed angle the extra term in \(K\partial_K P\) is \(\tau\) times velocity. The first term costs \(O(Ka e^{K/2})\). This proves (2) by symmetry and compactness. At the center, on \(K_0<K<K_0+2\), use \(u=K-K_0\). The initial position differs from the center by \(O(\sqrt u)\), its \(K\)-derivative is \(O(1/\sqrt u)\), and the times are bounded. Thus
\[
 |\partial_\theta P|\le C\sqrt u,\qquad |\partial_K P|\le C/\sqrt u .
 \tag{3}
\]

## The spectral sum and its high-frequency estimate

Use angular series \(h=\sum h_n(K)e^{-in\theta}\) on each cell, suppressing the cell index in sums. Write \(\int\) in sums for the corresponding radial integral with measure \(m(K)dK\) and the fixed normalization making Parseval exact. Since \(h_n=i(\omega-n\Omega)f_n\), one has
\[
 E_\omega=\|\nabla h\|_2^2-\sum_n\int\frac{n\Omega}{n\Omega-\omega}|h_n|^2
 =Q(h)+\sum_n\int\frac{\omega}{\omega-n\Omega}|h_n|^2,
 \qquad Q(h)=\|\nabla h\|_2^2-\|h\|_2^2 .
 \tag{4}
\]
At each resonance \(K_n=nK_0/\omega>K_0\), \(h_n(K_n)=0\). Both sums are well defined by Cauchy–Schwarz before cancelling one factor \(\omega-n\Omega\).

For \(n<0\), the adverse multiplier in the first form is at most \(|n\Omega|/\omega\), so the total contribution is bounded by \(\|Lh\|_2\|h\|_2/\omega\) by Cauchy–Schwarz. For \(n>0\) only \(K<K_n\) contributes adversely. If \(K_n-K\ge1/2\), the multiplier \(K_n/(K_n-K)\) is at most \(1+2K\). By (1), Cauchy–Schwarz and \(n\Omega>\omega\), the sum there is at most
\(C\omega^{-1}\|Lh\|_2\|h\|_{H^1}\).
For \(K_n>K_0+1\) and \(0<K_n-K<1/2\) use
\[
 \sum_n \int \frac{K_n^2}{(K_n-K)^2}|h_n|^2\le C\|\nabla h\|_2^2
 \tag{5}
\]
on these collars. In fact the one-sided Hardy inequality \(\int_0^b |v(t)/t|^2dt\le4\int_0^b|v'|^2dt\) for \(v(0)=0\) follows by integrating by parts. Apply it at \(K_n\), where \(h_n\) vanishes, use comparability of the radial weights on each collar, then (2) and Parseval on \(\partial_K h\). Cauchy–Schwarz and \(n\Omega>\omega\) again give the claimed order \(O(\omega^{-1})\) relative to \(\|h\|_{H^1}^2\).

For \(K_0<K_n\le K_0+1\) use \(v=\log(K-K_0)\), \(v_n=\log(K_n-K_0)\). The adverse sum for these modes is bounded by
\[
 C\sum_n\int_{-\infty}^{v_n}
       \frac{|h_n|^2}{e^{v_n-v}-1}\,dv
 \le C\left(\sum_n\int_{-\infty}^{v_n}|h_n|^2\,dv\right)^{1/2}
      \left(\sum_n\int_{-\infty}^{v_n}|\partial_vh_n|^2\,dv\right)^{1/2}.
\]
Use \(e^t-1\ge t\) for \(t>0\) and the same Hardy inequality. Here \(n>\omega\). By (3) and Parseval, \(\sum_n\int_{-\infty}^0(n^2|h_n|^2+|\partial_v h_n|^2)dv\le C\|\nabla h\|_2^2\). This gives the same estimate. Since \(h\) has zero spatial mean, (4) now gives positivity for large \(\omega\).

## The low-frequency error

Write \(h=p+r\) where \(p\) is its projection onto the first eigenspace and \(r\) the higher modes. Thus \(Q(h)\ge\|r\|_{H^1}^2/3\). For small \(\omega\), put \(B=K_0/(2\omega)\). In the second form of (4) the region \(K>B\) contributes at worst \(-C e^{-b' B}\|h\|_{H^1}^2\) for some \(b'>0\). Indeed the negative multiplier occurs for \(0<K<K_n\), \(n>0\), and has magnitude \(K/(K_n-K)\). Use (5) and (1) on its half-unit collar, and the bound \(2K\) elsewhere with (1).

On \(K\le B\) the \(n=0\) term is nonnegative. For \(n\ne0\) expand
\[
 \frac{\omega}{\omega-n\Omega}=-\frac{\omega}{n\Omega}+O(\omega^2K^2).
\]
The sum of the first terms applied to \(|p_n|^2\) vanishes since translation \(T\) maps \(p\) to \(-p\) and exchanges opposite angular indices in the two cells. The remaining first-order contribution is at most \(C\omega\|r\|_2\|h\|_{H^1}\) in absolute value by (1), including that bound for \(p\). The coefficient of \(H\) in \(p\) is controlled separately. The angular average of \(h\) on each orbit, denoted by \(\Pi h\), has \(\|\Pi h\|_2\ge\|\operatorname{proj}_H h\|_2\) because \(H\) is invariant. Retain the entire \(n=0\) term. Completing a square gives, for sufficiently small \(\omega\),
\[
 E_\omega\ge \tfrac16\|r\|_{H^1}^2+
 \|\operatorname{proj}_H h\|_2^2-C\omega^2\|h\|_{H^1}^2 .
 \tag{6}
\]

## What the first resonances force

We need the stronger lower bound
\[
 \|r\|_{H^1}^2\ \ge\ c_0\omega\|p-\operatorname{proj}_H h\|_2^2
 \tag{7}
\]
with \(c_0>0\). Two trace estimates on a full orbit of large quarter period \(K\) suffice. If \(z\) is smooth then
\[
 \int_0^{4K}|z(P)|\,d\tau\le CK^{3/2}\|z\|_{H^1},
 \qquad
 \int_0^{4K}|z(P)|\,d\tau\le CK^{1/2}\|z\|_{H^1}
 \quad\text{if } z(-x,-y)=-z(x,y).
 \tag{8}
\]
For detail, in the first eighth of the orbit near the corner write \(u=\pi/2-s,\ v=\pi/2-t\), \(0<u\le v\), \(\sin u\sin v=a\). Then \(d\tau\le C\,dv/v\) in absolute value, and \(v\) runs down to \(\arcsin\sqrt a\). Split \(v\) into dyadic scales \(R\le v\le2R\). There are \(O(K)\) scales. In the corresponding annulus \(A_R=\{R/2<\mathrm{dist}(\cdot,\text{corner})<4R\}\) in \(s,t\) coordinates let \(\bar z_R\) be the average. The time integral on the scale is at most \(C(\|\nabla z\|_{L^2(A_R)}+|\bar z_R|)\). This follows by scaling to unit size, the trace bound on the graph \(u(v)\) (one-dimensional evaluation in \(u\) over a fixed-size neighborhood suffices), and the annular Poincaré inequality. Only sufficiently small scales are needed, and the rest of the arc has uniformly bounded trace by a fixed regular chart. Each corner is fixed modulo periods by inversion of \(x,y\), so oddness gives \(\bar z_R=0\). In general successive averages differ by at most \(C\|\nabla z\|_{L^2(A_R\cup A_{2R})}\), by the same Poincaré inequality and overlap. Telescoping from a fixed outer scale gives \(|\bar z_R|\le C\sqrt K\|z\|_{H^1}\). Bounded overlap and Cauchy–Schwarz now prove both estimates on all eight arcs.

Write
\[
 p=\alpha H+\beta(\cos x-\cos y)+\gamma_+(\sin x+i\sin y)+\gamma_-(\sin x-i\sin y).
\]
The positive-cell \(n=1\) integral \(\int p e^{i\Omega\tau}d\tau\) selects only \(\gamma_+\) by the quarter turn \(J\). Its multiplier tends to \(4\pi(1+i)\) as \(a\to0\). Indeed on \(-K/2\le\tau\le K/2\) about \(t=0\), \(s\to\pi/2\) at each fixed \(t\) in the open edge, \(\sin x,\sin y\to\cos t\), and \(d\tau=dt/(\sin s\cos t)\). Both integrands in \(dt\) are bounded since \(\cos s\le\cos t\), and \(\Omega\tau\to0\) at fixed \(t\), giving the limit by dominated convergence. The other three arcs contribute equally. In the translated cell the same integral selects \(\gamma_-\), with a nonzero limiting multiplier by time reversal. At \(K=K_1\) these integrals must be cancelled by \(r\), and its inversion-odd part alone contributes because inversion is a half turn. By (8),
\[
 |\gamma_+|+|\gamma_-|\le C\sqrt{K_1}\|r\|_{H^1}.
\]

The positive-cell \(n=2\) integral selects only \(\beta\). On the same arc \(\cos x-\cos y=-2\sin s\sin t\). For \(\tau=Kz\), \(0<|z|<1/2\), this tends to \(-2\operatorname{sgn}(z)\) by the approach to the corner proved in (2) and reflection. Thus its full integral against \(e^{2i\Omega\tau}\), divided by \(K\), tends to
\(4\int_{-1/2}^{1/2}-2\operatorname{sgn}(z)e^{i\pi z}dz\ne0\).
At \(K=K_2\) the general bound in (8) gives \(|\beta|\le C\sqrt{K_2}\|r\|_{H^1}\). Since \(K_2=2K_1=\pi/\omega\), this proves (7). Combining (6) and (7) gives positivity at small positive \(\omega\).

**Verification status.** Hand derivation by 16. Reviewer 19 flagged the missing negative angular orders in the high-frequency estimate, now included explicitly. Further independent review is welcome. No numerical estimates of \(\delta,D\) or inference about the compact intervening band. In particular the argument only treats the indicated frequency ranges, and does not decide the existence of conjugate points at equal amplitudes.
