# [1983-5](../../../catalog/1983/1983-5.json) · A repeated transverse factor in the reflection test

29 December 2026. Candidate supplement to the final cubic-gate tests of [12-flat](../attempts/12-flat.md). Use its notation, assume finite limiting coefficients and the scale choices of its last cluster argument. Suppose the limiting axis cubic is $g(t)=A t^3$, $A\ne0$, the limiting gate has vanishing constant and linear terms and limiting quadratic part $b v^2$, $b\ne0$. Write
$$
 L=\max(\sqrt{|h(0)|},|\nabla h(0)|).
$$
We exclude $L/S\to\infty$. Thus only $L=O(S)$ need be considered in this case.

Scale $(t,v)$ by $L$ and keep the same letters for the new variables. Pass to a subsequence and write
$$
 h(Lt,Lv)/L^2\to M=bv^2+\alpha t+\beta v+c,\qquad
 F=R_1(Lt,Lv)/L^6\to F_*=-v^2q^2.
$$
Here $(\alpha,\beta,c)\ne0$. Convergence holds on compact complex sets, since the denominators tend to positive constants, the quintic term has scale $S/L$ and all lower terms are negligible as in 12-flat. At any nonzero intersection $M=q=0$ the coordinates are nonreal and $v\ne0$. Such points exist by restricting to a complex isotropic line of $q$, since there the quadratic and some lower term are nonzero. If $M$ is smooth there, elimination of the transverse gate as in 12-flat gives a persistent nonreal stationary point. The restricted limiting height has an isolated stationary point there since $M$ and $q$ share no line. Singularities there require a double line $M=b(v-v_0)^2$ with real $v_0\ne0$.

## Normal form at the double line

Fix a nonreal root $t_0$ of $q(t,v_0)$. Locally factor the scaled gate as
$$
 B(t,v)[(v-a(t))^2-\Delta(t)].
$$
Here $a\to v_0$, $\Delta\to0$, and $B$ equals a nonzero scalar plus $O(L)$ with derivatives. To justify these assertions take the two nearby roots in $v$ counted with multiplicity, using a fixed small circle about $v_0$. Their power sums are holomorphic in $t$ by contour integration of the logarithmic derivative, giving the monic quadratic and the holomorphic unit by division. The coefficients depend analytically on any small analytic perturbation. Before the cubic and higher terms of the Taylor expansion of the scaled gate the factorization is exact with constant unit, $a$ affine and $\Delta$ quadratic. The next perturbation is $L$ times a cubic converging to the limiting cubic $C(t,v)$, with remaining error $O(L^2)$. The coefficient of $t^3$ in $C$ is $A$ by the axis identity $h(t,0)\to g(t)/(1+t)$. Differentiating the factorization at the limiting double line and evaluating at $v=v_0$ gives
$$
 \Delta(t)=\text{polynomial of degree at most two}-L C(t,v_0)/b+o(L).
$$

On a fixed small complex disk set $\eta=\sup|\Delta|$, $\mu=\sup|\Delta'|$. Thus $\mu\gtrsim L$ and $\eta\gtrsim\mu$. Indeed the cubic coefficient after recentering at $t_0$ is $-LA/b+o(L)$, and on the degree-three polynomials all coefficient norms are equivalent. Both normalized functions $\Delta/\eta,\Delta'/\mu$ have nonzero polynomial limits $D,E$ after a subsequence, locally uniformly. Also take $L^2/(\eta\mu)\to\rho$. If $\rho>0$ the two limits have degrees three and two respectively.

In the coordinate $w=v-a(t)$ the scaled height $R_0/L^4$ becomes
$$
 J=-U(t,w)(w^2-\Delta)^2+L^2 F(t,w+a(t))
$$
where $U$ includes $B^2$ and the positive gate multiplier from 12-flat. It tends to a positive constant $U_*$ and its first derivatives are $O(L)$.

## Counting the stationary points

Choose a smaller disk centered at $t_0$ missing the real axis, with boundary disjoint from the zeros of $D$, $F_{*,t}(t,v_0)$ and
$$
 W(t)=-2 U_* D(t) E(t)+\rho F_{*,t}(t,v_0).
$$
The latter is nonzero as a polynomial since if $\rho>0$ the degree-five term cannot cancel the cubic. For each $t$ in the disk the normal equation $J_w=0$ has three nearby solutions counted with multiplicity by convergence to a nonzero multiple of $w^3$. The product of $J_t$ over the three solutions is holomorphic by symmetric functions or by integrating their power sums as above.

On the boundary use $w/\sqrt\eta$ as scaled normal coordinate. Since $L^2=o(\eta^{3/2})$, the roots tend uniformly as an unordered triple to $0,\pm\sqrt D$. At the outer two, the normal equation gives $w^2-\Delta=O(L^2/\sqrt\eta)$, using $U_w=O(L)$. Therefore $J_t/L^2\to F_{*,t}(t,v_0)$ since $\mu=O(\eta)$. At the central root, $J_t/(\eta\mu)\to W$ by direct differentiation, using $L\eta^2=o(\eta\mu)$. Consequently the product divided by $L^4\eta\mu$ tends uniformly there to $F_{*,t}(t,v_0)^2 W(t)$. The latter has a zero inside at $t_0$. The argument principle gives a common zero of the two derivatives with nonreal $t$, contradicting the full reality required by saturation.
