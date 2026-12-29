# [1970-6](../../../catalog/1970/1970-6.json) · Open sets with both behaviors on positively curved spheres

29 December 2026. Candidate theorem. There is a nonempty \(C^\infty\)-open set of smooth Riemannian metrics of strictly positive curvature on the sphere, **each** admitting two smooth stationary Euler fields as follows.

* One has no conjugate times. Its index dominates a positive constant times the squared spacetime \(L^2\) norm of the linearized velocity \(Y_t+[X,Y]\) on all compact temporal tests, **uniformly in the duration**.
* The other has bounded gaps between positive times conjugate to zero.
* Both have nonconstant orbit speed on some regular orbits and a stream with exactly two critical points, both Morse. Both behaviors persist under small perturbations of the pair (metric, field) within smooth steady Euler pairs. Both streams can be chosen real analytic on every real analytic metric in the open set.

For any fixed \(\alpha<1,\ 1\le p<\infty\) one can find such open sets inside each \(C^{1,\alpha}\cap W^{2,p}\) neighborhood of the round metric. We do not obtain \(C^2\) proximity. In particular no statement of absence on the round metric follows. For each open set the fields may be obtained by solving **two fixed scalar stream-vorticity laws**, one for each behavior.

The proof modifies the example in [19-positive](19-positive.md) at second order. The earlier borderline example itself is unstable in a sense explained at the end. We use the common family and second-flow proof in [19-near-round](19-near-round.md).

## The metrics and a choice of strict margin

Retain \(j=1,\lambda=4\) or any sufficiently large fixed \(j\) with sufficiently large fixed \(\lambda=\lambda_j\) in 19-near-round. In particular \(K_0=-R''/2,\ a=R(0)\le 1,\ \Omega=e^{-\lambda s^2}\), and \(F,G\) are the angular amplitudes of that note. Write \(p_0=1-s^2\). Replace \(R\) in the metric by
\[
                 R_\delta=R-\delta p_0^2,\qquad \delta=\epsilon^2/16
\]
for sufficiently small nonzero \(\epsilon\). Precisely,
\[
 \begin{split}
 U_\epsilon&=\epsilon F\cos 2\theta+\epsilon^2 G\cos4\theta,\qquad
 A=R_\delta+U_\epsilon,\\
 (B_\epsilon)_\theta&=(\Omega U_\epsilon)'/\Omega,\qquad
         \langle B_\epsilon\rangle=0,\qquad
 g=\frac{1+B_\epsilon^2}{A}\,ds^2+2B_\epsilon ds\,d\theta+
                                                 A\,d\theta^2 .
 \end{split}                                                        \tag{1}
\]
The prime is the \(s\) derivative. This is a real analytic metric with area \(ds\,d\theta\), by the same endpoint divisions since \(p_0^2\) vanishes to order two. Its first steady velocity is \(-\Omega\partial_\theta\), stream \(H=-\int_0^s\Omega\), vorticity \(-(R_\delta\Omega)'\). Its speed varies on all nonpolar circles except the equator. The curvature expansion becomes
\[
 K=c_j j s^2+\left(\frac1{4a}-\frac18\right)\epsilon^2+
                                       O((|s|+|\epsilon|)^3).
\]
Indeed the additional term is the first variation in \(\delta\) of the rotational curvature, namely \(\delta (p_0^2)''/2\), which equals \(-2\delta\) at the origin. Thus \(K>0\) by this expansion and smooth convergence off the equator.

## Coordinates of nearby steady pairs

For the index argument we normalize total area to \(4\pi\) by constant scaling of the metric; this does not change the connection or the time parameter of the group geodesic, and scales the two sides of the index estimate equally. The stream is normalized with the rescaled area form. On a nearby smooth steady pair one has coordinates, depending continuously in the smooth topology at the reference pair (1), in which
\[
     dA_{\rm area}=ds\,d\theta,\quad X=-\widetilde\Omega(s)\partial_\theta,
 \quad g=\widetilde C\,ds^2+2\widetilde B\,ds\,d\theta+
          \widetilde A\,d\theta^2,\quad r(s)=\langle\widetilde A\rangle.
\]
The vorticity is \(-(r\widetilde\Omega)'\) by stationarity and angular averaging. For each sufficiently small \(\eta>0\), take the neighborhood so small that
\[
 \begin{split}
 &\|r-R_\delta\|_{C^3[-1,1]}+
       \|\widetilde\Omega-\Omega\|_{C^3[-1,1]}\le\eta ,\\
 &|\widetilde A-r-U_\epsilon|\lesssim\eta r,\quad
 |\widetilde B-B_\epsilon|\lesssim\eta,\quad
 |\widetilde C-1/r|\lesssim |\epsilon|+\eta/r .                   \tag{2}
 \end{split}
\]
The constants here and below may depend on \(j,\lambda\), independent of the small \(\epsilon,\eta\), the mode and the temporal frequency. We can first choose \(\epsilon\) and then take \(\eta\) arbitrarily small depending on \(\epsilon\).

Here are details of the coordinate choice. The stream is recovered continuously up to constants by integrating the area contraction. Take \(s\) to be the superlevel area divided by \(2\pi\) minus one; for the reference this agrees with its original \(s\). The two poles persist, with no other critical points. On a compact interior cylinder use the implicit function theorem to parametrize each level as a graph over the old angle. Normalize angle by integrating the area density, which has angular mean one in the new area variable. The \(s\)-dependence and continuity of these coordinates follow locally by smooth graph dependence and integration, including for the superlevel areas by use of a fixed cap away from the varying boundary.

Near either pole choose Cartesian coordinates centered at the varying point in a fixed smooth chart that for the reference uses the usual polar area radius \(\sqrt{2(1-|s|)}\). Taylor's integral formula gives the absolute stream difference from the pole as a positive definite quadratic form on the radius vector with smoothly varying matrix. Multiplication by its positive square root gives Morse coordinates varying continuously, radial at the reference. In Morse polar variables \((u,\gamma)\) let the positive area density relative to \(u\,du\,d\gamma\) be \(\rho\), with rotational mean \(\rho_0\). Use area radius \((2\int_0^u t\rho_0(t)dt)^{1/2}\) and angle \(\gamma+\partial_\gamma^{-1}(\rho/\rho_0-1)\) with mean-zero inverse. These are smooth Cartesian changes at the origin: the inverse derivative on mean-zero functions is convolution against an integrable kernel of rotations, and the radial multiplier is smooth and nonzero. Radial smooth means are smooth functions of squared radius, continuously in smooth norms by even Taylor division. Choose angular orientation matching the reference. On overlaps the angles differ by a rotation depending smoothly on \(s\), near zero angle, so interpolate the shifts on fixed compact collars. The resulting map tends to identity in smooth spherical charts. This gives (2) using \(|\partial_s|\lesssim p_0^{-1/2},\ |\partial_\theta|\lesssim p_0^{1/2}\) in the fixed round metric, the pole orders in (1), and smoothness of the rotational average of \(|\partial_\theta|^2_g\). In particular \(r\asymp p_0\).

## Controlling the whole radial derivative

Use the temporal index formula (5) and Fourier conventions of 19-positive, first on the finite sums supported away from poles for nonzero angular orders. At frequency \(\omega\), write \(h=i\omega f-\widetilde\Omega f_\theta\). Compare to the artificial rotational metric with coefficients \(r,0,1/r\) and the same velocity. Only the gradient part changes, since the vorticity is fixed. We need no smooth extension of this auxiliary metric at the poles.

For nonzero order \(m\), put
\[
  w=\widetilde\Omega-\omega/m,\qquad f_m=\sqrt r\,\chi/m,\qquad
  E_m=\int w^2(r^2|\chi'|^2+m^2|\chi|^2)\,ds.
\]
Then \(h_m=-i\sqrt r\,w\chi\); for order zero put \(E_0=\int r|h'_0|^2\). Write \(t\) for the unique maximum point of \(\widetilde\Omega\), \(z=s-t\), so \(|t|\lesssim\eta\), \(-w'=\kappa(s)z\) with \(\kappa\) bounded above and bounded away from zero. Set
\[
     J_k=\int z^k r^2|\chi|^2\,ds,\qquad k=2,4 .
\]
Uniformly,
\[
       J_4\lesssim E_m,\qquad J_2\lesssim E_m
       \quad\text{for the second bound except possibly when }
       0<\widetilde\Omega(t)-\omega/m<1/(10m^2).                  \tag{3}
\]
Indeed the proof of (7) in 19-positive integrates against \(z^3r^2 w'\) for \(J_4\). For \(J_2\), if \(\omega/m\ge\widetilde\Omega(t)\) use \(|w|\gtrsim z^2\) and integrate \((z^3)'/3\); otherwise use a ramp between \(cd/2\) and \(cd\) in \(|z|\), \(d=\min(1,\sqrt{\widetilde\Omega(t)-\omega/m})\), choosing \(c>0\) small so \(w\ge d^2/2\) on the central interval. The proof uses only bounded \(r,r'\), vanishing endpoint factors, \(|z|\lesssim1\) and \(d^{-1}\lesssim |m|\) outside the stated exception. At most one order is exceptional since \(\widetilde\Omega(t)\) is close to one.

Keep \(b=K_0/(2\lambda s)\) of 19-near-round, so that \(R''\Omega=2b\Omega'\). Write
\[
             e=r''\widetilde\Omega-2b\widetilde\Omega'
                   =\delta(4-12s^2)\Omega+O_{C^1}(\eta).
\]
As in that note the rotational form in this order is
\[
 \int w^2\left[
      |r\chi'-b\chi|^2+
      \big(m^2-Q^2-rQ'\big)|\chi|^2\right]ds
                +\int re w|\chi|^2 ds,\qquad Q=r'/2+b .
\]
The first integral dominates \(c E_m\) for some fixed \(c>0\) by the strict bracket bound there and small \(C^2\) perturbation. The second, despite both signs of \(w\), supplies an additional lower bound
\[
                  c_1\delta J_2-C_1\delta E_m                      \tag{4}
\]
for fixed \(c_1,C_1>0\) if \(\eta\) is sufficiently small relative to \(\delta\).

To see this take a nonnegative smooth cutoff \(\gamma\) supported in \(|s|<1/4\), equal to one on \(|s|\le1/8\). Off the latter region \(|z|\) is bounded below, so (3) and Cauchy bound the absolute contribution with \(1-\gamma\) by \(C\delta E_m\). Write \(L=\gamma r e\). This is nonnegative, \(L\gtrsim\delta\) on the central interval and \(\|L\|_{C^1}\lesssim\delta\). Integrating \((zw)'=w-\kappa z^2\) gives
\[
 \int Lw|\chi|^2
   =\int L\kappa z^2|\chi|^2
         -\int z w(L'|\chi|^2+2L\operatorname{Re}\chi'\bar\chi).
\]
The last integral costs at most \(C\delta\sqrt{J_2 E_m}\) since \(r\) stays positive there. The first controls \(c\delta J_2\) up to \(O(\delta E_m)\) by (3) off the central interval. This proves (4) by Young's inequality.

Let \(E=\sum E_m\), \(J=\sum_{m\ne0}J_2\). The comparison form therefore controls \(c_2(E+\delta J)\). Also
\[
             \int\left\langle r|h_s|^2+r^{-1}|h_\theta|^2\right\rangle ds
                      \lesssim E+J .                                \tag{5}
\]
This follows by differentiating \(h_m\), using bounded \(r',\kappa\). The contribution of the errors in (2) involving \(\eta\) is \(O(\eta(E+J))\) by Cauchy. The term \(O(|\epsilon|)\) in the last estimate of (2) costs \(O(|\epsilon| E)\) directly.

For clarity the remaining errors from \(U_\epsilon,B_\epsilon\) cost
\[
            O\big(|\epsilon| E+|\epsilon|\,|t|\sqrt{E(E+J)}\big).
\]
Indeed split \(h=h_*+h_o\) into the one possible exception and all ordinary orders. The ordinary full gradient in (5) costs \(O(E)\) by (3), and the exceptional gradient with \(z\) on the radial derivative costs \(O(E)\) by \(J_4\lesssim E_m\). Both exceptional diagonal perturbations vanish by angular mean. For \(U_\epsilon\) use \(|U_\epsilon|\lesssim|\epsilon|(|z|+|t|)r\) on the cross term. For the mixed term with the exceptional radial derivative integrate by parts as at the end of 19-positive, using \(|B_\epsilon|+|\partial_\theta B_\epsilon|\lesssim|\epsilon|r,\ |\partial_s B_\epsilon|\lesssim|\epsilon|\), and the estimates of \(h_*,\partial_\theta h_*\) without radial derivatives.

Take \(|\epsilon|>0\) sufficiently small and then \(\eta\) sufficiently small relative to \(\delta\). We have obtained
\[
                       I(f)\gtrsim E+\delta J\gtrsim
                 \delta\int\langle |dh|_g^2\rangle ds               \tag{6}
\]
at **every temporal frequency**. The angular truncation, pole cutoff and Plancherel proof of 19-positive applies. The right side of (6) then represents the squared spacetime norm of \(Y_t+[X,Y]\) up to the factor of \(2\pi\) and \(\delta\). The inequality also passes to endpoint-zero fields extended by zero, by smoothing in time. Thus a two-zero Jacobi field would satisfy the homogeneous transport equation with zero initial data and vanish identically. This proves the claimed open property among steady pairs.

## Projecting to an open set of metrics

In (1) use the first prescribed law
\[
                  \mathscr F_\delta(H(s))=-(R_\delta\Omega)'(s),
                   \qquad H(s)=-\int_0^s\Omega(v)\,dv .
\]
This is analytic on a neighborhood of the stream range since \(\Omega>0\) up to both ends. At \(\epsilon=\delta=0\) the negative of the linearization of \(\Delta_g h=\mathscr F_\delta(h)\) at \(H\) is
\[
                  \mathcal L=-\Delta_{g_0}+(R\Omega)''/\Omega .
\]
For nonzero angular orders the form is strictly positive: take \(\omega=0\) in the unperturbed index, with \(h_m\) there an arbitrary smooth nonzero-order output since division by \(-im\Omega\) is smooth. This gives exactly the form of \(\mathcal L\), and (6) of 19-positive as generalized in 19-near-round excludes its kernel.

In order zero, the trial \(\Omega\) has strictly negative form since
\[
 \int\Omega\,\mathcal L\Omega\,ds
       =\int \Omega^2(R''+R'\Omega'/\Omega)\,ds
       =\tfrac12\int R''\Omega^2\,ds+\tfrac12[R'\Omega^2]_{-1}^1<0 .
\]
On functions vanishing at \(s=0\) the form is positive. Indeed on each open half interval the positive function \(|s|\Omega\) has
\[
     \frac{\mathcal L(|s|\Omega)}{|s|\Omega}
        =R''-R'/s+2\lambda(2R-sR')>0 .
\]
For \(j=1,\lambda=4\) this is \(8-4s^2+8s^4\); in general \(2R-sR'\) is strictly positive on the whole closed interval and we take \(\lambda\) sufficiently large. The ordinary ground-state square on each half proves the claim for smooth functions vanishing at zero, since the boundary term vanishes by this zero and by \(R(\pm1)=0\). A radial kernel would supply with the negative direction a two-dimensional nonpositive space, impossible by the codimension-one bound.

By elliptic Fredholm theory and regularity this gives an isomorphism \(C^{2,\alpha}\to C^{0,\alpha}\) for \(0<\alpha<1\). It persists for the equation at (1) and small \(\epsilon\) by operator continuity. Once \(\epsilon\) has been fixed, keep its law fixed too. The implicit function theorem gives for every nearby metric a solution depending continuously in \(C^{2,\alpha}\), and continuously in smooth norms for smooth convergence of metrics by elliptic bootstrap. Hence the resulting steady pairs lie in (6)'s neighborhood on an open set of metrics. The same argument with \(\Delta_g h=R'(h)\), using the second-flow proof in 19-near-round, supplies the other velocity on a possibly smaller open set. In particular the strict compact negative test there persists under the change at order \(\epsilon^2\) and all nearby perturbations of the steady pair. The fixed-start negative-test argument gives bounded gaps. Analytic regularity for both equations under an analytic metric follows as in that note by translation of local coordinates and the implicit function theorem.

At (1) the first-order curvature test with \(dK\wedge d|\nabla K|^2\) of 19-near-round is unchanged by the second-order modification. Thus the reference metric has no local nonzero Killing field, ensuring the second velocity also has speed varying on some orbit by [19-curvature](19-curvature.md). Nonvanishing of \(X(|X|^2)\) somewhere, for each field, and the Morse conditions persist in a smaller open set. The proximity assertion follows by the same diagonal choice of \(j,\epsilon\) as in 19-near-round, shrinking the open sets around their reference metrics.

## The borderline examples are unstable with fixed vorticity

For contrast return to (1) with \(\delta=0\), retaining the small nonzero angular perturbation. Keep the area, velocity **and vorticity** fixed, allowing arbitrary smooth metric changes satisfying those constraints. These force \(\langle\widetilde A\rangle=R\) since \((\Omega\langle\widetilde A\rangle)'=(\Omega R)'\) and the endpoint values vanish. At the fastest equator, \(R''(0)=0,\ \Omega'(0)=0\), and thus the ratio \(c\) of [19-circle](19-circle.md) is \(2R(0)\). If speed on that circle varies, strict arithmetic-harmonic mean gives
\[
              c>\frac{2}{\langle1/\widetilde A(0,\cdot)\rangle}
                      \ \ge\ \Gamma .
\]
Hence arbitrarily small equatorial collars support negative tests and conjugate times have bounded gaps. Such speed variation is open and dense in this fixed-data metric class. To see density add a small multiple of \(p_0^6\cos2\theta\) to \(\widetilde A\), a corresponding multiple of \((\partial_s-2\lambda s)(p_0^6)\sin(2\theta)/2\) to \(\widetilde B\), and determine \(\widetilde C\) by the area constraint, **using a smooth cutoff in the added angular amplitude supported near zero before differentiation** for general smooth metrics. This leaves the constraints unchanged and avoids the poles. For the specific analytic reference metric no cutoff is needed by the endpoint divisions in 19-positive. In particular there are analytic examples on either side with the same velocity and vorticity and with strictly positive curvature. The open sets proved above use \(\delta>0\), so this instability concerns different reference data.

