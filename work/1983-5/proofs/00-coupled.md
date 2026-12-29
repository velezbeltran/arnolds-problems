# [1983-5](../../../catalog/1983/1983-5.json) · The dimension estimate with the rank-three gain

29 December 2026 UTC. **Candidate refinement.** Assume the geometric recurrence of [11-coupling](11-coupling.md), with the gain $g=(4+\sqrt2)/1152$ from [14-diagonal](14-diagonal.md) and [15-triangle](15-triangle.md). We refine the [estimate for zero gain](00-ratios.md). This calculation concerns the leading coefficients for each fixed dimension. No estimate here is uniform in the dimension for the necessary degree, or a claim of optimality for the original problem.

For $n\ge2$ the ratios $T_{n+1}/T_n$ increase strictly to $\gamma$. In particular
$$
             T_n>K\gamma^n,\qquad K>0.681570619922.
$$
This gives the same explicit leading constant in front of $\gamma^n$ for every $n\ge2$, with no further asymptotic loss. The constant cannot be improved for this particular sequence. A stronger estimate valid at every $n\ge0$ is
$$
       |T_n-K\gamma^n-L\eta^n|\le 1000\cdot6^{-n}.
$$

| Quantity | Strict lower bound | Strict upper bound |
|---|---:|---:|
| $\gamma$ | .808143246438719 | .808143246438720 |
| $K$ | .681570619922 | .681570619923 |
| $\eta$ | .255323243676556 | .255323243676558 |
| $L$ | .180842455317 | .180842455318 |

## Continuing through two poles

For $D(z)=\sum d_n z^n$ take $d_0=0$, $d_1=1/2$. The equations giving $T_3=35/96+g/6$ are
$$
 D(2z)=D(z)+\frac{(1+z^2/8)D(z)+gz^3}{1-D(z)},\qquad
 T(z)=\frac{1+z^2/8}{1-D(z)}.
$$
For $b_n=2^n d_n$ the first one gives
$$
 (2^n-2)b_n=\sum_{j=1}^{n-1}(2^j-1)b_j b_{n-j}+\tfrac12 b_{n-2}+8g\,\mathbf{1}_{n=3}
 \quad(n\ge2).
$$
Induction gives $0<b_n\le1$ for $n\ge1$, since the weights in the sum add up to $2^n-2-(n-1)$ and $8g<.04$. In particular put
$$
 U=D(z/4),\quad S=1-U,\quad P=U(2+z^2/128-U)+gz^3/64.
$$
These are analytic for $|z|<8$. Two substitutions give the meromorphic representation
$$
 G=(S-P)^2-(1+z^2/32)PS-g(z^3/8)S^2,\qquad
 N=(1+z^2/8)S(S-P),\qquad T=N/G.
$$

The [integer and rational calculation](../experiments/00-coupled.py) certifies that $G$ has exactly two zeros in $|z|<6$, with $|G|>1/2$ on the circle. Here are details to verify the reduction to finite tests.

1. Put $z=6x$. Use the first 160 positive-index terms of $U$ to form a polynomial $p(x)$. Enclose $b_n$ recursively in units of $2^{-200}$ by rounding the positive recursion outward. For $B=2^{200}$, the code takes $H=\lfloor gB\rfloor$ by an integer square root and checks the two strict endpoint inequalities by squaring. It uses $H/B$ in the lower recursion, $(H+1)/B$ in the upper. Multiply the lower endpoints by $(3/4)^n$ and round down at the same scale. The sum of all rounding widths plus $4(3/4)^{161}$ is below $10^{-14}$, bounding $|p-U|$ on the closed disk. The code uses the stronger derivative tail bound $\sum_{j>160}j(3/4)^j$.
2. Write $g_0$ for $G$ with $p$ in place of $U$ and $H/B$ in place of $g$. For both inputs $|U|\le3$, $|S|\le4$, $|P|\le16$. The error in $P$ is below $9\cdot10^{-14}$, so $|G-g_0|<10^{-10}$ throughout. Form $g_{i+1}(x^2)=g_i(x)g_i(-x)$ twice. The coefficient absolute sums of $g_0,g_1$ are below 20 and 142. In $g_2$ the absolute coefficient of degree two exceeds the remaining absolute sum by more than 1480. Rouché's theorem gives exactly two zeros counted with multiplicity in the unit disk. Each operation squares the roots, preserving the count. On the circle $|g_0|>1480/(20\cdot142)>.52$, by the same products. Another application of Rouché gives the claim for $G$.
3. The two reciprocal intervals in the table give opposite signs of $G$ at the endpoints of each corresponding $z$ interval. Thus each root is positive and simple. At each root $r$ set $A=-N(r)/(rG'(r))$. The same script encloses these two values $K,L$ directly on the respective intervals. It uses Horner iteration for $U$ and its derivative, with variable $v=z/8<1/2$ and bounds $2^{-160}$ and $(2\cdot160+4)2^{-160}$ for the respective tails before changing derivative variable. In particular neither pole cancels.

On $|z|=6$, $|T|<2(1+36/8)\cdot4\cdot20=880$. Both subtracted terms $A/(1-z/r)$ have absolute value below 2 there, by the table. The remainder is analytic on the closed disk and Cauchy's estimate gives the asserted coefficient bound.

## Consecutive ratios

For $M_n=K\gamma^n+L\eta^n$,
$$
 M_n M_{n+2}-M_{n+1}^2=KL(\gamma-\eta)^2(\gamma\eta)^n
 > .03(\gamma\eta)^n.
$$
For $n\ge32$ replacing $M$ by $T$ changes this expression by at most $4000(\gamma/6)^n$. Indeed $|M_{n+j}|\le\gamma^n$ for $j\ge0$. The linear terms cost at most $1000(1+1/6)^2(\gamma/6)^n$, and the two quadratic terms at most $2\cdot10^6\,6^{-2n-2}$. The sign survives since $6\eta>3/2$ and $.03(3/2)^{32}>4000$. For $2\le n\le31$ the script checks strict positivity by propagating the outward bounds for $b_j$ using $2^n T_n=\sum_{j=1}^n b_j 2^{n-j}T_{n-j}+\tfrac12\mathbf{1}_{n=2}$ for $n\ge1$. It multiplies the lower bounds on either side of the central index and compares with the square of the central upper bound. Thus the ratios approach their limit strictly from below. The normalized sequence $T_n/\gamma^n$ decreases strictly to $K$ starting at $n=2$. The index restriction matters since $T_1=T_2=1/2$.

Run from the repository root with Python 3.10 or later and assertions enabled.

~~~sh
python3 work/1983-5/experiments/00-coupled.py
~~~
