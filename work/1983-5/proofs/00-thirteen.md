# [1983-5](../../../catalog/1983/1983-5.json) · A fixed rational quartic with thirteen maxima

**29 December 2026. Candidate lower bound, checked by exact signs.** Take the two-reflection [construction](15-thirteen.md) with no limiting parameters. The [verifier](../experiments/00-thirteen.py) uses the standard Python library. With $U=u^2-1/100$, $S=(u-1)^2/2-1/8$ and $T=-(u-4)^4/4+(u-4)^2/2$ the quartic is

$$
F(u,v,z)=-(z^2+v^2-U)^2-10^{-3}(v^2-S)^2+10^{-7}T(u).
$$

Put $\tau=10^{-3},\ \eta=10^{-7},\ D=U-S,\ W=U+\tau S$. For a nonzero coordinate $v$ or $z$ use its square as a local smooth coordinate. In the two square coordinates the Hessian is constant and negative definite, with determinant $4\tau$ and negative trace. The active subset contributes one negative direction per active square. Inactive coordinates have zero mixed entries, by evenness. Solve the active equations, then differentiate the reduced quartic in $u$. Its second derivative is the Schur complement of the active block, by differentiating the stationary equations.

| Nonzero coordinates | Active squares | Reduced quartic | Inactive Hessian entries divided by four |
| --- | --- | --- | --- |
| $v,z$ | $S,D$ | $\eta T$ | — |
| $z$ | $U$ | $\eta T-\tau S^2$ | $\tau S$ |
| $v$ | $W/(1+\tau)$ | $\eta T-\tau D^2/(1+\tau)$ | $\tau D/(1+\tau)$ |
| Neither | — | $\eta T-U^2-\tau S^2$ | $W,U$ |

Here are three disjoint open root intervals for each derivative, in increasing order. They also give a short hand check independent of the implementation.

| Nonzero | First | Second | Third | Indices in order | Copies per root |
| --- | --- | --- | --- | --- | --- |
| $v,z$ | $(2,7/2)$ | $(7/2,9/2)$ | $(9/2,6)$ | $3,2,3$ | 4 |
| $z$ | $(65/128,33/64)$ | $(3/4,5/4)$ | $(769/512,193/128)$ | $3,2,2$ | 2 |
| $v$ | $(-149/64,-37/16)$ | $(-2,-1)$ | $(339/1024,85/256)$ | $3,2,2$ | 2 |
| Neither | $(-7/80,-1/20)$ | $(-1/20,1/20)$ | $(13/128,17/160)$ | $3,2,1$ | 1 |

At the endpoints of the three intervals the signs of the cubic are respectively $+,-$, $-,+$ and $+,-$. Therefore these are all its roots, each simple. The range of a quadratic on any closed interval is obtained from the ends and its vertex if present. This verifies positivity of all active squares and gives the inactive Hessian signs $-,-,+$ for both singly active rows and for each unused coordinate of the axis row. With the sign of the reduced second derivative this gives the table. Every choice of square roots is real and distinct. The four cases exhaust the critical equations even over the complex numbers. The Morse index counts in order $0,1,2,3$ are $0,1,13,13$.

The test does not settle whether a quartic with no such symmetries can have fourteen strict maxima.
