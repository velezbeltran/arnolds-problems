# [1983-5](../../../catalog/1983/1983-5.json) · Four-coordinate iteration

29 December 2026. Candidate application of [14-axis](14-axis.md), [14-iteration](14-iteration.md) and [11-ordinary](11-ordinary.md).

For every contiguous interval of $k$ free variables of a homogenized block, set the next variable one and all others zero. Require all stationary and first projection counts with nonzero values and regularity as in 14-iteration. Use $A_k,D_k$ for positive maxima and negative minima, $c_k,d_k$ for negative and positive definite numerator fractions, balanced by sign of value times height Hessian. Put $C_k=c_k+d_k$ and $A_0=1,A_1=D_1=1/2$.

For degree-$a$ four-block $Q$, take the degree-$m=2a$ ternary height $B$ of 14-axis with all four homogeneous pure powers positive. Denote its signed guarantees by bars. Put
$$
 R=-Q^2+\tau B(x_1/\delta_1,x_2/\delta_2,x_3/\delta_3,x_5).
$$
Choose $\delta_3,\delta_2,\delta_1,\tau$ successively small. On a length-$k$ chart group the points on $Q=0$ by the first free coordinate remaining nonzero, at position $l$ in the chart. Write $j=k-l+1$. At a projection of that suffix solve for the coordinate over the preceding variables and later variables $u$. With the preceding variables zero this gives $b(u)$ of nonzero Morse value, or a nonzero scalar if $j=1$. For solved index $i\le3$ use preceding free variables $x_h=\delta_h V_h/\delta_i$ and multiply the height by $\delta_i^m$. For solved index four use $x_h=\delta_h V_h$.

The limiting height is $b^m E(V/b)$ where $E$ is the length-$(l-1)$ chart of $B$ with the solved position set to one, a positive constant for $l=1$. For solved index four use $b=1$ here since the affine coordinate is one. In variables $V/b,u$ a positive maximum of $E$ acquires matching curvature when $bb''$ is negative definite. Normal elimination gives one extra negative direction. Off the surface matched extrema give negative minima. Therefore
$$
 A'_k=\bar A_{k-1}/2+\sum_{j=2}^k 2^{-j-1} C_j \bar A_{k-j},\quad D'_k=2^{-k}(A_k+D_k).
$$

On $R=0$ each full projection ($l=1$) lifts twice by axis positivity, retaining the signed type with opposite numerator signs. For $l>1$ use $B=Q=0$. On $E=0$ let $v$ be the nonzero projected coordinate, a Morse function on the local graph or a simple scalar in dimension one. The height on the intersection up to positive scale is $b(u)v$, with Hessian blocks $b v''$ and $v b''$. The regular lift adds curvature sign $b/E_1$ by the square substitution of 14-iteration since $b^{1-m}$ has sign of $b$. Thus the numerator on $E$ must be negative when that Hessian is present, and $\operatorname{sgn}(bb'')$ must match $\operatorname{sgn}(v/E_1)$ for $j>1$. The latter sign is balanced by the projected data of $E$ or root alternation. The new numerator is negative and signed heights split evenly. With $\bar c_1=1$ we get for $k\ge2$
$$
 d'_k=2^{-k} C_k,\quad c'_k=d'_k+\bar c_{k-1}/2+\sum_{j=2}^{k-1} 2^{-j-1} C_j\bar c_{k-j}.
$$
The stationary and polar counts are
$$
 (a-1)^k+\sum_{j=1}^k a(a-1)^{j-1}(m-1)^{k-j}=(m-1)^k,\quad
 2a(a-1)^{k-1}+\sum_{j=1}^{k-1}a(a-1)^{j-1}m(m-1)^{k-j-1}=m(m-1)^{k-1}.
$$
All limits are smooth locally, with separate neighborhoods by the first nonzero coordinate and then the selected chart points.

Use $\bar A_2=3/8,\bar D_2=1/8,\bar c_2=3/4,\bar d_2=1/4$ on both two-dimensional charts of $B$. These use 14-block and the distant section of 11-block (positive interlacing and crossing maxima, negative chamber minima). Use $\bar A_3=7/24,\bar D_3=1/48,\bar c_3=1/2,\bar d_3=0$ as in 14-iteration. Degree transfers cost lower-order errors. Start with unsigned seeds from [15-two-sided](15-two-sided.md), subject to that argument. The triangular recurrences contract on old terms. Their limits are
$$
\begin{array}{c|cccc}
 k&A_k&D_k&c_k&d_k\\ \hline
 2&3/8&1/8&3/4&1/4\\
 3&7/24&1/24&7/12&1/12\\
 4&611/2688&611/40320&185/448&37/1344
\end{array}
$$
Indeed $C_4=(1/4+3/32+1/24)8/7=37/84$ and $A_4=7/48+3/64+1/48+C_4/32$.

Use four-blocks in 11-ordinary with the corresponding shorter final block, translating only the last coordinate to put the leftmost final root at zero. Let $S_k$ denote the proper-test sum and $X_r,Y_r$ its negative and positive suffix contributions for $k=4r$. Across both signs a partial end of length $j=0,1,2,3$ contributes negative and positive ordinary fractions $(u_j,v_j)$ equal to $(1,1),(1/2,1/2),(3/8,1/8),(7/24,1/24)$ in the limit. Thus
$$
 S_{4r}=X_r+Y_r,\quad S_{4r+1}=3(X_r+Y_r)/4,\quad
 S_{4r+2}=(19X_r+17Y_r)/32,\quad S_{4r+3}=(15X_r+13Y_r)/32
$$
for $r\ge1$. Indeed a partial ending adds $S_{k-1}/2$, also $S_{k-2}/8$ if $j\ge2$, also $S_{k-3}/24$ if $j=3$, plus $2^{-j}(u_j X_r+v_jY_r)$. Start with $X_0=Y_0=0,S_0=1$. At the next full block the numerator matching rule gives
$$
\begin{aligned}
 X_{r+1}&=S_{4r+3}/4+3S_{4r+2}/32+7S_{4r+1}/192+c_4S_{4r}/32+A_4X_r/16,\\
 Y_{r+1}&=S_{4r+3}/4+ S_{4r+2}/32+ S_{4r+1}/192+d_4S_{4r}/32+D_4Y_r/16 .
\end{aligned}
$$
Hence the matrix for $r\ge1$ is
$$
 \begin{pmatrix}
 611/2688&2747/14336\\
 6043/43008&19979/161280
 \end{pmatrix}.
$$
Its Perron root to power $1/4$ is about $0.767856788$. The identity coefficient is at least $S_{n-2}/8$. For each fixed iteration the degree gaps are bounded, so an arbitrarily small increase of degree preserves the unrestricted count to leading order. Take suprema for fixed $n$ before the limit in dimension.
