# [1997-6](../../../catalog/1997/1997-6.json) · Closing a positive cusp and preserving it in polynomials

**29 December 2026 UTC · Independent candidate construction.** I checked the [question on p. 119](../../../book/arnolds-problems.pdf#page=134), [Aicardi's comment on pp. 589–590](../../../book/arnolds-problems.pdf#page=603) and the [related pp. 572–573](../../../book/arnolds-problems.pdf#page=586). The target here is a bounded connected positive-determinant domain whose full boundary is one regular smooth closed parabolic curve, with exactly one special point on it, of index $+1$. Other parabolic components elsewhere are allowed. This simultaneously disproves the second proposed inequality for an individual component. The first remaining check is independent review of the cutoff estimate and genericity argument. No search or numerical fitting is required.

## Local model and sign

Take
$$
 f_0(x,y)=\tfrac12 y^2+\tfrac12 x^2y+\tfrac16x^4,\qquad
 H_0=\begin{pmatrix}y+2x^2&x\\x&1\end{pmatrix},
 \qquad D_0=\det H_0=y+x^2.
$$
Thus the positive epigraph $y>-x^2$ is elliptic, and along its boundary the kernel is $(1,-x)$, tangent only at the origin. Use $p=dy/dx$ for the asymptotic direction. The lifted surface is
$$
 F=y+2x^2+2xp+p^2=0.
$$
On this surface the contact condition $dy=p\,dx$ gives the smooth lifted vector field
$$
 (\dot x,\dot p)=(F_p,-F_x-pF_y)=(2x+2p,-4x-3p).
$$
Its determinant is $2$ and trace $-1$, hence a focus of index $+1$ in the convention of the question. In these coordinates the projection is critical at $p=-x$ and the lifted field has no other zero. In particular the unbounded example by itself answers only the noncompact reading.

## A prescribed closed curve and a normal correction

Choose a smooth closed disk $\overline\Omega$ within $D_0\ge0$, with boundary $\gamma$ sharing a compact parabolic arc $K$ around the origin and otherwise in $D_0>0$. For an explicit choice start with the unit disk about $(0,1)$ in coordinates $(x,Y)$. Subtract $\chi(x)(1-\sqrt{1-x^2})$ from $Y$ where the smooth cutoff $\chi$ equals one precisely on $[-1/4,1/4]$, has support in $(-1/2,1/2)$ and lies between zero and one. Extend the subtracted function by zero. Follow by $y=Y-x^2$ in these changed coordinates. Both shears are diffeomorphisms and the lower boundary has precisely the stated contact set.

Use counterclockwise arclength $s$, unit tangent $T$, inward unit normal $\nu$, and a fixed two-sided distance collar
$$
 X(s,d)=\gamma(s)+d\nu(s).
$$
Let $A(s,d)=H_0(X(s,d))[T(s),T(s)]$ and write $D_0(s,d)$ for $D_0(X(s,d))$. Set
$$
 h(s)=D_0(s,0)/A(s,0)
$$
where the denominator is nonzero, extending $h$ by zero on $K$. This is smooth since $A(s,0)>0$ except at the origin, which lies in the relative interior of $K$. Indeed on $y=-x^2$ we have $A=x^2/(1+4x^2)$. The function $h$ is nonnegative, strictly positive away from $K$ and flat at the two endpoints of $K$.

Fix a compactly supported smooth real profile $\psi$ such that
$$
 \psi(0)=\psi'(0)=0,\qquad \psi''(0)=1,\qquad
 1-\psi''(u)\ge c\min(u,1)\quad(u\ge0)
$$
for some $c>0$. For example start with $u^2 e^{-u}/2$, whose second derivative is $e^{-u}(1-2u+u^2/2)$. The inequality follows from $e^u\ge1+u+u^2/2$ near zero and strict positivity of the difference thereafter. Multiply by a fixed smooth cutoff on the negative side away from zero and by a far translate of a fixed cutoff from one to zero on the positive side. The function and both derivatives tend to zero there, so the bound persists after reducing $c$. Let $M\ge1$ bound the support radius.

For sufficiently small $\epsilon>0$ subtract
$$
 v_\epsilon(X(s,d))=\epsilon^2 h(s)\psi(d/\epsilon)
$$
from $f_0$, extending this correction by zero off the collar. At $d=0$ it subtracts exactly $h\nu\nu^\top$ from the Hessian. Wherever $A>0$ this annuls the determinant and leaves positive rank one, since the tangential and mixed entries are unchanged. On $K$ the boundary Hessian is unchanged. Thus the only tangency there is the original focus, and no point of the remaining arc can be tangent. The entire germ at the origin is unchanged.

## Interior sign and regularity

Use the orthonormal frame $T,\nu$ in the collar and denote the new determinant by $D$. Uniformly for $0\le d\le M\epsilon$,
$$
 D(s,d)=D_0(s,d)-h(s)A(s,d)\psi''(d/\epsilon)+E(s,d),
 \qquad
 |E(s,d)|\le C d\big(|h(s)|+|h'(s)|+d|h''(s)|\big),
$$
with $C$ independent of $\epsilon$. In fact put $T'=\kappa\nu$ and $a=1-\kappa d$. Then
$$
 (v_\epsilon)_{\nu\nu}=h\psi'',\quad
 (v_\epsilon)_{T\nu}=a^{-1}v_{sd}+\kappa a^{-2}v_s,\quad
 (v_\epsilon)_{TT}=a^{-2}v_{ss}+\kappa'da^{-3}v_s-\kappa a^{-1}v_d .
$$
The last two entries have the stated error bound by $|\psi(u)|\le C u^2$ and $|\psi'(u)|\le C|u|$. All entries are uniformly bounded. Expansion of the determinant proves the estimate. In particular the useful decomposition is
$$
 D=(D_0-hA)+hA(1-\psi'')+E .
$$

The first parenthesis vanishes at $d=0$, and along $K$ its inward derivative there is $\sqrt{1+4x^2}\ge1$. By continuity and compactness, on a fixed neighborhood of $K$ and for small $d\ge0$ it is at least $d/2$. Shrink this neighborhood so $C(|h|+|h'|)\le1/8$ there, and then take the collar thin enough that $Cd|h''|\le1/8$. The middle term is nonnegative because $H_0$ is positive semidefinite throughout the disk. Hence $D\ge d/4$ in this part.

On the remaining compact arc $hA(s,0)$ has a positive minimum. For small $d$ the product is bounded below by some $b>0$. The first and last terms are bounded in magnitude by $C_1d$ in total. The middle term is at least $bc\,d/(M\epsilon)$, which dominates for sufficiently small $\epsilon$. This gives $D\ge d/4$ there as well after reducing $\epsilon$. Elsewhere in the interior the determinant is $D_0>0$. Consequently the boundary is regular, $D$ changes sign to the exterior along its entire length, and the disk interior is a connected component of $\{D>0\}$. Positivity of the Hessian throughout follows from continuity and its known signature in the untouched core. The exterior of the collar need not be controlled in this smooth precursor.


## Stability in a compact neighborhood

Here are the jet computations needed for perturbations. At any simple parabolic point with the tangent equal to the kernel, take oriented orthonormal coordinates with origin there, $x$ along the tangent. Put
$$
 f_{xx}=f_{xy}=0,\quad c=f_{yy}\ne0,\quad
 b=f_{xxx},\quad a=f_{xxy},\quad e=f_{xxxx}.
$$
The determinant has differential $c(b\,dx+a\,dy)$, so tangency is $b=0$, regularity then $a\ne0$. The equation $F=f_{xx}+2pf_{xy}+p^2f_{yy}=0$ solves for $y(x,p)$ with both first derivatives zero. The field $(F_p,-F_x-pF_y)$ has linearization
$$
 \begin{pmatrix}2a&2c\\-e&-3a\end{pmatrix}
$$
of determinant $2ce-6a^2$ and trace $-a$. The parabolic curve $y=Y(x)$ has $Y''(0)=-(ce-2a^2)/(ca)$. Its kernel slope $-f_{xy}/f_{yy}$ minus $Y'$ therefore has derivative $e/a-3a/c$. This is nonzero precisely for a nondegenerate lifted zero. At our special point $a=c=1,e=4$ so this derivative is one.

The selected component and the precise count persist under sufficiently small $C^4$ perturbations on the closed disk and a short exterior collar. On a fixed thinner collar the normal derivative of $D$ stays positive and the two collar edges have opposite signs. Thus the new parabolic set there is a unique normal graph, $C^2$ close to the old one by the implicit function theorem. The untouched inner portion remains positive by compactness. The rank and the kernel along the new graph are close in $C^1$. Away from a small arc of the focus the kernel stays transverse by compactness. In that arc the slope difference has one simple zero by $C^1$ closeness and endpoint signs. At the new zero the displayed matrix retains its negative discriminant and positive determinant, and the resulting bounded component is still a disk. These assertions use no condition on the other components.

## Polynomial realization and genericity

Fix this compact neighborhood and an admissible perturbation tolerance. To approximate the smooth precursor in $C^4$ on it, multiply first by a smooth cutoff equal to one near the neighborhood. Convolve with a centered Gaussian of small variance. All derivatives through order four converge uniformly by uniform continuity of the compactly supported derivatives and concentration of the Gaussian at zero. For fixed variance the convolution extends holomorphically to two complex variables by integrating the entire Gaussian against compactly supported data. Its Taylor polynomials at zero, with real coefficients, converge with derivatives on the compact neighborhood. This proves the requisite polynomial approximation.

Take $L$ larger than both the approximating degree and four. Add a sufficiently small nonzero real multiple of $\operatorname{Re}(x+iy)^L$, keeping a margin for one more perturbation. Its Hessian determinant is
$$
 -\lambda^2L^2(L-1)^2(x^2+y^2)^{L-2}.
$$
This is the highest homogeneous part of the final determinant. Hence every parabolic component is compact and the infinity region is hyperbolic. The degree-$L$ form has $L$ distinct real projective zeros.

Small perturbations by arbitrary polynomials of degree at most four now provide the local genericity conditions **on the entire plane**. Here is a finite-dimensional argument with no restriction to a countable sample of points. At a named point the coefficients of the perturbation biject with Taylor data through order four. In this space the following bad sets have codimension at least three.

* The Hessian vanishes as a matrix, imposing three independent entries.
* It has rank one but its determinant has zero differential. Rank one is one equation, and in a locally smoothly chosen orthonormal eigenframe the two third-jet equations are $a=b=0$.
* It has rank one with regular determinant and tangent kernel. The second condition after rank one is $b=0$, with $a\ne0$. Either a degenerate lifted zero or a repeated linear eigenvalue imposes a further independent equation $2ce-6a^2=0$ or $25a^2-8ce=0$.

These conditions use an eigenframe aligned to the kernel at the point only, so there are no derivatives of the frame in the jet equations. Each indicated subset is covered by countably many smooth charts of the asserted dimension or less. Adding the two coordinates of the named point still gives dimension below the perturbation dimension. Projection back to perturbation coefficients has measure zero, by local Lipschitz bounds on compact subcharts and covering by small cubes. This excludes all the listed failures for arbitrarily small perturbations simultaneously. There are no unexamined singular points of the lifted line field over the strictly hyperbolic region because projection there is a local diffeomorphism. At a regular parabolic point where the kernel is transverse, $F_p=0$ but $F_x+pF_y\ne0$ in a chart containing the kernel. The remaining points are the generic lifted singularities considered above. Thus this gives genericity for the parabolic and asymptotic data used in the problem. If a separate dense genericity convention for smooth functions is intended, the open $C^4$ stability neighborhood also meets every dense smooth class in the corresponding topology.

## Why there must be other components for this polynomial

Orient the chosen boundary counterclockwise. The local frame at each tangency then has $x$ pointing along the boundary and $y$ inward, so $ac>0$. The sign of the relative angle derivative between kernel and tangent is the sign of $(2ce-6a^2)/(2ac)$, exactly the lifted index. Summing regular crossings of zero in the circle of relative angles modulo $\pi$ gives
$$
 P_+-P_-=\deg(\text{kernel in }\mathbb{RP}^1)-2
 =\operatorname{wind}(f_{xx}-f_{yy}+2i f_{xy})-2 .
$$
Indeed the oriented tangent of this smooth disk makes one turn (also immediate from its construction by shears and small normal graphs), hence its unoriented degree is two. The traceless complex expression on a positive rank-one Hessian is a positive multiple of the doubled image direction, the negative of the doubled kernel direction. It cannot vanish at a strictly hyperbolic point, where the eigenvalues differ.

Our boundary winding is therefore three. On a large counterclockwise circle the leading term of the complex expression is $2\lambda L(L-1)(x-iy)^{L-2}$, of winding $2-L$. If the exterior were all hyperbolic the two windings would agree, which is impossible. Thus the prescribed polynomial necessarily has more parabolic components. This explains precisely why it is compatible with [Guadarrama-García, §1 Corollary 1, p. 2, and §7, Theorem 4, pp. 10–11](https://arxiv.org/pdf/2510.04025v1), where connectedness of the whole compact parabolic set enters the obstruction and the index formula counts all components. Aicardi's different counterexample in the book has two positive and one negative point on a chosen component. Here the chosen component has one positive and no negative points.

