# [1983-5](../../../catalog/1983/1983-5.json) · Twenty-four maxima on a ternary quintic

29 December 2026. Candidate strengthening in degree five of [13-next](13-next.md). We construct **24 maxima among 64 distinct real Morse points**. The angular transfer now resolves the quintic at the scale of the width of the positive part of the quartic. This produces a weighted planar problem with nine useful extrema, including a positive minimum. Below, all decimal constants are exact rationals. The numerical signs required in the argument have a short [exact check](../experiments/13-twentyfour.py).

## Weighted plane lemma

There is a quintic $P(X,L)$ such that
$$
 W=(1-L^2)^5/P(X,L)^4
$$
has 24 distinct real Morse stationary points of nonzero value away from the poles, including at least nine positive maxima. Also its binary top $P_5(t,1)$ has degree five with four simple real stationary points of nonzero value all of one sign.

Use plane coordinates $x,y$ and set
$$
 a=10.88,\quad b=.0091,\quad c=19.636,\quad p=42.368,\quad q=.0698,\quad u=-.2503,
$$
$$
 V=y+ux,\quad h=(1-pV)(1+qV),\qquad X=x,\qquad
 L=\frac{2pq V+p-q}{p+q}.
$$
Then $1-L^2=4pq h/(p+q)^2$. Where $h\ne0$ and $P\ne0$, stationarity and nonsingularity of $W$ are equivalent to those of $P/|h|^{5/4}$. Positive peaks occur when $h>0$ and this last function has a negative maximum or positive minimum.

### Ten finite points

Start with
$$
 P_0=y^3/3+y^4 A(t)+y^5 B(t),\quad t=x/y,\quad A=a+bt,\quad B=c+3t-t^3.
$$
Put $z=1/y$, $D=1+ut$, $C=z^2/3+Az+B$, $H=(z-pD)(z+qD)$, so $h=H/z^2$ and $P_0=C/z^5$. Work away from $zDHC=0$. In coordinates $w=z/D,t$ the two derivatives of $P_0/|h|^{5/4}$, omitting the common positive factor $|h|^{-5/4}$, are
$$
 -Dz^{-6}R/H,\qquad z^{-5}N/D,
$$
where
$$
 R=H(z^2+4Az+5B)-\tfrac54((q-p)zD-2pqD^2)C,\qquad
 N=-uz^2+(bD-4uA)z+DB'-5uB.
$$
Write $I=bD-4uA$, $G=DB'-5uB$. On the branch
$$
 z=(I+s\sqrt{I^2+4uG})/(2u),\qquad s=\pm1,
$$
we isolate ten roots of $R$. Use intervals of radius $2\cdot10^{-10}$ about the integers below divided by $10^{10}$:
$$
\begin{array}{c|r}
s&\text{centers before division}\\\hline
-1&-51900985821,-36535121503,-7332780410,5337852987,28512425148,35362320399\\
+1&-27863929995,50235769251,142098280863,157991466934.
\end{array}
$$
The exact check verifies strict opposite signs at each pair of endpoints, positive discriminant and $zDHC\ne0$ on each closed interval.

To see simplicity, the product of $R$ over the two roots of $N$ is polynomial in $t$, by symmetry and the constant nonzero quadratic coefficient. Its degree is at most twelve since at complex infinity $z=O(|t|^{3/2})$, $R=O(|t|^6)$. Two orders are used at $D=0$, where $N=-u(z^2+4Az+5B)$ and $R=z^2(z^2+4Az+5B)$. Equivalently, modulo $N$ the coefficients of the remainder of $R$ vanish there so the product is divisible by $D^2$. The product is not identically zero: at infinity $z^2\sim2t^3$ and $R\sim-6t^6$. Thus the ten other roots, on disjoint intervals avoiding $D=0$, are simple.

At these points the determinant of the weighted Hessian has sign of
$$
 zD N_z\,\frac{d}{dt}R(z(t),t)/H,
$$
by taking the Jacobian of the displayed first derivatives and using $z'=-N_t/N_z$ on the quadratic branch. For $H>0$ and positive determinant, a peak of $W$ results precisely when
$$
 C(D N_t+uz N_z)<0.
$$
Indeed this compares the value of the weighted function to its second derivative at fixed $w$. The derivative along the branch in the determinant has sign of $R$ at the right endpoint. By exact interval arithmetic the three useful points are numbers 3, 8 and 10 in the displayed order.

### Increasing the angular degree

For large $\eta>0$, then small $\rho>0$, and finally small $\ell>0$, replace $A,B$ by
$$
 A_\ell=A+\eta\sqrt\ell\,t^2,\qquad
 B_\ell=B\big((1+\ell t)^2+\rho\ell^2t^2\big).
$$
Retain the ten preceding points. At $t=T/\ell$, $y=\ell^{3/2}r$, division by $\ell^{9/2}$ gives the smooth limiting weighted function
$$
 r^3/3+\eta T^2 r^4+r^5 T^3 P_*(T),\qquad P_*=-((1+T)^2+\rho T^2),
$$
since $h\to1$. This is the one-pair step in the [paper](../paper.tex) for $n=5$, $j=1$. Here are the full count and signs. With $Z=1/r$, $D_*=3P_*+TP_*'$, $K=4\eta^2$, the angular equation gives $Z=-TD_*/(2\eta)$ and the radial equation reduces to
$$
 D_*^2-KT(2D_*-5P_*)=0 .
$$
At $\rho=0$ there are three simple roots near $-1,-1/5,0$ for large $K$, by dividing by $K$ and using $2D_*-5P_*=-(T+1)(5T+1)$. There is a fourth simple root with $T/K\to-1/5$, by the leading terms $25T^4+5KT^3$. For small positive $\rho$ none has $TD_*=0$ since $P_*$ is strictly negative. All give simple critical points. The matrix $-Z^6$ times the Hessian in $Z,T$ has first diagonal entry $2Z+4\eta T^2$ and determinant with sign of minus $D_*$ times the derivative of the left side of the scalar equation. This follows by substituting the angular equation in the radial one. At the root near $-1$, the derivative is positive and $D_*<0$ by $D_*(2-D_* /(KT))=5P_*$. The first diagonal entry is positive. At the small root $KT\to-9$ for $\rho=0$, the derivative is positive and $D_*$ tends to $-3$, and the first diagonal entry is positive by $T(2KT-2D_*)>0$. Thus the two indicated roots give maxima.

A value adjustment is essential here. For the four-point model just obtained choose a fixed positive $M$ larger than all four stationary values. Subtract from our polynomial
$$
 M\ell^{9/2}\, [h^{5/4}]_{\le5},
$$
using the ordinary degree-five Taylor polynomial at zero. On the four-point scale this subtracts $M$ in the limit, turning both selected maxima into negative maxima. It has no effect on the ten preceding points in the limit. In the weighted function near the origin the subtracted expression is constant up to terms of ordinary degree at least six.

There are two further Morse points away from the strip. Use $x$ fixed, $y=\ell Y$. After division by $\ell^2$ the limiting weighted function is
$$
 \frac{-x^3((Y+x)^2+\rho x^2)}{|(1-pux)(1+qux)|^{5/4}}.
$$
Indeed the additional quartic monomial is $\eta\sqrt\ell\,x^2y^2$. Put $h_0=(1-pux)(1+qux)$. At $x\ne0$ elimination of $Y$ gives $Y=-x$ with nonzero second derivative, and the remaining equation is $4h_0-xh_0'=0$. This quadratic is positive at each of the two zeros of $h_0$ and negative at both infinities. Its two roots are simple and satisfy $h_0<0$. Both values are nonzero.

Finally the ordinary polynomial before the Taylor adjustment has lowest terms in weights $(3,5)$ equal to
$$
 H_0=y^3/3-\ell^2(1+\rho)x^5
$$
of weight fifteen. Glue the eight-point polynomial of [12-eight](12-eight.md), section “Gluing”, matching this initial part. Explicitly rescale its $P_*$ in $x$ by a positive constant so its weight-fifteen part is $H_0$ and call the result $P_{**}$. Add
$$
 \epsilon^{15}P_{**}(x/\epsilon^3,y/\epsilon^5)-H_0
$$
for sufficiently small $\epsilon>0$ after fixing all other parameters. On the inner scale the weighted function, after removal of the constant $-M\ell^{9/2}$ and division by $\epsilon^{15}$, tends smoothly to $P_{**}$. In particular the Taylor remainder vanishes here after division, having weight at least eighteen. The eight points persist, with all values negative for the unshifted weighted function, including four maxima. The expression added in this step tends to zero on the previous neighborhoods.

All these limits use compact neighborhoods of the selected regular points. The ten first points have $y\ne0$ fixed in the limit, the four-point scale has $x\asymp\sqrt\ell$ in magnitude, the two-point scale has nonzero limiting $x$ and $y\to0$, and the last scale collapses to zero after $\ell$ is fixed. We have $10+4+2+8=24$ distinct real Morse points with the required nine positive peaks of $W$.

### The binary condition

The last gluing adds terms of ordinary degree at most four. In homogeneous coordinates $x,y$ the binary top before the Taylor adjustment is
$$
 (cy^3+3xy^2-x^3)((y+\ell x)^2+\rho\ell^2 x^2).
$$
For its restriction to $V=1$ at $\ell=0$ use $t=x/y$. Away from $y=0$ the function is $B(t)/(1+ut)^5$. Its derivative numerator is $(1+ut)B'-5uB$, a cubic with a root in each of $(-5,-4),(-4,-3),(2,3)$ by the exact check. They are simple and all values of the function there are positive. The fourth stationary point is a double zero of the function at $y=0,x=1/u$ with positive second derivative. For small $\ell>0$ this minimum lifts to a positive value of order $\ell^2$: set $y=\ell Y$ and divide by $\ell^2$ to get a positive constant times $(Y+1/u)^2+\rho/u^2$. The $O(\ell^{9/2})$ adjustment does not change these conclusions. The coefficient in direction $V=0$ is nonzero since $B(-1/u)\ne0$. Passing to $L$ in the binary top merely rescales $V$ positively, proving the lemma.

## Ternary construction

Use homogeneous coordinates $Z,X,Y$ with $Q=YZ-X^2$ and the affine two-sheet hyperboloid $Q=1$. Set
$$
 B_8(t)=\prod_{i=1}^8(t+N+i),\qquad J(t)=P_5(t,1)
$$
for sufficiently large $N$. The ratio $B_8^5/J^4$ has twelve real Morse stationary points of nonzero value with five positive peaks:

* At fixed $t$, after dividing by $N^{40}$, the four stationary points of $1/J^4$ persist. Two are positive peaks because all stationary values of $J$ are positive and the derivative changes sign at four simple roots.
* At $t=-N+v$ multiply by $N^{20}$. The limit is a positive multiple of $\prod_{i=1}^8(v+i)^5$. The seven intervening derivative zeros of the product before the fifth power are simple, by Rolle, and three give positive peaks.
* At $t=Nv$ divide by $N^{20}$. The limit is a positive multiple of $(v+1)^{40}/v^{20}$, with one simple positive minimum at $v=1$.

Choose a quartic height $G$ on $Q=1$ by the even split step of [13-sextic](13-sextic.md) with top $T$ satisfying
$$
 T(t^2,t,1)=B_8(t).
$$
In particular $T(1,0,0)=1$. This gives 26 real Morse points with ten maxima. The cubic precursor has five maxima, and its six real angular roots can be put in one negative interval of $B_8$ giving five more. As usual, adjust the degree-one terms slightly so needed normal derivatives are nonzero. For small $\lambda>0$ the quartic
$$
 F=-(Q-1)^2+\lambda^2 G
$$
retains the 26 points with one extra negative normal direction by normal elimination. There is also the persisting indefinite Morse point near zero. Its top is $U=-Q^2+\lambda^2 T$.

Write $P^{\rm hom}(X,Y,Z)=Z^5 P(X/Z,Y/Z)$ and add to $F$ a sufficiently small positive multiple $\gamma$ of
$$
 J_\lambda=P^{\rm hom}(X,Y,\lambda Z).
$$
At the spatial scale $\gamma^{-1}$ the limiting polynomial after multiplication by $\gamma^4$ is $U+J_\lambda$. As in [13-next](13-next.md), local radial elimination at $r=-4U/(5J_\lambda)$ gives a positive multiple of $U^5/J_\lambda^4$, with negative radial curvature at its positive peaks. We show this angular function has at least 37 distinct real Morse points of nonzero value, including fourteen positive peaks.

1. On $Y=1$ near $Z=X^2$ divide by $\lambda^{10}$ and use $Z=X^2+\lambda v$. The smooth limit is
$$
 (B_8(X)-v^2)^5/J(X)^4 .
$$
The twelve points above at $v=0$ give Morse points with an added negative direction, including five positive peaks.
2. On $X=1$, near $Y=0$, the limiting expression is $-(YZ-1)^{10}/P_5(1,Y)^4$. The $Z$ derivative vanishes along $Y=0$, and the $Y$ derivative there is affine in $Z$ with nonzero slope. This gives a single negative saddle by the nonzero mixed derivative.
3. On $Z=1$, put $(X,Y)=\lambda(x,L)$. Then $U/\lambda^2\to1-L^2$ and $J_\lambda/\lambda^5=P(x,L)$ exactly. Multiplication by $\lambda^{10}$ gives $W(x,L)$ in the limit. The 24 Morse points and nine positive peaks of the lemma persist.

These charts have different limiting last nonzero coordinates in the order $Z,X,Y$. Taking $\lambda$ sufficiently small first, then $\gamma$ sufficiently small, yields $27+12+1+24=64$ distinct real Morse points and at least $10+5+9=24$ maxima. The disjoint neighborhoods and critical types persist under a final small generic perturbation with smooth projective leading form, giving full reality by Bézout.
