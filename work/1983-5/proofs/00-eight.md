# [1983-5](../../../catalog/1983/1983-5.json) · Eight maxima at an explicit rational scale

**29 December 2026. Candidate exact answer in degree five.** A real polynomial of degree five in two variables has at most eight isolated local maxima. The same maximum is attained with sixteen real Morse critical points. This note supplies one completely specified rational polynomial and verifies it directly. It uses the [two-scale construction](12-eight.md) in the [paper](../paper.tex). It addresses the [printed question](../../../book/arnolds-problems.pdf#page=65) and [all-real qualification](../../../book/arnolds-problems.pdf#page=437) in degree five. It does not settle arbitrary odd degrees.

## Example

All terminating decimals below are exact. Put
\[
 \epsilon=10^{-8},\quad s=0.73350954/0.35,\qquad
 a=\epsilon^3/s,\quad b=\epsilon^5/s^2.
\]
Define
\[
\begin{aligned}
 p(X)&=-X((X-1)^2+0.026),\\
 q'(X)&=2.61567655-8.18438995X+8.02702120X^2\\
 &\qquad -1.72731065X^3-0.73350954X^4,\quad q(0)=0,\\
 G(X,Y)&=Y^3/3+p(X)Y+q(X).
\end{aligned}
\]
Take coefficient lists in ascending order, with common denominator $D=169148900$,
\[
\begin{aligned}
 DA&=(123238620,1456736600,1479552695),\\
 DB&=(64761116,1456736600,13794102582,
 2107455173,4657688,-11840423).
\end{aligned}
\]
Use the polynomial
\[
 f(x,y)=b^3G(x/a,y/b)+
 \sum_{i=0}^2 A_i x^i y^{4-i}+
 \sum_{i=0}^4 B_i x^i y^{5-i}.
\]
The second sum deliberately stops at four. The term $B_5 x^5$ already occurs in the scaled $G$. Directly substituting the definitions gives $b^3/a^5=1/s$, so the coefficient is exactly $-0.07$. In the notation of the manuscript this example uses $\kappa=1/s$ and its perturbation parameter is $\kappa\epsilon$.

## Finite proof

From the repository root, run the [rational certificate](../experiments/00-eight.py) with standard Python 3.

~~~sh
python3 work/1983-5/experiments/00-eight.py
~~~

The first eight centers in the script are given in variables $(X,Y)$ for $b^{-3} f(aX,bY)$. The remaining eight are in physical coordinates for $f$. Each listed integer pair is divided by $10^{27}$. Each square has radius $\rho=10^{-21}$ in its own chart for the maximum norm. The first eight boxes were suggested by the two square-root branches of $G_Y=0$. The other eight used the four prescribed points and four further roots of $B'^2-4AA'B'+5B(A')^2$ in the outer calculation. Newton refinement supplied the integer pairs. No numerical optimizer or root solver is required for verification.

For the polynomial $g$ in the indicated chart and box center $z$ the script inverts $H=D^2g(z)$ over the rationals and checks the contraction estimate
\[
 \|H^{-1}\nabla g(z)\|_\infty+
 \rho\sup_{\|w-z\|_\infty\le\rho}
   \|I-H^{-1}D^2g(w)\|_\infty < 10^{-6}\rho .
\]
Specifically for every monomial $cX^iY^j$ in each Hessian entry its change is bounded by
\[
 |c|\left((|z_1|+\rho)^i(|z_2|+\rho)^j-|z_1|^i|z_2|^j\right)
\]
by binomial expansion. Sum these bounds entrywise and take the maximum absolute row sum after multiplication by the entrywise absolute inverse. The resulting bound is valid throughout the square.

Therefore $w\mapsto w-H^{-1}\nabla g(w)$ contracts each box into itself. There is one critical point in each box. The Hessian is nonsingular throughout and has constant inertia. Positive rescaling and invertible linear changes preserve this classification. At the centers the tests give negative definite Hessians at numbers 1, 3, 5, 7, 9, 10, 11 and 12, and indefinite Hessians at the other eight. The script converts all boxes to physical coordinates and checks separation for every pair. A common factor of the partials cannot contain a transversal intersection. Removing a common factor would leave at most nine transversal intersections by Bézout. Thus there is no such factor and the sixteen simple real critical points exhaust the complex count.

## Upper bound

For any finite list of distinct strict maxima choose disjoint small closed disks with boundary values strictly lower than the corresponding central values. An isolated local maximum is strict on a sufficiently small neighborhood, since a nearby point of equal value within that neighborhood would itself be a local maximum. Small coefficient perturbations retain an interior maximum in each disk. Make the leading binary quintic square-free over the complex numbers, then add a small generic linear function so all critical points are nondegenerate. The partials then have no common point at infinity by Euler's homogeneous formula. In particular they have no common component and at most sixteen intersections.

If $k$ is the number of real projective zeros of the leading quintic, then $k\ge1$ by oddness. On a large circle the gradient has degree $1-k$. Indeed in the radial and angular frame the leading vector has components $5H(\theta),H'(\theta)$ for the leading restriction $H$ to the unit circle. Its crossings of the positive vertical ray occur at the $k$ increasing zeros, each with negative orientation. The rotating frame adds one. Thus the number of extrema minus saddles is nonpositive. The total number of extrema, and hence the number of retained maxima, is at most eight. The same index computation forces $k=1$ for the displayed example.
