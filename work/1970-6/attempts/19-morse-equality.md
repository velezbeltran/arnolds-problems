# [1970-6](../../../catalog/1970/1970-6.json) · Closing the equality in Morse-stream counting

29 December 2026 UTC. Candidate completion of [19-morse-count](19-morse-count.md) using the same hypotheses and all its estimates off the threshold collars.

**Claim.** Delete the \(T\log T\) entry also at \(c_*=\Gamma\). Thus all finite-order cases in that note have matching orders of growth, with the same linear convention. Whether there are *any* conjugate points remains a separate question in the linear regime.

The proof combines a holomorphic determinant on a half-disk with a freely shifted temporal frequency grid. We only need a logarithmically integrable gap, without any algebraic lower bound or an a priori description of the minimizing parameters.

## A logarithmic gap

Use \(M(\theta)\), \(E_q\), \(u\), \(v=\langle u\rangle\), \(\Phi\), \(\Gamma>0\) as defined in [19-circle](19-circle.md). For \(q>0\) take
\[
 \mathcal H=\{u\in H^1(\mathbb R_t;L^2(S^1_\theta)):v(-1)=v(1)=0\}.
\]
Smooth compact tests with the two mean constraints are dense by truncation, smoothing, and correction by two fixed bumps. Set
\[
 L_q(u)=E_q(u)+\Gamma\int_{|t|>1}\frac{|v|^2}{t^2-1}\,dt,
 \qquad Ju=\frac{\sqrt{\Gamma}\,v}{\sqrt{1-t^2}}\ \text{on }(-1,1).
\]
Here \(L_q\) is equivalent to the squared Hilbert norm for fixed \(q>0\) by ellipticity and Hardy from either endpoint. The operator \(J\) to ordinary \(L^2(-1,1)\) is Hilbert-Schmidt even with just the interior \(t\)-derivative norm on the mean. Indeed its pointwise functionals have bounded norms by Cauchy from the nearer endpoint, so sum their squared values on an orthonormal basis and integrate.

Fix a finite-rank orthogonal projection \(P\) in that range space such that
\(\|(1-P)Ju\|^2\le\epsilon\int_{-1}^1 |v'|^2\)
with sufficiently small fixed \(\epsilon\). Use the forms and determinant
\[
 B_q=L_q-\|(1-P)J\cdot\|^2,\qquad F=PJ,\qquad
 d(q)=\det_{\operatorname{ran}P}(1-F B_q^{-1}F^*) .
\]
Inverse and adjoint here pair \(\mathcal H\) with its antidual. For real \(q>0\), \(B_q\ge L_q/2\), and \(B_q\ge F^*F\) by definition of \(\Gamma\). Thus \(0\le d(q)\le1\). The product of the eigenvalues in \([0,1]\) does not exceed the least one, so
\[
             E_q(u)-\Gamma\Phi(v)\ge \tfrac12 d(q)E_q(u).            \tag{1}
\]
This determinant is real analytic for \(q>0\) by local inversion of the polynomial family of forms, and is not identically zero. Indeed \(\|Ju\|^2\lesssim\|v\|\|v'\|\lesssim q^{-1}E_q(u)\) by Hardy, so \(d(q)\to1\) at infinity.

We prove that for every finite \(Q\),
\[
                 \int_0^Q q\,|\log d(q)|\,dq<\infty .                \tag{2}
\]

### Exterior scaling

Continue the kinetic form polynomially in \(q\), replacing \(iq\) and its conjugate by \(iq,-iq\) in the two slots. On each exterior half-line \(t=\pm(1+r)\), \(r>0\), stretch the variable \(r\) by \(e^\lambda\). That is, multiply the exterior kinetic measure by \(e^\lambda\) and each occurrence of \(\partial_t\) by \(e^{-\lambda}\). The exterior potential weight becomes
\[
                      \frac{1}{r(2+e^\lambda r)} .
\]
The interior and \(F\) are unchanged. These forms \(B_{q,\lambda}\) on the same space are holomorphic for \(|\operatorname{Im}\lambda|<\pi\), locally by the uniform bounds for the weight and its Taylor series relative to \(1/[r(2+r)]\), using Hardy at zero.

For \(q=z e^{i\gamma}\), \(0<z\ll1\), \(|\gamma|<\pi/2\), choose \(\lambda=-i\gamma\). The exterior kinetic form is then the real one at \(z\) multiplied by \(e^{i\gamma}\). The exterior potential weight has phase between zero and \(\gamma\). The interior leading derivative form is real positive, and all remaining interior kinetic terms are small in the norm
\[
              \|u\|_z^2=\int\langle |u_t|^2+z^2|u|^2\rangle\,dt .
\]
Indeed on the right exterior half-line the trace at one has squared angular norm at most \(z^{-1}\|u\|_z^2\) by integration of the derivative of its squared norm. Hence \(\|u\|_{\rm int}\le C z^{-1/2}\|u\|_z\) in ordinary interior \(L^2\). The cross and mass terms cost \(O(\sqrt z)\|u\|_z^2\). The norm of \((1-P)J\) was chosen small relative to the leading derivative. Consequently
\[
    \operatorname{Re}(e^{-i\gamma/2} B_{q,-i\gamma}(u,u))\ge c\|u\|_z^2
\]
uniformly, for all small \(z\). This proves bounded invertibility at each point by coercivity and gives a uniform bound on \(F B_{q,-i\gamma}^{-1}F^*\) since \(\|Fu\|\lesssim\|u\|_z\).

This procedure produces a bounded holomorphic continuation of \(d\) to the small right half-disk. Indeed near each chosen pair \((q,\lambda)\) the compressed inverse is jointly holomorphic by inversion.
 At fixed complex \(q\) a real increment of \(\lambda\) is just a real change of variables on the exterior rays by dilation. This is an isomorphism preserving traces and the interior observations, hence leaves the compressed inverse unchanged. Holomorphicity makes it locally independent of \(\lambda\) also for complex increments. Thus using the continuously chosen \(-i\arg q\) gives a locally holomorphic matrix, agreeing with the original one on the positive axis.

### Integrability

Take a disk of center \(a>0\) and radius \(a\) inside this half-disk with \(d(a)\ne0\). The function \(G(z)=d(a(1-z))/C\) is holomorphic on the unit disk, bounded by one for large \(C\), and nonzero at zero. Then
\[
            \int_0^1(1-r)\log(1/|G(r)|)\,dr<\infty.
\]
Indeed its zeros \(z_j\) satisfy \(\sum_j(1-|z_j|)<\infty\) by Jensen. Dividing by their Blaschke product leaves a zero-free function bounded by one (divide first by finite products and apply the maximum principle). The nonnegative harmonic negative log of its modulus costs a finite amount by Harnack from zero. Each factor costs \(O(1-|z_j|)\). To see this, the worst angle for fixed modulus is zero. Put \(t=1-r,\ e=1-|z_j|\). The negative log is then at most \(\log((e+t)/|e-t|)\). On \(t\le2e\) scale by \(e\) for weighted cost \(O(e^2)\), and elsewhere use \(O(e/t)\). This proves (2) near zero. On compact positive intervals it follows from real analyticity and isolated zeros.

## Frequency budget

Expand compact time-supported test fields on \((0,T)\) in frequencies
\[
                       \omega=(2\pi k+\varphi)/T
\]
for an arbitrary common phase \(\varphi\in[0,2\pi)\), by applying ordinary Fourier series after multiplication by \(e^{-i\varphi t/T}\). Work in the complexification with Hermitian real parts. The full real negative dimension equals the complex one. Products with conjugates are periodic for equal boundary phase. Parseval and all integrations by parts used in 19-morse-count apply with this grid, as does temporal Dirichlet Poincaré on the original tests. Both signs of angular order are now counted independently. The estimates in 19-rotational-count for regularized charts were uniform in grid offset (the closest point on either side is counted separately).

At bounded temporal frequencies \(|\omega|\le W\), remove the harmonic amplitudes at a cost \(O_W(T+1)\) instead of using the mesh. At larger frequencies the projection to streams gives the lower bound
\[
           (1-C/|\omega|^2)E(u)+\text{skew term on streams},          \tag{3}
\]
with notation as in 19-morse-count. Indeed the harmonic contribution \(H\) to the field has derivative \(i\omega H+[X,H]\), with bracket a stream field bounded by \(C\|H\|\). This adds \(\omega^2\|H\|^2\) to the harmonic kinetic energy and costs at most \(C\|H\| E(u)^{1/2}\) in the stream kinetic cross term. The skew cross term has the same bound by the transport identity of 19-quadratic, moving the derivative onto the stream in the integrated pairing. This works on a single frequency because the product is constant in time. The pure harmonic skew term costs \(C(1+|\omega|)\|H\|^2\). Absorb by Cauchy for large \(W\). As before projection is injective on negative spaces after the constraints.

Treat together all the interior \(p=2\) circles where \(0<c_*\le\Gamma\). Take disjoint short collars and weight their potentials by smooth radial squares \(\chi^2\) supported strictly inside the collars, one near their central rows. We use only the kinetic energy inside each collar, plus errors \(O(|\omega|^{-1/2})E(u)\) at large frequency. We detail the budget elsewhere to ensure no fixed fraction of the kinetic energy on these collars is needed by other arguments.

* Choose separate charts with supports disjoint from these collars for all other critical points and centers. Use the original arguments with fixed margins there, including \(c_*=0\) as in (3) of 19-morse-count. Allocate a fixed coefficient strictly below one times the local energy on each chart. For its scalar estimate (4) the cutoff cost is bounded by **local** energy since only nonzero angular orders enter, controlled on the derivative support by the angular derivative. For \(c_*=0\) the small-collar estimate gives a fixed margin even with the cutoff cost, using the low-frequency conditions and high angular projection there. These arguments use the same fixed coefficient at bounded and unbounded frequencies on the scalar charts.
* The remaining potential lies on compact regular regions with \(\Omega'\ne0\), plus saddle regions. At bounded frequencies use the saddle smallness estimate in 19-morse-count to spend an arbitrarily small fixed fraction of \(E(u)\), and for compact regular regions impose finitely many low spatial constraints per frequency to spend another arbitrarily small fraction. Indeed on each compact regular chart with margin to its ends, near a root \(w_m=0\) on the enlarged chart the potential costs at most \(C\|u_m\|\|u_m'\|\) there by Hardy and Cauchy. If there is no such root then \(|w_m|\) is bounded below on the smaller chart. Sum by Cauchy and use spatial Poincaré after deleting a fixed number of low Laplace coefficients. This works also for transition weights of the cutoffs.
* At large frequency \(\nu=|\omega|\) these regular and saddle potentials together cost \(O(\nu^{-1/2})E(u)\). For \(|m|\le c\nu\) with small fixed \(c\), \(|w_m|^{-1}\lesssim |m|/\nu\). On compact regular charts use the angular derivative. On saddle shells \(j\le C_0\log\nu\) the same works since \(|\partial_\theta Y|\lesssim j\) by the time parametrization, with \(Y,j\) as in 19-morse-count. For \(|m|>c\nu\), apply the same regular and saddle Hardy estimates as before with the first norm restricted to these orders, giving a gain \(O(1/\nu)\) on compact charts and \(O(j/\nu)\) on the enlarged saddle shells, relative to the local derivative norm. Thus the shell costs are \(O(j^2/\nu)\) times local energy. The far tail is \(O(\nu^{-1})E(u)\) by the exponential estimate there for \(C_0\) large. For \(c_*=0\) the discarded low orders in the large-frequency projection likewise cost \(O(1/\nu)E(u)\) with fixed projection size.

## The critical collars

Use the notation of 19-circle after normalizing time separately on each collar and conjugating negative frequencies. Thus \(\nu\) below is the absolute frequency divided by the fixed positive central angular speed. The new radial variable \(x\) there satisfies \(\Omega=1-b x^2\), and the weighted potential subtracted from energy, in common normalization, is
\[
           \sum_{m\ne0}\int
             \frac{c_*+O(x)}{a_m-x^2}|\chi u_m|^2 dx,\qquad
             a_m=(1-\nu/m)/b.                                       \tag{4}
\]
The numerator is positive uniformly by choice of collar. Only \(a_m>0\) needs attention. Write \(R=\sqrt{a_m}\), extending \(\chi u_m\) by zero. It vanishes at both \(\pm R\).

Let \(D_m=\|u_m'\|^2+m^2\|u_m\|^2\) on the collar, so \(\sum D_m\lesssim E_{\rm collar}\). By (1) of 19-circle the cost at \(m\) is \(O(1/(|m|R))D_m\). Uniformly in \(m,R\) one can also reduce it to \(\epsilon D_m\) at the cost of \(O_\epsilon(1)\) conditions. Pin \(\chi u_m\) at equally spaced points on \([-R,R]\), including zero and with spacing \(R/K\). On each part of either half use Cauchy from the end nearer the adjacent root, then integrate against \(1/(R^2-x^2)\). This costs \(O(1/K)\) times the derivative energy. The exterior term is favorable. Hence for bounded \(\nu\) spend arbitrarily little at a bounded cost in dimension, since for all sufficiently large \(|m|\) either \(a_m\le0\) or \(R\) is bounded below.

At large \(\nu\) all orders with \(|m-\nu|\ge1/3\) together cost \(O(\nu^{-1/2}) E_{\rm collar}\), since \(m^2 R^2=|m(m-\nu)/b|\gtrsim\nu\). There remains at most one exceptional order \(n\), positive. We may suppose
\[
                       q=nR\in(0,Q]
\]
for a sufficiently large fixed \(Q\), since otherwise the estimate above spends less than half the local energy.

Choose a smooth radial cutoff \(\psi\), one on \(|x|\le n^{-1/2}\), zero beyond \(2n^{-1/2}\), with derivative \(O(\sqrt n)\). It is supported where \(\chi=1\) and contains the entire interval \([-R,R]\) in its plateau for large \(n\). Thus replacing \(\chi\) by \(\psi\) in the exceptional term can only increase it. Replacing the numerator by \(c_*\) then costs at most \(O(n^{-1/2})D_n\), by the absolute integral Hardy estimate uniform in \(R\) in 19-circle.

Apply an angular multiplier \(P_n\) with smooth symbol supported in \(|m-n|\le\sqrt n\), one at \(n\), bounded between zero and one and Lipschitz with constant \(C/\sqrt n\). The frozen kinetic energy of \(\psi P_n u\), **with angular derivative replaced by \(in\)**, is at most \((1+C/\sqrt n) E_{\rm collar}\). Indeed the metric variation on this support costs relative \(O(1/\sqrt n)\). The angular commutator with the matrix square root has norm \(O(1/\sqrt n)\) by the Fourier estimate in 19-circle. The radial cutoff derivative and the angular replacement both cost \(O(\sqrt n)\) times the \(L^2\) norm of \(P_n u\), bounded by \(C E_{\rm collar}^{1/2}/n\) before this factor. All estimates use only the local gradient.

Use (1) on the envelope \(e^{-in\theta}(\psi P_n u)(Rt,\theta)\). Its mean is \((\psi u_n)(Rt)\) with the required zeros. Divide by \(R\) and use \(0<c_*\le\Gamma\). This bounds the exceptional term by
\[
               \big(1-d(q)/2+C/\sqrt n\big)E_{\rm collar}.
\]
If the signed integral is negative the estimate is immediate. Hence for a fixed sufficiently large \(C_1\), all errors in (3) and the preceding budget can be afforded unless
\[
                         d(q)\le C_1/\sqrt n .                      \tag{5}
\]
Indeed outside (5) the reserved coefficient of local energy can be taken as any prescribed fixed multiple of \(\nu^{-1/2}\) by increasing \(C_1\) then the lower frequency threshold. The other charts kept fixed margins on their local energy. For frequencies satisfying (5) impose the bounded number of pins described above, leaving a fixed margin as well.

## Averaging the grid

For a fixed collar and \(n\), \(\nu=n-bq^2/n\), so the total Lebesgue measure of exceptional frequencies needing the extra pins is bounded, including both signs and the fixed time normalization, by
\[
      C\sum_{n\ge1}\frac1n
          \int_0^Q q\,\mathbf1_{\{d(q)\le C_1/\sqrt n\}}\,dq
        \ \lesssim\ \int_0^Q q(1+|\log d(q)|)\,dq <\infty
\]
by (2). Averaging the grid \((2\pi k+\varphi)/T\) over uniform \(\varphi\) therefore gives \(O(T)\) expected pin cost in total, by partitioning the frequency line into its grid intervals. Choose one common phase achieving at most this bound. This also ensures only finitely many pin conditions. All other chart counts were uniform in the phase. The additional bounded-frequency constraints cost \(O(T+1)\) as well. Thus only a linear term is needed for all these collars, proving the claim.

This argument addresses growth. It leaves the possibility of isolated negative tests on short critical collars at equality open.
