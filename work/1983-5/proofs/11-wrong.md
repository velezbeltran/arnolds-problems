# [1983-5](../../../catalog/1983/1983-5.json) · Negative maxima despite full real fibers

**Auxiliary construction.** 29 December 2026. A possible obstruction in the projection method is false. In every sufficiently high degree $d$ there are real bivariate polynomials $F$ with simply split leading form, all $(d-1)^2$ stationary points real Morse and $d(d-1)$ regular real simple folds for projection to the first coordinate on $F=0$, but at least $c d^2$ negative local maxima for an absolute $c>0$. The sign can also be reversed to give positive minima.

This is useful because in $-F^2$ every negative maximum or positive minimum of $F$ gives a maximum surviving a small perturbation. I have not shown that the gain outweighs a possible loss in the preferred projection count in the paper.

## Quartic with one negative maximum

Pick a small $a>0$, six distinct positive numbers $b_i$ in $(1,2)$, and put
$$
 p(t)=(t-a)(t-a^{-1})\prod_{i=1}^6(t+b_i).
$$
Represent $p(t)/t^4$ on $uv=1,\ (u,v)=(t,t^{-1})$ by a polynomial $P(u,v)$ of degree four by replacing positive powers by powers of $u$ and negative powers by powers of $v$. Put
$$
 F=-(uv-1)^2+\epsilon P(u,v)
$$
for small positive $\epsilon$ and project to $x=u+\lambda v$, $0<\lambda<a^2$ fixed before $\epsilon$.

The five gaps between consecutive negative roots give stationary points on the hyperbola by Rolle's theorem. In the positive gap $(a,1/a)$ the function is negative. Its values at $2a,1/(2a)$ have magnitude of order $a^{-4}$ whereas the value at 1 has magnitude of order $a^{-1}$. Consequently there are two minima separated by a negative maximum. These eight points are simple since they exhaust the degree of $t p'(t)-4p(t)$. In local coordinates $t,w=uv-1$ one solves the normal equation of $F$ to obtain $w=O(\epsilon)$. After division by $\epsilon$ the reduced function tends smoothly to $p(t)/t^4$. Thus all eight critical points persist with one additional negative direction and the same value signs. The origin gives a ninth Morse saddle by continuation from $\epsilon=0$.

On the hyperbola projection has two simple folds at $t=\pm\sqrt\lambda$ with $P>0$. Each supplies a pair on the two sheets $uv-1=\pm\sqrt{\epsilon P}$. At each of the eight simple roots use coordinates $P,w$, and on $F=0$ take $P=T^2,\ w=\sqrt\epsilon T$. At $T=0$ in the limit the second derivative of the projection is $2\,dx/dP\ne0$ computed along the hyperbola. The eight resulting folds have $F_{vv}<0$ at fixed $x$ by the transverse derivative of $uv-1$. At the first two sheet pairs the signs of the second derivatives $F_{vv}$ are opposite within each pair by the leading term $-2(uv-1)(-2\lambda)$, as $w_v=O(\sqrt\epsilon)$. Thus exactly one of the height maxima has positive numerator.

Finally the leading form $-u^2v^2+\epsilon(u^4+p(0)v^4)$ splits simply as both double directions split. All these properties persist under sufficiently small real changes to its four leading directions and to the direction of projection. In particular one may take four rational slopes in coordinates $(x,v)$.

## Replication

Use those four distinct rational slopes $h_i$. For large $L$ take the integer grid points in $[1,L]^2$ and in each of the four directions take all lines through those points. This uses no more than $K L$ lines, with $K$ fixed, by clearing denominators of the intercepts. Choose $L=\lfloor d/(2K)\rfloor$ and add generic lines to reach degree $d$. Apply an arbitrarily small projective change to avoid parallel pairs and vertical lines, keeping every grid point finite and the four incident directions within the neighborhoods just obtained. The old points at infinity are ordinary multiple points as well, now brought into the affine plane.

Let $G$ be the product of affine line equations. At each multiple point $p$ of multiplicity $k=k_p\ge2$ write $L_p(X)$ for the product of the $k$ line equations translated to $p$, and $D_p$ for the product of all other line equations in their original positions. These local replacements share first-order shifts, as follows. Normalize the original four families before projective change by writing their forms $v-h_i x-c$. The degree-three part of the quartic seed normalized to have top $\prod_i(v-h_i x)$ has the form
$$
 \sum_i s_i\prod_{j\ne i}(v-h_j x),
$$
by restriction to the four lines through zero. Assign these four shifts to the lines in the respective families. Under sufficiently small projective change, choose line normalizations by continuity. Perturb all shifts generically and sufficiently little. Write $L_p^\#(X)$ for the product of the linear parts of the lines through $p$, each with its assigned shift added. Locally these shifted lines have no triple concurrence, a finite set of open generic conditions.

Choose $f_p=L_p^\#+R_p$ with $\deg R_p\le k-2$ having $(k-1)^2$ real Morse points and $k(k-1)$ real simple projection folds. At grid points take the original seed with changes to its top two components prescribed by $L_p^\#$, preserving all properties by continuity, including the existence of one negative maximum or positive minimum. At every other point, smooth all the double points of $L_p^\#$ separately. Indeed take $R_p$ a small multiple of a sum of products omitting each pair of factors. Each coefficient controls the value at its own crossing. In affine coordinates $U,V$ given by the intersecting factors, projection is a constant plus $aU+bV$ with $ab\ne0$. Choose the sign giving the local model $UV=\rho^2\operatorname{sgn}(ab)$ at scale $\rho$, so there are two simple folds after division by $\rho$ in the two coordinates.
 Each crossing already supplies a Morse saddle of the product. Every bounded chamber gives an extremum by maximizing absolute value, nondegenerate by strict concavity of the logarithm of the absolute product. For $k$ lines without parallels or triple points these counts add to $\binom k2+\binom{k-1}2=(k-1)^2$.

Now use the polynomial
$$
 F_\delta(X)=\prod_i(\ell_i(X)+\delta s_i)
    +\sum_p\delta^{k_p}D_p(X)R_p((X-p)/\delta)
$$
where $\ell_i$ are all the resulting affine line equations and $\delta>0$ is sufficiently small. Near $p$ use $X=p+\delta Y$ and divide by $\delta^{k_p}D_p(p)$. The smooth limit is $f_p(Y)$. Indeed each other summand has the factor $\delta^2$ from its degree bound and at least $k_p-1$ factors vanishing at $p$, since another multiple point shares at most one line with $p$. Thus every local count survives and each grid point supplies an extremum of the undesired value sign. At least half give the same kind and we may negate globally.

All $\sum_p k_p(k_p-1)=d(d-1)$ projections have now been obtained. For ordinary stationary points include also all bounded chambers of $G$ by the same concavity argument. Their number is $1-d+\sum_p(k_p-1)$ by insertion of successive lines and subtraction of the $2d$ unbounded regions. Adding $\sum_p(k_p-1)^2$ gives $(d-1)^2$. The top still splits simply and the vertical direction is not a root. Bézout thus precludes any extra points in either count. This proves the auxiliary result.

