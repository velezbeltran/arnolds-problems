# Independent certificate of twelve affine components · 2026-12-29

[2001-1](../../../catalog/2001/2001-1.json) · **Exact partial result.** For [07's quintic](../attempts/07-twelve.md) at $t=10^{-3}$ there are eight regular compact and four unbounded components. This is a check at one explicit parameter, independent of the patchwork gluing. The existence of thirteen is unresolved.

The substitution $(x,y)=(X+Y,Y-X)$ multiplies the Hessian determinant by four under pullback. The symmetry exchanging $x$ with $-y$ gives the form $p(X)+q(X)Y^2/2+r(X)Y^4/12$. Expanding,
$$
\begin{aligned}
p&=-X^2+(-2t+t^{11})X^3+(2t^3+t^{-5})X^4+(-2t^6+2t^{-5}+9t^{17}/10)X^5,\\
q/2&=1+(2t+3t^{11})X-2t^{-5}X^2+(-4t^6-4t^{-5}+9t^{17})X^3,\\
r/12&=-2t^3+t^{-5}+(6t^6+2t^{-5}+9t^{17}/2)X.
\end{aligned}
$$
Writing $e=r'/3$, $u=Y^2$, the new determinant divided by $e^2$ is
$$
 A+Bu+Cu^2-u^3=((p''+q''u/2)(q+ru)-u(q'+eu)^2)/e^2.
$$
Use [08's discriminant method](../attempts/08-even.md). For $D=C^2B^2+4B^3-4AC^3-27A^2-18ABC$ the degree is twelve with positive leading coefficient. The leading coefficients of $A,B,C$ (degrees six, four, two), followed by $-1$, have two sign changes. This gives two distinct positive roots of the cubic of slopes squared at infinity, hence four real transverse infinity points.

Take these consecutive bounds, with the first gap numbered 1:
$$
 -6\cdot10^8,-5\cdot10^8,-10^8,-200000,-40000,-2000,-200,
 -1/2,-2/5,-1/4,-1/10,-2\cdot10^{-8},0,2\cdot10^{-8},3\cdot10^{-8}.
$$
For each gap $(l,h)$ substitute $X=(l+hz)/(1+z)$, multiplying by $(1+z)^{\deg}$ to clear denominators. On the two tails substitute $h-z$ and $l+z$. Counting coefficient sign changes with zeros omitted, $D$ gives one on gaps 1–7 and 10 and zero elsewhere, while $A$ gives one on 8, 9, 11–14 and zero elsewhere. No endpoint vanishes. Descartes' rule makes these exact simple-root counts. At each bound the number of positive roots is the variation of $(A,B,C,-1)$ if $D>0$ (all roots real), and one or zero according as $A>0$ or $A<0$ otherwise. Results in order are
$$
 2,0,2,0,2,0,2,0,1,0,2,1,0,1,2.
$$
These calculations can be reproduced by running `python3 work/2001-1/experiments/09-twelve.py` with assertions enabled.

Every fold therefore joins the only two positive sheets. Smoothness follows from the simple discriminant zero after factoring off the remaining simple root. An axis crossing is regular by $A'\ne0$. Between events the positive sheets cannot cross and the constant leading coefficient prevents escape to infinity at finite $X$. Folds (2,3), (4,5), (6,7) close three loops in $u>0$, each lifting to two ovals. Axis endpoints (8,9) give one oval and (11,12) give another via fold 10. Fold 1 joins the two left tails, yielding two unbounded components after reflection. Axis events 13 and 14 each start an arc extending to the right, each lifting to one unbounded component. At the left end both signed slopes in a given half-plane are joined, while on the right each absolute slope is joined to its negative. Thus all four unbounded components belong to one projective circle.
