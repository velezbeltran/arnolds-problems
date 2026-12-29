# [1983-5](../../../catalog/1983/1983-5.json) · A planar lift in all even degrees

**Candidate lower bound, 29 December 2026.** For $d=2m\ge4$ let P be a real polynomial of degree d on $\mathbb R^n$, with a chosen affine hyperplane $t=0$, having $U,V$ strict maxima in the full and restricted spaces respectively. In coordinates $(s,t)$ one can construct a degree-d polynomial in $(s,t,w)$ with at least
$$
 mU+\binom m2 V
$$
strict maxima and a hyperplane restriction with at least U. If both input spaces have the full real Morse counts $(d-1)^n,(d-1)^{n-1}$, so do the output spaces in dimensions $n+1,n$.

In particular, start with the simultaneous flag of dimensions three and two in [15-quartic](15-quartic.md), giving 14 and 5. This gives $14,33,80,193,466,\ldots$ with full reality, by a simpler argument than the tilted quadratic induction there. For unrestricted quartics start instead with 35 and 14 in dimensions four and three as verified in that note, giving $35,84,203,490,1183,\ldots$. The lift is independent of the initial examples.

## Construction in the (t,w) plane

First arrange that the input maxima are Morse, all chosen full-dimensional critical points miss the hyperplane and the normal derivative at all chosen hyperplane critical points is nonzero. A small linear perturbation in s followed by one in t suffices, by Sard and the finiteness of isolated critical points of a polynomial. In the full-reality case preserve all selected Morse points and include every one of them in the genericity requirements. In the unrestricted case use disjoint compact neighborhoods with strict boundary gaps, protecting both lists at once. If needed, use an additional tiny generic perturbation to ensure no extraneous critical components. For t in a small open interval about zero the selected restricted critical points continue smoothly in s with the same Hessian signatures and nonzero t derivatives.

We construct a degree-m polynomial $R(t,w)$ with the following properties.

1. At each selected full-dimensional critical t value, $R=0$ has m simple real roots in w.
2. There are $2\binom m2$ simple folds of the projection of $R=0$ to t, in the small interval. They come in pairs, one local minimum and one local maximum of t per pair.
3. R has at least $(m-1)^2$ real Morse points off $R=0$ with t in the same interval.
4. $R(t,t)$ is constant.

For $m=2$ simply take $R=w^2-t^2+\delta$ with small positive $\delta$. The origin gives the off-curve saddle, and $(\pm\sqrt\delta,0)$ the folds.

For general m take $l_0=w-t$, $l_i=w-a_i t-b_i$, $1\le i\le m-1$, with distinct slopes and no triple point. Arrange the crossings on $l_0$ at increasing parameters $t_i$, taking $b_i=(1-a_i)t_i$ and alternating the signs of $1-a_i$. This is an open set of choices in the free line parameters, so we may avoid all other degeneracies. Dilate about zero to place every crossing strictly inside the small interval in t, disjoint from the selected full-dimensional t values. The omitted product $D_{ij}=\prod_{k\ne i,j}l_k$ has nonzero value at the crossing $p_{ij}$. For $i=0$ its sign there is independent of j, since
$$
 D_{0j}(p_{0j})=\prod_{k\ne 0,j}(1-a_k)(t_j-t_k)
$$
and the two sign patterns cancel. Choose a nonzero constant c of this common sign. Set
$$
 R=\prod_i l_i+\delta\left(c+\sum_{1\le i<j\le m-1}c_{ij}D_{ij}\right)
$$
with $\delta>0$ small. Choose the $c_{ij}$ separately so at $p_{ij}$ the parenthesis divided by $D_{ij}$ is strictly positive. All other summands vanish there. The same condition already holds at crossings on $l_0$, and $R(t,t)=\delta c$. Property 1 follows by persistence at finitely many fixed parameters.

Near each crossing, divide by $D_{ij}$, recenter t and w, and rescale both by $\sqrt\delta$. After division by $\delta$ the equation tends smoothly on compact sets to
$$
 (W-a_i T)(W-a_j T)+c'=0,\qquad c'>0,
$$
where $a_0=1$. This gives two simple real folds at $T=\pm 2\sqrt{c'}/|a_i-a_j|$, one of each type. They persist, proving property 2. The original product has a Morse saddle at every crossing, persisting with nonzero critical value because the perturbation is nonzero there. In each bounded chamber it has one Morse point by strict negative definiteness of the Hessian of the log absolute product and vanishing at the boundary. There are $\binom{m-1}2$ bounded chambers by the ordinary region count and $2m$ unbounded regions. Their closures lie in the desired t interval by convexity. The total gives property 3.

## The lift

Take $F=-R^2+\tau P(s,t)$ with small positive $\tau$. At the simple graph points in property 1 the restriction of P to $R=0$ supplies m copies of every selected full-dimensional Morse point. At a fold write $t=t(w)$ locally. The constrained Hessian at a continued restricted critical point has its old s block and the extra entry $P_t t''(w)$ with no mixed terms. The sign of $P_t$ stays fixed on each continuation, so each pair adds one maximum per selected lower-dimensional maximum. These points acquire one negative normal direction in F. Indeed solve the normal critical equation in the coordinate R, then divide the reduced function by $\tau$ to recover the restriction of P in the smooth limit. The selected points have disjoint neighborhoods.

At the points in property 3, $-R^2$ has invertible two-dimensional Hessian $-2R\operatorname{Hess}R$. Solve both normal equations in t,w and divide the reduced function, after subtracting the constant value of $-R^2$ there, by $\tau$. The smooth limit is the restriction of P to that t value. This yields every selected continued point, though no maxima from this group are needed.

In the full-reality case this totals
$$
 m(d-1)^n+\left(m(m-1)+(m-1)^2\right)(d-1)^{n-1}
 =(d-1)^{n+1}.
$$
On $w=t$ the restriction is exactly $\tau P$ plus a constant. An arbitrarily small generic perturbation preserves all selected points in both dimensions and ensures smooth complex projective leading hypersurfaces in both spaces. By Bézout there are no further critical points in the full-reality case. This completes the induction step.

## A simultaneous section for the 38-maximum quartic

Take the [quartic with 38 maxima](12-thirtyeight.md) and its notation. In the affine section $y=2x-9.3$ let
$$
 K(x)=J+3Aq-q^3/D_0,\qquad L(x)=-D_0(q+3D_0)
$$
with the section substituted before differentiating. Direct rational substitution gives these signs, taking decimal inputs as exact.

| Function | Points in increasing order | Signs |
|---|---|---|
| $D_0^2 K'$ | $-2,-1.37,2,2.5,4,5,30,40$ | $+,-,+,-,+,-,+,-$ |
| $L'$ | $0,1,2.8,3$ | $+,-,+,-$ |

Since the polynomial degrees are at most seven and three, respectively, every intervening zero is simple. On the three outer angular branches in the cited proof, the rescaled reduced height converges smoothly to K near each such limiting point. Both eliminated Hessian directions are negative. On the axis, the rescaled height converges smoothly to L, again with both transverse Hessian directions negative and zero mixed entries with x. Thus this same quartic for all sufficiently small positive h has at least $3\cdot4+2=14$ maxima in the section, simultaneously with the 38 ambient maxima. This suffices for the unrestricted lift with $U_3=14,U_4=38,U_{n+1}=2U_n+U_{n-1}$ for $n\ge4$, giving $90,218$ in the next two dimensions. Full reality of the ambient critical set does not hold for this seed.
