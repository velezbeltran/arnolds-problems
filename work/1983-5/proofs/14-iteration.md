# [1983-5](../../../catalog/1983/1983-5.json) · Iterating the ternary block

29 December 2026. Candidate strengthening of [11-ordinary](11-ordinary.md) using the nested square calculation of [14-nested](14-nested.md). Unlike the additive starting function of that note, use an existing ternary block inside the square. This permits iteration and respects the two homogeneous charts for ordinary partial cuts. All sign guarantees are to leading order with count errors one degree lower for each **fixed** number of iterations.

## Induction data

Use coordinates $z,x,y$. At degree $a$ let $Q$ have the following properties.

1. On the full space, then $z=0$, then $z=x=0$, it has $(a-1)^j$ real Morse stationary points of nonzero value and $a(a-1)^{j-1}$ real regular Morse projections on the zero set onto the first remaining coordinate, in the respective dimensions $j=3,2,1$. Every projected value is nonzero. In dimension one this just requires simple nonzero roots. The full stationary points include fractions $A,D$ of positive-valued maxima and negative-valued minima respectively.
2. At a definite projection record the numerator, i.e. the Hessian of $Q$ in the remaining coordinates, and the sign of the projected value times the Hessian of the height. In the full space take fractions $c,d$ of definite projections by **negative, positive** numerator, each class evenly split by the second sign. On $z=0$ take fractions $3/4,1/4$ with the same split. These fractions are with respect to $a^j$ in the relevant dimension. Write $C=c+d$.
3. The top $G$ has $G(1,X,0)$ and $G(0,1,Y)$ split with simple nonzero roots and full degree. On $G(z,x,1)$ require all the stationary and projection counts of (1) for $j=2$, and the same nonvanishing conditions. Take at least $3/8,1/8$ of its stationary points as positive-valued maxima and negative-valued minima. The projected value times the height Hessian splits equally between the two signs.

For the starting block take [11-block](11-block.md) with [14-block](14-block.md), shifted as in 11-ordinary. Choose the full and section projections positive, and the last line roots positive by shifts, without putting a root at zero yet. Take
$$
 A_0=7/24,\qquad D_0=1/48,\qquad c_0=1/2,\qquad d_0=0 .
$$
Here we omit the triple lifts from the full polar guarantee to have an even split on both signs. The ordinary maxima being counted are positive. On the plane sheets the counted maxima of 14-block have positive values, by the positive intervening peaks of $q$ and its positive values at the crossings. For pair-line maxima use the positive interlacing peaks of the section, and at triple maxima use the positive central value. The chamber minima of the negative square are negative. The homogeneous chart properties follow from [15-escape](15-escape.md). In particular on $G(z,x,1)$ crossings give positive height values from the positive planar top near the horizontal direction, line maxima have positive values by interlacing, and the chamber minima are negative. The projected $z$ values there are positive. Translations do not affect these top tests.

## Step

Let $m=2a$. Use the degree-$m$ planar height $B(Z,X)$ of 14-nested, projecting to $Z$. In particular the top $H$ satisfies $H(1,0),H(0,1)>0$ and is split. $B(0,X)$ has only simple positive roots, $B(0,0)>0$, and all selected $Z$ projections are positive. Use
$$
 R(z,x,y)=-Q(z,x,y)^2+\tau B(z/\delta,x/\eta)
$$
with $\eta,\delta,\tau$ successively small. The new data can be taken as
$$
 A'=1/4+C/16,\qquad D'=(A+D)/8,\qquad
 c'=1/2+C/8,\qquad d'=C/8.                                      \tag{1}
$$
Here are the checks, including the changes from 14-nested.

The off-surface stationary points persist with nonzero values and give the stated minima by (1) of the induction data. On $Q=0$ the ordinary stationary points occur in the following lists. At each such point the extra normal direction is negative.

* Near $z=x=0$ use the $a$ simple roots on the last line and the $(m-1)^2$ stationary points of $B$. These give $3m^3/16-O(m^2)$ positive maxima.
* At each of the $a(a-1)$ projected points of $Q(0,x,y)=0$ solve for $x=x(z,y)$ and put $b(y)=x(0,y)$. Use $z=\delta V/\eta$ as in 14-nested. The limiting height is $H(V,b(y))$. As a polynomial of $V$ it has $m$ simple real roots since the Morse value $b$ is nonzero. Each of its $m-1$ interlacing criticals has nonzero value and second derivative opposite to that value. The other Hessian entry is $mH b''/b$ at this critical point, by homogeneity. The mixed entry vanishes. Half the section points have $bb''<0$ by (2), supplying $a^2 m/4-O(m^2)$ positive maxima.
* At each of the $a(a-1)^2$ full projected points on $Q=0$ the normalized limiting height is $H(1,0) z^m$, with $z\ne0$. Thus at least $(C/2)a^3-O(a^2)$ give positive maxima by the sign count in (2).

Together with the off-surface count these give $(m-1)^3$ real Morse points and the stated $A'$. All heights at the lifted stationary points have nonzero leading coefficients, and all lists are separate by their limiting first nonzero coordinate. For $z=0$ use $a$ inverse graphs for $y$ near $x=0$ with the $m-1$ stationary points of $B(0,X)$, then all $a(a-1)$ projected points of $Q(0,x,y)=0$ with the limiting height proportional to $x^m$. This gives $(m-1)^2$ including the off-surface points. On the last line each real root of $Q$ splits into two, and use interlacing.

Project $R=0$ to $z$. Over each full projected point of $Q=0$ there are two sheet lifts since the perturbing height is positive there. These preserve the signed height type and have opposite numerator signs. This supplies $C/8$ to each numerator sign with the required split. For the remaining projections use the regular intersection $B=Q=0$ with the scaling understood. As in 14-nested, if $dz=\alpha\,dB+\beta\,dQ$ with $\alpha\ne0$ at a Morse point of the curve height, the lift adds a direction of sign $\alpha$, and every definite lift has negative numerator. On the $a$ inverse graphs for $y$ the $m(m-1)$ projections of $B=0$ supply fraction $3/8$ to this class with balanced signs. Over the $a(a-1)$ section projection points use the same $V,b(y)$ limit as before. At each of the $m$ roots $V=\rho b(y)$ of the limiting height, definiteness requires $\rho b'' H_V(\rho b,b)>0$. Since $H_V(\rho b,b)=b^{m-1}H_V(\rho,1)$, this is precisely
$$
 (bb'')\rho H_V(\rho,1)>0 .
$$
For each fixed $\rho$ this keeps half the folds up to linear errors. The sign of projected value times height Hessian is $\operatorname{sgn}(bb'')$, thus balanced because $\rho H_V(\rho,1)$ alternates within each sign group of the simple roots $\rho$. This contributes another $1/8$. All projected values remain nonzero. The count is
$$
 2a(a-1)^2+a m(m-1)+ma(a-1)=m(m-1)^2 .
$$
On $z=0$ the $a(a-1)$ projections lift twice with opposite numerator signs, preserving signed height type. Another $am$ points near the simple roots of $B(0,X)$ have negative numerator with evenly split height signs by alternation. This gives the section data.

## The two homogeneous tests

The top of $R$ is
$$
 J=-G^2+\tau H(z/\delta,x/\eta).
$$
In $J(1,X,0)$ the perturbation is positive near each old root since $H(1,0)>0$ and $\delta/\eta$ is small. In $J(0,1,Y)$ it is positive by $H(0,1)>0$. The roots therefore split with the required nonvanishing.

On $y=1$ the off-curve lifts give $(a-1)^2$ stationary points including fraction $1/8$ negative minima in the new degree by (3). On the old curve $G(z,x,1)=0$ use its $a(a-1)$ projections to $z$ with limiting height proportional to $z^m$. Half give positive maxima, to leading order. At $z=0$ the polynomial $G(0,x,1)$ has $a$ simple nonzero roots $b_j$ by reciprocation. On these local branches put $z=\delta V/\eta$ again. The limiting height is $H(V,b_j)$, giving $m-1$ stationary points of nonzero value on each and at least $m/2-1$ positive maxima. This gives $(m-1)^2$ stationary points and positive maximum fraction $1/8+1/4=3/8$.

For the $z$ projections the old $a(a-1)$ points lift twice, since $z\ne0$, with the same signed height type. At each of the $a$ branches just used, $H(V,b_j)=0$ gives $m$ simple intersections with $V=\rho b_j$. They lift to Morse projections with the sign of value times curvature equal to
$$
 \operatorname{sgn}\frac{\rho b_j}{H_V(\rho b_j,b_j)}
 =\operatorname{sgn}\frac{\rho}{H_V(\rho,1)} .
$$
Indeed at a simple intersection the local coordinate on $G=0$ is $V$, and substituting the rescaled perturbing height equal to a square gives the reciprocal derivative as the new curvature sign. The signs split equally up to linear errors even if the $b_j$ have different signs. This completes the $m(m-1)$ projections, all nonzero, and closes the induction.

## Ordinary recurrence

Use the block in 11-ordinary with the origin already chosen. For each completed block translate only its last coordinate to make the leftmost line root zero. This leaves the higher tests unchanged and permits discarding the one branch near zero in sign counts. If two variables remain at the end, use the planar 14-block itself for that pair with the same final translation, so no additional chart condition on $R(0,x,y)$ is needed. In partial cuts the homogeneous charts above give the required full counts. The old proof uses projected values of one sign merely to balance the sign of value times curvature, which is already recorded here. Thus no more choices of shift sign are necessary.

In 11-ordinary replace $7/24,1/48$ by $A,D$ for the chosen iterate, and $(13U+V)/24$ by $cU+dV$. For its notation $X_r,Y_r$ this gives
$$
 384\binom{X_1}{Y_1}=\binom{54+24c}{42+24d},\qquad
 384\binom{X_{r+1}}{Y_{r+1}}=
 \begin{pmatrix}
 84+24c+48A &78+24c\\
 66+24d&60+24d+48D
 \end{pmatrix}\binom{X_r}{Y_r}.
$$
Here the $48A,48D$ terms are the carry-over factors from the added triple. By (1) the limiting constants are
$$
 A=7/24,\quad D=1/24,\quad c=7/12,\quad d=1/12 .
$$
Thus the limiting matrix before division by 384 is $\left(\begin{smallmatrix}112&92\\68&64\end{smallmatrix}\right)$. For every fixed iterate the required degrees are multiples of a fixed power of two, and all other degrees have the same unrestricted leading coefficient by a small increase of degree. For the heading exponential rate of 11-ordinary one can take the supremum over fixed iterates for each $n$ at the level of $\liminf_{d\to\infty} M_n(d)/d^n$. This gives the limiting matrix rate $((176+\sqrt{27328})/768)^{1/3}$. No uniform lower-order error in the number of iterations is assumed.
