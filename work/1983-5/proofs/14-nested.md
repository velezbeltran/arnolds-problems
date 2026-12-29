# [1983-5](../../../catalog/1983/1983-5.json) · Nested squares for the final three-coordinate blocks

29 December 2026. **Candidate improvement in the final graph step.** Use this variant of [11-block](11-block.md) with [15-angular-block](15-angular-block.md) for the last dimension only. It has a larger proportion $5/8$ of definite polar points, split evenly between height types, with negative and positive numerator fractions $9/16,1/16$. For the ordinary extrema its maximum and minimum guarantees are $9/32,1/32$. The older construction remains preferable in cases of strong sign bias such as $n=4$. No assertion is made here about repeated proper tests in this block.

## Input

Let $m=2a$ with $a\ge4$ even. Use [14-block](14-block.md) twice, once as $D(x,y)$ of degree $a$ projecting to $x$, once as $B(Z,X)$ of degree $m$ projecting to $Z$. Use the variables in projection-first order, reversed from the note. Thus the stationary counts are $(a-1)^2,(m-1)^2$, all real Morse with nonzero value. The projections on the zero curves have $a(a-1),m(m-1)$ regular real Morse points and are evenly split in height type up to linear errors. At the projected points of $B$ with $B_{XX}<0$ there are at least $3m^2/4-O(m)$ points, evenly split in height type up to linear errors. For this last assertion, at each smoothed crossing the two original folds have opposite height types and each has one lift of negative numerator with the same type. At each of the $m$ roots on a line the height derivative along the line divided by the tangential derivative of $q$ alternates in sign. This accounts for every leading family.

Translate $D$ as in 14-block so all projected values and the roots of $D(0,y)$ are positive and the section $x=0$ misses every stationary point. Its weighted stationary count for $D/x^a$ is also $(a-1)^2$ with nonzero values, by making the negative physical shift sufficiently large before translating. Apply the same conditions to $B$ with $Z$ in place of $x$. First shear the fiber coordinate so its top $H$ satisfies
$$
 H(1,0)>0,\quad H_X(1,0)=0.
$$
This uses a positive intervening maximum of the split polynomial $H(1,X)$ with positive leading coefficient. Its two extreme coefficients afterwards are positive. Require also $K(1,0)\ne0$ at degree $m-1$, true by the large shift in $Z$ and Euler's identity since the fiber translation term vanishes there. Both section polynomials have nonzero subleading coefficient by positivity of the roots.

With $p(z)=\prod_{j=0}^{a-1}(z-j)$ put
$$
 Q=A p(z)+D(x,y),\qquad
 R=-Q^2+\tau B(z/\delta,x/\eta).
$$
Take $A$ sufficiently large, then $\eta,\delta,\tau$ successively small and positive. We will also use the restrictions $z=0$ and $z=x=0$. These are actual coordinate sections, with no further large shift.

## Stationary counts

For each of the full and two-dimensional tests, both ordinary and divided by the first free coordinate to power $m$, we first count away from $Q=0$. The square gives respectively $(a-1)^3,(a-1)^2$ points. In the full test solve for any stationary point of $D$ of value $d$. Then $A p(z)+d$ has $a$ simple nonzero real roots. Its stationary points and those of its reciprocal polynomial have full counts with nonzero values by interlacing, since $p$ has nonzero subleading coefficient. Mixed entries with $z$ vanish at these points. On the two-dimensional section use the stated ordinary and weighted properties of $D$. All persist for small $\tau$. In the unweighted full test we have at least $a^3/4-O(a^2)$ minima since either type of stationary extremum of $D$ can match the curvature sign of $p$ at half of its stationary points, and the value of $Q$ is then opposite to that sign.

On $Q=0$ the stationary points are those of the perturbing height, with the same denominator as in the test. Solving in the normal direction adds one negative direction. We use points of nonzero height throughout.

* Near $z=x=0$ solve for $y$ at each of the $a$ simple roots of $D(0,y)$. Use all $(m-1)^2$ stationary points of $B$ or $B/Z^m$ in the rescaled physical coordinates. This gives $a(m-1)^2$ points including, in the ordinary case, at least $3am^2/8-O(am)$ maxima.
* At each of the $a(a-1)$ folds of $D=0$ solve for $x=x(z,y)$ on $Q=0$, with $x(0,y)=b(y)$ having a positive Morse value $b$ at the selected point. For the ordinary height set $z=\delta V/\eta$. After multiplying by $\eta^m$, letting $\delta\to0$ first, then $\eta\to0$, the limit is $H(V,b(y))$. Its $m-1$ interlacing stationary abscissae are simple with nonzero values. The transverse curvature there has sign of $H b''$, since $H_X=mH/b$, while the $V$ curvature has sign opposite to $H$. Mixed entries vanish. Thus we obtain $a(a-1)(m-1)$ points, including at least $a^2m/4-O(m^2)$ maxima.

  For the weighted height apply the single-free-variable argument of [15-pairs](15-pairs.md). Explicitly divide by $(z/\delta)^m$ and use $w=b(y)/(\eta(z/\delta))$. At a nonzero stationary root of $H(1,w)$ the expansion after the first limit is $H(1,w)+\eta wK(1,w)/b(y)+O(\eta^2)$. We may and do require $K(1,w)\ne0$ at each such root by the same large shift. Elimination gives a Morse point of $y$ by the first correction. At the zero stationary root put $w=\eta W$ and subtract the leading constant. The coefficient of $\eta^2$ is $H_{XX}(1,0)W^2/2+WK(1,0)/b(y)$, giving a nonzero stationary $W$ and a nonzero multiple of $1/b(y)^2$ after elimination. This gives the same total with nonzero leading value.
* Over each stationary point of $D$ solve $Q=0$ for $z$, giving $a(a-1)^2$ regular projection points since each shifted $p$ has simple roots. The definite points split into $a^3/4-O(a^2)$ of each type by the ordinary extrema count of $D$ and the alternating derivative signs. In the ordinary height multiply by $\delta^m$ and use the limit $H(1,0)z^m$. In the weighted height use the limit after subtracting $H(1,0)$ and dividing by $\delta$, namely $K(1,0)/z$, because $H_X(1,0)=0$. Neither derivative vanishes. The ordinary count includes at least $a^3/4-O(a^2)$ maxima since all but one of the $z$ branches per center are positive.

The centers are separated by their first nonzero coordinate at the indicated limits. The total including the off-surface part is $(m-1)^3$. The guaranteed ordinary maximum coefficient is $3/16+1/16+1/32=9/32$, and the minimum coefficient is $1/32$.

On $z=0$, use the $a$ inverse graphs for $y$ at $x=0$ and the $m-1$ stationary points of $B(0,X)$ or its reciprocal, then the $a(a-1)$ stationary projections to $x$ on $D=0$. At the latter, $B(0,x/\eta)$ and its weighted version have nonzero derivative for small $\eta$ by the leading and subleading terms respectively. This gives $(m-1)^2$ with the off-surface part. At $z=x=0$, $R$ has $m$ simple real roots near the simple roots of $D(0,y)$ since $B(0,0)>0$. Thus both stationary counts follow by interlacing on the line, since the roots are positive.

## Zero-set projections

First project to $z$. At the $a(a-1)^2$ stationary projections on $Q=0$ the value of the perturbing height is positive for small $\delta$ by $H(1,0)>0$. Thus each has two lifts under $Q=\pm\sqrt{\tau B}$. Their height types persist and their numerator signs are opposite because $R_z$ has opposite signs. This gives $2a(a-1)^2$ points with at least $a^3-O(a^2)$ definite points, split equally in numerator sign.

For the remaining points use the curve $B(z/\delta,x/\eta)=Q=0$. At a Morse point of $z$ on this curve write $dz=\alpha\,dB+\beta\,dQ$, taking $B$ here as the scaled height. If $\alpha\ne0$, the lift on $R=0$ adds a curvature direction of sign $\alpha$ by the local substitution $B=U^2,Q=\sqrt\tau U$. At each definite lift the numerator Hessian of $R$ in $x,y$ is negative definite since $R_z/\tau\to1/\alpha$.

* On each of the $a$ inverse graphs for $y$ near $z=x=0$ use every stationary projection of $B=0$ to $Z$. The new direction has sign $1/B_Z$, so $B_{XX}<0$ gives a definite lift. This gives $am(m-1)$ points including at least $3am^2/4-O(m^2)$ definite points, evenly split in height type.
* Near each stationary projection to $x$ on $D=0$ use the earlier $V,y$ coordinates on $Q=0$. On $H(V,b(y))=0$ the $m$ simple branches $V=\rho b(y)$ have nonzero $\rho$, hence a Morse point each. The new direction has sign $1/H_V$. Thus the lift is definite exactly when $\rho b'' H_V>0$. The signs of $H_V$ alternate, and the positive and negative $\rho$ form two consecutive groups, so half the branches up to bounded errors qualify. Each fixed $\rho$ pairs with half of the folds of $D$ up to linear errors, and the two signs of $H_V$ occur equally often to leading order. This gives $ma(a-1)$ points and $ma^2/2-O(m^2)$ definite points evenly split in height type.

These regular, disjoint lifts total $m(m-1)^2$. The definite coefficient is $1/8+3/8+1/8=5/8$, of which $9/16$ have negative numerator and $1/16$ positive.

On $z=0$ the $a(a-1)$ projection points on $D=0$ lift twice since $B(0,x/\eta)>0$ there. The $am$ remaining lifts come from the $m$ simple roots of $B(0,X)$ over each of the $a$ inverse graphs for $y$. The signs alternate by the derivative at those roots. The total is $m(m-1)$ with half of each height type up to linear errors and numerator signs negative and positive in leading fractions $3/4,1/4$ respectively.

## Use in the last graph

The section centers are positive in the solved coordinate except at most $O(m^2)$ of the full polar list and $O(m)$ on the two-dimensional section. Indeed each exceptional family comes from the single branch near a zero root of $p$, or from a negative $V$ or $Z$ in the curve lifts. To ensure positivity also for the latter, choose the shear in $B$ more precisely as discussed below.

Choose the **second** interlacing stationary point from the left in the original $H(1,X)$, a positive maximum since its leading coefficient is positive and $m$ even. After shearing it to zero all but two roots are positive. Thus all but two $\rho$ are positive by reciprocation. The original $Z$ projections already have positive values by the translation, and so do the section $X$ projections. We can discard all exceptions from the sign count, retaining them for full reality. For a prepended block translate $y$ by the leftmost root on the final line so that $R(0,0,0)=0$ and all other roots remain positive. The higher-dimensional projection and stationary lists are unchanged by this translation in the last coordinate. On that line the small level perturbation from the following block restores the nonzero roots and the reciprocal interlacing count, using the nonzero subleading coefficient. For a terminal block $R(0,0,0)\ne0$ as is.

Consequently this block is available in the disjoint-triple calculation of [15-angular-block](15-angular-block.md) with
$$
 u=(9/32)^h,\qquad v=(1/32)^h,\qquad
 c_{3h+3}=9u/16+v/16 .
$$
The other two cases and univariate prefix rule are unchanged. At the very first coordinate a sign average is justified directly because in each definite numerator group the projected height signs split evenly. All counts allow the same lower-order errors. This use concerns a final graph step with the previous sign guarantees equal for positive first tails when $l>1$, as in 15-angular-block. For $l>1$ with unequal guarantees, averaging in each numerator group still suffices. The degree requirement $e=2m$ divisible by eight is handled by [11-transfer](11-transfer.md).
