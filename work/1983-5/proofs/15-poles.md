# [1983-5](../../../catalog/1983/1983-5.json) · Obstructions from a nonreal pole

These are partial tests for the [rational profile](00-profile.md) and related extensions. They do not exclude 41 maxima in general.

## A quartic plus a rational tail

Let $D=x^2+1$, $K=J+(a+bx)/D$ with $J$ a real polynomial of degree at most four. Assume the numerator $P=D^2 K'$ has seven real roots $r_j$ counted with multiplicity and degree seven. Then
$$
 P(i)=2b-2ia,\qquad P'(i)=-iP(i).
$$
Here $P(i)\ne0$ by reality. Consequently
$$
 \sum_j\frac{1}{1+r_j^2}=1,\qquad \sum_j\frac{r_j}{1+r_j^2}=0 .
$$
In particular no root is zero, and there are at least two on each side of zero. Indeed if one side consists of a single root, put $s_j=1/(1+r_j^2)$. In the second equality the absolute contribution of the single root is $f(s_j)=f(1-s_j)$ for $f(u)=\sqrt{u(1-u)}$. Since $f$ is strictly concave with $f(0)=0$, the opposite contributions sum in magnitude to strictly more, impossible.

Write $\phi_j=\arg(i-r_j)$ reduced modulo $\pi$ to $(-\pi/2,\pi/2)$. Then $\sum\sin^2\phi_j=1$ and $\sum\sin\phi_j\cos\phi_j=0$. Thus
$$
 \left|\sum_j\phi_j\right|<\pi/2 .
$$
Indeed $(t-\sin t\cos t)/\sin^2t$ is strictly increasing from zero to $\pi/2$ on $(0,\pi/2)$ by $\tan t>t$. Hence $b\ne0$, since otherwise $P(i)$ would be purely imaginary. More generally, for the same formula for $P$ homogenized to degree seven with missing degree counted as roots at infinity, the only possible real-rooted case with $b=0$ has one root at zero and six at infinity. This follows by the same angle inequality, with infinite roots contributing zero and equality requiring all finite angles to be endpoints. In that case $J$ is constant.

For every complex $z$, the arithmetic-geometric mean inequality gives
$$
 |P(z)|\le |P(i)|\left(\frac{6+|z|^2}{7}\right)^{7/2},
$$
since the sum of $|z-r_j|^2/(1+r_j^2)$ equals $6+|z|^2$.

For $K=J_4+h^3/D$ with $h$ quadratic, divide the numerator to use these same tests. In particular $P(i)=-2i h(i)^3$ and the leading coefficient of $P$ has absolute value at most $2|h(i)|^3/7^{7/2}$. If the leading coefficient is negative and $0<\theta=\arg h(i)<\pi/4$, then $\sum\phi_j=3\theta-\pi/2$ by the open angle bound. Since positive roots are exactly those requiring a subtraction of $\pi$ in the angle reduction, their number is odd, hence three or five.

## The centered radical

Let $k>1$ and $J$ be a quartic. Then the function
$$
 J(x)+(x^2+k^2)^{3/2}\sqrt{x^2+1}
$$
cannot have four strict maxima on the line. In particular this excludes the positive branch of [00-profile](00-profile.md) when $A=x^2+k^2$. We can assume negative total leading coefficient and seven simple critical points if there are four strict maxima. Indeed the derivative $H$ has at most eight roots by squaring and clearing the positive denominator, counting multiplicities, and generic small perturbations of $J$ retain the four strict boundary gaps. Positive leading coefficient would require at least nine critical points by the end signs. Reverse $x$ if needed and perturb again to obtain
$$
 H(x)=-a x^3+b x^2+c x+d+x R(x^2),\qquad a,b>0,\quad H'(0)\ne0.
$$
Here for $g(u)=(u+k^2)^{3/2}\sqrt{u+1}$ we take $R$ to be $2g'$ minus its affine asymptote. In particular $R'<0$, since $g''$ tends to two and
$$
 g'''(u)=\frac{3(k^2-1)^3}{8(u+k^2)^{3/2}(u+1)^{5/2}}>0.
$$

We have $H'''(0)<0$ and $H'''(\pm\infty)=-6a<0$. The fourth derivative of $H$ changes sign at most twice on the positive half-line. Indeed the [fifth derivative formula](14-cyclic.md) has the sign there of
$$
 (1-k^2)^3(-3k^4+4k^4x^2+14k^2x^4+4x^6-3x^8).
$$
It starts positive and ends positive, so $H'''$ has at most two positive zeros. The third derivative is even. Thus $H'$ has at most four roots on either half-line. But seven simple zeros of $H$ force six sign changes of $H'$. As $H'(-x)<H'(0)$ for $x>0$, necessarily $H'(0)>0$. On either half-line the derivative therefore changes sign an odd number of times, hence exactly three times. Consider the signs from the origin outward, $+,-,+,-$ in both cases. Denote the second change at positive radius by $r$ for $H'(x)$ and $s$ for $H'(-x)$.

To compare these radii put $U(x)=H''(x)-2b$. This odd function starts at zero with negative derivative, has at most two positive stationary points, and tends to minus infinity. Since the derivative in $x$ of $H'(-x)$ is $U(x)-2b$, its two turning points lie in the unique positive interval of $U$. The positive-side function $H'(x)$ has derivative $U(x)+2b$, so its local minimum before the second change lies before this interval. In detail the derivative begins positive and needs the successive signs $-,+,-$ to realize the three changes. Thus both the initial local maximum and subsequent local minimum occur before $U$ first becomes positive, and its last local maximum occurs after the interval. It follows from $H'(s)=H'(-s)+4bs>0$ that $r<s$.

At these two inner turning points of $H$ one needs $H(r)<0$ and $H(-s)>0$, by interlacing with the seven zeros. But at any root of $H'$ we have
$$
 H(x)=d-bx^2+2x^3(a-R'(x^2)).
$$
This forces $d<br^2<bs^2<d$, a contradiction.

## A forbidden limit for the axis

Consider
$$
 F=(x^2+y^2)(m x^2+4y^2+2r x-2y+d)-2g x+2h y .
$$
No sequence with $m>0$ approaching $(m,r,d,g,h)=(0,0,1/4,0,0)$ has nine real Morse critical points. This excludes five strict maxima of $-F$ in this limit by the component bound and generic perturbation inside the family.

Suppose otherwise. For the limit $F_0=(x^2+y^2)(2y-1/2)^2$ the only finite real critical points away from $y=1/4$ are the origin and $(0,1/8)$, both Morse. Hence seven real points must limit to the line or to infinity after taking a subsequence. At infinity the only possible projective direction is the $x$ axis by the top gradient. In fact $y$ tends to $1/4$ there. In coordinates $\xi=1/x$ the equation $\xi^2 F_y=0$ reads
$$
 (8+2m)y-2+4r\xi y+\xi^2(16y^3-6y^2+2dy+2h)=0.
$$
The coefficient of $y$ after grouping the higher powers tends to eight as $\xi y\to0$.

Thus for these seven points we can eliminate $y$ on the branch near $1/4$, smooth analytically in the coefficients and the real projective $x$ coordinate. This follows locally by the displayed equation at infinity and by $F_{0,yy}=8(x^2+1/16)$ on the finite line. Write $Y$ for that branch, $f(x)=F(x,Y(x))$, $u=d-1/4$ and $M=\max(m,|r|,|u|,|g|,h^2)$. After taking a subsequence the normalized data $(m,r,u,g,h^2)/M$ converge to $(a,b,c,d_1,e)$ with maximum absolute entry one. Subtracting a constant and dividing by $M$, the reduced function tends on finite compact intervals to
$$
 K(x)=(x^2+1/16)(a x^2+2b x+c)-2d_1 x-\frac{e}{4(x^2+1/16)}.
$$
Indeed the linear correction in $h$ is constant and the quadratic correction is obtained by elimination of the nonzero normal Hessian. The same limit holds for the derivatives in the chart at infinity, in the sense that $\xi^3 f'(1/\xi)/M$ tends smoothly near zero to $\xi^3 K'(1/\xi)$, by analytic dependence of $\xi^3 F_x(1/\xi,Y)$ and the same Taylor expansion. Hence $(x^2+1/16)^2K'$ homogenized to degree seven has seven real zeros counting multiplicities. At any collision use Rolle on derivatives within its chart, as distinct critical points on a graph have distinct abscissae. The limiting polynomial is nonzero by normalization.

The case $e=0$ is impossible by the nonreal factors. Rescaling $x$ in the pole test thus forces $a=b=c=d_1=0$ and $e=1$, leaving six of the seven roots tending to infinity. Put $D(\xi)=\xi^3 f'(1/\xi)/M$ and denote these six real roots in this chart by $\xi_j$. Set $\lambda=\max_j |\xi_j|\to0$. Factoring them out gives
$$
 D(\xi)=A(\xi)\prod_{j=1}^6(\xi-\xi_j),
$$
where $A$ and its first six derivatives are uniformly bounded near zero and $A(0)$ tends to a nonzero number. This follows by six applications of smooth division $v(\xi)/(\xi-\xi_j)=\int_0^1 v'(\xi_j+t(\xi-\xi_j))\,dt$ whenever $v(\xi_j)=0$, since the limiting $D$ has order exactly six.

The linear Taylor coefficient of $D$ is exactly $6r/M$ by direct substitution in $F_x$. Thus $r/M=O(\lambda^5)$ by the factorization. Its fourth coefficient vanishes identically since $D=-\xi^5\frac{d}{d\xi}(f(1/\xi))/M$ and a Laurent derivative has zero residue. Its fifth coefficient is $O(r/M)$, since before division by $M$ this coefficient depends analytically on parameters and vanishes when $r=0$ by evenness of $Y$ in $\xi$ and the fact that $g$ contributes only a cubic term. Consequently the coefficients of degrees four and five in $D(\lambda z)/\lambda^6$ tend to zero. But the factorization, taking a subsequence on which $\xi_j/\lambda\to z_j$, gives a degree-six limit proportional to $\prod_j(z-z_j)$ with all $z_j$ real and $\max_j|z_j|=1$. The two vanishing coefficients imply $\sum_j z_j^2=0$, a contradiction.

## Simultaneous exclusion near proportional quadratics

This part develops reviewer 13's observation about the linear correction in a tilted near-proportional limit. Let
$$
 D=1+x^2,\quad A=D+e,\quad e=\alpha+\beta x,\qquad
 h=(2+\delta)D+u+v x .
$$
There is no sequence with $e\to0$, $(\delta,u,v)\to0$, $|v|\le |u|$, and real quartics $J$ such that both
$$
 L=J+2A^{3/2}\sqrt D,\qquad K=J-3Ah+h^3/D
$$
have derivatives with seven distinct real zeros each. This is a local obstruction in the indicated coefficient regime. We do not require the full signs on the other branch.

Write $\rho=\sqrt{u^2+v^2}$ and $\eta=\sqrt{\alpha^2+\beta^2}$. Both are nonzero since otherwise one of the derivatives is cubic. Write $Q_L,Q_K$ for the polynomial parts at infinity (through degree four). A useful exact expansion is
$$
 2A^{3/2}\sqrt D=2D^2+3De+\tfrac34 e^2- e^3\int_0^1\frac{d\mu(t)}{D+te},
 \qquad d\mu(t)=\frac{2}{\pi}t^{1/2}(1-t)^{3/2}\,dt.
$$
Indeed $\mu$ has mass $1/8$ and consecutive moment ratios $(j+3/2)/(j+4)$, agreeing with the binomial expansion for $|e/D|<1$ (uniform for small $\eta$). The polynomial quotient of $e^3$ by $D+te$ is $\beta^3 x+3\alpha\beta^2-t\beta^4$. The analogous quotient of $(u+vx)^3$ by $D$ is $v^3 x+3u v^2$.

### Estimates on the polynomial parts

First $Q_K'=O(\rho^3)$ and $Q_L'=O(\eta^3)$ coefficientwise. The first follows from the complex polynomial bound above or the same compactness argument as for the second. For the second, the tail $L-Q_L$ divided by $\eta^3$ is uniformly smooth on the compactified real line, since the proper rational integrands obtained by division have coefficients of order $O(\eta^3)$ in the numerator and uniformly nonvanishing homogenized denominators. If the largest coefficient of $Q_L'$ were unbounded relative to $\eta^3$, divide through by it in magnitude and pass to a subsequence. The normalized derivative would converge to a nonzero cubic or lower polynomial, smoothly also in the chart $\xi=1/x$ after multiplication by $\xi^3$. This cannot have seven zeros counted with multiplicities in those charts by Rolle and the homogeneous cubic bound.

In fact if $|\beta|/\eta\to0$ then $Q_L'=O(|\beta|^3)$, and if $|v|/\rho\to0$ then $Q_K'=O(|v|^3)$. We detail the former, as the latter simply replaces the integral by evaluation at $t=0$ with a different nonzero scalar. Pass to a subsequence on which $\alpha/\eta\to\pm1$ and $Q_L'/\eta^3$ converges coefficientwise. The normalized tail tends smoothly to a nonzero constant divided by $D$. The limiting normalized derivative therefore gives a real-rooted homogeneous numerator of degree seven by the same Rolle argument, counting multiplicities at infinity. By the pole test the limiting polynomial derivative vanishes and six roots go to infinity.

At those six roots $\xi_j\to0$ use the smooth factorization
$$
 D_*(\xi)=\xi^3 L'(1/\xi)/\eta^3
          =B(\xi)\prod_{j=1}^6(\xi-\xi_j)
$$
as in the axis argument, with $B(0)$ bounded away from zero and derivatives uniformly bounded. The coefficient of degree four is zero by the Laurent derivative rule, and that of degree five is $O(|\beta|/\eta)$, since the normalized tail's $1/x$ term vanishes at $\beta=0$ and depends smoothly on the independent bounded parameters $\alpha/\eta,\beta/\eta,\eta$. Thus $\max|\xi_j|=O(|\beta|/\eta)$: otherwise scaling by this maximum as in the axis argument gives a real sextic limit with vanishing fourth and fifth coefficients and a root of modulus one. The coefficients of degrees zero through three of $D_*$ are therefore $O((|\beta|/\eta)^3)$, proving the refinement.

### Incompatibility

Write $w=u+vx$, $a=2+\delta$. Up to a constant the polynomial difference $Q_K-Q_L$ is
$$
 (a^3-3a-2)D^2+
 [(3a^2-3)w-(3a+3)e]D+
 3aw^2-3ew-\tfrac34 e^2+(v^3+\beta^3/8)x .
$$
Put $M=\max(\rho,\eta)$. Comparing the coefficients of degrees four, three and two to $O(M^3)$ in turn gives
$$
 \delta=O(M^3),\quad v-\beta=O(M^3),\quad u-\alpha=O(M^2).
$$
The coefficient of $x$ minus that of $x^3$ is consequently $(9/2)uv+O(M^3)$. Since $|u|\gtrsim M$ by hypothesis and the preceding comparisons, $v,\beta=O(M^2)$.

The refined estimates now apply. Put $b=\max(|v|,|\beta|)$, which is positive by the pole test on $K$. All nonconstant coefficients of the difference are $O(b^3)$. Comparing the two highest again gives $\delta,v-\beta=O(b^3)$, in particular $|v|/b\to1$. Subtracting the cubic coefficient from the linear one now gives $(9/2)uv+O(M^2 b+b^3)$, which cannot be $O(b^3)$ since $|u|$ is comparable to $M$. This proves the exclusion.
