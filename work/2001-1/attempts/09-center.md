# [2001-1](../../../catalog/2001/2001-1.json) · Directional constraints in the central model

Candidate tests for the first paragraph of [08-center](08-center.md). Use its notation after the translation there. Assume eleven projective components along the sequence, so the directional Wronskian splits completely by [10-wronskian](10-wronskian.md). Smoothings may be chosen negligible compared to every power of \(s\). The following claims apply to that sequence, without assuming regularity of the central model.

Write \(G_{yy}(1,z)=z^3+3\alpha z+\beta\) at the leading limit in [08-pure](08-pure.md). Assume \(\alpha\ne0\). Then

* if \(k\ne0\), necessarily \(\alpha<0,\ \lambda\le-2\sqrt{-\alpha}\);
* if \(u\ne0\) and \(\lambda<0\), then \(\alpha<0\) and \((4-3u)a+fu^2\le0\).

## Fixed directions

For \(t^2 A+2t B+C\), use \(P=c_4/16,\ Q=2c_6/64\) in the convention of 10-wronskian. Set
\[
 p=1-ft^2-2t^3,\quad q=2ut-gt^2-ut^4,\quad r=u^2-k-2bt-at^2 .
\]
Projection from the \(x\) point at infinity gives the binary quartic
\[
 (ut+y)^2-t^2(y^3+(2t+f)y^2+(ut^2+g)y+at^2+2bt+k).
\]
Its coefficients are \(0,-t^2,p,q,t^2r\), so by [09-seven](09-seven.md) (dividing its projected quartic by four)
\[
 P=p^2+3t^2 q,\qquad Q=-2p^3-9t^2pq-27t^6r.
\]
Use \(W=2P Q'-3P'Q\). Direct expansion gives
\[
 W=324k t^5+\cdots-54((4-3u)a+fu^2)t^{13}.
\]
Thus \(W/t^5\), if nonzero, has only real roots.

For reference \(t^{-4}P=(t^{-2}-2t-f)^2+3u(2/t-t^2)-3g\). Its derivative is
\[
 -4(1+t^3)t^{-3}\big(t^{-2}-(2-3u/2)t-f\big).
\]
When \(f<0,\ u<1\) there is a unique minimum on each ray. The negative-ray minimum is \((3-f)^2-9u-3g\). The other occurs where the last bracket vanishes. Thus if \(u<0\) and \(\lambda^2>-4\alpha(1-u),\ \alpha<0\), both minima must be nonpositive. Indeed [10-c4](10-c4.md) gives at least four real projective roots of the limiting \(P\) including multiplicity, and the two roots escaping to \(t=\infty\) are nonreal in the actual sequence by the outer computation below. Each ray can contribute at most two, including multiplicities.

## Near \(t=0\)

Write \(A_s,B_s,C_s\) for the actual scaled matrices. Use \(t=\sqrt{s}\,\xi\) and affine coordinates \(x=1\) in the homogenized cubic, denoting the homogenizing variable by \(w\). At the limit the curve is
\[
                 2yw+y^3+fy^2w+gyw^2+kw^3=0.
\]
For \(k\ne0\) it has just one singular point, a node at zero. In fact its projective derivative in \(x\) is \(2yw\) before setting \(x=1\); if \(w\ne0\) then \(y=0\) is impossible, and otherwise only this node occurs. Near this cubic the projective discriminant is a unit times the critical value of the continued node. The singularity condition is exactly vanishing of that value by the implicit function theorem and compactness, with differential one under varying the constant term in the chart. The discriminant is reduced as in 10-wronskian.

Set \(y=s z,\ w=s^2 V\) in this chart. Dividing the actual cubic by \(s^3\) gives smooth limit
\[
                 (2z+\lambda+\xi^2)V+G_{yy}(1,z).
\]
Indeed the leading homogeneous pieces of \(A_s,B_s,C_s\) are respectively \(s^2G_{j,xx}(sx,y),sG_{j,xy}(sx,y),G_{j,yy}(sx,y)\), and the quadratic term in \(C_s\) includes \(s\lambda x^2\). The bounded translation of the center produces no additional term of the indicated order. The limiting critical point is nondegenerate with \(z=-(\lambda+\xi^2)/2\), so the discriminant divided by \(s^3\) tends, up to a nonzero constant factor, to \(G_{yy}(1,-(\lambda+\xi^2)/2)\). At \(t=0\) the limiting \(P,Q\) are nonzero. Taking the derivative of \((4P^3-Q^2)/P^3\) thus gives, after rescaling, a nonzero multiple of
\[
             \xi G_{yy}'(1,-(\lambda+\xi^2)/2),
\]
where the prime differentiates the second argument. This derivative is also \(-Q W/P^4\) in the chosen parameter. Therefore all roots of the displayed polynomial must be real by convergence, working near complex arguments as well. The critical abscissae of the cubic are \(\pm\sqrt{-\alpha}\), giving the first constraint.

## Reciprocal directions

Now use \(v=1/t\) and the pencil \(A_s+2vB_s+v^2 C_s\). Its Wronskian in this chart is \(-v^{18}W(1/v)\) for the corresponding finite-chart Wronskian. Put \(v=s z\) and substitute \(x=X/\sqrt s,\ y=Y/s\), multiplying the cubic by \(s\). Its limit is
\[
            X^2+uY+(\lambda+2z)Y^2+(\alpha+z^2)Y^3.
\]
By the weights of the ternary invariants the scaled invariants are the old ones divided respectively by \(s^2,s^3\). Writing \(L=\lambda+2z,\ H=\alpha+z^2\), their limits are
\[
          L^2-3uH,\qquad 2L^3-9uLH .
\]
The first has quadratic discriminant \(12u(\lambda^2+(4-3u)\alpha)\), strictly negative under the additional hypotheses used for the two-minima test.

The Wronskian \(W_s^{\rm rec}(s z)/s^4\) consequently tends to
\[
                     -54u^2(\alpha+z^2)(\lambda z-2\alpha).
\]
For \(u\lambda\ne0\) this is nonzero, proving \(\alpha<0\) by real-rootedness. To locate the remaining two roots take \(v=\sqrt s\,z\). Then
\[
 \frac{W_s^{\rm rec}(\sqrt s\,z)}{54s^{5/2}}
        \longrightarrow
               ((4-3u)a+fu^2)z^5-u^2\lambda z^3 .
\]
Indeed coefficients of powers zero through three follow from the preceding limit. The fourth coefficient is \(O(s)\): in fixed coordinates the scaled entries differ by \(O(s)\) from the central model with its *current* six bounded parameters, whose reciprocal Wronskian has no terms below degree five. The fifth coefficient follows from the fixed-direction expansion and higher terms disappear. If the fifth coefficient survives, real-rootedness requires its sign to agree with \(\lambda\). This proves the claimed weak bound, including the case when the coefficient vanishes.

## Independent quadratic parameters and a ray obstruction

Reviewer 08 observed that for a **regular** center it is legitimate to use general symmetric cubic matrices for the gluing test, since the projective Wronskian theorem applies to these as well. In the gluing construction of [08-center](08-center.md) replace \(\lambda\) in the first entry by \(\lambda_A\), independently of \(\lambda_C\) in the last entry. The mixed term can retain its original coefficient. The comparisons at the two ends above hold with \(\lambda_C\) in the node calculation and \(\lambda_A\) in the reciprocal calculation. Assume \(uk\ne0,\ u<1,\ f<0\). Choose \(\alpha<0\), with \(G_{yy}(1,z)\) having three simple real roots and \(-\lambda_C/2\) strictly larger than all three. Take \(\lambda_A<0\) with
\[
   \lambda_A^2>-4\alpha(1-u),\qquad
   u\big(\lambda_A^2+(4-3u)\alpha\big)<0 .
\]
For \(u<0\) the second inequality follows from the first, and for \(0<u<1\) the open interval of choices for the square has length \(-u\alpha>0\).

The following three properties hold even after sufficiently small generic perturbations taken last at each scale.

1. There are disjoint fixed neighborhoods of the directions \(t=0,\infty\) free of real \(c_4\) zeros. Indeed \(P(0)=1\), and near infinity the two zeros of the binary octic converging there are captured by the reciprocal quadratic \(L^2-3uH\) with strictly negative discriminant. Its leading coefficient \(4-3u\ne0\) accounts for both. On either remaining compact ray segment at most two real zeros occur by the minimum computation, including multiplicity at the limit.
2. In the neighborhood of zero there is a real saddle direction. In fact the six roots in \(\xi\) of \(G_{yy}(1,-(\lambda_C+\xi^2)/2)\) are simple and real. Each continues to a nodal direction because the critical value crosses transversely at that scale, and the indefinite quadratic term at the node persists.
3. In the infinity neighborhood there is also a real saddle direction. Use \(z=-\sqrt{-\alpha}\) in the reciprocal model, giving \(H=0,\ L<0\). The homogenized cubic is
\[
             w(X^2+uYw+LY^2).
\]
At either real crossing in the chart \(Y=1,\ w=0,\ X=\pm\sqrt{-L}\) its Hessian determinant in \(X,w\) is \(-4X^2<0\). The derivative in the direction parameter of the cubic at this point equals \(H'(z)=2z\ne0\). Thus the equations for the singular fiber have invertible derivative, and this saddle persists. Coincident limiting directions at different points cause no difficulty since generic final perturbations separate them.

Consequently no such sequence can have eleven projective ovals. To see this, take generic final matrices with simple directional discriminant and no common zeros, as in [10-fibration](10-fibration.md). By [10-c4](10-c4.md), for eleven ovals \(c_4\) has at least \(4+2e\) real zeros with \(e\) the number of exterior extrema. Thus \(e=0\). There is a definite singular direction, since the Wronskian count in [10-wronskian](10-wronskian.md) forces both labels. All definite directions occur in pairs bounding a positive-discriminant interval on a sphere. No positive-discriminant interval has different endpoint types. Each adjacent change of type is therefore across a negative-discriminant gap and costs two real zeros of \(c_4\).

Choose one saddle direction from each of the two neighborhoods above. The two arcs between them each contain at most two real zeros of \(c_4\) since each uses only one remaining ray segment. The arc containing a definite direction requires at least two changes between successive singular directions, hence at least four real zeros of \(c_4\), a contradiction. This is 08's ray argument. Its use for a regular five-oval center depends on the gluing criterion, including persistence under the independent quadratic choices. It does not by itself handle a singular central limit.

## Direct singular-limit test when \(u\ne0\)

Consider the actual sequence with eleven components and bounded central scaling above, without changing quadratic coefficients. Suppose
\[
 f\le0,\quad u<1,\quad u\ne0,\quad
 \alpha<0,\quad \lambda<0,\quad \lambda^2\ge-4\alpha(1-u).
\]
Suppose \(G_{yy}(1,z)\) has a simple real zero smaller than \(-\lambda/2\). At equality in the last inequality assume also that the solitary point of the strip described below opens into a real oval. There is no condition on \(k\). Then this sequence is impossible.

The minimum counts on the finite rays remain valid for \(f=0\). The saddle near \(t=0\) persists for \(k=0\) as well. The scaled critical equations and scaled value equation have nonsingular derivative in \(z,V,\xi\) at a solution with \(-(\lambda+\xi^2)/2\) the specified simple root. The Jacobian is block triangular with the Hessian and the derivative of the critical value along \(\xi\) on the diagonal. This avoids the discriminant unit if another node occurs. The reciprocal saddle at \(z=-\sqrt{-\alpha}\) persists as before.

If \(u<0\), the reciprocal quadratic has negative discriminant even at equality since \(\lambda^2+(4-3u)\alpha\ge u\alpha>0\). The two-arc test applies. For \(0<u<1\) put
\[
         r=\sqrt{-\alpha},\quad L=\lambda+2z,\quad H=z^2-r^2,\qquad
         R_j=L^2-juH\quad (j=3,4).
\]
Let \(z_4\) be the larger root of \(R_4\), or its double root. It is at least the vertex \(-\lambda/(2(1-u))>r\), and \(L(z_4)>0\). Both roots of \(R_3\) are positive and below \(z_4\). Indeed \(R_3(z_4)=uH(z_4)>0\), its vertex is smaller and its discriminant is positive.

There is a saddle direction near \(z_4\). In the reciprocal limiting cubic \(X^2+Y(HY^2+LY+u)\), take \(X=0,\ Y=-L/(2H)<0\) at \(z_4\). The spatial quadratic term is indefinite. For a simple root the critical value crosses transversely since \(u-L^2/(4H)=-R_4/(4H)\) has a simple zero. This gives the asserted saddle by persistence.

At a double root the critical value instead has a nondegenerate minimum zero as a function of \(z\). Indeed put \(Y_*(z)=-L/(2H)\). The value at \(X=0,Y=Y_*(z)\) is \(-Y_*(z)R_4/(4H)\), with gradient of order \(O(R_4)\), so eliminating \(X,Y\) gives only a fourth-order correction. Moreover the same point satisfies \(Y_*(z_4)=-1/z_4\), and is the strip's solitary point. To see this, complete the square in \(z\), writing the reciprocal cubic as
\[
 X^2+Y((\alpha Y^2+\lambda Y+u)-1)+Y^3(z+1/Y)^2 .
\]
The eliminated function \(X^2-S(Y)\) has a positive definite minimum zero at the negative double root \(Y_*(z_4)\) of \(S\).

All eliminations persist smoothly. For the actual matrices the coefficient of \(z^2\) stays strictly negative near this point. Eliminating \(z\) gives determinant divided by this coefficient. Its local minimum therefore becomes strictly negative by the oval assumption. At its critical point the continued function of all three variables is stationary, so this same negative value occurs on the spatial saddle branch parameterized by \(z\). The latter has positive values at both fixed nearby cuts. This proves persistence of saddle directions in the double case as well.

Finally choose these three saddle directions near \(t=0,\ z=-r,\ z=z_4\). They divide the direction circle into three arcs with at most two \(c_4\) zeros each. Indeed the two roots converging to reciprocal infinity are strictly between the latter two saddles by the \(R_3\) calculation, and each remaining ray has at most two by the minimum test. Hence \(e\le1\) by [10-c4](10-c4.md). The total number of label changes is at least \(2+2e\), and at most \(e\) involve a positive-discriminant gap. Each other change costs two \(c_4\) zeros. An arc containing any change must have at least two changes since its endpoints are saddles. Therefore each such arc uses a positive-discriminant change, and if \(e=1\) only one arc could contribute, with at most two changes. This contradicts the lower bound for either \(e=0\) or \(1\).

## The exceptional value \(u=0\)

Use the full singular transfer of [08-center](08-center.md), with the notation there. Assume \(u=0\). I claim \(a=b=0\) is necessary.

First \(z_0=-\lambda/2>\sqrt{-\alpha}=r\). Otherwise equality holds by the strip bound. Then \(z_2<z_0<z_3\) for the three roots of \(G_{yy}(1,z)\). This is impossible by the same attaching argument. Indeed the complement of the center must have three whole circles besides its three marked arcs. It has genus three after capping and is maximal with the three marks on one circle. One is the small oval in the strip at its negative double root. The only additional unmarked circles can come from alternating \(O,R\) arcs joining two finite slope marks. On \(O\) they are the intervals \((z_1,z_2),(z_2,z_3)\), but on \(R\) only \((z_1,z_2)\) remains intact since \(z_0\) cuts the second. Only one such circle is possible. The complement consists of \(O,R,K\) with genera \(0,0,1\) and four connecting seams. Its capped genus is \(1+4-3+1=3\). Hence **three** whole circles are needed, contradicting the missing interval.

Cut the direction circle at the saddle near \(t=0\) and the reciprocal saddle near \(z=-r\). Their labels in the convention above are both \(Q<0\), by the limiting values. The octic has at most two real roots on each finite ray away from these neighborhoods, and just two further possible roots converging to \(z=z_0\) in the reciprocal scaling. Along the arc starting near \(-r\) and increasing through \(z_0\) towards the positive finite ray we meet those two possible roots first. Thus this arc has capacity for two negative-gap switches, and the other arc at most one.

Again \(e\le1\). If \(e=0\), only the first arc can have changes since each arc needs an even number. It must use both pairs of roots. If \(e=1\), the four required changes use both arcs, with the only mixed interval necessarily on the second. Thus in either case the first arc has exactly two negative-gap changes and no positive-gap change. Its first change consumes both near-\(z_0\) roots of the octic. Hence these are distinct real roots and **\(Q\) is negative at the first and positive at the second**. Indeed the whole switch gap has negative discriminant, so the label can change only between the two octic zeros where \(P<0\).

To analyze this switch keep the current bounded coefficients, with subscript \(s\), after translation by \(Y_{\rm old}=s(y-h_s)\) in the first scaled coordinates. The reciprocal cubic is obtained from \(s(A_s+2szB_s+s^2z^2C_s)\) by setting \(x=X/\sqrt s,\ y=Y/s\). The terms involving \(X\) are \(X^2\) plus terms \(O(s^{3/2})\) with \(X^2Y,X^2\) corrections \(O(s^3)\) and cubic \(X^3\) coefficient \(O(s^{9/2})\). Indeed its homogeneous cubic part is
\[
 (G_{j,xx}+2zG_{j,xy}+z^2G_{j,yy})(s^{3/2}X,Y).
\]
At \(X=Y=0\) the value is
\[
     s a_s+s^2(\lambda_s h_s^2+2zb_s)+O(s^3).
\]
Here \(a_s,b_s\) denote the current translated central parameters, excluding the displayed higher corrections. All estimates also hold with derivatives in \(z\) near \(z_0\).

In homogeneous coordinates shear \(w\) by a multiple of \(X\) of order \(s^{9/2}\) to kill the \(X^3\) term, by the implicit function theorem using the \(X^2w\) coefficient close to one. A second shear by a multiple of \(Y\) of order \(s^3\) kills \(X^2Y\). Project as above to form the binary quartic (one quarter of the quadratic discriminant in \(X\)) with descending coefficients \(A,B,C,D,E\), used only in this calculation. The shears have determinant one. Thus the invariants \(P,Q\) here coincide with the reciprocal scaled invariants. We have
\[
 A=O(s^3),\quad B\to-(\alpha+z^2),\quad C\to-(\lambda+2z),
 \quad D\to0,\quad E=-sa_s-s^2(\lambda_s h_s^2+2zb_s)+O(s^3).
\]
The leading quartic coefficient is a square of order \(O(s^3)\) since the coefficient of \(X^2Y\) vanishes. The limiting \(B\) is nonzero at \(z_0\) by strict separation above.

At the two zeros of \(P=C^2-3BD+12AE\) use
\[
            Q/(27B^2)=C^3/(27B^2)-E+4ACE/B^2-AD^2/B^2.
\]
The last two terms are \(O(s^3)\) with derivatives uniformly between these zeros. The divided difference of the first term is bounded above by a negative constant times \(C_1^2+C_2^2\), where the subscripts denote the endpoint values. Indeed \(C'\to-2\), the cross term in the difference of cubes costs at most half the sum of squares, and varying \(1/B^2\) costs only \(O(\max |C_i|^3)\).

The asserted upward switch forces \(C_1,C_2=O(s)\) and \(b\ge0\) by taking the divided difference, since \(-E'=2s^2 b_s+O(s^3)\). Substitution at the endpoints then gives \(a=0\) by the opposite signs.

If \(b>0\), the central curve with \(u=a=0\) has conjugate singularities at \(x=0,\ y=\pm i\sqrt b\). To check connectivity away from these two points put \(q=(y^2+b)/x\). Over the function field of \(y\) the equation becomes
\[
                    q^3-(y^3+fy^2+gy+k)q-2y(y^2+b)=0 .
\]
The original polynomial has no vertical line, since its cubic coefficient in \(x\) vanishes only at zero, where its constant term is nonzero. Reducibility would give a polynomial root of the monic cubic. It must be constant by comparing degrees, and then \(-2\), forcing \(y^3+fy^2+gy+k=y^3+by+4\). The other factor is \(q^2-2q-y(y^2+b)\), irreducible by its odd-degree discriminant. The two components intersect at a real point away from the conjugate singularities since \(y(y^2+b)=8\) has a real root, with \(q=-2\).

Thus the transferred normalization with all other finite contacts smoothed is connected. Each conjugate singularity has leading quadratic term \(-4b(y-y_*)^2-P_0(y_*)x^2\) with \(P_0=y^3+fy^2+gy+k\). For \(P_0(y_*)\ne0\) this is a node. Otherwise completing the square in \(y-y_*\) leaves cubic term \(-2y_*x^3\) and gives a cusp. Either the second attachment of a node or the local genus of a cusp costs one genus without real points, contradicting maximality of the capped central piece. This proves the claim.

## The boundary value \(u=1\)

Use the hypotheses and notation of [08-limit](08-limit.md) and suppose the central scales are bounded. In particular \(\lambda<-2r\) by that note, where \(r=\sqrt{-\alpha}\). Then eleven is impossible whenever \(f\le0\), without further conditions on \(a,b,g,k\).

Indeed the saddle near \(t=0\) and the reciprocal saddle near \(z=-r\) persist as in the direct singular-limit test. Each finite ray contains at most two limiting octic zeros counted with multiplicity, including for \(u=1\). The two reciprocal octic roots are accounted for by
\[
 R_3=4(z-z_0)^2-3(z^2-r^2),\qquad z_0=-\lambda/2>r .
\]
There is an extremum near
\[
 z_4=(z_0^2+r^2)/(2z_0)\in(r,z_0).
\]
Indeed \(R_4=4(r^2+z_0^2-2zz_0)\) vanishes simply there. The reciprocal limiting spatial cubic has a double root at \(X=0, Y=-(\lambda+2z_4)/(2H)>0\), with \(H=z_4^2-r^2>0\). Its spatial quadratic form is positive definite and the direction derivative is nonzero by the simple root calculation above. On \([-r,z_4]\), \(R_3\) stays strictly positive, since on \([r,z_4]\) it is \(R_4+H\) and on the rest this is clear from its formula. Thus at least one positive-discriminant gap has opposite labels between the two stated reciprocal directions.

Cut the direction circle at the two saddles. The arc through \(z_4\) has at most four octic zeros, the other at most two. Hence \(e\le1\), so there is exactly one positive-discriminant switch, on the first arc. This arc can support at most three switches including the negative-discriminant ones, the other at most one. Each must have even count, giving at most two altogether, contrary to \(2+2e=4\).

### The double pole when \(a+f=0\)

Assume still bounded central scaling and eleven components. Here we prove \(f\le0\) when
\[
                    a+f=0,\qquad h=f^2-g+2b\ne0 .
\]
Write \(T\) for the limiting trigonal curve of 08-limit in these coordinates. Over \(x=0\) the pole at \(z=1/y=0\) is smooth with \(z=x^2/h+O(x^3)\). There is no vertical line, since the coefficient of \(y^2\) at zero is \(h\ne0\). As in 08-limit the three sheets at large \(x\) are distinct. The transferred normalization with the finite contacts smoothed is connected. In any putative partition the product of differences across groups grows at infinity and can only have a pole or a finite limit at zero. It must vanish somewhere, forcing a finite contact between groups, including when a collision of bounded sheets at zero cancels a pole. Thus the finite intersection graph is connected and each local smoothing connects its branches.

We check the transition to \(K\) without a restriction on the relative rates. Put \(U=xz, D=-\lambda\) and consider the negative determinant \(F_s\) in translated central coordinates. Use
\[
       \Phi_s(U,z)=z^5 F_s(U/z,1/z),\qquad M s\le |z|\le\delta ,
\]
with \(M\) large and \(\delta\) small fixed. For bounded \(U\) the degree-six term is \(O(s^2/|z|)\), since the cubic parts in the three entries contain factors \(s^2,s,1\). All lower homogeneous terms in \(F_s\) converge coefficientwise. At the outer boundary the limit near \(U=0\) is
\[
 -U^2+z(-fU^2-2U^3)+z^2 O(U^2)+z^3(h+2fU+(1-k)U^2)+O(z^4).
\]
This follows from the displayed cubic of 08-limit. Consequently on the annulus there are exactly two small roots counted with multiplicity, by comparison on a fixed small \(U\)-circle. The squared difference is holomorphic there and has winding three on the outer circle. These sheets give the one cycle at the pole of \(T\).

At the inner boundary \(z=s\zeta, |\zeta|=M\), set \(U=\sqrt s\,V\). Then
\[
                 \Phi_s/s\longrightarrow -V^2+D-\alpha/\zeta .
\]
Indeed the first scaled coordinates are \(X=s^{3/2}V/\zeta, Y=1/\zeta+O(s)\), where the strip comparison gives the formula directly. The difference squared has winding zero there, with two cycles matching the zero ends of \(K\). The intervening double cover therefore has three branch orders and is connected. Choose generic final perturbations to make the branching simple. Its Euler characteristic is \(-3\), with three boundaries, giving genus one on capping. Over the inner circle use two unbranched caps and over the outer circle one simply branched cap. They may be attached as coverings equivariantly since the boundary loops are invariant and have respectively degree one and two. The latter cap has one real branch point. Only the real fiber counts and the cyclic order on the two real base arcs are needed.

The three pieces are now \(T\), this transition, and the exterior \(O,R,K\) of 08-limit. The first attaches to the last at its two large-\(x\) cycles exactly as there. The leading estimates for the two square-root sheets and the small sheet are unchanged. The transition attaches to \(T\) once and the exterior twice as just proved. Each piece has connected complement. Hence all three are maximal after capping, with the marks of each on one circle. The genus of \(T\) after capping is \(10-2-1-(5-3+1)=4\). In particular there are four complete circles on \(T\), and the remaining arcs in each piece pair exactly as in its complement. For the latter assertion, with \(j\) seams between two connected pieces, the marked circles must yield \(j\) circles on gluing. This requires each internal arc of one to close with just one arc of the other.

All four branch points of the capped transition cover are real by maximality of this double cover of genus one. The two inner marks over zero share a circle with the outer ramification mark at infinity. Near the outer cut the real branches occur on the side of sign \(h\) by the expansion there. On this side there is no intervening branch point on the way to zero. Otherwise the real circle through infinity projects to the arc ending at that first branch point, missing zero. In the exterior the negative-\(Y\) ends of \(K\) join each other, so their two transition ends must also join each other. These are the negative-\(z\) ends at the inner cut. Thus \(h>0\). In the complement of \(T\) the negative square-root and small left ends join by 08-limit. The positive square-root left end and the small right end run to the two pole ends. Consequently in the real trigonal diagram the left pair of lower roots join each other, and the upper left root and right root are on the strand through the pole. The left arm reaches the pole from \(x<0\), the right arm from \(x>0\). Indeed cut at large positive \(y\) and large \(|x|\), choosing the height above all other sheets over this \(x\)-interval. The two arms cannot cross, fixing their order on the upper edge.

To apply the smooth quartic argument of 08-limit, retain the transferred three sheets in \(\mathbb{RP}^1_y\) on each fixed real \(x\)-interval. Away from a small neighborhood of \(x=0\) these are the three bounded sheets taken by contour integration. Near zero take just the two bounded sheets, leaving out the pole. Attach the model pole graph on this neighborhood and interpolate with its continued root by a smooth cutoff in the overlaps, where the continued root is simple, large and separated. Normalize the factor on the two bounded sheets to be monic. Multiply by a smooth unit so the resulting homogeneous cubic \(T_s\) tends to the coefficients of \(T\) with derivatives. This is possible since on this neighborhood \(T\) is exactly its bounded monic factor times a linear factor \(d(x)(1-z_{\rm pole}(x)y)\) with \(d(0)=h>0\), and away from it the monic three-sheet polynomial can be multiplied by \(-x^2\). Interpolate the units on overlaps. The modification preserves the four circles and the indicated arms by separation and convergence. One may use an exhaustion by successively larger fixed intervals as in 08-limit.

Now use the quartic
\[
                   (1-\eta y)T_s+\epsilon y^4
\]
with \(\eta>0\) sufficiently small tending to zero and then \(\epsilon>0\) arbitrarily small. Its leading coefficient is strictly positive since the cubic leading coefficient is nonpositive and vanishes only at zero. The new large positive sheet intersects just the pole strand twice, at the two simple solutions \(z_{\rm pole}(x)=\eta\). Near the crossings the equation in \(z\) is a positive unit times \((z-\eta)(z-z_{\rm pole}(x))\) plus \(\epsilon\). Thus it joins the two left arms together and the two right arms together at each crossing, creating a fifth complete circle between them. For each fixed compact construction choose \(\epsilon\) small enough that all other regular arcs persist. The two lower left roots remain paired, the upper left pair now join, and the two right roots join. The limiting coefficients are still those of \(T\). This is precisely the five-circle quartic configuration excluded for \(f>0\) in 08-limit by the smooth Rolle argument. This proves the claim.

## Wider scaling at \(u=1\)

Continue under the outer simplicity hypotheses and normalization of [08-limit](08-limit.md), with \(\mu=1\) exactly at the first scale. Assume eleven components. Then the five central parameters must be bounded after the prescribed division by powers of \(s\). We use the local cuts and first-scale vanishings of [08-pure](08-pure.md) and “Wider scales when the mixed quadratic is present” of [08-center](08-center.md). The new difficulty is cancellation at strip infinity.

Suppose to the contrary that
\[
 d=\max(|a|,\sqrt{|b|},|v|,\sqrt{|w|},|c|^{1/3})\gg s=t^{1/3}
\]
with ratio tending to infinity, these coefficients being in first-scale variables. Then \(d\to0\). Use exactly the scaling, renaming and entry estimates of that section of 08-center with \(d\) in place of \(\rho\). Thus \(X=d^2 x,\ Y=d y,\ \epsilon=t/d^3\), and the entries are
\[
 x^2+\epsilon A_*,\quad \sqrt\epsilon\, B_*,\quad C_* .
\]
Write \(P=y^3+w y+c,\ Q=y^2+v y+b,\ L=y+a\) at the new limit. The residual curve \(P+(2y+v)x=0\) is reduced, a graph and possibly a line. All components join the exterior at large \(x\) as in 08-center. The three sheets there are the two square-root sheets and one finite sheet, allowing the line in place of the latter. The \(X\)-collar uses \(|X|\ge N d^2\), with the terms involving \(t\) costing \(O(t/|X|^{3/2})\). Neither the formula nor separation uses \(u\ne1\). In the strip \(x=\sqrt\epsilon\,Z\) the limit equation is
\[
           P(Z^2+L)-Q^2=0,\qquad S=Q^2/P-L .
\]

### The case \(S=0\) identically

Translate \(y\) to make \(Q=y^2+b'\), and write \(L=y+a'\). Since \(LP=Q^2\), \(b'=-(a')^2\) and \(P=(y-a')^2(y+a')\). If \(a'=0\), the initial depressed cubic \(P\) forces the translation to be zero, contradicting the maximum one. Thus in \(P=y^3+fy^2+gy+k\) we have \(g=-(a')^2<0\).

For direction \((\tau,1)\) in the displayed scaled matrix the limiting cubic after translation is
\[
              \tau^2 x^2+2xy+P(y).
\]
Its invariant \(c_4/16=(1-f\tau^2)^2-3g\tau^4\) follows by projecting from \(x=\infty\) as in the fixed direction calculation. It has four finite nonreal zeros counted with multiplicity. Thus \(e=0\) by the octic test. Yet the reciprocal saddle near \(-r\) and extremum near \(z_4\) from the boundary-value argument above persist, with no octic zero between. Indeed return to the first scaled coordinates of 08-pure and use the original directional cubic for \((1,z)\), divided by \(t^3\) at \(X=\sqrt t\,\xi\). Its limit is
\[
                 \xi^2+Y+(\lambda+2z)Y^2+(\alpha+z^2)Y^3.
\]
This computation only needs the first-scale vanishings. Both direction charts differ from the actual pencil by invertible real changes for each sequence member. The forced positive-discriminant switch contradicts \(e=0\).

### The replacement for the exterior strip mark

Assume \(S\ne0\). The rational function \(S\) is bounded at infinity. Put \(j=\operatorname{ord}_{z=0} S(1/z)\ge0\). As in the double-pole argument, set
\[
 z=1/y,\qquad U=Zz,\qquad
 \Phi=z^5\left(B_*^2-(Z^2+A_*)C_*\right),
 \qquad x=\sqrt\epsilon\,U/z.
\]
On \(M d\le |z|\le\delta\) take the two roots near \(U=0\). Indeed the degree-six contribution on bounded \(U\)-sets is \(O(d^2/|z|)\) by the cubic terms of the entries, while all terms of degree at most five give ordinary polynomials in \(U,z\) converging to
\[
             z^3 P(1/z)\left(-U^2+z^2 S(1/z)\right).
\]
Comparison on a fixed small \(U\)-circle gives exactly two sheets. At the outer cut their squared difference winds \(2+j\) times. At the inner cut \(z=d\zeta,\ |\zeta|=M,\ U=\sqrt d\,V\), the first scaled coordinates are \(X=\sqrt t\,V/\zeta,\ Y=1/\zeta\). Hence \(\Phi/d\to -V^2-\lambda-\alpha/\zeta\), giving winding zero there. The intervening piece is connected by positive branching, after taking generic final smoothings. It attaches by two real seams to \(K\) in 08-limit and by one or two seams to the primitive strip normalization over infinity. These cuts miss the residual sheets, since on this annulus \(x/y^2=\sqrt\epsilon\,Uz\) is small and the residual square-root sheets require \(x/y^2\) bounded away from zero. All comparisons survive smoothings negligible in every power of \(t\).

Thus the transition connects all ends over infinity to the exterior. For two primitive ends, the transition plays the role of \(K_0\) in “Wider scales with \(e=0\)” of 08-pure, now with two real outer attachments instead of one. Either one can serve as the distinguished outer mark.

### Distinct roots of \(P\)

Suppose \(P\) has at least two distinct roots. At each root the group joining the primitive strip preimages to the residual curve is connected. For a simple root use the simple sheet including the vertical line with its contact smoothings if \(Q\) vanishes there. For a double root use “One double root” of 08-pure with parameter \(\epsilon\), as in 08-center. The outer discriminant winding is positive by reducedness of the residual graph and possible line. If \(Q\) vanishes there the transverse projection shear on the annulus is of order \(\sqrt\epsilon\), and the negative-winding contradiction for the difference of two otherwise separated graphs applies unchanged. All these groups reach the same connected exterior via the residual components, even for a conjugate pair of roots.

Each primitive component meets every root group and the transition. Consequently the complement of the transition is connected through the root groups and exterior, so its seams are all real. Join the primitive normalized components to the transition and fill their finite contacts away from the root groups. The remaining complement is connected through the exterior. Hence all root attachments are real too, and all these marks and the distinguished outer mark are on one circle. In particular all roots of \(P\) are real. These claims only need maximality of partial capped pieces. The union of the exterior, transition, primitive parts, root groups, other contact smoothings and their connecting collars is itself an invariant connected subsurface to which the maximality argument applies.

If there is just one point over infinity, this is a real branch of the primitive cover. Its circle is a doubled interval from infinity to one other branch point. All root preimages must lie on it, since later fillings of other finite singularities cannot merge old circles. If there are two points over infinity on an irreducible cover, attaching the transition must merge and then split. Thus the points are on one circle, and all the root preimages lie on just one of the two arcs between them. An unbranched circle covering the base twice would have one preimage on each arc, impossible. On a doubled interval, the selected arc runs from infinity to one branch endpoint and back. In either case the nearest root to infinity on the selected side is interior, with two preimages. Attaching its connected group first splits the circle at those preimages and separates the farther root marks from the outer attachment. Filling other finite contacts cannot reverse the separation, whereas the remaining exterior connects them, impossible.

If the primitive cover is two graphs, both are real by the infinity seams. Attach them to the transition first. Starting from the distinguished outer mark on the resulting circle, consider the first encountered mark among the two pairs associated to any two different roots. Attaching this root group splits at its pair of marks and separates at least one of the other pair from the distinguished mark. Indeed each of the two graph arcs contains one mark of each pair, and the distinguished mark lies outside those arcs. Again the remaining exterior requires both marks on the same circle as the distinguished one. This excludes the split case also.

### Triple root of \(P\)

Now \(P=y^3\). The last three deductions of “Wider scales when the mixed quadratic is present” in 08-center apply with the following changes to their exterior arguments.

* For \(v\ne0\) use the rescaling and fold count of “The unrestricted linear term” of 08-pure. The primitive strip is connected by its pole of odd order one or three at **zero**, according as \(b=0\) or not. It reaches the exterior via the transition just proved. This replaces the odd pole at infinity needed for the final finer strip. The estimates in deduction 2 of 08-center use only bounded \(u\), the stated coefficient bounds and regularity of the residual graph at zero. They give the same contradiction.
* For \(v=0,\ b\ne0\) the primitive strip has a pole of order three at zero, with a single mark there toward the residual curve as in deduction 3. Its function is \(S=-a+2b/y+b^2/y^3\). If \(a=0\), there is one branch mark over infinity. Otherwise the two marks over infinity must be real and on the same circle as the mark over zero by connectedness of the transition and exterior. Thus in all cases the circle from zero toward infinity covers the entire positive ray, since near zero only that side is real. No positive odd-order zero is possible, and a positive even-order zero separates the zero mark from the infinity marks on maximal smoothing, just as in “The constant mixed entry” of 08-pure. Nonreal zeros are excluded by nonreal branching or a nonreal two-branch attachment as there. The numerator \(-a y^3+2b y^2+b^2\) would have all roots strictly negative despite its missing linear coefficient, impossible.
* It remains that \(v=b=0,\ a\ne0\). The primitive strip is two constant graphs \(Z^2=-a\) instead of the connected parabola in deduction 4. Take both truncated graphs and the transition as a single connected exterior piece. Its two marks toward zero replace the two preimages on the parabola, and its outer attachments reach the common exterior. This is all the exterior information used for the four-mark and equal-mean arguments, the cubic envelope and the final flex. In the intermediate mark-separation step of 08-pure the piece can again replace \(K_0\), with either of its outer attachments distinguished. In particular conjugate marks at zero are still impossible there because the remaining outer and root-group attachments are connected. All local comparisons in deduction 4 are unchanged, using \(\mu=1\), bounded \(u\), \(A_*=a+O(|y|+|x|^3)\) with the current \(a\), and the other two expansions of 08-center. Thus that deduction excludes this case.

This contradicts the defining maximum and completes the reduction to bounded central scaling.

## A second exclusion at \(u=0\) without reciprocal separation

This replaces the reciprocal upward-switch test in the bounded \(u=0\) case. It needs only the central topology and analytic transfer in [08-center](08-center.md), including five circles in the fixed box and the stated three end pairings. In particular it does **not** require strict separation of \(z_0\) from \(r\).

Write \(F=B^2-AC\), and use the actual smooth central matrices converging on every fixed compact set to
\[
 A=x^2+a,\qquad B=y^2+b,\qquad C=2xy+y^3+fy^2+gy+k .
\]
If \(a=b=0\), the analytic sign bound \(f\le0\) and final exceptional-curve argument of 08-center already apply. Assume otherwise. Take the quartic comparison in \(y\) of 08-center. Its limiting horizontal Wronskian is nonzero even when \(f=0\). Indeed \(I\) has degree five and \(J\ne0\) would require \(J^2/I^3\) constant if the Wronskian vanished, impossible by parity. If \(J=0\) identically, the depressed cubic invariant equation at \(x^2+a=0\) forces \(b=0\), since the quartic there is \((y^2+b)^2\) with \(J=128 b^3\) up to sign. When \(b=f=0\) the formula is \(J=27(x^2+a)^2[k(x^2+a)-(g+2x)^2]\), which cannot vanish identically unless \(a=0\). For \(f\ne0\) the degree is seven.

By compact analytic convergence all real roots used in the bounded comparison count against the limiting degree. Take a fixed large cut including the roots of \(I,\Delta,W\) in modulus, increasing it as needed. The fold count in 08-center gives \(e=0,\ l\le1\). Its compact cubic interpolation excludes two changes among the retained labels regardless of \(f\), since it uses only the degrees of \(I,J\), the growth at the left and the cap pairing. Reinserting the mixed interval then gives \(r\le1+l\) (here \(r\) counts horizontal switches). Thus \(11\ge12+l-r\ge11\), forcing all eleven real Wronskian zeros in the limit, with multiplicity, and \(f<0\) by the leading term and extreme signs. In particular \(a\le0\). Otherwise both nonreal zeros of \(A\) give quartics with two double roots or a quadruple root. There \(W\) vanishes by differentiating the discriminant, whose derivative is zero at either multiple-root pattern, or directly by \(I=J=0\) in the quadruple case.

The last bounded positive-discriminant interval has both labels positive. Indeed the retained signs run from negative to positive with a single change, and a mixed interval cannot come last since reinsertion must add two changes. The two middle roots are born and die, bounding a disk \(N\) with \(F>0\). Its exterior collar with \(F<0\) is connected to the negative sector \(U\) between the two right ends. This follows directly by following the two other roots to the right cut, with no intervening fold. The disk and paths here are for the actual sequence, taking generic symmetric cubic perturbations negligible on all scales. Simplicity and separation of finite projection events follow from genericity, or the same labeled region persists on undoing an arbitrarily small generic perturbation of the smooth compact diagram. All the disks stay within a fixed compact box since no additional real folds are present on enlarging the cut by any fixed amount. On the boundary the matrix is positive semidefinite, by positive definiteness at the right cut and continuity in \(U\).

Suppose \(a=0,\ b\ne0\). I claim the closed disks stay uniformly away from \(x=0\). Otherwise take a convergent sequence of points, approaching \((0,y_*)\). If \(y_*^2+b\ne0\), the interval on the limiting line \(x=0\) between successive zeros of \(y^2+b\) through this point has strictly positive \(F\). Every fixed compact subinterval containing the point is eventually inside the disk by compact convergence and a small connecting ball. An unbounded interval contradicts confinement. A bounded one contains a fixed negative \(y_0\), which is also impossible. Indeed at this height and a sufficiently large fixed horizontal cut the left end lies in the negative sector between the first two left arms, while the right end is positive. The left sector is disjoint from \(U\) by separation in the cut rectangle with the three prescribed pairings. From the left end to the disk one must leave that sector, enter \(U\), then enter the disk. To its right one must leave the disk into \(U\) and leave \(U\) again. Choose the height generically in a small fixed negative interval to make crossings transverse. These five required zeros contradict convergence to a cubic in \(x\) with nonzero leading coefficient (or apply Rolle three times). If \(y_*^2+b=0\), then \(F_{yy}(0,y_*)=8y_*^2>0\). From nearby interior points one can follow the vertical segment in the direction of nonnegative initial derivative to a fixed short distance while staying strictly positive. This reduces to the previous case.

For \(a<0\), \(A\) for the actual sequence is strictly positive on the closed disk. Any interior negative value would require a nonpositive minimum, which by the boundary sign and \(A_x\to2x\) must occur near zero. But a point on the boundary with that same abscissa would then have negative \(A\) too. Interior zeros as minima are excluded similarly. A boundary zero forces \(B=0,\ C>0,\ \nabla F=-C\nabla A\ne0\) and hence negative \(A\) just inside. For \(a=0,\ b\ne0\) strict positivity follows already from uniform separation.

Minimize \(T^2 A+2TB+C\) over the closed disk and real \(T\). The minimum is negative and attained inside. At this point the Hessian in \((x,y,T)\) is positive semidefinite. For a bounded subsequence of optimizers its limiting \(x,T\) minor gives \(T^2(a-3x^2)\ge0\). This forces \(T=0\), impossible since the \(x,x\) entry is then zero and the \(x,y\) entry is 2. For \(|T|\to\infty\), the equation \(TA+B=0\) gives \(A\to0\), so \(a<0\) and \(x\to\pm\sqrt{-a}\) after extraction. But dividing the \(x\) equation by \(T^2\) gives \(2x\to0\). Thus \(a=b=0\). The final exceptional-curve argument of 08-center applies.
