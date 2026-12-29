# [1970-6](../../../catalog/1970/1970-6.json) · The logarithmic coefficient at finite-order turns

29 December 2026 UTC. Candidate theorem using [19-morse-count](19-morse-count.md), [19-closed-count](19-closed-count.md), [19-rotational-count](19-rotational-count.md) for scalar bounds, and [19-slope](19-slope.md) for the finite-subspace comparison. This proof of the leading logarithmic coefficient does not require an estimate on the rate of opening of the gap at equality in 19-morse-equality.

Assume the smooth steady-field hypotheses of 19-closed-count, with no \(p>2+2h\) entry in the list of 19-morse-count. Use all points with \(p=2+2h\), including the interior quadratic exceptions. The number at issue is \(N(T)\) of conjugate times in \((0,T)\) measured from zero with real multiplicities. We will show that \(N(T)/(T\log T)\) has a limit, giving a formula that involves the angular metric at each row.

## The one-dimensional forms with angular envelopes

At such a row put \(x=s-s_0\) in the same area coordinates \(X=-\Omega\partial_\theta\) with \(\Omega>0\), and
\[
 \Omega=\Omega_0+b x^p+O(x^{p+1}),\qquad
 \zeta'=a_0 x^h+O(x^{h+1}),\qquad a_0 b\ne0 .
\]
Write \(\tau=1\) at a center, zero elsewhere. Use the positive angular matrix
\[
 G_*=\lim_{x\to0}
  \operatorname{diag}(|x|^{-\tau/2},|x|^{\tau/2})
    G(s,\theta)
  \operatorname{diag}(|x|^{-\tau/2},|x|^{\tau/2})
\]
for the inverse metric \(G\) on the chart. This is smooth by the polar normalization at a center, with uniform convergence of angular derivatives. Set \(D=h+1,\ q=p-1+\tau\), so \(p=2D,\ q=D+h+\tau\).

Use complex envelopes \(U(t,\theta)\) in \(H^1(\mathbb R_t;L^2(S^1_\theta))\) with angular mean \(v(t)\) and
\[
        E(U)=\int\left\langle |(U_t,iU)|^2_{G_*}\right\rangle dt .
\]
At each \(z\ne0\) define an integer \(k(z;\kappa)\) by the following rules for \(\kappa>0\). Take strict complex negative indices.

* When \(h+\tau=0\), take the index of
\[
              \kappa E(U)-\int\frac{a_0|v(t)|^2}{b t^2-z}\,dt
\]
with \(v\) vanishing at all real roots of the denominator.
* When \(h+\tau>0\), sum over the nonzero real roots \(y\) of \(b y^p=z\) on the available side or sides. At each root take the index of
\[
         \kappa E(U)-\frac{a_0 y^h}{p b y^{p-1}}\int\frac{|v(t)|^2}{t}\,dt,
        \qquad v(0)=0 .
\]

Our formula, with \(k\) computed separately at each row, is
\[
      \boxed{\displaystyle
        \lim_{T\to\infty}\frac{N(T)}{T\log T}
             =\sum_{p=2+2h}\frac{D}{\pi q}\int_\mathbb R k(z;1)\,dz .}   \tag{1}
\]
In particular an interior quadratic threshold equality contributes zero by the defining inequality of [19-circle](19-circle.md). The signed potentials here are ordinary absolutely convergent integrals because of the trace constraints.

The envelope energies are equivalent to the usual squared Sobolev norm. Each potential is compact relative to that norm. Near a simple root the cost within distance \(l\) is \(O(l)\) times the norm squared by Cauchy from the root. On the tails the weight tends to zero, and on compact sets away from roots use the scalar compact embedding for the mean.
 Smooth compact profiles with finite angular support are dense with the constraints by trace continuity and correction using finitely many bumps.

Uniformly for \(\kappa\ge1/2\), the counts vanish for large \(|z|\) and admit an integrable majorant. In the second case the absolute coefficient at a root is \(\lambda\asymp |z|^{-1/2}\). Hardy and Cauchy give vanishing for small \(\lambda\). For large \(\lambda\) only \(\epsilon/\lambda<|t|<C\lambda\) needs counting, by the trace bound near zero and mass at infinity. Each dyadic shell of size \(l\) there needs \(O(1+\sqrt{\lambda l})\) pins of the mean to ensure nonnegativity, by interval Poincaré. This sums to \(O(\lambda)\). In the first case for large \(|z|\) use either the mass bound or (1) of 19-circle. For small \(|z|\) rescale by \(t=\sqrt{|z/b|}s\), multiplying the form by the same scale. The derivative cost is now fixed, the mass controls \(|z|\) times the squared norm, and the potential is a fixed multiple of \(1/(s^2\pm1)\). On bounded intervals use a bounded number of pins by the trace bound near simple roots and Poincaré away. On each dyadic shell from two up to \(C/\sqrt{|z|}\) a bounded number also suffices, and beyond this use the mass. Thus the count is \(O(1+|\log |z||)\).

For almost every \(z\) there is no kernel at \(\kappa=1\). In the second case use discreteness of nonzero eigenvalues of the compact potential operator and strict monotonicity of the magnitude of its coefficient on each root branch. In the first case after the same rescaling the energy depends polynomially on \(\sqrt{|z|}\), on a fixed trace-constrained space for each sign. Its coercive part has locally analytic inverse. Hence the exceptional values are discrete by analytic Fredholm theory, since large \(|z|\) gives strict coercivity.
 Explicitly on any compact parameter interval extending to a large invertible point, approximate the compact potential by a finite-rank form. The small tail can be absorbed uniformly into the kinetic term with locally analytic inverse by Neumann series. The remaining question is an ordinary finite analytic determinant. These arguments also show that \(k\) is measurable, or one may use strictness and continuity of finite tuples on the fixed spaces. Consequently \(\int k(z;\kappa)\,dz\to\int k(z;1)\,dz\) as \(\kappa\uparrow1\).

## Geometry of a single resonance

Write \(n\) for a large positive central angular order and choose
\[
       d=n^{-1/D},\qquad L=n d^{1-\tau}=d^{-(h+\tau)},\qquad
       \omega=n\Omega_0+z/n,\qquad x=dy .
\]
Use \(x=d\cdot y\) on the available side or sides. Work initially on a fixed bounded \(y\) interval, separated from zero when \(L\to\infty\). Write
\[
     \varphi_n(y)=n^2(\Omega-\Omega_0),\quad a_n(y)=d^{-h}\zeta'.
\]
These converge smoothly there to \(b y^p,a_0 y^h\). The normalized inverse metric
\(G_n=\operatorname{diag}(d^{-\tau/2},d^{\tau/2})G\operatorname{diag}(d^{-\tau/2},d^{\tau/2})\)
converges uniformly to \(G_y=\operatorname{diag}(|y|^{\tau/2},|y|^{-\tau/2})G_*\operatorname{diag}(|y|^{\tau/2},|y|^{-\tau/2})\).

Use the output stream \(u=(i\omega+X)f\) and write \(u=e^{in\theta}U(y,\theta)\). Dividing the spatial index by \(2\pi n^2 d^{1-\tau}\), the kinetic energy and the potential subtracted at the central order are
\[
 \int\left\langle
   |(L^{-1}U_y,iU+n^{-1}U_\theta)|^2_{G_n}
                     \right\rangle dy,\qquad
 \int \frac{a_n(y)|v(y)|^2}{L(\varphi_n(y)-z)}\,dy,                  \tag{2}
\]
where \(v=\langle U\rangle\) vanishes at all roots. This is (2) of 19-morse-count. Relative to the kinetic term, offsets \(j\ne0\) with \(|j|\le\sqrt n\) have potential cost \(O(1/n)\) for bounded \(z\), since \(|\omega-(n+j)\Omega|\gtrsim1\). In that band \(n^{-1}U_\theta\) can be dropped with relative error \(O(n^{-1/2})\).

Here are the local index comparisons used below. They concern compactly supported outputs in the specified scaled intervals, with the indicated trace constraints, and the central potential only. The limits are for fixed nonzero \(z\). At any fixed kinetic multiplier \(\kappa_1>\kappa>0\), the limsup of the band index is bounded by \(k(z;\kappa)\).

* If \(L=1\), \(G_y=G_*\). On the scaled interval replace \(y\) by its near-identity Morse coordinate so that \(\varphi_n=b t^2\) exactly. The energy then has relative \(o(1)\) error, and the potential differs from the one defining \(k\) by \(o(1)\) times the energy by absolute Hardy or the mass bound. Extend by zero for the comparison. Uniformly for bounded \(z\ne0\), these indices are bounded by \(C(1+|\log|z||)\) near zero and a constant elsewhere by the same pin estimates as above, using only boundedness of the transformed numerator.
* For \(L\to\infty\), only neighborhoods of simple roots matter. For fixed \(z\) outside intervals of width \(A/L\) about the perturbed roots, the potential costs \(O_z(1/A)\) times energy.
 Include roots just outside the support by using a slightly enlarged interval. Localize by a partition of squares with root pieces supported inside width \(2A/L\), equal to one through width \(A/L\), at relative derivative cost \(O(1/A^2)\). At a root \(y_n\to y_*\), put
\[
                 t=L(y-y_n)/|y_*|^\tau .
\]
After multiplication by \(L\), (2) on a root piece converges in form norm to the corresponding energy and potential in the second definition of \(k\). Indeed the radial derivative factor is \(|y_*|^{-\tau}\), the measure factor \(|y_*|^\tau\) cancels this in the limiting metric, and the limiting potential coefficient is \(a_0 y_*^h/\varphi'(y_*)\), \(\varphi(y)=b y^p\). Factoring out \(y-y_n\) and using Hardy gives uniform form convergence for fixed \(A\). Take \(A\) sufficiently large for the kinetic slack, then \(n\) large. Uniformly over bounded \(z\) these indices are bounded by a constant depending on the fixed scaled intervals. Indeed zeros near each interval have slopes bounded away from zero, and for bounded \(A\) the same rescaling and elementary pin estimates apply uniformly. Away from such zeros the potential is uniformly small.

Conversely every finite strict negative envelope tuple in the definition at \(\kappa=1\) can be realized at sufficiently large \(n\) using profiles with compact scaled support and fixed finite offsets, allowing an arbitrarily large fixed scaled region. Use smooth compact approximation with the required mean zeros. For \(L=1\) transport by the exact Morse coordinate, and for \(L\to\infty\) use the root rescaling above. At fixed \(z\ne0\) the relevant root neighborhoods are disjoint and separate from zero in the second case. The output profiles define genuine smooth compact input streams by dividing each mode by \(i(\omega-(n+j)\Omega)\), using simple zeros for the central mode and nonvanishing divisors for the other modes. Their negativity follows from (2) and convergence, including the negligible potentials of the offsets.

## Lower bound with finite-dimensional inputs

For any \(\epsilon>0\) choose finitely many disjoint bounded closed intervals away from zero with assigned positive integers \(k_i\) such that
\[
                   \sum_i k_i |I_i|\ge\int k(z;1)\,dz-\epsilon.
\]
On each choose \(k_i\) strict negative envelope tests with a uniform negative margin, depending smoothly on \(z\) with uniformly bounded compact supports in the envelope variables and finitely many offsets. To see this, a strict tuple persists on a neighborhood by simple-root scaling (for \(L=1\) use \(t=\sqrt{|z/b|}s\) before taking the tuple, and otherwise use root labels on a fixed sign). Take compact subsets of finitely many open superlevel sets of \(k\), losing arbitrarily little integral by integrability. Cover by finitely many such neighborhoods with the corresponding tuples and subdivide at their endpoints, keeping the largest available count and trimming ends slightly. For \(L\to\infty\) take tuples separately per root. All preceding strict realizations are then uniform on these compact parameter intervals.

For an input tuple built at \(z_0\in I_i\) the same **fixed inputs** give \(k_i\) negative directions over \(|z-z_0|\le c/L\) inside \(I_i\), with \(c>0\) uniform. Here are details of this stability. In each local envelope variable the central divisor at \(z_0\) equals
\[
           -i(\varphi_n(y)-z_0)/n .
\]
After multiplication by \(nL\) it has simple zeros with slopes bounded away from zero and smooth uniformly bounded coefficients on the fixed supports. Thus the central input divided by \(nL\) has uniformly bounded first derivatives and values in that variable by smooth division. The offset inputs already have such bounds without division by \(nL\). Changing the frequency adds \(i(z-z_0)f/n\) to the output, of size \(O(c)\) in these same norms. This perturbs the normalized kinetic matrix (including the multiplier \(L\) in the second case) by \(O(c)\).
 For the skew term use the undivided pairing of \(\zeta' f_\theta\) with the output. In the local envelope variable after the same normalization its coefficient on each \(f_{n+j}\) is \(O(d^{h+\tau}/n)=O(1/(nL))\), proving the same bound. Choose \(c\) sufficiently small.

Sample the \(z\) intervals at spacing at most \(c/L\). For each \(n\) the spatial inputs so obtained span a complex space of dimension \(O_\epsilon(L)\). Include their conjugates and combine these spaces for all sufficiently large \(n\le M=T^{D/q}\) and all rows, with the cutoff \(M\) chosen per row. The total dimension is \(O_\epsilon(T)\) since \(L=n^{(h+\tau)/D}\). At a fixed row the actual frequency intervals \(\omega=n\Omega_0+I_i/n\) for different large \(n\) are disjoint, as are their negatives. Different rows use disjoint physical supports. Thus the spatial negative index on this combined subspace, integrated over real frequency and divided by \(2\pi\), is at least the sum over rows of
\[
             \frac1\pi\sum_{n_0\le n\le M}\frac1n
                                    \sum_i k_i |I_i|.
\]
Apply (2) of 19-slope. The dimension cost \(O_\epsilon(T)\) is negligible after division by \(T\log T\), and \(\log M=(D/q)\log T\). Sending \(\epsilon\) to zero gives the lower bound of (1).

## Global upper localization

Fix a common shifted temporal grid \((2\pi j+\varphi)/T\) in the complexification, as in 19-morse-equality. Use a small fixed kinetic loss for harmonics by the mesh of 19-quadratic, which does not depend on this grid. Use the saddle and scalar estimates of 19-morse-count on a partition of squares in physical space, with a single fixed smooth cutoff \(\chi\) near each row under consideration on disjoint charts. Take \(0<\epsilon\ll1\) and reserve an \(O(\epsilon)\) fraction of energy for all auxiliary costs.
 Regular charts and all other finite turns cost \(O_\epsilon(T)\) from this reserve by (4) of 19-morse-count and the scalar upper estimates. At a nonlisted interior quadratic point (\(\zeta'_0=0\)) use instead the zero-ratio estimate of 19-circle. This costs arbitrarily little relative to local energy on a small collar before cutoff differentiation. After cutoff use the bounded- and high-frequency argument of 19-morse-count (3) there. In detail, for bounded frequencies pin sufficiently many low spatial coefficients of the output, and for high frequencies discard finitely many low angular orders at \(O(1/|\omega|)\) relative cost, taking the high-pass threshold sufficiently large to make the cutoff derivative cost small. The bounded-frequency cost remains \(O_\epsilon(T)\). Choose these collars first and cover any transition regions by the regular argument.

On a listed chart choose constants \(0<r<1<A\), with \(r\) needed only when \(h+\tau>0\). For each \(n=|m|\) put a radial cutoff \(\psi_n\) in \(y=x/d\), one for \(|y|\le A\) and zero for \(|y|\ge2A\), additionally zero for \(|y|\le r\) and one from \(2r\) upward on the inner transition when needed. Use smooth scaled sine and cosine transitions with smooth complementary square root. Use also a real angular selector \(P_m\) between zero and one, supported in
\[
                      N\le |m|\le B M,\qquad M=T^{D/q},
\]
one from \(2N\) to \(BM/2\), smoothly transitioned at the indicated scales. Here \(N,B\) are large fixed constants. For \(N\) sufficiently large the radial cutoffs of all selected modes lie where \(\chi=1\).

The main output \(u^\sharp_m=P_m\psi_n u_m\) uses at most \(1+\epsilon\) times the kinetic energy on these disjoint charts. Indeed the multiplier symbols vary by \(O(1/N)\) between neighboring angular orders uniformly in position by scaling. In the normalized frame used to define \(G_*\) they commute past the metric square root with operator norm error \(O(1/N)\) by angular convolution and the uniform summable first Fourier moment. For radial derivatives of the cutoffs, compare to the angular energy on the band. The square-root relative cost is bounded by a constant times
\[
                 \sup_{n\ge N}\sup_x |x|^\tau |\partial_x\psi_n|/n .
\]
This is \(O_{r,A}(1/L_N)\) if \(h+\tau>0\), \(L_N=N^{(h+\tau)/D}\), and \(O(1/A)\) when \(h+\tau=0\). Take \(A\) large then \(N\) large. The resulting main kinetic multiplier can be taken to be \(1-C\epsilon\) for an absolute fixed loss factor \(C\), by increasing the preliminary reserve by fixed factors.

The remaining potential has weights
\[
              \chi^2(1-P_m^2)+\chi^2 P_m^2(1-\psi_n^2).
\]
Use the diagonal scalar bounds of 19-morse-count (4) with a small fixed coefficient paid from the reserve, applying these square-root multipliers to inputs. The same derivative bounds hold on the complementary cutoffs and the fixed cutoff derivatives are controlled by angular energy. The fixed kinetic coefficient need not depend on \(r,A,N,B\) once these meet the indicated bounds. All multipliers commute with the output operator, and they are the same for all temporal frequencies of a given order, so time Dirichlet regularization on the original tests applies. In the scalar arguments the grids remain equally spaced and all endpoint counts are uniform under phase shifts, as in 19-morse-equality.

The first group costs \(O_{\epsilon,N}(T)\) by the fixed-order estimate and the large angular cutoff of 19-rotational-count for \(B\) sufficiently large. The outer part of the second costs nothing for \(A\) sufficiently large by the exterior estimate there. Indeed \(|c/\Omega'|\lesssim_\epsilon (Ad)^{-D}\) for the scalar coefficient, and the derivative of \(w|w|\) gives a ratio \(O_\epsilon(A^{-D})\) against positive terms since \(n=d^{-D}\).

For the inner part when \(h+\tau>0\), the shell estimate in 19-rotational-count on each dyadic size \(l\le 2rd\) costs
\[
        C_\epsilon T (l^{h+1}+l^{h+\tau}/n)(1+\log_+(d/l)).
\]
The scalar coefficient has order at least \(h\), since
\(p-2+\tau=2h+\tau\ge h\). Thus the total inner cost after summation to \(BM\) is
\[
             O_\epsilon\big(r^{h+\tau}(1+|\log r|)\big)T\log T
\]
for large \(T\), since \(d^{h+1}=1/n\) and both shell powers are positive. This can be made arbitrarily small for fixed \(\epsilon\).

## Upper count of the main terms

Work on one such chart and keep the chosen \(r,A,B\) fixed. At each temporal frequency there is at most one signed order \(m\) with \(|\omega-m\Omega_0|<\Omega_0/3\). Conjugate negative frequencies when needed. At all other orders the absolute potential on main outputs costs an arbitrarily small fraction of kinetic energy as \(N\) increases. Indeed on each support \(|m||\Omega-\Omega_0|\lesssim_A 1/|m|\), so \(|\Omega-\omega/m|^{-1}\lesssim |m|\), against angular energy controlling a constant times \(|m|^2\) per squared norm. At the exceptional positive order \(n\) set \(z=n(\omega-n\Omega_0)\).
 For \(|z|>Z_A\) with \(Z_A\) sufficiently large the same absorption follows from \(|\Omega-\omega/n|^{-1}\le 2 n^2/|z|\).

In the remaining case truncate the main output by an angular multiplier equal to one at \(n\), between zero and one, supported within distance \(\sqrt n\), with Lipschitz constant \(O(1/\sqrt n)\). This keeps precisely the central coefficient for use in the potential and increases kinetic energy by relative \(O(1/\sqrt n)\) at most by the preceding metric commutator. No radial differentiation of this multiplier occurs. As neighboring scales have ratio tending to one, the output after truncation is supported in a fixed enlarged scaled interval, separated from zero when \(h+\tau>0\) (use two intervals where appropriate). Thus the main cost at each such grid point is bounded by the compact-output index \(K_n(z)\) of (2), keeping only the central potential with the sequence of cutoffs already incorporated in the output, angular offsets \(|j|\le\sqrt n\), and a fixed kinetic multiplier \(\kappa_1=1-O(\epsilon)\). The comparison follows by imposing a nonnegative subspace of that codimension on the image. For an upper bound use the full zero-trace Sobolev space on the enlarged intervals with only the central trace constraints. These inequalities are on the unrestricted frequency coefficients after the auxiliary reserve estimates on the summed forms.

For precision one may instead define \(K_n(z)\) using only the condition \(|z|\le Z_A\) and the same Sobolev space with the central trace constraints, and put it zero outside. It is measurable. Away from zero and the finitely many parameter values where a root crosses an interval endpoint, a smooth coordinate change fixing endpoints identifies nearby trace subspaces, and the potential forms are continuous by simple-root division and Hardy. Thus the strict index is lower semicontinuous there. Values at zero can be excluded by avoiding countably many grid phases.

Average over the common uniform phase \(\varphi\). For one row the expected cost is at most
\[
           \frac T\pi\sum_{N\le n\le BM}\frac1n
                           \int_{-Z_A}^{Z_A} K_n(z)\,dz ,
\]
using both signs and \(d\omega=dz/n\) on each resonant window. Some single phase gives no more than the sum of these upper bounds over all rows, while all earlier costs were uniform in phase. For any fixed \(\kappa<\kappa_1\) near one the local comparison after (2) gives \(\limsup_n K_n(z)\le k(z;\kappa)\) almost everywhere with an integrable majorant. The limsup of the integrals is therefore bounded by \(\int k(z;\kappa)\,dz\). Finite initial orders cost \(O(T)\), and the logarithmic average has the same upper bound after division by \(\log M\).

Divide by \(T\log T\), take the limsup in \(T\), then let the auxiliary inner error tend to zero at fixed \(\epsilon\), and finally send \(\epsilon\) to zero taking \(\kappa\uparrow1\). All fixed angular and radial cutoffs were free to depend on these parameters before the limit in \(T\). The continuity of the integrated counts proved at the start gives (1).
