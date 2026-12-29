# [1970-6](../../../catalog/1970/1970-6.json) · A conformal dichotomy for an annulus of moving fluid

29 December 2026. Candidate proof extending the example in [16-surface](16-surface.md). Let a smooth Riemannian two-sphere consist of a Euclidean annulus \(1\le r\le R\) and smooth disk caps on both sides. Write \(z=r e^{i\theta}\) in the annulus. Use a smooth steady field \(X=-\Omega(r)\partial_\theta\) on it, extended smoothly by zero on the caps. Its pressure has \(P'=r\Omega^2\) on the annulus and is constant on each cap. Call a cap *matched* if it has a conformal parametrization by the unit disk in which its boundary coordinate is exactly \(e^{i\theta}\) (allow orientation reversal on the outer cap). Rotational caps are matched by integrating the conformal radial coordinate. A divergent conformal length at a smooth pole gives the disk center.

* For matched outer cap and one-signed \(\Omega\), there are **no conjugate times**, whatever the inner metric.
* If \(\Omega\) takes both signs, there are **no conjugate times if and only if the inner cap is matched**, with no restriction on the outer metric. In the unmatched case positive times conjugate to zero have bounded gaps.

One can include an initial stationary Euclidean subannulus in the inner cap. For the second assertion this does not alter matching. Indeed a boundary-matching conformal coordinate equals the ordinary scaled coordinate on any such subannulus by holomorphic uniqueness (or reflection across the circle), and conversely a matching coordinate extends across that subannulus by the ordinary coordinate after rescaling.

## Harmonic index

On the sphere a divergence-free field has a global stream. For temporal frequency \(\omega\), let its complex stream be \(f\), with annular coefficients \(f_m(r)\) for \(e^{im\theta}\), and denote the traces by \(a_m=f_m(1)\), \(b_m=f_m(R)\). On each cap the material index is \(\omega^2\int|\nabla f|^2\). On the annulus the mean gives nonnegative cost \(2\pi\omega^2\int r|f_0'|^2 dr\). For \(m\ne0\) the contribution divided by \(2\pi\) is
\[
 \int_1^R(\omega-m\Omega)^2
 \left(r|f_m'-f_m/r|^2+(m^2-1)|f_m|^2/r\right)dr
 +\omega^2(|b_m|^2-|a_m|^2).\tag{1}
\]
This is the annular square in [19-curvature](19-curvature.md) with \(g=i\omega f\), using the material second variation. There is no division by angular speed. Smooth streams suffice, and the formula extends by continuity to spatial \(H^1\) streams of finitely many annular harmonics that are merely piecewise smooth with matching value traces, by smoothing in collars. In that approximation the time frequency and finite mode set are fixed. In particular a derivative jump at the inner boundary does not require matching normal derivatives in the construction.

For a negative harmonic index, temporal dilation and the fixed-initial-point argument apply as in [16-surface](16-surface.md). Conversely nonnegativity at every frequency implies nonnegativity of the index for every smooth fixed-endpoint field by Plancherel after zero extension. A Jacobi field with two zeros could be continued by zero on each side of that interval, yielding a piecewise smooth field with zero index on a longer interval. The piecewise version follows by approximation in the time Sobolev norm or directly by Plancherel. Polarization of a nonnegative form forces zero index pairing against every smooth interior test. Integration by parts in the Jacobi equation makes this pairing the endpoint velocity pairing at the two breaks, with opposite signs. Tests supported near just one break would force zero covariant velocity there, contradicting uniqueness for a nonzero field. Thus nonnegativity on all intervals really excludes conjugate times.

## The two nonnegative cases

On a matched cap the Dirichlet energy divided by \(2\pi\) is bounded below by \(\sum |m||a_m|^2\) or \(\sum |m||b_m|^2\), by conformal invariance and harmonic Fourier extension on the disk. If the inner cap is matched this alone pays all negative boundary terms, for arbitrary \(\Omega\).

On any inner cap there is a weaker signed bound
\[
 (2\pi)^{-1}\int |\nabla f|^2\ge \sum m|a_m|^2.
\]
Indeed for \(f=u+iv\) argue pointwise by \(|du|^2+|dv|^2\ge 2*(du\wedge dv)\), then integrate \(u\,dv-v\,du\) on the positively oriented boundary. Suppose \(\Omega\ge0\), \(\omega\ge0\), which suffices in the one-signed case by flow reversal and complex conjugation. For \(m>0\) the signed inner contribution pays the whole negative charge in (1). For \(m<0\) the weight \((\omega-m\Omega)^2\) is at least \(\omega^2\). With that smaller weight, expansion of the square plus the boundary term gives the Euclidean energy
\[
 \omega^2\int_1^R (r|f_m'|^2+m^2 |f_m|^2/r)dr
 \ \ge\ \omega^2|m|(|a_m|^2-|b_m|^2)
\]
by completing a square. This pays the adverse signed inner term and the remaining deficit is paid by the matched outer cap. This proves the first assertion.

## An exterior Laurent expansion

Glue a Euclidean exterior \(|z|\ge1\) to the given inner cap and adjoin the point at infinity with chart \(1/z\). This is a smooth conformal sphere: the metric of the actual annulus agrees along the cap boundary to all orders and one can multiply the exterior metric by a positive conformal factor equal to \(|z|^{-4}\) near infinity. The uniformization theorem for a smooth genus-zero Riemann surface gives a global conformal coordinate with its single simple pole at infinity. After affine normalization its complex conjugate \(F\) has Laurent expansion
\[
 F=\bar z+\sum_{n\ge1} c_n\bar z^{-n}
 \quad (|z|>1).
\]
Equivalently one can construct the coordinate directly. Cut off \(z\) near infinity, keeping it equal to \(z\) there. Its Laplacian away from infinity is smooth compactly supported with total integral zero by the zero flux of \(z\) through a large circle. Solve the smooth mean-zero Poisson equation on the compact sphere and subtract that solution. This gives a complex harmonic function off infinity with the given principal part. Its antiholomorphic differential is a closed antiholomorphic one-form which extends across infinity, since the subtracted solution is smooth harmonic there. On a sphere every such one-form is exact and its primitive harmonic, hence constant. Thus the constructed function is meromorphic with a single simple pole and therefore degree one. After subtracting its constant term and conjugating, one obtains the same \(F\).

The boundary coefficients decay rapidly by smoothness, so the trace is
\(e^{-i\theta}+\sum_{n\ge1}c_n e^{in\theta}\). Antiholomorphicity gives equality for the *opposite* signed area bound:
\[
 (2\pi)^{-1}\int_{\rm inner}|\nabla F|^2=1-\sum_{n\ge1} n|c_n|^2.
\]
If all \(c_n=0\), the degree-one coordinate restricts to a conformal disk parametrization with exactly the prescribed boundary values. Thus an unmatched inner cap gives strict deficit
\[
 (2\pi)^{-1}\int_{\rm inner}|\nabla F|^2-
  \left(1+\sum |c_n|^2\right)
 =-\sum(n+1)|c_n|^2<0.\tag{2}
\]
Fix a sufficiently large finite truncation to retain a strict deficit. On the inner cap correct \(F\) to have this truncated trace by subtracting its trace tail times a fixed smooth collar cutoff in a product collar. The correction tends to zero in \(H^1\). Subtract the same tail in the boundary expression.

## Two signs give independent resonant cutoffs

Assume both signs occur and the moving region comes arbitrarily close to \(r=1\) after absorbing any initial zero interval and rescaling lengths. Choose \(r_j\downarrow1\) with \(\omega_j=|\Omega(r_j)|>0\) and \(|\Omega|\le\omega_j\) on \([1,r_j]\), by taking maxima on shrinking intervals. Then \(\omega_j\to0\). Pass to a subsequence and reverse the flow if needed so \(\Omega(r_j)=\omega_j\). This does not require a one-sided fixed sign near the inner cap.

At frequency \(\omega_j\), for every retained positive order \(m\) use
\[
 f_m(r)=c_m r\,\chi_m(r),
\]
cutting from one to zero in a small neighborhood of the first radius with \(\Omega=\omega_j/m\), at most \(r_j\). For order \(-1\) use \(f_{-1}=r\chi_{-1}\) cutting at any radius where \(\Omega=-\omega_j\), which exists for large \(j\). All profiles vanish near the outer cap. For fixed \(j\) take the cutoff widths to zero. Each derivative contribution to (1) tends to zero by Lipschitz vanishing of its frequency factor. For \(-1\) there is no other integral. For positive \(m\) the remaining integral divided by \(\omega_j^2\) is bounded in the limit by
\[
 (1+m)^2(m^2-1)|c_m|^2\int_1^{r_j}r\,dr,
\]
which tends to zero for the fixed finite set. Thus the harmonic index divided by \(2\pi\omega_j^2\) tends in the iterated limit to the strictly negative truncated version of (2). Freeze first a sufficiently large \(j\), then sufficiently narrow cutoffs, and finally smooth any derivative jumps at the seam. This proves bounded gaps and finishes the dichotomy.

For instance the anisotropic cap \(dx^2+\eta(r)^2dy^2\) of [16-surface](16-surface.md), with \(0<\eta\le1\) and strict inequality on some open set, is unmatched. The trace \(\cos\theta\) extends by \(x\) at energy strictly below the matched minimum \(\pi\). With a matched outer cap the same metric thus admits a one-signed vortex having a positive curvature direction but no conjugate times, and a two-signed vortex having conjugate times. Hand proof. The one-signed case for two simultaneously unmatched caps is not classified here.

## Both caps unmatched, but no conjugate times

Take caps with boundary parametrizations \(e^{i\theta}+c e^{-i\theta}\) and \(e^{-i\theta}+d e^{i\theta}\) in their respective oriented conformal coordinates, where \(0<c,d<1\). These are ellipses with prescribed parametrization, each unmatched. Indeed the boundary Fourier coefficient of the wrong sign on a matched disk would have to vanish for a holomorphic coordinate. Such metrics exist by taking the filled ellipse and extending the holomorphic parametrization \(z+c/z\) a little way inward in a collar of the unit circle, then conformally scaling the Euclidean metric there to equal the annular metric and smoothly extending the positive factor. The other cap uses \(w=R/z\), \(w+d/w\) and the same collar argument.

On the inner cap the minimum Dirichlet energy with given boundary trace splits into independent pairs of modes \(n,-n\), \(n\ge1\). In fact set \(P_0=2,P_1(t)=t,P_{n+1}=tP_n-cP_{n-1}\). Then \(P_n(z+c/z)=z^n+c^n z^{-n}\). The holomorphic polynomial and its conjugate thus span all such trace pairs since \(1-c^{2n}>0\). Holomorphic and antiholomorphic functions are orthogonal in the complex Dirichlet pairing, and the holomorphic polynomials for different orders are orthogonal by the polarized signed area formula. This proves the splitting for finite traces, and smooth infinite traces follow by continuity of harmonic extension in Dirichlet energy (extend the trace tails in a fixed smooth collar first). For each pair the absolute signed area bound gives cost at least \(2\pi n\big||a_n|^2-|a_{-n}|^2\big|\). The outer cap has the analogous bound.

At \(\Omega\ge0,\omega\ge0\), order \(-n\) in the annulus pays at least \(2\pi\omega^2 n\big||a_{-n}|^2-|b_{-n}|^2\big|\), by completing a square with either sign. By the triangle inequality these three estimates pay the possible deficit \(2\pi\omega^2(|a_n|^2-|b_n|^2)\) from the remaining order. This proves absence for every one-signed profile on these two unmatched caps.

## Fixed-profile stability and two positive profiles with opposite outcomes

Let \(0\le\Omega\le M=\max\Omega\), \(M>0\). In the log coordinate \(t=\log r\) let \(J\subset[0,L]\), \(L=\log R\), be an interval of length \(l>0\) with \(\Omega\ge M/2\). Suppose the outer cap satisfies the trace bound
\[
 (2\pi)^{-1}\int_{\rm outer}|\nabla f|^2
 \ge (1-\epsilon)\sum_{m\ne0}|m||b_m|^2,\qquad
 \epsilon\le\min\{1/4,l/(l+4)\}.
\]
Then **every inner cap** gives absence of conjugate times. The condition holds, for instance, if the outer metric is a sufficiently small uniform perturbation of a matched one.

Divide the harmonic index by \(2\pi\omega^2\), taking \(\omega>0\) since frequency zero has manifestly nonnegative form. For \(n\ge1\), abbreviate \(u=f_{-n},v=f_n\) in the log coordinate. Use the signed area bound on the inner cap. As in (1), reserve the counter-rotating terms
\[
 P=\int_0^L |u'+nu|^2dt,\quad
 T=\int_0^L \left[(1+n\Omega/\omega)^2-1\right]
 (|u'-u|^2+(n^2-1)|u|^2)dt
\]
and the co-rotating integral
\[
 H=\int_0^L(1-n\Omega/\omega)^2(|v'-v|^2+(n^2-1)|v|^2)dt.
\]
Here derivatives are in \(t\). In addition to \(P+T+H\), the lower bound after combining traces has terms
\[
 (n-1)|v(0)|^2+[1+(1-\epsilon)n]|v(L)|^2-\epsilon n|u(L)|^2.
\]
For \(0<\omega\le2M\), the excess weight in \(T\) is at least \(1/2\) on \(J\). Therefore \((n+1)^2\int_J|u|^2\le4(P+T)\) by subtracting the two derivative expressions. For any \(s\in[0,L]\), expansion gives \(n|u(L)|^2\le n|u(s)|^2+P\). Average over \(J\) to bound \(n|u(L)|^2\le(1+4/l)(P+T)\), which suffices.

For \(\omega\ge2M\), use only three quarters of the signed area bound on the inner cap, permitted by nonnegativity of its energy. This adds \((n/4)(|u(0)|^2-|v(0)|^2)\) to the preceding lower bound. The adverse counter-rotating trace is now paid by \(P+(n/4)|u(0)|^2\). The remaining adverse co-rotating trace occurs only for \(n=1\). At that order \(4H\ge\int |v'-v|^2\ge |v(0)|^2-|v(L)|^2\), which pays the charge. This proves the stability assertion.

**Consequence.** Fix \(R=2\) and take the broad profile \(\Omega=\exp(-1/((r-1)(2-r)))\) in the open annulus. Choose an outer cap with conformal boundary coordinate \(w+d/w^2\), \(w=e^{-i\theta}\), and sufficiently small fixed \(d>0\). It satisfies the trace bound above. One explicit construction starts with a matched conformal disk of coordinate \(w\), using \(w=2/z\) near the seam. On the disk set
\[
 F(w)=w+d\big[\chi(|w|) w^{-2}+(1-\chi(|w|))\bar w^2\big]
\]
with fixed smooth cutoff zero near zero and one in a collar of the circle. The map is a \(C^1\) perturbation of the identity and a diffeomorphism onto its image for small \(d\) by the Lipschitz estimate on the perturbation. Use the pullback Euclidean metric and scale it conformally to equal the given annular metric near the seam, possible since \(F\) is holomorphic there. The Dirichlet form is uniformly close to that of the matched disk, regardless of conformal scale. The trace of \(F\) has energy divided by \(2\pi\) equal to \(1-2d^2\) by the signed area identity. Fix the inner cap with ellipse boundary coordinate \(e^{i\theta}+c e^{-i\theta}\) for any fixed \(0<c<1\). By stability the broad positive profile has no conjugate times.

Now keep both caps and the annulus fixed. Replace the profile by smooth positive bumps of height one concentrated near \(r=2\), with a uniformly vanishing positive background elsewhere. For example add \(j^{-1}\) times the broad profile to a fixed unit-height nonnegative bump rescaled into \((2-2/j,2-1/j)\), and normalize by the maximum. At frequency one take
\[
 f_{-1}=c/r,\qquad f_1=r\chi_1,\qquad
 f_2=(cd/4)r\chi_2.
\]
The first cutoff drops from one to zero across a maximum, the second rises from zero to one across the last radius with \(\Omega=1/2\). At fixed \(j\) take their transition widths to zero, so the derivative terms vanish in the limit. The order-two extra angular cost tends to zero with \(1/j\) by the support length. Extend by the inner conformal coordinate and by \((c/2)F\) on the outer cap. The cap costs are \(1-c^2\) and \((c/2)^2(1-2d^2)\) in the divided normalization. The opposite order tends to the Euclidean energy \(c^2(1-1/4)\) by bounded convergence. The positive orders have limiting charges \(-1\) and \((cd/2)^2\). Thus the total tends to \(-(cd/2)^2<0\). Smooth the seam at fixed choices as before. These are two **strictly positive profiles on exactly the same annulus and surface** with opposite conjugacy behavior. The concentrated construction was also obtained independently by the coordinator.

## A fixed-profile criterion and the opposite universal behavior

Here \(\Omega>0\) on \(1<r<R\) is any fixed smooth profile flat at the endpoints. There is an exact test by a continuous family of matrices of bounded finite size over a compact parameter interval. The entries use scalar radial equations and harmonic cap extensions. They can equivalently be defined by uniform limits of angular truncations. The test distinguishes strict positivity from the possibility of a null direction only as needed for the index sign.

Put \(L=\log R\), \(t=\log r\), \(\tau=1/\omega\), and work in the Hilbert space of traces
\[
 h=(\sqrt{|m|}(a_m,b_m))_{m\ne0}\in\ell^2(\mathbb Z\setminus\{0\};\mathbb C^2).
\]
Ignore constants as in [00-caps](00-caps.md), using the harmonic extension into each disk. Their summed Dirichlet energy divided by \(2\pi\) is \(\langle h,Ch\rangle\), with \(cI\le C\le C_1I\) for some \(c>0\) by smooth metric comparison against matched disks. For finite \(\tau\ge0\) define the nonnegative two-by-two radial block \(T_m(\tau)\) by its quadratic value on \(\sqrt{|m|}(a,b)\),
\[
 \inf_{y(0)=a,\ y(L)=b/R}
 \int_0^L W_m(t)\big(|y'|^2+(m^2-1)|y|^2\big)dt,\qquad
 W_m=e^{2t}(1-m\tau\Omega)^2.\tag{3}
\]
Here use smooth profiles or \(H^1\), setting \(f_m=e^t y\) in (1). One way to evaluate the block is to add \(\delta>0\) to the weight, solve the two Dirichlet problems
\[
 ((W_m+\delta)y')'=(m^2-1)(W_m+\delta)y,
\]
and send \(\delta\downarrow0\). The regularized minimum is quadratic by strict positivity for variations with zero endpoints and linearity of the equation. The decreasing limit equals (3) by testing each fixed competitor first. Thus (3) defines a matrix even when the weight vanishes on intervals.

Choose \(N\) so \(1/(N+1)<c/2\). Define \(P h=(a_m)_{1\le |m|\le N}\) in the original unweighted coefficients, and let \(C_0\) be the bounded form
\[
 \langle h,C_0h\rangle=\langle h,Ch\rangle+
   \sum_{m\ne0}|b_m|^2-\sum_{|m|>N}|a_m|^2.
\]
Then \(C_0\ge dI\) for \(d=c/2\). Put
\[
 U_\tau=\bigoplus_m(dI+T_m(\tau))^{-1/2},\quad
 M_\tau=P U_\tau[I+U_\tau(C_0-dI)U_\tau]^{-1}U_\tau P^* .\tag{4}
\]
These formulas use bounded operators only. The matrix \(M_\tau\) has size \(2N\).

**Criterion.** There are conjugate times with bounded gaps if and only if
\[
 \max_{0\le\tau\le\infty}\lambda_{\max}(M_\tau)>1.
\]
Otherwise there are no conjugate times. At infinity take the following blocks of \(U_\infty\): \(d^{-1/2}I\) for \(m>0\), zero for \(m<-1\), and \(d^{-1/2}\) times the orthogonal projection onto \(b=Ra\) for \(m=-1\).

Indeed, for finite positive \(\tau\), after division by \(2\pi\omega^2\), (1) and Dirichlet minimization give
\[
 \langle h,C_0h\rangle+\sum_m\langle h_m,T_m h_m\rangle-\|P h\|^2.
\]
Strict negativity on a finite trace is realized by approximate minimizers, smoothing at the seams as above. Conversely a negative test gives a negative finite trace after truncating the lower bound, since the nonnegative radial sum converges and the bounded terms are continuous. Substituting \(h=U_\tau z\) on finite traces and using density gives a bounded test
\(\langle z,[I+U_\tau(C_0-dI)U_\tau]z\rangle-\|P U_\tau z\|^2\).
The bracket is at least the identity, so testing the operator norm gives (4) and threshold one. No endpoint frequency is needed once continuity is proved. Exactly zero physical frequency has nonnegative index.

**Continuity.** For each fixed \(m\) the infimum in (3) is upper semicontinuous at finite \(\tau\) by fixed competitors. For the lower bound take approximate minimizers along a converging sequence. Truncate their complex values to the closed disk of radius \(\max(|a|,|b|/R)\) by nearest point projection, which does not increase the integral. On every compact subinterval where the limiting weight is positive they are bounded in \(H^1\). Use weak compactness, uniform convergence on smaller intervals and exhaustion. If the limiting weight has zeros, retain just the two intervals from the endpoints up to the first and last zeros, keeping the boundary values since the weight is positive at the ends. The limit integral there is bounded by the lower limit of the energies. These bounded limiting functions may be cut off to zero near their respective interior zeros and extended by zero between them, since the limiting weight vanishes at least quadratically in the distance to the respective zero. Each cutoff then costs \(O(\epsilon)\) in its derivative-squared term and the cross term tends to zero by Cauchy. If there are no zeros one uses the full interval directly. This proves lower semicontinuity and hence continuity of each finite block.

As \(\tau\to\infty\), for \(m>0\) the first and last resonances approach the endpoints. Cut off constant profiles there as in the previous constructions. On the parts before the first and after the last resonance the factor \(|1-m\tau\Omega|\le1\), so the angular cost tends to zero. Thus \(T_m\to0\). For \(m<-1\), bounded energies for a converging sequence of unit endpoint pairs would give uniform \(H^1\) bounds and force the uniform limit to vanish on the interior by strict positivity of \(\Omega\). This contradicts the nonzero limiting trace, so the least eigenvalue diverges. For \(m=-1\) the exact minimum is
\[
 |a-b/R|^2\left/\int_0^L e^{-2t}(1+\tau\Omega)^{-2}dt\right.
\]
by one-dimensional Cauchy with equality. Thus the claimed projection limit follows by dominated convergence. All blocks of \(U_\tau\) have norm \(\le d^{-1/2}\), so blockwise continuity gives strong continuity through both endpoints. The inverse in (4) is strongly continuous by the resolvent identity and uniform bound one. Sandwiching by a finite-dimensional map gives ordinary matrix continuity. The same reasoning proves uniform convergence in \(\tau\) when \(U_\tau\) is replaced by its truncation to \(|m|\le j\). Indeed for any sequence \(j\to\infty\) and \(\tau_j\to\tau_*\), blockwise convergence still holds and gives the same finite matrix limit. Compactness yields uniform convergence. This is a mathematical criterion, without an asserted finite stopping rule at spectral equality.

**A pair giving conjugacy for every strictly positive profile.** The infinite endpoint in (4) has a direct trace interpretation. The positive harmonics cost no radial energy in the limit, and only the opposite order \(-1\) with \(f_{-1}=ar\) can persist without divergence. Fix the same two caps as above with inner coordinate \(e^{i\theta}+c e^{-i\theta}\), outer coordinate \(e^{-i\theta}+d e^{2i\theta}\) for sufficiently small nonzero \(c,d>0\) (here \(c,d\) again denote cap parameters). Choose
\[
 1<R<\sqrt{2/(2-d^2)}.
\]
Use the inner coordinate as trace and \(Rc\) times the outer coordinate as outer trace. Order \(-1\) is exactly \(cr\); order \(+1\) cuts to zero at the first crossing \(\Omega=\omega\); order \(+2\) rises from zero at the last crossing \(\Omega=\omega/2\). At small \(\omega>0\) the radial costs divided by \(\omega^2\) can be made arbitrarily small by the cutoff argument. The cap terms divided by \(2\pi\omega^2\) equal \(1-c^2\) and \(R^2c^2(1-2d^2)\), and the annular boundary terms equal \(R^2c^2(1+d^2)-1-c^2\). The total tends to
\[
 c^2\big[R^2(2-d^2)-2\big]<0.
\]
Thus every strictly positive profile gives bounded gaps for this fixed pair of caps and width. By contrast the broad-profile example above shows that a wider annulus can distinguish profiles even with the same two conformal boundary parametrizations.

## A broad profile excludes conjugacy for every pair of cap metrics

Assume \(0\le\Omega\le M=\max\Omega\) and \(M>0\). If \(\Omega\ge M/2\) on any interval with ratio of endpoint radii at least \(\sqrt3\), **no choice of smooth disk caps gives conjugate times**. No small metric perturbation assumption is required. In particular on every annulus \(R>\sqrt3\) there is a fixed strictly positive smooth profile giving absence for every pair of caps. Together with [00-caps](00-caps.md), this implies that at these widths every pair failing the universal operator inequality exhibits both behaviors among strictly positive profiles.

Use \(t=\log r\), \(L=\log R\), \(q=e^{-2L}\le1/3\), \(a=M/\omega>0\) and the normalization by \(2\pi\omega^2\) as before. We ignore the entire outer cap contribution. Use a fraction \(s\in[1/2,1]\) of the signed inner area bound. We show that for each positive order \(n\) the annular integral in (1), after division by \(\omega^2\) and **adding the positive outer charge** \(|f_n(L)|^2\), pays at least \((1-ns)|f_n(0)|^2\). For the opposite order we require at least \((1+ns)|f_{-n}(0)|^2\). This proves nonnegativity by summation.

Positive orders \(n\ge2\) are automatic. If \(a\le1/2\), take \(s=1/2\). For every opposite order the weight is at least one. At weight one the integral plus outer charge equals \(|f_{-n}(0)|^2\) plus the Euclidean annular energy. The latter is at least \(n\tanh(nL)|f_{-n}(0)|^2\) by minimizing with a free outer end (the minimizing profile is proportional to \(\cosh(n(L-t))\)). This suffices since \(\tanh L\ge1/2\). For positive order one the weight is at least \(1/4\); an integral \(\int h|f'-f|^2dt\) with constant \(h>0\) plus outer charge has minimum at fixed inner value equal to
\[
 C(h)|f(0)|^2,\qquad C(h)=\frac{2h}{1+q(2h-1)}.
\]
Indeed substitute \(y=e^{-t}f\) and minimize by Cauchy. Now \(C(1/4)\ge1/2\).

Assume \(a>1/2\). First handle all opposite orders \(-n\), \(n\ge2\), even at \(s=1\). Writing \(u=f_{-n}\), the Euclidean energy on the whole annulus is strengthened on the selected interval \(J\) of length \(l\ge\log(\sqrt3)\) by at least
\[
 e\int_J (|u'-u|^2+(n^2-1)|u|^2)dt,\qquad e=(1+n/4)^2-1.
\]
On that interval the strengthened energy alone pays \(n|u(\inf J)|^2\). In fact put \(\alpha=1+e\) and prescribe endpoint values \(A,B\) on \(J\). The minimum strengthened energy is
\[
 \alpha n\big[\coth(nl)(|A|^2+|B|^2)-2\operatorname{csch}(nl)\operatorname{Re}(A\bar B)\big]
 -e(|B|^2-|A|^2)
\]
by solving \(u''=n^2u\). After subtracting \(n|A|^2\), the \(|B|^2\) coefficient is positive and the determinant is nonnegative exactly when
\[
 \coth(nl)\le\alpha+e(n-e)/(\alpha n^2).
\]
The left side is at most \(5/4\); the right is at least \(\alpha(1-1/n^2)\ge27/16\). The Euclidean energy before \(J\) pays \(n(|u(0)|^2-|A|^2)\) by square completion. This proves the desired bound.

For the two first orders it remains to find one common \(s\). The positive integral plus outer charge is at least \(C_+|f_1(0)|^2\), \(C_+=2(1-a)_+^2\), using the constant-weight formula for \(a<1\). For order \(-1\), Cauchy as before gives the coefficient
\[
 C_- = \left(q+\int_0^L e^{-2t}(1+\Omega/\omega)^{-2}dt\right)^{-1}.
\]
Write \(h=(1+a/2)^2\). The integral drops from \((1-q)/2\) by at least \((1-1/h)q(e^{2l}-1)/2\), since its reduction on \(J\) is smallest if the interval is rightmost. Therefore \(C_-\ge 2/[1+q(2/h-1)]\ge\min(2,3h/(1+h))\). If \(h\ge2\) choose \(s=1\). Otherwise \(a<1\) and
\[
 2-h=1-a-a^2/4\le1-a-1/16\le4(1-a)^2\le 2(1+h)(1-a)^2.
\]
Thus \(C_++C_-\ge2\), and \(s=1-C_+\in[1/2,1]\) suffices. This completes the proof, including arbitrary vanishing of \(\Omega\) outside the selected interval.

## Sharp threshold for a profile that works on every surface of this type

**Candidate width theorem.** For given \(R>1\), consider all smooth cap metrics on the sphere as above and all smooth profiles strictly positive in \(1<r<R\) and flat at both ends.

* For \(R<\sqrt2\) some fixed pair of caps gives conjugacy with bounded gaps for **every** such profile.
* For \(R\ge\sqrt2\) some fixed profile gives **no** conjugate times for **every** pair of caps.

In particular the equality belongs to the second case. This is an existence threshold with quantifiers in the indicated order. At every width there also exist a pair and a profile giving conjugacy by [00-caps](00-caps.md), and a matched inner cap always gives absence.

### Thin annuli

Use the same inner ellipse with coefficient \(0<c<1\) as before. For the outer cap use positively oriented parameter \(w=e^{-i\theta}\) and conformal trace
\[
 F(w)=w(1+d w^{-N})^{2/N},\qquad 0<d<1,\quad N\ge3,
\]
taking the branch equal to one at infinity in the factor. This is holomorphic in a collar and on the exterior. Its logarithmic derivative \(w F'/F=(1-dw^{-N})/(1+dw^{-N})\) has positive real part on the circle. Thus its boundary argument increases strictly by \(2\pi\), parametrizing a smooth simple star-shaped curve. The map is a conformal chart in a sufficiently thin collar by compactness and nonzero derivative. Use the filled domain with its Euclidean metric scaled conformally to make the collar match the annulus exactly, as for the ellipses.

Write the trace as \(e^{-i\theta}+\sum_{n\ge N-1} c_n e^{in\theta}\). Its divided Dirichlet energy
\[
 E=1-\sum n|c_n|^2
\]
is the area of the filled domain divided by \(\pi\). As \(d\to1\) at fixed \(N\) this area tends to zero. Indeed the boundary converges uniformly to a curve in finitely many radial segments, by factoring \(1+e^{-iN\arg w}\) into a real cosine and a half-angle phase on each interval away from its zeros. Uniform convergence holds also at the zeros by continuity of the power on the closed right half-plane. Each filled domain is swept out by radial segments from zero to its boundary, hence lies in a shrinking neighborhood of that finite union. Also \(\sum|c_n|^2\le1/(N-1)\).

Use the same inner coordinate trace and \(Rc F\) on the outer cap. Order \(-1\) again uses \(cr\) with no integral cost. Positive orders can be cut independently near their respective boundaries at frequencies tending to zero, with vanishing divided radial costs. Use finite truncations as for (2), keeping the opposite coefficient fixed. The limiting divided expression including the boundary terms is
\[
 c^2\left[R^2\left(1+E+\sum |c_n|^2\right)-2\right].
\]
First choose \(N\) large and then \(d\) close enough to one that this is strictly negative. Freeze a sufficiently large truncation, then take sufficiently small frequency and cutoff widths for each given profile. This proves the thin assertion.

### Construction at and above the threshold

Write \(L=\log R\), \(q=e^{-2L}\le1/2\) and let
\[
 d=0.038,\qquad d_0=0.001.
\]
Take a smooth step \(\chi\), zero on \((-\infty,0]\), one on \([0.02,\infty)\), and valued in \([0,1]\). Put \(\eta(x)=\int_0^x\chi(s)ds\), so \((x-0.02)_+\le\eta(x)\le x_+\). Use angular speed
\[
 \Omega(t)=\exp\{-64[\eta(d_0/t-1)+\eta(d/(L-t)-1)]\},
 \quad t=\log r\in(0,L).
\]
It is strictly positive and flat at both ends, and equals one except on two disjoint end intervals of lengths \(d_0,d\).

At \(\omega>0\) put
\[
 a=1/\omega,\qquad y=(\log(a/2))_+/64,\qquad
 p=\frac1{4+2y}.
\]
In the harmonic index divided by \(2\pi\omega^2\), retain the fraction \(p\) of the outer signed area and the fraction \(s\) of the inner signed area, where
\[
 s=\begin{cases}
 1/2 & a\le1/2,\\
 7/8 & 1/2<a\le3/4,\\
 191/200 & 3/4<a\le17/20,\\
 1 & a>17/20 .
 \end{cases}
\]
Both fractions are in \([0,1]\). For order \(+n\), respectively \(-n\), we need nonnegativity of
\[
 \int_0^L (1\mp na\Omega)^2
 (|f'-f|^2+(n^2-1)|f|^2)dt
 +(1\mp pn)|f(L)|^2 -(1\mp sn)|f(0)|^2.\tag{5}
\]
The paired signs use the same angular convention as (1). The remaining mean and zero temporal frequency are nonnegative directly.

**Positive first order.** If \(a\ge17/20\) and \(s=1\), (5) is immediate. For \(a\le17/20\) the minimum integral plus outer term at fixed inner value is at least
\[
 \left(\frac q{1-p}+\frac{1-q}{2(1-a)^2}\right)^{-1}|f(0)|^2
 \ \ge\ \min\{1-p,2(1-a)^2\}|f(0)|^2
\]
by the same weighted Cauchy calculation as above. On the first three intervals this coefficient is at least \(1/2,1/8,9/200\), respectively.

**Negative first order.** The corresponding exact coefficient is the reciprocal of
\[
 D=\frac q{1+p}+\int_0^L\frac{e^{-2t}}{(1+a\Omega)^2}dt.
\]
For \(a\le1/2\) it is enough that \(D\le4q/5+(1-q)/2\le0.65<2/3\). For \(1/2<a\le2\), the plateau estimate gives
\[
 D\le\frac{4q}{5}+\frac{1-q}{2(1+a)^2}+d_0+qe^{2d}d
 \le0.4+\frac{1}{4(1+a)^2}+0.0216 .
\]
Indeed the bound increases in \(q\), and \(e^{0.076}<1.08\) by the exponential series. At \(a=1/2,3/4,17/20\) these upper bounds are respectively below \(8/15,200/391,1/2\). Hence \(D\le1/(1+s)\) on each interval. Finally if \(a>2\), then \(\Omega\ge1/\sqrt a\) except possibly on the two end intervals of lengths \(d_0/(1+y/2)\), \(d/(1+y/2)\), by \(\eta(x)\le x_+\). Thus
\[
 D\le \frac{1/2}{1+p}+\frac1{4(1+\sqrt a)^2}
       +\frac{0.0216}{1+y/2}\le\frac12.
\]
For the last inequality, \((1+y/2)/(1+\sqrt a)^2\) is decreasing for \(a\ge2\) by differentiation, and \(p/[2(1+p)]\ge0.1/(1+y/2)\). This proves (5) for both first orders.

**Higher negative orders.** If \(a\le1/2\), ignore the outer signed term. Use the bare Euclidean energy as before, since \(\tanh(nL)\ge\tanh(\log 2)=3/5\) for \(n\ge2\). If \(a>1/2\), use the plateau calculation of the broad-profile theorem, now with \(l=L-d-d_0>0.30\), \(\alpha=(1+n/2)^2\), \(e=\alpha-1\). Then \(\coth(nl)<2\) and \(\alpha+e(n-e)/(\alpha n^2)\ge3\), which is sufficient even with \(s=1\) and the outer signed term discarded.

**Higher positive orders.** The inner term is favorable, as is the outer for \(n\le4\). For \(n\ge5\) put
\[
 h_n=\frac{d}{1.02+\log(200n)/64+y}.
\]
On the final interval \([L-h_n,L]\), the lower estimate on \(\eta\) gives \(na\Omega\le1/100\). Therefore the integral in (5) pays at least
\[
 0.98\,\frac{(n^2-1)\tanh(nh_n)}{n+\tanh(nh_n)} |f(L)|^2.
\]
Indeed the weight is at least \(0.98\), and the free-left-end minimizing profile for the unweighted integral on this interval solves \(f''=n^2 f\), with \(f'=f\) at the left end. Dropping the favorable inner term, it suffices that
\[
 \frac{4+2y}{n}
 +0.98(n-1)d\,\frac{4+2y}{1.02+\log(200n)/64+nd+y}\ \ge\ 1.
\]
Here we used \(\tanh x\ge x/(1+x)\) for \(x\ge0\). The denominator before adding \(y\) is at most \(1.12+0.05n\), since \(\log n\le n/2\). For \(5\le n\le17\) the ratio multiplying \(0.98(n-1)d\) is at least two, so the left side is at least \(4/n+0.07448(n-1)>1\) by the arithmetic-geometric mean inequality. For \(n\ge18\) that ratio is at least \(4/(1.12+0.05n)\), and the second term alone exceeds one already at 18 and increases in this lower bound. Thus (5) holds for all orders, proving universal absence at and above \(R=\sqrt2\). All decimals here are exact rationals.
