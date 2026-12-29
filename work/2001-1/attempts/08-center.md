# [2001-1](../../../catalog/2001/2001-1.json) · The central cubic and quartic projections

29 December 2026. **Candidate exclusion for a nonzero mixed quadratic on the first scale**. Under the outer simplicity assumptions of [08-pure](08-pure.md), write \(\mu,u\) for subsequential limits of \(\mu_j/t,\ u_j/t^2\). If eleven projective components occur and \(\mu\ne0\), then \(u=\mu^2\). The proof below uses [09-center](09-center.md). To reduce to \(\mu=1\), reflect the first coordinate if necessary and replace the first scale \(t\) by \(|\mu|t\), multiplying the scaled \(u\) by \(1/\mu^2\). The earlier small-order conclusions and outer hypotheses persist.

**Plan.** We study a local polynomial that remains after the first obstruction in [08-pure](08-pure.md). The conclusions below concern this polynomial itself. In particular no approximation of singular limiting curves by smooth members of this six-parameter family is assumed.

In the first scaled coordinates of that note let \(\mu\to1,\ u\to u_*<1\), where the coefficients in this paragraph have already been divided by the powers of \(t\). Put \(s=t^{1/3}, X=s^2 x,\ Y=s y\), and let \(a/s,b/s^2,v/s,w/s^2,c/s^3\) have finite limits. Dividing \(X^2+tA_1,B_1,C_1\) by \(s^4,s^2,s^3\) respectively yields the limiting matrix entries. After translating \(y\) to remove the linear term in the second entry, renaming coefficients and dropping the star, the **negative** determinant reads
\[
 F=B^2-AC,\quad
 A=x^2+uy+a,\quad B=ux+y^2+b,\quad C=2xy+y^3+fy^2+gy+k.
\]
Over \(x\to-\infty\) its four real roots in increasing order are asymptotic to
\[
 -\sqrt{-2x},\quad O(1/|x|),\quad \sqrt{-2x},\quad x^2/(1-u).
\]
Over \(x\to+\infty\) only the small and the quadratic roots are real. These assertions follow by rescaling to the corresponding simple nonzero roots and by solving for the small root after dividing by \(x^3\). All ends occur here since the quartic has constant leading coefficient \(1-u\).

Assume the real zero set is regular and its ends pair on their respective sides, the first two left roots together, the last two left roots together and the two right roots together. This is one proposed gluing for the central piece. Then there are at most five compact ovals. **Five require \(f<0\)** and a saturated real-root pattern below.

## The count

Use the quartic coefficients and invariants \(I,J,\Delta,W\) of [09-horizontal](09-horizontal.md), taking \(x\) as base variable. We may suppose \(f\ne0\) and the finite real zeros of \(\Delta\) simple. Indeed perturb \(f\) slightly inside the family and then perturb each of the four lower quartic coefficients by small affine functions of \(x\). The end patterns persist uniformly by the same rescalings, while the compact remainder is stable. A prescribed real fiber with two double roots or a triple root costs two conditions, as does a root with both first derivatives zero using the free first jet. Hence the exceptional real fibers can be avoided. In particular excluding positive \(f\) excludes zero too by persistence.

In descending powers the quartic has coefficients
\[
 1-u,\quad -x^2+O(x),\quad -f x^2+O(x),\quad -2x^3+O(x^2),\quad O(x^2).
\]
Thus \(I,J,\Delta,W\) have degrees \(5,7,15,11\) with leading coefficients
\[
 -6,\quad -18f,\quad -32,\quad -108f
\]
respectively. The discriminant is positive at the left and negative at the right. Write \(2q+1\) for the number of real folds. There are \(q\) bounded positive-discriminant intervals. Let \(l\) count those with opposite endpoint signs of \(J\), and let \(e=1\) if the first fold involves the middle pair, zero otherwise. Let \(r\) count changes of sign of \(J\) between consecutive folds across bounded negative-discriminant intervals. Each such change requires two distinct zeros of \(I\), since \(I>0\) at the folds but \(I<0\) at an intermediate zero of \(J\). Thus \(r\le2\).

Cap the real ends by joining each of the three designated pairs. The number of circles is the number \(m\) of complete compact ovals plus three. Starting at the left caps the first death closes \(1-e\) circles and leaves two strands joined in the part already swept. Each bounded positive-discriminant interval closes one circle exactly when its endpoint signs agree, by the adjacent-pair count of [09-horizontal](09-horizontal.md). The right cap closes one more. Hence
\[
 q=m+1+l+e.
\]
At a fold \(27\Delta'=-(J/I)W\), so like signs on successive folds force an intervening zero of \(W\). Consequently
\[
 11\ \ge\ 2q-l-r\ \ge\ 2m+l+2e .
\]
This gives \(m\le5\). For five we have \(e=0,\ l\le1\).

## Including the first interval

Retain all positive intervals with matching endpoint signs, **including** the initial unbounded one with its sole negative label (the first death was an outer pair). In this list there can be at most one change of sign. Indeed
\[
 T^3-3I(x)T-J(x)
\]
has three real roots on each interval. At a fold with double root \(T_*\) one has \(J=-2T_*^3\). Thus matching labels bound a disk between the same two adjacent roots at both ends. The first interval instead gives an unbounded strip pinching at the first fold. On each chosen region the cubic sign is the label. For two or more changes choose four intervals preserving at least two changes, and interpolate a cubic polynomial \(T(x)\) through interior points, one in each corresponding region. It may be taken of exact degree three by varying one height slightly. Its evaluation in the displayed expression has degree nine. Each interior gap between chosen points requires at least two zeros, for exit and entry. With a sign change it requires at least three counted with multiplicity. The two exterior gaps each require at least one more zero. This includes the left gap for the unbounded strip since its boundary roots are \(O(|x|^{5/2})\) by rescaling, strictly smaller in order than \(T(x)\). The required ten zeros are impossible.

Reinserting one mixed interval adds at most two changes. Thus \(r+l\le1+2l\), and
\[
  11\ge 2q-l-r=12+l-r\ge11 .
\]
Hence \(r=1+l\), the labels start negative and end positive, and all eleven roots of \(W\) are simple real, one in each forced gap. There are none outside the extreme folds. Both extreme folds have negative discriminant derivative, so \(W\) is negative on the left tail and positive on the right. Its leading coefficient gives \(f<0\), as claimed. In particular \(I\) has at least \(3+2l\) real zeros, counting the right tail. The real-rootedness of \(W\) also holds before the generic perturbation by continuity since its leading coefficient is nonzero.

For any three bounded retained intervals containing both signs, every quadratic interpolant through interior points as above has coefficient of \(x^2\) strictly less than \(-f\). Indeed evaluation now needs seven zeros counting the one change and has degree at most seven, with seventh coefficient \(18([x^2]T+f)\). This must be negative since the last disk is positive and only one further zero is available. This is a restriction on the retained regions, not an exclusion of the saturated case.

## Location of the compact disks

Assume five ovals. Write \(U\) for the unbounded component of \(F<0\) between the two ends at the right. The three noncompact arcs are disjoint proper embeddings, each separating off the sector between its two adjacent ends. Here one can cut by a sufficiently large rectangle meeting only the six ends on its two vertical sides, and apply separation in the rectangle. The remaining central region has \(F>0\) off the oval disks. The three sectors have \(F<0\) off those disks. There is no nesting among the compact ovals, since a horizontal line through an inner disk would meet the cubic in \(x\) at least four times. Write \(N\) for disks with \(F>0\) inside and \(D\) for those with \(F<0\).

There is an \(N\) in \(U\), meaning that its exterior collar is in \(U\). Indeed if a mixed interval occurs, the retained labels have one change and reinserting the mixed interval adds two. Thus it cannot come last. The last positive-discriminant interval has both labels positive. The middle pair is born and dies there, forming a complete circle, and the other two roots continue to the right ends. The circle bounds the indicated \(N\). This argument may be applied after the arbitrarily small perturbations above since the compact configuration relative to the six ends persists. All other \(N\)'s are in the same region: a generic line through two of them needs four boundary crossings and would need at least two more between the two disks if their negative collars lay in different components.

Every \(N\) is at \(y>0\). Indeed a horizontal line at \(y<0\) through its interior has a positive tail at \(x\to+\infty\), and a negative tail at \(x\to-\infty\) belonging to the first left sector. This last identification follows from the two lower left end asymptotics. In addition to the two crossings of the disk itself the right side then requires one more crossing and the left side at least two, impossible for the cubic. Here and below statements about points of disks use their open interiors.

Choose generic points in two different disks, at least one an \(N\). Their chord \(x=p y+c\) has \(p>0\), and if there is a \(D\) it comes first in both coordinates. In fact the two disk passages require four roots of the quintic. The tails have opposite signs, positive at the left in the \(y\) coordinate and negative at the right. A \(D\) after an \(N\) would require three further crossings, so a \(D\) comes first. In either case the positive-\(y\) tail follows the last \(N\) with no additional crossing. It must therefore be in \(U\), forcing \(p>0\) by the four left end asymptotics. These strict point orderings persist for all choices in the open disks by openness.

For three disks including an \(N\), order the points by \(y\) and interpolate \(x=L y^2+M y+P\). Their \(y\) coordinates are distinct even for two \(D\)'s by the cubic intersection bound. **One has \(L>0\)**. We may take generic points. The evaluation has degree seven and leading coefficient \(-L^2(1+2L)\). Each disk consumes two roots and the sign at a disk point is the disk sign. If there is a \(D\), the only remaining crossing must be between the last \(D\) and the first \(N\). For three \(N\)'s the one remaining crossing must be on an exterior tail. In that case it cannot be on the positive-\(y\) tail: the negative-\(y\) tail would then have to stay in \(U\), but for \(L>0\) it lies below the two right ends, and for \(L<0\) it is on the left. Thus in every case the positive-\(y\) tail lies in \(U\), proving the assertion. The nongeneric equality case is impossible by varying a point.

## Four disks

The following interpolation observation was also found independently by reviewer 09. For four disks including both signs, interpolate
\[
                  x=p y+c+\frac{d}{y-q}
\]
at generic interior points. The linear system obtained after clearing the denominator uses columns \(y^2,y,1,x\) with nonzero determinant generically, and the conditions \(p d\ne0,\ q\ne y_i\) hold generically as well, by choosing arbitrary coefficients and distinct arguments before specializing to open disks. Then \((y-q)^3 F\) has degree eight with leading coefficient \(-p^2\). The four disk passages consume eight roots. Each passage is bounded away from the pole and both infinities by compactness of the disk. Consequently the cleared signs inside the disks are all positive. Thus \(q\) lies strictly between the last \(D\) and the first \(N\). Just to the right of the pole the curve must be in \(U\), since it has no crossing before reaching the first \(N\)'s exterior collar. It follows that \(d>0\) and \(q>0\), the latter also following directly from the cleared value \(-2qd^3<0\). The terminal tail gives \(p>0\).

The second divided difference on any three arguments is
\[
                       d/\prod_i(y_i-q).
\]
Two \(N\)'s and a \(D\) would give a negative difference, impossible. Hence the only possible counts are four \(D\)'s with one \(N\), or all five \(N\)'s. In the former case all triples of \(D\)'s have strictly negative second divided differences by using the \(N\) as fourth point. The strict statement again follows by openness.

## A conic in the four-one case

Through arbitrary generic interior points of the five disks pass the unique nonsingular conic. By Bézout the ten boundary crossings already exhaust the intersection count (the conic is not a component since the selected points avoid the curve). Thus the conic separates the signs onto different affine branches, since a transition between opposite signs would need another crossing. In particular it is a hyperbola, with one branch through the \(N\) and the other through the four \(D\)'s. Both tails of the former branch stay in \(U\). Neither asymptotic direction can be horizontal or vertical since these are intersections of the projective quintic with infinity. Thus both asymptotic slopes in \(x\) over \(y\) are positive, and both ends of the former branch have \(y\to+\infty\).

Writing the ordered slopes as \(0<p<q\), the conic therefore admits a parametrization
\[
             y=y_*+t+r/t,\qquad x=x_*+pt+qr/t,\qquad r>0.
\]
Indeed the product of the two centered affine linear factors is constant, so use a positive multiple of one as parameter and normalize the coefficient of \(t\) in \(y\). The opposite limits of the parameter on one branch give the same infinite sign of \(y\), forcing \(r>0\). The negative branch has the four \(D\) passages. Let their eight boundary parameters be \(t_i<0\), and write \(v_1,v_2>0\) for the two \(N\) boundary parameters. Then
\[
 \prod_{i=1}^8 t_i \cdot v_1 v_2=r^5 (q/p)^2,\qquad
 \sum_{i=1}^8 t_i +v_1+v_2=\frac{1-u}{p^2}-\frac{2x_*}p-3y_*-f-2p .
\]
These are the extreme coefficient identities for \(t^5F\). Replacing each parameter by \(r/t\) swaps \(p,q\) in the sum identity. Moreover any parameters taken from the interiors of two different \(D\) passages have product greater than \(r\). Indeed the second divided difference of \(x\) in \(y\) on three arguments is
\[
 \frac{(q-p)r\, t_1t_2t_3}
 {(t_1t_2-r)(t_1t_3-r)(t_2t_3-r)} .
\]
Use any third argument on the positive \(N\) passage and apply the strict convexity above. These conditions do not yet exclude such conics.

The same rational interpolation through four \(D\)'s must have \(p,d,q>0\), with \(q\) above all four arguments. In fact all four cleared signs are positive as before, giving the claim about \(q\). The negative second differences give \(d>0\); evaluation at the pole gives \(q>0\). The arc beyond the pole starts in \(U\) and cannot leave it, proving \(p>0\). In particular the third divided difference of \(x\) in \(y\) for the four \(D\)'s is strictly negative.

## A sufficient gluing criterion

If the regular five-oval central model with the stated end pairing exists, then there is a real quintic with eleven compact Hessian ovals. Here are the details, including freedom in the outer data so global obstructions can be applied to the local question.

Choose \(G\) as in [08-pure](08-pure.md), with \(G(0,1)=1/20,\ G_x(0,1)=0,\ \alpha=G_{xx}(0,1)<0\). Require \(g_0(z)=G_{yy}(1,z)=z^3+3\alpha z+\gamma\) to have three distinct real roots \(z_1<z_2<z_3\), with none a root of \(H_G(1,z)\). For compactness take \(H_G<0\) in all real directions. One choice is
\[
 20G=y(y^2-x^2)(y^2-4x^2).
\]
Indeed \(g_0=z^3-3z/2\). For a homogeneous binary quintic with five distinct real factors the Hessian is negative in every real direction. In a chart writing the dehomogenization as \(p\) of degree five this follows from
\(20pp''-16(p')^2<0\)
by strict Cauchy–Schwarz for the five reciprocals of the distances with sign to the roots, and simplicity at the roots. The chart can avoid a root at infinity.

Choose \(\lambda<0\) with
\[
                   z_0=-\lambda/2>z_3,\qquad
                   \lambda^2>-4\alpha(1-u).
\]
Let \(s>0\) tend to zero, \(t=s^3\). Use the normalized Hessian in [08-pure](08-pure.md), including its pure cubic term, with
\[
 \lambda_j=t\lambda,\quad \mu_j=t,\quad u_j=t^2u,\quad
 v_j=t^2s v_0,\quad w_j=t^2s^2w_0,\qquad
 (a_j,b_j,c_j)=t^3(sa_0,s^2 b_0,s^3 c_0).
\]
Set \(h=-f/3,\ v_0=2h,\ w_0=g-3h^2,\ c_0=k+h^3+w_0h,\ a_0=a+uh,\ b_0=b+h^2\). In the central scaling use \(X=s^2x,\ Y=s(y-h)\). This gives precisely the entries of the central model in the limit. Each matrix is a true Hessian since its mixed derivatives agree. The determinant has the opposite sign to \(F\), which does not change its curves.

### Four pieces

We describe the regular real pieces retained after truncating their ends. Each compact truncated arc or circle, away from the stated contacts, persists by smooth convergence.

* In the original coordinates the limiting outer curve \(O\) has equation \(x^2G_{yy}+H_G=0\). Its normalization away from the origin is parametrized by the slope \(z=y/x\), with \(x=-g_0(z)/H_G(1,z)\). Cut at \(z_1,z_2,z_3,\infty\).
* In the coordinates \((tX,tY)\) the limiting determinant divided by \(t^5\) is \(X^2 C_*\), where
\[
 C_*=G_{yy}(X,Y)+\lambda X^2+2XY .
\]
Away from \(X=0\) use the curve \(R\) given by \(X=2(z_0-z)/g_0(z)\), \(Y=zX\). Cut at the same three poles and at \(z_0,\infty\), which are the two preimages of the origin.
* In the strip \(X=\sqrt t\, Z\), away from \(Y=0\), dividing once more by \(t\) gives \(Y^3(Z^2-S(Y))\), where \(S(Y)=Y(-\alpha Y^2-\lambda Y+1-u)\). The two other roots of \(S\) are negative and distinct by hypothesis. Thus \(K\), the curve \(Z^2=S(Y)\), supplies one complete oval and two positive-\(Y\) arcs running from zero to infinity, distinguished by the sign of \(Z\).
* The central model supplies the five compact circles, plus an arc connecting each pair of the six ends in the hypothesis. Denote the four left ends by \(L_1,\ldots,L_4\) from bottom to top, and the two right ends by \(P_1,P_2\).

### Connections

The three simple-slope collars between \(O\) and \(R\), and the cusp collar between \(O\) and \(K\), are the ones constructed in the three-simple-directions argument of [08-pure](08-pure.md). Explicitly, between \(Mt\le|x|\le\delta\) in the original coordinates the determinant divided by \(x^5\) near a finite root is uniformly close to \(g_0(z)\), including first derivatives in \(z\). Here and below the errors can be made small by choosing \(M\) large, \(\delta>0\) small and then \(s\) small. The sign of \(x\) matches the sign of \(X\) across the collar. On \(O\) and \(R\) alike this means the sign of \(g_0\), since \(z_0>z_3\) and \(H_G(1,z_i)<0\). Thus the same sides of each mark join. At the cusp use original \(y\) between \(Mt\) and \(\delta\), with \(x=y^{3/2}z\). Division by \(y^6\) gives \(z^2+\alpha+o(1)\), with the same sign matching between \(x\) and \(Z\).

In the coordinates of the first scaling write the determinant divided by \(t^5\) as \((X^2+t A_1)C_1-t B_1^2\), with entries as in [08-pure](08-pure.md). Between \(Ms\le Y\le\delta\) put \(X=\sqrt{tY}\,z\). For bounded \(z\) the ratios \(A_1/Y,\ B_1/Y^2,\ C_1/Y^3\) approach \(u,1,1\) in the same uniform sense, since \(X/Y^2=O((s/Y)^{3/2})\). Division by \(tY^4\) therefore gives \(z^2+u-1+o(1)\). These two arcs join \(K\) to \(L_4,P_2\) respectively for negative and positive \(z\), using the large positive \(y\) roots \(x\sim\pm\sqrt{(1-u)y}\) of the central model.

Finally take \(Ms^2\le|X|\le\delta\) and \(Y=\sqrt{|X|}\,z\). Here \(A_1=O(\sqrt{|X|}),\ B_1=O(|X|)\), and \(C_1/|X|^{3/2}\) is close to \(z^3+2\operatorname{sign}(X)z\). The terms with \(t\) give errors \(O(t/|X|^{3/2})\) after dividing by \(|X|^{7/2}\). All these estimates hold with first derivatives in bounded \(z\). Thus the simple root near zero connects the two sides at \(z_0\) of \(R\) to the small central ends \(L_2,P_1\) according to the sign of \(X\). For negative \(X\) the other two roots connect the two sides at infinite slope of \(R\) to \(L_1,L_3\) according to the sign of \(Y\). The collars can be taken disjoint. In particular in the \(K\) collar \(X^2/Y\) is of order \(t\), whereas in the last collar for \(Y>0\) this ratio is at least a fixed positive multiple of \(|X|^{3/2}\ge M^{3/2}t\). All connections use simple graphs, so increasing the fixed truncations to overlap the collars preserves the identified arcs.

### Count

The two consecutive intervals between the three finite roots each supply a circle from \(O\) and \(R\). From \(z_3\) toward \(+\infty\) on \(O\), positive \(x\) leads through \(K\) to \(P_2\). On \(R\) that side leads to \(z_0\) at positive \(X\), hence \(P_1\). The right pairing closes a third circle. From \(z_1\) toward \(-\infty\) on \(O\), negative \(x\) leads through \(K\) to \(L_4\). On \(R\) the corresponding end has \(X<0,\ Y>0\), hence \(L_3\). This closes a fourth. The remaining arc of \(R\) from \(z_0\) toward \(+\infty\) has \(X<0\) and ends at \(Y<0\), connecting \(L_2\) and \(L_1\) for a fifth. With the complete oval of \(K\) and the five central ovals we obtain eleven disjoint regular circles. The compactness hypothesis on \(H_G\) can be dropped for the projective count by using the homogeneous slope parametrization \([-g_0:-zg_0:H_G(1,z)]\) on the finite-slope arcs of \(O\), regular by the slope coordinate itself.

This proves the conditional criterion. It provides neither a five-oval example nor an exclusion of every singular central limit.

## Excluding regular five-oval models

**Joint argument with reviewer 09.** The gluing freedom gives an obstruction. In fact under the stated end pairing the regular central model has at most **four** compact ovals.

Suppose otherwise, so there are five by the first count. We have \(f<0\) and at least one \(N\). We can require \(u k\ne0\) by small perturbation since the regular configuration and the six ends persist. We will use the gluing proof, but for a symmetric matrix of cubics, which is sufficient for the directional tests of [10-wronskian](10-wronskian.md) and [10-c4](10-c4.md).

Take the split \(G\) above. In the first entry only replace \(\lambda_j y^2\) by \(t\lambda_A y^2\), with
\[
 \lambda_A<0,\qquad \lambda_A^2>-4\alpha(1-u).
\]
If \(u>0\) also require \(\lambda_A^2<-(4-3u)\alpha\), possible since \(\alpha<0\). This changes only the strip polynomial by replacing \(\lambda\) there by \(\lambda_A\). Its sign pattern and marks are unchanged. The outer cubic \(R\) still uses \(\lambda\) in the third entry. The central limit is unchanged since its first entry changes by \(s(\lambda_A-\lambda)(y-h)^2\). The same estimates in every collar apply. We thus have eleven regular ovals of the symmetric determinant, and may make further generic perturbations of the matrix smaller than every required scale. In particular assume the determinant smooth projectively and the directional discriminant simple as in 10-wronskian.

There is a definite singular direction arising over the disk of the chosen \(N\), in a fixed compact subset of the nonzero finite directions in the central chart. To see this, use \(t'\) as direction parameter for \((t',1)\) and the central matrix with its three entries scaled by the positive factors of the central limit. These rescalings amount to congruence and an overall positive factor, since in the determinant the two diagonal scales multiply to the square of the off-diagonal scale. Over the disk the incidence surface of real isotropic directions is two copies of the disk glued at the boundary. Indeed the determinant is negative inside and positive just outside, with a simple zero along the oval. The two real lines over the open disk coalesce on the boundary. This sphere has a direction extremum by lifting its map to the direction circle to a real function. Equivalently the corresponding directional cubic has a real solitary node there, by the nondegenerate Morse projection of 10-wronskian. Its spatial coordinates stay bounded. No such critical directions on this sphere can tend to zero: the limiting equation and its two spatial derivatives would give a singularity of \(C=2xy+y^3+fy^2+gy+k\), impossible since \(k\ne0\). Nor can they tend to infinity since \(A=x^2+uy+a\) has \(u\ne0\).

We recall the invariant calculations of [09-center](09-center.md), using \(d=t'\) below. For the binary octic \(P=c_4/16\) of the directional cubic, use positive constant rescalings independent of \(d\). Its central limit satisfies
\[
 d^{-4}P(d)=(d^{-2}-2d-f)^2+3u(2/d-d^2)-3g .
\]
The right side has a unique minimum on each open ray. Indeed its derivative is
\[
 -4(1+d^3)d^{-3}\big(d^{-2}-(2-3u/2)d-f\big).
\]
The last factor is positive for \(d<0\), strictly decreasing from positive to negative for \(d>0\), since \(f<0,\ u<1\). Both minima are nondegenerate. Thus each ray contains at most two limiting real roots counted with multiplicity. The fixed limit has \(P(0)=1\) and degree six with leading coefficient \(4-3u\). The two remaining octic roots at infinity are **nonreal** in the perturbed model. Indeed in the reciprocal chart \(1/d=s z\), the rescaling of 09-center yields the limit
\[
            (\lambda_A+2z)^2-3u(\alpha+z^2).
\]
Its discriminant \(12u(\lambda_A^2+(4-3u)\alpha)\) is strictly negative, for \(u>0\) by the imposed upper bound and for \(u<0\) by the lower bound. Its roots are distinct, consuming both roots at infinity by continuity. There are therefore disjoint fixed compact subintervals of the two open rays (one per ray) containing all real octic roots, at most two on each, for sufficiently small \(s\).

We need two real saddle directions separating these two compact intervals. Here again use the rescalings of 09-center:

1. At \(d=\sqrt s\,\xi\) the scaled local equation around the \(x\)-axis point at infinity tends to
\[
              (2z+\lambda+\xi^2)V+g_0(z).
\]
Its stationary value in \(z,V\) is \(g_0(-(\lambda+\xi^2)/2)\), having simple real zeros because \(-\lambda/2>z_3\). The spatial Hessian has determinant \(-4\). Thus there is a persisting real saddle direction tending to zero by the implicit function theorem.
2. At \(1/d=s z\) the reciprocal cubic in scaled coordinates with homogenizing coordinate \(w\) tends to
\[
           X^2 w+uYw^2+(\lambda_A+2z)Y^2w+(\alpha+z^2)Y^3.
\]
At \(z=-\sqrt{-\alpha}\) use \(Y=1\). There are real saddle nodes at \(w=0,\ X=\pm\sqrt{-\lambda_A-2z}\), since the mixed spatial derivative is \(2X\) and the pure \(X\) derivative of order two vanishes. The critical value derivative in \(z\) is \(2z\ne0\). Thus a saddle direction persists tending to infinity.

Both limiting calculations use only polynomial substitutions and converge with derivatives near the indicated points. The extra first-entry perturbation survives only through \(\lambda_A\) in the second display. Arbitrarily small generic perturbations can be taken after these tests.

Finally, 10-c4 forces at least four real octic roots and at least \(4+2e'\) if there are \(e'\) definite singular fibers on the exterior incidence component. Thus \(e'=0\). Every positive-discriminant interval has the same node type at its endpoints, by the sphere and exterior interval argument of 10-wronskian. A change of type between successive directions therefore occurs in a negative-discriminant interval and requires at least two distinct octic roots there.

Cut the real direction circle at the two saddle directions just found. Each resulting arc contains at most two real octic roots, by their separation above. The definite direction supplied by \(N\) lies on one arc. From the saddle at one end to that definite direction and back to the saddle at the other end requires two changes of type, hence at least four distinct octic roots on that arc. This contradiction completes the exclusion.

This does not assert that every smoothing of a singular central limit can be kept while independently changing the outer quadratic coefficient of the first entry.

## Singular central limits: transfer of the sign bound

Here we work on the actual sequence rather than changing the first entry. Use the normalization and outer simplicity hypotheses of [08-pure](08-pure.md), so \(\alpha\ne0\), \(G_{yy}\) is squarefree and has no common root with \(H_G\). Use the scaling in the first paragraph of the present note, **without** assuming \(u<1\) or regularity of the central model. We require \(\mu\to1\), \(u\ne1\) in the limit, and the five finite limits specified there. All coefficients and the leading form can vary along the sequence. The translation \(h\) can be taken with the current coefficients. Suppose eleven projective components occur. Then necessarily
\[
 \alpha<0,\qquad u<1,\qquad \lambda<0,\qquad
 \lambda^2\ge -4\alpha(1-u),\qquad f\le0 .
\]
In addition \(g_0\) has three real roots. At equality in the fourth inequality the solitary strip node must produce a small oval with positive determinant and negative third entry inside. These are the inputs for the directional argument in [09-center](09-center.md).

Take arbitrarily small generic smoothings preserving eleven circles as in 08-pure. The matrix version of the smoothing in [06-singular](06-singular.md) can be used whenever the directional tests require it. We may arrange them negligible on all the fixed rescaled compact sets below. The collars from the sufficient gluing proof above still apply over the complex numbers, with absolute values in the estimates. In the two square-root comparisons use a root of the annular parameter on its double cover. The sheets exchanged by a circuit give one seam. The sign of \(1-u\) is not needed for the complex comparisons, only its nonvanishing. In particular \(O\) meets \(R\) at the three distinct slope collars, and \(K\) at the cusp. The central piece meets \(K\) at its zero end, and \(R\) at its two ends over the origin. These assertions use the equations of the collars, not the particular real ordering assumed for sufficiency.

### The central piece

Use a large fixed disk \(|x|\le M\) in the central coordinates. The four bounded \(y\) sheets exist by the constant nonzero leading coefficient \(1-u\) of the limiting quartic. More explicitly take a fixed circle in \(y\) enclosing all limiting roots strictly over a neighborhood of the closed disk. By the argument principle it still encloses exactly four roots. Their elementary symmetric functions are holomorphic in \(x\) and converge with derivatives, by integrating the logarithmic derivative against powers of \(y\) and using Newton identities. The resulting monic quartic gives the same piece. Impose simple branching by a further generic arbitrarily small perturbation of the equation if needed. This last adjustment can be made after the matrix smoothing since only the topological and sign conclusions of this section use it. Any strictly enclosed strip oval obtained below also persists on the smooth matrix curve by choosing the final adjustment within a stability neighborhood of that curve.

There are fifteen branch orders by the discriminant degree and the argument principle. At the boundary there are three cycles, one for each of the quadratic and small roots and one for the two square-root sheets together. All three are invariant. The piece is connected even for reducible central limits. Otherwise group the roots according to a partition into separate connected pieces. The product of their pairwise differences across the partition is single-valued, holomorphic and nowhere zero, hence has winding zero on the boundary. Yet the large-\(M\) limiting asymptotics give positive winding: each difference involving the quadratic root has order two in \(x\), and every other difference across groups has order \(1/2\) by the square-root expansion. These expansions hold uniformly on the complex circle by rescaling at simple roots. Each partition is a union of the indicated boundary cycles, and the winding persists by convergence. This is impossible. The Euler characteristic is \(4-15=-11\), so the capped genus is five.

### The other pieces and possible nodes

The strip piece \(K\) is connected, since zero and infinity are simple branch values of \(Z^2=S(Y)\) when \(u\ne1\). If the other two roots merge, remove small branch disks on the normalization and include the smoothing of the resulting ordinary node. This smoothing joins the two branches by an annulus. For example in analytic Morse coordinates it is the smoothing of a product of two coordinates; the real structure either exchanges the two branches or preserves both. Thus \(K\) has capped genus one also in this case, with its same two ends. The piece \(R\) is connected of capped genus zero. If \(g_0(z_0)\ne0\), use the given parametrization. If \(g_0(z_0)=0\), the line \(Y=z_0X\) and the residual conic meet also at \(X=-2/g_0'(z_0)\ne0\), transversely there. The conic is smooth, with slope parametrization \(X=-2(z-z_0)/g_0(z)\) after cancellation, and the nonzero crossing is smoothed by one annulus joining two connected pieces. Their contacts at the origin are handled separately by the central piece. In either case \(R\) has the three slope and two central ends. Finally \(O\) is the connected rational outer piece as in 08-pure, with its four ends.

These four connected invariant pieces have seven seam attachments: three between \(O,R\), one between \(O,K\), one between \(K\) and the center, and two between \(R\) and the center. Their genera plus the four independent cycles of the attachment graph give \(0+0+1+5+4=10\), the full smooth genus. One can take the cuts on graphs in the overlapping annuli: for example at large fixed central \(|x|=M\) the two square-root sheets and small sheet enter the \(X\)-annulus, and the quadratic sheet enters the \(Y\)-annulus by its asymptotic \(y\sim x^2/(1-u)\). Thus the latter cut runs twice around the \(Y\)-annulus. Its lift winds once in the connected double cover, equivalently one can use a round \(|Y|\) cutoff there. All intermediate graphs are embedded and meet at simple transferred roots on fixed cut neighborhoods, so changes of cuts there give collars of the same surfaces.

Maximality forces every seam real, since each piece has connected complement and at least one real seam. It also forces all marks on each capped piece to lie on a single real circle. These are the connected-complement observations of 08-pure: after joining on one real mark each additional attachment must split a circle, and a conjugate pair of attachments cannot do this. In particular all three roots of \(g_0\) are real, so \(\alpha<0\). On \(K\), infinity lies on the positive-\(Y\) side. Its mark must share a real circle with zero. Since the two arcs leaving zero lie on the side of sign \(1-u\), we must have \(u<1\). Indeed a path between these branch points avoiding both in its interior must project into one component of the real projective line minus those points. This argument applies to the smoothed piece too, cutting off fixed small neighborhoods of the ends and any node.

With simple roots the other two roots of \(S\) must be real by maximality of \(K\), and negative by the same-circle requirement. At a repeated positive root the two preimages of the crossing on the rational normalization separate zero and infinity, as is seen using a parameter proportional to the signed square root of \(Y\). A maximal smoothing must split this circle, separating the two marked points, impossible. At a repeated negative root the two preimages are conjugate. A second real circle is needed, so the solitary node must give a small oval. In the strip the determinant limit is \(Y^3(Z^2-S(Y))\), strictly negative in a punctured neighborhood of that node. The small oval therefore has positive determinant inside. The third entry is negative there by its limit \(Y^3\). This proves the stated strip assertions and the inequalities on \(\lambda\).

### Pairing at the central cut

The capped central piece has six real circles, with all three marks on one. Thus there are five complete central ovals. At the real cut use the labels \(L_i,P_i\) as in sufficiency. The caps themselves pair \(L_1,L_3\), \(L_2,P_1\), \(L_4,P_2\), by the boundary cycles. We need instead the pairings of the arcs **inside** the piece. They must agree with those supplied by the complement. Indeed the complement also has its three marks on a single capped circle. The three interior arcs of that circle and the three central arcs must produce three circles on gluing, so the induced pairings agree.

The complement pairs \(P_1,P_2\). To check this, the sign of \(X\) at each of the three \(R\)-to-\(O\) collars equals the sign of \(g_0(z)\) on the corresponding side in \(O\), since \(H_G(1,z_i)<0\). The sign at the \(K\)-to-\(O\) collar likewise agrees with that of the large slope, and \(K\) keeps each sign along \(Y>0\) from zero to infinity. Thus a passage through \(O\) between successive collars preserves the signs at its ends, whether or not a projective infinity point intervenes. On \(R\), \(X\) does not vanish away from the cut at the origin, including on the nonzero crossing if present. Thus the two positive ends in the complement join. Moreover \(L_4\) goes via the negative \(K\) arc to \(O\) at negative infinite slope and thence to \(z_1\) from below. On \(R\) the interval \(z<z_1\) has \(X<0\) and reaches the central end with \(Y>0\), hence \(L_3\). This interval is unchanged even if \(z_0\) is another root since \(z_0>0>z_1\). The remaining pair is \(L_1,L_2\).

### Analytic projection bound

The real quartic over the fixed central disk therefore has the exact cap count used at the beginning of this note. Its analytic coefficients may be multiplied by \(1-u\) so they converge to the displayed quartic coefficients. At the left and right cuts the discriminant signs are positive and negative. The number of real folds is odd and at most fifteen. Suppose \(f>0\). Then the limiting \(W\) is of exact degree eleven and \(I\) of degree five, so by the argument principle the same bounds on their real zeros apply on the fixed interval, taking the cut sufficiently large. The two extreme values of \(W\) have signs positive on the left, negative on the right.

For the count here it suffices to use the basic inequality \(11\ge 2q-l-r\ge10+l+2e\) with \(m=5\). Hence the first fold has negative label since \(e=0\), and \(W\) there is negative. This costs one additional zero before the first fold, forcing \(l=0,\ r=2\) by \(11\ge 12+l-r+1\). The last label is then negative too, which by itself is consistent with the right tail. We rule out the required two switches by the following compact version of the section argument.

Take the first strip and three bounded intervals retaining two sign switches. This is possible since the labels run from negative through positive back to negative. In the first strip fix the abscissa \(x_*\) far to the left of all limiting discriminant roots, including the nonreal ones in absolute value. Choose two distinct fixed heights strictly inside the strip of the limiting resolvent there, between the middle and upper simple roots. These heights remain available on the sequence. In the other three intervals choose one interior point of each corresponding disk. Interpolate a polynomial \(T\) of degree at most three, choosing between the two heights at \(x_*\) so its cubic coefficient has absolute value bounded below uniformly. Indeed the change of cubic coefficient is the fixed height difference divided by the product of three abscissa differences, which are bounded above in absolute value.

On a subsequence either the coefficients stay bounded and converge to those of a genuine cubic, or their norm tends to infinity and the normalized sections converge to a nonzero polynomial. In the first case the limiting evaluation \(T^3-3IT-J\) is of degree nine, and the limiting section is outside the strip at some fixed point sufficiently far left of \(x_*\), by the \(O(|x|^{5/2})\) bound. In the second case divide the evaluations by the cube of the coefficient norm. The resulting limit is a nonzero polynomial of degree at most nine, and the sections leave the strip at some fixed point to the left of \(x_*\) where the normalized limit is nonzero. In either case the original cuts may be extended to that point and to any larger fixed complex disk. The four bounded sheets still converge there and no new intervening real folds arise to the left of \(x_*\) by compact convergence away from the discriminant. The argument principle now bounds the roots of the evaluations on the enlarged interval by nine. But the four chosen points each require entry and exit, including the first entry by the extended left cut, and two switches cost two additional roots. This contradiction proves \(f\le0\) for the singular transfer as well.

## Wider scales when the mixed quadratic is present

Still under outer simplicity, \(\mu\to1,\ u\ne1\), the five boundedness assumptions on the central scaling are automatic along an eleven-component sequence. The proof reuses the local arguments in [08-pure](08-pure.md). We check which hypotheses of those arguments persist.

Use coefficients after division by their first powers of \(t\) as at the start of the note. Contrary to the claim suppose
\[
 \rho=\max(|a|,|b|^{1/2},|v|,|w|^{1/2},|c|^{1/3})\gg s=t^{1/3}
\]
along a subsequence, with ratio tending to infinity. The first obstruction in 08-pure gives \(\rho\to0\). Put \(X=\rho^2 x,\ Y=\rho y,\ \epsilon=t/\rho^3\to0\). Divide \(a,b,v,w,c\) by \(\rho,\rho^2,\rho,\rho^2,\rho^3\) respectively, reusing the letters for these new scaled coefficients. Their maximum absolute value is one. In these coordinates the determinant divided by \(t^5\rho^7\) has the form
\[
 (x^2+\epsilon A_*)C_*-\epsilon B_*^2 ,
\]
where on bounded boxes
\[
 \begin{aligned}
 A_* &=uy+a+O(\rho y^2+\rho^2(|y|+\rho|x|)^3),\\
 B_* &=ux+\mu y^2+vy+b+O(\rho |xy|+\rho^2|x|(|y|+\rho|x|)^2),\\
 C_* &= y^3+wy+c+(2\mu y+v)x+O(\rho x^2).
 \end{aligned}
\]
Here the entries retain the current \(u,\mu\). The estimates follow by substitution since \(G_{j,xy}(0,1)=0\) and \(G_{j,yy}-Y^3\) is divisible by \(X^2\).

Write \(P=y^3+wy+c,\ Q=y^2+vy+b,\ L=uy+a\) at the limit. The residual cubic \(P+(2y+v)x=0\) is reduced. It consists of a rational graph and possibly a line at a common root of \(P,2y+v\). Every component reaches the exterior: near \(x=\infty\) there is one finite-\(y\) end and one square-root pair. The large-\(X\) collar from the gluing proof works with \(M\rho^2\le|X|\le\delta\), since \(a\) before the new scaling is \(O(\rho)\), and similarly for the other four parameters. The terms involving \(t\) in that collar cost \(O(t/|X|^{3/2})\). These three sheets join \(R\) and hence the outer curve. At \(x=\sqrt\epsilon\,Z\) the primitive strip now reads
\[
                       Z^2=Q^2/P-L.
\]
It is connected by the odd pole order one at infinity, since \(u\ne1\). That end reaches \(K\) by the other collar on \(M\rho\le|Y|\le\delta\). There \(X=\sqrt{tY}\,z\) and \(X/Y^2=O((s/|Y|)^{3/2})\) as before. Only complex paths through regular parts of the outer components are needed.

We give the successive deductions in the new scaled variables.

1. **\(w=c=0\) in the limit.** The proof of the first strip exclusion of distinct roots of \(P\) and of “One double root” in 08-pure applies. The pole order at infinity there was three. Only its odd parity was needed. For a nonreal pair either two poles give nonreal branch points or the two simple vertical lines give nonreal contacts of total order two each, as before. For simple real roots use the same mark separation. For a double root the \(M\sqrt\epsilon\le|x|\le\delta\) annulus has two sheets near the root, with positive discriminant winding at the outer cut by reducedness of \(P+(2y+v)x\). The inner pole or the double vertical tube, including the transverse projection shear, has exactly the same limiting equation and winding as in that argument. No projective simplicity of this residual cubic at infinity was used in the local winding. It suffices that all its components attach outside, as just verified.
2. **\(v=0\) in the limit.** Apply “The unrestricted linear term” of 08-pure with \(\epsilon\) in place of \(t\). For a nonzero limiting \(v\) the substitution
\[
 d=\max(\sqrt{|w|},|c|^{1/3},(\epsilon b^2)^{1/9},\epsilon^{1/7}),
 \qquad x=d^3\xi,\quad y=d\eta
\]
has the identical cubic limit and affine square term. Indeed \(A_*=O(1),\ B_*-(b+vy)=O(d^2)\) and \(C_*-(P+vx)=O(d^4)\) there, with \(P\) here using current coefficients. In the further strip where the affine limit vanishes, the mixed entry is compared to \(\max(|b|,d)\) so the same bounds suffice. The outer graph \(x\sim-y^3/v\) now joins the regular point of the reduced residual graph through zero, and on the imaginary ray the estimate \(B_*-(b+vy)=O(|y|^2+|x|)\) is unchanged. The first strip has its outside connection as proved above. Thus both the fold obstruction and the finer separation argument apply.
3. **\(b=0\) in the limit.** Otherwise the primitive strip has the two marks at zero and infinity, reaching a connected complement by the same three-sheet annulus as in “The constant mixed entry” of 08-pure. All roots of
\[
               (u-1)y^4+a y^3-2b y^2-b^2
\]
must be real and strictly negative by that argument: the marked circle starts on the positive side at zero, and an intermediate even contact would separate its two marks. Again the linear coefficient vanishes, impossible.
4. **\(a=0\) in the limit.** If not, the proof for nonzero \(\mu a\) in 08-pure applies. To detail the changes, the primitive strip needed there is now \(Z^2=(1-u)y-a\), still connected, still with two distinct preimages at zero and one real mark at infinity. All subsequent calculations take place at \(x,y=o(1)\) or in collars to fixed small cuts. They use
\[
 A_*=a+O(|y|+|x|^3),\quad
 B_*=b+vy+O(|y|^2+|x|),\quad
 C_*=P+(2\mu y+v)x+O(x^2)
\]
with bounded polynomial coefficients in the remainder terms, all valid here. In particular at scale \(\epsilon^{1/4}\) the two simple roots of \(Z^2+a\), the small finite root at the \(Z=\infty\) end and the square-root pair give the same four connections. At the wider scale of the cubic envelope argument the external annulus still has three sheets near \(y=0\) over \(M\sqrt\epsilon\le |x|\le\delta\) because \(C_*\) tends to \(y^3+2xy\) and its three roots separate at the outer cut. Both the graph and the line of that limiting cubic join the exterior. For the smaller contact cuts in that argument, the nonzero affine perturbation of the depressed cubic still comes from \(2\mu xy+vx\) with \(\mu\to1\). The \(O(x^2)\) errors vanish at those scales. Hence the four-mark, equal-mean, envelope and final flex exclusions there give the same contradiction.

All four deductions use coefficient limits only after the indicated normalizations. The new small parameter \(\epsilon\) is bounded below by \(t\) for small \(\rho\), so smoothings negligible in every power of \(t\) suffice throughout. The deductions contradict the defining maximum of one. This proves the asserted boundedness and allows the singular central transfer for arbitrary relative rates in this case.

## The last exceptional central curve

Assume \(u=a=b=0\) in the central limit, the remaining case of [09-center](09-center.md). Write \(P=y^3+fy^2+gy+k\), so
\[
                 F=y^4-x^2(P+2xy).
\]
For \(y\ne0\) put \(q=y^2/x\). The equation becomes
\[
                 q^3-Pq-2y^3=0.                                  \tag{1}
\]
Here \(q\ne0\), so the change is invertible.

Suppose first that \((k,g)\ne(0,0)\). Over the function field of \(y\), a factorization of (1) would give a polynomial root. Degree comparison rules out every positive degree, so the root must be the constant \(-2\), with \(P=y^3+4\). But the other factor \(q^2-2q-y^3\) then has a nonmaximal normalization: the double cover \((q-1)^2=1+y^3\) has a nonreal branch pair and a real branch at infinity. Its truncated normalization persists away from finitely many cuts, contrary to 08-pure. Hence we need only treat an irreducible (1).

Transfer the three sheets over a fixed large closed complex annulus in \(y\) enclosing all nonzero discriminant values in its interior. All \(q\)'s there are bounded above and bounded away from zero. Thus the actual equations under the substitution retain those three sheets with their analytic monic cubic coefficients converging on the annulus, by the contour argument already used. The transfer is connected: monodromy on the original normalization is transitive, and generating loops around all finite branch values including zero fit in the annulus away from the discriminant and persist. Use generic smoothings with simple branching. Cap each boundary cycle using its model covering disk, with its projection retained. This is the ordinary equivariant capping up to a small boundary isotopy.

The discriminant is \(4(P^3-27y^6)\), of degree nine. At infinity the three sheets are one root tending to \(-2\) and a square-root pair \(q\sim\pm y^{3/2}\). These two marks reach the same connected exterior: in the \(x\) projection they are exactly the large-\(|x|\) square-root pair \(y\sim\pm\sqrt{-2x}\) and quadratic sheet \(y\sim x^2\), which attach through \(R,K\) respectively. More precisely on changing the large fixed \(y\) cut to the large fixed \(x\) cut one follows compact subannuli on the two regular ends, avoiding the third \(x\)-projection end where \(y\to0\). These connections persist for sufficiently advanced sequence members. Consequently the two caps must be on a single real circle. Indeed one may glue just the connected exterior component meeting them, also if it meets other boundary cycles. The same merge-and-split rule applies to this union. By maximality the remaining circles then all miss the fiber at infinity.

* If \(k\ne0\), the three roots at zero are distinct, with no branching. Thus the capped genus is three from nine branch orders in the annulus and one at infinity. The three circles missing infinity need six real extrema. Yet at most three real branch orders occur off infinity. Indeed every real nonzero discriminant zero comes from \(P-3y^2=0\), including multiplicities, and the count transfers by compact convergence.
* If \(k=0,\ g\ne0\), the discriminant order at zero is three. There one root is asymptotic to \(-2y^2/g\) and the other two to \(\pm\sqrt{gy}\), so capping at zero puts back one branch order. The genus is two from six orders in the annulus plus one at each end. The two circles missing infinity need four extrema. Away from zero and infinity the only real limiting orders come from the quadratic \(y^2+(f-3)y+g\), so at most three extrema are available including the cap at zero.

Finally \(k=g=0\) gives
\[
                F=y\big(y^3-x^2(y^2+fy+2x)\big).
\]
The second component is irreducible, with \(x=(z^3-fz-2)/z^2,\ z=y/x\), and neither coordinate axis divides that component. At the origin the tangent directions on it are the three roots of \(z^3-fz-2=0\), distinct with one real and two nonreal since \(f\le0\). These are distinct also from the line \(y=0\). Attach the local smoothing at this ordinary fourfold point to the truncated normalization of the second component, leaving the seam to the line free. The local smoothing is connected by the winding argument in 08-pure. There is a real attachment and a conjugate pair between the two connected pieces, violating maximality of their capped union. This finishes the exclusion.

Combining this argument with [09-center](09-center.md), the singular transfer and the wider scales, the outer simplicity hypotheses exclude eleven whenever \(\mu\to1\) and the scaled \(u\) has limit different from one. The case \(u=1\) loses both the simple strip mark and the quartic leading coefficient.
