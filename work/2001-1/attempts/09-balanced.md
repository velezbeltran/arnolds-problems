# [2001-1](../../../catalog/2001/2001-1.json) · Two vanishing first coefficients

Candidate tests for \(\mu,u\to0\) in the first scale of [08-zero](08-zero.md). Here \(\lambda=-1\) after normalization. The bounded regime uses \(X=t^{3/2}x,\ Y=ty\), with first-scale coefficients \(\mu,u,v,w,a,b,c\) of respective orders at most \(t^{1/2},t,t^{3/2},t^2,t^2,t^{5/2},t^3\). The three entries in first-scale coordinates \(X^2+tA_1,\sqrt t B_1,C_1\) are all divided by \(t^3\). Translate \(y\) at the limit to remove the linear term of the first diagonal. The resulting matrix has entries
\[
 A=x^2-y^2+a,\quad B=-2xy+my^2+vy+b,\quad C=-x^2+2mxy+y^3+fy^2+vx+gy+k.
\]

## A sign constraint for interior negative disks

Suppose a compact disk of negative determinant has regular boundary and no determinant zero inside. Let the boundary matrix be positive semidefinite everywhere, or negative semidefinite everywhere. In the first case \(a>0\), and in the second \(a<0\).

Indeed \(A\) has the same strict sign throughout the closed disk. A wrong sign or zero inside would force an interior local extremum by compactness, impossible by its indefinite Hessian. A boundary zero has \(B=0,C\ne0\) and the gradient of the determinant equals \(C\nabla A\ne0\). On the inward normal the determinant decreases, forcing \(A\) to have the wrong sign immediately inside.

Minimize (respectively maximize) the unnormalized form \(G=T^2 A+2TB+C\) over the disk and all real \(T\). By the strict sign just proved the optimum exists, and strict indefiniteness gives a negative (respectively positive) value at an interior point. The Hessian minor in \(x,T\) is nonnegative there. Thus
\[
 0\le (T^2-1)A-4(Tx-y)^2
   =(T^2-1)a-(x-Ty)^2-3(Tx-y)^2 .
\]
For a strict conclusion one needs \(|T|\ne1\). This follows because when \(|T|=1\) the form is affine in \(x\) and has the opposite weak sign on the entire boundary. Finally \(G_{xx}=2(T^2-1)\) gives the two asserted signs.

## Location of an inner oval for an actual sequence

Assume the outer simplicity and maximality hypotheses of [08-pure](08-pure.md). We allow generic smoothings by symmetric cubic matrices so small as to preserve every scale used, as in the preceding notes. Here is the topology in our bounded regime. At the first scale
\[
 R:\ G_{yy}(X,Y)=X^2,\qquad K:\ Z^2=Y^2(1-\alpha Y),\quad X=\sqrt t Z.
\]
As in [08-limit](08-limit.md), the three seams between the outer curve \(O\) and \(R\) and one from \(O\) to \(K\) force \(g_0(z)=G_{yy}(1,z)\) to have three real roots, so \(\alpha<0\). The alternative normalization \(\lambda=+1\) would give two conjugate seams at zero on \(K\), impossible by the same connected complement rule.

Indeed on \(Mt\le |Y|\le\delta\) there are two roots \(X\sim\pm Y^{3/2}\) and two \(X\sim\pm\sqrt t\,Y\). Here the errors in the ratios tend uniformly to zero as \(M\to\infty,\delta\to0,t\to0\). Substitution in the first-scale determinant of 08-zero, with \(X=Y^{3/2}z\) and divisor \(Y^6\), gives \(z^2(1-z^2)+o(1)\). With \(X=\sqrt t Yz\) and divisor \(tY^5\) it gives \(z^2-1+o(1)\). The small errors follow from the stated coefficient bounds, with \(t/|Y|\le1/M\). For positive \(\lambda\) change the two minus signs to plus. There are only four near roots by preparation at zero. On the inside we have the monic quartic \(F=B^2-AC\) in \(x\) as limit, so a fixed large \(x\)-cutoff suffices on \(|y|\le M\). Translation by a bounded amount makes no difference to these matching cuts. Five sheet differences have order \(3/2\) and the sixth order one at the large circle. Their positive cross windings force connectedness as in 08-limit. The total ramification is 17, giving genus six with the three boundary circles capped.

The capped complement has genus two, with all three inward marks on one real circle. Its two unmarked circles must use the two finite inter-root arcs of \(O\) and corresponding \(R\) arcs. Indeed \(R\) is parameterized by \(X=1/g_0(z),Y=zX\), with its unique mark at infinite slope. Every arc of \(K\) abuts a mark, and the two other arcs of \(O\) abut the seam to \(K\). The negative-\(Y\) ends of \(K\) pair and its positive ends lead via \(O\) to the two \(R\) ends, one each. Maximality leaves six compact circles inside the central chart and requires the three exterior pairings to close separately.

All five circles using these exterior arcs have the **same negative determinant region** on their negative side. In fact each of four includes a regular arc of \(R\) on which we can fix a finite slope away from the seams. In first coordinates the determinant tends to \(X^2(G_{yy}-X^2)\). The inward radial segments from these arcs lie in the negative region down to arbitrarily small fixed radii, by homogeneity and transverse crossing. Each such segment joins the negative \(Y\) side by varying the bounded slope to zero at fixed sufficiently small \(|X|\), then decreasing \(Y\) to a fixed \(Y_*<1/\alpha\). Along the last segment \(Y^3+3\alpha X^2Y+G_{yy}(1,0)X^3-X^2<0\) since the maximum of the first two terms there is \(O(|X|^3)\). At \(Y_*\) cross through \(X=0\) using the strip estimate \(A_1(0,Y_*)>0,\ C_1(0,Y_*)<0\), uniform in a small fixed neighborhood. This joins both signs of \(X\) and also approaches the negative side at the simple turning point of the fifth arc on \(K\), \(Y=1/\alpha,Z=0\), by the same strip scaling. All paths except this last strip passage may be fixed away from \(X=0\).

A smooth \(M\)-sextic has an inner oval by Gudkov's congruence and cannot have a three-level nest with other ovals by the line bound. The exterior determinant is negative by oddness of the trace on a noncontractible loop. Thus the negative region just found, adjacent to several ovals, cannot be an innermost disk. At least one negative disk with semidefinite boundary therefore lies wholly in the fixed central box.

## The limiting case \(a=0\)

Apply the extremum argument to that disk for each perturbation. Its first diagonal still has indefinite Hessian on the box. The optimizing \(T\)'s are uniformly bounded, since for large \(|T|\) the spatial Hessian of \(G/T^2\) is indefinite. Take a limit of the optimizers. The three first derivatives vanish, and the displayed minor inequality gives \(x=Ty,\ Tx=y\). Also both \(G_{1},G_{-1}\) (subscript denoting evaluation) have the weak boundary sign at the limit point, by taking horizontal chords of the disks and using that these limiting functions are affine in \(x\).

If \(x=y=0\), the three derivatives give \(b=v=g=0\) and the two sign tests give \(k=0\). Otherwise reflect \(x\) if necessary to have \(T=1,\ x=y=c\). The optimum value is zero by the chord test, and \(A=B=C=0\) there by \(A=0,\partial_T G=0\). We have \(v=-2(m-2)c,\ b=(m-2)c^2\). Write old \(y=y+c\), old \(x=X+y+c\) in new variables and transform the matrix by congruence. In either case (taking \(c=0\) at the origin) its entries become
\[
 X(X+2y+2c),\quad X^2+p y^2,\quad y^2(y+h),\qquad
 p=m-2,\quad h=f-1+2m+3c .
\]

Blow up the origin by \(X=ry\). After division by \(y^3\) the equation is
\[
 -r(r+2)y^2+B(r)y-2chr=0,\qquad
 B(r)=(r^2+p)^2-r((r+2)h+2c).
\]
All arguments below use the capped normalization and local pieces of this **reduced** curve. At an isolated singularity the local piece of a regular perturbation is connected by positive cross winding under a generic finite local projection. Each real neck inserted between different connected pieces loses one real circle, and a further neck can add at most one. Thus every connected partial assembly must attain its genus bound. Two marks linked through another connected piece must be on the same real circle before joining. For successive joins to the same circle, splitting at two marks separates the two intervening arcs. Nonreal paired necks whose removal leaves a connected surface are impossible. These facts apply also to real singularities having conjugate branches.

### Nonzero \(ch\)

The discriminant
\[
 D=B^2-8ch r^2(r+2)
\]
is nonsquare, since the difference of two distinct squares of monic quartics cannot have degree three. Hence the residual component is irreducible, apart from a single line \(X=0\) when \(p=0\). All real zeros of \(D\) are on one side of zero, allowing zero itself. For \(ch<0\) the others require \(r\le-2\). For \(ch>0\) they satisfy
\[
 (r^2+p)^2=r\,\mathrm{sign}(c)
  \big(\sqrt{|h|(r+2)}\ \pm\sqrt{2|c|}\big)^2 .
\]
The possible exception when the right hand side is zero with the wrong sign requires separate care.
In that exception \(r\ne0,-2\) both factors obtained by moving the right hand sides to the left are nonnegative in a neighborhood, one strictly positive. It is a double zero (the term \((r^2+p)^2\) already has strictly positive second derivative there). The corresponding point has \(y\ne0\), so gives an actual node joining two real preimages.

In particular \(D\) cannot have only real roots. Without the exception use their sum zero (the order at zero is at most four). With the exception at \(r=d\) we have \(p=-d^2\). The other six roots have one sign, sum \(-2d\) and product \(d^6\) from the constant coefficient, contradicting arithmetic-geometric mean.

A nonreal repeated root gives a nonreal singularity away from the origin on the irreducible component and loses genus without real circles. All nonreal roots must therefore be simple. The normalized double cover must itself be maximal. With any real branch points its number of circles would be half the real branch count, strictly too few. Thus all real zeros have even order and \(D\ge0\). The cover has a real point, so has at most two real circles. With two nonreal pairs the genus is one and the real cover consists of two sections. With one pair the genus is zero and its real circle double covers the base.

In the two-section case, the two marks over \(r=\infty\) lie on different circles. One has \(y\sim r^2\) and goes to the exterior via \(R\), the other \(y\sim2ch/r^3\) goes to the origin. For \(p=0\) the latter connects independently to the exterior via the line \(X=0\), impossible. For \(p\ne0\) the two preimages over zero go respectively to the exterior and to the origin. To be viable they must agree with the division at infinity, and the exterior mark at \(r=-2\) must also lie on the exterior section. Any real contact at \(r\ne0,-2\) joins the two sections, impossible. But four real zeros are required and neither zero nor \(-2\) is available (a zero at \(-2\) would be simple).

In the one-circle case six real zeros are required. For \(p\ne0\) on each open interval \(ch(r+2)>0\) cut at zero the polynomial \(B\) is positive, since it cannot vanish there and has positive sign toward zero or toward infinity. With \(r=\pm s,\ s>0\) the zero equation becomes
\[
 s^3+u_1s+u_0+p^2/s=\sqrt{8|ch|}\sqrt{|r+2|}.
\]
The left minus right is nonnegative and has strictly positive second derivative. Thus each of at most two intervals contributes at most a double zero. For \(p=0\) the order at zero is two or four, by expanding \(D/r^2=(r^3-h(r+2)-2c)^2-8ch(r+2)\). At least one contact away from zero and \(-2\) remains. Its two real preimages separate the two marks over infinity on the unbranched circle. Joining that contact first separates the marks, impossible as they connect independently through the origin, line and exterior.

### Zero \(ch\)

The residual graph is rational with \(y=B(r)/(r(r+2))\). At a cancellation the corresponding line \(X=0\) or \(X=-2y\) occurs once. All zeros of the reduced numerator give marks toward the origin, necessarily real since the graph and local piece are connected. Thus all roots of \(B\) are real. For \(h=0,c\ne0\) this is impossible since \((r^2+p)^2=2cr\) forces one sign, but their sum is zero.

Take \(c=0\). The poles at \(0,-2,\infty\) give exterior marks. At a cancellation with finite nonzero graph value, the graph connects at that parameter to the exterior via the corresponding line, still giving an exterior mark. All origin marks must be in the same interval between exterior marks. Indeed attaching the origin piece first separates the arcs between successive origin marks into different circles. If there is no cancellation, this contradicts the vanishing sum of roots since none is zero. For \(p=0,\ h\ne0\) the cancellation at zero has value \(-h\), and the reduced numerator \(r^3-h(r+2)\) gives the same contradiction. For \(p=-4,\ h\ne0\) the cancellation at \(-2\) has value \(-h\), and the remaining cubic \((r-2)^2(r+2)-hr\) has sum of roots two and product \(-8\). For \(p=-4,h=0\) the two distinct origin marks at \(-2,2\) are separated by the poles at zero and infinity.

Finally \(c=p=h=0\) gives \(X(X^3-(X+2y)y^3)\). Away from the origin the graph and line are smooth and disjoint. Neither has an unmarked complete circle, so the six compact circles would all have to be confined at zero. In fact the limiting potential up to affine terms is \(X^3(y+X/4)/3+y^5/20\). This is exactly the triple quartic with nonvanishing transverse fifth coefficient of [07-triple](07-triple.md), after replacing \(y\) by \(y+X/4\) as second coordinate. The sequence here really does converge as quintic potentials modulo affine terms, by the original space factors \(t^{5/2},t^2\) and potential divisor \(t^{10}\). The arbitrary symmetric smoothings can be chosen negligible even on the next scale after extracting the sequence. Thus the six confined loops are excluded by the triple normalization there and [08-contact](08-contact.md), [09-horizontal](09-horizontal.md).

## A directional curvature constraint for nonzero \(a\)

Suppose \(a\ne0,\ m\ne\pm2\). In the bounded regime define
\[
 U=T^2-1,\quad D=T^2-mT+1,\quad E=T^3-3T+m,
\quad p=T^2-2mT-f+(m-2T)^2/U,\quad
 q=-g-2vT+v(m-2T)/U .
\]
Then \(P=U^2(p^2+3q)\), an octic, has at least four zeros counted with multiplicity on **one** of the three intervals cut by \(-1,1\) on the affine line. This interval is the middle one if \(a<0\), an outer one if \(a>0\).

Use the optimizing point for the negative disk above. Its optimizing direction stays off \(\pm1\). Otherwise the limiting spatial Hessian of \(G_T\) at the optimum is semidefinite with zero first diagonal entry and off-diagonal \(2(m-2T)\), impossible. Thus \(U\) has the sign of \(a\). The optimizing direction belongs to the projection of the incidence sphere over the disk. Indeed the value at the optimum has strict opposite sign to the weak boundary sign, so a path to the boundary gives a zero. Thus the direction lies in the closed interval between the two definite critical directions.

For bracketing saddles, \(P\) is the limit of the normalized octic in [10-c4](10-c4.md) by projection of \(G_T\) from the \(x\) point at infinity. Completing the square gives the cubic
\[
 y^3-p y^2-q y+aT^2+2bT+k-v^2/(4U).
\]
Equivalently the projected binary quartic has coefficients \(0,-U,Up,Uq,\ldots\), giving the formula for \(P\). At \(T=\pm1\) its value is \((m-2T)^4\), and its leading coefficient is one. Near either finite separator, in the homogenized chart \(x=1,\ y=t^{1/2} z,\ w=t V\), put \(T=\pm1+t^{1/2}\xi\). After division by \(t^{3/2}\) the directional cubic tends to
\[
 g_0(z)+(2(\pm1)\xi+2(m\mp2)z)V .
\]
Indeed the central homogeneous cubic is \(G_{t,yy}(t^{1/2},y)\) plus the mixed and first diagonal cubic terms with factors \(2t^{1/2}T,t T^2\). Center \(\xi\) at the actual nearby zero of the \(x^2w\) coefficient if necessary. Each simple real root of \(g_0\) gives a transverse saddle by the implicit function theorem. At reciprocal infinity take the original direction \((1,\xi)\), so \(1/T=\sqrt t\,\xi\). In first coordinates \(X=\sqrt t Z\) as in [08-wide](08-wide.md) the cubic tends after normalization to
\(Z^2-Y^2+(\alpha+\xi^2)Y^3\), giving a saddle at \(Y=1,Z=1,w=0,\xi=\sqrt{-\alpha}\).

Near each separator there are at least three saddle nodes (at infinity use both signs of \(Z\) and of \(\xi\)). Since \(P>0\) there, none of the negative discriminant gaps in the separator neighborhood can have opposite labels. By saturation in [10-wronskian](10-wronskian.md), deletion of **any** mixed double interval must reduce transitions by two. Indeed retaining it as the last insertion, the upper bound must be attained at that step. Therefore an interior saddle in the cluster has a matching partner, since otherwise adjacent transitions would be required. A matching saddle interval is available in each neighborhood. Across either arc from such a matching saddle to the definite pair there must be a transition in a negative discriminant gap. Otherwise no mixed pair can intervene by the same deletion argument. Each such transition costs two roots of \(P\) by 10-c4. Passing to the limit proves the four-root assertion.

Here are restrictions on that interval. Put \(L=P/U^2\). Then
\[
 p'=2ED/U^2,\qquad q'=-2vTE/U^2,\qquad
 L'=4E(Dp-3vT/2)/U^2 .
\]
Where \(D\ne0\), take \(\tau=T/D\) as independent variable. Direct differentiation gives
\[
 \frac{d^2p}{d\tau^2}=\frac{6D^4}{U^5}
 \left[T^6-5T^4+(11+m^2)T^2-8mT+1+m^2\right].
\]
The last bracket as a quadratic in \(m\) has discriminant \(-4(T^2-1)^4\). Consequently \(p-3v\tau/2\) is strictly concave on the middle interval and strictly convex on the outer intervals wherever this coordinate is defined.

In particular for \(|m|<2\), \(D>0\) and each interval contains one root \(T_0\) of \(E\). Four roots of \(P\) on an interval require exactly four. Indeed Rolle forces three roots of \(L'\), saturating the two allowed zeros of \(p-3v\tau/2\). In particular \(p-3v\tau/2\) must be nonnegative somewhere in the middle case and nonpositive somewhere in the outer case. At the two corresponding critical points of \(L\) and at \(T_0\) its values in order must be weakly negative, positive and negative respectively (allowing zero at any place). If \(v=0\), this forces \(g\ge0\) and
\[
 3(T_0^2-1)^2-3-f\ \begin{cases}
 \ge \sqrt{3g} &\text{middle},\\
 \le -\sqrt{3g} &\text{outer}.
 \end{cases}
\]
Indeed \(p\) has its sole extremum there and tends at both ends to infinity with the sign of \(U\).

## Exclusion for \(g=v=0\)

Assume \(|m|\ne2\). This consequence needs no genericity of the remaining coefficients. The \(a=0\) argument already applies, so let \(a\ne0\). The octic and the degree-twelve invariant up to fixed normalization are
\[
 P=p_*^2,\qquad Q=-2p_*^3+27U^3r,\quad
 p_*=(m-2T)^2+U(T^2-2mT-f),\qquad r=aT^2+2bT+k.
\]
Each switch gap of negative discriminant costs two real roots of the octic and has a zero of \(Q\) between them. At a finite limiting switch point \(c\) with \(U(c)\ne0\), necessarily \(p_*(c)=r(c)=0\). Thus \(Q\) has order one or two. The following local observation is useful more generally.

Suppose angular invariants \(P,Q\) have respective orders \(i\ge2,\ j=1\) or 2, with \(P>0\) on both punctured sides. Such a point cannot receive a negative-gap switch, provided \(j=1\) or \(i\ge4\). Indeed \(4P^3-Q^2\) has order \(2j\) and the Wronskian order \(i+j-1\) by \(2j<3i\). A small interval thus contains at most \(2j+1\) gaps even including the two edge gaps. Saturation puts the Wronskian zeros in distinct same-sign gaps. For \(i\ge4\), \(i+j-1>2j\), impossible after subtracting a switch gap. For \(i=2,j=1\), on a sufficiently small fixed interval the approximating \(Q\)'s have derivative bounded away from zero whereas \(2(\max(P,0))^{3/2}\) has arbitrarily small Lipschitz constant, here using the approximating \(P\)'s. If \(Q\) vanishes where \(P<0\), no discriminant root occurs there or anywhere on that interval. Thus two Wronskian roots cannot fit.


Thus for the displayed perfect-square case any switch in a negative gap must spend a **double** root of \(r\) and be at a **simple** root of \(p_*\). Here the Wronskian is nonzero since \(4P^3-Q^2\) is not identically zero and the ratio \(Q/p_*^3\) is nonconstant (at either separator \(p_*\ne0\) whereas \(U=0\)). Neither infinity nor the two separators are roots of \(P\). Every change in a negative gap actually localizes at such a common root, by taking the intermediate zero of \(Q\) with \(P<0\) and noting the limiting \(P\) is nonnegative. The quadratic \(r\) has at most one double root and the available multiplicity of \(P\) there is only two, whereas two such switches are required. This proves the exclusion.

### Including \(m=\pm2\)

Reflect to \(m=2\). Then
\(p_*=(T-1)^4-(f+3)U\).
If \(f=-3\), the only possible switch lies at one with \(i=8,\ 3\le j\le5\). Again \(2j<3i\) and \(i+j-1>2j\), contradicting the local gap count. Otherwise \(T=1\) spends at most one switch, and off it the preceding argument allows at most one other. Thus precisely two occur, with **no mixed pair** by saturation. At the other point we have \(i=j=2\). The two nearby nodes of the switch need not be close to the point. Instead take two sufficiently close fixed cuts on its opposite sides. Their discriminants are strictly negative and the signs of \(Q\) agree, since \(Q\) dominates \(P^{3/2}\) there and has even order. This persists for the perturbations. Between the cuts the designated switch has a zero of \(Q\) with \(P<0\). It is the only such zero in its gap since \(W\) is nonvanishing there and \(2P Q'=W\) at every zero. No further negative gap between the cuts, including partial gaps, can contain a zero of \(Q\) since only two octic roots are available and both are spent. A traversal between the cuts thus has one change across a negative gap, none across a positive one, contradicting their equal signs. The invariants used here are nontrivial by the same ratio argument at the opposite separator.

## Sign interpolation on the four roots

Assume \(a<0,\ |m|<2\). Let \(t_1\le t_2\le t_3\le t_4\) be the four roots on the middle interval. Write
\[
 B(T)=\frac{p(T)^3}{27}+\frac{v^2}{4(1-T^2)},\qquad r(T)=aT^2+2bT+k .
\]
Then
\[
 (r+B)(t_1),(r+B)(t_4)\ge0,\qquad (r+B)(t_2),(r+B)(t_3)\le0 .
\]
Indeed use the matching saddle pair in each cluster about \(\pm1\), and the definite pair projecting the incidence sphere. Each intervening arc must include a negative-gap switch. Since only four octic roots are available on this whole arc, there is exactly one negative-gap switch on each side of the sphere pair. The labels change an odd number of times, so the number of mixed intervals on each side must be even. In particular the signs of the degree-twelve invariant at the consecutive octic roots are saddle, definite, definite, saddle. To justify this last assertion when mixed intervals are present, a mixed interval must have an adjacent negative-gap switch by the deletion rule. On either side the only potential exception is thus two mixed intervals immediately flanking the unique switch. Their signs would have to be saddle-definite and saddle-definite, respectively, so deleting both would reduce transitions by only two instead of four. This violates saturation by inserting both last. Thus there are no mixed intervals on either side. In negative gaps \(Q\) cannot vanish at \(P>0\), and its only zero between a pair of octic roots is the simple switch, by the Wronskian rule. This proves the label assertion. Here the saddle sign is negative (e.g. use the nodes near \(\pm1\) with limiting \(Q=-2(m\mp2)^6\)). Pass to limits and substitute
\[
 Q=U^3\big(-2p^3-9pq+27r-27v^2/(4U)\big)=27U^3(r+B)
\]
at the octic roots. This proves the stated signs.

In particular **\(v=0\) is impossible** under these assumptions. The case \(g=0\) has already been excluded. Thus \(g>0\), and \(p\) takes the value \(-\sqrt{3g}\) at the two outer roots and \(+\sqrt{3g}\) at the inner roots, since \(p\) increases then decreases with both end limits negative infinite. Hence \(r\) is strictly positive at both outer roots and strictly negative between them at the inner roots, contradicting concavity.

## An unresolved Hermite interpolation inequality

For \(a<0,\ v>0,\ |m|<2\) suppose the four roots are distinct. Let \(T\in(t_2,t_3)\) be the optimizer, with \(L>0\) there. Write
\[
 h(t,y)=y^3-p(t)y^2-q(t)y+\frac{v^2}{4(1-t^2)},\quad
 Y=(p(T)-\sqrt{L(T)})/3,\quad y_i=p(t_i)/3 .
\]
Then \(r(T)+h(T,Y)\ge0,\ r'(T)+h_t(T,Y)=0\) by stationarity. The smaller critical root is forced by negative semidefiniteness. Let \(D_*\) be the third divided difference on \(t_1,t_2,T,T\) of the Hermite data \(B(t_1),B(t_2),h(T,Y),h_t(T,Y)\). It must be nonpositive: add the polynomial \(r\) to the data, use the four-root signs and note the coefficient of the value at \(T\) is negative.

Set \(u=t_1,w=t_2,\ \gamma=(T-u)/(w-u),\ \eta=\gamma-1\),
\[
 k_i=(Y-y_i)/(T-t_i),\quad M=(y_2-y_1)/(w-u),\quad
 c_\pm=v/[2(\pm2-m)],\quad
 A_\pm=(2\mp m)^2/[4(1\mp u)(1\mp w)(1\mp T)].
\]
Then
\[
 D_*=\frac{2A_+(Y-c_+)^2}{1-T}-\frac{2A_-(Y-c_-)^2}{1+T}
 +\gamma k_1^3-\eta k_2^3 .
\]
Indeed \(h(t_i,Y)=B(t_i)+(Y-y_i)^3\), and the two simple poles give the divided difference at fixed \(Y\). Also \(\gamma k_1-\eta k_2=M\) and
\[
 3N:=3(\gamma k_1^2-\eta k_2^2)
 =-2Y+4A_+(Y-c_+)+4A_-(Y-c_-)
\]
by the second divided difference of \(h_y\) on \(u,w,T\). For \(M>0,\ k_1\ge k_2\) one has \(\gamma k_1^3-\eta k_2^3\ge3N^2/(4M)\) if \(0\le\sqrt{\gamma\eta}(k_1-k_2)\le M\). Indeed, writing the square root product as \(R\), the left side is at least \(M^3-3MR^2+2R^3\), and \(N=M^2-R^2\). Extending this lower bound or controlling the remaining cases is not yet established. The quadratic test of adding \(3N^2/(4M)\) to the two pole terms has passed initial experiments. No general proof or singular transfer is asserted.
