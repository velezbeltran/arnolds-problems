# [1983-5](../../../catalog/1983/1983-5.json) · Rescaling a dominant constant gate

29 December 2026. Candidate partial exclusion in the setting of [12-flat](../attempts/12-flat.md). Assume the divergent gate has normalized limit $U=1$. Take the sign of $w$ so $Q=q$ is positive definite. Write $X=(t,v)$ in the rotated frame, $I=t^2+v^2$. In particular $Q$ has a nonzero mixed coefficient and is not proportional to $I$.

Write the actual gate as $M(1+L_j+U_{2,j})+(V_{1,j}+V_{0,j})w$, where subscripts $1,2$ denote homogeneous degrees, $L_j$ linear, $M\to\infty$, and $L_j,U_{2,j},V_{1,j}/M,V_{0,j}/M\to0$. Put
\[
 R^{-2}=\max(1/M,\|L_j\|^2,\|U_{2,j}\|,\|V_{1,j}\|/M,(V_{0,j}/M)^2).
\]
Divide spatial coordinates, both $X$ and $w$, by $R\to\infty$, the first height by $R^4$, and the gate by $M$. Denote the resulting first height and gate by $F_j,H_j$. Their coefficient limits after extraction are
\[
 F=-(Q-tw)^2-v^2w^2,\quad H=U+Ww,\quad
 U=1+L+U_2,\quad W=W_1+c,\qquad
 \sigma=\lim\sigma_j=\lim R^2/M.
\]
At least one of $L,U_2,W,\sigma$ is nonzero. Use the gradient equations in all four variables of
\[
 F_j-2\mu H_j+\sigma_j^2\mu^2 .
\]
For finite $j$ they are exactly the second-height equations with $\mu=H_j/\sigma_j^2$. There must be 24 negative multipliers, and every solution must be real. As in 12-flat take generic perturbations preserving the first signs and necessary witnesses, with exactly the forced double projective loss on the pure $w$ axis and no projective gradient zero elsewhere at infinity.

At any limiting stationary curve of value $C$ whose projection in $X$ is nonconstant, the polynomial
\[
 N_C=v^2 U^2+\sigma^2 v^2Q^2+(tU+WQ)^2+C(\sigma^2 I+W^2)
\]
and both partial derivatives vanish on its projection. Indeed $(w,\mu)$ enter as a quadratic with determinant $-(\sigma^2 I+W^2)$, and elimination gives this numerator. Even when that determinant vanishes, translate the two variables by the stationary values frozen at the point: the constant term after subtracting $C$ and its derivatives vanish, and so do the linear coefficients. This proves the same claim by differentiating the bordered determinant. Thus a projected irreducible curve gives a repeated polynomial factor. These arguments also apply after homogenizing in $X,w$, assigning $\mu$ weight two, in any chart with $v=1$ or $t=1$.

## Intersections in the finite chart

A nonzero intersection $U=Q=0$ gives a nonreal stationary point with $w=\mu=0$. At a simple intersection use $Q-tw,vw,H$ as local coordinates; the bordered Hessian is nonsingular, impossible by persistence. The two isotropic lines are conjugate. Restricting $U$ to either, its constant is one, so absence of simple intersections leaves only
\[
 U=1+\gamma Q\quad\hbox{or}\quad U=A^2+\gamma Q,\quad A=1+\ell,\quad \ell\ne0 .
\]
Indeed in the second case the restrictions must be $(1+L/2)^2$ and $\ell=L/2$.

Consider this second case at either nonreal point $A=Q=0$. Use $a=Q-tw,b=vw,A$ as coordinates. Here $H=A^2+\gamma a+(P/v)b$ with $P=W+\gamma t$. At $\mu=0$ the first two equations give $a=b=0$, hence $A=0$. On the other branch use $H_A=0$ after cancelling $\mu$, so $A=O(\mu)$ by solving the $a,b$ equations first, regularly. The last equation then has first coefficient
$-(\sigma^2+\gamma^2+(P/v)^2)$ in $\mu$. If nonzero this gives isolation, impossible.

Write $D'=P^2+(\sigma^2+\gamma^2)v^2$. If $D'$ vanishes at the point but not identically on $A=0$, its restriction there is proportional to $Q$. A positive-dimensional critical germ would project to a curve: at fixed $X$ the $w,\mu$ equations are affine linear, and a line of solutions to the full equations through $w=\mu=0$ with $w$ varying would require the quadratic coefficient in the $X$ gradient to vanish. In detail, if $\sigma>0$ this is $\nabla(I+W^2/\sigma^2)=0$, impossible at a nonreal point by the real positive definite quadratic part. For $\sigma=0$ and $W\ne0$ at the point the two equations are invertible. For $\sigma=W=0$ there, $I\ne0$ gives $w=0$ and $\gamma\ne0$ then gives $\mu=0$.

Consequently $N_0$ has a squared factor through this point. Take its conjugate too if necessary and call the resulting real factor $D$. On $A=0$ the restriction of $N_0$ is a nonzero multiple of $Q^3$. Thus $D$ restricts to a multiple of $Q$ and the remaining factor $E=N_0/D^2$ does too, in both cases a nonzero scalar multiple by the two conjugate multiplicities. Since $\deg N_0\le6$, both factors are quadratic. But at the origin the lowest part of $N_0$ is $I$, so $D(0)\ne0$, $E$ is proportional to $I$, impossible by restriction to $A=0$. This leaves only $\sigma=\gamma=0,\ W$ a multiple of $A$ in this case.
