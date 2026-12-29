# [2001-1](../../../catalog/2001/2001-1.json) · The boundary \(u=1\)

29 December 2026. **Candidate necessary conditions.** Continue [08-center](08-center.md) when \(\mu\to1,\ u\to1\). Retain the outer simplicity hypotheses of [08-pure](08-pure.md) and assume eleven projective components. We take the first scale \(t\) so the current \(\mu\) is exactly one, by taking \(t=\mu_j\) in the notation before first scaling and reflecting the first coordinate first if necessary. Smoothings negligible in every power of \(t\) are understood. The first scaled coordinates are \(X,Y\) and \(s=t^{1/3}\).

## Cutting out the whole central part

Use \(O,R,K\) as in 08-center. Now
\[
                     K:\quad Z^2=-Y^2(\lambda+\alpha Y),
                     \qquad X=\sqrt t\,Z .
\]
Project near the contact over zero to \(Y'=Y+\kappa X\) for generic real \(\kappa\). The two tangents of \(R\) there are distinct and nonvertical for this projection. At the origin the limiting equation \(X^2 C_*=0\) thus has order four in \(X\) at fixed \(Y'=0\). Over a fixed small complex disk in \(Y'\) take the four roots in a fixed small \(X\)-disk. This gives a finite covering with branching, by the argument principle as in 08-center.

It is connected. On the boundary the residual roots have orders one and two in \(Y'\), with nonzero leading coefficients. The other two roots are near \(X=0\) and, after division by \(\sqrt t\), converge to the two \(K\) roots there. Their separation has winding one if \(\lambda\ne0\) or \(3/2\) if \(\lambda=0\), with an exchange in the latter case. Each residual difference against these roots has winding given by the order of that residual root. Thus the product of differences across any partition stable under the boundary monodromy has positive winding, ruling out disconnectedness. The boundary cycles are the two from \(R\) over zero, and either the two branches of \(K\) over zero or the single cusp branch there. These match the retained components by convergence at the fixed cuts, with the strip rescaling on the two small sheets. Away from zero all other connections of \(O,R,K\) are unchanged. In particular these pieces together form one connected complement. Use the same smoothing as in 08-center for the possible crossing away from zero on \(R\).

By the real-seam rule the three roots of \(g_0(z)=G_{yy}(1,z)\) are real, \(\alpha<0\), and \(\lambda\le0\) since the two branches for \(\lambda>0\) would be exchanged. In fact, with \(z_1<z_2<z_3\) and \(z_0=-\lambda/2\),
\[
                              z_0\ge z_3>\sqrt{-\alpha}.
\]
Indeed the capped complement has genus two: the three pieces are rational, with three \(O,R\) seams and one \(O,K\) seam. All marks toward the center must be on one circle, leaving two whole circles. None can pass through \(K\). The cusp case has its zero mark on the only remaining arc and the nodal case with \(\lambda<0\) has the two positive-\(Y\) paths to its marks and the negative-\(Y\) path between those marks. Thus both complete circles must use the two finite inter-root arcs of \(O\), one each. If \(z_0<z_3\) then at \(z_3\) the negative \(X\) end on \(O\) from \((z_2,z_3)\) matches the side \(z>z_3\) of \(R\). This leads to the center at infinite slope without any further contact. A second whole circle is impossible. The strict inequality at the right follows from the simple critical points of \(g_0\).

The central piece has four real boundary cycles. Its capped genus is five by the genus of the complement and four attachments. Its four marks lie on one real circle, with five more complete circles inside. In the complement the negative-\(Y\) ends of the two smooth branches of \(K\) near zero join together. Their positive-\(Y\) ends go by the sign matching of 08-center to the positive-\(X\) end on the finite-slope arm of \(R\) and the positive-\(Y\) end on the infinite-slope arm respectively. The two remaining ends of \(R\) pair together.


## Bounded central scaling with \(a+f<0\)

Take the central \(x,y\) and coefficients of 08-center with their finite limits. Suppose \(l^2=-(a+f)>0\). We show \(f\le0\). In the limit the negative determinant is a cubic in \(y\),
\[
 (l^2-x^2)y^3+(2b-fx^2-g-af)y^2
   -(2x^3+gx^2+2ax+k+ag)y
   +(1-k)x^2+2bx+b^2-ak .
\]
Use the limiting curve \(T\) including the two points \(x=\pm l\) at \(y=\infty\), called poles. Both are smooth since the cubic coefficient has simple zeros. At \(x=\infty\) there are three sheets, one small \(y=O(1/x)\) and the pair \(y\sim\pm\sqrt{-2x}\). The latter claims follow by rescaling as in 08-center.

The transferred piece made of \(T\) and its finite singularity smoothings is connected. Indeed there are no repeated components: the three large-\(x\) roots are distinct, and any vertical line must lie over a simple zero of the cubic coefficient. Every such line meets another component at finite \(y\), by removing the line and evaluating the residual equation at this \(x\), where it still has degree three. For any partition of the nonvertical components, the product of differences of the roots across the partition is rational in \(x\). Its absolute value grows at infinity by the three asymptotics. Hence it must vanish somewhere in the finite plane. If the components in opposite groups were disjoint, no such vanishing is possible, even at poles: all sheets approaching any given pole belong to one branch, and differences of a diverging root against any bounded root grow. Thus the incidence graph is connected by finite intersections, and the winding argument of 08-pure applies to each.

Write \(m=1-u_s\) in current coefficients and \(D=-\lambda>0\). For bounded \(x\) use \(z=1/y\). The current negative determinant multiplied by \(z^6\) has ascending coefficients
\[
 -\alpha_s s^2,\qquad Ds+o(s),\qquad m+O(s),\qquad l^2-x^2+o(1),
\]
followed by bounded coefficients, by the substitutions in 08-center with \(\mu=1\). The estimates hold on compact complex sets with all derivatives there. There is a simple root \(z/s\to\alpha/D\), uniformly on such sets, corresponding to the far side of \(K\). Divide it out. The remaining polynomial has ascending coefficients
\[
 Ds+o(s),\qquad m+O(s),\qquad l^2-x^2+o(1)
\]
followed by the three lower coefficients of the cubic in reverse order up to vanishing errors. This description can use smoothings by general sextics sufficiently small at every scale.

### The missing two sheets

Set \(\delta=\max(\sqrt s,|m|)\). For bounded \(m/\sqrt s\to M\) use \(\eta=\sqrt s\,y\). The limit between the poles of \(T\) and the two zero marks of \(K\) is
\[
                         B:\quad x^2=l^2+M\eta+D\eta^2.
\]
There are two marks toward \(T\) at \(\eta=0\) and two at infinity toward \(K\). The end comparisons are as follows. For \(N\delta\le|z|\le c\), with \(N\) large and \(c\) small, divide the remaining polynomial by \(z^2\) to obtain \(l^2-x^2\) up to uniformly small errors. This gives two simple graphs matching the poles. Outside, for \(N\delta\le|Y|\le c\) use \(X=\sqrt t\,Y h'\). Then the two roots in \(h'\) are close to \(\pm\sqrt D\). Indeed \(X/Y^2=O(s^{3/2}/|Y|)\); the apparent terms of this order in the strip ratio \(C_1/Y^3-1\) and \(B_1/Y^2-1\) must be kept with their coefficients. The mixed corrections \(2X Y\) in \(C_1\) and \(u_s X\) in \(B_1\) cancel to leading order after multiplying by \(A_1/Y=u_s+O(|Y|+s/|Y|)\). The remaining mixed errors after dividing by the extra power of \(Y\) are
\(O(s^{3/2}/|Y|+s^{5/2}/|Y|^3+s^3/|Y|^3)\).
The pure parameter errors there are \(O(|m|/|Y|+s/|Y|^2+|Y|)\). These bounds give the asserted simple graphs with the same estimates for bounded derivatives in \(h'\).

For \(m/\sqrt s\to\pm\infty\), put \(\sigma=\operatorname{sign} m\) on a subsequence. Use instead two intermediate pieces
\[
 x^2=l^2+\sigma\eta,\quad \eta=\delta y;\qquad
 Z'^2=Y'(\sigma+D Y'),\quad
 Y'=Y/\delta,\quad Z'=X/(\sqrt t\,\delta).
\]
The same pole and outer comparisons apply. Between them on \(Ns/\delta\le |Y|\le c\delta\) put \(X=\sqrt{t\delta Y}\,h'\). Divide the determinant in first coordinates by \(t\delta Y^4\). The limit up to uniformly small error is \(h'^2-\sigma\), since \(|X/Y^2|\lesssim \delta^2/N^{3/2}\) and \(s/(\delta|Y|)\le1/N\). Thus the inner parabola's unique infinity end joins the outer conic's unique zero end, with one boundary cycle in the double cover.

All these intermediate pieces together are connected of capped genus zero, including the case of two lines crossing at a double root of \(B\), where the one crossing is smoothed by an annulus. The two other ends of \(T\) at \(x=\infty\) attach to \(R\) by the same \(X\) collar as in 08-center, using \(|X|\ge Ns^2\). Near these ends \(|Y|=O(\sqrt{|X|})\), disjoint from the \(K\) graphs outside by increasing the fixed cuts. In the intermediate comparisons this disjointness follows also from \(X/Y^2\) being small on the strip sheets. The transferred pieces and connecting collars can therefore be cut separately.

The complement of \(T\) in the full surface is connected of capped genus three: the previous exterior of genus two has been joined to the intermediate piece by two seams. All four marks toward \(T\) lie on one circle, so there must be three complete unmarked circles. Two were already in the exterior. The additional one is possible only if the two negative-\(Y\) ends from \(K\) join inside the intermediate piece, without passing either pole toward \(T\). Thus for bounded ratio \(M\ge2\sqrt D\,l\), since otherwise both negative ends of \(B\) continue to zero. In the unbounded case \(\sigma=1\), since for \(\sigma=-1\) the negative ends go to the inner parabola, the two ends of which are separated by the two pole marks. For positive \(\sigma\) or \(M\ge2\sqrt D\,l\) the remaining pairings are the same. The positive ends go to the corresponding poles by sign of \(x\) and the inner sides of the two poles join together. At equality the node resolution is forced by the negative-end requirement.

### Removing one root in the real projection

It follows that \(m>0,\ m\gtrsim\sqrt s\) on the sequence. We construct a smooth family of real quartics on each fixed compact \(x\) interval with coefficients converging in \(C^\infty\) to those of the limiting cubic (zero fourth coefficient). The aim is to retain the transferred \(T\) with the two pole caps filled by a single real sheet, rather than the entire five-sheet projection. Caps here mean the small neighborhoods of the individual smooth points at \(y=\infty\).

Near each \(x=\pm l\) remove from the polynomial in \(z\) one further root, close to \(z=-Ds/m\). Indeed on substituting \(z=(s/m)\xi\) and dividing by \(s\) its limit is
\[
                    D+\xi+(l^2-x^2)c_0\,\xi^2,\qquad
                     c_0=\lim s/m^2 .
\]
It has a simple root \(-D\) at the pole abscissa. Thus the chosen root is analytic on a fixed small neighborhood and tends smoothly to zero. The quotient is the required quartic there, in homogeneous \(y\) coordinates. Its limiting equation in the reciprocal chart is
\[
 z\,(l^2-x^2+O(z))=0 .
\]
It therefore has a transverse node at \((\pm l,0)\). The quotient value at \(z=0\) is positive, asymptotic to \(m\) at each pole and comparable to \(m\) on its fixed neighborhood by the formula for the removed root. The continued \(z=0\) sheet away from the poles has positive \(z\) for \(|x|>l\) and negative \(z\) for \(|x|<l\). The smoothing near each node attaches the large positive \(y\) end of \(T\) to the outside sheet, and the large negative end to the inside sheet. Indeed use \(z\) and the second limiting factor as coordinates, writing the actual quotient as its strictly positive value at \(z=0\) plus \(z\) times a function with nonzero \(x\) derivative, so the two arcs have those signs.

Away from fixed small neighborhoods of the two poles take the three bounded \(y\)-roots by contour integration and add one large sheet with \(z\) tending smoothly to zero, of the signs just stated. For example use \(m/(x^2-l^2)\) outside the pole neighborhoods. On overlaps interpolate the small \(z\) roots with a smooth partition of unity; they have the same sign and are separated from the three bounded roots. The latter roots agree exactly as unordered triples on the overlaps. Normalize the cubic factor by the coefficient \(l^2-x^2\) of \(y^3\) away from the poles, interpolating its scalar multiplier to the one in the quotient on overlaps. All coefficients converge smoothly on compact intervals. This defines the quartic on every successively larger fixed interval, and the global positive leading sign follows from the construction. Generic small real smooth perturbations with simple folds are allowed while preserving the real topology and convergence with any fixed number of derivatives.

The capped \(T\) has genus \(10-3-3=4\), with four complete ovals and all four marks on one circle. Its internal arcs must pair exactly as in the complement. The two negative pole ends are thus joined in \(T\), and the artificial inside sheet closes them into the fifth complete oval. The large negative-\(x\) cut has four roots, ordered as in 08-center with the artificial sheet last. The two finite small and negative square-root ends pair, and the positive square-root end pairs with the artificial one via the negative-\(x\) pole. The two right ends pair likewise via the positive-\(x\) pole. All retained compact topology comes from the actual finite smoothings of \(T\), since on any fixed compact box the reduction only removes roots tending to infinity.

Consequently the quartic count of 08-center applies. Its limiting invariants still have the same degrees and leading coefficients if \(f>0\), even with limiting fourth coefficient zero. For smooth convergence replace the argument principle by repeated Rolle on a fixed compact interval: uniform convergence through degree \(n\) derivatives to a polynomial of degree \(n\) bounds the real zeros by \(n\) because the last derivative has constant nonzero sign. The same argument works for the normalized section evaluations and the possible extended left cut, since the quartics can be defined consistently there. This proves \(f\le0\).

## The higher pole with \(a+f=0,\ f^2-g+2b=0\)

Suppose now that the two displayed equalities hold in bounded central scaling. We show \(f\le0\), so assume \(f>0\). Put
\[
 d=fg-k,\qquad e=b^2+fk .
\]
With \(z=1/y\) the central cubic \(T\) at its pole has equation
\[
 z^3 T=-x^2-fx^2 z+(d+2fx-gx^2-2x^3)z^2+
                      (e+2bx+(1-k)x^2)z^3.
\]
Here \(T\) denotes also the polynomial itself.

### A vertical line

If \(d=e=0\), then \(0=e=(b+f^2)^2\). Thus \(b=-f^2,\ g=-f^2,\ k=-f^3\). Besides the line \(x=0\) the cubic has the component
\[
             -2yx^2+(1-(y-f)(y+f)^2)x+2f(y-f)=0 .
\]
Its discriminant in \(x\) is
\[
              B(y)=(1-(y-f)(y+f)^2)^2+16fy(y-f)>0
\]
for real \(y\). Outside \((0,f)\) this is immediate. Inside write \(r=y/f\). The square is at least \(4f^3(1-r)(1+r)^2\), leaving at least \(4f^3(1-r)^3>0\). The polynomial is not a square: its difference from the displayed monic square has degree two, whereas a nonzero difference of two monic cubic squares has degree at least three. Thus the component is irreducible. If \(B\) has six distinct roots its genus-two normalization is not maximal, since the unbranched real double cover of the real projective line has at most two circles. Any repeated root is nonreal and gives a finite singular point away from the line, since contacts with that line require \(y=f\). Smoothing it and its conjugate on the transferred normalization costs genus without adding real circles: in the local double projection an order \(j\ge2\) gives a two-attachment node or a higher contact of positive genus. Either case violates maximality. This excludes the vertical line.

### Counting the transition when there is no vertical line

Suppose \(d\ne0\) or \(e\ne0\). The finite transfer of \(T\) is connected by the product-of-differences argument above. The small-\(z\) branches at \(x=0\) are either \(x\sim\pm\sqrt d\, z\), or \(x\sim\pm\sqrt e\, z^{3/2}\) if \(d=0\) (then \(e=(b+f^2)^2>0\)). In particular if roots in different groups diverge in the \(y\) projection over \(x=0\), their pairwise differences diverge too. There is no repeated component thanks to the distinct three roots at large \(x\) and the absence of a vertical factor.

Use the annular construction in [09-center](09-center.md) for \(U=xz,\ \Phi_s=z^5 F_s(U/z,1/z)\) with \(F_s\) the actual scaled negative determinant, on \(Ms\le|z|\le c\). Over fixed small \(|z|=c\) the two roots near \(U=0\) of the limiting equation are the branches above multiplied by \(z\). The squared difference therefore has winding \(j=4\) for \(d\ne0\) or \(j=5\) for \(d=0\). There are exactly two roots in a fixed small \(U\)-disk throughout the annulus: the only negative power of \(z\) has coefficient \(O(s^2)\) on that disk, and the limiting nonnegative powers begin at \(-U^2\) when \(z=0\). At the inner cut set \(z=s\zeta,\ U=\sqrt s\, V\). The limit of \(\Phi_s/s\) is \(-V^2+D-\alpha/\zeta\), \(D=-\lambda>0\), by the strip equation. Hence the squared difference has inner winding zero. The transfer is a connected double covering with \(j\) branch orders after generic perturbation, by the argument principle. The two inner boundary cycles attach to the two branches of \(K\) over zero, and the outer one or two cycles to the pole or poles of \(T\), following regular paths on the arms at fixed cuts. At \(x=\infty\) the square-root and small sheets still join \(R\) as above.

By maximality with connected complement all these seams are real, in particular \(d>0\) if \(d\ne0\). Cap as a double covering, unbranched at the inner end and at the outer end with a single branch if \(j\) is odd. This is equivariant by the real boundary covering of each cut. The genus is one for \(j=4\), two for \(j=5\), by Riemann–Hurwitz. The capped surface must be maximal and its marks all on one circle. The two unbranched marks over zero are real, and maximality forces every branch value real: with a nonempty real branch set the number of circles is half its size, while with none the two unbranched marks are either on different circles or give only one real circle. In this projection the circle through zero must reach infinity on one of the two real base arcs without a branch point in between. The negative ends at the inner cut pair together by the known exterior connections. Therefore the branch-free arc is the positive one. At the outer cut the two negative ends in the even case join each other. The two positive ends in either case follow the inner positive ends, without switching sign of \(x\) at the fixed outer cut relative to the inner labeling: the two real roots remain in their order on the positive arc.

The capped genus of \(T\) is three in both cases. Indeed there are three pieces, the exterior of genus two, the transition of genus one or two and \(T\). The number of seams is six or five respectively. Hence three complete circles are present on \(T\). The remaining arcs pair as in the complement. At large negative \(x\) the lower two roots join and the upper one runs to the positive-\(y\) pole end on the left. The single large positive-\(x\) root runs to the positive-\(y\) pole end on the right. In the even case the two negative-\(y\) pole ends pair.

### A quartic comparison at the higher pole

We construct auxiliary real quartics in \(y\) with smooth coefficients on successively larger fixed real \(x\)-intervals. They converge with derivatives to \(T\), have positive leading coefficient, and reproduce the five-loop configuration used for the smooth projection bound. Start by retaining the transferred three bounded sheets on compact \(x\) intervals away from zero. Near zero there is just one bounded root, simple, if \(d>0\), or no bounded root if \(d=0\). On a small fixed neighborhood of zero use the limiting model itself, patched on overlaps as in 09-center. Indeed all three limiting roots are simple on the two overlap bands away from zero, and the coefficients there can be interpolated by a smooth cutoff after normalizing the monic cubic by \(-x^2\). The bounded root if present stays simple throughout. Cut the pole branches at a fixed small \(|z|\) before doing their surgery. The bounded root passes through the box separately. Thus these changes do not affect the three circles and the arm connections outside the pole neighborhood. Support the following initial changes near \(x=0\), tapering off in the regular bands.

For \(d>0\), add \(3d\eta y^2+2d\eta^2 y^3\) to \(T\) near zero for small \(\eta>0\), and then add \(\varepsilon y^4\) everywhere, where \(\varepsilon>0\) is sufficiently small after fixing \(\eta\). The local equation is
\[
 z\big(-x^2+d(z+\eta)(z+2\eta)+O(x^2 z+x z^2+z^3)\big)+\varepsilon=0.
\]
In the parentheses the critical point in \(x\) is \(O(z^2)\). Completing the square smoothly gives a new horizontal coordinate \(X\) and critical value \(D_\eta(z)=d(z+\eta)(z+2\eta)+O(z^3)\). Thus \(X^2=D_\eta(z)+\varepsilon/z\). For \(z>0\) the two branches stay separate, each joining a positive pole arm to the new large positive sheet on its own side. For \(z<0\) the two negative pole arms join and one more small oval occurs. Indeed the three simple zeros of \(zD_\eta(z)+\varepsilon\) lie near \(-2\eta,-\eta,0\), with the last negative. This follows by first scaling \(z\) by \(\eta\) at zero \(\varepsilon\), then perturbing. The number is exact by the order-three limit on a fixed small circle. The sign intervals for \(X^2\) give the stated pairings. The two negative arms already paired on \(T\) give an additional circle, hence five in all.

For \(d=0\), add \(3e\eta y+2e\eta^2 y^2\) near zero, leaving the cubic leading coefficient \(-x^2\) unchanged. This time completing the square in \(z^3 T\) after the addition gives
\[
                   X^2=e z(z+\eta)(z+2\eta)+O(z^4).
\]
The three simple zeros near \(-2\eta,-\eta,0\) (the last exactly zero) give a small negative-\(z\) oval and a regular double pole with \(z\sim x^2/(2e\eta^2)\). Multiply this modified cubic everywhere by \(1-\sigma y\) for \(\sigma>0\) sufficiently small, then add \(\varepsilon y^4\) with \(\varepsilon>0\) still smaller. The new leading coefficient is \(\sigma x^2+\varepsilon\). The construction at the double pole of 09-center now applies: the sheet \(z=\sigma\) meets the pole graph twice transversely with positive coefficient on the product of the two graph factors. Smoothing by the positive constant joins each exterior upper arm to the added sheet on its own side and creates one circle between the crossings. This again gives five circles.

In both cases choose the perturbations on each fixed interval after retaining the finite smoothings, small enough that all designated compact arcs there persist. The bounded part with its two lower left roots is unchanged. The two remaining left roots pair together and the two right roots pair together by the described upper connections. Hence the smooth quartic comparison in the preceding section contradicts \(f>0\), as desired.

## Combined conclusion in the mixed case

The reciprocal calculation of [09-center](09-center.md) at \(1/d=\sqrt s\,z\) requires \(a+f\le0\) at \(u=1\): the nonzero crossover roots would otherwise solve \((a+f)z^2=\lambda<0\), violating real-rootedness. This calculation uses only \(u\lambda\ne0\) and bounded central parameters. The wider-scale reduction there gives precisely that boundedness. The strict case of \(a+f<0\) was handled above. For equality and \(f^2-g+2b\ne0\) use the double-pole proof of 09-center, and for equality with \(f^2-g+2b=0\) the higher-pole proof above. Thus \(f\le0\) always. The angular exclusion of 09-center for \(u=1\) now applies.

Together with 08-center, the candidate conclusion is that under the outer simplicity hypotheses of 08-pure an eleven-component sequence requires \(\mu_j=o(t)\). Here \(t\) again denotes the original first scale, since a nonzero limiting ratio reduces to \(\mu=1\) as there. This leaves the case in which only \(\lambda,u\) can survive, and does not treat all homogeneous quintics \(G\).
