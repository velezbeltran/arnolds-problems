# [1983-5](../../../catalog/1983/1983-5.json) · A local restriction at triple directions

29 December 2026. Partial extension of [the forbidden neighborhood result](../proofs/14-prescribed.md). The following argument is only a necessary condition. It does not rule out 18 maxima for simple leading forms close to $x(x^2+y^2)^3$.

Suppose degree-seven real polynomials $f_j$ converge coefficientwise to $f$ with leading form $xR^3$, where $R=x^2+y^2$. If each has 36 distinct real Morse points then, up to translation and an additive constant,
$$
 f=(x+a)(R-b)^3.
$$
All gradient intersections of the approximants are affine and real by Bézout. As in the quintic argument one may normalize a sequence with 18 maxima first, obtaining this setting with some nonzero lower term and ruling out the case $a=b=0$ in centered coordinates.

## The local argument

At either circular point use coordinates $z=y/x-i$, $w=1/x$ (or conjugate coordinates), and put $F=w^7 f(1/w,(z+i)/w)$ with the same convention for approximants. The two gradient equations in this chart are equivalent to
$$
 F_z=0,\qquad 7F-wF_w=0.
$$
There is no common zero for any approximant in a fixed small complex bidisk, since $z+i$ is nonreal throughout. The first equation has a double zero in $z$ at $(0,0)$ for the limit. Factor its two near roots as $z=b(w)\pm\sqrt{P(w)}$. All coefficients are analytic on a fixed small disk with analytic convergence by coprime factorization, as in the quintic tangent analysis. On those roots the two heights are
$$
 E(w)\pm V(w) P(w)^{3/2},\qquad V(0)\ne0
$$
by Taylor expansion and integration of $F_z$. The corresponding product of the second equations is
$$
 D=A^2-PB^2,\qquad A=7E-wE',\quad
 B=(7V-wV')P-\tfrac32 wVP'.
$$
These identities hold for the sequence with subscripts $j$. Since each $D_j$ is holomorphic without zeros, and the limiting $D$ vanishes at zero, it vanishes identically by Hurwitz.

We use the stronger fact that $D_j(w)/D_j(0)\to1$ uniformly as $w\to0$, uniformly in large $j$. For this estimate take a real directional chart placing both circular points at finite arguments and with $F(z,0)$ of degree seven. This is achieved by an invertible real linear substitution before forming $F$. The coordinates are now $z=y/x-z_0$, $w=1/x$ at one such nonreal root $z_0$. Each local product $D_j$ has uniformly bounded valence unless constant. Indeed the product over all unordered pairs of the six roots of $(T-d_i d_l)$, where $d_i$ are the values of $7F_j-w(F_j)_w$ at the roots, has polynomial coefficients in $w$ of bounded degree by symmetry, as the degree-six leading coefficient is constant in $w$. Removing all identically constant factors $T-c$ gives a polynomial taking any fixed value $T=t$ to a nonzero polynomial in $w$ of bounded degree. A nonconstant branch is therefore uniformly finite-valent. Its holomorphic logarithm on the disk has uniformly bounded derivative on a smaller disk. Here is an elementary proof. If $g=\log D_j$, maximize $(r-|w|)|g'(w)|$ on $|w|\le r$ inside the disk, say at $w_0$. Set $h=(r-|w_0|)/2$. On $|w-w_0|\le h$ the derivative has modulus at most $2|g'(w_0)|$. On $|w-w_0|=h/8$ the sum of terms of order at least two in the Taylor series of $g$ is at most $2|g'(w_0)|h/56$ by Cauchy estimates on the derivative. Thus the image contains a disk of radius $|g'(w_0)|h/16$ by Rouché. A large such disk contains arbitrarily many translates of its center by $2\pi i$, contrary to the valence bound for $D_j$. This proves the derivative estimate and the ratio assertion.


## Determining the possible transverse orders

In the original coordinates the two limiting partials have a real gcd with top part dividing $R^2$. They must have a common factor by degree conservation in a ball containing all 36 real points, as in the quintic proof. The affine gradient remains bounded away from zero at all sufficiently large real arguments because of the leading form, and coprime partials would give at most 32 points after a generic constant perturbation. If the real gcd has degree four, then it is a square of a single real quadratic with top part $R$. Indeed a real irreducible factor with top part $R^2$ has degree four and is either absolutely irreducible or splits into conjugate quadratics. In the latter case if the quadratics have different directions at infinity, they intersect in affine space, so their respective constants of $f$ agree, forcing their squared product to divide a degree-seven polynomial. If the quadratics have identical directions at infinity their top parts are proportional to $R$, and the same holds for two distinct real quadratic factors. In this case distinct constants on those factors need separate consideration below. An absolutely irreducible quartic is impossible by the same degree argument.

In fact distinct factors with top part $R$ also cannot occur. If their constants agree the same degree bound applies. If they differ, the two factors have no affine intersection. After centering one as $R-b$, their difference is affine-linear and its zero line must avoid that conic. Unless the linear part vanishes this is possible only when the line is isotropic and the conic irreducible, with all the intersection at one circular point. For two real factors the line is real. For conjugate factors after monic normalization it is real up to an imaginary constant factor. Neither permits this exception. Reducible real conics with top $R$ have one constant on both components by intersection of their lines. Thus the two quadratics would be $R-b_1,R-b_2$ in the same centered coordinates. The difference of constants gives by univariate Hermite interpolation a cubic $T$ in $R$ with the same constants and vanishing derivatives at both levels. Then $f-T(R)$ is divisible by both squared quadratics, impossible in degree seven. In these arguments any factorization of the top $R^2$ into a conjugate pair of quadratics has top factors either both proportional to $R$ or proportional to relatively prime squares of the two isotropic lines. A cubic real irreducible factor is excluded by the leading gcd.

Consequently $f$ after a constant shift is $g^2 h$, where $g=R-b$ after translation and $h$ is cubic with leading form $xR$. If $g$ divides $h$ this is the asserted conclusion. Otherwise the common affine intersections and intersections at infinity of $g,h$ have total length six. They are coprime also in the case of two conjugate lines since a real $h$ containing one contains both. At either circular point the intersection order is the same integer $1\le m\le3$. In the chosen chart the two factors are smooth there, each with nonzero $z$ derivative. The limit $F$ therefore has local form unit times $(z-u(w))^2(z-v(w))$ with $u-v$ of order $m$. The two near roots of $F_z$ are $u$ and $u+\tfrac23(v-u)+O((v-u)^2)$ by differentiation. In particular $P$ has order $2m$.

## A rescaling and residue contradiction

With $p_{j,i}=[w^i]P_j$, put
$$
 r_j=\max\left(\{|p_{j,i}|^{1/(2m-i)}:0\le i<2m\}
 \cup\{|D_j(0)|^{1/(6m)}\}\right).
$$
This tends to zero and is positive. On $w=r_j v$, $P_j/r_j^{2m}$ converges subsequentially on compact sets to a polynomial $Q$ of degree $2m$, $B_j/r_j^{2m}$ to $V(0)L$, $L=7Q-3vQ'/2$, and $D_j/r_j^{6m}$ to a constant $c$. At least one lower coefficient of $Q$ or $c$ has modulus one. The holomorphic functions $A_j/r_j^{3m}$ are locally bounded by the squared identity, so have a subsequential limit $K$ satisfying
$$
 K^2-V(0)^2 Q L^2=c .
$$
It is a polynomial by growth. If $c\ne0$, choose the branch of the square root near infinity so $K-V(0)\sqrt Q L=O(v^{-3m})$. Since $\sqrt Q L=(7-v\partial_v)Q^{3/2}$ and this operator preserves the order of every strictly negative leading power, $Q^{3/2}$ differs from its polynomial part $T$ by $O(v^{-3m})$. Thus $T^2-Q^3$ is constant. If nonzero then $T,Q$ are coprime and differentiation gives $T\mid Q'$, impossible by degree. If zero then $Q$ is square, contradicting the constant nonzero difference of two squares above.

Hence $c=0$, $Q=S^2$, $K=V(0) S^2(7S-3vS')$ by choice of sign. The degree-$m$ polynomial $S$ has some nonzero root. Around each such root take a fixed small contour excluding zero and all other roots of $K$. On its annular neighborhood the scaled square root of $P_j$ can be chosen to converge to $S$. The identity
$$
 \oint w^{-8}(A_j-\sqrt{P_j} B_j)\,dw=0
$$
holds on the corresponding scaled contour, since the integrand is the negative derivative of $w^{-7}(E_j-V_j P_j^{3/2})$ there. Replacing the difference by $D_j/(A_j+\sqrt{P_j} B_j)$, dividing out the nonzero constant scales including $D_j(0)$, and passing to the limit shows that
$$
 \frac{1}{v^8 S^2(7S-3vS')}
$$
has residue zero at every nonzero root of $S$.

At a nonzero simple root $a$ the residue condition is $2aS''(a)/S'(a)=-20/3$, by logarithmically differentiating the regular factor after removing the double pole. A root of maximal modulus cannot be simple, since for every other root $b$ the real part of $a/(a-b)$ is at least $1/2$. Scale a maximal root to 1 and normalize $S$ to monic. Since $m\le3$, the only possibilities are $(v-1)^2,(v-1)^3,v(v-1)^2,(v-a)(v-1)^2$, the last with $a\ne0,1$. The simple-root condition in that last case gives $4a/(a-1)=-20/3$, hence $a=5/8$. The residues at 1 in the four cases are respectively
$$
 -403009/7776,\qquad18444941120/43046721,\qquad
 -89431/486,\qquad-48086192/2187.
$$
They can be obtained by setting $v=1+t$, removing $t^{3l-1}$ from the denominator for a root of multiplicity $l$, and taking the coefficient of $t^{3l-2}$ in the reciprocal. None vanishes. This proves the claimed necessity.

The possible triple limiting conic, including a collapsed conic, still requires a separate analysis to obtain any forbidden-neighborhood result for septics.

## Elementary exclusions when there are no minima

The residual gradient after removal of $(R-b)^2$ is $(7x^2+6ax+y^2-b,6(x+a)y)$. It is a coprime pair of quadratics, ruling out $b<0$ by the local degree bound. At $b=0$ the case $a>0$ gives a strict minimum at the origin. If $a<0$ the residual root $-6a/7$ on the axis is a simple saddle. All remaining 35 points would tend to the origin. If $b>0$ scale to $b=1$. For $a>-1$ the positive axis root of $7x^2+6ax-1$ is inside the unit disk and gives a strict minimum by the signs of $14x+6a$ and $6(x+a)$. Thus only $a\le-1$ needs attention there. For $a<-1$ both axis roots are off the circle and simple, a maximum and a saddle. Consequently 34 points including 17 maxima would have to collapse on the circle. At $a=-1$ the positive axis root collides with the circle and the negative one remains a maximum.

These are necessary conditions only. Neither the all-real question near this prescribed septic form nor its maximal count is settled by this argument.
