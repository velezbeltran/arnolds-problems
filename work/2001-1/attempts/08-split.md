# [2001-1](../../../catalog/2001/2001-1.json) · Triple contact with a surviving pole

29 December 2026. Candidate continuation of [09-split](09-split.md). Assume its pole case after reduction to \(b=u=0,\ d\ne0\), with \(T=Y^3\), hence \(w=c=0\). In the chart \(h+ex=1,\ X=x\), the surviving quartic is
\[
 Y^3+pY+Q=0,\qquad
 p=2\mu X+(3\alpha-2e\mu)X^2,\qquad
 Q=vX+(\lambda-2ev)X^2+(\beta-e\lambda+e^2v)X^3-d^2X^4 .
\]

## The linear coefficient

I obtain restrictions on the outstanding case of nonzero \(v\). Suppose \(v\ne0\). The cap over zero is smooth and totally ramified. As in 09-split, retaining the transferred trigonal cover between this cap and infinity gives six simple real folds off the caps, consumed by three unmarked circles. The folds stay on a compact annulus away from the two caps since the finite discriminant has degree eight and order two at zero. The case \(p\equiv0\) is excluded by the pure cube argument in 08-flat, since the normalized real graph has only one real circle, forcing genus zero and then a remaining ordinary triple point with two nonreal marks.

For nonzero \(p\), write
\[
 W=2pQ'-3p'Q .
\]
This is nonzero by degree, has degree at most five and vanishes at zero. Its transferred version has at most four zeros on the annulus by convergence with derivatives. On a connected component of \(p<0\), groups of consecutive folds have the same label (sign of the transferred \(Q\)) as long as the transferred \(p\) stays strictly negative between them. Indeed on a three-root interval the two extremal folds are assigned to the same circle and on a one-root interval the sign cannot change at negative \(p\). Each such consecutive pair therefore costs one zero of the transferred Wronskian.

If \(\alpha\ne0\), the transverse bound and triple contact argument of [08-flat](08-flat.md) give the contradiction already. To see the scale correspondence put
\[
 t=s^5,\qquad \bar a=a_j,\quad \bar b=b_j/s^{3/2},
 \quad\bar u=u_j/s^{3/2}.
\]
Use (1) there replacing \(e_j t^{3/8}\) by \(e_j\), and \(X\) by the **original** \(x\) in the \(h=1\) chart. Indeed \(y=sY\), and divide the entries by \(1,s^{3/2},s^3\). Use the current scaled lower coefficients with powers as in 09-split. The quantities to bound are now \(\bar a/t,\ \bar b/\sqrt t,\ \bar u/\sqrt t\). In the rate proof take the same \(R\) with \(s^8,s^4\) there replaced by \(t,\sqrt t\) in the denominators. The strip width \(\sqrt t R^{3/2}\) tends to zero. The physical height \(sR\) need not tend to zero. This last distinction is addressed below.

### Uniform outer cut for the rate bound

This comparison uses only \(\bar a,\bar b,\bar u\to0\) and bounded remaining scaled coefficients. Suppose \(R\to\infty\). By definition \(R=o(t^{-1/3})\), so \(\sqrt t R^{3/2}\to0\). Work in the scaled homogeneous variables \([x:Y:h]\), with the three entries divided as above. For
\(M\le |Y|\le M'R,\ h=1\)
and bounded \(x\), division of the determinant by \(Y^3\) gives a uniformly small perturbation of \(x^2(1+ex)\), taking \(M\) sufficiently large for any fixed \(M'\), then advancing the sequence. Indeed the first diagonal errors beyond \(e_j-e\) cost
\(O(|\bar a|+\sqrt t R+\sqrt t|\bar u|R+tR^3)\), the mixed entry divided by \(|Y|^{3/2}\) costs \(O(M^{-3/2}+\sqrt{tR})\), and the last diagonal divided by \(Y^3\) is within \(O(1/M)\) of one. The same holds with any sufficiently small fixed shear \(h=1-\kappa x\), replacing \(e\) by \(e-\kappa\) in the comparison polynomial. In the chart \(Y=1\) this gives the annular projection in \(h+\kappa x\) out to the cut of radius \(1/(M'R)\). On that cut all three roots have \(|x|\le C/(M'R)\) in the new chart. The constant \(C\) can be chosen large enough to give the same comparison on \(|x|=C/(M'R)\) throughout the inside disk, since in coordinates multiplied by \(M'R\) one has bounded \(x,h\) and \(Y=M'R\).

At scale \(Y=Rz,\ x=\sqrt t R^{3/2}Z\) the old limiting double-cover formula holds. The extra first diagonal coefficient \(e_jx\) costs \(o(1)\) on compact boxes. For \(\alpha\ne0\) the outer squared-difference winding in the \(Y\) variable is three, hence minus one in the \(h+\kappa x\) variable after dividing the transverse coordinate by \(Y\). Thus these two sheets exchange. They connect to the simple sheet on the inside disk by positive cross winding, since the two differences against that sheet each have the leading scale \(h+\kappa x\). This is the outer attachment used in the rate proof. Varying the shear from zero on the matching collars preserves separation on the two fixed cuts by the scaled limits. The same argument allows an inner transverse shear near the contact \(x=0\). In the pole case the simple sheet reaches the primitive quartic. This verifies the rate bound there, including for physical heights tending to infinity.

Thus the three quantities above are bounded for nonzero \(\alpha\). The proof under “Excluding \(v\ne0\)” in 08-flat from its triple contact calculation onward applies on the shrinking boxes. The additional \(e_jx^3\) has relative size \(O(|x|)\) against \(x^2\). At the fixed small cut the outer connection is through the primitive quartic and simple line. Its use does not require any sign condition on \(3\alpha-2e\mu\).

### Necessary signs when \(\alpha=0,\ v\ne0\)

Reflect the first coordinate to take \(e>0\). The six folds cannot be on just one side of zero, since \(p=2\mu X(1-eX)\) is negative on at most one segment on each side, and five Wronskian zeros there are impossible. The same argument holds when an extreme fold tends to \(1/e\), since the transferred \(p\) is strictly monotone near this simple zero. Thus \(\mu>0\) and the two fold groups are in \(X<0\) and \(X>1/e\) in the limit, allowing equality at the latter endpoint for now. On each side the label is negative. Indeed the outer sign is negative by the leading term of \(Q\) and remains so up to the first fold on that side since \(p\) stays negative on the way. On the negative side it stays negative down to the inner cut by the same argument. Hence \(v>0\).

The value \(Q(1/e)\) cannot vanish. A triple root with simple \(p\) and \(Q\) of order one costs two folds and produces an oval in the smoothing of a smooth point. With \(Q\) of higher order the three folds require an oval in a real node box, impossible as in 09-split. All folds away from the marked cuts are used by the unmarked circles, so in either case the indicated short three-root interval must close up.

Set \(z=1/(eX),\ K=2(2\mu e/3)^{3/2}\), and
\[
 P(z)=zQ(X)/X^3=A z^3+B z^2+C z-D,\qquad
 A=ve^2,\quad B=\lambda e-2A,\quad C=\beta-\lambda e+A,\quad D=d^2/e.
\]
All six folds give zeros with multiplicities of
\(P(z)+K|z|(1-z)^{3/2}\)
on \(z<0\) and \(0<z<1\). Each side has positive even count. The function has positive third derivative on \(0<z<1\) by the binomial series. Hence there are two zeros there and four on the negative side. Write \(z=-u\), giving
\[
        -Au^3+Bu^2-Cu-D+Ku(1+u)^{3/2}.
\]
Its fourth derivative is strictly negative, by differentiation. Thus its third derivative at zero is positive and its second derivative there is negative, by Rolle with multiplicities. Consequently
\[
             ve^2<3K/8,\qquad \lambda e<2ve^2-3K/2<-3K/4 .
\]
This reduces the nonzero linear case to \(\alpha=0,\mu>0,v>0,\lambda<0\) with these quantitative bounds. The remaining transverse rates are unresolved here.

## The surviving pole at \(\alpha\ne0,\ v=0\)

Here the transverse bound above holds and \(w=c=0\). I claim the remaining comparisons of 08-flat still exclude eleven in this case. The following gives the changes. Use the variables of (1) there, replacing \(e_jt^{3/8}\) by \(e_j\) as above. To avoid ambiguity, denote the first-scale origin in the old chart by \(x=Y=0\), writing \(X=x/(1+ex)\) on the surviving quartic.

For the slope comparison in the first paragraph of 08-split use
\[
     g(z)=z^3+3\alpha' z+\beta-e\lambda,\qquad
     \alpha'=\alpha-2e\mu/3,\qquad L(z)=\lambda+2\mu z .
\]
The slope \(z\) itself is unchanged by the chart change. Thus \(D=g^2+4d^2L\), its hyperbolicity, and the corresponding sign and order tests of 08-flat are unchanged with this \(g\). The linear term of the sextic \(h(\xi)\) is nonzero and \(\alpha'<0\). Here and in the slope formula take \(L\ne0\), with \(\mu>0\) by reflection if \(\mu\ne0\). When \(L=0\), the graph \(X=g(z)/d^2\) has three real root marks and \(\alpha'=\alpha<0\).

### Attachments and changes of scale

In the outer cut argument above with \(R=1\), the two-sheet exchange at the crossing with the simple line gives one attachment to that line and one to the strip. The double-sheet and line differences against one another have total squared cross winding four in the transverse disk, while the internal pair has squared winding minus one. Thus the smooth three-sheeted disk has three branch orders, Euler characteristic zero, with two boundary circles. The line at \(h+ex=0\) now plays the role of the old outer quartic.

The b and a eliminations in 08-flat use only the connections, the odd winding and the local estimates at the origin. In particular no sign of \(\alpha\) is needed yet. With \(a=b=0\), the reciprocal cubic in the strip coordinates for \(x=\sqrt t Z\) in the original chart is
\[
 Z^2+uY+(\lambda+2\mu z)Y^2+(\alpha+z^2)Y^3 .
\]
For \(\mu\ne0\) normalize to \(\mu=1\). Then \(\alpha<0\) as well. Indeed if \(u\ne0\), its Wronskian from [09-center](09-center.md) is proportional to
\(u^2(\alpha+z^2)(\lambda z-2\alpha)\), nonzero since \(\alpha\ne0\). No nonreal root is possible by homogeneous real-rootedness and convergence of coefficients. If \(u=0\) the strip has its two marked branch points over zero and infinity, real on the same component by the same connectivity as in the singular transfer of 08-center. They must open on the same side in \(Y\), so \(\alpha<0\). For \(\mu=0\) we know \(\alpha=\alpha'<0\) already.

Now the strip side reaching infinity has \(Y>0\). The transverse cylinder has precisely two ends on this side of the line projection and one exit on either side of the simple line along the transverse boundary. Maximality forces through pairings as in 08-flat. Order in the small transverse rectangle thus preserves the sign of \(x/Y\) toward the simple line, which is also the sign of \(1/z\) on the outer arm of the slope cover. This verifies exactly the outer pairings there. In radial comparisons near the origin one can work in \(h+ex=1\), which leaves the signs unchanged and replaces \(g_0\) by \(g\). The strip estimates through \(x=0\) remain in \(h=1\).

### The additional cubic in the first entry

Keep the notation of 08-flat. When both slope coefficients vanish and we change by the extra factor \(h\), the coefficient \(e_j\) of \(x^3\) simply acquires a factor \(h\). Likewise in the wider substitutions it acquires a factor \(\rho^2\) or \(\rho^{3/2}\), respectively. Against \(x^2\) the extra term costs only \(O(|x|)\) in every shrinking box. At the central \(s_c=t^{1/3}\) scale its new coefficient is \(O(s_c^2)\). The pole comparisons with \(U=xz\) in 08-flat have an apparent \(O(s_c^2/|z|)\) error in the rescaled determinant, which is small but by itself insufficient on \(|z|\asymp s_c\). However the new term contains the factor \(U^3\), so on the inner cut \(U=\sqrt{s_c} V\) it costs \(o(s_c)\), as required. The simple pole calculation at bounded \(x\) still has errors starting at \(O(s_c^2 z^2)\). The bounded direction invariant polynomial errors are \(O(s_c^2)\), still \(o(m^4)\) when \(s_c=O(m^3)\). In the crossover Wronskian the error becomes \(O(s_c^3)\): both invariants vanish to order at least two at the limiting reciprocal cubic, hence the differential of the Wronskian with respect to the pencil coefficients is \(O(s_c)\) at distance \(O(\sqrt{s_c})\) from that cubic, with bounded parameter derivatives of the pencil.

The term persists at the small-direction node. In the \(\mu=1\) test it contributes \(e\xi^2\) to the critical value, just the correction \(-e(\lambda+2z)\) in \(g\) at \(z=-(\lambda+\xi^2)/2\). Thus the slope argument of 08-flat still gives a saddle. In the other small-direction tests with \(\lambda=-1,\mu\to0\), the same term contributes \(e\) to \(g_0\), again precisely the correction in \(g\). In 08-wide the factor \(\rho^{3/2}\) noted above cancels the one in the divisor used at the saddle. In the balanced test \(x=t^{3/2}p\) the coefficient becomes \(e_jt^{3/2}\), so both \(T=\pm1\) yield that same correction after division by \(t^{3/2}\). These checks apply also with limiting \(e=0\) after a further scaling.

### A reciprocal boundary issue

In the mixed case normalized by \(\mu=1\), the slope argument proves \(z_0=-\lambda/2>\sqrt{-\alpha'}\), which need not give \(z_0>\sqrt{-\alpha}\). Write \(r=\sqrt{-\alpha}\). For \(u=0\) use the second exclusion at the end of 09-center, which dispenses with separation. For \(u<1\) nonzero the direct singular test there uses only the strip discriminant bound and a separating saddle, both retained. It remains to consider \(u=1\) when \(0<z_0\le r\).

In reciprocal coordinates put
\[
 H=z^2-r^2,\quad L=2(z-z_0),\quad
 P=L^2-3H,\quad Q=2L^3-9LH,\quad
 R_4=L^2-4H=4(r^2+z_0^2-2zz_0).
\]
Thus \(4P^3-Q^2=27H^2R_4\). The saddle near \(-r\) persists, with negative label. Put \(z_4=(r^2+z_0^2)/(2z_0)\). If \(z_0<r\), then \(z_4>r\), and \(P>0\) on \([-r,z_4]\), since on \([r,z_4]\) it equals \(R_4+H\). Both roots of \(P\), if real, are beyond \(z_4\), and have \(Q=-L^3<0\). If \(z_0=r\), the roots are \(r,7r\), and the larger one again has \(Q<0\).

First consider \(S\equiv0\) in the wider scaling of 09-center. Four octic zeros are already nonreal there. Thus the number of exterior extrema is zero by [10-c4](10-c4.md), and each remaining octic zero must lie in one of the two negative-discriminant switches, using precisely two zeros apiece. The two reciprocal roots counted here therefore must both be real in the limit. In the actual sequence they are consecutive, and the octic is positive just before and just after their cluster. Thus they must be used together. The labels at the two roots must be opposite, since on the portions of the switch with positive octic the degree-twelve invariant cannot vanish. But the first must be negative by the separating saddle near \(-r\), since there is no intervening octic zero or positive-gap switch. And the second is negative by the preceding calculation. This excludes the cancellation.

For bounded central parameters the previous pole calculations give \(f\le0\), so each finite ray contains at most two octic zeros. When \(z_0<r\) the simple zero \(z_4\) of \(R_4\) gives a saddle since \(H,L>0\) and the double root at \(-L/(2H)\) is negative. The three cuts at this saddle, the saddle near \(-r\) and the small-direction saddle therefore give the three-arc contradiction of 09-center. At equality use the two saddle cuts at \(-r\) and at the small direction. The arc through the reciprocal pair has at most four octic zeros, the return arc at most two.

To spell out the count at equality, write \(e_0\) for the number of exterior extrema. We have \(e_0\le1\) since there are at most six real octic roots. If \(e_0=0\), two negative-gap changes are needed, both on the arc through the reciprocal pair by parity, requiring exactly the impossible reciprocal switch. If \(e_0=1\), all six roots must be used and a positive-gap change is necessary. By the saddle cuts at \(-r\) and the small direction each of the two arcs between these cuts must have an even number of changes. Thus the return arc with capacity two has one negative-gap and the sole positive-gap change. The other arc requires the same impossible reciprocal switch. The sign test works since both reciprocal roots are simple and the intervening octic is negative. This handles the boundary.

Subject to the cited reductions, this gives the candidate exclusion in the surviving-pole case at nonzero \(\alpha\). The case \(\alpha=0\) with \(v=0\) needs separate work.

## Vanishing \(\alpha\) at bounded transverse rates

Here assume \(d\ne0,\ b=u=w=c=v=\alpha=0\) in the first limits of 09-split and
\[
              a_j=O(t),\quad\bar b,\bar u=O(\sqrt t),
              \qquad t=s^5 .
\]
Use \(a,b,u\) from now on for the **new** limits of \(a_j/t,\bar b/\sqrt t,\bar u/\sqrt t\). The slope result for the quartic applies unchanged: it requires no transverse rate assumption and uses \(\alpha'\) in place of \(\alpha\). In particular \(\mu\ne0\), since otherwise both \(L\ne0\) and the nontrivial graph case require \(\alpha'<0\). When \(L=0\) and \(g=z^3\) this last reasoning does not apply. For now assume \(L\ne0\) or \(g\ne z^3\). Normalize \(\mu=1\). Then \(\lambda<0\) and \(e>0\).

### The two crossings at the strip ends

The strip still uses \(x=\sqrt t Z\) in the original chart. Now its two ends at infinity are **separate**, with \(Z/Y\to\pm\sqrt{-\lambda}\). Both reach one connected outer piece which reaches the primitive quartic by a single real attachment. Indeed put \(Y=1\) in the scaled homogeneous coordinates and set \(x=\sqrt t Z\). Divide the entries by \(t,\sqrt t,1\), respectively. Near \(h=0\) the last entry tends to \(1\) and the determinant tends to
\[
                          h(Z^2+\lambda)+O(h^2).
\]
The limiting polynomial is \(h\) times a smooth function with the two simple \(Z\)-roots at \(h=0\). Thus there are two transverse nodes on the graph \(h=0\). The passages to the strip follow for fixed small \(|h|\) by homogeneity. For \(M\sqrt t\le|x|\le\delta\) in this chart division by \(x^2\) before the strip scaling gives a simple graph near \(h=-ex\). Indeed the last entry is uniformly near one, the first divided by \(x^2\) is close to \(h+ex\), and the mixed term divided by \(x\) is \(O(x^2+\sqrt t/|x|)\), all on a fixed small \(h\)-disk. Thus the graph joins the simple line and then the primitive quartic, preserving sign of \(x/Y\). Each node smoothing is a cylinder. Joining them to the graph with the two strip arms gives a connected piece of capped genus zero with three boundary circles.

At \(b\ne0\), the two infinity marks together with the branch over zero on the strip must lie on one circle of the maximal strip cover. Their exterior is connected as above, including the contact over zero by the argument for the constant mixed term of 08-pure. This requires all roots of
\[
       Y^3(\lambda Y^2+uY+a)-(Y^2+b)^2
\]
to be real and negative. Indeed the two points at infinity must be on the same circle as the branch opening on the positive side at zero. A further positive branch would block this path, and an even zero along it separates these marks on smoothing. Nonreal zeros are excluded as there. This contradicts the missing linear coefficient.

At \(b=0,\ a\ne0\) apply the mixed case \(\mu a\ne0\) of 08-pure. Its outer attachments require a connected strip piece for \(Z^2=-\lambda Y^2+(1-u)Y-a\) with both marks at zero and a connection to the exterior. Here one has two such outer connections. If the quadratic is a square, include its ordinary node smoothing, which joins both lines away from zero. Equivalently include the two-crossing piece above along with the strip, leaving one seam toward the quartic. This provides the same connected attachment with a single external mark used in the grouped proof there. All local estimates work as in the nonvanishing transverse case. Thus \(a=b=0\).

### Which arms pair

Cut out the four-sheet piece at zero over a generic small sheared height disk as in 08-limit. Its two residual branches are transverse, and the other two sheets on the cut divided by \(\sqrt t\) approach
\[
                         Z^2=Y(1-u-\lambda Y).
\]
The boundary differences give the same positive winding for any partition, so the four-sheet piece is connected. Its complement joins the strip through both infinity marks to the two-crossing piece and then to the primitive quartic. When \(u=1\) use the two separate strip lines ending at the inner cut, each meeting the two-crossing piece once. In particular all central marks lie on one circle of each capped side, with identical pairings inside and outside the cut.

The sign of the nonzero eigenvalue is constant along each inner arc, since inside that cut we use one affine chart and the perturbed matrices on the smooth determinant have rank one. On both residual ends it is positive by the first entry. On strip ends it has the sign of \(Y\) by the last entry. Thus \(u>1\) is impossible: the two negative strip arms would have to join inside, putting their single mark on its own circle after capping. At \(u=1\) the two negative arms must join inside and therefore also outside the cut.

For \(u<1\), the exterior has capped genus three. Indeed the genus-two primitive piece and the genus-zero crossing and strip pieces have three seams and one independent cycle. Its three whole unmarked circles include two on the primitive, so one more must use the strip. On the strip the only path between the two infinity marks avoiding the central cut passes through negative \(Y\), hence the two negative arms there must join on the crossing piece. For \(u=1\) the same joining at the crossing follows from the negative-end pairing just proved: both negative ends lead directly along their respective lines to the crossing piece. A passage to the primitive meets the central cut before it can return, since the two other marks lie on its marked circle.

In both cases the nodes must consequently be resolved with the two negative-\(Y\) strip sides joined by the middle segment of \(h=0\), and the positive-\(Y\) sides going straight out to the graph ends with the respective signs of \(Z\). This verifies the pairings and genera used in 08-center and 08-limit. At \(u=1\) the exterior genus is two as there. In those central comparisons the only other consequence of the transverse coefficient is at the pole. The \(\alpha=0\) formulas of 08-wide apply: the far root may tend to zero in reciprocal coordinates but is still simple after scaling, and the inner annular limit has two simple real roots. The estimates for \(e_jx^3\) above still apply.

### Recovering a reciprocal saddle

In \(Y=1\) near either node write \(A,B,C\) for the actual strip entries. The critical value of \(A-B^2/C\) at the continued spatial saddle is strictly negative. Indeed the limiting local coordinates are \(h\) and \((A-B^2/C)_{\rm lim}/h\). The selected joining uses the sectors where these coordinates have the same sign: at \(h>0\) the strip connects to the outer graph side with \(Z^2>-\lambda\). The local product has to attain a positive value on the new zero arcs in centered Morse coordinates, giving the asserted sign.

At this saddle put \(z_*=-B/C\to0\). Then \(A+2z_*B+z_*^2 C\) has the same negative critical value at a spatial saddle, since the stationary equations agree and the limiting spatial Hessian there is still indefinite by the \(2Z\) mixed term. For fixed small nonzero reciprocal directions \(z\), the continued critical value tends to \(z^2>0\): the limiting form is
\[
          h(Z^2+\lambda)+uh^2+2zh+z^2
\]
and the critical point has \(h=0\). Thus a real saddle direction tends to zero, with octic bounded away from zero in this chart. This supplies exactly the missing separator of the direct tests of 09-center, using \(r=0\). For \(u=1\) the extremum at \(z_4=z_0/2\) persists and the octic is strictly positive from zero to that extremum. For \(u=0\) use the direct central exclusion there. The small-direction saddle is still supplied by the shifted slope calculation above. Therefore the candidate exclusion extends to \(\alpha=0\) at bounded transverse rates, except for the graph \(L=0,\ g=z^3\).

## The residual pure quartic graph

This section treats the initially omitted case \(L=0,\ g=z^3\) with \(d\ne0\). No bounds on the remaining transverse rates are required. Keep \(b=u=v=w=c=0\) in the limits of 09-split and write \(\sigma=s^{5/2}\), with hats for current coefficients, bars for \(\bar u,\bar b\) as above. All coefficients in the maximum
\[
 \tau=\max\{|\hat\alpha|^{1/2},|\hat\beta|^{1/3},
 |\hat\lambda|^{1/6},|\hat\mu|^{1/5},|\bar u|^{1/6},
 |\hat v|^{1/9},|\hat w|^{1/8},|a_j|^{1/6},
 |\bar b|^{1/9},|\hat c|^{1/12}\}
\]
tend to zero. The maximum is positive since otherwise there is a zero of the whole matrix at the origin with higher multiplicity than allowed by 06-singular. Change \(x=\tau^3 X,\ Y=\tau^4 Z\), dividing the scaled entries by \(\tau^6,\tau^9,\tau^{12}\). The equation has precisely the form at the cusp of 08-flat, dividing the parameters by the powers indicated by \(\tau\), and replacing the coefficient \(\tau^4\) on the mixed correction by
\[
                 \sigma'=\sigma\tau^4 .
\]
The first entry coefficient of \(X^3\) is \(e_j\tau^3\). In particular the limiting cusp matrix is unchanged and at least one normalized coefficient is nonzero.

For the exterior in 08-flat the outer rational quartic is now
\[
                   (h+ex)Y^3-d^2x^4=0
\]
in the previous scaled chart. It has the same cusp at the origin and meets the double line transversely at \([0:1:0]\). The sheared transverse chart there may instead use \(h\) since \(e\ne0\). Thus the outer cusp and two-sheet collars, signs and winding proofs carry over. In the change-of-chart argument for the winding the crossing contribution \(-1\) is computed directly in \(Y=1\), as in 09-split.

### An alternative to the first Laurent argument in 08-flat

Use the proof \(a=0\) there unchanged. For clarity use \(b,u,\ldots\) temporarily for the limits at this **new** cusp. Suppose \(b\ne0\). The trigonal equation has depressed coefficients
\[
       p=3\alpha_*X^2+2\mu X+w,\quad
       Q=\beta_*X^3+\lambda X^2+vX+c-(dX^3+uX+b)^2/X^2 .
\]
There are two poles of orders two and four for \(Q\), each inducing a marked point of index three. Their exterior is connected by the odd monodromy at zero and the transverse crossing. Cap a transferred trigonal cover over the two omitted disks exactly as in 09-split. There are twelve simple folds off the caps by the discriminant orders at the two poles. Every one is real, and all three-root intervals have matching labels. Indeed the two pole marks on the same circle exhaust its ramification allocation. Each unmarked circle uses two real folds, projects twice to an interval away from the marked values and coexists with a point of the marked circle.

For \(p\not\equiv0\), \(X^3(2pQ'-3p'Q)\) is a nonzero polynomial of degree at most eight, by the order at infinity. At least ten consecutive fold gaps lie within the two rays. At most one can have opposite labels, as it requires two zeros of the transferred \(p\), one on each side of a positive value. Every other gap needs a Wronskian zero as in 09-split, impossible on the fixed compact annulus by analytic convergence. For \(p\equiv0\) take a finite nonzero zero of \(Q\), necessarily real by the fold count. A zero of order \(i\) requires \(i\) full ovals in its connected three-sheet piece, whereas that local capped genus is at most \(i-1\) and the through strand requires one further circle, again as in 09-split. This excludes \(b\ne0\), also for the original cusp of 08-flat.

### Transfer of the remaining cusp estimates

The next steps in 08-flat only use the scaled matrix and the transverse crossing topology. In the mixed linear proof replace the lower cutoff \(s^2\) of that note by \(\sqrt{\sigma'}\), and in the coalescence proof replace \(s^4\) by \(\sigma'\). All the entries on bounded \(Z\)-boxes agree exactly in these new powers, with the remaining \(e_j\tau^3X^3\) still of vanishing relative size against \(X^2\). These arguments give \(u=w=c=0\).

For the transverse bound when \(\alpha_*\ne0\) use \(t'=(\sigma')^2\). The earlier proof for heights \(R=o((\sigma')^{-2/3})\) works on the following collars. In the new cusp chart \(M\le|Z|\le M'R\), bounded \(X\), dividing by \(Z^3\) gives \(X^2+o(1)\) up to a small error in \(M\). Here the coefficient of \(X^3\) in the first entry is \(o(1)\) and the \(dX^3\) term in the mixed entry costs \(O(M^{-3/2})\) after division by the square-root scale. Thus both tube roots are bounded there. Up to \(|Y|=\delta\) the same two-root count in the original cusp collar holds in \(|x|\le\eta |Y|^{3/4}\), as in 08-flat. The cuts agree wherever they overlap by inclusion and equal root count. When \(M'R\tau^4\) reaches or exceeds \(\delta\), use the original chart over \(\delta\le|Y|\le M'R\tau^4\). On this collar near \(x=0\) the old determinant divided by \(Y^3\) is uniformly close to \(x^2(1+ex)-d^2x^6/Y^3\) since \(R\tau^4=o(\sigma^{-2/3})\). Thus both tube roots stay near zero, and the third and simple end at large \(Y\) joins the transverse contact as in the uniform outer cut argument above. This gives the same attachments for the rate proof.

The proof excluding nonzero \(v\) at the cusp before the slope step in 08-flat still works. Its preliminary argument for \(\alpha_*=0\) uses only the fixed cusp limits, and with \(\alpha_*\ne0\) one now uses \(t'\) in its triple contact argument. The slope step thus applies with no shift in \(g\), forcing \(\alpha_*<0\) by the maximum defining \(\tau\). Continue with the transfers of 08-flat, using the estimates above for a bounded cubic coefficient in the first entry. Here \(e_j\tau^3\to0\), so it makes no contribution to the limiting angular node tests. This concludes the candidate exclusion for the pure graph.

## A rate bound when the mixed slope survives

Here is a candidate removal of the bounded-rate assumption above. It works when \(b=u=w=c=v=0,\ \mu\ne0\) in 09-split, both with a surviving pole and with no pole and reduced cubic. Use the common exterior there. Use hats on all current first-scale coefficients, retaining the earlier bars on \(\bar u,\bar b\). I claim
\[
             a_j=O(\sigma^2),\qquad \bar u,\bar b=O(\sigma).
\]
Suppose the maximum of the three absolute ratios tends to infinity. Set
\[
 r=\max\{\sigma^{2/3},|\bar u|^{2/3}, |a_j|^{1/4},|\bar b|^{2/7},
       |\hat v|,|\hat w|^{1/2},|\hat c|^{1/3}\}.
\]
Then \(r/\sigma^{2/3}\to\infty\), since \(r=O(\sigma^{2/3})\) would give all three bounds. Set \(x=r^2 z,\ Y=r y\) in the first-scale affine chart and put
\[
 \epsilon=\sigma/r^{3/2},\quad
 (A',B',L',V')=(a_j/r^4,\bar b/r^{7/2},\bar u/r^{3/2},\hat v/r),
 \quad p_j=y^3+\hat w y/r^2+\hat c/r^3 .
\]
Unprimed symbols and \(p\) denote limits. Dividing the matrix entries by \(r^4,r^{7/2},r^3\) gives
\[
\begin{split}
 &z^2(1+O(r^2 z,\sigma r y))+A'+\epsilon L'y
        +O(\epsilon^2 r y^2(1+r|y|+r^2|z|)),\\
 &L'z+B'+\epsilon(V'y+\hat\mu y^2+
       O(rzy,r^2zy^2,r^3z^2y))+O(r^{5/2}z^3),\\
 &p_j+(2\hat\mu y+V')z+O(rz^2(1+r|y|+r^2|z|)).
\end{split}
\]
Here multiple arguments of \(O\) mean a sum of absolute values. As elsewhere we allow negligible generic perturbations on all required boxes. The limiting determinant is
\[
         (z^2+A)(p(y)+E(y)z)-(Lz+B)^2,\qquad E(y)=2\mu y+V .
\]

### Attachments on this scale

There are three sheets over large \(z\), one near \(y=-V/(2\mu)\) and a pair \(y^2\sim-2\mu z\). Both ends continue to the exterior. Indeed on \(Mr^2\le |x|\le\delta\) put \(Y=\sqrt{x}\,t\) locally. On fixed \(t\) boxes dividing the first-scale determinant by \(x^{7/2}\) gives a uniformly small perturbation of \(t^3+2\mu t\) for large \(M\), small \(\delta\) and sequence sufficiently advanced. For example in modulus the constant and linear mixed terms divided by \(|x|^{7/4}\) are \(O(M^{-7/4}+M^{-3/4})\), and \(\sigma/|x|^{3/4}=O(\epsilon M^{-3/4})\). At the outer cut the ends reach the punctured primitive quartic, or the reduced cubic components which all reach the simple line via their other fiber. Thus the two marks join through a connected exterior even omitting the tube on the doubled line.

Two more sheets are grouped near zero over large \(y\). On \(Mr\le |Y|\le\delta\) put \(x=Y^2 Z\) and divide by \(Y^7\). The comparison on bounded boxes is \(Z^2(1+2\mu Z)\) with small errors by the same scales. Thus the small pair stays grouped and the separated large graph is the square-root end just described. In the overlap one can take \(|Y|\) large compared with \(r\) and \(|x|\) comparable to \(|Y|^2\), where the simple roots in the two comparisons agree by uniqueness. Beyond \(\delta\) the usual doubled tube and transverse crossing of 09-split apply. The pair therefore reaches the same exterior whenever the squared-difference winding at the large cut is at most three. We will use this also when the pair is resolved on a smaller scale.

### The two finite poles

If \(A\ne0\), that winding is zero. Delete any vertical lines over a root of \(z^2+A\) canceled by \(Lz+B\). For the remaining cubic in \(y\) we have the depressed coefficients
\[
 P=p_1+2\mu z,\qquad
 Q=p(0)+Vz-(Lz+B)^2/(z^2+A),\qquad p_1=[y]p.
\]
Any simple pole implies irreducibility since a rational root cannot have the requisite order. If both poles cancel then \(L=B=0\), and the graph \(z=-p/E\) after cancellation has projection degree two or three over \(z\). Use this graph in that case, and the irreducible cubic otherwise. Write \(n\ge2\) for its degree. The deleted lines and any other finite contacts are ordinary reduced-curve attachments in the sense of the positive cross winding argument. In particular at a canceled root the entire fiber attaches through that vertical line and its contact smoothings. At an uncanceled root the one pole is the whole fiber.

All three fibers over these two roots and infinity are marked through a connected exterior. Thus they are real and on one circle. Each fiber is a cyclic block there. Indeed attaching just one vertical piece first separates its intervening arcs, with both other groups still joined through the exterior. This gives both finite blocks. For the infinity block instead attach just the truncated primitive quartic, or the truncated reduced components with their second fiber contacts on the simple line, up to the single seam toward the transverse crossing disk. The remaining doubled tube including that disk still joins both finite groups independently, so these must lie in one interval between infinity marks. In the no-pole case this uses all residual components to connect through the simple line. If the extra line \(E=0\) occurs, one may leave its portions outside the contact disks unattached during this test. A block of \(j\) points spends \(n-j\) ramification at the points and at least \(j-1\) more by Rolle within the block, using another marked fiber as infinity. All unmarked normalization circles cost two units each, giving at most \(2n-2\) remaining by maximality. Three blocks cost \(3n-3\), impossible.

If \(A=0,\ B\ne0\), the winding is minus three. The same depressed coefficients give an irreducible cubic by the double pole of \(Q\) at zero. Over zero the mark has index three, and over infinity the two marks have indices two and one. Take the transferred three-sheet cover between small and large fixed cuts in \(z\), capping these ends as in 09-split. Its discriminant has seven folds there by the orders at zero and infinity. The caps add three ramification units, giving genus three. All marks lie on one circle. Its remaining ramification costs at least one by Rolle between the marks over infinity avoiding zero. The three unmarked circles need at least six folds. Hence the seven folds are real, six used by unmarked circles and one by the marked circle. The marked circle contributes at least one point over every regular real value, by the odd pole fiber at zero.

Thus every three-root interval between consecutive folds within a ray has matched labels. Indeed an interval supporting an unmarked circle uses both its folds, leaving just one fold for the three-root tail. On each compact ray the transferred \(P\) is strictly monotone by \(\mu\ne0\), hence negative between any two folds. Therefore no one-root interval between folds changes label either. At least five intervening gaps require Wronskian zeros on the two rays. Yet \(z^3(2P Q'-3P'Q)\) is a polynomial of degree at most four, nonzero by the pole and \(\mu\ne0\), contradicting convergence on those fixed annuli.

### The remaining strip

Take \(A=B=0\). The residual \(T+Ez\), with \(T=p-L^2\), is reduced since \(E\) is linear with nonzero slope. All components reach the exterior over large \(z\), including a possible component \(E=0\). Set
\[
 \ell=\max\{\sqrt{|A'|},|B'|,\sqrt{|\epsilon L'|},\epsilon\}.
\]
Then \(\ell/\epsilon\to\infty\), since the three disputed ratios are \(r A'/\epsilon^2,\ r^2 B'/\epsilon,\ L'/\epsilon\). With \(z=\ell Z\) and the first two entries divided by \(\ell^2,\ell\), the new determinant tends to
\[
 (Z^2+a+Jy)p-(LZ+b_0)^2,\qquad
 (a,J,b_0)=\lim (A'/\ell^2,\epsilon L'/\ell^2,B'/\ell),
\]
where at least one of the last three entries is nonzero.

On \(M\ell\le|z|\le\delta\) division by \(z^2\) gives a uniformly small perturbation of \(T+Ez\) on bounded \(y\), directly from the display for the entries. Each component of the annular transfer over a root of \(T\) reaches the outer cut and the truncated residual. The large \(y\) pair has squared-difference winding at most one in this strip by degrees, and remains grouped to the earlier outer cut since the large graph is separated there. Thus if \(L\ne0\) the mixed linear proof of 08-flat applies just as in the final narrow strip of 09-split. This is impossible.

If \(L=0\), the numerator \(b_0^2-(a+Jy)p\) is nonzero. When \(p\) has at least two distinct roots, use the nonvanishing numerator argument of 08-flat. At a double root the outer discriminant winding is positive by reducedness of \(p+Ez\), which suffices for its grouped attachment argument. Indeed in comparison with a simple residual graph the only new possibility at such a root is the extra component \(E=0\). The double-root collar then has two distinct graphs at the outer cut with difference vanishing at zero, still giving positive winding. Both reach the common exterior separately. This excludes this case.

Finally if \(p=y^3\) then \(V\ne0\) by the maximum defining \(r\). Apply the removal of the linear coefficient from 09-split once more, **inside** this scale. Its entries in variables \(z,y\) agree with the required estimates, replacing \(\sigma,\bar u,\bar b,a_j,\hat v\) there by \(\epsilon,L',B',A',V'\) and using the coefficients of \(p_j\). In particular \(r^{5/2}z^3=O(z^3)\) and the quadratic error in the first entry is \(O(\epsilon^2 y^2)\) on fixed boxes.
The linear coefficient proof needs only the simple end through zero and the grouped pair with its crossing test. Here \(y^3+E z=0\) is a smooth graph through zero reaching the exterior by the large \(z\) comparison. For every fixed annulus in \(y\) avoiding zero, the small pair stays near \(z=0\) since the coefficient \(y^3\) is bounded away from zero there. This includes the value \(E=0\) where the other graph goes to infinity. Hence the common exterior proof, including the winding obstruction, continues to hold. The exclusion in 09-split now gives a contradiction. This proves the proposed bound and completes the candidate exclusion with a surviving pole.

## A real pairing at the exceptional simultaneous crossing

This auxiliary argument concerns the **reduced no-pole** case of 09-split. At \(x=1,\ U=h+e,\ z=Y\) suppose the limiting entries are
\[
                    U,\qquad 0,\qquad z^3+2Uz .
\]
Use the simple line \(U=0\), the parabola \(U=-z^2/2\) and the vertical line \(z=0\). Suppose maximality gives two real ovals wholly in this crossing neighborhood. Then the arms of the simple line and parabola on the side \(z<0\) must pair to each other.

Take the actual first diagonal as coordinate \(U\). After a further analytic change of only the other coordinate, the perturbed determinant near the origin has the form
\[
 F=2zU^2+P(z)U-b(z)^2,\qquad P\longrightarrow z^3,\quad b\longrightarrow0.
\]
Here is a proof including the preservation of the sign on the first diagonal's zero set. Work on a fixed small complex bidisk with radii \(a\) in \(U\) and \(r\) in \(z\), where \(a>2r^2\). Use convergent series with finite absolute coefficient sum weighted by these radii. Reduce a series modulo \(U(2U+3z^2)\), retaining the quotient and the remainder of degree at most one in \(U\). Both operations are bounded. Divide a monomial by reducing powers using \(U^2=-3z^2U/2\), with geometric ratio \(3r^2/(2a)<1\) in this norm.

Let \(F_0=Uz(z^2+2U)\). For the determinant \(f\) in the current coordinates seek \(\xi(U,z)\) making the quotient of
\[
                  f(U,z+\xi)-F_0(U,z)
\]
zero. This map to the quotient is analytic for \(f\) in the analogous series space on slightly larger radii and small \(\xi\) by absolute convergence. At \(f=F_0,\xi=0\) the derivative in \(\xi\) is the identity because \(\partial_z F_0=U(2U+3z^2)\). The implicit function theorem gives real changes tending to the identity, invertible on smaller disks by derivative convergence. The remainder is affine in \(U\), and on \(U=0\) it is minus the square of the transformed mixed entry, as claimed.

In fact a single shrinking oval suffices. Its extrema in the new \(z\) coordinate require \(4zU+P(z)=0\), hence
\[
                      \Delta=P^2+8zb^2=0 .
\]
Such an extremum cannot have \(z>0\), which would imply \(P=b=U=0\) and a singular point. Nor can it have \(z=0\), since \(P(0)=b(0)=0\) gives a whole vertical line in the box, disjoint from every interior oval by smoothness. At one extremum write \(z=-q<0\). Then \(P(-q)=o(q)\) since \(U\to0\), and \(b(-q)^2=o(q)\) by the discriminant identity. By derivative convergence we have \(P(0)=o(q),\ b(0)^2=o(q)\).

On the segment from a fixed small negative cut \(-c\) to \(-q\), the monic quadratic in \(U\) has coefficients \(P/(2z)=z^2/2+o(1)\) and \(-b^2/(2z)=o(1)\) uniformly. Thus both roots stay inside a fixed small box for suitably small \(c\). The two distinct roots at the left cut continue to meet at the first zero of \(\Delta\), where smoothness makes the fold simple. This is the asserted pairing. The coordinate change preserves the arm labels by convergence on fixed transverse cuts.
