# [1983-5](../../../catalog/1983/1983-5.json) · Alternating scales in one positive direction interval

**29 December 2026. Candidate proof.** In every degree $d\ge2$ there are plane polynomials with all $(d-1)^2$ finite critical points real Morse, no minima, and $(d-1)(d-2)/2$ maxima, with $d$ distinct real directions at infinity. This is sharp for this leading type. It leaves the unrestricted exact count unresolved. The even step below is from [slot 14](../attempts/14-shell.md), who also found an independent odd step. No priority claim is intended.

Suppose a degree-$m$ polynomial has leading form $A$ and simple real critical points. Add a sufficiently small positive multiple of a square-free degree-$m+1$ homogeneous form $B$ coprime to $A$. Old critical points persist. Rescaling both variables by the inverse small parameter and multiplying by its $m$th power gives the limiting polynomial $A+B$. In a directional chart $(r,ru)$ write $A=r^ma(u), B=r^{m+1}b(u)$. At a nonzero radial critical point $r=-ma/((m+1)b)$ the reduced value is
$$
 F(u)=\frac{m^m}{(m+1)^{m+1}}(-1)^m a(u)^{m+1}/b(u)^m.
$$
The radial second derivative has the opposite sign to $F$. The Schur complement is $F''$. Thus a positive peak gives a maximum, a positive dip or negative peak a saddle. The angular equation $(m+1)a'b-mab'=0$ has homogeneous degree $2m-1$ including the other chart. Finding $2m-1$ distinct peaks and dips away from the zeros and poles therefore proves simplicity and exhausts the new critical points. Each persists on the outer scale and Bézout bounds the total by $m^2$.

Begin at $m=2$ with a split homogeneous quadratic, which has just one Morse saddle. For each even degree allow an arbitrary split leading form. In the step to odd degree it suffices to choose this form carefully.

**Step from even $m$ to odd $m+1$.** Take $a,b$ monic with all roots negative, with absolute values $R^j$, $j=1,\ldots,2m+1$, for $R$ sufficiently large. Assign successive roots by the word
$$
 A_1 B_1 B_2 A_2 B_3 A_3\cdots B_m A_m B_{m+1}.
$$
On $u>0$ the function $F$ is positive. At $u=R^{j+1/2}$ its logarithmic derivative $uF'/F$ tends as $R\to\infty$ to
$$
 E_j=(m+1)\#A_{\le j}-m\#B_{\le j}.
$$
This follows term by term from $u/(u+R^k)\to1_{k\le j}$. After $B_1$ and after each $A_i$ with $i\ge2$ the limits are $1$ and $i$ respectively. After each $B_i$ for $2\le i\le m$ the limit is $i-1-m<0$. Thus there are at least $m-1$ positive peaks and $m-1$ positive dips, alternating on this one ray. Between the two consecutive negative roots $B_1,B_2$, the function has constant sign and diverges in absolute value at both ends, forcing one more saddle. This accounts for all $2m-1$ points.

**Step from odd $m$ to even $m+1$.** Prescribe any fully split $B$. By a real invertible linear change applied to the old polynomial, compress all $m$ distinct real directions of $A$ into one interval on which $B<0$. Indeed a projective linear chart can put all of them in a bounded interval that can be affinely shrunk there. Now $F$ has a positive peak in each of the $m-1$ gaps between successive numerator roots in that interval. In each of the other $m$ denominator gaps there is a saddle by equal-sign divergence at both ends. This too accounts for all $2m-1$ new points.

Summing the new maxima gives the formula. For the bound, the gradient of a polynomial with completely split leading form has index $1-d$ on a large circle, as in [the layer calculation](15-layers.md). Bézout therefore gives at most $((d-1)^2+1-d)/2$ extrema in the Morse case. Generic lower-order perturbation preserves any finite set of strict maxima in disjoint closed balls by the strict boundary gap while making the polynomial Morse. This extends the upper bound to isolated local maxima. For a product-space lower bound one may sum independent copies of these examples in disjoint pairs of variables and add a univariate polynomial of degree $d$ with $d-1$ simple real critical points and $\lfloor d/2\rfloor$ maxima in an unpaired variable. The numbers multiply and the Hessian remains block diagonal. Thus all $(d-1)^n$ critical points are real Morse and the leading maximum count is at least $2^{-\lceil n/2\rceil}d^n$ up to $O_n(d^{n-1})$.
