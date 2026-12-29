# [1983-5](../../../catalog/1983/1983-5.json) · A rational quintic with seven strict local maxima

**29 December 2026. Candidate proof with a finite certificate.** The polynomial below has exactly sixteen real critical points, all nondegenerate. Seven are maxima, eight saddles and one a minimum. Its leading part has one real projective zero. This is a lower bound for [Arnold's question on p. 50](../../../book/arnolds-problems.pdf#page=65), including the all-real version in [the comment on p. 423](../../../book/arnolds-problems.pdf#page=437). It does not exclude eight maxima.

## Reproduce the example

The example makes the idea in [13-seven](../attempts/13-seven.md) explicit. In place of an algebraic root and an unspecified small parameter, use rational numbers
\[
 b=0.1651648,\quad c=1+b^2,\quad
 r=b-0.0002,\quad s=b-0.0001,\quad \epsilon=0.001.
\]
All decimal coefficients are exact. Define
\[
\begin{aligned}
 p(t)&=((t-1.00575149)^2-0.72157621)
 ((t-0.39652921)^2+0.00009430),\\
 q'(t)&=0.23887059-2.05950026t+6.11532560t^2\\
 &\qquad-6.68479417t^3+0.94050436t^4+(2b^3+6b)t^5,\qquad q(0)=0,\\
 G(t,Y)&=Y^3/3+p(t)Y+q(t).
\end{aligned}
\]
The proposed polynomial is
\[
 f(x,y)=\epsilon^6G\left(\frac{x}{\epsilon},
                  -\frac{y+bx^2}{\epsilon^2}\right)
         +x^2y^3+\frac{r+s}{4rs}y^4-\frac{y^5}{5rs}.
\]
The coefficient of $x^6$ vanishes since $-b^3/3-b+(2b^3+6b)/6=0$. Evaluated at $(1,t)$ the leading quintic is a constant minus $ct$ plus $t^3-t^5/(5rs)$. Its derivative is strictly negative by $4c>9rs$. There is one real direction and the vertical direction is not a zero.

## Verification

Run the [certificate](../experiments/00-seven.py) from the root with standard Python 3.

~~~sh
python3 work/1983-5/experiments/00-seven.py
~~~

The source constructs the coefficients and stores sixteen centers $z$ as integer pairs divided by $10^{27}$. Each center was suggested by solving the inner branch equations or outer quadratic of the two-scale construction and iterating Newton's method. The verification needs only the supplied integers. It uses the maximum norm and radius $\rho=10^{-21}$. The closed squares are pairwise disjoint by comparison of center coordinates.

Write $H$ for the Hessian. At each center set $M=H(z)^{-1}$. On the square about $z=(x,y)$ the change in a Hessian entry $a$ from its central value is bounded by
\[
 E(a)=\sum_{i,j}|a_{ij}|
  \left((|x|+\rho)^i(|y|+\rho)^j-|x|^i|y|^j\right).
\]
This follows by binomial expansion before taking absolute values. For $T(w)=w-M\nabla f(w)$ the induced matrix norm of the derivative is therefore at most $L=\||M|E(H)\|_\infty$, with absolute values and $E$ applied entrywise. Every box passes the exact inequality
\[
 10^6\left(\|M\nabla f(z)\|_\infty+\rho L\right)<\rho.
\]
Thus $T$ is a contraction of the box into itself. Its unique fixed point is a critical point, and $H$ is invertible throughout the box since $\|I-MH\|_\infty<1$. The inertia is constant, so the determinant and first diagonal entry at the center suffice. The counts returned are seven negative definite, eight indefinite and one positive definite.

Both partial derivatives have degree at most four. If they had a common factor of positive degree over the complex numbers, none of these sixteen transversal intersections could lie on it, and after division the remaining two polynomials would have at most nine isolated intersections by Bézout. Taking the greatest common divisor gives the contradiction. With no common component, the sixteen points exhaust the projective intersection count, so there are no additional critical points, real or complex, including at infinity.

The asymptotic argument and the rational certificate concern slightly different coefficients. I checked the branch signs, the cancellation and the nondegenerate outer roots in the former independently. The finite test establishes the latter without an estimate on the perturbation size in that argument.
