# [2001-1](../../../catalog/2001/2001-1.json) · Seven interior loops at a triple root

Candidate restrictions for the final simple-zero regime in [07-triple](07-triple.md). Unlike the first regime the obstruction of [09-horizontal](09-horizontal.md) currently misses by one. The tests below apply to a regular local model with seven compact ovals. The ensuing real-rootedness condition extends to nonsingularly perturbed limits as specified below.

Write
\[
 D=y^3+b y^2+c y+d,\quad E=g y^3+f y^2+h y+i,\qquad
 F=(x^2+D)^2-(2xy+a)(xD'+E)=x^4+p x^2+q x+r .
\]
Thus \(p=2D-2yD',q=-2yE-aD',r=D^2-aE\). Let \(I=p^2+12r,J=72pr-27q^2-2p^3,\Delta=(4I^3-J^2)/27,W=2IJ'-3I'J\). Their leading terms are
\[
 I=28y^6+40b y^5+\cdots,\qquad J=-160y^9-(528b+108g^2)y^8+\cdots,
 \qquad W=864(12b+7g^2)y^{13}+\cdots .
\]
The discriminant has degree 18 with positive leading coefficient. At large negative \(y\) no roots are real, and at large positive \(y\) there are four real roots paired by their signs of \(x\) on the local arcs. Indeed \(x/|y|^{3/2}\) has limiting quartic \(v^4-4\operatorname{sgn}(y)v^2+1\), and the matrix trace on the positive tail has sign \(x\). On a regular curve that sign cannot switch along an arc.

## Order restrictions

First take simple real discriminant roots. Use consecutive positive-discriminant intervals and label each fold by the sign of \(J\). There are \(2k\le18\) folds. The first and last signs are negative: the first starts a pair from no roots, the last completes the four roots by an outer birth since the final pairing is into the two adjacent outside pairs. At the last birth a middle pair would connect the middle roots, impossible. Among the \(k-1\) **bounded** positive intervals let \(l\) have differing labels, the others being retained. The same count as in 09-horizontal gives \(7=k-1-l\). Indeed each retained interval closes one oval and the final four ends close none. Thus \(l=0\) or 1.

The retained list has at most one internal switch. Otherwise choose four disks keeping two internal switches and interpolate through them by a real cubic \(T\). Then
\[
                       P(T)=T^3-3IT-J
\]
is nonzero at all four chosen points, has degree at most nine, and needs ten zeros by disk entry, exit and parity. Consequently the full list including both extreme folds has at most \(2+2l\) switches, since both extreme signs are negative and a mixed pair adds at most two changes. Hence at least \(2k-1-2-2l=13\) distinct roots of \(W\) are forced between successive folds. This exhausts the degree. In particular:

* \(W\) has thirteen simple real roots, with positive leading coefficient since the first fold has \(W<0\) and the last \(W>0\). Thus \(12b+7g^2>0\).
* There are positive retained signs, and all positive retained intervals occur in a single block touching the beginning or end of the retained list. Indeed no positive retained sign would leave too few switches. The entire retained list could have positive signs.
* There are \(2+l\) transitions through negative discriminant, so \(I\) has at least \(4+2l\) distinct real zeros. Every transition contains a zero of \(J\) with \(I<0\). In particular \(a\ne0\); these points require \(12aE>p^2+12D^2\). The equation \(J=0\) there entails \(p\le0\) since \(r<0\).

## Additional section tests

At infinity \(P(\lambda y^3)/y^9\to(\lambda+10)(\lambda-2)(\lambda-8)\). For any four retained disks in increasing order using both labels, interpolate any interior heights as before by a cubic with leading term \(\lambda y^3\). Then
\[
 \begin{array}{c|c}
 \text{order of the labels after suppressing repetitions}&\text{necessary}\\\hline
 +,- &\lambda>8\\
 -,+ &\lambda<-10 .
 \end{array}
\]
In fact the four crossings on each side of the disks and the extra internal switch already use nine roots. Thus none can be spent elsewhere and the leading coefficient of \(P(T)\) is nonzero. In the first order the signs on the two tails must be negative, positive, respectively, since the arc to the first chosen point has just one crossing, and similarly at the last one. Thus \(-10<\lambda<2\) or \(\lambda>8\). The former puts the graph in the upper-pair disk on the far negative tail: multiplication by \(y^3<0\) reverses the order. It would have to leave that disk before entering the first chosen one, requiring an extra crossing. For the other order \(2<\lambda<8\) is ruled out at the positive tail in the same way.

Two cubic sections specific to the determinant are
\[
 P(-2p)=27q^2,\qquad
 P(p-6D)=27(2yE-aD')^2 .
\]
Indeed \(P(-2p-3L)=27\{q^2-L[(L+p)^2-4r]\}\), and for the second take \(L=2yD'\). Both sections are weakly above the highest root on any positive interval with at least one positive label. From the negative-discriminant side of that endpoint they are above the unique root. The endpoint generates a lower pair and the sections cannot cross the intervening negative gap while the three roots stay distinct. Both sections can touch the highest root. In particular for three points from one end block and one from the other, the strict divided-difference test remains necessary with any selected disk heights approaching simple section contacts, with the endpoint inequalities understood weakly in the limit.

## Analytic limits without a resolvent irreducibility hypothesis

Suppose seven interior circles occur in the compact scaled disk of [07-triple](07-triple.md) along a sequence converging to the displayed local model, with at least one nonzero parameter. Then the limiting \(W\) has **degree thirteen, all roots real with multiplicity, and positive leading coefficient**, in particular \(12b+7g^2>0\). Also \(I\) has at least four real roots with multiplicity and \(\Delta\) at least sixteen. This does not require any assumption on polynomial sections of the limiting resolvent.

Work on a sufficiently large fixed compact interval with the monic analytic quartics of [09-horizontal](09-horizontal.md), making the folds simple as in that note. The endpoint counts, signs and pairing are preserved. By Rolle and convergence with derivatives, \(\Delta_j\) has at most eighteen roots and \(I_j\) at most six. Thus \(k=8+l\) with \(l=0,1\). Let \(s\) count switches across negative-discriminant intervals. Each forces two zeros of \(I_j\), so \(s\le3\). Moreover \(s+l\) is even because the first and last fold signs are both negative. Hence \(s\le2+l\) and the required zeros of \(W_j\) number at least
\[
                    2k-1-s-l\ \ge\ 13 .
\]
It remains to check \(W\ne0\) at the limit. Then Rolle forces degree thirteen and saturation, and convergence implies that every root of \(W\) is real by the argument principle around limiting clusters. Its leading sign is positive since \(W_j\) is negative at the first fold and positive at the last, without spare zeros out to the cuts. Enlarge the fixed interval initially beyond all roots of the limiting polynomials. The same continuity argument for \(I,\Delta\) gives the other counts, since equality forces \(s=2+l\).

Suppose \(W=0\). Then \(J^2/I^3\) is constant. By factorization and the leading coefficients there is a monic real cubic \(Q\) such that \(I=28Q^2,J=-160Q^3\). Consequently
\[
                       P(T)=(T+10Q)(T-2Q)(T-8Q).
\]

We need the following constraint on a real polynomial \(T=\kappa Q+\lambda y^2+\cdots\) for \(\kappa=8\) or \(-10\), with \(P(T)\) a square. If \(\lambda=0\), then \(T=\kappa Q\). Indeed the other two factors have degree three, so a nonzero difference \(T-\kappa Q\) must be constant by parity of degree. Then the three factors are pairwise coprime and the degree-three factors cannot be squares.

Suppose \(\lambda>0\). Let \(j_1,j_2\) be the other two multipliers among \(8,2,-10\), and put \(v_i=1/|\kappa-j_i|\). We claim \(Q\) has three distinct real roots whose span lies in
\[
              [\lambda(v_1+v_2)/4,\ \lambda\max(v_1,v_2)].
\]
To see this, the monic gcd of \(T,Q\) has degree one or two. Degree zero is impossible by coprimality as above. In degree two write \(Q=D_2(y)(y-h)\), \(T=\kappa Q+\lambda D_2\). The two linear factors \((\kappa-j_i)(y-h)+\lambda\) have distinct roots. Both must belong to \(D_2\) since \(D_2^3\) times their product times \(\lambda\) is a square. These roots lie to the same side of \(h\) since \(\kappa\) is extreme, giving the upper endpoint of the claimed range.

In degree one write \(Q=(y-h)S\), \(T=\kappa Q+\lambda(y-h)(y-z)\). The root \(z\) must equal \(h\) since \(S(z)\ne0\) and otherwise it would be a simple root of the product. The residual quadratics \(S+\lambda(y-h)/(\kappa-j_i)\) are therefore both squares as monic polynomials. In \(Y=y-h\), write \(S=Y^2+uY+v\). Comparing the two zero discriminants gives
\[
 |u|=\lambda(v_1+v_2)/2,\qquad v=\lambda^2(v_1-v_2)^2/16 .
\]
The roots are distinct, nonzero, real and on the same side of zero. Their greater magnitude lies between \(|u|/2\) and \(|u|\), proving the claim.

Return to the two specific sections. The coefficient of \(y^2\) in \(Q\) is \(5b/7\) by \(I\), and the vanishing leading Wronskian forces \(12b+7g^2=0\). Thus the two sections \(-2p,p-6D\) have respective leading multipliers \(8,-10\) and quadratic deviations \(\lambda_1=-12b/7,\lambda_2=-6b/7\). If \(b<0\), the first span is at least \(\lambda_1/18\), the second at most \(\lambda_2/12\), incompatible since \(\lambda_1=2\lambda_2\). Thus \(b=0\). By the zero-deviation case \(p=-4Q,\ D=Q\); consequently \(yD'=3D\) and \(D=y^3\). The two square evaluations vanish identically, forcing \(2yE+aD'=2yE-aD'=0\) and hence \(a=0,\ E=0\). This contradicts the nonzero normalization and completes the limiting argument.

## Vanishing constant in the first entry

For actual sequences of the simple-zero regime in [07-triple](07-triple.md), suppose \(a=0\) **at the scaled limit**. The only cases left after the first reduction have
\[
 D=(y-u)^3 \quad\text{or}\quad D=y^2(y-u),\qquad u\ne0.
\]
The translated cube is excluded in [07-seven](07-seven.md), as is the other case with order-two mixed coefficient. The higher-order case is excluded below. Thus together the two notes require a nonzero limiting first constant.

For the first reduction, at the repeated root the coefficient \(q=-2yE\) must vanish to order at least two.

Indeed \(I=p^2+12D^2\) vanishes at a root of \(D\) of multiplicity \(m\) with order \(2m\) at zero and order \(2(m-1)\) otherwise (order zero means nonvanishing). The required four real zeros leave only the two displayed cases, \(D=y(y-u)^2\) with \(u\ne0\), or \(D=y^3\).

In the first three cases there are exactly four zeros with multiplicity. Saturation gives \(l=0\), two sign changes on negative-discriminant gaps and exactly two zeros of \(I_j\) in each such gap. Each change occurs through \(J_j=0\) between its pair, hence limits to a zero of \(I\) with \(J=0\). More precisely, cut at fixed nearby points with \(I>0\), nonzero discriminant and nonzero \(J\). Wherever \(I_j>0\) on a negative-discriminant gap, \(J_j\) cannot vanish. Thus each pair of zeros lies inside one cut interval and changes its incoming sign to its opposite. No spare pair exists. Every complete positive-discriminant interval preserves its endpoint labels since \(l=0\).

For \(D=y(y-u)^2\), choose both cuts near zero, where \(I\) has order two. The cluster must carry one change. If \(q\) has order one there, \(J\) has negative leading quadratic term and the discriminant is negative on either punctured side. The cut signs coincide, impossible. If \(q=O(y^2)\), scaling \(x=|y|^{1/2}v\) gives \(F/y^2\to v^4+u^4\). Thus at both cuts there are no real roots, and the discriminants are positive. At the first and last folds inside the cuts both labels are negative, since a pair is born from or dies to no roots. There must be such folds because the pair of \(I_j\) zeros is on a negative-discriminant gap. This too contradicts a single change.

In the displayed cases the only zero of \(I\) has order four. Thus \(J\) vanishes there, forcing \(q=0\) there. If \(q\) has order one, \(J\) has order two with negative leading term. The discriminant has order four and \(W\) has order five. At both cuts the discriminants and \(J\) are negative. All four \(I_j\) zeros lie inside. Thus two distinct change gaps meet the interior. There are at most four folds inside, hence at most five successive gaps meeting the interior, including the partial gaps at the cuts. Each change gap contributes no \(W_j\) zero by saturation, each other gap at most one. This gives at most three, contradicting convergence with multiplicity to the order-five zero since all thirteen required roots are accounted for globally.

### The case \(D=y^3\)

Here \(E\ne0\) by normalization. Write \(E=y^m B(y)\) with \(B(0)\ne0\). We have \(I=28y^6,\ J=-160y^9-108y^2E^2\). The discriminant has order \(4+4m\) at zero. Off zero its roots satisfy
\[
 B(y)^2/y^{7-2m}=c_\pm,\qquad c_\pm=(-160\pm 2\cdot 28^{3/2})/108,
\]
one value of each sign, hence only one possible level per half-line. The derivative off zero has numerator up to nonvanishing factors
\(B(2yB'-(7-2m)B)\), of degree at most \(6-2m\), nonzero. Rolle gives at most \(8-2m\) real roots off zero. For \(m=0,1\) the total is less than sixteen.

For \(m=2\) the tangent cone at the origin is \(x(x^3-2B(0)y^3)\), with four distinct complex lines, two real. A small fixed projection disk about zero gives four sheets with twelve simple branch points after generic smoothing and four boundary circles. The piece is connected by the product-of-differences winding argument in [08-contact](08-contact.md), now with winding one per cross difference. Its capped genus is three. At each real cut there are two real ends, so at least one capped circle uses a cap. At most three whole interior circles fit. At most two more circles can meet the cuts, since each must cross a cut an even number of times. There are at most four folds outside the cuts by the preceding real-root count. At least one fold is needed on each side to reach the respective outer root counts zero and four, beyond any folds on circles entirely outside the cuts. Thus at most one further circle occurs, giving at most six altogether.

For \(m=3\) the scaled potential is itself \(x^3y/3+xy^4/4+g y^5/20\) with \(g\ne0\). The origin is exactly the nonzero vertical quintic regime of [07-triple](07-triple.md), up to reflections and dilations. Its small cut has two real ends on each side, and the preceding half-line argument leaves only one fold on either side. On the right both small-cut ends therefore continue to the outer boundary, because a single birth takes two roots to four. On the left they join at a single death toward the empty tail. Consequently no more than one compact circle can use those cuts. Seven would require at least six interior circles and separate pairings on both sides, excluded by [09-horizontal](09-horizontal.md) and [08-contact](08-contact.md) applied to the scaled quintics at this second step. Auxiliary smoothings can be chosen last, after both scales are fixed.

### Higher order for \(D=y^2(y-s)\)

Take \(s\ne0\), \(E=y^2(f+gy)\), including \(E=0\). I use the natural compactification and cuts of [07-seven](07-seven.md). The smoothed large disk has genus seven after capping and must attain eight circles, with the two natural outer caps on the same circle. Put \(x=yz\). The exterior after resolving the origin has equation
\[
 y^2-2(2z^2+gz+s)y+(z^2+s)^2-2fz=0 .
\]
All points over \(y=0\) are finite in this chart and exhaust the seam marks to the small interior. The latter is connected by the cross-difference winding proof since all four roots coalesce. The two outer caps correspond to \(z=\infty\) on the two sheets, as \(y\sim(2\pm\sqrt3)z^2\). The discriminant divided by four is
\[
                   z(3z^3+4gz^2+(g^2+2s)z+2gs+2f).
\]

If the exterior normalization is connected, a nonreal pair of seams is impossible as long as at least one other seam remains. Indeed cutting the conjugate pair keeps the surface connected and loses two genera without losing real points. If there are only two conjugate seams, the same cut leaves two connected pieces and the circle budget alone need not decrease. In the next paragraph with no real marks the four slopes are simple, so four seams are present.

For \(f\ne0\) the polynomial \((z^2+s)^2-2fz\) has at most two real roots counting multiplicity. They have the sign of \(f\), and Descartes' rule on that half-line gives the bound. A repeated nonreal root would force a square of a monic quadratic with zero cubic term, hence zero linear term. Consequently at least two nonreal simple marks occur, excluding connected normalization. A split quadratic requires \(gs+f=0,\ g^2=6s\) by the discriminant. The two graphs then have equations
\[
             y=(2\pm\sqrt3)z^2+(1\pm2/\sqrt3)gz+s .
\]
Their zero-level discriminants are \(s(6\pm4\sqrt3)\). The graphs meet at \(z=0,-2g/3\), at nonzero \(y\) (respectively \(s\) and \(7s/3\)). These contacts connect their truncated normalizations after smoothing. Thus the same two-neck argument still applies.

Now take \(f=0,\ s<0\). By positive dilation normalize \(s=-1\), and by reflection \(g\ge0\). The two-sheeted exterior is irreducible since \(z(z+g)(3z^2+gz-2)\) is not a square. Its real points over \(y=0\) have \(z=\pm1\), each giving one mark (a simple ramification over \(y\)) except that \(z=-1\) gives two marks when \(g=1\). Indeed the two sheets there have discriminant with factor \((z+1)^2\) and positive remaining factor, and their product \((z^2-1)^2\) gives simple vanishing on each.

For clarity, all the marks must lie on the same normalization circle, and the two natural outer caps on that circle cannot be separated by them. First attach any other finite singularity smoothings to the truncated exterior normalization, then join the interior. At each stage the capped surface must be maximal by the genus and circle count. For any attachment along real seams the first joins two circles and every subsequent one must split. Thus distinct old circles never merge with one another. Conjugate seams alone leave the old circles unchanged. The interior must attach via a single exterior circle since any two attachments may be made first. Moreover the arcs between successive marks on that circle must stay separate after all attachments, since every subsequent cut must split and one can choose any two cuts first. This is the same argument as [08-pure](08-pure.md).

* For \(0\le g<1\) the two marks are on the exterior portions of the real \(z\) axis beyond its outer branch values. They have the minus sign in \(y=2z^2+gz-1\pm\sqrt{z(z+g)(3z^2+gz-2)}\), as \(1\pm g>0\). The interval between them through the minus infinity point excludes the plus infinity point, impossible.
* For \(g>1\) the roots are ordered \(-g<z_-<-1<0<z_+<1\), where \(z_\pm\) are the two quadratic roots. Thus the mark at \(-1\) is on the bounded oval and that at 1 is on the outer one.
* For \(g=1\) divide out the square on the normalization. The two marks over \(-1\) are on opposite sheets of the outer circle. The arc through the two infinity points runs along both sheets over the positive tail to the branch value at \(2/3\). It contains the remaining mark at \(z=1\) between those two points.

All three alternatives are impossible.

Finally let \(f=0,\ s>0\). There are only two conjugate seams so cutting those alone is insufficient. The limiting equation at zero now begins
\[
 (x^2+sy^2)^2+F_5+\cdots,\qquad
 F_5=-4y^3x^2-2gy^4x-2sy^5 .
\]
The quintic is nonzero at both isotropic directions \(x/y=\pm i\sqrt s\). Hence the discriminant has order fourteen, by the twelfth power from \(x=yz\) and two simple splittings of double roots at \(z=\pm i\sqrt s\). Each gives a square-root pair with transitive boundary monodromy. The small interior is connected with four sheets and two boundary circles, capped genus five. It must have six whole real circles since the two seams are conjugate and maximality of the whole forces equality of the component Harnack bounds. There are no real ends at the small cuts.

We show more generally that at most five real circles fit at this germ. Use the actual bounded-degree polynomial perturbations, allowing generic smoothing. Translate the center by a small real vector to set the \(x^3,y^3\) coefficients of the cubic part to zero. This follows by the implicit function theorem from the invertible derivative given by the two pure fourth powers. Divide variables by the scale \(\rho\) in the sense \(x=\rho X,y=\rho Y\), where \(\rho\) is the maximum of absolute coefficients below order four raised to the reciprocal of the difference from four. This is nonzero by regularity. Divide the equation by \(\rho^4\). After a subsequence the limit is a nonhomogeneous quartic \(K\) with top \((X^2+sY^2)^2\), still with the two pure cubic coefficients zero. All shrinking real points are captured on a fixed compact set because outside a large multiple of this scale the positive quartic dominates on a sufficiently small fixed neighborhood.

If \(K\) is reduced, its discriminant in \(X\) is nonzero of degree at most ten in \(Y\). Indeed the ordinary bound twelve loses at least two by the two double roots of the top at infinity, as seen by \(X=Yz\). On a fixed large complex disk in \(Y\), transfer the four bounded sheets to nearby perturbations by the contour method above. The discriminant count there is at most ten. On the boundary the roots are in two conjugate clusters near \(X/Y=\pm i\sqrt s\), so each connected part containing real points meets both clusters and has at least two boundary circles. For \(c=1,2\) parts containing real points, with total degree \(d'\), cap count \(b'\), branching \(r'\), their total real circle budget is
\[
                   2c+(r'-d'-b')/2
\]
by Riemann–Hurwitz and Harnack. For \(c=1\) it is at most five since \(d',b'\ge2\), and for \(c=2\) at most five since \(d'=4,\ b'\ge4\).

If \(K\) is nonreduced it is the square of a real quadratic with top \(X^2+sY^2\), since a repeated nonreal line brings along its conjugate and no real line divides the top. The cubic normalization kills its linear part. The constant is nonzero, leaving only a real ellipse \(B=X^2+sY^2-r^2=0\). Choose nearby real quadratics \(B_j\to B\) so the part up to degree four of the rescaled polynomial minus \(B_j^2\) lies in a fixed complement to \(B\) times the space of quadratics of degree at most two. This uses the implicit function theorem, with derivative multiplication by \(2B\).

Divide that whole remainder by the larger of \(\rho\) and the norm of its part up to degree four. On a subsequence the normalized remainder tends smoothly to \(U+\lambda F_5\), with \(U\) in the complement and not both terms zero. The restriction to the ellipse is nonzero as a function, since \(F_5\) is not divisible by the top of \(B\) and the only degree-at-most-four polynomials vanishing on the ellipse are multiples of \(B\). In a tubular chart with normal coordinate \(B_j\), solve the normal critical equation near zero by strict convexity. Its solution is of order the dividing scale, and the reduced value divided by that scale tends smoothly to the stated restriction. This trigonometric polynomial has degree at most five and at most ten zeros counted with multiplicity. By Rolle there are at most ten zeros nearby. Each proper negative interval of the reduced value contributes one circle, since both normal roots meet at its endpoints. If the reduced value is everywhere negative there are at most two circles. Regularity rules out a multiple zero of the reduced value. This proves the bound five, finishing the higher-order case.

## Localization when \(a\ne0\)

For \(y\ne0\) set
\[
   D_*=4y^2D/a^2,\qquad T=4y^2(yD'-D)/a^2 .
\]
At every positive-labelled simple fold, and at every zero of \(J\) in a transition through \(I<0\) with \(p<0\), necessarily
\[
   0<T<3,\qquad |1+D_*|\le1-T/3 .
\]
In particular \(D<0\), and \(D_*\) is nonincreasing with \(\log |y|\) there, since \(yD_*'=T+3D_*\le0\). The bounds become weak at limits of such rows.

At a positive fold let \(X=2yx/a\). The rescaled polynomial is
\[
 (X^2+D_*)^2-(1+X)(2(T+D_*)X+16y^4 E/a^3).
\]
The case \(X=-1\) would force \(B=0\) and then \(C=0\) by differentiation in \(X\), violating regularity. Divide by \(1+X\). The quotient has second derivative \(6X-2+2(1+D_*)^2/(1+X)^3\). At \(X<-1\) this forces positive curvature of the original polynomial at a double root, so the middle fold has \(X>-1\). The stationary equation and negative curvature now imply
\[
 (1+D_*)^2=(1+X)^2(3X^2-2X+1-2T),\qquad 3X^2<T .
\]
The function on the right has derivative \(4(1+X)(3X^2-T)\), so it is strictly decreasing between \(\max(-1,-\sqrt{T/3})\) and the fold. It cannot start at \(-1\), where its value is zero. Thus \(t=\sqrt{T/3}<1\), and
\[
 (1+D_*)^2<(1-t)^3(1+3t)<(1-t^2)^2 .
\]

For a transition put \(u=T/4,\ d_0=D_*/4,\ h=-I y^4/a^4>0\). Then \(p<0\) means \(u>0\). Substituting \(q=-2yE-aD'\) into \(27q^2=6pI-8p^3\) yields
\[
  \big(u+d_0+2d_0^2+(4u^2+h)/6\big)^2=(12uh+64u^3)/27 .
\]
Hence
\[
 d_0+2d_0^2\le \max_{H\ge0}
 \left(\sqrt{(12uH+64u^3)/27}-u-(4u^2+H)/6\right).
\]
For \(u\ge3/4\) the maximum is at zero, strictly better than the actual \(h>0\). The value there starts at \(-1/8\) and has derivative \(-(2\sqrt{u/3}-1)^2\). This contradicts \(d_0+2d_0^2\ge-1/8\). For \(u<3/4\) the maximum is \(-u/3+2u^2/9\) at \(H=4u-16u^2/3\), giving \(|1+D_*|\le1-T/3\). Equality requires this exact \(h\) and the positive choice of square root, a possible degeneracy unless excluded separately.

## A second test in the direction variable

For the full eleven-circle question one may now assume \(a\ne0\) by this note and [07-seven](07-seven.md). The following **simultaneous** constraints on the same eight coefficients apply even at singular scaled limits. Form the quartic in \(y\)
\[
 U_t=(D'+2t^2y)^2-8t(E+2tD+at^2)
\]
and denote its binary quartic invariants in descending coefficients \(A,B,C,H,K\) by
\[
 I_*=C^2-3BH+12AK,\quad
 J_*=72ACK+9BCH-27AH^2-27B^2K-2C^3.
\]
Then the polynomials
\[
 I_*,\qquad (4I_*^3-J_*^2)/t^2,\qquad
 W_*/t=(2I_*J_*'-3I_*'J_*)/t
\]
in \(t\) have degrees \(8,17,13\) with at least \(4,13,13\) real roots, respectively, counted with multiplicity. In particular a **second degree-thirteen polynomial** must split completely. A quick consequence from its first three coefficients is
\[
 \frac{6}{13}\left(\frac{12d}{5a}-\frac{3g}5\right)^2
 \ \ge\ -\frac{37b}{10}+\frac{7(i-dg)}{5a}-\frac{7g^2}{10}.
\]
Here the scalar \(d\) is again the constant term of \(D\).

Use the generic perturbed projective matrices of [10-wronskian](10-wronskian.md), with eleven circles, in the scaled coordinates. Scaling the two matrix rows and corresponding columns by real nonzero constants preserves the determinant locus. In direction \((t,1)\) the limiting cubic is
\[
               2tx^2+(D'+2t^2y)x+E+2tD+at^2.
\]
Its ternary invariants in that note are precisely \(I_*,J_*/2\). Here is a finite algebraic check of this identity. For an arbitrary cubic \(L=\alpha x^2 z+xP_2(y,z)+P_3(y,z)\), compare the two ternary invariants with the quartic invariants of \(P_2^2-4\alpha zP_3\), halving the latter \(J\). Both sides are polynomials of degrees at most six in eight variables. Thus their values on nonnegative integer tuples of sum at most six determine them uniquely by the triangular basis of products of binomial polynomials. [09-seven.py](../experiments/09-seven.py) checked all 3003 tuples using the Hessian-pencil formula of 10-wronskian.

Direct expansion gives leading terms \(16t^8,-128t^{12}\) in the two invariants and
\[
\begin{split}
 4I_*^3-J_*^2&=-7077888 a t^{19}+\cdots,\\
 W_*/4423680&= a t^{14}+(12d/5-3ag/5)t^{13}\\
 &\quad+(-37ab/10+7(i-dg)/5-7ag^2/10)t^{12}+\cdots .
\end{split}
\]
The divisibilities at zero follow since \(U_0=(D')^2\) has two double roots generically, hence discriminant vanishing to order at least two, and \(I_*(0)=(4b^2-12c)^2\) is generically nonzero. Polynomial continuation handles all coefficients. For the generic large curves the projective discriminant has at least twenty real roots and the projective Wronskian all eighteen by [10-fibration](10-fibration.md) and [10-wronskian](10-wronskian.md). Passing to the limit and removing the fixed factors at infinity and zero gives the stated counts. The coefficient inequality is nonnegativity of the sum of squared deviations of the thirteen roots from their mean.

To verify the assertion for \(I_*\), let \(2k\) be the generic real directional discriminant count. In the directional argument of 10-wronskian there are exactly \(2k-18\) sign switches around the circle and at most \(k-10\) switches within positive-discriminant intervals. Each of at least \(k-8\) remaining switches costs two distinct real zeros of the degree-eight ternary invariant, since at the intervening zero of the second invariant the first one is strictly negative. Thus along a subsequence of fixed \(k\), at least \(2(k-8)\ge4\) real roots persist. None are lost at infinity since the limiting degree is eight.

If \(k=12\), all eight roots of \(I_*\) are real. The first three coefficients are \(16,0,-64b\), hence the sum of their squares is \(8b\). By the arithmetic-geometric mean bound on the product of their squares and the constant coefficient above,
\[
                b\ge0,\qquad 0\le c\le 2b^2/3.
\]
These tests do not exclude all \(a\ne0\).
