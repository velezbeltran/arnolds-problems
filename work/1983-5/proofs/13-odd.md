# [1983-5](../../../catalog/1983/1983-5.json) · Independent check of the odd-degree induction

**29 December 2026. Verification of a candidate proof.** I checked the entire odd-degree draft SHA-256 c9906b203beb9b9d3e1fb886376a548ea8bbc4b67707f77a482310ff23dba387, “Odd degrees by overlapping homogeneous layers”, for the plane problem on p. 50 with the full-reality qualification on p. 423. My check includes the four-maxima inner seed and the terminal perturbation. I found no substantive defect. The statement is for isolated local maxima in two variables, with prescribed simple leading types for odd degrees at least five. I am not claiming the same answer for other dimensions, nonisolated extrema, or common global maximum values.

### Seeds and Hessian signs

I checked the inner branch sign comparisons by exact fractions, as in [13-seven](../attempts/13-seven.md), with the parameter multiplying the quartic in $p$ set to zero. The product of the two reduced derivatives has degree eight and the comparisons force all eight zeros with branch multiplicities. The pure weighted top can be put into the required form by positive coordinate dilations.

For the angular cubic, its negative critical point belongs to $(-.16,-.15)$. The quadratic $t+25t^2/8$ is at least $-.08$, and the cubic correction there is strictly positive. Thus the smaller critical value of $nB$ exceeds $1+(2\delta-.8)/s>0$ since $s+2\delta=11/12$. Both the negative minimum used after reflection and the unique real root follow. In the first model the negatively scaled angular Hessian at the second sample has bottom-right and mixed entries $225\delta/s$ and $60\delta/s$. Its determinant is $\delta(375/2-900\delta)/s^2$, still positive for $n=5$. The first determinant is $25\delta^2/s^2$.

In the reflected second model the Hessian determinant at the chosen roots has the sign of $J'$. In fact, after elimination $R$ has total derivative $B_0' J'/M$ there. The determinant of the two equations in order $y,t$ is $-b_0$ times this derivative, and the two gradient row factors have product $n y^{2n-1}$, canceling the sign of $-b_0 B_0'$. The radial sign is negative at the distant solution since $B_0'<0$ and $MB_0/(B_0')^2\to2/3$. Near $t_*$ it is negative from $B_0,B_0'<0$. The derivative $J'(t_1)$ has positive leading coefficient $1/3-1/n$ even at $n=5$.

### Pair additions

For the first layer the scaled negative Hessian in $z,t$ has entries $2z+(n-1)A,-zA',-z(zA''+B'')$. The determinant sign after angular elimination is that of $-LW'$. The first diagonal entry has sign $t^j(k_0ht-2L)/\eta$. The root near $-1$ has $W'>0$ and $L<0$ for small positive $\rho$. The second lies at $t\sim-r^2/(h\gamma)$ with $L<0$, $W'>0$, and $k_0ht-2L<0$ since $k_0r<2n$. Both diagonal tests use precisely $\operatorname{sign}\eta=(-1)^{j+1}$. A small negative $\rho$ retains the latter maximum. On the inner angular scale the added middle coefficient is suppressed by $\ell^{j+1-r/2}=\sqrt\ell$. In the paired construction the second added term has relative size $O(\sqrt a)$ in the first pair chart. In the second pair chart the first term has this size after normalization.

For the second layer with odd $j$, the reduced profile at negative angles on the small radial scale carries the power $r(n+1)-n(j+1)=jn+r$. Dividing out the large $s/c$ factor reduces this to $(j-1)n+r>0$. This verifies both small radial peaks including $j=1$. The large radial peak on $(-c,0)$ uses even $j+1$. In the remaining positive quadrant scale the three terms in the bracket all have order $h^{4j+10}$. The discriminant restricts positivity to $0<s<(1+2/n)/(4Kc^2)$ and $0<u<(1+2/n)s^{j+2}/c$. The function tends uniformly to zero near the missing quadrant boundaries within this bounded region. Thus interior strict comparisons suffice without assuming a unique Morse maximum in that limit.

### Joint transition

At the central scales $j=(n-3)/2$ is odd. The same small radial calculation gives the positive exponent $(j-1)n+n-2$. On the large radial scale the peak in $(-c,0)$ stays in $E>0$ for either sign of small $\sigma$. The extra peak near 1 is used only for positive $\sigma$. In the positive quadrant scale all three bracket terms have order $h^{2n}$. Positivity implies
$$
 s<1/(4c^2(1+\rho)),\qquad u<s^{(n-3)/2}/c .
$$
This again supplies a compact witness. The different angular or radial scales separate these comparisons before reintroducing the two ends.

For the reciprocal chart $Y=-x$, $v=-1/t$, we have $y=vY$, $v^{n+1}V(-1/v)=v^{j+2}(v-1/c)$, and $v^{n+2}E(-1/v)=v^nP_\sigma(v)$. Thus no sign flip is missing. I checked the four limits in the stated order.

* On the fixed chart the last term after $\mu\to0$ is indeed $-y^N E(t)(1-2at/(1+\nu)+a^2 t^2/(1+\nu))$. The added $\eta$ term is $O(\sqrt a)$ away from $t=0$.
* On $t=\ell s$ the opposite-frame middle term has angular order at least $n+1-(j+1)=j+3$. After division by the common factor the $V$ term has a remaining $\sqrt\ell$. The final coefficient tends to $-(1+\sigma)$, accounting for $d_0^2=(1+\sigma)(1+2/n)$.
* On $v=as$, the middle term from $V$ has remaining factor $a^{j+2-n/2}=\sqrt a$. The outside coefficients differ from the first-layer single-pair model by factors $n(1+\rho)$ and $1/(1+\nu)$. Their positive geometric mean is exactly $d_1/a$.
* On $v=\mu s$, the bottom term has angular constant $1+\rho$ independently of $\ell$ from the prescribed leading coefficient of $B_0$. All competing middle terms have orders at least $j+1>r/2$. The top factor changes by $a^2/(1+\nu)$, so $d_1$ is exactly the needed geometric mean.

The earlier charts need only compact convergence at each fixed later choice of the larger scales. First fix central comparisons, then take $a$, $\ell$, $\mu$ successively small, with the paired second-layer auxiliary choices allowed between $a$ and $\mu$. No uniformity as all parameters move together is required. The new witnesses stay away from the angular center in their own charts, so an old witness containing that center causes no collision. At the ends the factors are precisely the required products, not merely nearby polynomials. Thus the old contributions of $n-3$ each plus two single-pair and four central witnesses total $2n$.

### Assembly and termination

The weighted gluing actually keeps the degree-$n$ top form of the new first layer unchanged. Any monomial of ordinary degree at least $n$ has weight at least $n(n-2)$; equality there requires $x^n$, which cancels in the subtracted common part. Thus the next ordinary gluing matches exactly. In the opposite frame the $Y^{N+1}$ term has weight at most $N(N+1)+N-1$, strictly below $N(N+2)$. With $N$ odd the substitution $(x,y)=(Y,-X)$ gives a positive $y^N$ term and negative $x^{N+2}$ term, as required for the next block. The old witness sets are bounded while the added witnesses avoid the origin on their own scales.

For $d=n$ every final pair and the cubic option belong to a first layer only. For $d=N$ the terminal options are exactly the old first layer, the pair at $\nu$, and the pair at $\sigma$. Each two additional simple real directions cost one witness. The disjoint scales preclude shared roots and leading coefficients do not vanish. The count begins at eight and changes by $2d$ on increasing an odd degree $d$ to $d+2$. Thus the unsplit count is $(d-1)^2/2$. After the chosen losses a small generic perturbation keeps the prescribed simple leading type and supplies a maximum in each compact witness. The large-circle gradient index $1-k$ and Bézout then force full reality, Morse critical points, and no minima. No separate sign assertion for uncounted limit points is needed.
