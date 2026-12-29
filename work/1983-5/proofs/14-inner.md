# [1983-5](../../../catalog/1983/1983-5.json) · Obstruction on a weighted cubic branch

29 December 2026. Candidate proof bounding the inner model from [13-seven](../attempts/13-seven.md). Let
$$
 G(x,Y)=Y^3/3+p(x)Y+q(x)
$$
where $p$ is a positive-leading quartic with two simple real roots and two nonreal roots, and $q$ has degree at most six with nonnegative sixth coefficient. Then $G$ has at most four strict local maxima. This is sharp for the cited model. It excludes eight by that particular inner and outer combination, and gives no upper bound of seven on arbitrary quintics.

A maximum must have $Y<0$ by restriction to a vertical line. Thus it lies on $Y=-\sqrt{-p}$ in the unique interval $I$ where $p<0$. Write $V=(-p)^{3/2}$ on $I$. The reduced derivative is $L=q'+2V'/3$. Five maxima would give ten successive samples of $L$ with alternating signs starting positive. This follows from strictness by the mean value theorem. Repeating that theorem five more times gives five successive signs $-,+,-,+,-$ of $L^{(5)}$. This function tends to positive infinity at both endpoints, since the leading local singularity of $V$ is a positive multiple of distance to the power $3/2$. Hence $V^{(6)}$ has three negative local minima with two intervening stationary points, five distinct zeros of $V^{(7)}$ in total or more.

## Normalization

A real projective change $z=(ax+b)/(cx+d)$ takes $I$ to $(-1,1)$ and the complex pair to $\pm i\sqrt h$, $h>0$. Indeed first take the endpoints to $0,\infty$ with the interval positive, scale the complex pair to unit modulus, then apply $(t-1)/(t+1)$. Reflect $z$ if necessary so that the image $u$ of $x=\infty$ is either infinite or less than $-1$. Up to a positive constant
$$
 V(x)=(cx+d)^6 F(z),\qquad F(z)=P(z)^{3/2},\quad P(z)=(1-z^2)(z^2+h).
$$
For $c\ne0$ the sixth derivative divided by $6!$ is $c^6$ times the sixth Taylor polynomial of $F$ at $z$ evaluated at $u=a/c$. Expand after replacing $x$ by $x+e$, using $z(x+e)-z=(u-z)ce/(cx+d+ce)$. Differentiating the Taylor polynomial with respect to its base point gives $F^{(7)}(z)(u-z)^6/6!$. For $c=0$ one uses the sixth Taylor coefficient directly, up to a positive factor. In both cases $V^{(7)}=0$ precisely where $F^{(7)}=0$.

## Counting the stationary points

At a given $z$, put $\ell=P'(z)/(4P(z))$ and depress the quartic at that point:
$$
 H(U)=t^4 P(z+1/t)/P(z)=U^4+A U^2+B U+C,\quad U=t+\ell .
$$
The coefficients of $t^j$ in the polynomial part of the expansion $H(t+\ell)^{3/2}$ at $t=+\infty$ are the Taylor coefficients of $F$ through order six in reverse order, divided by $F(z)$. The coefficient of $1/t$ is unchanged by replacing $t$ by $U-\ell$ and equals $F^{(7)}(z)/(7! F(z))$. Direct binomial expansion gives this coefficient as
$$
 3B(4C-A^2)/16 .
$$
Writing $D=1-h$, one obtains
$$
 B=-(1+h)^2 z(z^4+h)/P^3,\qquad
 4C-A^2=B'+6\ell B .
$$
The second identity follows by differentiating the defining polynomial at fixed $U$ and comparing linear coefficients, using $\ell'+\ell^2=A/2$. Thus away from $z=0$ the stationary equation is $(P^{3/2}B)'=0$, or with $y=z^2$
$$
 y^4+2D y^3+10h y^2-2Dh y+h^2=0.
$$
Descartes' rule gives at most two positive roots, so there are at most five stationary points. If all five occur, the two outermost, one positive and one negative in $z$, must both be negative minima of $V^{(6)}$ by the required sign pattern.

## Sign on the positive side

At any positive stationary $z$ we have $B<0$ and $4C=A^2$. Put $b_0=-B>0$ and $S=U^2+A/2$. Then $H=S^2-b_0U$. Its power $3/2$ has polynomial part
$$
 S^3-\tfrac32 b_0 U S+\tfrac38 b_0^2 .
$$
Evaluate at $t=1/(u-z)$ for finite $u$, or $t=0$ for infinite $u$. The sign is exactly that of $V^{(6)}$, by the Taylor formula above. At this evaluation $H<0$ since $P(u)<0$ in the finite case and the leading coefficient of $P$ is negative otherwise. In particular $0<U\le\ell$. If $S\le0$, then $S(S^2-\tfrac32 b_0 U)\ge0$ and the sign is positive. Otherwise $4US$ is increasing from $U$ through $\ell$, and
$$
 4\ell(\ell^2+A/2)-b_0=H'(\ell)=-4z/P(z)<0.
$$
So $4US<b_0$, making the polynomial part strictly positive again. This excludes a negative minimum at the positive outermost stationary point, a contradiction.
