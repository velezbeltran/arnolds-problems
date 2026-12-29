# [1997-3](../../../catalog/1997/1997-3.json) · A compact ambient example · 29 December 2026 UTC

**Candidate extension.** The disk calculation in [the note](../paper.tex) yields a plane Martinet surface in three-space. Here is a separate construction on the closed analytic manifold $S^2\times S^1$. For any integer $N\ge1$ there is a real analytic plane field satisfying (G1) and (G2) of [Zelenko and Zhitomirskii, pp. 284–289](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=9), with at least $N$ disjoint regular characteristic circles contractible in its Martinet surface. The intended notion of contraction includes tangencies in the filling disk, as in their [example, footnote 4 and conjecture, pp. 292–294](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=14). No priority claim is intended.

## The field and its degeneracy surface

Use the sphere $x^2+y^2+s^2=1$, with azimuth $\phi$ off the poles, and write $t$ for the angle on the separate circle. Choose $1/2\le a_1<\cdots<a_N<1$ and a polynomial $P$ with $P'(s)=\prod_j(s-a_j)$. Put $g=cP$ for a sufficiently small constant $c>0$. Use the kernel of the one-form
$$
 \eta=dt+(\sin t-g(s))(x\,dy-y\,dx).
$$
Here $dt$ denotes the global angular form. The coefficient of $dt$ is one. Off the poles write $B=(1-s^2)(\sin t-g(s))$ so that $\eta=dt+B\,d\phi$. Then
$$
 \eta\wedge d\eta=F\,dt\wedge ds\wedge d\phi,\qquad
 F=B_s=-2s\sin t-[(1-s^2)g(s)]'.
$$
The two-form $ds\wedge d\phi$ is the negative of the area form for the outward sphere orientation and extends across the poles. Thus the Martinet surface is $S=\{F=0\}$ globally.

The equator is absent since $F(0,t)=-g'(0)\ne0$. Hence on $S$ the derivative $F_t=-2s\cos t$ is nonzero except possibly where $\cos t=0$. There $|F_s|\ge 2-\|[(1-s^2)g]''\|_\infty>1$ for small $c$. Those points are away from the poles since $\|g\|_\infty<1$. This proves regularity (G1) globally.

## Tangencies and periodic leaves

On $S$ away from the poles, tangency would require $B=0$, by testing the azimuthal direction. This forces $\sin t=g(s)$ and $g'(s)=0$, hence $s=a_j$. At all such points $F_s=-(1-s^2)g''(s)\ne0$ and $F_t\ne0$. Thus $dt$ restricts nontrivially to $S$ at these points, excluding tangency.

For $s\ne0$ the equation is
$$
 \sin t=h(s)=g(s)-\frac{1-s^2}{2s}g'(s).
$$
At either pole $s_0=\pm1$ there are precisely two choices of $t_0$, with $\cos t_0\ne0$. The local branch satisfies $t'(s_0)=2g'(s_0)/\cos t_0\ne0$. In Cartesian coordinates $x,y$ centered at the pole one has $ds=-(x\,dx+y\,dy)/s$. The second term of $\eta$ restricted to this branch vanishes to third order in its coefficients. Thus the linear part of the restriction is
$$
 -\frac{2g'(s_0)}{s_0\cos t_0}(x\,dx+y\,dy).
$$
The corresponding characteristic vector field, obtained by contraction with a local area form, has nonzero imaginary eigenvalues. All four tangencies are elliptic, which proves (G2).

Shrink $c$ so that $|h|<1$ on $[1/2,1]$. The graph $t=\arcsin h(s)$ over this spherical cap is a smooth embedded disk in $S$. Each latitude $s=a_j$ on it is a regular characteristic circle, since $B=0$ and $t'(a_j)\ne0$. It bounds the subdisk from that latitude to the north pole. Locally $ds/d\phi=-B/t'(s)$ along the characteristic foliation. At $a_j$ the derivative of the right hand side is $-(1-a_j^2)\cos t(a_j)$, so the derivative of the return map in increasing azimuth is $\exp(-2\pi(1-a_j^2)\cos t(a_j))\ne1$. The circles are isolated.

For a numerical choice take $N=1$, $g=(s-1/2)^2/100$. Then $h=(s-1/2)(2s^2-s/2-1)/(100s)$. The circle $s=1/2,t=0$ has return derivative $\exp(-3\pi/2)$ in increasing azimuth. In this example $\|[(1-s^2)g]''\|_\infty\le 20/100$ and $|h|<1$ throughout the cap.

**Status.** Independent readers 11 and 14 checked the one-circle calculation, including smoothness and tangencies at the poles. Both also checked the arbitrary-$N$ extension, which uses the simple roots of $g'$ in place of one. See [the independent source audit](14-martinet-audit.md). For bracket generation at singular points see [Proposition 1.6, p. 288](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=8). The disk proposition is independent of this extension. The existence of a prior published counterexample to the 1995 conjecture remains a separate literature question.
