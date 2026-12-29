# [1983-5](../../../catalog/1983/1983-5.json) · Plane seed for weighted graph tests

**Candidate proof, 29 December 2026.** This strengthens the odd transfer of [15-graphs](15-graphs.md), conditional on the graph and transfer arguments there. In the even-degree induction including weighted tests we can start with the plane base of leading coefficient $1/2$. This yields
$$
 M_n^{\rm real}(d)\ \ge\
 \left(\tfrac14(3/4)^{n-2}+2^{-n-1}\right)d^n-O_n(d^{n-1})
$$
for odd $d$ tending to infinity with $n\ge3$ fixed. Here we use the sphere-of-directions transfer exactly as in 15-graphs, with $N=n-1$ even-degree variables. The base improvement is small but applies without any change to that induction. This concerns a lower bound only.

## Choosing the fully split layers

Denote the **even** plane degree by $e\ge4$, and write
$$
 P(x,y)=\sum_{k=0}^e \epsilon^{k^2} F_k(x,y),\qquad A_k(t)=F_k(1,t).
$$
Take $F_0=1$ and choose fully split real binary forms $F_k$ of degree $k$ with simple roots, with all $A_k$ of full degree and no common roots of consecutive forms. We require the following for sufficiently small $\epsilon>0$:

* $P$ has $(e-1)^2$ real Morse points including $\binom{e-1}2$ maxima.
* $P(x,y)/x^e$ has $(e-1)^2$ real Morse points at $x\ne0$.
* $P(0,y)/y^e$ has $e-1$ real Morse points at $y\ne0$.

For the first two counts, each pair of adjacent degrees $1\le k< e$ has a chart $x=\epsilon^{-2k-1}r,\ y=xt$. After division by a positive constant, the limiting ordinary and reciprocal functions are
$$
 r^k(A_k+r A_{k+1}),\qquad r^{k-e}(A_k+r A_{k+1}).
$$
Write $A=A_k,\ B=A_{k+1}$. For the ordinary function away from $rAB=0$ eliminate $r$ as in the paper. It suffices to have $2k-1$ simple ordinary stationary directions of $(-1)^k A^{k+1}/B^k$ and $k-1$ positive peaks among them, with all others saddles after lifting. For $k\le e-2$ elimination for the reciprocal gives $r=-(e-k)A/((e-k-1)B)$ with nonzero second derivative. The required angular stationary points are those of $A^q/B^{q+1}$, $q=e-k-1$, since the radial value is proportional to its inverse. The derivative numerator $qA' B-(q+1)AB'$ has degree exactly $2k$ with no zeros on the divisors. Finding $2k-1$ distinct real zeros by comparisons suffices: each forced local extremum has odd derivative multiplicity, and the one remaining degree gives another simple real zero. For $k=e-1$ the limiting reciprocal function $A/r+B$ gives instead $e-1$ saddle points by $A=0,\ r=-A'/B'$, provided $B'$ is nonzero at every root of $A$.

When $k$ is odd, prescribe $B$ with negative leading coefficient. Place the roots of $A$ to the left of all those of $B$, using an affine contraction of all the earlier forms. This coordinate change preserves both ordinary and weighted full counts on those layers. Gaps between consecutive $A$ roots give $k-1$ positive ordinary peaks; those between consecutive $B$ roots give $k$ stationary points by divergence with unchanged sign at both ends. For the reciprocal all these same gaps force a stationary point by taking absolute values. The nonvanishing condition on $B'$ when $k=e-1$ follows by interlacing. In particular we can prescribe any required even-degree split $B$ with negative leading coefficient.

When $k=2s$ use the cluster word of [14-shell](../attempts/14-shell.md). In a temporary real chart take the roots from left to right as
$$
 D_1=A B B B A,\qquad D_h=D_{h-1}\ (A B B)\ A,\qquad D_s\text{ the full word}.
$$
Choose $A$ positive outside the word. Each of its $s$ negative gaps contains $B$ roots, giving $s+1$ negative ordinary peaks between consecutive poles. The exterior positive gap gives a peak. In $D_h$ for $2\le h\le s$, shrink $D_{h-1}$ into $[0,\delta]$, the parenthesis into $[1,1+\delta]$ and put the last root at 2 in local coordinates. At $2\delta$ and $1-\delta$ the ordinary ratio grows with negative exponents
$$
 (k+1)(2h-2)-k(2h-1)=2h-2-k,\qquad (k+1)-2k,
$$
respectively, whereas the middle value stays bounded. The same holds for the absolute reciprocal angular expression $|A^q/B^{q+1}|$ since both clusters have one more $B$ than $A$. Work from the largest cluster down, fixing each separation before the next compression; all exterior factors are bounded above and below in magnitude at each step. Thus each of the $s-1$ interior positive gaps gives two ordinary peaks and a trough, and the analogous three stationary points of the reciprocal angular expression.

To apply the reciprocal argument, the final projective chart must be taken into account. For $s\ge2$ place its point at infinity at $3/2$ in the initial coordinates of $D_s$, in the mixed gap after the last $B$ and before the last $A$. For $s=1$ use any point in this mixed gap. The ordinary ratio is unchanged. The absolute reciprocal expression gains a constant times the distance to this point to the power $(k+1)(q+1)-kq$, in the temporary chart. All cluster comparisons therefore persist, since their test points stay away from this pole. The exterior gap remains a finite interval in the final chart with two $A$ endpoints, giving a reciprocal extremum by continuity, and the $s+1$ pole-to-pole gaps above still force extrema. This gives $2k-1$ angular witnesses for each count; ordinary simplicity follows by the degree bound of the paper. The transformed $A$ has negative leading coefficient, as required for the preceding even step.

All the selected radial points persist by smooth convergence on compact sets, separately on the different scales. The reciprocal count is $\sum_{k=1}^{e-2}2k+e-1=(e-1)^2$. For the third count, $P(0,y)/y^e$ has $e$ distinct real zeros away from zero, one by the same two-term balance on each scale including $k=0$, since $F_k(0,1)\ne0$ for all $k$. In coordinate $1/y$ its derivative therefore has $e-1$ simple roots, none zero since $F_{e-1}(0,1)\ne0$.

## Base on arbitrary test maps

Fix $\epsilon$ and write $H=F_e\epsilon^{e^2}$ and $L=F_{e-1}\epsilon^{(e-1)^2}$. By an affine change of the angular coordinate, preserving the $x$ denominator and the line $x=0$, position a derivative root of $H(1,t)$ at $t=0$ with $H(1,0)<0$; take one between two roots bounding a negative gap. All those derivative roots are simple and $L(1,t)$ is nonzero there by the last even step. Write $a=H(1,0)$, $b=L(1,0)\ne0$, $c=H_{tt}(1,0)/2\ne0$. Use the polynomial
$$
 P_2(x,y)=P(T^3x,Ty)
$$
with $T$ large. The three counts above persist for the corresponding full tests and the selected points approach zero. Ordinary proper tests work as in 15-graphs. With no free variables the limit after positive rescaling is $a\psi_1^e$; with one free variable set $x=T^{-2}v$ to get $H(v,\psi_1)$ in the limit. This gives the same signs and coefficients $S_0,S_1$ as there.

For weighted tests with no free variables and no fixed zero coordinate, divide $P_2(\psi_1,\psi_2)/\psi_1^e$ by $T^{3e}$. The expansion is
$$
 a+T^{-3}b/\psi_1+O(T^{-4})
$$
because $H_t(1,0)=0$. This yields the required Morse point. For the weighted test with $x=0$ and $y=\psi_1$ the same argument uses $H(0,1)+T^{-1}L(0,1)/\psi_1+O(T^{-2})$.

Finally take one free variable $x$ and tail $y=\psi_1(x,u)$, with $\psi_1(0,u)$ Morse at $u=0$ and nonzero there. Normalize by $T^{3e} x^e$. For each of the $e-2$ nonzero roots $r$ of $H_t(1,t)=0$, use local coordinate $t=\psi_1(x,u)/(T^2 x)$ near $r$ by solving $x=T^{-2}\psi_1(x,u)/t$. Then the normalized expression is
$$
 H(1,t)+T^{-1}t L(1,t)/\psi_1(0,u)+O(T^{-2}).
$$
Solve the $t$ equation, giving $t=r+O(T^{-1})$. The first-order correction gives the required Morse point in $u$. For the remaining root $r=0$ set $x=T^{-1}v$. The normalized expression becomes
$$
 a+T^{-2}\left[c\psi_1(0,u)^2/v^2+b/v\right]+O(T^{-3}).
$$
At $u=0$, $v=-2c\psi_1(0,0)^2/b$ the bracket has a Morse point by the separate $v$ and $u$ blocks. All expansions are smooth on the selected neighborhoods since the denominators avoid zero there. This proves all the extra weighted tests with the better plane seed. The coefficient now follows from the recurrence and the last transfer argument of 15-graphs, halving $T_{n-1}$.

