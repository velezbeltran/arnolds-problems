# [1983-5](../../../catalog/1983/1983-5.json) · Two steps for weighted cubics

**29 December 2026. Candidate partial induction.** The models below have transverse degree three. They furnish steps $b\to b+4$ for $b=6m-1,6m+1$ with $m\ge1$, adding four maxima, four saddles and no minima. They do not settle induction in all degrees or the full plane problem. They elaborate on [slot 12's model](12-weighted.md) and a recurrence suggested by slot 11. All claims concern local extrema, as in the finite interpretation of the question on p. 50 and comments on p. 423.

Suppose a polynomial $P(x,Y)$ has highest weighted part $H=Y^3/3+a x^b$, $a\ne0$, for weights $(3,b)$. By scale and reflection in $x$, one may prescribe $a$. Assume it has $b-1$ Morse maxima and $b-1$ Morse saddles. We construct an outer polynomial
$$
 G=Y^3/3+p(x)Y+q(x), \quad p=-x^i T,\quad
 T=(x-1)^2+\delta,\quad q'=x^{b-1} A(x),\quad q(0)=0,
$$
where $i=4m$ for $b=6m-1$ and $i=4m+1$ for $b=6m+1$. Here $\delta>0$ and $A$ is a quartic. We take $a=A(0)/b\ne0$. The lowest weighted part of $G$ is $H$, by $3i>2b$. At the other end $3(i+2)\le 2(b+4)$, with equality precisely when $b=6m-1$. Thus the top for $(3,b+4)$ is again pure in the other case, and has an additional $-x^{i+2}Y$ in this equality case.

Away from $x=0$ on $p<0$, restrict to $Y=\mp\sqrt{-p}$ and divide the reduced derivatives by $x^{b-1}>0$. They become $L=A+g$, $U=A-g$ with
$$
 g=
 \begin{cases}
 x\sqrt{T}\,(iT+xT'), & b=6m-1,\quad x\ne0,\\
 \sqrt{xT}\,(iT+xT'), & b=6m+1,\quad x>0 .
 \end{cases}
$$
The product $LU$ is a polynomial of degree at most eight, nonzero for generic $A$. A simple downward crossing gives a maximum on $L$, a saddle on $U$. An upward crossing on $L$ gives a saddle. This follows by the Schur complement and the sign of $2Y$.

### Six roots of $L$ near one point

In each case there is $z>1$ with $g^{(5)}(z)=0$ and $g^{(6)}(z)<0$. Use the initial $A=-\mathrm{Taylor}_4(g,z)$. Then $L$ has a zero of order six with negative leading coefficient $k=g^{(6)}(z)/6!$. It splits into six real simple zeros by adding to $A$ the polynomial
$$
 k\left[\prod_{j=1}^3((x-z)^2-j^2\rho^2)-(x-z)^6\right].
$$
This has degree four and tends to zero with $\rho$. At $x=z+\rho v$, division of the new $L$ by $\rho^6$ gives smooth convergence on compact sets to $k\prod_{j=1}^3(v^2-j^2)$. Thus three new maxima and three saddles occur. Small additional generic perturbation of $A$ keeps these and all strict inequalities below while ensuring $A(0)\ne0$, nonzero quartic coefficient and nonzero product polynomial.

### Case $b=6m+1$

Write $h=x-1>0$. For $\delta=0$ the function on this side is $g_0=\sqrt{x}\,h^2(2+(i+2)h)$. Its expansion starts with
$$
 2h^2+(i+3)h^3+(i/2+3/4)h^4-(i+1)h^5/8.
$$
For $h=\delta^{2/7}w$, uniformly with any fixed number of $w$ derivatives on compact positive $w$ intervals,
$$
 g^{(5)}(1+\delta^{2/7}w)\longrightarrow -15(i+1)+180w^{-7}.
$$
Indeed expand $\sqrt{1+\delta/h^2}$. The first correction to $g_0$ is $\delta$ times a function analytic near $h=0$, and the second is
$$
 \delta^2\sqrt x\left(-1/(4h^2)+(3i-2)/(8h)\right).
$$
The remainder is $\delta^3 h^{-4}$ times a function analytic near $(h,\delta/h^2)=(0,0)$. Its fifth derivative is $O(\delta^3 h^{-9})=o(1)$ at this scale. The limit has a simple zero with negative derivative, proving the claim about $z$. Through four derivatives the corrections tend to zero there. Consequently $A$ approaches the negative of the displayed expansion truncated through degree four. Its constant in $x$ tends to $i/2+1/4>0$ and its top coefficient is negative. Thus $L$ is positive near zero and negative just before the six-root group. This forces another descending crossing. $U$ is positive near zero and negative at positive infinity since $g=O(x^{7/2})$. This supplies an eighth root.

### Case $b=6m-1$

Here $g_0=xh^2(2+(i+2)h)$ is a quartic on $h>0$. The first correction is $\delta$ times a polynomial of degree at most two. The second is
$$
 \delta^2\left(-1/(4h^2)+(3i-4)/(8h)+(3i-2)/8\right).
$$
Thus on compact intervals of positive $h$, the limit of $\delta^{-2}g^{(5)}$ is $180h^{-7}-15(3i-4)h^{-6}$. This again has a simple zero with negative derivative. The expansion holds smoothly there by analyticity. The resulting $A$ tends to the polynomial $-g_0$. On $x<1$ the original $g$ tends instead to $-g_0$, by the absolute value of $h$. Thus $L$ has successive signs $-,+,-$ at fixed points of the intervals
$$
 (-\infty,0),\qquad(0,i/(i+2)),\qquad(i/(i+2),1).
$$
Use the continuous extension of $g$ at zero. Since $A(0)\ne0$, the two extra roots are off zero.

### Completion

In each case eight zeros have been forced counted with their branch multiplicities, exhausting the product degree. Each branch zero is therefore simple. This proves the required four maxima and four saddles away from the origin. Now glue by taking
$$
 G-H+\epsilon^{3b}P(x/\epsilon^3,Y/\epsilon^b).
$$
On fixed compact sets this tends smoothly to $G$. On the inner scale, after division by $\epsilon^{3b}$, it tends smoothly to $P$. Hence the two counts add for small positive $\epsilon$. All lower terms of $P$ stay below the new top because each has transverse degree less than three. This gives $b+3$ maxima and $b+3$ saddles. For the initial $b=5$ one can use slot 12's pure weighted quintic. Further steps of this particular recurrence require controlling transitions to the still missing pure degrees. The independent [odd-degree argument](../proofs/13-odd.md) bypasses this obstruction.
