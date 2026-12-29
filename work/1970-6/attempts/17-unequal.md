# Quantitative unequal first modes · 1970-6 · 2026-12-29

**Candidate bound.** For the square $2\pi$ torus, $H=\cos x+c\cos y$,
$0<c<1$, I obtain
$$
 T_{\rm first}\le \exp\left(C c^{-1}(1+|\log(1-c)|)^2\right).
$$
This is an upper estimate only. No matching lower estimate is claimed.
I use [16's temporal identity](16-low-frequency.md), based on
[Le Brigant and Preston, §2.3 (6), p. 6](https://arxiv.org/pdf/2304.05674v3),
and the graph adjustment idea of [20](20-fundamental.md).
The change is an explicit adjustment with a prescribed graph quotient
and an exact second primitive without a density argument. The first
point for independent audit is smooth gluing through the cap endpoints.

Write $X=c\sin y\,\partial_x-\sin x\,\partial_y$, $s=\sqrt c$,
$b=1-c$, $L=1+|\log b|$. We construct smooth real $f,z,e$ with
$$
 Xf=\sin y,\quad Xz=f-e,\quad
 \|f\|_2\ge c_0 s^{-1/2},\quad
 \|e\|_{H^1}\le c_0 s^{-1/2}/4,\quad
 \|\nabla z\|_2\le\exp(C L^2/c).
$$
All norms use normalized area. On $-\pi<x<\pi$ take
$$
 f=(x-\operatorname{sgn}(x)M(H))/c,\qquad
 e=\sin x\,B(H,y)/c,
$$
where $M(h)=0$ for $h\ge b-\eta$ and $\pi$ for $h\le-b+\eta$
for some small $\eta>0$. This ensures smoothness at zero and the
periodic seam by using the respective local coordinates. It gives
$Xf=\sin y$ identically. On $s/2<x<s$, $|y|<\pi/4$ one has $H>b$
and $f=x/c$, giving the stated lower bound with an absolute $c_0>0$.

## Adjustment of the endpoint averages

On $|h|<b$ write $x_h(y)=\arccos(h-c\cos y)$,
$S_h(y)=\sin x_h(y)$. Define
$$
 J_+(h)=\int_0^{2\pi}\frac{x_h(y)}{S_h(y)}\,dy,
 \qquad
 J_-(h)=\int_0^{2\pi}\frac{x_h(y)-\pi}{S_h(y)}\,dy.
$$
Near $b$, $J_+$ extends smoothly because
$F(t)=\arccos t/\sqrt{1-t^2}$ is smooth through $t=1$.
For $|h-b|\le b/2$ the extended first derivative is $O(b^{-3/2})$,
since $t=h-c\cos y\ge-1+3b/2$ and $F$ may be smoothly extended to
$t\le 3/2$ past 1. At $h=b$,
$1+t=2b+c(1-\cos y)$ and $|F(t)|\le C/\sqrt{1+t}$,
so $|J_+(b)|\le CL$ by integration (separate $c\le1/2$).
For $J_-$ use $J_-(h)=-J_+(-h)$.

Choose smooth $\phi$ supported in $(1,2)$ of integral 1, and a smooth
cutoff $\chi$ supported in $(-1,1)$ equal to 1 on $[-1/2,1/2]$.
Use a small absolute $\kappa>0$ and scales
$r_j=4^{-j}\sqrt b/16$ for $1\le j\le N$. Take
$$
 B_+^0(h,y)=\frac{J_+(b)}N\sum_{j=1}^N
 \frac1{r_j}\phi\!\left(\frac{\pi-y}{r_j}\right)
 \chi\!\left(\frac{h-b}{\kappa c r_j^2}\right)
$$
with periodic extension in $y$. Its $dy$ integral equals $J_+(b)$
for $|h-b|\le\kappa c r_N^2/2$. On the support after $h=H$ one has
$1-\cos x=c(1+\cos y)+O(\kappa c r_j^2)\asymp c r_j^2$,
so $|\sin x|\asymp s r_j$ and the area is $O(s r_j^2)$.
In the $j$th term of $\sin x\,B_+^0(H,y)$, omitting the prefactor
$J_+(b)/N$, the size is $O(s)$ and the first derivatives are
$O(1/r_j)$ and $O(s/r_j)$, respectively, since
$|H_x|\lesssim s r_j$, $|H_y|\lesssim c r_j$.
Disjoint supports in $y$ give
$$
 \|\sin x\,B_+^0(H,y)/c\|_{H^1}^2\le C L^2/(N s^3).
$$

Fix a smooth bump $\Phi$ of integral 1 supported at
$1/4<\pi-y<1/2$, and let
$$
 \eta=\kappa_1 c^3 b^4 r_N^2,\quad
 B_+(h,y)=B_+^0(h,y)+
 \Phi(y)(J_+(h)-J_+(b))\chi((h-b)/(2\eta)).
$$
For sufficiently small absolute $\kappa_1>0$,
$2\eta\le\min(b/4,\kappa c r_N^2/2)$.
On the new support $|\sin x|\asymp s$ and its area is $O(\eta/s)$
by the change from $x$ to $H$. In the new summand, after multiplication
by $\sin x/c$, the amplitude and first derivatives are bounded by
$C c^{-1} b^{-3/2}$, using the vanishing difference at $b$.
Thus the extra squared norm is at most
$C\eta/(s c^2 b^3)\le C\kappa_1/s$.

Take $B(h,y)=B_+(h,y)-B_+(-h,y+\pi)$. The two supports in $h$
are disjoint, and the second contribution has identical cost by
translation. Now $\int B(h,y)dy=J_\pm(h)$ on $|h\mp b|\le\eta$.
Choose $N=\lceil C_1 L^2/c\rceil$ with $C_1$ large enough, and
$\kappa_1$ small enough, to get the required $H^1$ estimate for $e$.

## Exact primitive with controlled derivatives

For $|h|<b$ put
$$
 M(h)=\frac{J_+(h)-\int B(h,y)\,dy}{\int S_h(y)^{-1}\,dy}.
$$
The endpoint identities give exactly the prescribed constants throughout
the endpoint collars. Extend by these constants to the caps. On the
domain $|h-c\cos y|\le1$ set
$$
 q(h,y)=\frac1c\left(\frac{x_h(y)-M(h)}{S_h(y)}-B(h,y)\right).
$$
It is smooth up to the domain boundary, including $x_h=0,\pi$,
by $F(t)$ near the former and $-F(-t)$ near the latter.
It satisfies $(f-e)(x,y)=\sin x\,q(H,y)$ and has zero $dy$
integral on every middle graph. Moreover
$$
 \sup(|q|+|q_h|)\le C(c b\eta r_N)^{-C}\le \exp(C' L^2/c).
$$
Indeed the displayed formulas for $B$ and its $h$ derivative use
only fixed inverse powers of the small parameters, times $O(L)$.
For $|h|\le b-\eta$, $S_h\ge\sqrt\eta$, and the denominator of
$M$ is at least $2\pi$. Ordinary differentiation gives a polynomial
bound there. Elsewhere the smooth quotient $F$ or $-F(-t)$ has
its opposite singular endpoint at distance at least $b$, giving
the same estimate. Finally $|\log(c b\eta r_N)|=O(L^2/c)$.

On $h>-b/2$ define $Z_+(h,y)=-\int_0^y q(h,t)dt$ using
$-\pi\le y\le\pi$. The path remains in the domain because
$h-c\cos t$ varies monotonically between its value at zero,
which lies in $[-1,1]$, and the permitted endpoint value.
This defines a smooth function after substituting $h=H$, including
at the cut $y=\pm\pi$. In detail, near any cut point $h\le b$.
For $h<b$ the full integral vanishes, so the two primitives match.
At $h=b$ use a smooth extension of the integrand near the boundary
$t=\pm\pi$ past $h-c\cos t=1$ via $F$ and $M=0$. The full extended
integral is zero on the middle side and therefore flat at $h=b$.
The two smooth local formulas have identical jets on the entire
physical cut. Gluing yields a smooth function there.

On $h<b/2$ define $Z_-(h,y)=-\int_\pi^y q(h,t)dt$ on $0\le y\le2\pi$.
The reflected argument gives the same conclusion. Each primitive
has $XZ_\pm(H,y)=\sin x\,q(H,y)$ wherever defined.
Patch by a smooth partition in $h$ alone with derivatives $O(1/b)$.
This produces $z$ with the claimed equation and gradient bound
by differentiating the bounded-length integrals.

## Time estimate

For a fixed nonzero smooth bump $a$ supported in $(0,1)$ and
$A(t)=a(t/T)$ use $g=Af-A'z$. The identity in the linked notes gives
$$
 I=(\|\nabla e\|_2^2-\|Xz\|_2^2)T^{-1}\int(a')^2+
       \|\nabla z\|_2^2 T^{-3}\int(a'')^2 .
$$
The first coefficient is at most $-c_0^2/(2s)$ by the triangle
inequality. Increasing the absolute exponent constant thus gives a
strictly negative index at the stated duration. This proves the
candidate bound, subject to verification of the geometric implication
in the lead article. It does not decide equal amplitudes.
