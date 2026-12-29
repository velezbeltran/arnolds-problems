# [1970-6](../../../catalog/1970/1970-6.json) · Angular orders detecting conjugate points

29 December 2026. Candidate proof. For a global smooth rotational metric and velocity the radial order-one test of the type in [Preston, Theorem 1](https://arxiv.org/pdf/2206.09537#page=3) becomes necessary and sufficient on a sphere. This also works on a torus after accounting for harmonic flux and a possible twist. The twist can require arbitrarily high angular orders. The optimal growth of the number of initial orders sufficient to test is the inverse square root of the transverse conformal length as that length shrinks. Indeed changing just the twist between locally identical flows on two compact quotients can change the answer.

## General criterion

Consider a sphere with two smooth poles or a torus with
\((D,\theta)\sim(0,\theta+\Theta)\), carrying
\[
 ds^2=dr^2+\phi(r)^2d\theta^2,\qquad X=-\Omega(r)\partial_\theta,
 \qquad 0<r<D,\quad\theta\bmod 2\pi .
\]
All data are smooth across the poles or seam, with \(\phi>0\) in the interior. Allow arbitrary signs and zeros of \(\Omega\). On a torus impose \(\int\phi\phi'\Omega^2dr=0\) for the pressure primitive. Define
\[
 B=\int_0^D(\phi''-4\phi'^2/\phi)\Omega^2dr
 \quad\text{on the torus only}.
\]
For integer \(m\ge1\), real \(\alpha\), write \(w=\Omega-\alpha\) and
\[
 J_{m,\alpha}(f)=\int_0^D
 \left(\phi w^2|f'|^2+
 \left[m^2w^2/\phi+2(\phi'\Omega)'w\right]|f|^2\right)dr .\tag{1}
\]
Take smooth complex \(f\) supported away from both poles on the sphere, and satisfying \(f(r+D)=e^{im\Theta}f(r)\) on the torus.

There are no conjugate times exactly when \(B\ge0\) if applicable and (1) is nonnegative for all test functions and real \(\alpha\) at the following orders.

* On the sphere and the untwisted torus use \(m=1\).
* On any torus use just \(m=1\) when \(\alpha\) belongs to the range of \(\Omega\). Otherwise put \(L=\int_0^D dr/\phi\), and take the orders
\[
 1\le m\le
 \min_{j\ge1}\sqrt{j^2+\operatorname{dist}(j\Theta,2\pi\mathbb Z)^2/L^2}.
 \tag{2}
\]
In particular the upper cutoff is at most \(C(1+L^{-1/2})\).

In all remaining cases times conjugate to zero occur with bounded gaps.

**Derivation.** Use the mechanical second variation and frame calculation in [19-hyperbolic](19-hyperbolic.md), valid before specializing \(\phi''=\phi\). The mean has zero radial flux on the sphere and is nonnegative. On the torus its index divided by \(2\pi\) is
\[
 \iint\phi\left(|F_t/\phi|^2+|z_t-2\phi'\Omega F/\phi|^2\right)dr\,dt+
 B\int |F|^2dt
\]
for radial and tangential velocity components \(F(t)/\phi,z(r,t)\). The boundary term in the radial integration cancels by periodicity. If \(B<0\) dilate any nonzero smooth compactly supported real \(F\) of integral zero in time and prescribe \(z_t=2\phi'\Omega F/\phi\), with zero initial data. This yields a compact negative test on a sufficiently long interval.

The order \(m\ne0\) at time frequency \(m\alpha\) has frame components \((-im f/\phi,f')\), by divergence freedom. Its index divided by \(2\pi m^2\) is (1), with all integrated terms cancelling at the twisted seam or zero for support away from the poles. On the sphere cutting off the smooth fields' stream coefficients near a pole costs vanishing energy in (1) since \(f=O(\phi)\), \(f'=O(1)\) there and a cutoff of width \(\eta\) has derivative \(O(1/\eta)\). Equivalently the original mechanical form converges there since the cut fields and their material derivatives stay bounded for fixed \(m,\alpha\). Conjugation takes care of opposite orders. Time Plancherel, angular Parseval, dilation of a negative harmonic test, and the extension of a two-zero Jacobi field by zero are as in [19-caps](19-caps.md). The closed surface index implication used there gives bounded gaps once one test is negative.

For untwisted data (1) increases with \(m\) for the same \(f\). On a twisted torus with a zero of \(w\), take \(|f|\) and cut it off at that zero, using the same width convention. The new derivative cost tends to zero there by \(w=O(\eta)\) and boundedness of \(f\). The cut profile can be extended with any phase across that seam, and smooth approximation in \(H^1\) is permitted. This proves reduction to order one for these frequencies.

In the remaining case let \(d\tau=dr/\phi\). For any order \(m\) replace \(f\) by \(|f|e^{i\beta\tau/L}\) at order \(j\), with \(\beta\) the least absolute representative of \(j\Theta\) modulo \(2\pi\). Since \(|\partial_r |f||\le |f'|\) almost everywhere, the new derivative cost increases by at most
\(\int (w^2/\phi)\beta^2 |f|^2/L^2\,dr\). This proves (2) by taking a minimizing \(j\), again allowing smooth approximation. Partition the angle circle into \(M\) equal arcs and compare the \(M+1\) multiples of \(\Theta\) from zero through \(M\Theta\). Some \(1\le j\le M\) has distance at most \(2\pi/M\), giving the asserted growth by \(M=\lceil L^{-1/2}\rceil\).

## Sharpness and change under twisting

For every integer \(N\ge2\) there are data with \(\Theta=2\pi/N\) and \(L\asymp N^{-2}\) whose **least** order giving negative index is \(N\), with positive \(B\). The same data with \(\Theta=2\pi/(2N)\) have no conjugate times. Both flows have everywhere positive angular speed. They lift to identical fields and metrics on a common finite cover.

Set \(r=\ell x\), \(0\le x\le 2\pi\), with \(\ell>0\) to be chosen. Dots denote \(x\)-derivatives. Let
\[
 U=\cos x,\quad p=\tfrac12(\cos x-\cos 2x)+\tfrac18\cos4x,\qquad
 h=2\ddot p=-U+4(\cos2x-\cos4x),
\]
\[
 \Omega=1+\delta U,\qquad
 P=-U/2+\varepsilon p,\qquad \phi=1+\delta P.
\]
Take small \(\varepsilon>0\) and \(0<\delta\le\varepsilon^2\). The pressure period is zero by reflection. Integrating \(B\) by parts gives
\[
 \ell B/\delta^2
 =\int_0^{2\pi}(-2\dot P\dot U-4\dot P^2)dx+O(\delta)
 =\varepsilon\int_0^{2\pi} \dot U^2dx+O(\varepsilon^2)>0.
\]
For (1) put \(s=(\alpha-1)/\delta,\ g=(U-s)f\). Integration by parts gives the exact formula
\[
 \frac{\ell J_{m,\alpha}(f)}{\delta^2}
 =\int_0^{2\pi}\left[
 \phi|\dot g|^2+\left(\frac{m^2\ell^2}{\phi}+
 \frac{H}{U-s}\right)|g|^2\right]dx,\qquad
 H=(\phi\dot U)^{\cdot}+2(\dot P\Omega)^{\cdot}
   =\varepsilon h+O(\delta).\tag{3}
\]
At zeros of \(U-s\) this is read with \(|g|^2/(U-s)=(U-s)|f|^2\). All error bounds are uniform in the period scale and \(N\).

For \(-1\le s\le1\), let \(d(x)\) denote circle distance to the nearer root of \(U=s\). Then \(|U-s|\ge 2d(x)^2/\pi^2\) by factoring the cosine difference into the two half-angle sines. On each half of an arc between roots the inequality \(\int|g|^2/d^2\le4\int|\dot g|^2\) follows by integration by parts from the adjacent zero, dropping the nonpositive end term. This includes a double root. Thus the last potential costs at most \(C\varepsilon\int|\dot g|^2\), and (3) is nonnegative.

For \(|s|>1\) one has \(H/(U-s)\ge-C\varepsilon\) uniformly. Indeed \(h(0)=-1,\ h(\pi)=1\), so a possible small denominator near either extreme gives nonnegative sign, and elsewhere the adverse denominator is bounded away from zero. For a nontrivial phase at either of the proposed twists,
\[
 \int|\dot g|^2\ge(2N)^{-2}\int|g|^2
\]
by the shifted Fourier series. Hence \(\varepsilon=c/N^2,\ \delta=\varepsilon^2\), with a sufficiently small absolute \(c>0\), ensures nonnegativity for every nontrivial phase.

For periodic \(g\) and \(|s|>1\), let
\[
 A=\sup_{s,g\ne0}
 \frac{-\int(\phi|\dot g|^2+H|g|^2/(U-s))\,dx}
      {\int |g|^2/\phi\,dx},
\]
using smooth periodic \(g\). Then \(A\le C\varepsilon\) and \(A\ge c_0\varepsilon>0\) for an absolute \(c_0\). In fact take \(g=1,\ s=5/4\). The circular mean of \(h/(5/4-U)\) is \(1/3\), from the geometric series giving mean \((4/3)2^{-k}\) for \(\cos(kx)/(5/4-U)\), \(k\ge0\). Now set \(\ell=2\sqrt A/(3N)\). A periodic order gives a negative test exactly when \(m^2\ell^2<A\), since \(f=g/(U-s)\) is smooth for these exterior frequencies. The first periodic orders at the two twists are respectively \(N\) and \(2N\), on opposite sides of this threshold. Finally \(L=\ell\int dx/\phi\asymp N^{-2}\). Taking the transverse period \(2N\) times as long kills both twists and proves the common-cover statement.

## Prescribing the least degree of a cover with conjugacy

For every integer \(k\ge2\) one can choose a single smooth steady flow on a Riemannian torus for which **every connected cover of degree below \(k\)** has no conjugate times along the lifted flow, but a cyclic cover of degree \(k\) has bounded gaps. The metrics are always pulled back. This follows by keeping the same functions in (3), now with
\[
 \Theta=2\pi/k,\qquad \varepsilon=c/k^4,\qquad
 \delta=\varepsilon^2,\qquad
 \ell=\frac{\sqrt A}{1+1/(2k)} .
\]
The \(k\)-fold transverse cover with angle period \(2\pi\) admits the negative order-one test by repeating a single-row periodic profile: \(e^{ik\Theta}=1,\ \ell^2<A\).

Any connected degree-\(d\) torus cover corresponds to a subgroup of index \(d\) in the lattice. It contains \(d\) times the lattice since the quotient has order \(d\). It therefore suffices for each \(1\le d<k\) to prove nonnegativity on the cover with both periods multiplied by \(d\), since lifting a negative test multiplies its index by the covering degree. There the flux coefficient is still positive. Angular orders have the form \(m=p/d,\ p\) a positive integer. Formula (3) still holds up to the positive angular normalization, now over \(0\le x\le2\pi d\), with total transverse phase \(e^{ip\Theta}\). The interior-frequency Hardy proof is identical on repeated arcs. For exterior frequencies, if the phase is nontrivial, the shifted derivative spectral gap is at least \(1/(dk)^2\ge1/k^4\), sufficient for small absolute \(c\). If the phase is trivial, \(m\ge k/d>1+1/(2k)\). The periodic Rayleigh bound \(A\) applies also on the longer interval: replace \(g\) by the single-period function
\[
 G(x)=\left(\sum_{j=0}^{d-1}|g(x+2\pi j)|^2\right)^{1/2}.
\]
All terms without derivatives are preserved after summation, and \(|\dot G|^2\le\sum_j|\dot g(x+2\pi j)|^2\) almost everywhere. Smooth approximation on the circle suffices since \(s\) is fixed outside the range. Thus \(m^2\ell^2>A\) precludes negativity here too. This exhausts all the lower degree covers, including those whose defining sublattice mixes the two directions.

## Simultaneous test for all finite covers

There is also a twist-independent criterion for absence on *every* finite cover of a given rotational torus. In addition to \(B\ge0\) require (1) at formal \(m=0\), for **periodic** smooth \(f\) and all real \(\alpha\). This order here means deletion of the angular penalty, distinct from the physical mean-flow test.

Sufficiency follows on the covers with both periods multiplied by \(d\) as above, by folding the modulus of the array of \(d\) values to a periodic single-row function as for \(G\). This works for \(f\) itself at every phase and every frequency, with the derivative cost weighted by \(\phi w^2\). Necessity for \(B\) follows on the base. If the deleted-penalty test is negative, on the degree-\(d\) angular cover take \(m=1/d\) and multiply that negative periodic profile by \(e^{i\Theta r/(dD)}\). Its phase is the required \(e^{im\Theta}\), and its (1) tends to the strictly negative value. Thus all sufficiently large angular covers have conjugate times if the simultaneous test fails.

Here is a local sufficient condition. Use \(\tau\) as in (2), a subscript for \(\tau\)-derivative, and put \(b=\Omega(\log\phi)_\tau\), \(V=-2b\Omega_\tau-4b^2\). Then \(B=\int V\,d\tau\) and
\[
 J_{m,\alpha}(f)=\int\left(
 |w f_\tau-2bf|^2+(V+m^2w^2)|f|^2
 \right)d\tau
\]
by integration by parts. Thus \(V\ge0\) suffices on every cover. For instance on any such torus with nonconstant \(\phi\) use \(\Omega=\phi^{-a}\), \(a>2\). The pressure is single valued as a function of \(\phi\). Then \(V=2(a-2)b^2\), and the flow has nonzero vorticity somewhere since \((\phi^2\Omega)'\) is not identically zero. It has positive curvature directions by the nonseparating condition in [16-surface](16-surface.md), despite the absence of conjugate times on all covers.

This class admits a converse. For the power family on a nonconstant \(\phi\), \(a<2\) gives \(B<0\) already on the base, whereas \(a=2\) gives \(V=0\). More generally a smooth prescription \(\Omega=F(\phi)\), \(F:(0,\infty)\to\mathbb R\), excludes conjugacy on every rotational torus exactly when \(z^4 F(z)^2\) is nonincreasing. Indeed
\[
 V=-\phi_\tau^2\,\phi^{-5}
 \left.\frac{d}{dz}\big(z^4 F(z)^2\big)\right|_{z=\phi}.
\]
If the derivative is positive anywhere, choose a nonconstant periodic \(\phi\) with range inside a small interval of positivity to get \(B<0\). The pressure period always vanishes for these prescriptions.

The same prescription therefore characterizes universal absence on the larger class of closed oriented surfaces with trajectory-wise constant speed and normalized angular speed magnitude \(|F(\phi)|\) in each periodic regular component. Here \(2\pi\phi\) is the row length. Necessity follows on tori. For sufficiency use the component structure of [19-curvature](19-curvature.md), ignoring the parallel case which already has no conjugate times. A pole of a moving component is impossible under the monotonicity condition: smoothness would keep \(\Omega\) bounded as \(\phi\to0\), forcing \(z^4F(z)^2=0\) on the whole attained range. At any other endpoint \(\Omega\to0\), and on the completed cylinder the smooth extension makes all boundary terms involving \(b\) vanish. Thus the same square and mean estimate apply without imposing any condition on boundary traces, just as in [19-hyperbolic](19-hyperbolic.md). The complement of the regular set contributes nonnegatively since \(\nabla X=0\) almost everywhere on \(\{X=0\}\) by differentiability at density points, and hence \(\nabla^2P=0\) there almost everywhere by the Euler equation. Sum using the original integrable mechanical form before componentwise integrations. No assumptions on how the stagnant boundaries meet are needed.
