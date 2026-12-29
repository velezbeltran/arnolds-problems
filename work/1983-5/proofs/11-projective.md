# [1983-5](../../../catalog/1983/1983-5.json) · Projective inversion keeps the full dimension

**Candidate proof, 29 December 2026.** This uses the auxiliary maps and the transfer lemma of [15-graphs](15-graphs.md), replacing the base and sign analysis. It supersedes the odd-degree estimate in [11-weighted](11-weighted.md). For every fixed $n\ge2$ and either parity we get
$$
 M_n^{\rm real}(d)
 \ \ge\ \bigl[\tfrac12(3/4)^{n-1}+2^{-n-1}\bigr]d^n-O_n(d^{n-1}).
$$
This strengthens the odd estimate only. No claim is made that this is optimal in high dimensions. The dedicated ternary estimate in [the paper](../paper.tex) is stronger in dimension three.

## Working only with weighted tests

Let $e=2m\ge4$ be even. In dimension $N$ construct $P_N$ of degree at most $e$ with $P_N(0)\ne0$. Use the **weighted tests only** of 15-graphs. Fix $s$ coordinates at zero, $0\le s<N$, let the next $k$ be free $x'$, and take for the remaining coordinates a smooth map $\psi(x',u)$ on a neighborhood of zero with arbitrary finitely many auxiliary parameters $u$. If the tail is nonempty, $u\mapsto\psi_1(0,u)$ has a Morse point at zero with value $a\ne0$. No tail means no parameters. The test function is
$$
 P_N(0,\ldots,0,x',\psi(x',u))/x_{s+1}^e .
$$
Require $(e-1)^k$ selected Morse points with nonzero denominator on any prescribed sufficiently small neighborhood; any finite list of these tests is allowed. In particular use all the no-tail tests. The case $s=0,k=N$ is called the identity test here, although it too has the denominator.

On the identity test we keep track of maxima, recording their guaranteed leading coefficient $T_N$ after division by $e^N$. Also count maxima on proper tests with $s=0$, $a>0$ and $\operatorname{Hess}_u\psi_1(0,0)$ positive or negative definite (sign $+$ or $-$). With no parameters both signs are available. Write $B_k^\pm$ for their leading lower coefficients after division by $e^k$. All estimates below allow $O_N(e^{k-1})$ errors in counts, uniform in the finite lists; the scale choices can depend arbitrarily on the data. No maximum counts are needed on the other tests.

## The inverted plane seed

Let $W(v,w)$ be a fully split example of [the paper](../paper.tex) of degree $e$ with $(e-1)^2$ real Morse points including $\binom{e-1}2$ maxima. By a linear change arrange its homogeneous top $U$ to satisfy
$$
 U(1,0)<0,\qquad U(0,1)\ne0,\qquad U_w(1,0)\ne0.
$$
Indeed choose the first direction in a negative sector, then a transverse one avoiding the finite exceptional lines. Replace $W$ by a translate so that its line $w=0$ comes from a sufficiently large **positive** $w$. There are $e-1$ simple roots of $W_v(v,0)$ since the restrictions, rescaled, tend to $U(v,1)$ with $e$ simple real roots. Their critical values are nonzero, and $W_w$ there is nonzero of matching sign by the homogeneous limit and Euler's identity. All the maxima have positive values. Arrange by the translation in $v$ that the leftmost stationary point is at $v=0$; it is a maximum. The line misses all the full critical points of $W$.

Define the polynomial $P(x,y)=x^e W(y/x,1/x)$ by expansion and put $P_2(x,y)=P(T^3x,Ty)$, with $T$ arbitrarily large. Then $P_2(0,0)=U(0,1)\ne0$.
The weighted identity is $T^{3e}W(y/(T^2 x),1/(T^3x))$, a scaled copy in smooth local coordinates, giving the full count with $T_2=1/2$ near zero. At $s=1,k=1$ it is $T^e U(1,1/(Ty))$, with all $e-1$ simple real stationary points again approaching zero by interlacing and $U_w(1,0)\ne0$. For $s=1,k=0$, after dividing by $T^e$, the first term after the constant is $T^{-1} U_w(1,0)/\psi_1$, giving the required Morse point.

For $s=0$ divide the weighted test by $T^{3e}$, and write $b=W_w(0,0)>0$, $c=W_{vv}(0,0)/2<0$. With $k=0$ this gives
$$
 W(0,0)+T^{-3} b/\psi_1+O(T^{-4})
$$
since $W_v(0,0)=0$. The Morse point continues and is a maximum on positive tests. For $k=1$ let $y=\psi_1(x,u)$. For each nonzero stationary abscissa $r$ of $W(v,0)$ solve $x=T^{-2}\psi_1(x,u)/v$ smoothly near $v=r$. The expression becomes
$$
 W(v,0)+T^{-1} v W_w(v,0)/\psi_1(0,u)+O(T^{-2}).
$$
Eliminate $v$ by its stationary equation near $r$. The remaining first correction yields a Morse point and, on positive tests, a maximum whenever $r$ gives a maximum, since $r>0$ and $W_w(r,0)>0$ then. The branch $r=0$ uses $x=T^{-1}z$. The expansion is
$$
 W(0,0)+T^{-2}(c\psi_1(0,u)^2/z^2+b/z)+O(T^{-3}).
$$
The bracket has a Morse point at $u=0,z=-2ca^2/b\ne0$ with separate invertible Hessian blocks. All expansions hold smoothly on neighborhoods of the indicated points. Thus we may take $B_0^+=1$, $B_0^-=0$, $B_1^+=1/2$, $B_1^-=0$ at this stage.

## The graph step and signs

Use exactly the weighted-test induction from 15-graphs in dimensions $N>2$. For clarity, its polynomial is
$$
 R=1+\sum_i A_i p(x_i/\delta_i),\qquad p(v)=\prod_{j=0}^{m-1}(v-j),
 \qquad P_N=-R^2+\tau P_{N-1}.
$$
Here $P_{N-1}$ omits the last coordinate. Use successively large $A_i>0$ then small $\delta_i>0$ in descending order of $i$, then construct $P_{N-1}$ on the induced finite tests before choosing positive $\tau$ small. The points off and on $R=0$ give
$$
 (m-1)^k+\sum_{l=1}^k m(m-1)^{k-l}(e-1)^{l-1}=(e-1)^k
$$
Morse points on each test. The graph proof only requires weighted tests at the previous step. In fact on $R=0$ solving for the $l$th free coordinate passes the first $l-1$ free coordinates through unchanged. If $l=1$, the denominator becomes the new first tail raised to $e$, exactly the previous weighted test. In the exceptional case $s=N-1,k=l=1$ there is just a point, which requires no previous test. No identity point of the old dimension has to be kept outside the chosen neighborhoods. The leading term at the origin $-1$ ensures $P_N(0)\ne0$.

The change from the ordinary count concerns only the input signs. For $s=k=0$, after division by the denominator and a positive scale the first variation of $-R^2$ is a positive multiple of $1/\psi_1$, since the coefficient of $v^{m-1}$ in $p$ is negative. Thus $B_0^+=1$, $B_0^-=0$.
For a signed test with $k\ge1$, the first tail is positive at the test center. In the construction of the branches with $l$th free variable solved, choose the later $k-l$ critical abscissae of $p$ at which $p''$ has the prescribed sign. There are at least $(m/2-1)^{k-l}$ choices; the Hessian of the remaining function $R_{>l}$ of 15-graphs is definite with this sign because the old first tail is positive. At least $m/2-1$ inverse branches of each derivative sign are close to nonzero positive roots of $p$. Along them the new first tail is positive with Hessian sign obtained by multiplying by $-\operatorname{sign}p'$. Thus, for each old sign, at least $(m/2-1)^{k-l+1}$ induced tests of each new sign are available. Each gets one additional negative normal direction for $P_N/x_1^e$. For the identity with $l<N$ either sign can be chosen for the later block, doubling these counts, while $l=N$ lifts all $m$ copies of the previous identity.

It follows that $S_k=B_k^++B_k^-$ has $S_0=1$ and
$$
 S_k=2\sum_{j=1}^k4^{-j} S_{k-j}
     =\tfrac12(3/4)^{k-1}\quad(k\ge1).
$$
The base case $k=1$ agrees. Hence
$$
 T_N=\tfrac12 T_{N-1}+2\sum_{j=2}^N4^{-j} S_{N-j}
     = S_N+2^{-N-1}
$$
for $N\ge3$ since $T_2-S_2=1/8$.

## Passing to the actual polynomial

Use the no-tail tests with all initial strings of zero coordinates. If necessary add a tiny constant to $P_n$ to make every selected weighted critical value nonzero: the derivative of the continued value with respect to the added constant is the reciprocal weight at the unperturbed point. Set
$$
 W_n(y_1,\ldots,y_n)=y_1^e P_n(1/y_1,y_2/y_1,\ldots,y_n/y_1).
$$
This is an ordinary polynomial by expansion and has the identity count by local coordinate change. The top form of $W_n$ is $y_1^eP_n(0,y_2/y_1,\ldots,y_n/y_1)$. Restrict it to $y_2=\cdots=y_s=0$, then take the chart $y_{s+1}=1$ for $1\le s<n$. In that chart the selected stationary points are exactly the lifts of the corresponding weighted test with $s$ initial zero coordinates and no tail, using $x_{s+1}=1/y_1$ and $x_j=y_j/y_1$ thereafter. Thus each has the required $(e-1)^{n-s}$ Morse points with nonzero values. The last line uses $P_n(0)\ne0$. These are precisely the hypotheses of the transfer lemma in 15-graphs, in the **original dimension** $n$. It gives the same lower coefficient $T_n$ also in degree $e+1$ under full reality, which proves the assertion.


