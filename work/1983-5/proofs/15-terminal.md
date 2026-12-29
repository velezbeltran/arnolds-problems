# [1983-5](../../../catalog/1983/1983-5.json) · Relaxing the final height

29 December 2026. Candidate improvement of [11-arbitrary](11-arbitrary.md), using its projection data at any fixed depth. The unrestricted signs of the target's maxima give
$$
 T_0=1,\quad T_1=T_2=1/2,\qquad T_n=\sum_{j=1}^n D_j T_{n-j}\quad(n\ge3).
$$
Here $D$ uses the same fixed-depth projection guarantees. Thus in the limit over depths, since $C_2=1$,
$$
 \sum_{n\ge0}T_n z^n=\frac{1+z^2/8}{1-D(z)}.
$$

In dimension $n$ and every sufficiently large degree $d$, require an optimized polynomial with nonzero constant term, $(d-1)^n$ real Morse stationary points of nonzero value, and at least $T_n d^n-O_n(d^{n-1})$ maxima, where the error may also depend on depth. Require the full stationary count with nonzero values in each chart of the top form obtained by keeping a contiguous interval of variables and setting either endpoint to 1. A single variable just requires nonvanishing. On **initial** intervals ending in the coordinate set to 1 require also the corresponding lower bound for maxima in the free dimension. No stationary-value sign, projection or power requirements remain. Dimension one follows by interlacing. In dimension two take [15-split](15-split.md) with all roots of the binary top finite and nonzero by a linear change. Both endpoint charts then have the required counts by interlacing. A tiny constant change ensures nonzero affine values.

## Degree raising

Suppose $P$ is such an optimized polynomial of degree $d$ in $n-1$ variables. Take $J$ the homogenization in the last coordinate of
$$
 P(x_1-C_1,\ldots,x_{n-1}-C_{n-1})
$$
with $C_1,\ldots,C_{n-1}$ sufficiently large positive in that order. Then $J$ has the desired endpoint charts. Intervals not reaching the last coordinate use the top of $P$. The last-coordinate chart on the full interval is just the translated $P$.

For a suffix beginning at $i$, consider before the shifts from $i$ onward the polynomial
$$
 P(-C_1,\ldots,-C_{i-1},x_i,\ldots,x_{n-1}).
$$
It has the full stationary count with nonzero values. For $i=1$ this is given. For $i>1$ scale the remaining variables by $-C_{i-1}$ and divide values by $(-C_{i-1})^d$. The limit uses the endpoint chart of the top of $P$ on variables $i-1,\ldots,n-1$ with the **first** variable 1. This includes the zero-dimensional case. Later shifts are translations so the last-coordinate chart of this suffix follows.

For $i<n$ also divide the translated polynomial by $x_i^d$. The stationary points just obtained persist under this weighting for $C_i$ large since in the old affine variables the factor $C_i^d/(x_i+C_i)^d$ tends smoothly to 1 on compact sets. Later translations are immaterial. Projective inversion gives precisely the remaining chart of $J$ with $x_i=1$, up to a harmless constant or local sign. This is why no weighted tests are needed on the optimized input itself.

Given an old degree-$(d-1)$ polynomial with full stationary count and the last-coordinate charts on initial intervals of its top (only stationary counts and nonzero values needed), use the anisotropic degree shift of [15-two-sided](15-two-sided.md) with this $J$. Its ordinary stationary calculation uses exactly these old charts and the first-coordinate charts on suffixes of $J$. The new top is $J$ up to positive dilations and factor. Hence the old maxima persist with all the required new chart guarantees.

## Nested step

For $n\ge3$ let $e=2m$ be the largest even degree strictly below $d$. Take $Q$ in degree $m$ in dimension $n$ with the full projection data of 11-arbitrary. Take an optimized $P$ in degree $e$ in dimension $n-1$. Use precisely the nested step there, with $\delta_i=\lambda^{n-i}$,
$$
 F=-Q^2+\tau P(x_1/\delta_1,\ldots,x_{n-1}/\delta_{n-1}).
$$
Use its stationary proof with power zero on the whole affine space and the initial intervals with last coordinate 1 on the top. On these spaces the $P$ factors needed are only the full polynomial and the top charts on **initial** intervals with last variable 1. Nonvanishing suffices instead of axis positivity. Thus all full stationary counts hold with nonzero values, including the point charts on the axis of $Q$.

In the affine count, for a solved coordinate with $j>1$ remaining variables including itself the limiting height is $b^e E(V)$, where $b$ is the nonzero projected coordinate on the selected suffix of $Q$, and $E$ the specified chart of $P$ in $n-j$ free variables. At each maximum of $E$ use the definite projected points whose $b b''$ has sign opposite to the sign of that maximum value. Either sign has at least $C_j m^j/2-O_n(m^{j-1})$ representatives. Hence these maxima supply $D_j T_{n-j}$ after division by $e^n$ to leading order. For $j=1$ use every inverse root and every maximum of $P$, giving $T_{n-1}/2$. Normal elimination adds a negative direction throughout.

Apply the degree raising just described once or twice to reach degree $d$, each time using an optimized polynomial of the new degree in dimension $n-1$. Adjust the affine constant slightly if needed. The shifts cost only lower-order terms. This proves the induction.
