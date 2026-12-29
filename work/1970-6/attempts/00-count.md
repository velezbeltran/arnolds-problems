# [1970-6](../../../catalog/1970/1970-6.json) · A leading counting law for every smooth steady Euler flow on a closed surface

29 December 2026 UTC. **Candidate theorem.** Use the strict negative index and crossing identity of [19-weyl](19-weyl.md), the harmonic and dyadic reductions of [19-quadratic](19-quadratic.md), the fixed-window bound in [00-subquadratic](00-subquadratic.md) and the local lemma [00-cylinders](00-cylinders.md).

Let $X$ be a smooth stationary incompressible Euler field on a connected closed oriented Riemannian surface $\Sigma$, with flow $\phi_t$ and vorticity $dX^\flat=\zeta\,d\mu$. Write $N(T)$ for the number of times in $(0,T)$ conjugate to zero, with real multiplicity. The following description uses only the regular values of vorticity.

On each annulus of regular vorticity circles use coordinates $r=\zeta$, $\theta$ modulo $2\pi$ in which area is $w(r)\,dr\,d\theta$. Then $X=\Omega(r)\partial_\theta$. Let $E$ consist of the circles with
$$
                         \Omega\ne0,\qquad \Omega'=0 .
$$
This definition does not depend on the choice of angular origin. On these circles set $P(x)=2\pi/|\Omega(\zeta(x))|$ with the velocity taken on that component and write $F_t(x)=D\phi_t(x)$. Then
$$
 \boxed{\displaystyle
 \lim_{T\to\infty}\frac{N(T)}{T^2}
 =\mathcal C=
 \frac1{192\pi}\int_E |d\zeta_x|^2
       \left(\frac1{P(x)}\int_0^{P(x)}
          \frac4{2+\mathrm{tr}(F_t(x)^*F_t(x))}\,dt\right)d\mu(x).}
 \tag{1}
$$

In particular $\mathcal C>0$ exactly when $E$ has positive area, even if no annulus of common period occurs. In the zero case the conclusion is only $o(T^2)$. This is not a criterion for absence of conjugate points.

## Local formula and the relevant circles

The regular values form countably many intervals. Over each such interval the level circles continue by the transverse flow of $\nabla\zeta/|d\zeta|^2$ on every compact subinterval. Use the normalized area coordinates of 00-subquadratic, so there are countably many disjoint cylinders covering the preimages of these values. Preimages of the remaining values outside $d\zeta=0$ have area zero as explained there. The subset $\Omega=0$ is null on these cylinders. Indeed at a nonisolated zero also $\Omega'=0$, giving $dX^\flat=0$ on that circle and hence $r=0$. There is just one such coordinate value per cylinder. Isolated zeros are countable.

Up to null sets, $E$ is the set where $\Omega\ne0$ and **all** positive-order derivatives of $\Omega$ vanish. A zero of $\Omega'$ at which a higher derivative is nonzero is isolated by Taylor expansion. Hence we may work inside the countably many open cylinders where $\Omega\ne0$, using the relatively closed set of flat points just described. We use $E$ for this representative below.

Write $g$ for the coordinate matrix of the metric and $B_r(\theta)=w(r)g(r,\theta)^{-1}$. The contribution in (1) from any one cylinder equals
$$
                 \int_{\{r:\ (r,\theta)\in E\}}
                           \frac{A(B_r)}{48\pi}\,dr ,
 \tag{2}
$$
where $A$ is the cotangent-plane area in 00-cylinders.
Indeed at a point of $E$ the derivative of the flow in coordinate frames is the identity for every time. For a covector $\xi$ of metric norm one, put $e=J\xi^\sharp$. Then $|\xi_\theta|/w=|d\zeta(e)|$ and
$$
 p_{B_r}(\xi)=|d\zeta(e)|\,P^{-1}\int_0^P |F_t e|^{-2}\,dt .
$$
This follows because the metric at time $t$ is evaluated at angle $\theta+\Omega t$ and $|F_t^{-\top}\xi|=|F_t e|$. Passing from an orthonormal cotangent frame to coordinate covectors multiplies area by $w$. Thus $A(B_r)$ is $w/2$ times the angular integral of this squared expression, independently of the base angle. Integrate over that angle and apply the angular change of variables of [00-weyl](00-weyl.md) on the single circle. The base measure $d\theta$ is preserved, the period is common there, and the derivative has the period too. This gives precisely (2).

## Scalar variation on the selected cells

For a stream variation $Y_0=J\nabla f$ put $y(t,x)=f(t,\phi_t x)$. Denote the pullback metric by $g_t$. Its area is unchanged. The kinetic term in the index is
$$
              \mathcal K=\int_0^T\int_\Sigma |dy_t|_{g_t}^2\,d\mu\,dt .
$$
The derivative subscript on $y$ denotes time. The skew term is
$$
 \mathcal S=\int_0^T\int_\Sigma (M y)y_t\,d\mu\,dt,\qquad
                  M=J\nabla\zeta\cdot\nabla,
$$
as in 19-quadratic by invariance of area and vorticity. In these coordinates $M=w^{-1}\partial_\theta$.

Select a compact subset $K\subset E$ made of full circles in finitely many compactly contained cylinders with $\Omega\ne0$. For each $T$ use grid cells in $r$ of length $\ell=T^{-1/3}$ meeting $K$ and include the corresponding full circles. Use closed cells, ignoring overlap on their ends in integrals. Write $V_T$ for their union. They are eventually interior to fixed larger compact subcylinders. In each cell choose a point $r_*$ from $K$. For every fixed positive integer $j$,
$$
    |\Omega(r)-\Omega(r_*)|+|\Omega'(r)|=O_j(\ell^j)
$$
uniformly in those cells by Taylor's theorem. Therefore the coefficient matrix $w\,g_t^{-1}$ for the material kinetic term is uniformly within $o(1)$ of
$$
              B_{r_*}(\theta+\Omega(r_*)t),\qquad 0\le t\le T.
$$
Indeed the shear entry $t\Omega'(r)$ and phase change $t(\Omega(r)-\Omega(r_*))$ both tend uniformly to zero, and the original metric is uniformly continuous and elliptic there. The skew term is exactly $\int y_\theta y_t$ against coordinate measure and time, without any approximation.

For fixed $b>0$, take the sum over these cells of the negative indices of their restrictions of $b\mathcal K+\mathcal S$ with either all free or all Dirichlet radial boundaries. By the local lemma, squeezing between kinetic coefficients $b(1\pm o(1))$, this sum divided by $T^2$ tends to
$$
                   b^{-2}\int_K d\mathcal C ,
 \tag{3}
$$
where $d\mathcal C$ denotes the measure in (1). Indeed $\ell T/\log(2+T)\to\infty$, the sum of the widths is bounded, and the indicator of $V_T$ converges to that of $K$. Now use the continuity in (2).

For $b=1$ the Dirichlet sum is a lower bound on $N(T)$. Extend the streams by zero. At every fixed $T$ this gives finite-energy material variations with the prescribed time endpoints. Approximation by smooth compactly supported tests in the cells suffices on any finite-dimensional negative space, by continuity in the time $H^1$ norm with values in spatial $H^1$. Exhaust $E$ by such compact sets to obtain the lower bound in (1).

## Controlling discarded skew terms

For a real measurable multiplier $0\le h\le1$ constant on the circles and constant off the chosen cylinders, let $\mathcal S_h$ denote the skew term with factor $h^2$ in the integrand. It does not depend on the spatial additive constant in $y(t)$ by circle integration. Write $\nu_h(\alpha,T)$ for the negative index of $\alpha\mathcal K+\mathcal S_h$ on global smooth stream variations with fixed zero endpoints, $\alpha>0$. In the transported estimate of 19-quadratic we may replace
$$
                     C=|M|^{1/2}\Lambda^{-1}
               \qquad\text{by}\qquad C_h=hC .
$$
Indeed $h$ as a multiplication operator commutes with both scalar flows since they preserve every selected level circle. Thus it commutes with $U_t$, $|M|$ and its polar sign $S$. Here the output space can be full scalar $L^2$ including constants, with $M$ and its polar sign zero there. The normalized input $u=\Lambda(\partial_t+X)f$ is still mean-zero. The time integral of $\langle S U_s C_h u(s),U_t C_h u(t)\rangle$ over $s<t$ is exactly $\mathcal S_h$. This uses no derivative of $h$. Consequently the dyadic upper estimate applies, with the index bound multiplied by $\alpha^{-2}$ and with no harmonic cost.

**Fixed smooth remainder.** For smooth fixed $h$ of this kind,
$$
 \limsup_{T\to\infty}\nu_h(\alpha,T)/T^2
       \le C_0\alpha^{-2}\int_E h^4 |d\zeta|^2\,d\mu
 \tag{4}
$$
with an absolute constant $C_0$. In (2) of 00-subquadratic the symbol gets the extra factor $h^2$ before squaring. In detail $A_{L,h}=h A_L h$ and $|M|^{1/2}$ commutes with $h$, so the elliptic majorant used **between the two contractions** has $V_L$ replaced by $hV_L h$. The new weight $h^4$ survives the two-time transfer since $h$ is invariant. Both forward and reverse stretches diverge in norm off $E$ almost everywhere where $d\zeta\ne0$ by the shear entry, so the contribution outside $E$ vanishes as $L\to\infty$ by dominated convergence. On $E$ use $4/(2+\mathrm{tr}(F_t^*F_t))\le1$ in the weighted version of (3) there. Take $T\to\infty$ first, then $L\to\infty$.

**Small measurable remainder.** For $h$ supported on circles with radial coordinates in measurable sets of total length $\lambda$ in fixed finitely many compact subcylinders,
$$
              \nu_h(\alpha,T)\le C_1\alpha^{-2}\lambda T^2 ,
 \tag{5}
$$
where $C_1$ may depend on those subcylinders but is independent of $h$ and $T$. This estimate permits the set to vary with $T$.

Indeed on the cylinder $|M|^{1/2}$ is multiplication by $w^{-1/2}|m|^{1/2}$ in angular mode $m$, by the explicit circle flow. Multiplying $\Lambda^{-1}u$ by a smooth fixed radial cutoff equal to one on the compact subcylinder and extending by zero to a rectangular torus gives a bounded map to ordinary $H^1$, by Poincaré on the closed surface. Thus it suffices to estimate
$$
        h\,|\partial_\theta|^{1/2}(1-\Delta_{\rm flat})^{-1/2}
$$
on these fixed tori. The $w$ factors cancel in the output norm. Singular values above $\tau>0$ number at most $C\lambda\tau^{-4}$. In fact restrict first to spatial frequencies of length at most $R$. The squared Hilbert–Schmidt norm is bounded by $C\lambda R$ for $R\ge1$ by the constant modulus of the normalized exponentials and summation of $(1+|\xi|)^{-1}$ over a planar grid. The remaining operator has norm at most $R^{-1/2}$. For $0<\tau\le1$ take $R=4/\tau^2$ and use the squared norm sum on the retained block at threshold $\tau/2$. For $\tau>1$ the displayed operator is contractive. The bound transfers to $C_h$ by the bounded input map and finite direct sum.

Thus $s_j(C_h)^2\le C\sqrt{\lambda/j}$. The finite-time dyadic estimate with $d\le C'\sqrt\lambda$ gives (5).

## Upper bound

Take $0<\eta<1/4$. Impose the harmonic mesh constraints of 19-quadratic at cost $O_\eta(T)$ in dimension. On the resulting subspace the full index is bounded below by $(1-\eta)\mathcal K+\mathcal S$ in the scalar variable. The map to that variable modulo constants is injective on strictly negative subspaces.

Choose any previously allowed $K$ and a relatively compact open radial neighborhood $O$ in the fixed cylinders, with the total radial length of $O\setminus K$ less than $\lambda$. Choose smooth $0\le h\le1$ vanishing near $K$ and equal to one off $O$, constant along the circles. For large $T$, $V_T$ lies in the zero set of $h$ and contains $K$. Put
$$
        h_T=\sqrt{1-\mathbf1_{V_T}-h^2}.
$$
This is supported, up to null sets, in $O\setminus K$. Split the scalar form as
$$
 \big[(1-3\eta)\mathcal K+\mathcal S_{\mathbf1_{V_T}}\big]
       +\big[\eta\mathcal K+\mathcal S_h\big]
       +\big[\eta\mathcal K+\mathcal S_{h_T}\big].
$$
The index of the first bracket is bounded by the free sum in (3) at $b=1-3\eta$. Indeed discard the nonnegative kinetic energy outside $V_T$ and restrict the scalar variation to each cell modulo its spatial constants. The skew term on each cell is unchanged by this quotient, and the restriction is injective on a negative subspace.

By subadditivity of the negative index, (3)–(5) imply
$$
 \limsup N(T)/T^2 \le
 \frac{\int_K d\mathcal C}{(1-3\eta)^2}
 +\frac{C_0}{\eta^2}\int_{E\setminus K}|d\zeta|^2\,d\mu
 +\frac{C_1\lambda}{\eta^2}.
$$
First send $\lambda$ to zero for fixed $K$ and fixed enclosing compact cylinders. Next exhaust $E$ by $K$, and finally send $\eta$ to zero. This proves (1). Including the terminal time does not change the limit by comparison with the counts at $T$ and $T+1$.
