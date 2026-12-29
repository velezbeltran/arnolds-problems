**Withdrawn.** The two logarithmic derivative tests may only locate an already forced peak. The proposed counts below are unsupported. See the obstruction at the end.

# [1983-5](../../../catalog/1983/1983-5.json) · Two lifts of a planar direction

29 December 2026. Candidate strengthening of [13-next](../proofs/13-next.md). With $d=2m+1\ge5$, $e=2m$ and $m=2k+\delta$, $\delta\in\{0,1\}$, the all-real Morse lower bound increases by $m(m-1)$ to
$$
 2m^3+m\binom m2+2\binom m3+2m^2-m+k-\delta .
$$
This gives **25, 80, 190** for degrees five, seven and nine. The key is to put the conjugate pairs of the final even form in positive intervals near a simple real root. This preserves all the useful positive peaks of the projective charts, while on the opposite side of that root the affine angular quotient acquires extra peaks.

## The choices on the line and on the conic

Keep $a,b,D$ of [13-mixed](../proofs/13-mixed.md). Replace $E$ throughout [13-next](../proofs/13-next.md) by a constant slightly **below** one. First choose a small $c>0$ and $E=\sqrt{1-c^2/4}$. Use the homogeneous form
$$
 B(U,V)=(U^2-c^2V^2)\prod_{i=1}^{m-1}
 \big((U-(c+b_i)V)^2+\omega_i^2 V^2\big),
 \qquad b_i=R^{2i-2m},
$$
where $R$ is sufficiently large after fixing $c$, and $\omega_i>0$ sufficiently small thereafter. We use $U=z-Ey$, $V=x$. The top $T$ is first $B(U,V)$, then a sufficiently small perturbation specified below.

The line parameter $s=U/V$ has one negative interval $(-c,c)$ for $B(s,1)$. On the cone $z^2=x^2+y^2$, put $y=1$ and $p=x/(1+z)$, so
$$
 s=\frac{(1-E)+(1+E)p^2}{2p}.
$$
The two simple lifts of $c$ have $0<p_-<p_+<1$. On $(p_-,p_+)$ we have $0<s<c$, so the conic form is negative. Each $c+b_i$ has two simple lifts just outside this interval. Each is at distance comparable to $b_i$ from its respective endpoint, with constants depending only on $c$. The two lifts of $-c$ are negative. All lifts of the roots and centers tend toward $z/y=1$, $x/y=0$ as $c\to0$ with $R$ sufficiently large. The only real roots of the conic form are the four lifts of $\pm c$. Its degree is $2e$ as a binary form in homogeneous $p$ coordinates.

## Arranging the preceding forms

In the plane take a split polynomial of degree $e-1$ as in [15-split](../proofs/15-split.md) with no minima and all stationary points real Morse. Its top $A$ has $e-1$ roots $s=c-r_j$ with $r_j=R^{j-2m-1/2}$ for $1\le j\le 2m-1$. These positions are allowed because the construction stepping from $e-2$ to $e-1$ uses negative roots with widely separated absolute values, followed by affine rescaling and translation of that coordinate. More explicitly, use the word there giving consecutive roots of type $B$ first and then alternating letters. Give the $B$ letters the stated radii and put intervening $A$ letters at geometric means, including a still smaller initial radius by the same ratio. The logarithmic derivative argument there only uses the divergence of successive ratios. Thus exactly $2i$ roots are at distances $o(b_i)$ from $c$, with the remaining ones at distances $\gg b_i$ in the sense that the ratios tend to infinity.

On the two-sheet hyperboloid $H=0$ take the split height of degree $e-1$ of [13-sextic](../proofs/13-sextic.md). We can arrange its conic top $A$ with $2e-2$ roots inside $(p_-,p_+)$. In the positive coordinate
$$
 u=(p-p_-)/(p_+-p)
$$
take two roots near each $R^{2j-2m}$ for $1\le j\le 2m-1$, at distances in $u$ from zero between $\tfrac12R^{2j-2m}$ and $2R^{2j-2m}$. In this display and hereafter **replace these radii by $R^{2j-2m}$ with an additional factor required for separation as follows**. We need exactly $2i$ roots at distances $o(b_i)$ from each endpoint, and the others farther than $b_i$ by ratios tending to infinity. The radii that implement this are
$$
 u_j=R^{2j-2m-1}\quad(j<m),\qquad u_m=1,\qquad
 u_{2m-j}=1/u_j\quad(j<m).
$$
Thus the two roots in group $j$ are in $(u_j/2,2u_j)$. At either endpoint the coordinate distance and $u$ or $1/u$ differ to first order only by a positive constant.

For $e\ge6$ use the odd word $D_h$ of [13-sextic](../proofs/13-sextic.md) with final $h=e-2$. Its $B$ letters specify the desired roots. In $D_1$ put two letters near $u_1$ and two near $u_2$, enclosing them by its two $A$ letters, all within $[0,2u_2]$. At each subsequent step put the group $ABB$ in $[u_{h+1},u_{h+1}+u_h]$ with spacings comparable to $u_h$ and the last $A$ at $2u_{h+1}$. To see the required double peak in the new positive gap, evaluate its ratio at $3u_h$, $u_{h+1}/2$ and $u_{h+1}-u_h$. Divide coordinates by $u_{h+1}$ and cancel all constant factors. The first and last values relative to the middle diverge as the ratio $u_h/u_{h+1}$ tends to zero, by the two negative exponents in that proof. All later groups are at larger scales and affect these comparisons by ratios tending to one. The remaining intervals use only Rolle's theorem and the signs. The preceding even height allows arbitrary split top by the even split step there.

For $e=4$ we need three pairs. In the cubic seed there interpolate first at $t,2t,1$ for small $t>0$. The resulting quadratic $a_0+b_0 w+c_0 w^2$ has $c_0\to-1$, $b_0=(3/2)t+o(t)$, $a_0=1-t^2+o(t^2)$ by subtraction of the first two interpolation equations and $a_0+b_0+c_0=0$. Its value at $-1$ is $-2b_0<0$. Moving the third abscissa slightly below one gives positive value at one and preserves the strict comparisons. Thus the three-pole-angle pairs of $\cos(3\theta)-a_0$ approach three distinct centers as $t\to0$. The original squaring and sign argument gives the same five maxima and nine saddles. Send the three centers projectively to the desired three radii first and then take $t$ sufficiently small.

## Extra affine peaks

For both angular steps the reduced function up to a positive factor is
$$
 K=-A^e/B^{e-1},
$$
using the corresponding binary forms, so all gaps between successive $A$ roots inside the indicated negative interval have positive peaks. At an endpoint adjoining one stack of conjugate pairs use distance $r$ into the interval. On the two scales $r=b_i R^{-1/4}$ and $b_i R^{1/4}$ the logarithmic derivative $rK'/K$ respectively tends to
$$
 2ie-(2i-1)(e-1)>0,\qquad
 2ie-(2i+1)(e-1)<0 .
$$
Indeed there are $2i$ closer numerator roots on both scales. The simple denominator root contributes one and each pair much closer to this endpoint than $r$ contributes two. All other factors contribute $o(1)$, first setting widths to zero, then taking sufficiently small positive widths for the chosen $R$. These scale separations hold by the explicit exponents above. Both tests lie in the same gap, between numerator roots numbered $2i$ and $2i+1$ counted from this endpoint. At its two ends the logarithmic derivative has signs $+,-$, so **the scale tests themselves must be supplemented to give an extra peak**.

In fact the construction violates the necessary extra peaks. For positive $r$ in a root gap, a factor $(r-a)$ of $A$ with $a>0$ contributes $er/(r-a)$ to the logarithmic derivative, strictly decreasing there. A factor $(r+b)$ of $B$ with $b>0$ also contributes a strictly decreasing quantity $-(e-1)r/(r+b)$. The analogous pair $(r+b)^2+c^2$ yields a strictly decreasing contribution by differentiation. On the whole designated gap one can projectively send its two endpoints to zero and infinity, with all other limiting denominator roots strictly negative and positive-width pairs still in the left half-plane. Hence the prescribed gaps each yield just one maximum.
