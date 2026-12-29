[1970-6](../../../catalog/1970/1970-6.json) · English pp. 9 and 235 · 2026-12-29 UTC · Independent audit

I reviewed [18-pulse](../attempts/18-pulse.md) SHA-256 prefix 4a1bf160d754 and [17-pulse](../attempts/17-pulse.md) prefix 7ad830fff029. I find the candidate **upper** bound $T_{\rm first}=O(c^{-1})$ supported for $\psi=\cos u+c\cos v$ on the orthonormal square $2\pi$-torus as $c\downarrow0$. This review concerns the upper bound only. A matching lower bound, the value at zero, and other stream functions require separate arguments.

### Sign convention and source

I checked [Le Brigant and Preston, v3](https://arxiv.org/pdf/2304.05674v3), pp. 5–6, including Proposition 1 (6) and the negative-index implication. Cyclic integration of the bracket on the torus, using $\Delta\psi=-\psi$, gives
$$
 \int \Delta\psi\{g,h\}=-\int h\{\psi,g\}=-\int h(h-g_t).
$$
With $\epsilon=\sqrt c$ the bracket field is $\pm\epsilon X$ according to orientation. Choose scaled time with derivative $\pm\epsilon$ of that same sign, translating the compact time interval as necessary. The physical material derivative and the pure time derivative then have that common factor. The integrated index acquires the positive factor $\epsilon$, giving precisely the real-frequency form (1) of 18-pulse after Plancherel. Only strict negativity on a smooth field vanishing at both endpoints is needed.

### Localization and the endpoint layer

In the first chart, $\psi>-1/4$ implies $|u|<2\pi/3$ for small $\epsilon$. Even the maximum earlier value along the positive arc satisfies $\sin^2(u/2)\le 3/4+\epsilon^2$, permitting the enlarged chart of 17-pulse with a fixed margin. The reflected second chart has the same field in its local coordinates, reverses the sign of $\psi$, and needs the stated minus sign on the output. A fixed partition in $\psi$ has bounded first derivatives independent of $c$ and commutes with $X$.

Setting $z=s/L$, $a=\omega L$ gives
$$
 L^2D=\frac{p'(z)}z\operatorname{sinc}(az)\cos^2(az)
 +4a^2p(z)\cos(az)\frac{\operatorname{sinc}'(2az)}{az}.
$$
Both terms, and their first $z$ derivatives, have polynomial bounds in $a$ on the real axis. This includes every resonance and zero. Taking $K=J/\omega$ gives the stated decomposition with no frequency denominator remaining. I use $M$ below for a possibly enlarged fixed polynomial in $1+|a|$.

In the outer region $E\ge1/16$, differentiation of $1/(2R\sqrt{1-\epsilon^2 R^2})$ at fixed $v$ costs $O(R^{-3})$ per first $E$ derivative, since $\epsilon R$ stays bounded away from 1. This gives $s=O(A^{-1})$, $s_R=O(A^{-2})$ and the bounds for $K$ with one additional power of $A^{-1}$ using $|\sin(\omega t)/\omega|\le t$. Thus the squared-error estimates integrate uniformly even though the allowed $R$ interval grows. At the elliptic center the angular coordinate derivative costs $O(1/a_0)$ for radial parameter $a_0=\sqrt{1+E}$. Both $\sin v$ and $K$ and their angular derivatives vanish to order $a_0$, canceling it. The same small-radius factor applies to the inverse for fixed parameters.

In the saddle chart $R+Y=e^{-\xi}$, the admissible $E$ interval has length $2e^{-2\xi}$, and the Jacobian from $(\xi,E)$ to $(R,Y)$ has absolute value $1/2$. The conversion from $Y$ to $v$ is bounded there. At fixed $\xi$, the apparently large terms in $F_E$ are controlled by $(R+Y)e^\xi=1$. Thus $s_E=O(1+\xi)$ and the integrated $K_E=O((1+\xi)e^\xi)$ becomes $O(1+\xi)$ on multiplication by $|\nabla E|$. The worst remaining differentiated term, $D'K\nabla s$, contributes at most
$$
 M L^{-6}\int_{\log 2}^{CL} e^{2\xi} e^{-2\xi}\,d\xi=O(M L^{-5})
$$
in scaled squared-gradient cost. The other terms cost $O(M L^{-4})$ there. Conversion to the physical squared norm loses at most $C/\epsilon$.

At the terminal rotation layer $r=\sqrt E$, the elapsed distance from the end satisfies $d\ge\operatorname{arsinh}(Y/r)$, hence $Y\le C\epsilon r$. In particular $R/r$ is bounded. Holding $Y$ fixed, the derivative of the integral kernel for $d$ is $O(1/r^2)$ and $d_r=O(\epsilon/r)$. At fixed $r$ one has $d_Y=O(1/r)$. Since $r_u=O(1/\epsilon)$ and $r_v=O(\epsilon)$ inside the layer, the physical derivative of $d$ costs only $C/r$. At $Y=0$ the endpoint derivative is the ordinary $R$ derivative of the main error, including its dependence on terminal time. Multiplication by $r$ absorbs the apparent $e^\xi$ at that endpoint, as $r=e^{-\xi}$. The bracket $B$ satisfies $|B|\le C$ and $|B'|\le M/\epsilon$ using $|\sin(\omega d)/\omega|\le d$. The squared derivative cost therefore obeys
$$
 \int_{e^{-CL}}^{\infty}
 \frac{M}{\epsilon^2 r^2 L^4(1+r^2)^2}\,C\epsilon^2 r\,dr
 =O(M/L^3).
$$
The lower cutoff follows because $h_*(T)=0$ for $T\ge L$. The shrinking thickness is essential here. A crude derivative bound on a layer of constant $v$ width would not give this conclusion.

### Gluing and temporal support

On rotations, integrating $B(d)\sin(\omega d)$ over the support gives zero by the derivative identity in 18-pulse. Substituting $s=T-d$ gives its (2), with the minus sign in front of the cosine integral. At nonresonant frequencies (3) gives $g(T)=J_h(T)/\sin(\omega T)$ on a rotation and $g(T)=iJ_h(T)/\cos(\omega T)$ on a libration. They therefore match the even-time and odd-time endpoint requirements respectively. These expressions extend by continuity at resonances. In fact the products of $\operatorname{sinc}^2(2z)$ with $\cot z$ and $\tan z$ are respectively $\sin z\cos^3z/z^2$ and $\sin^3z\cos z/z^2$. The first has only a simple pole at zero canceled by $J(T)$, while in the endpoint correction $\cot z\sin z=\cos z$ is already entire. The real-frequency solutions have the required conjugate symmetry.

For $T\ge L$, $J_h(T)=0$ and $b_0=-C_h(L)$. The inverse thus vanishes together with the output beyond $L$ along the fundamental arc. Traces near a fixed open separatrix arc agree because one uses the same finite flow from the section. For fixed $\epsilon,L$ the issued compact segments cannot reach the saddle by uniqueness of trajectories, leaving a zero neighborhood. The reflected pieces at the turns have equal traces even if normal derivatives differ. Together with the center estimate this suffices for piecewise first derivatives to be the weak derivatives. The spatial estimates for the inverse can grow arbitrarily fast with $L$ at this step. After cancellation all nonzero frequency factors have exponential type bounded by a fixed multiple of $L$, also after a spatial derivative. In the terms with $T>L$ this uses the identity just proved before differentiation. Compact time support follows by the stated contour shift after multiplication by the smooth pulse transform. No parameter-uniform upper bound on the transform prefactor is needed for the shift.

### Remaining small-parameter tests

With the energy of 17-pulse, $X=2\epsilon(-E_v,E_u)$, so the area disintegration is $2\epsilon\,dE\,ds$ on each regular orbit chart. The scaled orbital period is bounded near the center, $O(1+|\log|E||)$ at the separatrix and $O((1+E)^{-1/2})$ at large positive $E$. The integral of its cube in $dE$ is bounded independently of $\epsilon$, with a uniformly vanishing tail in the period variable. This gives the required $O(\epsilon)$ bound for the spatial integral of squared period and $o(\epsilon)$ on the long orbits at bounded $|\omega|L$.

The real-axis bounds $|h|\le C$, $|b_0|\le CT$ follow using the sine cancellations and $T\ge\pi\epsilon$ on rotations. Only the odd part of $g$ pairs with $h$, yielding $O(\epsilon\omega^2)$ globally. On the short orbits the two angular coefficients contribute the sum of $\omega/(\omega+n\Omega)$ and $\omega/(\omega-n\Omega)$ times their common squared modulus, which has the stated negative sign. The mean vanishes by reflection. On the fixed libration annulus the fundamental coefficient is bounded below because the two half-wave signs agree with the first sine mode and the angular speed is bounded above and below there. The error $M/L^2$ tends to zero uniformly at fixed frequency cutoff. The annulus has area comparable to $\epsilon$.

Finally $\sin v$ has eigenvalue one, so polarization removes all linear spatial errors, including terms arising from the partition. For a fixed nonzero smooth envelope the low-frequency negative contribution is of order $\epsilon/L^2$ and the tails can first be made smaller by fixing a sufficiently large frequency cutoff. All polynomially weighted transform moments are finite. The two spatial costs divided by $\epsilon/L^2$ are $C_0^{-2}$ and $C_0^{-1}$ when $L=C_0/\epsilon$. One may therefore choose $C_0$ large independently of $\epsilon$, then take $\epsilon$ small. For fixed such parameters the spatial mollification in [17-dynamic](../attempts/17-dynamic.md) works on the resulting smooth-in-time $H^1$ path. The commutator is uniformly bounded in the mollifier scale on $H^1$ by differentiating once and using divergence freeness, and tends strongly to zero there by density. Compact temporal support persists, permitting positive padding at both endpoints. The physical duration is $O(L/\epsilon)=O(c^{-1})$.
