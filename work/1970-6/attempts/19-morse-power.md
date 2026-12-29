# [1970-6](../../../catalog/1970/1970-6.json) · Power-growth coefficient without rotation symmetry

29 December 2026 UTC. Candidate extension of [19-power-count](19-power-count.md). Use the hypotheses of [19-closed-count](19-closed-count.md), including nondegeneracy of all zeros, finite-order angular criticalities and at least one strict power entry in the list of [19-morse-count](19-morse-count.md). Thus no rotational symmetry, global stream or critical value separation is required. We use the scalar estimates and saddle control of those notes and the short angular bandwidth method of [00-cylinders](00-cylinders.md). The equality refinement in 19-morse-equality is unnecessary for a strict power.

## Statement

Use the oriented action charts \(ds\,d\theta\), \(X=-\Omega\partial_\theta,\ \Omega>0\). Write \(x=s-s_0\) at a circle or center with
\[
 \Omega=\Omega_0+b x^p+O(x^{p+1}),\quad
 \zeta'=a_0 x^h+O(x^{h+1}),\qquad a_0 b\ne0,\quad p>2+2h .
\]
Let \(\tau\) denote the center indicator. Put
\[
 q=p-1+\tau,\quad D=p-1-h,\quad \delta=(2h+\tau+1)/q<1.
\]
With \(G\) the inverse metric matrix in the action chart, use the angular matrix
\[
 G_*(\theta)=\lim_{x\to0}
 \operatorname{diag}(|x|^{-\tau/2},|x|^{\tau/2})
 G(s,\theta)
 \operatorname{diag}(|x|^{-\tau/2},|x|^{\tau/2}).
\]
For centers use the smooth polar charts of 19-morse-count, where this limit is smooth positive and convergence holds with all angular derivatives by the smooth Cartesian change of coordinates. Write \(G_y\) for the conjugation of \(G_*\) by \(\operatorname{diag}(|y|^{\tau/2},|y|^{-\tau/2})\) on both sides.
 For \(y\) real at an interior turn, and on the corresponding open half-line at a center, put
\[
 a=a_0 y^h,\qquad \lambda=p b y^{p-1},\qquad
 p_y(\xi,\eta)= |a\eta|\int_0^1
      \left\langle\frac1{|(\xi+u\eta\lambda,\eta)|_{G_y(\theta)}^2}\right\rangle du ,
\]
where brackets are normalized angular average. Then with \(\delta_*\) the smallest exponent parameter in this list, the count from zero with real multiplicity satisfies
\[
       \lim_{T\to\infty}\frac{N(T)}{T^{2-\delta_*}}
         =\frac1{96\pi}\sum_{\delta=\delta_*}\int\!\!\int_{S^1}
                       p_y(v)^2\,dv\,dy.                            \tag{1}
\]
Each integral is finite positive by comparison with \(G_*=\mathrm{Id}\), evaluated in 19-power-count. The angular inverse average is taken before squaring.

## The bounded scaled chart

Use the same scales as in 19-power-count,
\[
          d=T^{-1/q},\qquad M=d^{-D},\qquad
          L=M d^{1-\tau},\qquad LM=T^{2-\delta}.
\]
Fix a compact interval \(I\) of \(y=x/d\) in the allowed range, avoiding zero at a center. In this chart work with complex streams in the two angular bands
\[
                      e\le |m|/M\le B
\]
for fixed \(0<e<B<\infty\). Give the kinetic energy a fixed multiplier \(\kappa>0\). Use zero time endpoints and either free or zero radial boundary conditions. In material coordinates \(Y(t,s,\theta)=f(t,s,\theta-\Omega t)\), \(u=t/T\), the normalized form is
\[
 \int_0^1\!\int_I\!\left\langle
      \kappa |\mathcal D_u Y_u|_{G_T}^2+
      a_T\operatorname{Re}(M^{-1}Y_\theta\overline{Y_u})
                              \right\rangle dy\,du ,
\]
where \(Y_u\) denotes differentiation and
\[
\begin{split}
 \mathcal D_u&=(L^{-1}\partial_y+u\lambda_T M^{-1}\partial_\theta,
                                          M^{-1}\partial_\theta),\\
 \lambda_T&=T d^\tau\Omega'\to\lambda,\qquad
 a_T=T d^\tau\zeta'/M\to a,\\
 G_T&=N G(s_0+dy,\theta-Tu\Omega(s_0+dy))N,\qquad
 N=\operatorname{diag}(d^{-\tau/2},d^{\tau/2}).
\end{split}
\]
Indeed this is the material gradient by the chain rule, multiplying the time-normalized form by \(d^\tau/(dM^2)\). The quantity \(s_0+dy\) here means \(s_0+d\cdot y\). Uniformly on \(I\),
\(G_T=G_y(\theta-Tu\Omega(s_0+dy))+o(1)\).

**Local limit.** The index divided by \(ML\) tends to
\[
 \frac1{2\pi}\int_I\int_{e\le|\eta|\le B}\int_\mathbb R
       \#\{j\ge1:p_y(\xi,\eta)>2\pi\kappa j\}\,d\xi\,d\eta\,dy .      \tag{2}
\]
The index here is complex dimension and both signs are included. The band is closed under complex conjugation, so it is also the corresponding real count.

### Averaging and time nodes

Use radial Sobolev norm
\(\|v\|_*^2=\int \langle |v|^2+|L^{-1}v_y|^2\rangle dy\).
All kinetic forms on \(Y_u\) before multiplication by \(\kappa\) are uniformly comparable to this squared norm on the given band. The skew pairing on \(Y,Y_u\) is bounded in these norms. Constants throughout this local proof may depend on \(I,e,B,\kappa\).

Subdivide the radial interval into finitely many pieces of mesh at most \(\epsilon\), and time into finitely many steps of mesh at most \(\epsilon\). Use fixed subdivisions while \(T\to\infty\). In each radial piece freeze \(a,\lambda,G_y\) at one sample point \(y_*\), and also freeze the argument of \(\Omega\) in the fast translation there. This costs \(o(1)\) in uniform coefficient error as the mesh tends to zero after \(T\to\infty\), since \(Td |\Omega'|=O(d^{1-\tau})\) here, and the fast angle enters only a bounded smooth matrix. Freeze the slow factor \(u\) in the first gradient component on each step. Keep the fast translation unchanged in time. As in 19-power-count replace \(Y\) in the skew term by the left node on each step. The errors are absorbed by arbitrarily small changes of \(\kappa\), since the skew error uses Poincaré on each step for the left-node difference, and on the full time interval for varying \(a\). Bracket by zero and free radial conditions at the radial cuts.

For a step of length \(l_t\) let the frozen positive operator \(G_0\) on the band with inner product of \(\|\cdot\|_*\) be given by the kinetic energy with zero fast angular shift. The actual frozen-step operator \(G(u)\) is its unitary angular conjugate. On prescribed endpoint increment \(v\), the minimal kinetic cost without multiplier is
\[
             \langle H^{-1}v,v\rangle_*/l_t,\qquad
             H=l_t^{-1}\int_{\rm step} G(u)^{-1}du ,
\]
by using derivative \(G(u)^{-1}H^{-1}v/l_t\). Indeed the cross term with every zero-increment remainder vanishes. The approximated skew term uses only nodes. Replace \(H\) by the angular average of the conjugates of \(G_0^{-1}\), changing the operator norm by \(O((T l_t)^{-1})\), since the fast period in \(u\) is \(O(1/T)\). Uniform coercivity absorbs this error by further arbitrarily small changes in \(\kappa\).

### Boundary costs

The averaged operator is diagonal in angular order, with block
\(\Pi_m G_0^{-1}\Pi_m\), where \(\Pi_m\) is angular projection. Thus the inverse energy at order \(m\) is
\[
         \mathcal E_m(v)=
              \min_{\Pi_m z=v}\langle G_0 z,z\rangle_* .
\]
Here \(z\) lies in the entire allowed band. For any \(\gamma>0\), restricting this minimum further to \(|j-m|\le J\) changes it by a factor between one and \(1+\gamma\) for some fixed \(J\), uniformly in large \(T\), steps, orders, and boundary conventions. In fact the metric matrix at the sample point can be approximated uniformly by angular trigonometric polynomials of bounded degree. The resulting energy operators in the radial norm have bounded angular bandwidth and approximate \(G_0\) uniformly because the scaled angular derivative is bounded on the band. Approximate their inverses by polynomials on the common positive spectral interval. This provides a bounded bandwidth approximation to \(G_0^{-1}\). Now project the exact minimizer
\(G_0^{-1}(\Pi_m G_0^{-1}\Pi_m)^{-1}v\)
onto the strip. The constraint remains true and the norm error is arbitrarily small relative to \(\|v\|_*\). This is the argument of [00-cylinders](00-cylinders.md), (6).

For each \(m\) the finite-strip nodal index can be taken on the full constrained variables, including separate minimizing variables \(z\) on each time step with \(\Pi_m z\) equal to the corresponding node increment. The skew term uses only the original nodes. Thus imposing zero or periodic radial traces instead of free changes each such index by at most a fixed constant depending on \(J\) and the number of time nodes, by taking traces of all the variables and using the subspace codimension bound. The added variables away from the minimizer cost only positive energy. The periodic counts are finite by the next calculation, which also bounds the free ones by this same comparison. Hence the total cost is \(O_{\epsilon,\gamma}(M)=o(ML)\). Undo the strip restrictions in the periodic problem at another arbitrarily small kinetic multiplier cost.

### Periodic pieces

A radial piece of length \(l_y\) has scaled radial frequencies \(\xi=2\pi k/(L l_y)\), \(\eta=m/M\). The order \(m\) increment at that radial frequency has energy \(\mathcal E_m\) equal to its squared ordinary \(L^2\) norm times a scalar, since \(G_0\) also preserves radial frequency. The scalar is comparable to \(1+\xi^2\). Thus all sufficiently large \(|\xi|\) have zero nodal count by Cauchy and time Poincaré for linear interpolation of the nodes, using boundedness of \(a\eta\) (the left value on every step is bounded by the full derivative norm). Orders within distance \(J\) of either band edge cost at most \(O_{\epsilon,J}(L)=o(ML)\) in total by this frequency cutoff and the finite node count.

For the other orders and bounded \(\xi\), the scalar can be approximated uniformly to arbitrary relative accuracy by
\[
    g_{\rm eff}(u)
      =\left\langle |(\xi+u\eta\lambda,\eta)|_{G_{y_*}(\theta)}^{-2}
                                                   \right\rangle^{-1}
\]
at the sampled slow time and radial position. Indeed retain the strip of fixed sufficiently large \(J\). Factoring out the central exponential leaves the minimization over trigonometric polynomials of degree at most \(J\) and mean one. Replacing each scaled angular frequency by \(\eta\) gives relative error \(O(J/M)\) by coercivity and Parseval. In the resulting weighted norm the exact unrestricted minimizer is the reciprocal weight normalized to mean one. This family is compact in the continuous norm by the bounded frequency range and lower bound on \(|\eta|\). It admits uniform mean-preserving polynomial approximation. Take \(J\) sufficiently large then \(T\) large. This proves the scalar approximation together with the strip estimate.

Undo time discretization for these scalar forms, with further arbitrarily small kinetic multiplier error as in 19-power-count. The reciprocal time change \(d\sigma=du/g_{\rm eff}(u)\) and phase removal now give the integer count in (2) exactly for each continuous-time frozen-position form, with \(\kappa\) adjusted by the foregoing arbitrarily small slacks. Large \(|\xi|\) do not contribute to these forms either. The grid limit and refinement of the radial mesh are justified just as there by degree \(-1\) homogeneity of \(p_y\), which makes its positive-level sets null. More explicitly first choose the finite subdivisions and strip widths to meet a fixed desired kinetic slack, pass to the limit in the periodic sums as \(T\to\infty\), then let the slack go to zero with meshes tending to zero. The limiting integrated counts are continuous in all their frozen parameters by the common frequency cutoff and dominated convergence. This proves (2).

## Global comparison

The lower bound in (1) follows by zero extension on disjoint leading charts, with zero radial boundary in (2), then exhaustion. For each fixed time interval these material stream spaces allow smooth approximation of finite negative tuples by density. The real count is the complexified index, so the full two-band subspaces are permitted.

For the upper bound use the harmonic reduction from [19-quadratic](19-quadratic.md), spending \(O_\epsilon(T)\) dimensions and an arbitrarily small fixed kinetic fraction \(\epsilon\). In Eulerian variables let \(v=(\partial_t+X)f\), mean-zero in space, and write \(E=\int|dv|^2\) in spacetime. Work with smooth tests compact in time. Split the potential (2) of 19-morse-count by its fixed radial partition. Choose leading rows on disjoint charts with cutoffs \(\chi\) supported there and one near the row.

All nonleading charts may be assigned arbitrarily small fixed fractions of \(E\). Indeed the saddle estimate there allows the tails to be made as small as needed. On the remaining finitely many charts the diagonal comparison (4) there with a small fixed kinetic coefficient works, without any interior quadratic exception being needed.
 By 19-rotational-count the cost is \(o(T^{2-\delta_*})\), including at most \(O(T\log T)\) at interior quadratic points.

Fix \(e>0\) small. For each leading chart take an angular multiplier \(P\) with smooth symbol \(P_m\in[0,1]\) depending on \(m/M\), supported in the two bands of (2), one on \(2e\le |m|/M\le B/2\). Also take a radial cutoff \(\psi(y)\) with values in \([0,1]\), supported on an interval \(I\) as in (2), equal to one on a large central compact interval (excluding a small neighborhood of zero at a center). Choose it so that \((1-\psi^2)^{1/2}\) is smooth. Its support in the original variable is eventually where \(\chi=1\). Let \(P,\psi\) act on the Eulerian stream before pulling back. Both commute with the output map to \(v\) and with angular translation depending on the radial variable.

For fixed choices the main pieces obey
\[
         \sum_{\rm leading}\int|d(\psi P v)|^2\le (1+o(1))E .
\]
Indeed commute \(P\) through the square root of the inverse metric matrix normalized in the two components by \((|x|^{\tau/2},|x|^{-\tau/2})\). This matrix and its square root have uniformly bounded angular derivatives of all orders, giving \(O(M^{-1})\) commutator norm by the first Fourier moment, exactly as in 19-circle. The weights commute with \(P\). Derivatives of \(\psi\) cost \(O(L^{-1})E^{1/2}\) in norm for fixed \(e,I,\psi\), by angular control on the band and \(|x|^\tau=O(d^\tau)\) there. Use disjoint supports of the charts. Thus these main terms with kinetic multiplier \(1-O(\epsilon)>0\) fit in the budget while reserving another small fixed fraction of \(E\). Their negative dimensions are bounded using free boundaries in (2).

The remaining potential on the chart has weights, in angular modes,
\[
               \chi^2(1-P_m^2)+\chi^2 P_m^2(1-\psi^2).
\]
For both groups use the scalar estimates with a fixed small kinetic multiple paid from the last reserve. Indeed on each mode take the corresponding square root as a multiplier on the stream. In the diagonal norm of (4) in 19-morse-count, the angular multipliers are contractions. The new cutoff derivative in the second group costs \(O(L^{-1})E^{1/2}\) as above, and the fixed cutoff cost is bounded independently of the bands. Thus the fixed kinetic coefficient may depend on \(\epsilon\) but need not depend on \(e,B,I,\psi\) for all sufficiently large \(T\). In the scalar notation there, \(2c=\zeta'/\kappa_0+(\rho\Omega')'\), where \(\kappa_0\) is that fixed coefficient and \(\rho=|x|^\tau\), so \(c\) has the required order \(h\).

For the first group take \(B\) sufficiently large that \(|m|\ge BM/2\) does not contribute, by the shell cutoff in 19-power-count. The low orders cost at most
\[
             O_\epsilon(T)+C_\epsilon (2e)^{1-(h+1)/D}ML .
\]
For the second group the angular band is fixed in scaled variables. Choose the plateau of \(\psi\) to cover \(|y|\le A\), excluding only \(|y|<\epsilon_0\) in the pole case. Then the support of the second group is in the outer or innermost pieces of the scalar estimate, where the ratios to kinetic terms are bounded respectively by \(C_\epsilon/(e A^D)\) and \(C_\epsilon \epsilon_0^{h+\tau}/e\), just as in 19-power-count. Taking \(A\) large and then \(\epsilon_0\) small gives no contribution. Again all these multipliers are common to the whole temporal grid at each angular order.

Combine by subadditivity, letting \(T\to\infty\), then \(e\downarrow0\), then \(\epsilon\downarrow0\). In the main term one can enlarge to the full phase integral since it is nonnegative. The same polar summation as in 19-power-count takes (2) to the corresponding summand in (1) multiplied by \(\kappa^{-2}\), giving the claim. The coefficient depends on the metric around the critical orbit, even though the power of \(T\) does not require the angular matrix.
