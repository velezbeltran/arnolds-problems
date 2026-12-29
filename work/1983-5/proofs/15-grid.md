# [1983-5](../../../catalog/1983/1983-5.json) · Projection gaps on a geometric sequence

29 December 2026. Auxiliary lemma for the coupled projection step. It does not depend on whether the other plane supplies a signed gain. Fix integers $a,b>0$, set $m=a+b$, choose $\kappa>1$ and let $t>0$ tend to zero.

There is a degree-$m$ plane polynomial $q(y,w)$, monic in $w$, with simply split top and nonzero pure top coefficients. All $(m-1)^2$ stationary points are real Morse with nonzero values. All $m(m-1)$ folds on $q=0$ over $y$ are real simple. For each $1\le i\le a,1\le j\le b$ two of them have
$$
 y=t^{-8(i-j)}(\delta_\pm+o(1)),\qquad
 \delta_\pm=(\sqrt\kappa\pm\sqrt{\kappa-1})^2.
$$
The two intercepts bound a gap. A pair of real roots in $w$ disappears at the smaller intercept and returns at the larger as $y$ increases. For fixed $t$ the other folds come in pairs bounding arbitrarily narrow gaps near zero or infinity, avoiding zero. Outside the closed gaps all $m$ roots are real simple. Thus the geometric centers may all be scaled by a common positive constant, the step eight replaced by any fixed positive step, and the endpoint ratio chosen arbitrarily above one.

## Grid

Take $A_i=t^{-8i}\kappa^{-i},B_j=t^{-8j}\kappa^{-j}$ and
$$
 q^0=\sum_{i=0}^a\sum_{j=0}^b C_{ij} w^{i+j} y^{b-j},\qquad
 C_{ij}=(-1)^{a+b-i-j}\kappa^{ij-ab}
       \prod_{u=i+1}^a A_u\prod_{v=j+1}^b B_v .
$$
For $i,j>0$ set $w=A_i\kappa^{-j}W,\ y=t^{-8(i-j)}Y$. Divide by the coefficient of $W^{i+j}Y^{b-j}$. The limiting polynomial is
$$
 W^\ell Y^r[W(W-1)-Y(W-\kappa)],\qquad
 \ell=i+j-2,\quad r=b-j .
$$
The two predecessor ratios in coefficients before scaling are $-A_i\kappa^{-j},-B_j\kappa^{-i}$. The mixed ratio is larger than their product by the factor $\kappa$. All other terms gain at least eight in the power of $t$ by successive ratios. The pair of scales distinguishes all cells. The bracket has discriminant $(1+Y)^2-4\kappa Y$, with two simple positive roots $\delta_\pm$ and positive double $W$ there. Thus the $2ab$ indicated folds persist with the stated orientations.

For $r>0$ eliminate the stationary $Y$ by $Y=rW(W-1)/((r+1)(W-\kappa))$. This is a simple root at the points used. The reduced height up to constant is
$$
 W^{\ell+r+1}(W-1)^{r+1}/(W-\kappa)^r .
$$
Its logarithmic derivative has quadratic numerator, with roots in $(0,1)$ and $(\kappa,\infty)$ by endpoint signs. Both are simple with nonzero coordinates and values. For $r=0$ one gets $W=\kappa,\ Y=(\ell+2)\kappa-\ell-1$, with nonzero mixed derivative and vanishing pure second derivative in $Y$. This gives $a(2b-1)$ stationary points.

## Completing both ends

Fix $t$ sufficiently small. By consecutive binomial balances on each of the four edges of the rectangle, the coefficient $P(w)$ of $y^b$ has $a$ simple nonzero real roots $c_i$, the restriction at $y=0$ is $w^b$ times a split factor of degree $a$ with simple nonzero roots, the degree-$b$ tangent product at zero splits into $b$ distinct lines of nonzero slopes, and the top is $w^a$ times a degree-$b$ product with distinct nonzero slopes. Here slope means the coefficient of $y$ in $w$.

Replace $P(w)$ by the product with roots $c_i+\eta u_i y$ retaining the original leading coefficient. Choose generic nonzero distinct $u_i$. Under $Y=\eta y$, multiplying the whole polynomial by $\eta^b$ gives the limit, up to constant,
$$
 Y^b\prod_i(w-c_i-u_iY).
$$
Off $Y=0$ this has $\binom a2$ simple stationary points at pair crossings and $\binom a2$ more in bounded chambers of the simple arrangement including $Y=0$. Indeed adding the lines successively gives this bounded chamber count, and in each chamber the absolute value attains an interior maximum, with strictly negative logarithmic Hessian from the independent normals.

Before taking $\eta$ small, smooth this product by adding inside the factor $Y^b$ a tiny positive constant times the sum of products omitting two affine factors. In the original chart this is $y^b$ times the same modification in $(\eta y,w)$, retaining the common leading coefficient. Choose the constant small enough to preserve the grid tests and the simple tangent slopes. Each crossing gives one nonzero stationary value and two folds bounding a gap. Indeed after dividing the zero equation by the remaining factors locally and rescaling distances by the square root of the smoothing parameter one gets the product of two transverse lines plus one, with both line equations monic in $w$. Its discriminant changes from positive to negative and back. Generic choices give distinct crossing abscissae avoiding zero. Now take $\eta$ small. The new top splits simply since the nonzero slopes persist and in the chart $w=\eta u y$ dividing the top by $\eta^a y^m$ gives in the limit a nonzero constant times $\prod(u-u_i)$.

Finally replace the resulting degree-$b$ tangent product with roots $w=c'_j y$ by the same product with roots $w=c'_j y+\epsilon v_j$. In $(Y,W)=(y,w)/\epsilon$ include the same pair smoothing with a tiny fixed coefficient, multiplying by $\epsilon^b$ on return to the original polynomial. As $\epsilon$ decreases, the chart gives $\binom b2$ crossing stationary points and $\binom{b-1}2$ bounded chamber points for $b\ge2$, along with $b(b-1)$ folds. For $b=1$ there are none. Again take generic offsets and sufficiently small smoothing so that the fiber at zero stays split, including the $a$ old nonzero roots. All small choices may be made successively at each fixed $t$ within any strict windows for the grid limits.

This yields $a(2b-1)+a(a-1)+(b-1)^2=(m-1)^2$ stationary points and $2ab+a(a-1)+b(b-1)=m(m-1)$ folds. Simple split top and monicity rule out gradient or polar common zeros at infinity, so Bézout exhausts both counts. At sufficiently large real abscissae the top ensures all roots are real. They can leave or return only at the indicated folds, with the verified orientations.


## Padding by distant gaps

The following variant was suggested by reviewer 11. Use
\[
 A_i=t^{-\alpha_i}\kappa^{-i},\qquad B_j=t^{-\beta_j}\kappa^{-j}
\]
with arbitrary strictly increasing real sequences of exponents, fixed as $t$ decreases. Then each grid pair has the formula above with $8(i-j)$ replaced by $\alpha_i-\beta_j$. Indeed in the same chart use $y=t^{-(\alpha_i-\beta_j)}Y$. The two predecessor ratios again have normalized magnitude one. The gain of at least eight for all other terms becomes at least the smallest successive gap of the two lists (disregard singleton lists). The chart still separates cells since the exponent of the $w$ scale determines $i$, and then the exponent of the $y$ scale determines $j$. The four edge balances and end completions use only strict increase within each list.

Thus one may implement a desired subgrid on an initial block of the $\alpha$ list and a final block of the $\beta$ list, choosing all remaining $\alpha$ sufficiently large and all remaining $\beta$ sufficiently negative. Every other grid gap then lies beyond $y=t^{-N}$ for any prescribed fixed $N$, leaving $a+b=m$ arbitrary above the subgrid size. The separate end completions still include the $b(b-1)$ folds near zero, so a simultaneous application must ensure a split fiber near zero too. Alternatively, perform the grid construction at the desired subgrid size and pad the degree entirely at infinity as follows.

Let $q$ have degree $m$ and the stated split and Morse properties. Multiply by $w-vy-L$ with $v$ nonzero and distinct from every leading slope, $L$ large positive. In the distant chart $(y,w)=L(Y,W)$ divide by $L^{m+1}$. The limit is
\[
 (W-vY-1)\prod_{i=1}^m(W-c_iY),
\]
where the $c_i$ are distinct leading slopes. There are $m$ nonzero transverse crossings with the new line and $m-1$ bounded chambers, each with a Morse stationary point by logarithmic concavity. Indeed on the new line the $m$ distinct crossings cut off $m-1$ bounded segments, each spanning a triangular chamber with the origin. The old $(m-1)^2$ stationary points persist by division by $-L$ on bounded sets. These account for all $m^2$ stationary points. The new crossings persist as crossings at finite large $L$ and have nonzero distinct abscissae of size comparable to $L$. Perturb the product by a small polynomial of degree at most $m-1$ whose value at each crossing has the sign of the local remaining factor after dividing out the two monic crossing branches. Ordinary interpolation in $y$ suffices. This gives two simple real folds and a nonzero stationary value at each new crossing by the same square-root rescaling as above. The old folds and nonzero stationary values persist, the leading form stays simply split, and the $m(m-1)+2m$ folds exhaust the new polar count. All the new gaps can thus be placed arbitrarily far from zero in absolute value (all positive if $v<\min c_i$). Old zero-fiber splitting persists. This last procedure keeps the old near-zero gaps but introduces no additional ones.
