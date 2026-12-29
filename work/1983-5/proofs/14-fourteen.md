# [1983-5](../../../catalog/1983/1983-5.json) · Two ternary quartics

29 December 2026. **Both constructions pass after the corrections below.** Each gives fourteen strict local maxima and thirteen index-two saddles, all simple, exhausting the affine complex gradient zeros. The established component upper bound is fourteen. I checked both constructions independently.

## Threefold rotational model

[00-fourteen](00-fourteen.md) at 6c2c14c6 and [the sign certificate](../experiments/00-fourteen.py) at bcc81393. The older script bfbf740a used integer true division in $D/3$, silently converting $J,N$ to floating point. The new script starts $D$ with a rational coefficient and checks the types. I ran it and independently obtained the full table by rational arithmetic with fractional abscissae. For example $N(12)=32081378892325341/781250000>0$ and $N(30)=-249058324024539/250000<0$. The axis derivative at $-1$ is $8646253/1500000>0$.

The angular extrema give the term $\pm(8/3)\sqrt D\,r^3$. Since $D>A>0$, only the angular maxima yield positive critical radii. Substitution gives the stated two values, and differentiation gives $J\pm K\sqrt{A/D}$. The cubic coefficients of $J,K$ agree with the text, so the leading signs at infinity survive the small coefficient of $x^3$ in $P'$. Analytic branch orders add in the product, including coincident zeros. Thus the seven changes on the plus branch and one on the minus branch force simplicity. The radial Hessian sign is negative only on the plus branch, and the angular Hessian is negative on both, giving the stated indices by the Schur complement. In the projective test, after $s^3=t^3$ the derivative of the restricted quartic vanishes only at $0,2,4$ and none is a zero of that quartic. The chart $x=0$ has no projective gradient zero either.

## Hyperboloid perturbation

[13-fourteen](13-fourteen.md) at 7020dc2e. The earlier 4f1a4f36 had a sign error in $L_\epsilon$, now corrected. At fixed $u$ one has
$$
 w\partial_w[-(1-u^2-w^2)^2]=4w^2(1-u^2-w^2)=-4w^2au,
$$
hence the negative term $-3w^2u\sqrt P$. This yields $B=(4-w^2)P-w(1-w^2)(c+dw)$ at zero perturbation, agreeing with the cubic in the sign table. I checked all nine margins independently by rational comparison with $(1-w^2)B^2/P$ after shifting $U$ by $1/1000$ in the appropriate direction. The smallest absolute gap is approximately $0.00149270$ at $w=-43/1000$. The uniform bound on $u-u_0$ follows from the positive quadratic root even at the endpoints. Using the displayed estimates bounds the numerator error by $(79\cdot144+48\cdot12+9\cdot256)\epsilon$, well below the stated allowance. The sample at zero is for the continuous numerator and contributes no critical point at infinity. The derivative reverses orientation on the negative sheet, leaving two reduced maxima per sheet.

The axis derivative signs follow from $U(-1)=39.34$, $U(1)=8.26$ and dominance of the unperturbed term at $\pm0.9$. The angular and radial Hessian directions are both negative at each selected orbit. The projective test at $z=1$ reduces to $v^2-1=3\epsilon v/4$ after excluding zero. Both roots are real and $|v|\le1+\epsilon$ suffices to keep the restricted leading form strictly negative. At $z=0$, the $z$ derivative excludes both remaining coordinate points. Thus the three axis points and eight distinct triples already fill the projective length 27. This also supplies simplicity of the reduced zeros without any independent monotonicity assertion inside the sample intervals.
