# [1983-5](../../../catalog/1983/1983-5.json) · The remaining cubic gate by remote stationary points

Candidate supplement to [12-flat](../attempts/12-flat.md). Use the generic saturation consequences of that note. Suppose $g(t)=A t^3$, $A>0$, with gate Taylor terms through order two at zero all vanishing in the limit. This case is impossible for all sufficiently large fixed $m$. All gate coefficients are allowed arbitrary finite limits for each such $m$, without uniformity in $m$.

Reverse $w$ if necessary so $q_*=q$. Use the original Cartesian coordinates $X$, $q=X^t B X$, $B=\operatorname{diag}(1,m)$, $e=(E,F)=(\sqrt{.98},\sqrt{.02})$, $t=e\cdot X$. The limiting gate is
$$
 H=-Vq+(V+p\cdot X)w,\qquad p=(P,R),\qquad p\cdot e-V>0.
$$
Indeed the zero Taylor terms force the displayed constant-in-$w$ term and $A=q(e)(p\cdot e-V)$. Define
$$
 M=I+p p^t,\quad k=1+V^2,\quad a=e+Vp,\quad
 \kappa^2=k-a^t M^{-1}a=\frac{(p\cdot e-V)^2}{1+|p|^2}>0.
$$
Then the limiting $G_0$ is
$$
 -kq^2+2w(k+a\cdot X)q-(k+2a\cdot X+X^tMX)w^2.
$$
Its real envelope has a unique zero, at zero, and is strictly negative elsewhere by strict Cauchy. The positive-gate stationary point of each approximating $G_0$ is its global maximum. Indeed maximize its envelope. A maximizing point where the gate is nonpositive would be beaten by maximizing $R_1$ on the nonpositive-gate set and moving slightly to its positive side, as in the superlevel condition. Therefore any isolated stationary point off zero of the limiting polynomial lift must be real with gate nonpositive, by persistence over the complex numbers and comparison with the value near zero.

## Two scalar functions

Use an $M$-orthonormal real basis $u_i$ diagonalizing $B$ with eigenvalues $0<\beta_1\le1\le\beta_2$, by the Rayleigh quotient on the first axis and perpendicular to $p$. Put $b_i=a\cdot u_i$. The radial conic calculation of [12-rational](../attempts/12-rational.md) gives, away from $q=0$ and $3k+2a\cdot X=0$,
$$
 w=-2q,\quad X=-\tfrac32\lambda(B+\lambda M)^{-1}a,\quad
 3k+5a\cdot X+2X^t MX=0,\quad
 \lambda=2q/(3k+2a\cdot X).
$$
Indeed the vector equation is $(3k+2a\cdot X)BX+q(3a+2MX)=0$. At a nonzero real solution the conic implies $-3/2<a\cdot X/k<-1$ by strict Cauchy, so $\lambda>0$. The scalar equation after substitution is
$$
 J(\lambda)=2\kappa^2+\sum_i b_i^2\frac{\beta_i(2\beta_i-\lambda)}{(\beta_i+\lambda)^2}=0.
$$
At every positive root the point is isolated and hence the gate condition is
$$
 f(\lambda)=V-PE\frac{\lambda}{1+\lambda}-RF\frac{\lambda}{m+\lambda}\ge0 .
$$
Indeed $H=-3q(V+2p\cdot X/3)$ and the bracket equals $f/(1+p^t\lambda(B+\lambda I)^{-1}p)$ by rank-one inversion.

In contrast, put $J_1$ for the scalar equation with $p=0,V=0$ corresponding to $G_1$. At its two bounded positive roots $l_m\to 5/2$ and $h_m\to20$, the gate condition is $f\le0$. In fact $J_1$ tends to $.04+.98(2-\lambda)/(1+\lambda)^2$, negative between the two simple roots. These give persistent real stationary points of $G_1$ by the nonsingular reduction. The $h_m$ point is a Morse maximum by the first exterior maximum calculation of 12-flat (the limiting first coordinate is $-10E/7$). Thus $f(h_m)<0$ strictly. In case of equality the limiting $G_0$ would also have a Morse maximum there. For nearby data the $G_1$ maximum there has positive gate, and maximizing $G_0$ locally gives a positive-gate point by the same boundary argument as above, contradicting the global maximum near zero in value.

Finally at any positive zero of $f$ the two substituted $X$'s agree and $J=J_1$ there. Indeed
$$
 W=k-\lambda a^t(B+\lambda M)^{-1}a
 =W_1+\frac{f^2}{1+p^t\lambda(B+\lambda I)^{-1}p},\qquad
 J=2W+3\lambda W'.
$$

## Exceptional directions

If $a=0$, use the small-center exclusion of 12-rational. The scalar exception cannot arise since $p=-e/V$ so $M$ has a nonzero mixed entry. Otherwise every root of the rational equation away from its poles gives an isolated critical point unless $q=0$ and $3k+2a\cdot X=0$ simultaneously. Indeed the conic dotted identity recovers $2q=\lambda(3k+2a\cdot X)$. Such simultaneous zeros require $q$ proportional to
$$
 d'=X^t M X-(a\cdot X)^2/k=v^2+((p-Ve)\cdot X)^2/k ,
$$
where $v$ is the coordinate perpendicular to $e$. This follows by conjugation from a common projective zero of two definite quadratics.

If proportional, $d'=q(e)q/m$ by determinants and evaluation at $e$, and
$$
 p=Ve+\sqrt{k/m}\,Be
$$
by $p\cdot e>V$. Thus $f$ is strictly negative everywhere positive if $V\le0$ (use $1-E^2\lambda/(1+\lambda)-F^2\lambda/(m+\lambda)>0$), and strictly decreasing if $V>0$. In particular $f<0$ after $h_m$. Here $\beta_2=m/q(e)\to50$, $\beta_1=\beta_2\kappa^2/k$, $b_2=0$. Uniformly $\kappa^2/k\to.02$, since $R=F(V+\sqrt{km})$ and $p\cdot e-V=\sqrt{k/m}\,q(e)$. Hence $\beta_1\to1$ and $J/k$ tends to the same limit as $J_1$ on bounded positive intervals. Its two positive roots tend to $5/2$ and $20$ and are handled below.

Now assume nonproportionality. For distinct eigenvalues a zero $b_i$ gives a nonreal solution at $\lambda=-\beta_i$. Solve the other coordinate by the linear equation and the free one by the conic. The result cannot be real by positivity of the real parameter, and is isolated since the free line meets the conic in at most two points. Otherwise $J$ has four positive roots counted with multiplicity, since its numerator is quartic with genuine double poles. If the eigenvalues coincide there is just one double pole and two positive roots. In this case both eigenvalues are 1.

## Location and contradiction

Write $L,U$ for the smallest and largest positive roots of $J$. In the one-pole cases $L\le5\le U$ by minimizing the scalar summand (in the proportional case use the two limits directly). For four positive roots the derivative has at least three positive zeros counted with multiplicity, all between $5\beta_1$ and $5\beta_2$. Its zeros there solve
$$
 \frac{\lambda-5\beta_1}{5\beta_2-\lambda}
 \left(\frac{\lambda+\beta_2}{\lambda+\beta_1}\right)^3
 =\frac{b_2^2\beta_2}{b_1^2\beta_1}.
$$
By Rolle the two stationary arguments of this ratio lie in $[L,U]$. Logarithmic differentiation gives their equation
$$
 8\lambda^2-10(\beta_1+\beta_2)\lambda+80\beta_1\beta_2=0.
$$
Consequently $h=\beta_1/\beta_2<.045$ by the discriminant, $U\ge5(\beta_1+\beta_2)/8$, and $L\le16\beta_1\le16$ by their product.

Now $L<h_m$, so $U<h_m$ too, since the nonnegative set of $f$ is an interval by clearing denominators (negative leading coefficient). Between $U$ and $h_m$, including $U$, there must be a zero of $f$. There $J=J_1\ge0$, forcing $U\le l_m$ since $J_1<0$ on $(l_m,h_m)$. This settles the one-pole cases.

Suppose the four-root case persists along $m\to\infty$. We have $\beta_2(1+h)\le4+o(1)$. Testing the Rayleigh quotient perpendicular to $p$ gives $P=O(|R|/\sqrt m)$, and the vertical direction gives $|R|\gtrsim\sqrt m$. The zero of $f$ in the bounded interval gives $V=O(|R|/\sqrt m)$. Hence $\kappa^2=.02+o(1)$.

Write $x_i$ for the first Cartesian coordinate of $u_i$. Then
$$
 \sum x_i^2/\beta_i=1,\quad
 \sum x_i^2=1-P^2/(1+|p|^2)=1+o(1),\quad
 \sum b_i x_i=E+P(V-p\cdot e)/(1+|p|^2)=E+o(1)
$$
by inversion of $B,M$. At $\lambda=3.5\beta_2>U$ both summands of $J$ are negative. By Cauchy their absolute sum is at least
$$
 \frac{.98+o(1)}{\sum_i(x_i^2/\beta_i)(\lambda+\beta_i)^2/(\lambda-2\beta_i)} .
$$
The denominator equals
$$
 \frac{c(h)(\beta_2-1)+13.5(1-\beta_1)}{1-h}+o(1),\qquad
 c(h)=\frac{(3.5+h)^2}{3.5-2h}\le3.5+4.4h .
$$
This is at most $24+o(1)$. Indeed for $\beta_2\le3$ use $13.5+2c(h)/(1-h)$, otherwise bound $\beta_2-1\le3+o(1)$ and $1-\beta_1\le1-3h$. Since $.98/24>.04$ this gives $J<0$, contradicting $\lambda>U$.
