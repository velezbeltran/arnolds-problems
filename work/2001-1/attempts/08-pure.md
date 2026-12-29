# [2001-1](../../../catalog/2001/2001-1.json) · A pure fourth power and a transverse quintic

29 December 2026. **Candidate necessary conditions for eleven projective components**. Consider real quintics approaching \(x^4/12+G(x,y)\), with \(G\) homogeneous of degree five, \(G(0,1)\ne0\). Here no split or leading sign assumptions are needed. Normalize \(G(0,1)=1/20\) and \(G_x(0,1)=0\) by changing \(y\) by scale and shear. Assume \(G_{xx}(0,1)=\alpha\ne0\).

**Main result of this note.** Suppose also that \(G_{yy}\) has three simple complex projective roots and is coprime to \(\det D^2G\). Allow a pure cubic \(w_j y^3/6\) in the normalization below, thus adding \(w_j y\) to \(C\), and include \(\sqrt{|w_j|}\) in the maximum defining \(t\). Eleven requires
\[
 w_j,v_j=o(t^2),\qquad a_j,b_j,c_j=o(t^3).
\]
The proof proceeds in stages, first illustrating the contact calculation with \(w_j=0\), then removing that restriction and proving the other vanishings. It does not settle the remaining scales.

## Normalization and claim

Make near-identity affine changes on the sequence to write the Hessian as follows. For the first claim **assume the pure cubic coefficient of \(y^3\) vanishes after normalization**. This is an additional hypothesis. See the generalization at the end.
\[
 \begin{aligned}
 A&=x^2+G_{j,xx}+\lambda_j y^2+u_j y+a_j,\\
 B&=G_{j,xy}+2\lambda_j xy+\mu_j y^2+u_j x+v_j y+b_j,\\
 C&=G_{j,yy}+\lambda_j x^2+2\mu_j xy+v_j x+c_j,
 \end{aligned}
\]
with \(G_j\to G\) satisfying the same leading normalizations. Indeed translations kill the pure cubic in \(x\) and the pure quartic in \(y\), the shears kill \(x^3 y,xy^4\), and the two scales fix \(x^4,y^5\). The derivative is invertible at the limit. In that order translation in \(x\) controls \(x^3\), translation in \(y\) controls \(y^4\), then shear of \(x\) controls \(x^3 y\), shear of \(y\) controls \(xy^4\), and each remaining coefficient has independent scale derivative. The pure cubic in \(y\) has no such normalization freedom, as reviewer 09 pointed out. The vanishing \(G_x(0,1)=0\) ensures neither shear affects \(y^5\) to first order.

Put
\[
 t=\max\{|\lambda_j|,|\mu_j|,\sqrt{|u_j|},\sqrt{|v_j|},
          |a_j|^{1/3},|b_j|^{1/3},|c_j|^{1/3}\}.
\]
If all eleven projective components occur along the sequence, then
\[
                    c_j=o(t^3),\qquad v_j=o(t^2).
\]
The case with both coefficients negligible remains unresolved here. By [06-singular](06-singular.md), eleven requires irreducibility and at worst ordinary solitary singularities, and arbitrarily small smooth sextic perturbations preserving eleven circles exist. Thus \(t>0\) since otherwise the origin has multiplicity at least five. We may impose such smoothings with errors smaller than every prescribed positive power of \(t\).

Use \(x=tX,y=tY\). With the seven coefficients divided by their indicated powers of \(t\), written without subscripts for the moment, the determinant divided by \(t^5\) becomes
\[
  (X^2+tA_1)C_1-t B_1^2,
 \quad A_1=G_{j,xx}+\lambda Y^2+uY+a,\quad
 B_1=G_{j,xy}+2\lambda XY+\mu Y^2+uX+vY+b,
 \quad C_1=G_{j,yy}+\lambda X^2+2\mu XY+vX+c .
\]
Take a subsequence with convergent scaled parameters. In limit formulas below the same letters denote the limits.

## Local cuts

Use the complex curves of smooth sextics after any real affine rescaling and nonzero scalar multiplication of their equations. Their real curves have eleven circles. A connected conjugation-invariant piece with smooth transverse boundary must attain its Harnack maximum after capping equivariantly.

Indeed take this piece and the connected components of its complement. Each exterior component attaches only to the chosen piece. For an invariant exterior component with \(k\) attachments and capped genus \(g\), the genus gain is \(g+k-1\). If there is a real attachment, the first one merges two real circles and later ones add at most one each. Thus the real gain is at most \(g+1-1+(k-1)\). Otherwise \(k\ge2\) and the gain is at most \(g+1\). Exchanged components have no real points and make nonnegative genus contributions. The caps on invariant boundary circles use the extension of reflection across a disk, since conjugation reverses orientation and preserves the chosen side. This proves the assertion by Harnack on the capped surfaces.

In particular any invariant irreducible component of a reduced affine limit has maximal real normalization. Take its normalization minus small branch disks around all singularities, contacts with other components and points at infinity. The compact remainder persists equivariantly in the smoothings by smooth convergence, with the same capped surface. Around a finite singularity the smoothing in a small projection disk is connected, since in any splitting into independent sheet groups the product of root differences across groups would be holomorphic and nonvanishing over the disk but have positive winding on its boundary. The winding follows by continuation of the separated limit sheets as in [08-triple](08-triple.md).

## Nonzero constant in the third entry

Suppose \(c\ne0\) at the scaled limit. Substitute \(X=\sqrt t\,Z\), dividing the last determinant by \(t\). The new limit is
\[
  P(Y)(Z^2+L(Y))-Q(Y)^2,\quad
  P=Y^3+c,\quad L=\alpha Y^3+\lambda Y^2+uY+a,\quad Q=\mu Y^2+vY+b.
\]
It is reduced. The primitive component \(Z^2=Q^2/P-L\) is irreducible since the right side has odd pole order three at infinity. Any content consists of simple vertical lines. If \(Q\) does not vanish at the two nonreal roots of \(P\), the primitive double cover has two nonreal branch points and is not maximal. Indeed infinity is a real branch point, and the number of real circles is half the real branch count by the intervals of positivity after removing squares, whereas genus plus one is half the total branch count.

If \(Q\) vanishes there, each corresponding vertical line meets the primitive component twice counting multiplicities at finite points. These contacts also preclude maximality. Enlarge the persisted truncated primitive surface by attaching each truncated nonreal line and its local contact smoothings, taking the union with its conjugate additions. A line with two simple contacts adds a graph cycle and thus positive genus after capping, with no new real points. With a single contact of multiplicity two, either the primitive component has two branches there, again giving a cycle, or the local smoothing has positive capped genus. To see the latter directly, write the primitive equation near this point as \(Z^2=S(Y)\) with \(S\) analytic vanishing there. If the order is one then the two smooth branches, including the vertical line, are tangent with multiplicity two. Their local double projection has discriminant order four, so the capped genus is one. For larger odd order \(d\), projecting the primitive branch alone to \(Y\) gives discriminant order \(d\). Instead use a generic projection transverse to both tangents, keeping the primitive discriminant order \(d\) by the parameterization \(Y-Y_0=w^2,\ Z=w^d\) times a unit on \(Z\). The line adds twice the intersection multiplicity, giving order \(d+4\) on three sheets, hence capped genus \((d+4-3-2+2)/2>0\). Thus the enlarged connected invariant piece cannot be maximal. This proves \(c_j=o(t^3)\).

## Resolving the triple contact

Suppose the scaled \(v\) has nonzero limit. Return to the scaled sequence, \(c\to0\), and put
\[
 s=\max\{|c|^{1/3},(t b^2)^{1/9},t^{1/7}\},\qquad X=s^3\xi,\quad Y=s\eta .
\]
After dividing by \(s^9\), the limit along a subsequence is
\[
 \xi^2(\eta^3+d+v\xi)-(m\eta+n)^2,
 \quad d=\lim c/s^3,\quad m=\lim v\sqrt{t/s^7},\quad n=\lim b\sqrt{t/s^9}.
\]
Indeed \(t/s^6\to0\) and \(B_1=b+vs\eta+O(s^2)\) on fixed boxes. If \(m=n=0\), then \(|d|=1\). Put \(E=\max(|b|,s)\), \(\ell=\sqrt t E/s^{9/2}\to0\), and replace \(\xi\) by \(\ell Z\) before passing to the limit, dividing again by \(\ell^2\). The error from \(A_1\) is \(O(s^3/E^2)=o(1)\). The limit is
\[
 Z^2(\eta^3+d)-(\beta+\gamma\eta)^2
\]
for a nonzero affine polynomial, using the limits of \(b/E,vs/E\). Again the primitive double cover has two nonreal branch points and real branching at infinity, impossible. All changes here involve inverse scales at most fixed powers of \(t^{-1}\), so the initial smoothings do not affect the limits.

Otherwise set \(z=v\xi\) with limiting \(v\), multiplying by \(v^2\), and rename the affine polynomial to obtain
\[
               z^2(z+p)-q^2,\qquad p=\eta^3+d,\quad q=m\eta+n\not\equiv0 .
\]
The discriminant is \(q^2 D\), \(D=4p^3-27q^2\). Over a sufficiently large fixed disk in \(\eta\) and with sufficiently large fixed cutoff in \(z\), take the three bounded sheets of nearby equations. The limiting cubic is irreducible. A polynomial root would divide \(q^2\) and have degree at most two, impossible since \(z^2(z+p)\) then has degree at least three for a nonzero root. Thus the smoothed piece is connected. Explicitly, over the plane punctured at the finite discriminant values the monodromy is transitive by connectedness of the punctured normalization. Loops generating this monodromy fit inside the disk and their permutations persist by continuity. The three-sheeted projection is obtained by contour integrals as in [08-contact](08-contact.md), with discriminants converging on the fixed disk. Impose generic smoothings so all branch points are simple.

At infinity one root is asymptotic to \(-p\) and the others to \(\pm q/\sqrt p\), by substitution or rescaling around zero and the simple large root. Thus two boundary circles occur, both invariant. The real fibers at the two cuts have one and three real points respectively. Total branching inside is \(9+2\deg q\) by the argument principle. Hence the capped genus is \(3+\deg q\). Since two real arcs can account for at most two circles after capping, there must be at least \(2+\deg q\) complete interior circles. The arcs also require at least one real extremum since two of the three right ends must join each other.

## The real fold count

For constant \(q\), \(D\) has at most three real roots with multiplicity since \(p\) must equal a fixed positive constant. Four real extrema would already be necessary for the interior loops. Now take \(q=m(\eta-r)\), \(m\ne0\). At least seven real extrema are required.

* Suppose \(p(r)\ne0\). The real zeros of \(D\) lie in \(p>0\), and there are at most five with multiplicity. Indeed the derivative of \(p^3/q^2\) off \(r\) there has zeros governed by the cubic \(3p'q-2pq'\), and the domain has at most two intervals. Adding two for \(q^2\) gives at most seven. All seven are necessary so \(p(r)>0\), and every available real fold must occur. Here and below the upper counts transfer to sufficiently close equations by Rolle near the limiting zeros, using convergence with derivatives.
* Near \(r\) the two colliding roots are the upper two of the three, since the other root is \(-p(r)<0\). On both sides of this cluster there are three real roots, and the two folds take the count down to one then back to three. At every other fold the lower two roots coalesce, since the limiting double root is \(-2p/3<0\) and the other is positive. This mixed pattern prevents three interior circles. In detail, the seven folds from left to right are four births alternating with three deaths, beginning from one real strand. A death can close at most one circle, and the death near \(r\) cannot close any. Its preceding birth was of a lower pair, joined together by that birth, and the upper strand continues to the left or to a previously traversed arc outside the pair. Joining the upper two therefore gives no closed circle.
* Finally suppose \(p(r)=0\). Away from \(r\) the real zeros satisfy
\[
  4(\eta-r)(\eta^2+r\eta+r^2)^3=27m^2,\qquad \eta>r .
\]
There are at most three by Rolle since the derivative after removing positive factors has a quadratic numerator. At \(r\) the discriminant has order four. The local singularity is an ordinary cusp. Indeed its lowest terms are \(-m^2(\eta-r)^2+z^3+z^2p\). Completing the square analytically in \(\eta\) leaves order three in \(z\) since the critical \(\eta-r\) is \(O(z^2)\). Thus the local three-sheeted piece with discriminant order four has one boundary circle by the cusp parameterization, capped genus one and at most one interior circle. The two real end fibers of this small interval each have only one real root. No whole compact loop can use either one, by parity. Outside, at most three extrema remain and at least one is used by the arc joining two right ends. This gives at most one more whole circle.

In all cases the necessary count fails. This proves the second vanishing and completes the argument.

## Unrestricted first condition

Allow the pure cubic \(w_jy^3/6\) in normalized coordinates, adding \(w_j y\) to \(C\). Include \(\sqrt{|w_j|}\) in the maximum defining \(t\). Every limit \((w,c)\) of \((w_j/t^2,c_j/t^3)\) must satisfy
\[
                   4w^3+27c^2\le0 .
\]
Indeed the argument of “Nonzero constant in the third entry” applies verbatim whenever \(P=Y^3+wY+c\) has a nonreal pair. In the first scaled coordinates the only change is that \(C_1\) has the additional term \(wY\). Thus all the simple nonreal contacts and the parity at infinity used there are unchanged. In particular, a positive lower bound for \(w_j/t^2\) excludes eleven independently of the other coefficients. This argument alone does not force \(v_j=o(t^2)\) when the pure cubic is allowed.

## Three simple directions on the outer cubic

Here is a stronger obstruction with unrestricted \(w_j\). Assume the binary cubic \(G_{yy}\) is squarefree and has no common projective root with \(H_G=\det D^2G\). Keep \(\alpha\ne0\). Then every scaled limit requires
\[
                        4w^3+27c^2=0 .
\]
Thus the scaled \(P\) must have a multiple root. We will exclude three distinct real roots \(r_1,r_2,r_3\).

Take the same strip \(X=\sqrt t\,Z\) with limiting equation
\[
   P(Y)(Z^2+L(Y))-Q(Y)^2=0,\qquad
   S=Q^2/P-L ,
\]
now with \(P=Y^3+wY+c\). Use \(K\) for the normalization of the primitive component \(Z^2=S\). It is irreducible since \(S\) has odd pole order three at infinity. At each root \(r\) of \(P\) there is one marked end at \(Z=\infty\). Indeed in \(z=1/Z\) the equation is \(P(1+z^2L)-z^2Q^2=0\) with nonzero \(Y\)-derivative there. The mark belongs to \(K\) if \(Q(r)\ne0\), and to the simple vertical line \(Y=r\) otherwise. The fourth mark is the unique point of \(K\) over \(Y=\infty\). All four are real.

### The exterior connects the four marked ends

Remove small disks about the four marks and all finite singular branches of the limiting strip, using the normalization of each component. The truncated surfaces transfer to the smoothings, as do the local smoothings at finite singularities. Together these form a connected invariant strip with four boundary circles, one for each mark. In particular the complement has no other possible seams with it. We check that the four outside collars belong to one connected exterior. We use complex paths here, so no assumption on the number of real roots of \(G_{yy}\) is needed.

In the first scale \((X,Y)\) the residual affine cubic
\[
             C_*=G_{yy}+\lambda X^2+2\mu XY+vX+wY+c
\]
is reduced and every component has a simple point at infinity, by squarefreeness of \(G_{yy}\). It has no vertical component \(X=0\) and is transverse to this line at each \(r\). Regular paths on its components from the corresponding contacts to large radius transfer away from \(X=0\). They join the first three collars. In detail take \(R\) large on the strip and small fixed \(\delta>0\). For \(R\sqrt t\le |X|\le\delta\), divide the equation by \(X^2\). Near each \(r\) it is uniformly close with derivatives in \(Y\) to \(P\), by taking \(\delta\) small, \(R\) large and then \(t\) small. Hence there is a unique simple graph over this annulus near \(r\), matching both collars. The initial smoothings can always be taken negligible in these estimates.

At large radius each component of the first-scale cubic joins the ordinary outer curve
\[
                  x^2G_{yy}(x,y)+H_G(x,y)=0
\]
along a root of \(G_{yy}(1,y/x)\). For \(Rt\le |x|\le\delta\), dividing by \(x^5\) gives a uniformly small perturbation of that cubic in the slope on bounded sets, by the scaled coefficient bounds. Thus its simple graphs continue. The fourth collar joins the remaining direction of the same outer curve. Write \(y=\rho^2,\ x=\rho^3 z\) with \(\sqrt{Rt}\le|\rho|\le\delta\). Dividing by \(\rho^{12}\) gives a uniformly small perturbation of \(z^2+\alpha\), since \(A/\rho^6\) is close to \(z^2+\alpha\), \(C/\rho^6\) to 1 and \(B/\rho^6\) to zero by \(G_{j,x}(0,1)=0\). These simple graphs match the large-\(Y\) strip end and the outer cusp. In all the collar checks the errors tend uniformly to zero as \(R\) grows, \(\delta\) shrinks and the sequence advances, in that order. Fixed compact pieces between cuts can be enlarged or shrunk accordingly. The outer curve is irreducible, since its homogenization is linear in the last coordinate with coprime coefficients by hypothesis and \(\alpha\ne0\). Regular paths joining the indicated outer arcs therefore persist. This proves exterior connectivity.

### A mark separation argument

For two connected invariant pieces joined along \(k\) seams, at least one real, maximality forces every seam real and all marks on each side to lie on a single real circle of that capped side. Indeed the genus gain over the sum is \(k-1\), the first attachment merges two circles, and every subsequent seam has to split one. The first two seams can be chosen arbitrarily, proving both assertions.

Take as central piece the truncated \(K\) with finite singularity smoothings attached for all singularities **not** over a vertical component. It is connected, and every such added smoothing attaches only at one projection value. The marks toward the connected complement are the one over infinity and, for each \(r\),
* the pole over \(r\) if \(Q(r)\ne0\),
* all preimages on \(K\) over \(r\) if \(Q(r)=0\).

Indeed in the latter case the vertical line together with the smoothings of its finite contacts with \(K\) forms a connected piece \(V_r\) joining these preimages to the exterior through the vertical end. The preceding gluing observation applies. In fact all the specified preimages must lie on a single circle already on \(K\), before attaching the other finite singularity smoothings. To see this, attach those other smoothings one at a time. Each partial connected invariant surface is maximal after capping by the local cuts argument. With any real attachments the same merge-and-split count shows that distinct existing real circles never join one another. With no real attachments the old circles are unaffected. Thus the assertion follows.

A real normalization circle of \(Z^2=S(Y)\) containing the branch point over infinity covers a single closed interval of the real projective \(Y\)-line, bounded by two branch values. It is two copies of the interval joined at their ends, as is seen directly after removing square factors. The three distinct \(r\)'s are on that interval. Choose the closest \(r\) to infinity in the interval order. It must be internal, with two real preimages, so \(Q(r)=0\). These two preimages separate infinity from **all** preimages of the other two \(r\)'s on the circle.

Attach \(V_r\) first, keeping all other finite contacts elsewhere temporarily capped. The capped union is maximal, and its two seams have to merge and then split. They therefore leave the two intervening arcs of the original circle on distinct circles. Now add all finite singularity smoothings omitted from the central piece, as above. No two existing circles can merge, so infinity is still separated from the other roots' marks. But the remaining complement is connected, comprising the exterior and the remaining vertical pieces when present. Its attachments include these separated marks, a contradiction. This proves the stronger obstruction.

## One double root

Under the same outer simplicity assumptions as in the preceding section, in fact \(P=Y^3\) is necessary. We exclude \(P=(Y-r)^2(Y-r')\), \(r\ne r'\). This leaves the regime \(w_j=o(t^2), c_j=o(t^3)\), with no general conclusion yet in that regime.

It suffices to group the whole contact over \(r\) as a **connected** invariant piece \(V_r\) attaching to the primitive normalization through all points over \(r\), and also to the connected exterior. The same argument then uses the closer of \(r,r'\) to infinity on the primitive circle, separating infinity from the remaining mark. For clarity the primitive equation is still \(Z^2=S\), \(S=Q^2/P-L\). If \(Q(r)\ne0\), \(S\) has a pole of order two at \(r\), giving two normalization points. If \(Q(r)=0\) then \(S\) is regular there, and the line \(Y=r\) has multiplicity two in the strip.

Keep the other exterior connections unchanged. Around \(r\), on the annulus
\[
                 R\sqrt t\le|X|\le\delta ,
\]
there are now two sheets near \(r\), counted with branching, by the same uniform approximation to \(P\). At the outer cut they approach the branches of \(C_*\) at \((0,r)\), attaching through the exterior as before. Their squared difference is a holomorphic discriminant on the annulus, nonzero on its boundaries for suitable fixed cuts and generic perturbations. Its outer winding is positive because \(C_*\) is reduced and the two roots coincide at \(X=0\).

If \(Q(r)\ne0\), the inner winding is \(-2\). Indeed over \(|Z|=R\) these roots approach the two simple solutions with \(Y-r\) asymptotic to distinct nonzero constants divided by \(Z\) for large \(R\). Hence there is branching inside the annulus and the two-sheeted piece is connected. These inner ends give exactly the two attachments of \(K\) over \(r\), completing this case.

If \(Q(r)=0\), include in the piece the double strip along \(Y=r,\ |Z|\le R\) and its finite contacts with \(K\), retaining a seam to \(K\) for each of its branches there. More explicitly take small disjoint contact disks about the points \(Z^2=S(r),\ Y=r\), using a local projection transverse to all the branches there. Outside these disks the two vertical sheets lie in a thin tube about the line, projected onto it. At each disk choose the projection coordinate to agree with \(Z\) on the line. It may be \(Z+\kappa(Y-r)\) for a generic fixed \(\kappa\). Use this fixed projection \(Z_*=Z+\kappa(Y-r)\) on the entire punctured tube and use \(X_*=X+\sqrt t\,\kappa(Y-r)\) instead of \(X\) on the attaching annulus. The two cuts now match exactly. Indeed \(|X/X_*-1|\le|\kappa(Y-r)|/R\) on the annulus and the same approximation after division by \(X^2\) works near \(r\). The outer winding stays positive since the change tends to identity at the outer cut. At the inner cut take \(R\) sufficiently large for the chosen \(\kappa\), so only the two vertical sheets are near \(r\). On the compact punctured line between this circle and the contact disks the two vertical sheets are defined in a thin tube by uniform convergence, regardless of other sheets distant from the line.

Every component of a local contact smoothing meets at least one vertical sheet. Otherwise the product of differences across a partition separating some primitive branches from both vertical sheets has positive limiting winding at that contact, impossible for the nonvanishing product in a disconnected smoothing. Here the projection keeps every local sheet inside the small fiber box, so every group under consideration covers the base disk. Each component of the punctured two-sheet tube also meets the outer boundary by surjectivity of its finite projection.

If the assembled piece were disconnected, the annular and punctured-line sheets would therefore be two separate graphs and each contact disk would separate into two groups, one per graph. Write the difference of their \(Y\)-coordinates in the common projection, with a fixed ordering. On each contact cut its winding must be **strictly negative**. Indeed the product of all differences across the two groups is nonvanishing inside and has winding zero. Excluding just the vertical pair, the remaining product has a nonzero limit on the cut with positive winding. Each factor involves distinct limiting branches through the center, and at least one involves a primitive branch against the opposite vertical sheet. Equivalently their product extends holomorphically by bounded symmetric continuation over the puncture and vanishes there. Since the difference of the vertical graphs is nonzero on the punctured tube, its outer winding equals the sum of those negative windings. But on the attaching annulus it must then have the same negative winding at the outer cut, contradicting the positive discriminant winding. This proves connectivity and the asserted exclusion of a double root.

## The unrestricted linear term under the outer simplicity hypotheses

With \(G_{yy}\) squarefree and coprime to \(H_G\) as above, the conclusion \(v_j=o(t^2)\) also holds **without** setting \(w_j=0\). By the preceding arguments \(P=Y^3\) in the scaled limit. Suppose \(v\ne0\). Repeat the triple contact calculation, using
\[
 s=\max\{|w|^{1/2},|c|^{1/3},(tb^2)^{1/9},t^{1/7}\}
\]
on the scaled sequence. Write \(p=\eta^3+e\eta+d\), with \(e=\lim w/s^2\).

When the affine \(q\) is nonzero, the same limiting \(z^2(z+p)-q^2\) argument works with the following modifications.

1. For nonzero constant \(q\), \(D=4p^3-27q^2\) still has at most three real zeros. For \(q=m(\eta-r)\) with \(p(r)\ne0\), the domain \(p>0,\ \eta\ne r\) has at most three intervals. The derivative bound on \(p^3/q^2\) gives at most six real roots with multiplicity, hence at most five by odd degree. If \(p(r)>0\) the same mixed death obstruction applies. If \(p(r)<0\), all limiting collisions involve only the lower two roots, including at \(r\). Thus for perturbations the leftmost fiber's single real root continues as the highest root all the way to the right cut. This joins the large end at the left to the small positive end at the right. The two real arcs therefore lie on a single circle after capping, since the large ends are paired by one cap and the two small ends by the other. Hence at least four interior loops are required, impossible with seven folds.
2. For \(p(r)=0\), away from \(r\) use
\[
      4(\eta-r)(\eta^2+r\eta+r^2+e)^3=27m^2 .
\]
The derivative on the left is a square times a quadratic. Thus there are at most three real solutions with multiplicity. Indeed off the at most two sign-changing critical points the function is strictly monotone, and multiplicities at a solution use only the quadratic factor. The same cusp calculation applies.

It remains to justify the finer cut when the first limiting affine \(q\) vanishes. In this case \(p\ne\eta^3\) by the definition of \(s\). The substitution by \(\ell\) as before gives
\[
                Z^2p(\eta)-(\beta+\gamma\eta)^2,\qquad
                (\beta,\gamma)\ne(0,0).
\]
The primitive double cover still branches at infinity, now with \(Z\to0\), because its right hand side has odd order one or three there. A nonreal pair of roots of \(p\) gives two nonreal branch values and contradicts maximality. In the remaining cases \(p\) has either three simple real roots or one double and one simple real root.

The marked separation argument applies again. We give the new collar checks here. The residual curve at the preceding scale \((\xi,\eta)\) is the graph \(p(\eta)+v\xi=0\). This graph is transverse at simple contacts and has a quadratic tangency at a double one. In the intermediate annulus \(R\ell\le|\xi|\le\delta\) the divided equation near such contacts is uniformly close to \(p(\eta)+v\xi\), with controllable errors as before. Indeed the coefficient of the squared leading factor is \(\xi^2+O(t/s^6)\) with \(t/s^6=o(\ell^2)\), and the subtractive square costs \(O(\ell^2)\). Simple ends join the graph. At a double contact the two-sheet annulus is connected because its outer boundary already has transitive monodromy by the tangency. For a vertical component include the tube and contact pieces as before, each joining the annulus. The same transverse shear of size \(O(\ell)\) matches the cuts.

For the connection to infinity of this finer strip, the annulus \(Rs\le|Y|\le\delta\) carries a residual graph \(X\sim-Y^3/v\), joining the preceding graph to \(C_*\). Here and below \(\sim\) means relative error tending to zero by taking \(R\) large, then \(\delta\) small, then advancing the sequence. To see it, substitute \(X=Y^3 h\) and divide by \(Y^9\) near \(h=-1/v\). The error from \(A_1\) is \(O(t/|Y|^6)\) and from the square term is \(O(t(|Y|+|b|)^2/|Y|^9)\). All other errors follow directly from the coefficients of \(C_1\). At \(Y=i y,\ Rs\le y\le\delta\), there are also two separated graphs
\[
              X\sim \pm\sqrt t\, (vY+b)/\sqrt{Y^3}.
\]
Indeed \(|vY+b|\gtrsim y+|b|\) on that ray. Substituting the right side times a bounded unknown and dividing the equation by \(t(vY+b)^2\) gives its square minus one up to small error. In detail \(t/|X|^2=O(y)\) near either candidate, \(|X|/y^3=O(R^{-7/2})\) by the scale bounds, and \(B_1-(vY+b)=O(y^2+|X|)\). These graphs match the finer strip infinity end at \(y=Rs\), since \(X=s^3\ell Z\), and the first strip primitive curve near \(Y=i\delta\). Use the scaled sequence coefficients \(b,v\) throughout these estimates.

That first primitive curve is connected since \(Q^2/Y^3-L\) still has an odd pole at infinity. It reaches the outer cusp. Also \(C_*\) is regular at zero since \(v\ne0\), and the component through zero reaches the outer curve at a simple slope. Thus all outside ends of the finer strip belong to one connected exterior by the preceding outer argument. The mark separation contradiction excludes this last case, proving \(v_j=o(t^2)\).

## The constant mixed entry

Still under the outer simplicity assumptions we now obtain \(b_j=o(t^3)\). Otherwise use the first strip with \(P=Y^3,\ Q=\mu Y^2+b,\ b\ne0\). Its primitive component is the whole strip and has two marked points, the branch points over zero and infinity. The complement is connected. At zero, use the same annulus \(R\sqrt t\le|X|\le\delta\) as for the double contact, now with three sheets near \(Y=0\) because the limiting polynomial there is \(Y^3\). The inner cut has a single boundary circle since \(Y^3\sim b^2/Z^2\) gives a three-cycle. The outer ends all reach the ordinary outer curve along the reduced \(C_*\), as before. The mark at infinity attaches by the same cusp comparison.

Consequently these two marks lie on the same normalization circle and remain together after attaching any selection of the finite singularity smoothings. Indeed each partial piece is maximal after capping. Adding a finite smoothing never joins distinct old circles, and the two exterior seams to a connected piece require the marks to remain together. The circle projects to the positive interval \(0\le Y\le\infty\) since \(S\sim b^2/Y^3\) near zero.

All roots of
\[
 E=Y^3 L-Q^2
   =\alpha Y^6+\lambda Y^5+(u-\mu^2)Y^4+aY^3-2\mu bY^2-b^2
\]
must be real and strictly negative. For nonreal roots an odd order contradicts maximality by nonreal branching. Even order gives two branches through a nonreal singularity. Attaching that local piece and its conjugate to the truncated normalization adds positive genus by the two attachments at each, without adding real points. At a positive root odd order would put a branch point inside the interval of the marked circle. Even order gives two real preimages separating the marks, so the attachment at that point would split them, also impossible. Finally zero is not a root. But a polynomial with all roots strictly negative cannot have zero linear coefficient. This contradiction proves the claim.

Thus the still unresolved first-scale cases under the outer hypotheses have at least one of \(\lambda,\mu,u,a\) nonzero, with \(b=c=v=w=0\) in the scaled limit.

## A central scale with nonzero \(\mu\) and \(a\)

Keep the outer simplicity assumptions. Suppose the scaled limits satisfy \(\mu a\ne0\) and write \(s=t^{1/4}\). A sequence with eleven components **cannot** satisfy simultaneously, in the first scaled variables,
\[
       w=O(s^2),\qquad c=O(s^3),\qquad v=O(s),\qquad b=O(s^{3/2}).       \tag{A}
\]
Here and below the estimates concern scaled coefficients before passage to the limit. In particular for (A) we still allow the full pure cubic term. Further relative rates remain to be studied.

Use \(X=s^2 Z,\ Y=s\eta\), dividing the first scaled determinant by \(s^7\). On a subsequence we obtain
\[
        \Psi=(Z^2+a)\big(p(\eta)+E(\eta)Z\big)-\beta^2,\qquad
        p=\eta^3+d_1\eta+d_0,\quad E=2\mu\eta+e .
\]
Here \(d_1,d_0,e,\beta\) are the respective limits of \(w/s^2,c/s^3,v/s,b/s^{3/2}\). The term \(B_1/s^{3/2}\) tends to \(\beta\) since every other term is \(O(s^2)\) before division.

### Four outer connections

Two marks are over \(\eta=\infty\), at the simple roots of \(Z^2+a\). Two more are over \(Z=\infty\), at the finite root of \(E\) and on the square-root pair \(\eta\sim\pm\sqrt{-2\mu Z}\). The limits give simple separated collars in the corresponding coordinates. The marks over \(\eta=\infty\) connect to the primitive first strip over \(Rs\le|Y|\le\delta\), since \(C_1/Y^3\) is close to 1 near the stated values of \(Z\) while \(B_1^2/Y^3\) and \(A_1-a\) are small. For the \(B_1\) term use \(|B_1|\lesssim|Y|^2+s^{3/2}+s|Y|+s^2\). The primitive first strip \(Z^2=\mu^2Y-L(Y)\) is connected and attaches at infinity to the usual outer cusp.

For \(Rs^2\le|X|\le\delta\) use \(Y=\sqrt X h\). On bounded \(h\)-sets the first scaled determinant divided by \(X^{7/2}\) approaches \(h^3+2\mu h\), uniformly up to small errors. Indeed \(t/|X|^2\le1/R^2\), \(v=O(s)\), and the mixed square costs
\(O(t(|X|^2+s^3)/|X|^{7/2})\).
Thus the simple root zero and the other two roots give the indicated collars at \(Z=\infty\). They reach the regular part of \(C_*=0\) after the small cut at zero, since the two tangents \(X=0,\ \lambda X+2\mu Y=0\) there are distinct. As before every such component reaches the connected outer curve. Consequently the exterior pieces attaching to all four marks are joined. Both pairs of collars may be cut disjointly since the first uses bounded \(Z\) and the second \(|Z|\ge R\).

The central piece obtained by transferring the truncated normalization and attaching all finite singularity smoothings is connected. For \(\beta\ne0\) the polynomial is irreducible as a cubic in \(\eta\) over \(\mathbb C(Z)\). A rational root would have a pole at each root of \(Z^2+a\) by the equation, and comparison of the pole orders on the two sides would give a multiple of three equal to one. For \(\beta=0\) the components are distinct, with connected incidence graph over finite points by the explicit factors. In either case there are already real seams over \(Z=\infty\), so the gluing observation forces all seams real and all four marks on one capped central circle. In particular \(a<0\).

### Nonzero \(\beta\)

Use the trigonal projection to \(Z\). At each of the two poles \(Z^2+a=0\) it has ramification index three at a single smooth point, by the implicit function theorem using \(1/\eta\). At infinity the square-root pair contributes one simple ramification. The remaining discriminant numerator
\[
      -4(d_1+2\mu Z)^3(Z^2+a)^2
      -27\big((d_0+e Z)(Z^2+a)-\beta^2\big)^2
\]
has degree seven and is nonzero at the poles. Transfer the trigonal projection on a compact base with small disks about the two poles and infinity removed. All three roots stay bounded there and the projection persists by the same contour argument as before. Fill in the marked collars topologically by the unperturbed disks above each removed disk. This is possible equivariantly since the unbranched coverings on their boundary vary by a small isotopy. This describes precisely the capped central surface, retaining the two cubic ramification points and the simple one at infinity. The other branch orders sum to seven by the argument principle for the monic discriminant, making the capped genus four by Riemann–Hurwitz.

Maximality requires five real circles. The four circles free of marks miss \(Z=\infty\), so their projections have at least eight extrema. They cannot use a pole fiber since the only point above each pole is marked. This contradicts the seven available branch orders.

### Zero \(\beta\)

Write \(D=\gcd(p,E)\) monic. Besides the two lines \(Z=\pm\sqrt{-a}\) there is the rational graph
\[
      Z=-\frac{p/D}{E/D},
\]
and possibly the line \(D(\eta)=0\). The normalization of the graph is parameterized by \(\eta\). Its point over \(\eta=\infty\) is the square-root mark at \(Z=\infty\). For each vertical line \(Z=z_0\) the graph contacts are the roots of the monic polynomial \(p/D+z_0 E/D\) of degree at least two. These two lists have the same arithmetic mean counting multiplicities since their coefficients of next-to-highest degree coincide. They are disjoint by coprimality.

All contact points on the graph are real. Indeed after removing its truncated normalization, the complementary pieces are joined via the exterior: each line has an outer mark and each finite contact smoothing meets a line. The real mark at infinity then forces all seams real. We claim all the graph contacts of one vertical line form a block in the real linear order of \(\eta\), relative to the contacts of the other. To see it, attach to the truncated graph just the first vertical line and its contact smoothings, temporarily leaving all other seams capped. This is one connected addition even in the event of a triple contact with the additional line. If there are two or more distinct attachment points on the graph, the intervening open arcs on the original circle now belong to separate circles. Indeed with the first attachment merging, all subsequent ones must split. After each split the two intervals on the original graph on either side of the new cut stay separate, since the partner mark is always outside those original intervals. The rest of the pieces are still connected through their exterior marks, so the graph's infinity point and every contact with the other vertical line lie on the same remaining arc. This prohibits any of the other contacts between two contacts of the first line in the finite order. Exchange the two lines for the same assertion. The two finite lists must therefore be strictly separated, impossible by their common mean. This concludes the exclusion under (A).

## Wider central scales and a cubic envelope

Keep \(\mu a\ne0\), replacing the central scale by
\[
  s=\max(t^{1/4},|w|^{1/2},|c|^{1/3},v^2,|b|^{2/3},(|v|\sqrt t)^{1/3}).
\]
By (A), pass to \(s/t^{1/4}\to\infty\). Put \(X=\sqrt t\,Z,\ Y=s\eta\). The first scaled determinant divided by \(ts^3\) tends to
\[
    (Z^2+a)(p(\eta)+eZ)-q(\eta)^2,\qquad
    p=\eta^3+d_1\eta+d_0,\qquad q=\gamma\eta+\beta ,
\]
where \(d_1,d_0,e,\gamma,\beta\) are the limits of \(w/s^2,c/s^3,v\sqrt t/s^3,v/\sqrt s,b/s^{3/2}\), respectively. At least one is nonzero.

The two ends at \(\eta=\infty\) near \(Z^2=-a\) again reach the primitive first strip, since \(\sqrt t\ll s^2,\ |v|\lesssim\sqrt s,\ |v|\sqrt t\lesssim s^3\). In the previous collar proof the bound on \(B_1\) is now \(O(|Y|^2+s^{3/2}+\sqrt s\,|Y|+s^2)\). For the remaining ends use the three sheets in a small fixed \(Y\)-disk above \(R\sqrt t\le |X|\le\delta\). Their count is three by comparison to \(Y^3\) on the boundary, since after division by \(X^2\) the errors from the first and mixed entries have factors \(t/X^2\), and \(C_1\) is close to \(Y^3\) on this disk. Fix its radius first, then make \(\delta\) small, \(R\) large and the sequence sufficiently advanced. At \(|X|=\delta\) all ends reach the outer curve by the same \(C_*\) argument, as \(\mu\ne0\). Each covering component over the annulus reaches this outer cut. At the inner cut the scaled equation at \(|Z|=R\) has precisely three bounded \(\eta\)-roots by its degree and nonzero leading coefficient, so these are all the same sheets. These collars again connect to one exterior.

We first exclude \(e\ne0\). If \(q\equiv0\), the separated equal-mean argument above applies with \(E=e\) constant, including the mark at infinity of the graph and the two marks on the lines. Otherwise project to \(\eta\). The limit cubic in \(Z\) is irreducible: a polynomial root would have \(\deg Z\le1\) by \(Z^2+a\) dividing \(q^2\), impossible on comparing degrees with \(eZ+p\). The three ends at infinity project with degree one, two approaching the roots of \(Z^2+a\) and one asymptotic to \(-p/e\). The latter also accounts for all three roots at the large-\(Z\) cut as one boundary circle (a pole of order three). Thus the central connected piece is attached to the connected exterior at three marks including a real one. Maximality requires \(a<0\) and all three marks on one capped circle.

Normalize by \(Z=\operatorname{sgn}(e)\sqrt{-a}\,z\), dividing by the positive factor \(|e|(-a)^{3/2}\), and rename \(p,q\). Thus
\[
                     (z^2-1)(z+p)-q^2=0
\]
where \(p\) has positive cubic coefficient. The discriminant in \(z\) has degree twelve in \(\eta\), since two roots remain separated near \(1,-1\) and the other grows cubically. On a sufficiently large fixed \(\eta\)-disk the bounded roots of the perturbed equations give the usual analytic trigonal covering with total branching twelve and three unbranched boundary circles as above. Changing from the \(Z\) cut to this cut only changes the collars of the ends. The capped genus is four. Four circles must be free of the marks. At least **ten** real folds are needed after generic smoothing. Indeed the four interior loops require at least eight. Counting also the arcs, from three real sheets at each end the first fold reduces the count to one. Thus not all three arcs can connect opposite ends, and two more extrema are needed.

Here is an upper bound on the real folds. At a limiting repeated root \(z=-u<0\) the equations give
\[
     q=\pm Q(u),\qquad p=T(Q(u)),\qquad
     Q(u)=\frac{u^2-1}{\sqrt{2u}},\quad T(Q(u))=\frac{3u^2-1}{2u}.
\]
The parameter \(Q\) increases from \(-\infty\) to \(+\infty\) with positive derivative. Differentiation gives
\[
 T'=\sqrt{2/u},\qquad T''=-2/(3u^2+1),\qquad
 T'''=24\sqrt2\,u^{5/2}/(3u^2+1)^3.
\]
The last expression is positive and strictly unimodal, with nondegenerate maximum. Thus \(p=T(q)\) and \(p=T(-q)\) together admit at most eight solutions counting multiplicities. Indeed the branch with nonpositive affine slope inside \(T\) has strictly positive third derivative for the difference, while the other third derivative has at most two zeros counting multiplicity. Apply Rolle three times.

These counts bound the discriminant orders as well. For \(q\ne0\) the two critical values in \(p\) are distinct since \(T\) increases. Each discriminant zero is simple as a function of \(p\), since the derivative of the equation in \(p\) is nonzero there and the repeated root is not triple. Indeed the latter would require \(p=3u\), incompatible with the displayed value. At \(q=0,p=1\), the two analytic factors \(p-T(q),p-T(-q)\) exhaust the discriminant up to a unit by analytic division, since at \(q=0\) the discriminant is \(4(p^2-1)^2\). In all these cases the coalescence is the lower pair: the third root is \(2u-p=(u^2+1)/(2u)>0\).

The only other possibility is \(q=0,p=-1\), giving an upper-pair collision. Its discriminant order along the parameter line is two: the quadratic part in \(p+1,q\) is a positive multiple of \((p+1)^2+2q^2\), by expansion at \(z=1\), and \(q\) then has nonzero slope. Therefore attaining ten folds would require both upper folds near this value, and the other eight folds lower. Around the upper collision the limiting discriminant is strictly positive on both punctured sides. Thus the upper folds are a death and then birth. Of the four three-sheet intervals between successive births and deaths, at least one has different coalescing pairs at its ends since there are also lower folds. Such an interval cannot close a circle by the adjacent-pair count: the newborn pair are joined and only their own death closes a loop. The initial death closes none, so at most three loops are possible, a contradiction.

## Wider scales with \(e=0\)

We claim \(p=\eta^3\). In this argument denote by \(K_0\) the primitive first strip, with equation \(Z^2=\mu^2 Y-L(Y)\), and by \(K\) the new primitive part
\[
                         Z^2=q^2/p-a.
\]
If \(q\equiv0\), take both lines \(Z^2=-a\) for \(K\). In general \(K\) is either irreducible or two graphs, each meeting \(\eta=\infty\) once in the latter case. Use normalized components first, cutting out singularities before any smoothing. Both ends over \(\eta=\infty\) attach to \(K_0\) over \(Y=0\) by the collars above. The normalization of \(K_0\) has one additional outer attachment at \(Y=\infty\). In the discussion below finite singularities of the primitive parts other than vertical contacts can be filled by their local smoothings, or left capped temporarily. Attaching one never merges distinct old circles on a connected invariant piece, as proved above.

Suppose \(p\) has at least two distinct roots. For each distinct root \(r\) form a group taking the preimages on the normalization of \(K\) above \(r\) as its attachments on that side, and including any vertical contact pieces as well as the collars toward larger \(X\). These groups can be cut separately and connected up to the outer side as follows.

Put \(h=\min(s^2,s^3/|v|)\), omitting the second choice at zero. Then \(h/\sqrt t\to\infty\). On \(R\sqrt t\le|X|\le\delta h\), near a root of \(p\), use the equation divided by \(X^2 s^3\). On bounded \(\eta\) it is close to \(p\), up to errors small by \(R\) large and \(\delta\) small. Indeed \(B_1=O(s^{3/2}+|X|)\), while \(t/s^3\to0\). At \(X=h\chi\) away from \(\chi=0\) the limiting equation becomes
\[
                   p(\eta)+\chi\,E_*(\eta)=0,\qquad
 E_*(\eta)=\lim(2\mu h\eta/s^2+v h/s^3)
\]
after a subsequence. This affine \(E_*\) is nonzero. Hence the three roots are simple for generic small nonzero \(\chi\), since each root shared by \(p,E_*\) is simple in \(E_*\), and the remaining equation is a nonconstant rational graph. At a double root of \(p\) the outer two-sheet discriminant thus has strictly positive winding on \(|\chi|=\delta\). The same winding argument of “One double root” applies, including if \(q=0\) or vanishes at the contact. In fact at a double root either \(q(r)\ne0\), giving an inner order \(-2\), or the vertical multiplicity is two and the graphs of a disconnected piece would give negative winding by the finite contacts. The shear here is \(Z_*=Z+\kappa(\eta-r)\) with \(X_*=\sqrt t Z_*\), negligible at the outer cut, and the affine shift in \(\eta\) can be confined near the chosen root by using different outer cuts joined by a small collar. At a simple root the annulus is one sheet, including any simple vertical component by its finite contacts. Thus every group is connected. Farther out, all outer ends of the groups attach to a connected exterior away from \(K_0\) by the three-sheet annulus argument above and the paths through \(C_*\).

Every root group must be real. First when \(a>0\) the two conjugate seams from \(K_0\) toward \(K\) and the real outer seam all go to the same connected complement, since each primitive component of \(K\) reaches a root group. This contradicts the attachment criterion. For \(a<0\), there are two real points over infinity, one on each local sheet. Now take the connected central piece made of \(K_0\) and \(K\) joined just at the two infinity seams of \(K\), with their other finite singularities filled except for vertical contacts. The remaining exterior is connected and attaches at \(K_0\)'s outer end as well as all root preimages on \(K\). All these seams therefore are real, proving the assertion without any branch count.

The outer end on \(K_0\) and all the root marks on \(K\) must lie on one central circle. If \(K\) is irreducible, the two seams joining it to \(K_0\) first merge and then split, so the two infinity points of \(K\) lie on one real normalization circle. All root preimages must belong to one arc between them. This forces at least one real branch point on that circle: an unbranched circle covering the entire base places the two preimages of any regular fiber on different arcs between infinity points. Thus the circle projects to an interval with two branch endpoints, and a single arc between the infinity points projects to the part from infinity to one branch endpoint. All the roots are there. Attach first the group over the nearest root to infinity along that interval. This root is internal since another root lies farther on. Its two preimages split the arc, separating the farther marks from the \(K_0\) mark. Yet the remaining connected exterior attaches to both. This is impossible.

If \(K\) is two graphs, the two real lines of parameters cut at infinity have become two disjoint arcs on the central circle, each containing one attachment per distinct root in the ordinary linear order or its reverse. This follows by first attaching the two normalized graphs to \(K_0\), a tree gluing, then filling the remaining ordinary finite singularity pieces. More explicitly the arcs may be subdivided by those later fillings, but no two old circles merge. One may instead attach a selected root group before any of those fillings. Choose two different roots \(r_1,r_2\). One choice \(r_i\) has the property that the two marks of the other root do not both lie on the open arc between the two \(r_i\)-marks containing the \(K_0\) outer attachment. Indeed starting at that outer attachment, take the first encountered of the four marks. Attaching its group splits the circle at its two marks, separating at least one mark of the other group from the outer attachment. Later finite fillings cannot undo the separation. This contradicts connectedness of the remaining exterior. The claim \(p=\eta^3\) follows.

### Final flex when \(p=\eta^3\)

Since the wider scale has at least one nonzero limiting parameter, \(q\not\equiv0\). If \(\gamma=0\), then the primitive cover \(Z^2=\beta^2/\eta^3-a\) has a nonreal branch pair, contradicting maximality. Therefore
\[
 s\asymp v^2,\qquad w=o(v^4),\quad c=o(v^6),\quad
 b=O(|v|^3),\quad t=o(|v|^{10}).
\]
The last relation follows from \(e=0\). Set
\[
 l=\max\{|w|^{1/2}, |c|^{1/3},(t b^2 v^2)^{1/9},(t v^4)^{1/7}\}
       =o(v^2),\qquad X=(l^3/v)\xi,\qquad Y=l\eta .
\]
Dividing the first scaled determinant by \(l^9/v^2\) gives again
\[
 \xi^2(\xi+\widetilde p(\eta))-\widetilde q(\eta)^2
\]
in the limit. Here \(\widetilde p=\eta^3+\lim(w/l^2)\eta+\lim(c/l^3)\) and
\(\widetilde q=\lim v\sqrt t(b+vl\eta)/l^{9/2}\).
Indeed \(t v^2/l^6\le l/v^2\), the \(XY\) and \(X^2\) corrections in \(C_1/l^3\) have sizes \(O(l/|v|+l^3/v^2)\), and \(B_1-(b+vY)=O(l^2+l^3/|v|)=o(|v|l)\) on compact boxes. Thus the unrestricted flex argument excludes \(\widetilde q\not\equiv0\).

In the remaining case \(\widetilde p\ne\eta^3\). Put \(B_*=\max(|b|,|v|l)\), replace \(\xi\) by \(\ell Z'\) for \(\ell=|v|\sqrt t B_*/l^{9/2}=o(1)\), and divide again by \(\ell^2\). The first entry correction is \(O(l^3/B_*^2)=o(1)\). The limit is the same finer strip \((Z')^2\widetilde p-\widetilde Q^2\) with nonzero affine \(\widetilde Q=\lim(b+vl\eta)/B_*\). The local mark groups attach to the residual graph \(\xi=-\widetilde p\) as in the unrestricted flex calculation. Here are the outside connections in this version.

* At \(|X|=R l^3/|v|\) all three roots in the small fixed \(Y\)-disk are accounted for by the three roots of \(\widetilde p+\xi=0\) on the rescaled cut. As in the three-sheet annulus argument, \(t/|X|^2\to0\) uniformly up to \(|X|=\delta\), so this collar reaches \(C_*\) and the exterior.
* Along \(Y=i y,\ Rl\le y\le\delta v^2\), the two smaller roots are again \(X\sim\pm\sqrt t(b+vY)/\sqrt{Y^3}\). To check this, \(|Xv/Y^3|=O(R^{-7/2})\), \(t/|X|^2=O(y/v^2)\), and \(B_1-(b+vY)=O(y^2+|X|)=o(|v|y)\) near those roots by \(y\le\delta v^2\) and \(v\to0\). They join the finer strip infinity end to the wider primitive cover \(Z^2=(\gamma\eta+\beta)^2/\eta^3-a\) near its pole at zero. This latter cover is connected by odd pole order, reaches its own two infinity marks, and attaches there to \(K_0\) which reaches the exterior. Only regular paths on the normalized primitive components avoiding contacts are needed here.

Thus the finer strip separation contradiction applies once more. All inverse scales used above grow at most polynomially in \(t^{-1}\) by the defining maxima and \(t=o(|v|^{10})\), so the initial smoothings remain negligible.

Combining these cases, **\(\mu a=0\)** in every first scaled limit under the outer simplicity assumptions. In addition \(w=c=v=b=0\). The configurations with \(\mu a=0\) and the nonsimple outer slopes are not resolved by this argument.

## Removing the condition \(\mu\ne0\)

Under the same outer simplicity assumptions we can strengthen the conclusion to **\(a=0\)**, still in the first scaled limit. Suppose henceforth \(a\ne0,\ \mu=0\). We retain the scaled sequence notation, so the coefficients tending to zero need not vanish in the sequence.

### The first strip and the remaining parameters

The primitive \(K_0\) now has equation \(Z^2=-L(Y)\) and the strip also contains the triple line \(Y=0\). Its two contacts with \(K_0\) and the mark over infinity attach to one connected exterior. Indeed each contact smoothing meets the tube of the triple line by the cross-difference argument: a group containing only primitive branches would have positive resultant winding against its complement. Each component of the punctured tube reaches the large-\(Z\) cut and then the outer curve by the same three-sheet annulus over \(R\sqrt t\le |X|\le\delta\). The outer cut reaches reduced \(C_*\), which remains regular there for sufficiently small fixed generic \(\delta\). For the tube one can use the same transverse shear at both contacts, increasing \(R\) after choosing the shear, just as for the double line. No connectivity of the tube alone is needed.

It follows that \(a<0\), and that all the roots of \(L\) are real and strictly on the same side of zero. Indeed the two contacts and infinity must belong to one normalization circle. A nonreal pair of roots of this cubic contradicts maximality. On the interval from zero to its marked end at infinity there can be no odd-order root. A double root there would have two real preimages separating the mark at infinity from the two contacts at zero, contradicting the split forced by attaching its smoothing first. Consequently \(\lambda\) and \(u\) are both nonzero, by expanding the real linear factors of \(L\).

Use the modified scale
\[
 s=\max(t^{1/3},(|\mu|\sqrt t)^{1/2},|w|^{1/2},|c|^{1/3},
              v^2,|b|^{2/3},(|v|\sqrt t)^{1/3})
\]
and the same \(X=\sqrt t Z,\ Y=s\eta\). On subsequences put
\[
 M=\lim\sqrt t/s^{3/2},\qquad k=\lim 2\mu\sqrt t/s^2 .
\]
The limiting equation after division by \(ts^3\) becomes
\[
 (Z^2+a)\big(p(\eta)+(k\eta+e)Z+\lambda M^2 Z^2\big)
               -(\gamma\eta+\beta+u M Z)^2 .
\]
The other parameters are as in the wider-scale argument. The extra terms involving \(G_{j,yy}\) vanish since \(G_{j,yy}\) is \(Y^3\) plus terms divisible by \(X^2\), and \(G_{j,xy}(0,Y)=0\). If \(M\ne0\) or \(k\ne0\), then \(\gamma=0\). Indeed in the first case \(s=O(t^{1/3})\), and in the second \(s=O(t^{1/4})\), so \(|v|/\sqrt s=O(s^{5/2}/\sqrt t)=o(1)\).

The collars to \(K_0\) still use \(Rs\le|Y|\le\delta\). Here \(t/|Y|^3\) is small, \(|\mu|\sqrt t/|Y|^2\) is small, and the earlier \(B_1\) bound applies. For the ends at large \(Z\) use precisely the three-sheet annulus argument since the reduced cubic still reaches only simple outer slopes. This argument works for either sign or zero limit of \(\mu\).

### When \(M=0\)

If \(k\ne0\) the argument under (A) applies unchanged with \(k\) as the linear coefficient of \(E\). If \(k=0,\ e\ne0\) use the cubic envelope or equal-mean argument unchanged.

For \(k=e=0\) apply the wider-scale mark proof with
\[
 h=\min(s^{3/2},s^2/|\mu|,s^3/|v|),
\]
omitting denominators zero. Again \(h/\sqrt t\to\infty\). The bound on the mixed term in the annulus remains \(B_1=O(s^{3/2}+|X|)\), now with \(t/s^3=o(1)\). The outer comparison at \(X=h\chi\) becomes
\[
                p(\eta)+\chi E_*(\eta)+\Lambda\chi^2,
                \qquad \Lambda=\lambda\lim h^2/s^3.
\]
At least one of \(E_*,\Lambda\) is nonzero. This equation has generically simple \(\eta\)-roots as \(\chi\) varies. If the affine coefficient \(E_*\) has nonzero slope the discriminant of the depressed cubic cannot vanish identically: the cube of a nonconstant linear polynomial is not a squared polynomial times a constant. If its slope is zero the varying constant coefficient gives the same conclusion. Thus the local winding and attachment proofs through \(p=\eta^3\) remain valid. Because \(M=k=e=0\), some other scaled parameter realizes the maximum defining \(s\). Hence \(p=\eta^3\) again requires \(q\ne0\), and nonreal branching excludes \(\gamma=0\). Use the final flex proof unchanged for \(\gamma\ne0\); the only outer hypothesis needed there is the three-sheet annulus with reduced \(C_*\).

### When \(M>0\)

Now the limit is
\[
                (Z^2+a)(\eta^3+U(Z)\eta+V(Z))-B(Z)^2 ,
\]
with \(U\) affine or constant, \(V\) genuinely quadratic and \(B\) genuinely linear, by \(\lambda u\ne0\). On removing any vertical component the primitive equation is the cubic in \(\eta\)
\[
                       \eta^3+U\eta+V-B^2/(Z^2+a)=0 .
\]
There are one or two simple poles of its constant term, according as \(B\) vanishes at one or neither root of \(Z^2+a\). The primitive equation is irreducible by the same rational-root pole test as before. Over each uncanceled pole is one smooth point of index three. At infinity there is one point of index three as well, since \(\eta\) grows as a nonzero constant times \(Z^{2/3}\) on the three sheets, by rescaling and the simple limiting roots. These marks are real. For \(m\) uncanceled poles, the discriminant after clearing their squared denominator has degree \(2m+4\) by the quadratic term in \(V\), with no zeros at those poles.

If \(m=2\), transfer the projection outside the three marked disks and cap with the model coverings as above. The total branch order is \(8+6=14\), giving genus five. All three marks attach to one connected exterior, leaving five complete circles projecting away from infinity. They require at least ten extrema in the eight available orders. This is impossible.

If \(m=1\), remove also a small disk in the base about the canceled root \(Z_0\). Let \(d\) be its discriminant order for the primitive cubic and \(j\le3\) the number of boundary circles over this cut. The remaining capped primitive piece is connected by transitive monodromy. Its degree-three covering retains the two index-three marks and \(6-d\) other branch orders outside the cut. The \(j\) caps over \(Z_0\) add \(3-j\) orders by extending the boundary cycles. The genus is therefore
\[
                    (4+6-d+3-j-4)/2=(9-d-j)/2.
\]
The remaining exterior is connected. The vertical line at \(Z_0\) carries the mark toward \(K_0\) and all its finite contacts have connected local smoothings, joining every primitive branch near the cut to this line. More explicitly one can take small separate bidisks at the finite contacts, each containing the corresponding portion of the primitive curve over the removed base disk. The vertical component is transverse to the bidisk boundaries along its cylinder, and the perturbation pieces attach there by reducedness and smooth convergence on the seams. The two other marks reach the same exterior as already shown.

All \(j\) seams and both retained marks must therefore be on a single capped circle. The other circles require \(9-d-j\) extrema outside the disks, so \(9-d-j\le6-d\). Thus \(j=3\) and equality holds. Each new cap is then unbranched and all three points over \(Z_0\) are real on the one marked circle. No ordinary extrema are left on that circle. Its two index-three points are locally monotone on the real locus as well. Its projection to the real projective line is therefore a covering, impossible with three points over \(Z_0\) and only one at infinity. This excludes the last case.

We conclude that, under the stated outer simplicity assumptions, only \(\lambda,\mu,u\) can survive the first scaling. The next question concerns the triple contact when \(a=0\); the argument here used the two distinct marks \(Z^2=-a\).
