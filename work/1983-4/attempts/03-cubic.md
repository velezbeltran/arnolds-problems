[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate restricted sharp estimate

## How far can a chart improve the angular grid?

Use the [angular grid](01-angular-grid.md) with even $n\ge4$, $d=\pi/n$, $f(n)=1+\lfloor n(n-3)/6\rfloor$. Consider **only** configurations
$$
 L(t_i)=(\cos t_i,\sin t_i,-\sin3t_i),\qquad
 0\le t_0<\cdots<t_{n-1}<\pi
$$
whose ordered triple determinants have the signs of the grid $(i+1/6)d$. Allow any projective change of chart retaining all $n$ lines. In this class the maximum absolute affine excess is
$$
 f(n)+\lambda n+O(1),\qquad
 \lambda=\frac{\arccos(11/16)-2\arcsin(1/4)}{\pi}=0.09784688\ldots .
$$
The lower bound is the matching construction in the linked note, since $2(C-B)=\arccos(11/16)-2\arcsin(1/4)$. Here we prove the upper bound uniformly, including large deformations preserving those signs. The first unresolved extension is to realizations outside this parametrized cubic with the same signs. Arnold's unrestricted problem already admits a better lower bound by the [doubling construction](04-seed.md).

### Uniform discrepancy from the determinant signs

Extend $t_{i+n}=t_i+\pi$. For distinct indices modulo $n$,
$$
 \left\lfloor(t_i+t_j+t_k)/\pi\right\rfloor
 =\left\lfloor(i+j+k)/n\right\rfloor .
$$
Indeed for base indices the determinant identity in the angular note first gives the parity. In the middle range $n\le i+j+k<2n$ this forces the floor to equal one. For a smaller sum, increase the sorted indices one at a time, maintaining distinctness, up to sum $n$ (the maximum is $3n-6$). The actual sum was therefore below $2\pi$. For a larger sum decrease to $2n-1$, showing the actual sum exceeded $\pi$. This proves the assertion by parity, and arbitrary lifts follow directly.

Put $e_i=t_i/d-i$, periodic with mean $\mu$ and $|e_i|\le n$. For fixed $i$ average $e_i+e_j+e_k$ over all residues $j$ with $k=-i-j$. All except at most four terms are positive by the floor identity, since a coincidence forces $j=i$, $j=-2i$ or $2j=-i$ modulo $n$. Similarly with $k=-1-i-j$ all except at most four terms are below one. Hence $-12\le e_i+2\mu\le13$, giving $|\mu|\le13/3$ and $|e_i|\le22$. Any angular interval of length $w\le\pi$ contains at most $w/d+O(1)$ labels, also after a common rotation or reflection.

### Which hits help?

The signed projective excess with the product of the stated forms is $f(n)$ by the sweep in the angular note. If $t_0=0$ tilt the coordinates slightly so that all vertical coefficients are positive. For a choice $H$ of new infinity, the gain is the sum of signs along the open intervals between hits of $H$ with the lines. Indeed each interval splits a different projective face, by convexity in a chart taking one input line to infinity. Averaging adjacent signs at the endpoints shows that each single contributes zero and each double contributes the common sign on its two sides. Since $f(n)>n/2$ for large $n$, an upper bound on positive doubles suffices.

At a double with selected labels $i,j$, the third root of $L(t)\cdot X=0$ at that point $X$ is $v=-t_i-t_j$ modulo $\pi$ by the determinant identity. In fact the form as a function of $t$ is proportional to the product of the three corresponding sine differences. This holds also at nearby points with three distinct real roots by the same identity. With $k=-i-j$, the floor identity gives $t_{k-1}<v<t_k$ for the stated lift unless $k$ or $k-1$ equals one of $i,j$ modulo $n$. In these exceptions $v$ is within $O(d)$ of one selected angle by the bound on $e_i$.

At simple roots varying along $H$, outside those exceptions, the hit contributes positively exactly when the two selected roots move in the same direction. Indeed for $t_{a-1}<r<t_a$ the product over labels of $\sin(t_\ell-r)$ has sign $(-1)^a$ since $n$ is even. The nearby root indices are $i$ or $i+1$, $j$ or $j+1$, and $k$. Their sum is even precisely for matching directions. The constant sign of proportionality cancels in the even product.

The original infinity has no doubles. For $H=L(t_*)$ not an input line, one root is fixed and the other two have constant sum modulo $\pi$, hence move oppositely. More explicitly, removing the factor $\sin(t-t_*)$ leaves a level equation for $2\cos(2t+t_*)$ as in the angular note. Only $O(1)$ favorable hits are possible, since in an exception a selected angle is within $O(d)$ of the fixed root and each label occurs at most once.

### Projection off the cubic

In all remaining cases write $H=(\cos t_*,\sin t_*,h-\sin3t_*)$, $h>0$, negating and shifting $t_*$ by $\pi$ if needed. Rotate through $-t_*$, set $\theta=t-t_*$ modulo $\pi$, $\psi=3t_*$ modulo $2\pi$. In these coordinates $X=(\sin\psi-h,Y,1)$ on $H$. Dividing the equation by $\sin\theta$ gives $Y-\cos\psi+\phi(\theta)=0$ with
$$
 \phi(\theta)=-2\cos(2\theta+\psi)-h\cot\theta,\qquad
 \phi'(\theta)=4\sin(2\theta+\psi)+h\csc^2\theta,\quad 0<\theta<\pi .
$$
The omitted point at infinity has just the root $\theta=0$. Reflecting $\theta\mapsto\pi-\theta$ and negating the level sends $\psi$ to $\pi-\psi$, so assume $-\pi/2\le\psi\le\pi/2$.

Where $\sin(2\theta+\psi)<0$, the positive function $-\sin(2\theta+\psi)\sin^2\theta$ is strictly log-concave on each component. Thus there are at most four critical points and at most two decreasing intervals. Each decreasing interval $(a,b)$ gives three roots $\theta_1<\theta_2<\theta_3$ for levels between $\phi(b)$ and $\phi(a)$, since the end limits are $-\infty,+\infty$ and there are at most three roots counting multiplicity (multiply the original trigonometric equation by $e^{3i\theta}$). The slopes have signs $+,-,+$, and the sum of the roots is $-\psi$ modulo $\pi$. The level intervals cannot overlap. Critical levels themselves account for only $O(1)$ hits.

On each three-root interval, two adjacent roots at distance $O(d)$ range over intervals of size $O(d)$ during that proximity, because they move oppositely. Thus by discrepancy and uniqueness of each label's hit only $O(1)$ exceptional doubles occur, including proximity through $0,\pi$ where one selected label is near an endpoint. It remains to count matches between $\theta_1$ and $\theta_3$.

### One decreasing interval, $0\le\psi\le\pi/2$

If present, $(a,b)$ lies in $((\pi-\psi)/2,\pi-\psi/2)$. The root sum equals $2\pi-\psi$ by taking limits at $\theta_1=\theta_2=a$ and $\theta_2=\theta_3=b$, which put the sum strictly between $\pi-\psi$ and $3\pi-\psi$. Put $\theta_1=\alpha,\theta_3=\pi-\gamma$. As the level increases, $\alpha$ increases from $c=2\pi-\psi-2b$ to $a$, while $\gamma$ decreases from $\pi-b$ to $e=2a+\psi-\pi$. Define
$$
 u=(c+e)/2=\pi/2-(b-a),\qquad v=(c-e)/2,\qquad R=\sin u,\qquad B_0=\psi+2v .
$$
Here $0<u<\pi/2$. Cut at the intermediate level where $\alpha-\gamma=c-e=2v$. Count earlier matches by their $\alpha$ labels and later matches by their $\gamma$ labels. This gives at most $(\alpha+\gamma-2u)/d+O(1)$ in total.

The equality of levels gives
$$
 h/2=2\sin B_0\sin\alpha\sin\gamma
     =\sin B_0(\cos2v-\cos(\alpha+\gamma)).
$$
In particular $\sin B_0>0$. The endpoint derivative equations give
$$
 h/2=\sin c(1-\cos(\psi+c))=\sin e(1+\cos(e-\psi)).
$$
Subtracting yields $\sin v=R\cos B_0$. Averaging yields $h/2=R\cos v+R^2\sin B_0-\cos(\psi+v)\sin v=R\sin^2 B_0(\cos v+R\sin B_0)$. Hence
$$
 \cos(\alpha+\gamma)=1-2\sin^2v-R\sin B_0(\cos v+R\sin B_0)\ge1-R-R^2 .
$$
Indeed $1-R\cos^2 B_0\ge\cos v\sin B_0$ since the difference of squares is $(1-R)^2\cos^2 B_0$. As $\alpha+\gamma<\pi$, the length used in the match count is at most
$$
 G(R)=\arccos(1-R-R^2)-2\arcsin R .
$$
The sign of its derivative is the sign of $(1+2R)^2(1-R^2)-4(1-(1-R-R^2)^2)=(1-4R)(1-R^2)$. Thus $G(R)\le G(1/4)=\pi\lambda$.

### Two possible decreasing intervals, $\psi<0$

Put $z=-\psi$. The candidate windows are $(0,z/2)$ and $((\pi+z)/2,\pi)$. Reflection with level negation sends the second to a window of the first type with $z'=\pi-z$. We show that for any $0<z<\pi$ the first window contributes at most $.305z/(\pi d)+O(1)$, which suffices since $.305<G(1/4)$.

Here $(a,b)\subset(0,z/2)$ is bounded by two solutions of $\sin(z-2t)\sin^2t=h/4$, straddling the unique peak $z/3$. At $\theta_1=\theta_2=a$ the sum is below $\pi+z$, hence equals $z$ throughout. Count matches by $\theta_1$ alone, in $[z-2b,a]$. Write $x=a/z<1/3<y=b/z$, and $F_s(x)=\sin(s(1-2x))\sin^2(sx)$, so $F_z(x)=F_z(y)$. Then $y\le2/3-x$. This is immediate when $2/3-x\ge1/2$, and otherwise follows by monotonicity past the peak and the identity
$$
 F_z(1/3-w)-F_z(1/3+w)=\cos(z/3)\sin(2zw)(1-\cos(2zw))
$$
at $w=1/3-x$.

The ratio $F_s(x)/F_s(y)$ decreases from $s=z$ to $\pi$. To see this, let $j(v)=v\cot v$ on $(0,\pi)$. Both $j$ and $j'$ are concave, since $j''=2\csc^2v(v\cot v-1)<0$ and $j'''$ has the sign of $3\sin v\cos v-v(1+2\cos^2v)$, which starts at zero with derivative $4\sin v(v\cos v-\sin v)<0$. Set $m=s/3$, $U=s(1/3-x)\ge V=s(y-1/3)>0$. Then
$$
 2j(m-U)+j(m+2U)
 \le 2j(m-V)+j(m+2V)
 \le 2j(m+V)+j(m-2V).
$$
The first inequality follows by differentiating in $U$ and using concavity of $j$. The second follows by differentiating the difference in $V$ and using that the symmetric sum of $j'$ at offset $2V$ is at most that at offset $V$. The two extreme expressions equal $s$ times the logarithmic derivatives of $F_s(x),F_s(y)$ respectively.

Thus $F_\pi(x)\le F_\pi(y)$, so replace $y$ by $y_*\ge y$ on the descending branch with $F_\pi(y_*)=F_\pi(x)$. Put $a'=\pi x,b'=\pi y_*$, $r=\sin b'/\sin a'>1$, $D=\sqrt{r^4+r^2+1}$. Since $\sin^3 a'\cos a'=\sin^3 b'\cos b'$, we have $\tan a'=D/r^3$, $\tan b'=rD$. Consequently
$$
 \pi(x+2y-1)\le W(r)=\arctan(D/r^3)-2\arctan(1/(rD)).
$$
Multiplying $W'$ by $D(r^6+r^4+r^2+1)$ gives $-r^6+4r^4+r^2+2$, with unique positive zero at $4.336<r^2<4.34$. There $D/r^3<.545$ and $1/(rD)>.0976$. The alternating arctangent series through degree nine at $.545$ minus twice the series through degree three at $.0976$ is below $.305$. For comparison $\cos(.8127)>11/16$ and $\sin(.2527)>1/4$ by their alternating series through degrees six and seven, giving $G(1/4)>.307$. This proves the required bound on $(a+2b-z)/d$ and completes the restricted estimate.
