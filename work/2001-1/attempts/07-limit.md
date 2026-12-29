# [2001-1](../../../catalog/2001/2001-1.json) · A limiting pencil with one coefficient depending on a single variable

Candidate exclusion, 29 December 2026. Use the chart of [07-pocket](07-pocket.md),
\[
 F_5=x^5-\Re((x+iy)^5/\kappa^2),\quad F_4=0,\quad
 F_3=X x^3+Y y^3+\Re((U-i(V+lY))(x+iy)^3/\kappa),\qquad
 \kappa=l+im,\qquad V=1/2 .
\]
I study a hypothetical nested sequence with at least thirteen affine components with
\[
 m\to\infty,\qquad l/m^2\to\rho\in(0,1/4),\quad
 X/m\to -3c^2,\qquad U/m\to-\rho a,\qquad Y\to0,
 \quad c,a>0,\quad 3c^2<V .
\]
Assume the distinguished signs \(+,-,-,+\) with strict leading margins after division of the four polar values by \(m\). The two exterior signs already imply \(3c^2<V\) by adding the inequalities and using \(\sqrt{1-4\rho}+\sqrt{1+4\rho}<2\). Take \(a+3c^2/2<V\). I exclude all such sequences, with unrestricted quadratic layers. The proof first treats simple roots, then removes this restriction. The proof uses the earlier direction count and real-root budget, including the angle calculation at a double line in [10-separation](10-separation.md).

## The scale

Use spatial variables proportional to \((x,m\rho s)\) with common scale \(b_m=\sqrt{3m/10}\), now writing \(x\) for the new coordinate. Divide the original affine Hessian entries by \(20 b_m^3\), and multiply the second row and column each by \(m\). Suppose the three resulting constant entries converge to \(q_0,q_1,q_2\) respectively. Direct expansion gives the limiting entries
\[
 A=x^3-3c^2 x+q_0,\qquad B=\rho(-s^3+a s)+q_1,\qquad
 C=(a-3s^2)x+E(s),\qquad E=-2s^3+(a-V)s+q_2 .
\]
Write \(v=\sqrt{a/3}\) and \(D=a-3s^2=B'/\rho\). The leading determinant is
\[
 -s^2(3x^4+2x^3s+\rho^2s^4).
\]
The quartic factor has two simple real roots at slopes below \(-3/2\) and two simple nonreal ones by differentiation and \(0<\rho<1/4\). The other two marks coalesce at the horizontal, with the positive arc between them by the sign at \(s=0\) before passage to the limit. The limiting projective determinant has an ordinary crossing there since in coordinates \([1:s:w]\) the quadratic part is \(a w^2-3s^2\).
All four real arms of the nearby smoothing there belong to marked components, since there are two transverse infinity cuts there on distinct marked ovals. Away from this crossing, compactness and transversality on the infinity line show that all unmarked ovals stay in a fixed bounded affine set. These arguments use arbitrarily small generic matrix smoothings as in [10-separation](10-separation.md), retaining eleven ovals, the two marked ovals nested, and twenty real directional roots. The smoothings may be chosen as small as necessary at each scale.

For the original angular direction \((1,t)\) write \(\tau=t/m\) after rescaling. Let \(b=-3c^2,\ w=27q_0^2/4\). If \(A\) has simple roots then the limiting residual directional discriminant after removing the binary discriminant \(\delta\) has order two at \(\tau=0\). Indeed the binary leading part is
\[
           x^3-3\tau^2xs^2-(2\rho\tau+2\tau^2)s^3 ,
\]
so the formula of [10-collisions](10-collisions.md) gives leading term \(4\rho^2\tau^2(b^3+w)^2\) for that residual factor. Thus the full discriminant has order four there. Exactly two nonreal distinguished roots approach this direction, the other two going to infinity by their quadratic equations in [06-christoffel](06-christoffel.md). Hence two simple real angular critical points of the generic smoothings must approach this fiber.

Both points tend to vertical spatial infinity: the only singularity of the homogenized \(A\) is \([0:1:0]\). This point lies in the exterior gap \(R\), so both must be saddles by the angular budget. But in the chart \(s=1\) the angular projection is locally a function of the spatial point since the mixed entry there is \(-\rho\). Its leading Taylor term is the homogeneous cubic \(A(x,z)/(2\rho)\), where \(z\) denotes homogenization. If \(A\) has just one real root this gradient has index zero, by the real normal form \(x(x^2+z^2)\) whose first partial is positive off the origin. The gradient is nonzero on a sufficiently small punctured neighborhood by squarefreeness. The sum of indices of the two saddles would be \(-2\), impossible by stability on a fixed small circle. Hence \(A\) has three real roots, allowing repetitions. Simultaneously reversing the two spatial coordinates and the sign of the matrix allows \(q_0\ge0\).

## First case: three simple roots in each cubic

Assume \(A\) has three simple roots \(x_1<x_2<x_3\), and \(B\) has three simple real roots \(r_1<-v<r_2<v<r_3\). Let \(K(s)=C(x_2,s)\). Since \(|x_2|<c\), we have
\[
 K'(s)=-6s^2-6x_2s+a-V<0.
\]
For this first case assume \(K(r_2)\ne0\) and \(E(-v)>0>E(v)\). Thus \(K\) has one zero \(s_2\in(-v,v)\).

The two finite arcs of each marked oval have positive and negative matrix signs, respectively. Every limit of a point on a positive arc has \(x\ge x_3\) if finite. Indeed at infinity the positive arc has \(x\) positive arbitrarily large at its ends by the trace sign there. To reach the bounded positive strip \(x_1\le x\le x_2\) it would cross a fixed intermediate vertical line on which \(A<0\). On compact pieces of that line the sign persists and near vertical infinity there is no zero of the determinant. Likewise negative arcs have \(x\le x_1\) in the limit.

For fixed \(s<-v\) both marked positive arcs must occur in the horizontal slice in the limit. Intersect with lines of small fixed negative slope tending to zero, so their direction is in \(Q\). Each such line meets both signs of both marked ovals as it exits the two nested disks in both directions from infinity. First take the limit of the sequence, then let slope tend to zero. The horizontal crossing supplies two roots escaping to \(x\to-\infty\), since its branches have heights \(\pm v+O(1/x)\). They have negative sign. Thus both remaining marked positive intersections are bounded and at \(x\ge x_3\), counting with multiplicity. The same argument works through any sequence of bounded base points at these limiting heights. Reflect for \(s>v\), obtaining two negative intersections at \(x\le x_1\).

Consequently \(x_0=-E/D>x_3\) for \(s<-v\), since in that rightmost region \(AC\) is nonnegative only between \(x_3,x_0\) when \(B\ne0\). At \(r_1\) equality would imply \(x_0-x_3=O((s-r_1)^2)\), giving at most fourth-order size for the maximum of \(AC\) there, impossible against \(B^2\). Similarly \(x_0<x_1\) for \(s>v\). In particular \(E(\pm v)\ne0\) follows without assumption when \(B(\pm v)\ne0\), since otherwise \(x_0\) stays bounded on approach and the maximum tends to zero. The signs follow by the same inequalities.

The maximum of \(AC\) on each such interval is unique and nondegenerate by strict log concavity of the product of affine factors. The two marked intersections exhaust its roots. No unmarked extreme of the height can approach those roots. Indeed intersect the same lines through a point on the unmarked oval. That oval supplies at least two intersections as well, with multiplicity, in the uniformly bounded set. In the horizontal limit both marked points already account for both roots in the exterior strip, leaving no multiplicity for an unmarked point there. On the opposite exterior strip there are no roots at the stated heights. For \(|s|<v\), both exterior strips have only simple zeros in their interiors by strict monotonicity where \(AC>0\). The same holds at \(s=\pm v\) by the sign of \(E\).

Write \(H=AC-B^2\). On any of the walls \(x=x_i\), a limiting solution \(H=H_x=0\) requires \(B=C=0\). Only \(s=r_2,\ i=1,3\) are possible, and then \(H_{xx}=2 A'D>0\). In a perturbation the local minimum in \(x\) stays strictly negative. Indeed on the nearby graph of the vanishing first diagonal entry the determinant is nonpositive. Equality at a local minimum would give a zero mixed entry, and a zero \(x\)-derivative then forces the other diagonal entry to vanish by transversality of the first one. The generic matrix has no such point. Thus no actual projection extremum can approach these walls.

## A single maximum on each of two strips

For \(x_1<x<x_2\) a positive product \(AC\) occurs just when \(C>0\). There is a nonempty interval with this sign exactly for \(s<s_2\). This follows from the sign of \(K\) when \(D>0\) and the exterior bounds on \(x_0\) otherwise. Likewise in \(x_2<x<x_3\) there is a positive product exactly for \(s>s_2\). In the appropriate strip take
\[
    F(s)=\max_x A(x)C(x,s)/B(s)^2
\]
with maximum over the positive interval. This is analytic separately on each side of \(s_2\) away from the three poles, since the maximum is unique, positive and nondegenerate by strict log concavity. Its endpoints at the poles are infinite.

At a limiting height extremum in the two strips with \(B=0\), the equation \(H=0\) would force \(C=0\), impossible by \(H_x=A D\ne0\). Every other limiting height extremum must satisfy \(F=1\), with \(H_{xx}<0\). A root of \(F-1\) of order \(j\) receives at most \(j\) such extrema from nearby curves. Solve \(H_x=0\) locally for the maximizing coordinate and use convergence of the critical values with their first \(j\) derivatives and Rolle's theorem. There are at least eighteen distinct extremal points to account for, since each of the nine unmarked ovals has at least two. We count orders even if different extrema have the same height.

Put \(B_0=B/\rho\) and
\[
  P=2D^2-D'B_0,\qquad N=E'B_0-2ED,\qquad
  G(x,s)=D A(x)+A'(x)C(x,s),\qquad
  Z(s)=P^3G(N/P,s).
\]
On the maximizing branch \(G=0\), and \(F'=0\) exactly when \(N-Px=0\). Indeed differentiate in \(s\) at fixed \(x\). Thus each zero of \(F'\) contributes at least its multiplicity to \(Z\), by polynomial division by \(x-x(s)\) in \(G\). Here \(P>0\), since \(D^2-D'B_0=B_0^2\sum_i(s-r_i)^{-2}\) off the simple roots. The polynomial \(Z\) has degree at most fifteen. In fact \(N/P=-s/2+O(1/s)\) at infinity, and in \(G\) the leading part \(4Dx^3+3Ex^2\) cancels at order five there and has no term of order four. All other terms have order at most three. Since \(P\) has degree four this gives the claim.

Three zeros are unavailable for the two strips. First on \(r_1<s<-v\) maximize the same ratio over \(x_3<x<x_0\). Its values tend to infinity at both ends, by the pole on the left and by taking \(x=x_0/2\) near \(-v\). Hence its derivative vanishes inside. On \(v<s<r_3\) use the analogous negative strip \(x_0<x<x_1\). Each of these roots of \(Z\) has \(N/P\) outside the two counted strips.

Finally write \(x_b=N/P\). Then
\[
       x_b(-v)=\frac{3v^2+V}{6v}\ge\sqrt{V/3}>c,
       \qquad x_b(v)=-x_b(-v).
\]
Consequently \(Z(-v)>0>Z(v)\), also proving nonvanishing. If \(x_b(s_2)\le c\), stop at the first point from \(-v\) where \(x_b=c\). There \(G=D A(c)<0\), forcing a root before that point. At this root \(x_b>c\) and \(C>0\), since \(D>0,\ K>0\) and \(x_b>x_2\). Thus \(A<0\) by \(G=0\), and this cannot be a counted maximum. If \(x_b(s_2)>c\), start instead at \(v\) and stop at the first point with \(x_b=-c\), where \(G=D A(-c)>0\). The intervening root has \(C<0,\ A>0\). This proves the third loss.

The two half-lines cut at \(s_2\) and the three poles give five intervals. Hence the total multiplicity of roots of \(F-1\) is at most \(15-3+5=17\), by Rolle. This contradicts eighteen and proves the first case.

### When the mixed cubic has only one real root

This simple-root case also works. Its sole real root is outside \([-v,v]\). The same wall argument applies and there are only three intervals for \(F\). One exterior maximum loses a stationary point on the side with the pole. At that critical point \(P\) might vanish, but division as above still supplies one *additional* multiplicity to \(Z\): divide \(G\) successively by the two distinct analytic maximizing branches if an interior stationary point is at the same height. Nonvanishing of \(Z\) still follows by evaluating at either \(\pm v\), where \(P\ne0\) and the same \(x_b\) formulas hold. Thus there are at most \(15-1+3=17\) roots with multiplicity. This excludes every squarefree mixed cubic under the stated first-case assumptions.

## Constant terms and the two critical heights

Here is why bounded scaled constant terms and the strict signs of \(E\) cost no generality. In the variable \(\tau=t/m\), the sixteen residual directional roots of the exact quintics are real and stay in a fixed bounded interval. Indeed the four nonreal distinguished roots are already reserved and the angular discriminant cannot vanish identically for the original sextics by [06-singular](06-singular.md). The split outer interval is unavailable by the line test in [07-pocket](07-pocket.md). More explicitly, any putative real root strictly in that interval receives real roots of arbitrarily close generic smoothings, since the four nonreal roots persist. But the test uses strict negativity at some \(u\in Q\), persisting locally, to exclude all affine singularities and there are no singularities at infinity. The outer distinguished endpoints in the scaled chart are bounded.

For the limiting leading directional cubic
\[
          x^3-3\tau^2xs^2-(2\rho\tau+2\tau^2)s^3
\]
the binary discriminant is \(4\tau^2((\rho+\tau)^2-\tau^4)\), interpreted in degree eight with a double root at infinity. If the constant entries were unbounded, scale space by the cube root of their norm, divide the matrix by that norm and take a normalized nonzero constant limit. The limiting residual discriminant would be proportional to this binary discriminant times the fourth power of the limiting directional constant, a nonzero form with a root at infinity, impossible by the bounded support.

In the bounded case the limiting residual form is also nonzero. This is immediate when \(A\) has simple roots, by looking near \(\tau=0\) at the leading \(\tau^2\) coefficient in the residual identity, proportional to \((b^3+w)^2\). For a double root write \(A=(x-c)^2(x+2c)\) and consider
\[
                  G_\tau=A+2\tau B+\tau^2 C .
\]
At \(\tau=0\) all singularities lie on \(x=c\), including its point at infinity. At that point the angular derivative is nonzero and the local angle is the product of a coordinate and the square of a transverse coordinate, up to a unit, by the factorization at \(\tau=0\). It has no critical point of nonzero angle nearby.

At any finite limiting singularity for \(\tau\to0\) nonzero, stationarity gives \(x=c+O(\tau^2)\), \(B'=O(\tau)\), and \(G_\tau=0\) gives \(B=O(\tau)\). Hence a double root \(r=\pm v\) of \(B\) is necessary, and \(s-r=O(\tau)\). This also forces \(K(r)=C(c,r)=0\). Write \(B=b_2(s-r)^2+\cdots\) there. Then
\[
     s-r=-\tau K'(r)/(4b_2)+O(\tau^2),\quad
     G_\tau=-\tau^3 K'(r)^2/(8b_2)+O(\tau^4)\ne0 ,
\]
since \(K'<0\). This works over the complex numbers and proves nonvanishing.

The limiting residual discriminant at infinity is therefore nonzero. At \(\tau=\infty\), \(C\) has leading cubic \(-3xs^2-2s^3\) and linear coefficient \(a x+(a-V)s\). Direct substitution in the residual formula gives
\[
        -27a^3 E(-v)E(v)
\]
up to an overall nonzero factor. In detail the perpendicular vector is \((V-a,a)\), giving leading value \(a^2(a-3V)\) and Jacobian \(-2a^3\), so the residual value is \(a^4(a-3V)^2-27a^3 q_2^2\). Thus \(E(-v)E(v)\ne0\).

In all cases the nested line test forces \(E(-v)>0>E(v)\). Take a fixed small negative slope \(k\) in the limiting middle gap, so \(-3/2<k<0\) and \(C\) has strictly negative leading value along \((1,k)\). For every real \(p\), the cubic \(C(p+s/k,s)\) must have all roots real, by the three-roots conclusion in [07-pocket](07-pocket.md) and passage to the limit. Its leading coefficient \(-3/k-2\) is positive. As \(p\) moves from very negative to very positive, the middle root moves from near \(-v\) to near \(v\). For a direct sign test count roots below \(-v\) and above \(v\) at both extremes.

In fact one root is asymptotic to \(3p/(-3/k-2)\) and the other two near \(r=\pm v\) have displacement \(-E(r)/(p D'(r))+O(p^{-2})\). No root can cross either fixed value. Thus the root near \(-v\) must lie below it for positive large \(p\), and the root near \(v\) above it for negative large \(p\), giving the asserted signs.

## Degenerate walls for simple \(A\)

If \(B\) has a double root \(r=\pm v\), the other root lies strictly beyond the opposite critical height. At the double root \(C\) has fixed nonzero sign at all finite points, so \(H_x\ne0\) wherever \(H=0\) there. The above proof still applies. There are at most four intervals for \(F\). At \(r\), \(P\) vanishes to order at least two, \(N\) at least one, and \(D(r)=0\). Thus \(Z\) loses at least four orders there. At the opposite critical height \(Z\ne0\) as before. This gives at most \(15-4+4=15\) extrema.

If \(B\) has simple real roots and \(K(r_2)=0\), put \(r=r_2=s_2\). At \((x_2,r)\) one has \(H_{xx}=2A'(x_2)D(r)<0\). The analytic maximizing branch \(x(s)\) passes through this point by the implicit function theorem. Indeed the positive interval collapses to that point from each side. Thus the ratio \(F\) extends analytically through \(r\), because \(A(x(s))C(x(s),s)\) vanishes to order at least two. The height extrema there are counted using the critical value \(B^2(F-1)\), hence cost at most two more than the multiplicity of \(F-1\) there (zero if \(F(r)\ne1\) for this latter multiplicity). The derivative identity
\[
            \rho^2 B_0^3 F'= A(x(s))(N-Px(s))
\]
and \(x'(r)=-K'(r)/(2D(r))\ne0\) show that \(Z\) contains two orders at \(r\) in addition to those of \(F'\). The preceding three lost roots still apply. Thus the bound is now \(15-3-2+3+2=15\).

## Double \(A\): the mixed line

Now \(A=(x-c)^2(x+2c)\), \(K=C(c,s)\), still strictly decreasing. First suppose that \(B\) has only simple roots over the complex numbers. We need the sign of the smoothing at its real roots on the double line. We give the details since the procedure uses the stationary points of the *angular* projection rather than the horizontal one. This sign observation was suggested by reviewer 10.

At \(\tau=0\) the ternary directional discriminant has order at least six: the coordinate scaling argument for \(L^2K\) in the last subsection of [10-separation](10-separation.md) applies. Only two nonreal directional roots can approach that point, since the binary discriminant has two nonreal roots approaching infinity (its scaled limit has just four simple nonzero roots, all real, and double roots at zero and infinity). Explicitly the two complex pairs solve \(t^2-i l t+1+i m=0\) and its conjugate in the original chart. Thus at least four real simple angular critical points of the generic smoothings tend here. They approach the projective line \(x=c\).

The same last subsection of 10-separation applies to this line with simple marks at the real roots of \(B\) and the point at infinity. On the latter point the mixed entry is nonzero, and at each other mark the transverse second derivative of the first entry is nonzero. There are no exterior angular extrema and the inner spheres have only extrema, since twenty real directions suffice for eleven ovals only in this case. Thus one critical point at most is possible per arc, counting those tending to the endpoint on their own side. This is precisely the stationary graph argument there: on the arc solve transverse stationarity of the angle, continuing in the end charts of that proof. Its transverse second derivative has fixed sign. Consecutive simple stationary points on this graph would therefore alternate between saddle and extremum on a connected piece. This forces three real roots \(r_1<r_2<r_3\) and exactly one critical point in each of the four arcs.

Near a finite mark solve \(G_x=0\) at fixed \(s,\tau\) first, using \(A''(c)>0\), with the subscript referring to the spatial variable. Here \(G\) denotes the perturbed directional cubic. The reduced equation has the form
\[
                       \tau z+P_0(z)=0
\]
with \(z_s\) tending at the mark to \(2B'(r_i)\ne0\), by the last chart of that proof. Thus the sign of the derivative of the angle with respect to \(s\) near the mark on either side is the sign of \(P_0(0)B'(r_i)\), in the following precise sense. Parametrize by \(z\) up to the nearest critical point on that side. The derivative of \(-P_0(z)/z\) has sign \(P_0(0)\) adjacent to zero, since \(P_0(0)\ne0\) by smoothness of the incidence. Its zeros count critical points up to the fixed overlap cuts. Indeed throughout the part between a critical point and a fixed cut the graph stays in the chart by the estimate in 10-separation. Conversely any derivative zero sufficiently near zero lies in this graph since there \(\tau=-P_0'(z)\) is small. In orienting this graph by increasing \(s\) on the regular overlap use the sign of \(B'(r_i)\). No monotonicity of the perturbed physical coordinate \(s\) right up to the pole is needed.

The arc \(s<r_1\) belongs to the exterior since near its infinite end the line lies in the unmarked gap \(R\) of infinity. Its unique critical point is therefore a saddle. The transverse angle second derivative has sign \(-1/B<0\) on this arc, so the reduced angle has a minimum. Toward \(r_1\) the derivative is positive. Hence \(P_0(0)<0\) there. The derivative sign is the same on the other side of the mark in the oriented sense just explained. It flips once on each arc, as does the sign of \(B'\) from one consecutive finite root to the next. Thus \(P_0(0)<0\) at all three finite marks.

When \(K(r_i)>0\), this separates the two \(x\)-sides at the crossing of the determinant. Indeed \(P_0(0)\) is the nearby critical value of \(G\) in all three variables, since the displayed expression has stationary point \(z=0,\tau=-P_0'(0)\). Eliminating \(\tau\) first gives the perturbed determinant divided by its positive second diagonal. At the limiting crossing this quotient has positive \(xx\) and negative \(ss\) second derivatives, with zero mixed derivative. Thus its local minimum in \(x\), as a function of \(s\), has a local maximum of strictly negative value. No height extrema arise here and no arm passes between the left and right sides. When \(K(r_i)<0\) the limiting determinant has a nondegenerate solitary point, contributing at most two height extrema, and no adjacent arm.

The possible \(K(r_2)=0\) gives a cusp opening into \(x>c\). Indeed the quadratic term is \(-B'(r_2)^2(s-r_2)^2\), and the cubic on the null axis is \(3cD(r_2)(x-c)^3\), positive toward the right. In a small fixed box both exterior ends are on the right side and there are no others, also under small perturbations. Near this point at most four height extrema occur. To see this, use Weierstrass preparation as a cubic in \(x-c\). Its constant coefficient has order two in \(s-r_2\), its linear coefficient has order at least two (use \(H_x(c,s)=0\)), and its quadratic coefficient has order at least one. Its discriminant therefore has order four. On a fixed small circle prepared coefficients converge and the root count with multiplicity persists. Each limiting height of a perturbed fold in this box uses at least one discriminant order, and a cubic has at most one distinct multiple root in a fiber.

It follows that the marked positive arcs stay in \(x\ge c\) in the limit. Outside small neighborhoods of the three points no passage across the line is possible by compactness, including at vertical infinity. In those neighborhoods the described pairings allow no passage either. The negative marked arcs stay in \(x\le-2c\) by their signs and the intervening fixed vertical lines. Thus the exterior argument above applies with \(x_3=c,\ x_1=-2c\). If equality \(x_0=c\) were to occur at \(r_1\), the same maximum estimate is even stronger by the double zero.

## Double \(A\): stationarity count

Only the strip \(-2c<x<c\) on \(s<s_2\) remains as a source of extrema away from the double line. The maximizing ratio has at most two poles there since \(s_2\in(-v,v)\). At its analytic maximizing branch use instead
\[
 G_0=G/(x-c)=(4x^2+4cx-2c^2)D+3(x+c)E,\qquad
 Z_0=P^2 G_0(N/P,s).
\]
This polynomial has degree at most ten by the same leading cancellation. It is nonzero by evaluation at \(-v\), since \(E(-v)>0\) and \(x_b(-v)>c\). The exterior interval between \(r_1\) and \(-v\) still costs one root. Thus the strip supplies at most \(10-1+3=12\) extrema. At the three marks we have at most \(0+2+2=4\) if there is no cusp, or \(0+4+2=6\) for a cusp. In the latter case \(s_2=r_2\) and only one pole lies strictly below it, saving one more in the strip count. This proves the contradiction for simple \(B\).

Finally suppose \(B\) has a double root at \(\pm v\). Use no stationary-arc sign restriction at the double line. The negative marked arcs are still confined in the limit to \(x\le-2c\), so the exterior \(s>v\) argument is unchanged. For \(s<-v\), write \(z=-s>v\). The sign \(E(-v)>0\) gives
\[
 x_0=\frac{2z}{3}+\frac{(V-v^2)z+q_2}{3(z^2-v^2)}
 >\frac{2z}{3}+\frac{V-v^2}{3(z+v)}
 \ge\frac z2+\frac V{6z}\ge\sqrt{V/3}>c .
\]
Thus count both the strip \(-2c<x<c\) on \(s<s_2\) and the strip \(c<x<x_0\) on \(s<-v\). For \(|s|\le v\) no additional strip has height extrema by monotonicity, with the wall \(x=c\) counted separately. Each strip has at most one pole, so the two together require at most four intervals. The cleared polynomial \(Z_0\) is still nonzero by evaluation at the other critical height. It loses at least three orders at the double root since \(D,N,P\) vanish there to orders at least \(1,1,2\). At every other height both maximizing branches if present are distinct, so one can divide by both linear factors in \(G_0\) and charge both multiplicities at once. Hence at most \(10-3+4=11\) extrema arise here. At each mark on the wall \(x=c\) one has \(K\ne0\). Thus \(H_{xx}\ne0\), and solving \(H_x=0\) locally gives the branch \(x=c\) with critical value \(-B^2\), costing at most four and two extrema respectively. This totals at most seventeen, the final contradiction.

These counts cover all lower quadratic terms under the stated scaling and sign assumptions. They leave the complementary parameter regimes and the other marked arrangements open.
