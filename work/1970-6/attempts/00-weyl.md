# [1970-6](../../../catalog/1970/1970-6.json) · The range of the periodic conjugate-time coefficient

29 December 2026 UTC. **Candidate consequence** of formula (1) in [19-weyl](19-weyl.md), with its hypotheses and convention of counting real multiplicity. Let $C$ denote the coefficient of $T^2$ in that formula. Fix the unit sphere, its usual area, angular velocity one about the polar axis, and the vorticity of this rotation for the round metric. Among real analytic metrics preserving these data, the exact range of $C$ is
$$
                         (0,1/18].
$$
All intermediate values can be achieved with the squared speed arbitrarily close to its round value in relative error, including near both poles. The metric itself need not be close. The same examples keep the kinetic energy and integral of the squared vorticity gradient fixed. This concerns conjugate times with multiplicity for **one** fixed particle motion. No assertion about the round-sphere classification or curvature of these deformations follows.

## Removing the fiber integral

Here $M$ is any surface in the periodic theorem. With $F_t=D\phi_t(x)$ and $H_t=F_t^*F_t$, the formula becomes
$$
 C=\frac1{192\pi}\int_M |d\zeta_x|^2
          \left(\frac1P\int_0^P\frac4{2+\mathrm{tr}\,H_t}\,dt\right)d\mu(x).
 \tag{1}
$$
Indeed in the angular integral of 19-weyl use two independent uniform times $t,s$ over a period to expand the square. Transfer the unit vector $e$ to $e'=F_t e/|F_t e|$ at $x'=\phi_t x$. The area measure is preserved and $d\theta'=|F_t e|^{-2}d\theta$ by the determinant. Transport of vorticity gives $d\zeta_x(e)=|F_t e|d\zeta_{x'}(e')$. Finally $|F_s e|=|F_t e|\cdot |D\phi_{s-t}(x')e'|$. All factors of $|F_t e|$ cancel. The time $s-t$ is uniform modulo $P$, leaving a single average of the reciprocal squared stretch.

For a positive matrix $H$ of determinant one,
$$
 \int_{S^1}\frac{ee^\top}{e^\top H e}\,d\theta
    =2\pi(I+H)^{-1}
    =\frac{2\pi(I+H^{-1})}{2+\mathrm{tr}\,H}.
$$
Diagonalize with entries $h,1/h$. The off-diagonal integrates to zero, and the first diagonal integral is $4\int_0^\infty ((1+x^2)(h+x^2/h))^{-1}dx=2\pi/(1+h)$ by $x=\tan\theta$ and partial fractions or continuity at one. The other diagonal follows by interchange.
The quadratic form of $H^{-1}$ on $\nabla\zeta(x)$ gives $|d\zeta_{\phi_t x}|^2$. In the integral it contributes exactly the identity term again under $(x,t)\mapsto(\phi_t x,-t)$, because $H_t$ and the corresponding reverse-time matrix have reciprocal eigenvalues and hence equal trace. This proves (1).

## An analytic family on the sphere

Use height $s$, longitude $\theta$, orientation $ds\,d\theta$, $R=1-s^2$, and $X=-\partial_\theta$. For any metric with this area write
$$
 g=\frac{1+B^2}{A}ds^2+2B\,ds\,d\theta+A\,d\theta^2.
$$
The requirement $dX^\flat=2s\,ds\wedge d\theta$ forces $-A_s+B_\theta=2s$. Averaging in longitude and using vanishing speed at the poles gives $\langle A\rangle=R$. These data give a steady Euler solution since $\iota_X dX^\flat=2s\,ds$ is exact. In particular $|d\zeta|^2=4A$, so the integral of this squared norm is $32\pi/3$. The squared speed is $A$. Equation (1) and $\mathrm{tr}\,H_t\ge2$ prove the stated upper bound, attained at the round metric, and strict positivity.

Fix any $0<a<1/2$ and positive integer $m$. Set
$$
 F=\frac{R^{5/2}}{(R+1/m)^{3/2}},\quad
 D=a F\sin(ms),\qquad
 A=R+D\cos\theta,\quad B=D'\sin\theta.
$$
These satisfy the vorticity constraint and $|A/R-1|\le a$. Near a pole use the analytic coordinates $u=\sqrt R\cos\theta$, $v=\sqrt R\sin\theta$. Then $(A-R)/R^2$ and $B/R$ are analytic since $D=R^{5/2}f(s)$ with $f$ analytic. As $R\,d\theta=u\,dv-v\,du$, the difference from the round metric extends analytically, including the $ds^2$ coefficient $B^2/A+(R-A)/(AR)$. It vanishes at either pole as a tensor there since $ds=0$ and $R\,d\theta=0$ there. Thus these are positive real analytic metrics on the entire sphere.

## Rate at which the count falls

I claim that on this family
$$
                 C\asymp_a \frac{(\log m)^2}{m}\qquad (m\to\infty).
$$
All comparisons below are by positive constants independent of $m$ with $a$ fixed. The derivative of the flow in the coordinate frame is the identity between points of the same latitude. At each $s$ average over independent longitudes $\theta,\theta'$ by (1). Use subscripts 1 and 2 for values at these angles. Direct inversion gives
$$
 \frac4{2+\mathrm{tr}\,H_t}
   =\frac{4A_1 A_2}{(A_1+A_2)^2+(A_2 B_1-A_1 B_2)^2}.
$$
Take independent uniform $p,q$ modulo $2\pi$ and let $\theta=p+q,\ \theta'=p-q$, a twofold covering preserving normalized measure. With $e=D/R$, $b=|D'|$ the difference $A_2 B_1-A_1 B_2$ simplifies to $2RD'\sin q(\cos p+e\cos q)$. Since both speeds squared are comparable to $R$, the fraction is comparable to
$$
         \frac1{1+b^2\sin^2 q(\cos p+e\cos q)^2}.
$$
First average in $p$ to obtain order $1/(1+b|\sin q|)$. Indeed the density of $\cos p$ is bounded above and below on $[-3/4,3/4]$, the center $-e\cos q$ lies in $[-1/2,1/2]$, and the complementary interval stays at distance at least $1/4$. Integration in $q$ now gives order $\log(2+b)/(1+b)$ by comparison with distance to the nearest multiple of $\pi$. The weight $|d\zeta|^2=4A_1$ costs a factor comparable to $R$.

We have $|F'|\le5$ by differentiation. Thus on $R\ge1/m$,
$$
             1+b\asymp_a 1+m R|\cos(ms)|
$$
since $2^{-3/2}R\le F\le R$ there, and the derivative term involving $F'$ has bounded size. The complementary caps have total weighted size $O(m^{-2})$.
For the upper bound, integrate
$$
      O_a\left(\frac{\log(2+m)}{1+m|\cos(ms)|}\right)
$$
over $[-1,1]$, using $R\le1$. Each period has average of order $(\log m)^2/m$ by comparison of $|\cos|$ with distance to its nearest zero. For the lower bound restrict to whole periods in $[-1/2,1/2]$, where $R\ge3/4$. There the average has order
$$
       \int_0^1\frac{\log(2+mx)}{1+mx}\,dx
                  \asymp (\log m)^2/m
$$
by the same comparison. This proves the rate. Finally, for each fixed $m$ vary the amplitude continuously from zero to $a$. Formula (1) is continuous along this compact family. The intermediate value theorem and the limit just proved give the full asserted range.
