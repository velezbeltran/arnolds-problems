# [1970-6](../../../catalog/1970/1970-6.json) · Growth for steady Morse streams, including separatrices

29 December 2026 UTC. Candidate extension using [19-rotational-count](19-rotational-count.md) for the scalar counts, [19-circle](19-circle.md) for one local threshold, [19-quadratic](19-quadratic.md) through (2) for harmonics and the index identity (4) of [19-weyl](19-weyl.md).

## Statement

Take a smooth stationary Euler field on any closed oriented Riemannian surface with global Morse stream \(H\). Write \(X=J\nabla H,\ \zeta=\Delta H\). No assumption of distinct critical values or symmetry is made. On annuli of regular circles take action coordinates of area \(ds\,d\theta\), normalized orbit angle of period \(2\pi\), \(H'=-\Omega<0,\ X=-\Omega\partial_\theta\). The angular speed extends smoothly through a center in the one-sided area coordinate, and tends to zero at a saddle. Suppose each critical point of the angular speed, including those at centers, has finite order. The saddle ends will have no such points sufficiently close to the end.

Assign each such point the numbers
\[
   \Omega=\Omega_0+b(s-s_0)^p+O(|s-s_0|^{p+1}),\quad b\ne0,\quad
   p\ge2,\qquad h=\operatorname{ord}_{s_0}\zeta',\qquad
   \tau=\mathbf1_{\rm center}.
\]
The order \(h\) can be infinite. Let \(N(T)\) count positive times strictly below \(T\) conjugate to zero with real multiplicities. Use the following finite list with baseline \(T\).

* For \(p>2+2h\), include \(T^{1+(p-2-2h)/(p-1+\tau)}\).
* For \(p=2+2h\), include \(T\log T\), subject to the next rule.
* At an interior critical circle with \(p=2\), set \(c_*=-\zeta'(s_0)/b\) and let \(\Gamma\) be the positive threshold of 19-circle for the inverse metric there. Delete this circle's entry if \(0<c_*<\Gamma\). At \(c_*=\Gamma\) retain the entry for the upper bound only.

Then \(N(T)\) is bounded above by a constant times the largest upper entry. It is bounded below by a positive constant times each retained superlinear lower entry for large \(T\). Thus except for a possible threshold equality this specifies the growth order, with one convention. When only the linear baseline applies, \(N(T)/T\) has a finite limit, positive unless \(N\equiv0\), by the superadditivity argument in 19-rotational-count. This result does not classify that zero case. In particular the hypotheses cover analytic metric and analytic Morse stream whenever there is no common period on the connected surface. The latter assertion uses the analytic identity theorem applied to any time map equal to the identity on an annulus.

## Geometry, including coincident saddle values

The usual regular circle coordinates are obtained by choosing a transverse section, normalizing time to an angle and absorbing the transverse area density into \(s\). Vorticity is constant on each circle by steadiness. The center coordinates are smooth polar area coordinates by the construction in [19-center](19-center.md). In brief, in Morse coordinates where \(H-H_0\) equals plus or minus squared radius divided by two, make the area density radial by adding to the polar angle the mean-zero angular primitive of the density divided by its rotational mean minus one. This is smooth in Cartesian coordinates by convolution over rotations, vanishes at the origin and gives strictly increasing angles. Then use the radial area coordinate, smooth in squared radius with positive derivative in absolute value. Orient the angles and \(s\) together for the required sign. Rotation invariant smooth functions here are smooth in squared radius by even Taylor division. The construction is analytic with analytic data by convergent power series, as is normalized time on any regular circle band by analytic dependence of the return and the flow.

Near a saddle level \(H_*\) set \(z=|H-H_*|=e^{-l}\). Excise disjoint small Morse squares around all saddles of this value and disks about any centers of that value. Outside, the level consists of finitely many compact smooth arcs or circles by transversality at the square edges and compactness. Their continuations to small positive or negative level differences form smooth strips or annuli, by a smooth transverse field tangent to the edges near the crossing points. No additional outside parts occur for sufficiently small differences by compactness. The arcs assemble with hyperbola passages inside the squares to form a fixed finite collection of circle families on each side. This argument also gives ordinary regular circle charts where the level misses the squares. Thus away from the saddle families and center ends a compact set of regular circles remains. The finite-order assumption there implies finitely many angular frequency criticalities.

For any family passing through the squares use a section at an edge. Write \(P(l)\) for its period and \(Y(l,\theta)\) for physical position at fixed normalized angle. Then
\[
 P(l)\asymp l,\quad P'(l)\longrightarrow a_*>0,\qquad
 |\partial_l Y|\le C,\quad
 d\mu=\tfrac1{2\pi}P(l)e^{-l}dl\,d\theta,\qquad
 |d\zeta/dH|\le C .                                                   \tag{1}
\]
For the last bound take values on the transverse section. To see the first three, on one passage use absolute Morse coordinates \(x,y\) with \(xy=e^{-l}\), at edges \(x=\delta\) and \(y=\delta\). Choose their order so traversal uses \(x=\delta e^{-t}\), \(y=e^{-l+t}/\delta\), \(0\le t\le L=l+2\log\delta\). Physical travel time is the integral of a smooth positive area density \(b(x,y)\) against \(dt\), by Hamilton's equation. The derivative in \(l\) of a partial integral at fixed \(t\) is bounded since the integrand derivative is \(-y b_y\). For a full passage the derivative tends to \(b(0,\delta)-\int_0^\delta b_y(0,y)dy=b(0,0)\) by dominated convergence. The regular strips have bounded times smooth in the level parameter. Summing gives the period assertions, so \(\Omega=2\pi/P\) is eventually strictly decreasing in \(l\). At fixed angle the elapsed physical time from the section has bounded derivative, and the same holds after subtracting completed passage and strip times. Implicit differentiation of the partial integral gives bounded \(t_l\) since \(b\) is bounded below. This proves the position estimate on each passage, and on regular strips smooth flow dependence gives it directly. The area formula follows from orbit time and level coordinates. This proves (1).

## Index and saddle estimate

By the harmonic mesh in 19-quadratic we may spend \(O_\eta(T)\) dimensions and replace the kinetic energy on streams by \(1-\eta\) times itself for an upper bound, for any fixed small \(\eta>0\). Indeed on the mesh-constrained negative subspace projection to streams is injective by (2) there. Use smooth tests compact in time. Expand periodically in time at \(\omega=2\pi k/T\), with mean-zero spatial stream coefficient \(f\) and output \(u=(i\omega+X)f\), also mean-zero. The kinetic energy before the factor is \(E(u)=\int |du|^2 d\mu\). The skew term on the whole surface is the sum on regular annuli of
\[
      -2\pi\sum_{m\ne0}\int \frac{\zeta'}{w_m}|u_m|^2\,ds,
 \qquad w_m=\Omega-\omega/m,\quad u_m=-imw_m f_m,                   \tag{2}
\]
where subscripts are angular coefficients. Indeed globally the cyclic bracket identity gives \(\operatorname{Re}\int (J\nabla\zeta\cdot\nabla f)\bar u\,d\mu\), then \(J\nabla\zeta\cdot\nabla=\zeta'\partial_\theta\). At zeros use the undivided expression. No integration by parts across separatrices is involved.

**Claim.** The absolute potential on all saddle ends \(l\ge L_0\) costs \(o(1)E(u)\) as \(L_0\to\infty\), uniformly in \(\omega\), also with arbitrary multipliers between zero and one in (2).

On an integer shell \(j\le l\le j+1\), use also its enlargement \(j-1\le l\le j+2\). By (1), \(|\zeta'|\lesssim 1/j,\ |\Omega_l|\asymp 1/j^2\). If \(w_m\) has no zero on the enlargement, \(|\zeta'/w_m|\lesssim j\) on the shell by monotonicity. Otherwise the same bound holds with an extra factor \(1/|l-l_m|\), where \(l_m\) is the unique zero, and \(u_m(l_m)=0\). Measure \(ds\) in absolute value is comparable to \(j e^{-j}dl\) on the enlargement. Thus Hardy from \(l_m\), Cauchy, and Parseval bound the absolute sum on the shell by
\[
        Cj\,\|u\|_{L^2(\mathrm{enl})}
            \big(\|u\|_{L^2(\mathrm{enl})}+\|du\|_{L^2(\mathrm{enl})}\big).
\]
Here angular differentiation is unnecessary because \(|\partial_l u|\lesssim |du|\) by (1). By the global two-dimensional \(H^1\) to \(L^4\) bound and mean zero,
\(\|u\|_{L^2(\mathrm{enl})}\lesssim (j e^{-j})^{1/4} E(u)^{1/2}\).
Summing proves the claim. This estimate is the reason the separatrices incur no extra superlinear counts.

## Keeping the strict interior threshold

At every interior \(p=2\) circle with \(0\le c_*<\Gamma\) (including \(h>0\)), the uniform obstruction proof of 19-circle gives on a sufficiently short collar
\[
                \text{potential subtracted in (2)}\le(1-\delta) E(u)
                                                                    \tag{3}
\]
for compact radial support there and some \(\delta>0\), uniformly in temporal frequency. In this display the potential subtracted means the sum with positive prefactor \(2\pi\). Indeed that proof gives the ratio at most \(c_*/\Gamma+o(1)\) on shrinking collars. Normalizing time by \(\Omega_0\) there scales the vorticity and the quadratic frequency coefficient by the same factor, giving its parameter exactly \(c_*\). Choose disjoint such collars and smooth radial cutoffs \(\chi\) supported there, one near each circle. We claim that the sum of the corresponding potentials weighted by \(\chi^2\) costs at most \((1-\delta/2)E(u)\) after \(O(T)\) conditions, reducing \(\delta\) if needed.

For frequencies \(|\omega|\le W\) apply (3) to \(\chi u\), the output of \(\chi f\). Impose vanishing of a fixed finite set of low spatial Laplace coefficients of \(u\) to have \(\|u\|_2\le\epsilon E(u)^{1/2}\). By disjoint support the sum of the cutoff energies is then at most \((1+C\epsilon)^2 E(u)\). The number of these conditions is \(O_W(T+1)\).

For larger frequencies first apply an angular Fourier multiplier \(P\) on each collar, with symbol a smooth real function of \(m/N\) between zero and one, zero for \(|m|\le N\) and one for \(|m|\ge2N\). It commutes with the output operation. Then
\[
                   \sum E(\chi P u)\le (1+C/N)^2 E(u).
\]
Indeed the cutoff derivative costs \(O(N^{-1})\) in norm by angular Poincaré. Commute \(P\) through the smooth square root of the inverse metric acting on the gradient as in 19-circle, with operator norm error \(O(N^{-1})\) by the summable first moment of the angular Fourier coefficients. Discarded potential terms have \(|m|\le2N\), costing at most \(C N E(u)/W\) in absolute value once \(W>4N\sup\Omega\) by (2) and mean zero. Choose \(\epsilon\) small, \(N\) large then \(W\) large. This proves the claim.

## Upper counts on the remaining pieces

Complete these cutoffs and the saddle ends by a finite smooth radial partition of squares summing to one on the regular circles. Take the saddle cutoffs one near infinity, supported far enough out to spend arbitrarily little by the saddle claim. Choose all the preceding cutoffs with smooth complementary square roots, for example as sine and cosine on transitions. We may now reserve a fixed positive fraction of \(E(u)\) for the remaining charts after the harmonic loss, choosing \(\eta\) sufficiently small. These charts are regular except for possible single critical circles and center ends. A circle whose neighborhood was already counted by (3) needs no other cutoff near it.

On each remaining chart put \(x=|s-s_0|\) near the center or distinguished circle, and take \(\rho=x\) near a center, \(\rho=1\) elsewhere (on regular compact charts also use one). The inverse metric is uniformly comparable as a quadratic form to \(\operatorname{diag}(\rho,1/\rho)\) by the smooth polar construction. For the associated radial cutoff \(\chi\), keep only modes \(m\ne0\). The sum over these charts of
\[
             2\pi\sum_{m\ne0}\int
       \rho |(\chi u_m)'|^2+(m^2/\rho)|\chi u_m|^2\,ds
\]
is bounded by \(C E(u)\), using the bounded cutoff derivatives away from centers and global Poincaré. Thus we may allocate a fixed small positive multiple \(\lambda\) of this expression to (2) with the same cutoff squared.

For each \(m>0\) this gives exactly (1) in 19-rotational-count with \(R=\rho,\ f\) there equal to \(\chi f_m\), and
\[
                 2c=\zeta'/\lambda+(\rho\Omega')'                   \tag{4}
\]
after division by \(2\pi\lambda m^2\) and integration by parts. Indeed \(\rho |(w_m f)'|^2\) contributes \(-(\rho\Omega')'w_m|f|^2\) besides its derivative term. At a center the integrated boundary term vanishes since \(\rho\to0\), and all radial derivative energies are finite by smooth polar behavior. Negative orders follow by joint conjugation with time frequency reversal. The multipliers and cutoff used for (4) are independent of temporal frequency. Thus the Dirichlet regularization in 19-rotational-count applies on the original tests after summing temporal modes. The different treatment of (3) at bounded and unbounded frequencies does not affect that step.

The local scalar upper estimates there apply unchanged. They only used the smooth coefficient bounds and the indicated orders of \(\rho,\Omega,c\). In each high order a local test vanishes at the outer ends, and for a regular or weak center the remaining integration by parts produces no boundary term because \(\chi f_m\) vanishes at the pole. For the finitely many low orders the same endpoint counts work, including \(p=1\) at regular centers. The order in (4) is at least \(\min(h,p-2+\tau)\). This yields precisely the stated upper list or a smaller bound, since \(p-2+\tau>(p-2)/2\) except at an interior \(p=2\) circle, where all needed deletions were handled by (3). The combined linear conditions cost at most the sum of the separate counts and the linear mesh and low-frequency costs. Smooth tests suffice by the index identity, with conditions imposed only on their finite-dimensional negative subspaces.

## Lower counts

First consider a retained entry away from interior \(p=2\). Then \(h\le(p-2)/2<p-2+\tau\). Use single angular orders \(m\) on one fixed chart with real radial profile \(F\) and complex carrier \(e^{im\alpha t}\). The angular mean of the inverse metric has diagonal entries \(A\asymp x^\tau,\ D\asymp x^{-\tau}\), with \(A\) smooth even up to a center by angular averaging in smooth polar coordinates (\(A\) averages the squared angular coordinate vector by unit determinant). In the kinetic form the radial and angular derivatives of \(w_m F e^{im\theta}\) have zero real mixed product. With \(w=\Omega-\alpha\), the monochromatic index divided by \(2\pi m^2\) therefore equals
\[
        \int A w^2|F'|^2+
               [m^2D w^2-(\zeta'+(A\Omega')')w]|F|^2\,ds .
\]
Here \(\zeta'+(A\Omega')'\) has order exactly \(h\). The lower packet proof in 19-rotational-count applies with these bounds on \(A,D\). In detail, at distance \(l=\gamma m^{-1/(p-1-h)}\) take patches of length \(l^\tau/m\), detune by \(\beta l^{h+\tau}/m^2\) with sign matching this coefficient, and take \(\beta\) small followed by \(\gamma\) small. Variation of \(w\) is at most half that detuning, giving a negative saving of order \(l^{2h+\tau}/m^2\) per squared profile norm. A real time bump of length \(C m/l^{h+\tau}\) preserves negativity by the same calculation. The time derivative cross term integrates to zero since the product of bump and derivative has zero integral. Counting the disjoint patches and time supports gives exactly the lower growth in the list.

At an interior \(p=2\) point with \(c_*<0\), take \(w=b(v^2+\beta^2/m^2)\) in the Morse coordinate of 19-rotational-count and \(w F=g(mv)\), \(g(0)\ne0\) compact smooth real. The same transformed calculation gives a negative integral of order \(m\) for the divided form since \(\zeta'_0/b>0\), by choosing \(\beta\) small. Replacing the angular coefficient by \(D\) only changes a bounded term in the limit after division by \(m\). Thus a duration \(C m\) suffices as there.

For \(c_*>\Gamma\), normalize \(\Omega_0=1\) by fixed time rescaling and use the envelope construction of 19-circle. Choose a compact smooth envelope with finitely many angular offsets and strict negative limiting form. Its parameter \(q\) can be taken positive by continuity. For each sufficiently large integer \(m\) take \(R_*=q/m\), the Morse coordinate \(v\) as above, and \(\omega=m(1+b R_*^2)\), with \(b\) now normalized. The output is \(e^{im\theta}\) times the chosen envelope at \(v/R_*,\theta\). Its central coefficient vanishes at \(v=\pm R_*\). By that construction the unscaled index at frequency \(\omega\) is at most \(-c m\) for a fixed \(c>0\). The spatial input \(f\) has \(\|df\|_2^2=O(m^3)\). Indeed its central divisor is a constant times \(m^{-1}(1-(v/R_*)^2)\), with smooth division of the fixed profile at both roots, and the finitely many other divisors stay bounded away from zero with bounded derivatives in scaled coordinates. Thus a real time bump of duration \(C m\) adds only \(O(m/C^2)\) per squared time norm, preserving negativity. Both interior constructions supply \(\gtrsim T/m\) disjoint temporal tests for large \(m\le c'T\).

**Combination across orders.** Here the metric can mix angular orders, so disjoint orders alone do not guarantee orthogonality. The strict estimates just given save a fixed positive fraction of the entire positive kinetic energy of each packet, including its time cutoff. Indeed in the first construction that energy after division by \(2\pi m^2\) per norm is \(O(l^{2h+\tau}/m^2)\) by \(|\Omega'|\lesssim l^{p-1}\) and the patch bounds. In the two interior constructions the corresponding undivided kinetic energies per time norm are \(O(m^3)\) and \(O(m)\), respectively, by the displayed output profiles (the first uses output \(-im g(mv)\)). Within an order there is disjoint space or time support. Thus for each order packet space the same fixed strict margin works on its span.

Conjugate the inverse metric quadratic form by the inverse of \(\operatorname{diag}(\sqrt\rho,1/\sqrt\rho)\) on the two gradient components. The resulting matrix is uniformly positive with angular Fourier coefficients \(O((1+|j|)^{-2})\) uniformly, since at centers it is the smooth Cartesian metric form in a rotating frame up to constant scales. Approximate by a fixed angular trigonometric truncation of degree \(J\) with relative form error smaller than one quarter of the strict margin. In this approximated kinetic form choose central orders \(m\) in a fixed arithmetic progression with spacing greater than \(J\) plus twice the maximum offset. All cross terms between packets of distinct central orders now vanish, including in the unchanged skew term by (2). Returning to the true form still gives strict negativity on the span by the uniform relative bound. Such thinning preserves the power and harmonic sums giving the lower estimates. Complex negative dimensions bound the real count from below by complexification of the real index. This completes the proof.
