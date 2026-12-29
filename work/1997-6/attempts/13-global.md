# [1997-6](../../../catalog/1997/1997-6.json) · One oval in the entire plane

**29 December 2026 UTC · Stronger smooth candidate.** For [Panov's question, p. 119](../../../book/arnolds-problems.pdf#page=134), construct a smooth real function with one regular compact parabolic oval in the **whole** plane. Its Hessian is positive definite inside and indefinite everywhere outside. There is exactly one special point, a focus of index $+1$. No claim of polynomiality is intended. The linear growth with a nonpolynomial angular profile is essential to distinguishing this construction from the polynomial obstruction in [Guadarrama-García, §1, Corollary 1 and §7](https://arxiv.org/pdf/2510.04025v1). The first remaining step is independent hostile verification of the sign estimates and global gluing. For the version allowing other parabolic components there is a much shorter [collar argument](13-collar.md).

## Reduction to a strip

Fix $e=1/50$. We will construct a smooth function $F(X,Y)$ for $X\ge0$, equal to
$$
 F_*(X,Y)=\frac16(X-be)^3+\frac{C Y^2}{2b}
$$
outside a rectangle $[0,3]\times[-U b,U b]$. Here $b>0$ is small and $U,C$ are positive fixed constants. Its parabolic curve is a graph $X=q(Y)$ with $0<q<1$, equal to $be$ on both tails. The determinant is negative for $0\le X<q$ and positive for $X>q$, with positive $X$ derivative at the graph. The unique kernel tangency will be a positive focus. We later use $X=1/x,\ Y=y/(\lambda x)$, $f=x F$ in a sector $x>0$, after a small adjustment to an exact radial background. The edge $X=0$ represents infinity. No construction for negative $X$ is needed.

## Hessian factorization

Use the variable $u=Y/b$ and primes for derivatives in $u$. Take smooth even profiles $a,B,H,K$, allowing $B\ge0$, and set
$$
 d=H',\qquad t=X+b a(u),\qquad
 F_1=\frac{t^3}{6}+b X H(u)+b K(u).
$$
Here $d$ is odd. Prescribe a smooth nonnegative $L$ with $BL=b d^2$. Set
$$
 K''=L-d' B-\tfrac12 a''B^2+b a d'+2b a'd .
$$
The Hessian entries and determinant are
$$
 (F_1)_{XX}=t,\qquad (F_1)_{XY}=a't+d,\qquad
 (F_1)_{YY}=(a')^2t+\frac{a'' t^2/2+X d'+K''}{b},
$$
$$
 b\det\nabla^2 F_1=(t-B)\left[L+d't+\tfrac12a''t(t+B)\right].
 \tag{1}
$$
This follows by multiplication with $X=t-ba$. In particular the desired curve is $q(Y)=B(u)-b a(u)$. Where $B>0$ its kernel in the $(X,Y)$ coordinates has slope $dX/dY=-a'-d/B$. The difference from the graph slope is
$$
 -d/B-B'/b .
 \tag{2}
$$
Where $B=d=0$ the kernel is horizontal provided the $YY$ entry stays positive there. The next steps maintain this factorization at and exterior to the graph. An interior correction ensures positive definiteness further in.

## Profiles

Take $\delta=1/100$. All choices described on $u\ge0$ are extended by the stated parities. Smooth transitions between constant plateaus may be made with smooth monotone step functions flat at both ends. Assume $0<b<1/10$ and further decrease it below after fixing all other constants.

* On $[0,\delta]$ let $d$ decrease smoothly from zero to $-1$, with $d=-u/\delta$ near zero, $d<0$ for $u>0$, $d'\le0$, and $d=-1$ near $\delta$. Such a transition follows by integrating a nonnegative smooth density equal to $1/\delta$ near zero, supported before $\delta$ and of total one. Keep $d=-1$ until $7\delta$, then increase it smoothly to zero by $8\delta$, keeping $d'\ge0$ and $d=0$ thereafter.
* Up through $3\delta$ use $a(0)=e$ and $a'=-3d$. Between $3\delta$ and $4\delta$ interpolate the affine continuation to the constant $-e$ by a smooth convex combination and keep this constant thereafter. In particular $-e\le a\le e+12\delta<1/4$. Take $M\ge1$ bounding $|a''|$ on the transition $[3\delta,4\delta]$.
* Use $B=1$ up to $\delta$, then decrease smoothly to $b$ by $2\delta$. Keep $B=b$ until $5\delta$, then decrease smoothly to $b/C$ by $6\delta$. Here $C>1$ is a large fixed constant chosen below. From $6\delta$ on use $B=b d^2/C$. Up to $6\delta$ set $L=b d^2/B$, and thereafter initially take $L=C$, including where $d=0$. We will adjust $L$ only beyond $9\delta$, where $B=d=0$.

These choices ensure $0<q<1$ because $B\ge b$ where $a$ might be positive and $a=-e$ wherever $B<b$. Where $a$ first turns negative $B=b$. The only zero in (2) occurs at $u=0$ since $d<0$ and $B'\le0$ on the positive half with $B>0$. Choose the even primitive $H$ of $d$ vanishing for $|u|\ge8\delta$. The even second primitive $K$ is fixed below.

## The small shoulder correction

Choose $\eta>0$ so small that $\eta<1/10$ and $M(3\eta)(4\eta)/2<1/2$. Fix $0\le\chi\le1$ smooth in $X$, zero for $X\le\eta$, one for $X\ge2\eta$. Take an even smooth $G(u)$ zero on $|u|\le 2\delta$, with
$$
 G''\ge0\quad(0\le u\le6\delta),\qquad
 G''\ge 10M\quad(3\delta\le u\le4\delta),\qquad
 G=0\quad(u\ge7\delta).
$$
For example integrate a nonnegative bump twice with zero initial data, the bump supported in $(2\delta,5\delta)$ and at least $10M$ on $[3\delta,4\delta]$, then multiply the primitive by a cutoff from one to zero between $6\delta$ and $7\delta$. Choose $C>2+\sup|G''|$, which completes the earlier prescription of $B$. Define
$$
 F_2=F_1+b\chi(X)G(u).
$$
This correction does not affect the graph or its exterior since $q\le b(1+e)<\eta$ wherever $G$ can be nonzero, taking $b$ sufficiently small. Its Hessian increments in $XX,XY,YY$ are $b\chi''G,\ \chi'G',\ \chi G''/b$.

For the next estimates work in $0\le X\le3$ and by symmetry take $u\ge0$. All constants are independent of small $b$.

1. For $0\le u\le\delta$ there is no correction and $t\ge be>0$. The bracket in (1) is
   $$
   b d^2+(-d')t\big(\tfrac32(t+1)-1\big)>0.
   $$
   Indeed $d$ vanishes only at zero, where $-d'>0$. For $\delta\le u\le2\delta$ the bracket is simply $b/B>0$.

2. For $2\delta\le u\le7\delta$, first take $X\le\eta$, where the correction is zero. The bracket is at least $1$ except possibly for $3\delta\le u\le4\delta$, since $L\ge1$ and $d'=0$. On the exceptional interval $B=b$, $|t|\le3\eta$ and $|t+B|\le4\eta$ for small $b$, so the bracket exceeds $1/2$. This proves strict crossing and the two determinant signs in this part, even when $t<0$.

3. In that same $u$ range take $\eta\le X\le 3$. Then $(F_2)_{XX}=t+O(b)\ge\eta/2$ and $(F_2)_{XY}=O(1)$. The formula for $K''$ gives
   $$
   b(F_2)_{YY}=L+\tfrac12 a''(t^2-B^2)+\chi G''+O(b).
   $$
   On $[3\delta,4\delta]$ the $a''$ term is bounded below by $-1/2$ for $X\le 2\eta$, by the same smallness estimate. For larger $X$ it is bounded below by $-9M$ and $\chi G''\ge10M$. Elsewhere $a''=0$, and any negative $G''$ occurs where $L=C$. Thus the right side is uniformly bounded below by $1/4$ for small $b$. This proves positive definiteness there by the Schur complement.

4. For $u\ge7\delta$ the correction vanishes and $a=-e$. Up to $8\delta$ the bracket is $C+d't\ge C-be\sup|d'|>0$. Thereafter it equals $L$, which will stay bounded below by a positive constant. On the graph with $B=d=0$, the $YY$ entry is $L/b>0$ there.

Consequently the determinant has precisely the signs asserted and its $X$ derivative is positive on the graph. For $X>q$ the Hessian is positive definite since $t>B\ge0$ and the corrected part has already been checked.

## Exact matching in the tails

All specified $K''$ are uniformly bounded as $b\downarrow0$. Take $K'(0)=0$. To achieve $K'(u)=Cu$ on the positive tail require $\int_0^\infty(K''-C)\,du=0$. The discrepancy from $[0,9\delta]$ is bounded independently of $b$. On a disjoint fixed interval beyond $9\delta$ correct it by adding a multiple of a smooth bump of integral one to $L$, hence to $K''$. Choose the bump sufficiently broad and low so the magnitude of the added term never exceeds $C/2$. Set the additive constant in $K$ to achieve $K(u)=Cu^2/2$ on both tails by evenness. This fixes a common $U$ beyond which $F_2=F_*$, and $H,K$ and their first two derivatives are uniformly bounded on $[-U,U]$. In particular $L\ge C/2$ on the corrected part.

## Exact matching in the interior

Use a smooth cutoff $0\le\zeta(X)\le1$ equal to one up to $X=2$ and zero from $X=3$ onward, with $|\zeta'|\le C_0\sqrt{1-\zeta}$, for instance one minus the square of a smooth step. Set
$$
 F=F_*+\zeta(F_2-F_*).
$$
On $2\le X\le3$, for $F_2$ the Schur complement $S_2=(F_2)_{YY}-(F_2)_{XY}^2/(F_2)_{XX}$ is uniformly bounded below by a positive constant independent of $b$. Indeed in step 1 above, (1) gives this lower bound using $t-B\ge1/2$, $t\le4$, and the positive lower bound of $d^2+(-d')$ on $[0,\delta]$ or $1/B\ge1$ thereafter. Steps 3 and 4 give an even stronger bound of order $1/b$ on this strip. For $F_*$ the complement is $C/b$.

In this transition $F_2-F_*$ and its first two $X$ derivatives are $O(b)$, and its $Y$ derivative is $O(1)$, by the explicit formulas and the tail matching. Both $XX$ entries are bounded above and away from zero, both mixed entries bounded. Relative to the convex combination of Hessians, differentiating the cutoff thus introduces an $O(b)$ error in the $XX$ entry, an $O(\sqrt{1-\zeta})$ error in the mixed entry and no error in $YY$. The Schur complement of the convex combination is at least the convex combination of complements, by convexity of $v^2/w$ for $w>0$. The corrected $XX$ entry remains bounded away from zero. Thus for some fixed $c_0,C_1>0$ the resulting complement is at least
$$
 \zeta c_0+(1-\zeta)C/b-C_1(b+\sqrt{1-\zeta}).
$$
The square-root error is bounded by $(1-\zeta)C/(2b)+O(b)$ by completing the square. This proves positive definiteness throughout the transition. Beyond it $F=F_*$ is positive definite in Hessian. All smallness conditions on $b$ can now be met simultaneously.


## Lifted index in the strip

The corrections vanish near the parabolic graph. Equations (1)–(2) and the horizontal kernel on its tails show there is just one tangency, at $(X,Y)=(1-be,0)$. For clarity put $x_1=Y$, $y_1=X-(1-be)$, so $y_1$ points inward. There the Hessian in these coordinates is $\operatorname{diag}(0,1)$. The derivative of its determinant in $y_1$ is $2/(b\delta)$ by (1), since $t=B=1$, $d'=-1/\delta$, $a''=3/\delta$. The derivative of the difference of kernel and graph slopes with respect to $x_1$ is $1/(b\delta)$ by (2).

For any such graph write $A=F_{x_1x_1y_1}$ and $E=F_{x_1x_1x_1x_1}$ at the point. Then $A$ is the inward derivative just computed. The graph has second derivative $2A-E/A$ by differentiating the determinant twice. The kernel slope has derivative $-A$, so the relative derivative is $E/A-3A$. For the quadratic direction equation
$$
 P=F_{x_1x_1}+2pF_{x_1y_1}+p^2 F_{y_1y_1}=0
$$
the lift is given in $(x_1,p)$ by $(P_p,-P_{x_1}-pP_{y_1})$ after eliminating $y_1$. Its linearization is $\left(\begin{smallmatrix}2A&2\\-E&-3A\end{smallmatrix}\right)$. Hence the trace is $-2/(b\delta)$ and determinant $2A(E/A-3A)=4/(b\delta)^2$. This is a nondegenerate focus.

## Radial extension and the ordinary plane

Fix $b$ as above. For a small $\lambda>0$ use the projective chart $X=1/x,\ Y=y/(\lambda x)$ on $x>0$. If $f(x,y)=xF(X,Y)$, then
$$
 \nabla^2 f=x\,J^\top(\nabla^2 F)J,\qquad J=\frac{\partial(X,Y)}{\partial(x,y)}.
$$
In fact the terms from differentiating $J$ cancel the cross terms since $xX,xY$ are affine. Thus the signature and regularity of the determinant zero set are preserved. The map carries asymptotic directions and contact elements to the corresponding ones. More explicitly, its prolongation to directions sends the contact equation to a nonzero multiple of itself, since the vectors in the direction line are mapped by $J$. On the smooth lifted surface a local generating vector field is dual to the restricted contact form by a nonvanishing area form. It therefore transforms by conjugation and a nonzero smooth factor. The index and the focus property are unchanged.

Start with the radial function, for $r=\sqrt{x^2+y^2}\ge1/4$,
$$
 f_{\rm rad}=r\,U_0(1/r),\qquad
 U_0(v)=\frac{C}{b\lambda^2}+\frac{(v-be)^3}{6}.
$$
The radial Hessian eigenvalue is $v^3(v-be)$ and the tangential one is $v(U_0-vU_0')$, strictly positive for $0<v\le4$ when $\lambda$ is sufficiently small. The radial function has its sole parabolic circle at $v=be$, a regular crossing with kernel radial. Extend it inside $r=1/4$ by a strictly convex smooth radial function. For this, prescribe a positive smooth second derivative on $[0,1/4]$ agreeing near $1/4$ with the old one, constant near zero and of integral equal to the existing first derivative at $1/4$. This is possible by retaining the existing part only on a short interval, taking a small positive baseline and adding a nonnegative interior bump to reach the integral. Integrate from zero with initial derivative zero and adjust the additive constant at the join. The result is quadratic near zero and has positive definite Hessian throughout the new part.

For $x>0$ set
$$
 f=f_{\rm rad}+x\,[F(X,Y)-F_*(X,Y)] ,
$$
using only $f_{\rm rad}$ for $x\le0$. The added part vanishes for $x\le1/3$ and for $|Y|\ge Ub$, so this is smooth everywhere. On the relevant rectangle in the strip the projective representative $f/x$ after subtraction of the irrelevant constant $C/(b\lambda^2)$ is
$$
 F-F_*+
 \frac{C}{b\lambda^2}\big(\sqrt{1+\lambda^2Y^2}-1\big)
 +\frac{(X-be\sqrt{1+\lambda^2Y^2})^3}{6(1+\lambda^2Y^2)} .
$$
It tends in $C^4$ to $F$ as $\lambda\to0$, up to and including $X=0$, by rationalizing the first difference. Consequently on this compact rectangle the unique zero graph persists with positive $X$ derivative, by the implicit function theorem in a thin band and the strict determinant signs on the compact remainder. The new graph stays strictly above zero. The unique focus persists by the simple relative slope zero and the strict linearization inequalities, as in the [local stability argument](13-collar.md). Away from its small arc transversality is uniform. One may enlarge $U$ slightly so the formula equals the radial background in open side collars.

Along a fixed ray in the chart $Y$ is constant and $X$ decreases outward. Thus the graph crosses each affected ray exactly once. At the radial side collars it agrees with $X=be\sqrt{1+\lambda^2Y^2}$. Everywhere else the only crossing is the original radial one. There is therefore a single smooth star-shaped closed curve, a positive definite disk on its inside and negative determinant throughout its exterior. This completes the candidate construction for the stronger interpretation.

All the asserted parabolic zero and lifted nondegeneracy conditions hold on the whole plane. They are open in the fine smooth topology: use the above compact estimates around the oval, and at every other point off that neighborhood require the strict determinant sign by a sufficiently small pointwise second-jet tolerance. Thus additional genericity conditions dense in this topology can be imposed if needed. This is a smooth construction and involves no bound on polynomial degree or algebraicity.


## Two real analytic consequences

The example can be chosen real analytic, even algebraic as a function. Let $v=(x,y,1)/\sqrt{1+x^2+y^2}$ and consider $h(v)=v_3 f(v_1/v_3,v_2/v_3)$ on the upper unit hemisphere. This is smooth through the equator by the radial and projective formulas above. More explicitly, near any equatorial direction choose rotated affine axes $(x',y')$ with $x'>0$. The perspective function $f/x'$ is smooth in $1/x',y'/x'$ down to $1/x'=0$, and $h=v_1'(f/x')$ there. In the modified sector this was verified directly, and elsewhere it follows from the radial formula. The Hessian of the perspective function has strictly negative determinant on this edge. In the modified strip this was proved at $X=0$. In ordinary radial sectors use the ray as the $x'$ axis. The radial perspective at $(1/x',y'/x')=(0,0)$ has diagonal entries $-be$ and $U_0(0)>0$ and zero mixed entry. A finite set of these charts covers the equator, with determinant negativity stable on compact subcharts.

Approximate $h$ uniformly through order four by polynomials $P(v)$ on the closed hemisphere. For instance extend smoothly to a compactly supported function on ambient three-space using the chart extensions, a partition of unity and radial projection, then use Gaussian smoothing and Taylor approximation as in [13-collar](13-collar.md). The function
$$
 f_P(x,y)=\sqrt{1+x^2+y^2}\ P\left(\frac{(x,y,1)}{\sqrt{1+x^2+y^2}}\right)
$$
is globally real analytic and algebraic over $\mathbb R(x,y)$. Its perspective functions are close in $C^4$ through the equator because they are $P(v)/v_1'$ there. Thus all sufficiently distant points stay hyperbolic, and on the remaining compact set the usual $C^4$ stability gives the unique oval with its focus. This is not a polynomial in $x,y$.

One may instead obtain a function extending holomorphically to $\mathbb C^2$. The same finite chart bounds give $|\nabla^j f|=O(r^{1-j})$ for $j\le4$ as $r\to\infty$ by differentiating $f=x' F(1/x',y'/x')$. The Hessian determinant satisfies $D\le-c r^{-4}$ there with $c>0$ by the projective congruence formula and $|\det J|=(x')^{-3}$. Convolve $f$ with the centered planar Gaussian of variance $\sigma^2$ in each coordinate. The linear growth ensures entire extension of this convolution using the complexified Gaussian, by absolute locally uniform convergence. For $0<\sigma\le1$ the Hessian error at large $r$ is $O(\sigma^2 r^{-3})$ uniformly. Indeed, for shifts of norm below $r/2$ take the first-order Taylor expansion of the Hessian and cancel its linear term by symmetry. Use the fourth derivative bound for the quadratic remainder. The remaining Gaussian tail contributes at most a constant times $\exp(-r^2/(8\sigma^2))$ by boundedness of the Hessian. Consequently the determinant error is $O(\sigma^2 r^{-4})$, preserving the exterior sign for small $\sigma$. Compact $C^4$ convergence finishes as before.

