# [1983-5](../../../catalog/1983/1983-5.json) · Fourteen strict maxima of a ternary quartic

**29 December 2026. Candidate proof of sharpness.** This example attains the [paper's component bound](../paper.tex) with all 27 critical points real and Morse. It uses threefold rotational symmetry. The earlier [thirteen-maxima example](00-thirteen.md) has two commuting coordinate reflections. Slot 13 found a second construction independently, using a perturbation on the two sheets of a hyperboloid.

## Polynomial

Write $y+iz=r e^{i\theta}$. Let

$$
A=x^2+3x+26/3,\qquad D=9(x^2+1),\qquad
P'=-288x^2-\frac{1688}3 x-\frac{533}2-\frac{(x-30)^2}{400}
   -\frac{x^3}{500000}, \qquad P(0)=0 .
$$

Take

$$
F(x,y,z)=P(x)+2(A-D)(y^2+z^2)
+8\left[x(y^3-3yz^2)+3y^2z-z^3\right]-(y^2+z^2)^2 .
$$

We have $A>0$ and $D-A=8x^2-3x+1/3>0$ by their negative discriminants. On the axis $r=0$, at the three roots of $P'$ the transverse Hessian equals $4(A-D)I$. The signs of $P'$ at $-\infty,-3,-1,0$ are $+,-,+,-$. A cubic has at most three roots, so they are simple. Thus there are two maxima and one saddle on the axis.

## Off-axis reduction

At positive radius the angular part is $8r^3(x\cos3\theta+\sin3\theta)$. Its angular minimum gives radial derivative $4r(A-(r+\sqrt D)^2)<0$. At each of its three angular maxima the radial derivative is $4r(A-(r-\sqrt D)^2)$. Both roots $r_\pm=\sqrt D\pm\sqrt A$ are positive and the radial second derivative there is $\mp8r_\pm\sqrt A$. The angular second derivative is strictly negative and the radial-angular mixed derivative vanishes.

Let $R_\pm$ be the values along these two radial branches at an angular maximum. They do not depend on the choice among the three angles. Substitution gives

$$
R_\pm=P+A^2+2AD-D^2/3\ \pm (8/3)A\sqrt{AD},
$$
$$
R_\pm'=J\pm K\sqrt{A/D},\qquad
J=P'+2A'(A+D)+2D'(A-D/3),\qquad K=4DA'+(4/3)D'A .
$$

Their product times $D$ is $N=DJ^2-AK^2$, a polynomial of degree at most eight. The coefficients of $x^3$ in $J,K$ are $-32-1/500000$ and $96$. As $\sqrt{A/D}\to1/3$ at both ends, $R_\pm'$ are positive near negative infinity and negative near positive infinity. The following signs use only rational substitutions, also checked by [00-fourteen.py](../experiments/00-fourteen.py).

| $x$ | $-9$ | $-3$ | $-1$ | $4$ | $12$ | $30$ |
| --- | --- | --- | --- | --- | --- | --- |
| $J$ | + | + | + | − | − | − |
| $K$ | − | − | − | + | + | + |
| $N$ | − | + | − | − | + | − |
| $R_+'$ | − | + | − | + | − | + |

There are at least seven zeros of $R_+'$ and at least one of $R_-'$. These functions are real analytic. A shared zero would contribute both orders to $N$. Since $N$ is nonzero of degree at most eight, the stated numbers are exact and every zero on each branch is simple.

With angular and radial critical points solved locally, $R_\pm''$ is the Schur complement of the invertible angular and radial Hessian block. Thus all points are Morse. The plus branch contributes four maxima and three saddles at each of the three choices of angle, and the minus branch contributes one saddle per angle. Together with the axis this gives **14 maxima and 13 saddles of index two**. The three cubic partials have no other isolated complex zeros by Bézout. Their full projective intersection is finite, since the leading form is smooth over the complex numbers as well. Indeed in complex variables $s=y+iz,t=y-iz$ it is

$$
-x^4/2000000-16x^2st+4x(s^3+t^3)-s^2t^2.
$$

At $x=0$ the $s,t$ derivatives force $st=0$ and then the $x$ derivative excludes a projective point. Set $x=1$ otherwise. Multiplying the $s,t$ derivative equations by $s,t$ gives $s^3=t^3$, and neither vanishes at a common gradient zero. Write $s=\omega w,t=\omega^{-1}w$ with $\omega^3=1$. The form becomes $-1/2000000-w^2(w-4)^2$. The derivative in $w$ vanishes only at $0,2,4$, none a zero of the form, as required by Euler homogeneity.

**Discovery and scope.** I sampled quadratic data and four proposed off-axis abscissae, and solved for the cubic $P'$ by interpolation of the radial derivative. I then shifted and scaled the abscissa, simplified the coefficients and verified the signs anew. The proof requires only the displayed rational polynomial and the sign table. The upper bound is fourteen since each maximum creates a component of a descending superlevel filtration and at most 27 finite Morse critical points can occur after generic perturbation. The component argument in the paper covers arbitrary leading forms. This does not settle every dimension and degree.
