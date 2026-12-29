# [1997-3](../../../catalog/1997/1997-3.json) · Polynomial disk example and smooth deformations

**29 December 2026 UTC · Candidate counterexample and extensions.** I checked the A. A. Agrachev and M. Ya. Zhitomirskii statement on [printed p. 118, scan p. 133](../../../book/arnolds-problems.pdf#page=133) against the locations file. There is no separate book comment. I take nondegeneracy on the boundary to mean a nonzero ambient covector there, annihilating the tangent to the boundary. Interior zeros are allowed. All forms below extend smoothly across the boundary locally. I found no additional hypothesis in the printed question that would exclude the example. Whether a different intended statement imposed extra hypotheses is unresolved.

## Direct test in Cartesian coordinates

On $s=x^2+y^2\le1$, put
$$
 \lambda=x\,dy-y\,dx,\qquad
 \beta=\lambda,\qquad
 \alpha=s(1-s)\lambda+(2-3s)\,ds .
$$
Indeed $d\lambda=2\,dx\wedge dy$, $ds\wedge\lambda=2s\,dx\wedge dy$, and
$$
 \begin{aligned}
 d\alpha&=\big(2s(1-2s)+2s(1-s)\big)\,dx\wedge dy\\
 &=2s(2-3s)\,dx\wedge dy=\alpha\wedge\beta .
 \end{aligned}
$$
Thus $d\beta$ is everywhere nonzero. Along the circle the ambient covector is $-ds$, nonzero and zero on each tangent. Even $d\alpha$ is nonzero at every boundary point. The pair $ds,\lambda$ is independent for $s>0$, so in the open disk the only zero of $\alpha$ is the center. Its coefficient Jacobian is $4I$ there, giving an isolated nondegenerate zero. No division by a polar coordinate is used at the center. In particular the example works with real polynomial forms.

The kernel dynamics provide another sign check. With $\omega=d\beta=ds\wedge d\theta$ off the center, define $X$ by $\iota_X\omega=\alpha$. Then
$$
 X=s^2(1-s)\partial_s+(3s-2)\partial_\theta,\qquad
 \operatorname{div}_\omega X=2s-3s^2=-\beta(X).
$$
The circle is a regular periodic orbit attracting from inside with transverse multiplier $\exp(-2\pi)$, while the center repels with zero linear divergence. Every other orbit has strictly increasing $s$. A divergence estimate by a constant times the speed is compatible with this dynamics. For a related local estimate in a different geometric setting see [Belotto da Silva and Rifford, Lemma 2.3, pp. 10–11](https://arxiv.org/pdf/1608.04122). No planar limit-set theorem is needed.

## General collar solutions and preservation of germs

On any smooth surface let $\beta$ be fixed with $d\beta$ nowhere zero. Put $D\gamma=d\gamma-\gamma\wedge\beta$ for one-forms. There is a local, support-preserving projection onto the solution space:
$$
 \phi=\frac{D\gamma}{d\beta},\qquad
 P\gamma=\gamma-d\phi-\phi\beta .
$$
The quotient is smooth, and $D(d\phi+\phi\beta)=\phi\,d\beta$ by the product rule. Hence $D(P\gamma)=0$, and $P\gamma=\gamma$ wherever $D\gamma$ vanishes on a neighborhood. This checks the wedge order in the printed equation. It also shows that any solution germ on a neighborhood of a compact subset can be kept unchanged on a smaller neighborhood while extending by a global solution supported in the given neighborhood. Multiply by a cutoff, extend by zero, then apply $P$.

In a collar $[0,\epsilon)\times S^1$ with inward coordinate $u$ write $\beta=A\,du+B\,d\theta$, $\alpha=G\,du+F\,d\theta$. The equation is
$$
 F_u+A F=G_\theta+B G.
$$
Choose **any** smooth $G(u,\theta)$ with $G(0,\theta)$ nowhere zero. Take $F(0,\theta)=0$ and solve the displayed scalar linear ODE by an integrating factor in $u$. This gives a smooth periodic $F$ with $F_u(0,\theta)=G_\theta(0,\theta)+B(0,\theta)G(0,\theta)$, and all subsequent normal derivatives are determined recursively. Thus one can realize arbitrary normal coefficient germs, including nonradial Fourier data, with precisely the induced tangential jets. The cutoff projection allows independent choices at every boundary component, even prescribing local solutions in disjoint interior patches or keeping the entire core zero. No assumption on $\int_{\partial_i}\beta$ is necessary.

Consequently every compact connected orientable smooth surface with nonempty boundary admits examples, even for any prescribed positive area form $d\beta$. Such a primitive exists since absolute top-degree de Rham cohomology vanishes, see [Bruveris, Michor, Parusiński and Rainer, §8, p. 8](https://arxiv.org/pdf/1604.07787). Conversely a nonorientable surface cannot have a nowhere-zero two-form. A closed compact component cannot support a nowhere-zero exact top form by Stokes' theorem with orientation chosen by that form. Thus the contrast with nondisks in the book is consistent for orientable surfaces if read as existence of examples, although the disk has examples too. An explicit annulus example on $1\le s\le2$ is $\beta=s\,d\theta$, $\alpha=f(s)\,d\theta+(f'(s)/s)\,ds$ with $f=(s-1)(2-s)$. Here even $\alpha$ is nowhere zero.

## Arbitrary curvature primitive and one isolated disk zero

For **every** smooth $\beta$ on the disk with $d\beta$ nowhere zero, and every smooth nowhere-vanishing boundary covector field annihilating the boundary tangent, there exists a solution realizing that field with exactly one interior zero, which is nondegenerate.

First reduce to $\beta_0=c\lambda$ where $c=(2\pi)^{-1}\int_D d\beta\ne0$. For completeness let $\gamma=\beta-\beta_0$. Its boundary restriction has integral zero, so subtract the differential of a smooth extension of a circle primitive to obtain $\eta$ annihilating the boundary tangent with $d\eta=d\gamma$. Let $\omega_t=(1-t)d\beta_0+t\,d\beta$. These forms never vanish since the endpoint orientations agree. The time-dependent field $\iota_{Z_t}\omega_t=-\eta$ is tangent to the boundary. Its flow $\Phi_t$ exists up to time one by compactness and satisfies
$$
 \frac{d}{dt}\Phi_t^*\omega_t=\Phi_t^*(d\gamma-d\eta)=0.
$$
This is the boundary version of the Moser deformation, compare [Bruveris et al., §§1 and 7](https://arxiv.org/pdf/1604.07787). Thus $\Phi_1^*\beta=\beta_0+d\psi$ by simple connectedness. The change $\alpha_0\mapsto e^{-\psi}\alpha_0$ changes the coefficient form $\beta_0$ to $\beta_0+d\psi$. We can therefore pull back the prescribed covector field, multiply by $e^\psi$, solve for $\beta_0$, and undo these changes. Diffeomorphism and multiplication by a nowhere-zero function preserve nondegeneracy at a zero.

For $\beta_0=c\,s\,d\theta$ write $\alpha_0=G\,ds+F\,d\theta$ on $s>0$. Changing the sign of $\alpha_0$ at the end if necessary, prescribe $G(1,\theta)=h(\theta)>0$. The equation is $F_s=L_sG$ with $L_s=\partial_\theta+cs$. Start with $G_0=3s-2$, $F_0=c(s-1)s^2$, a scalar variant of the polynomial example with center Jacobian $-4I$. Only modify a collar $1-\varepsilon<s\le1$. On this collar $L_s$ is invertible on smooth periodic functions by the elementary linear ODE and nonunit multiplier $\exp(-2\pi c s)$. Its inverse depends smoothly on $s$ and has sup norm at most $1/(|c|s)$ by evaluation at a maximum of the absolute solution.

Choose a smooth interpolation $H$ between $s$ on the inner collar and $h(\theta)$ near the boundary. Require $0<m\le H\le M$ with $m=\min(1/2,\min h)$ and $M=\max(1,\max h)$, and $|(1-s)H_s|\le m/4$. For example let $H=(1-\chi)s+\chi h$ using a cutoff $\chi$ rising from zero to one as $\log(\varepsilon/(1-s))$ traverses a sufficiently long interval, constant near both ends. Its weighted derivative can be made arbitrarily small. The derivative of $s$ contributes at most $\varepsilon$. Choose $\varepsilon$ first so that $\varepsilon<m/8$ and $\varepsilon M/(1-\varepsilon)<m/4$.

Now put
$$
 F=(s-1)L_sH,\qquad
 G=H+(s-1)H_s+c(s-1)L_s^{-1}H.
$$
Direct differentiation gives $F_s=L_sG$. Where $H=s$ these are exactly $F_0,G_0$. At the outer endpoint $F=0$ and $G=h$. The two error terms in $G$ have absolute sum at most $m/2$, so $G>0$ on the modified collar. The unchanged polynomial center is therefore still the unique zero, and no degeneracy is introduced at the transition.

## Flat interior zero sets

For the radial model one can instead choose $f(s)=(1-s)\exp(-1/(s-a))$ for $s>a$, zero for $s\le a$, with any $0<a<1$. Then $\beta=\lambda$ and $\alpha=f\,d\theta+(f'/s)\,ds$ off the center, extended by zero on the core, are smooth. The zero set is exactly the closed subdisk $s\le a$ and $f'(1)\ne0$. This construction explicitly checks gluing across a nonisolated flat set. For comparison, the polynomial example above already has a single nondegenerate zero and needs no gluing.
## Minimum number of nondegenerate zeros on all compact orientable surfaces

Here is a stronger version of the construction for compact connected orientable $M$ of genus $g$ with $b\ge1$ boundary circles. Even requiring every zero of $\alpha$ to be nondegenerate, one can attain exactly $|\chi(M)|$ zeros. This is minimal. Indeed identify the form with a field by contraction against an area form. It is tangent and nowhere zero at the boundary. A sufficiently small outward field added in a thin collar leaves every zero unchanged and makes the boundary field outward. The ordinary Poincaré–Hopf theorem gives index sum $\chi(M)$, and each nondegenerate zero has index $\pm1$.

The polynomial disk handles $\chi>0$. Suppose $\chi\le0$ and first construct a closed form $\gamma$ which annihilates the boundary tangents, is nonzero there and has precisely $-\chi$ simple saddle zeros. We also need a closed one-form $\delta$ with $\int_M\gamma\wedge\delta\ne0$.

* For $g=0$, begin with the cylinder $[0,1]\times S^1$, $\gamma=dx$, $\delta=d\theta$. Remove $b-2$ further disks using the local construction below.
* For $g=1$ start with the square torus and its two coordinate differentials. For $g\ge2$ take a double cover of the square torus simply branched at $2g-2$ points, pulling back $dx,dy$. One explicit construction cuts two copies along $g-1$ disjoint short slits with disjoint endpoints and glues the banks across copies. At a slit endpoint use a coordinate $z$ with projection $z^2$ up to translation and rotation. Thus the surface is smooth, and the pulled back first form is the differential of a nonzero real linear functional applied to $z^2$, giving a simple saddle. Elsewhere it is regular. Lifting a triangulation with the branch values among its vertices gives Euler characteristic $-(2g-2)$, hence genus $g$. In either case remove $b$ disks away from the saddles.

Arrange that $\delta$ vanishes near each disk to be removed by subtracting the differential of a cut-off local primitive. This does not change the original pairing integral by Stokes' theorem. In smaller disjoint charts take $\gamma=dx$ with $x=r\cos\theta$. Delete $r<r_0$ and interpolate to the outer unchanged form by using
$$
 \gamma=d\big(A(r)+B(r)\cos\theta\big).
$$
Choose a cutoff $\rho$ rising from zero near $r_0$ to one strictly before the outer edge, with $\rho'>0$ wherever $0<\rho<1$. Put $A'=1-\rho$ with $A=0$ near the outer edge. Start $B$ at zero at $r_0$ and take $B'=\rho+\xi$ where $\xi\ge0$ is a bump after the transition and before the outer edge, of integral $r_0+\int_{r_0}^{r_{\rm out}}(1-\rho)\,dr$. Thus $B=r$ near the outer edge. The form is $dr$ near the inner boundary. Where $B>0$, any critical point requires $\theta=0,\pi$. At zero angle the radial derivative is positive. At angle $\pi$ it vanishes just where $\rho=1/2$, with second derivative $-2\rho'<0$ while the angular second derivative is $B>0$ and the mixed derivative vanishes. Where $B=0$ the form is nonzero. This creates precisely one saddle per removed disk and preserves the nonzero pairing with $\delta$ since the modifications occur where $\delta=0$.

Fix a positive area form $\Omega$. Choose $d\beta_1=\Omega$ and add a constant multiple of $\delta$ to $\beta_1$ to arrange $\int_M\gamma\wedge\beta_1=0$. By the absolute and relative top-degree computations in [Bruveris et al., §8, p. 8](https://arxiv.org/pdf/1604.07787), there exists $\eta$ with $d\eta=\gamma\wedge\beta_1$ and zero boundary pullback. Subtracting the differential of a function vanishing on the boundary with the prescribed normal derivative makes $\eta$ zero there as a whole covector. Such a function is the inward coordinate times that derivative, cut off within each collar.

For a small positive constant $t$ take
$$
 p=\frac{\eta\wedge\beta_1}{\Omega},\qquad
 \beta=t\beta_1,\qquad
 \alpha=\gamma+t\eta+t\,dp+t^2 p\beta_1 .
$$
Then $d\beta=t\Omega$ and
$$
 d\alpha=t\gamma\wedge\beta_1+t^2(dp\wedge\beta_1+p\Omega)
         =\alpha\wedge\beta .
$$
The boundary pullback vanishes since $p$ is zero on the boundary. The form tends to $\gamma$ in $C^1$, so it is nonzero on the boundary and has just one simple saddle near each original saddle by the implicit function theorem and compactness away from these neighborhoods. This produces the claimed minimum without an open set of interior zeros. The choice of $\beta$ is part of the construction. This argument does not claim the same minimum for a prescribed primitive on an arbitrary surface.
