# [2001-1](../../../catalog/2001/2001-1.json) · Two pure powers in the leading quintic

Continue the candidate exclusions near \(x^4/12+G\) from [08-flat](08-flat.md) in its notation. Assume limiting \(\alpha=\beta=d=0\). It suffices to study this degeneration with \(e\ne0\) along with the nonzero \(\alpha,\beta,d\) cases. Indeed if all four limits vanish, rescale \(x=\rho^5 X,y=\rho^4 Y\), dividing by \(\rho^{20}\), and let \(\rho\to\infty\) until one of \(\alpha_j\rho^2,\beta_j\rho^3,d_j\rho^4,e_j\rho^5\) has absolute value one. Every surviving lower perturbation decays. If all four coefficients were identically zero the projective Hessian at \([1:0:0]\) would have multiplicity at least two with quadratic part a multiple of the squared homogenizing variable, impossible by [06-singular](06-singular.md).

Put
\[
 s=\max\{|\alpha_j|^{1/2},|\beta_j|^{1/3},|d_j|^{2/3},
 |\lambda_j|^{1/3},|\mu_j|^{1/2},|u_j|^{2/3},|v_j|^{1/3},
 |w_j|^{1/2},|b_j|^{2/3},|c_j|^{1/3}\}.
\]
It is positive by irreducibility. The first diagonal constant \(a_j=o(1)\) is unrestricted. Write \(h\) for the homogenizing coordinate. Put \(y=sY\), dividing the mixed and final entries by \(s^{3/2}\) and \(s^3\) respectively. Use unsubscripted letters below for the scaled limits (including \(\alpha,\beta,d\)). Then the limiting determinant is
\[
 x^2(h+ex)(Y^3+pY+q)-R^2,\quad
 p=3\alpha x^2+2\mu xh+wh^2,\quad
 q=\beta x^3+\lambda x^2 h+v xh^2+c h^3,\quad
 R=d x^3+u x h^2+b h^3 .
\]
As always perturb the actual matrices negligibly at all required scales, preserving eleven circles. I claim **\(b=0\)**.

## Pole geometry if \(b\ne0\)

Write \(U=h+ex\), and project to \([x:h]\). On deleting vertical lines the primitive equation is \(Y^3+pY+q-R^2/(x^2 U)=0\), with \(Y\) a coordinate in the line bundle of degree one. There is a pole of order two in the last coefficient at \(x=0\). Its single branch has local degree three, by cube-root asymptotics. Hence the equation is irreducible. There is either another pole of order one at \(U=0\), or a simple vertical line there and the primitive cubic has regular coefficients at that value. Call the respective total pole orders \(n=3,2\), the number of poles \(k=n-1\). Away from poles the discriminant after clearing denominators has degree \(2m,\ m=n+3\), nonzero at the poles.

The pole marks, together with every preimage of \(U=0\) when it is regular, lie on one real circle already on the normalization. Here are the exterior connections. The original limiting determinant is \(x^2 U y^3\). In the original affine chart \(h=1\) on \(Ms\le|y|\le\delta\) divide by \(y^3\), which gives a uniformly small perturbation of \(x^2 U\) for bounded \(x\) by taking \(M\) large, then \(\delta\) small and advancing the sequence. In particular \(p_j=O(s^2), q_j=O(s^3)\) before rescaling and the mixed entry is \(O(s^{3/2}+s |y|^2)\) there. Thus we have two sheets near zero, the third near \(-1/e\), matching the large-\(Y\) ends. At the doubled line the inner two sheets exchange by \(x^2\sim b^2/Y^3\). Outside this annulus continue the two-sheet tube around the rest of the doubled projective line and a single sheet near \(U=0\). Include the crossing \([0:1:0]\) by a generic transverse projection as in 08-flat. Every local group there meets the doubled sheets by positive cross winding. Every component of the two-sheet tube reaches its inner end by finiteness, and those sheets are connected by the exchange. This gives one exterior, including the vertical line and its contact smoothings at the regular value when present. The latter are connected by the local winding criterion since the limiting equation is reduced. The attachment rule of 08-pure proves the assertion on marks.

Retain the three analytic sheets over the base away from small fixed disks at \(x=0,U=0\), attaching finite contact smoothings there and capping the omitted fibers by their normalized models, with their maps. This is a degree-three map from a connected surface by monodromy about zero. The cap identifications follow by continuation of simple roots on fixed collars. Work generically so all actual projection branch values outside the caps are simple and distinct (the ordinary jet count in 08-flat). The analytic coefficients of the monic cubic on compact subdomains converge with derivatives by contour integration. The capped surface is maximal and its marks still lie on one circle by the same exterior.

Let \(\ell\) be the discriminant order at the possible regular marked fiber, zero if absent. There are \(2m-\ell\) simple branch values outside the caps. All are real. Indeed on a genus \(g\) capped surface each of \(g\) unmarked circles requires two ramification units by avoiding a full fiber. The poles require two apiece. A regular marked fiber with \(j\) distinct preimages requires \(3-j\) units there and \(j-1\) more by Rolle between them on the marked circle cut at its pole. Thus all \(2g+4\) units are assigned. Each unmarked circle therefore projects onto a complete three-real-root interval with matching labels at its endpoints. It covers its interval twice and coexists with a real point of the marked circle, which maps onto the base by its unique preimage at a pole with odd index. If a regular marked fiber is present the remaining \(j-1\) folds on the marked circle come between successive points of that fiber. For \(j=3\) they are on opposite sides in the affine base cut at the pole, since the middle preimage is simple. Hence any complete three-real-root interval away from the cuts is used by an unmarked circle. Indeed any remaining pair of folds on the same cut-free segment must include one already used. All these statements hold with cuts sufficiently small and the sequence sufficiently advanced, since the other folds lie at fixed positive distance from the exceptional values.

## Suppression along the double line

I claim \(N_j=\max(|a_j|,|u_j-\mu_j^2|,|\alpha_j|,|\mu_j b_j|,s^3)=O(s^3)\).
On the previous annulus set \(D_j=1+3d_j y\) and \(F_j(y)=y^3 D_j^2\) times one quarter of the squared difference of the two \(x\)-roots. Put \(M_j=N_j+\mu_j^2\). On a fixed sufficiently small circle
\[
 F_j(y)=D_j\big((\mu_j y^2+b_j)^2
             -y^3(\alpha_j y^3+\lambda_j y^2+u_j y+a_j)\big)+o(N_j).
\]
Indeed set \(x=\sqrt{M_j}\,\xi\) and divide the determinant by \(M_j\). Discarded terms in the rescaled first diagonal are \(O(\sqrt{M_j}+s^3/\sqrt{M_j})\), in the mixed entry divided by \(\sqrt{M_j}\) they are \(O(s^{3/2}+s^3/\sqrt{M_j})\), and in the last diagonal they are \(O(s^2)\). Since \(N_j\ge s^3,\ N_j\gtrsim |\mu_j|s^{3/2}\) and \(|\mu_j|\le s\), these costs times \(M_j\) are \(o(N_j)\), including \(M_j^{3/2}\). Root power sums on a fixed sufficiently large \(\xi\)-circle preserve the estimates by contour integration.

If \(N_j/s^3\to\infty\), then \(F_j/N_j\) tends on that circle after extraction to a nonzero polynomial with only powers 2 through 6, by the displayed coefficients. On the inner cut the limit of \(F_j(sY)/s^3\) is regular at infinity with value \(b^2\) by the pole expansion. Its Laurent coefficient of \(Y\) is \(O(s)\) before passage to the limit. Indeed in the scaled determinant retain \(x^2(1+e_j x)+a_j\) in the first diagonal and the displayed limiting entries with the **current scaled coefficients** in the other two places. The error on any fixed large \(Y\)-circle for bounded \(x\) is \(O(s)\), as is the error in the root power sums by contour integration about zero. For these approximate entries on dividing by the last diagonal the equation is \(x^2(1+e_jx)+a_j+O(Y^{-3})\) on a fixed small \(x\)-circle enclosing the two roots, uniformly toward infinity. The resulting squared difference multiplied by \(Y^3\) has zero linear Laurent coefficient. Also \(D_j(sY)=1+O(s)\), proving the assertion.

Write \(f_i\) for the Laurent coefficients of \(F_j\). At scale
\[
 r_j=\min_{1\le i\le6,\ f_i\ne0}(s^3/|f_i|)^{1/i}
\]
one has \(r_j\to0,\ s/r_j\to0\) by the outer and inner limits respectively. As in 08-flat, \(F_j(r_j z)/s^3\) tends on compact annuli to a nonconstant polynomial \(H\) of degree at most six with \(H(0)=b^2,\ H'(0)=0\), using \(f_1=O(s^3)\). Negative powers vanish in the limit by the inner contour bound and higher positive powers by \(N_j r_j^6=O(s^3)\).

Take a fixed annulus in \(z\) containing all zeros of \(H\) well between its cuts. The double cover is connected by the odd inner winding \(-3\) of the squared difference. On the outer side the line tube up to the single-line contact is also connected after including the contact. Otherwise the graph difference winds \((\deg H-3)/2\le3/2\) at the annular cut, necessarily integral. At the contact the difference winds \(-1\) by cross winding as in 08-flat. Their sum must be one by the normal bundle of the projective line: in the coordinate at infinity divide the difference by the projected base coordinate. The transverse projection changes on overlapping fixed collars preserve winding in the split case since the two roots remain in disjoint groups. Thus separation would require winding two at the annular cut. The exterior connects back to the inner cut through the single line and the primitive piece. Cap the annular projection as a double cover. Its marks are on one circle with a branch at zero and real sheets on the positive side. All branch points are real by maximality, and none can lie between zero and infinity on the positive side since the circle through zero must reach infinity. Hence all zeros of \(H\) are negative by convergence with multiplicity, contrary to \(H'(0)=0\).

Consequently \(N_j=O(s^3)\), giving \(\mu_j=O(s^{3/2}),\ u_j=O(s^3),\ \alpha_j=O(s^3)\). In scaled limiting notation \(u=\alpha=0\).

## Counting the remaining folds

In the chart \(x=1,\ z=h/x\), the depressed cubic has
\[
 p=w z^2+2\mu z,\qquad Q=\beta+\lambda z+v z^2+c z^3-(d+b z^3)^2/(z+e).
\]
The two marked values are \(\infty,-e\). If \(Q\) has no pole at \(-e\), it is a polynomial with highest terms \(-b^2 z^5+b^2 e z^4\).

If \(p\equiv0\), every zero of \(Q\) away from the marks is real by the reality of the transferred folds. At a zero of order \(i\) the adjacent fixed cuts have one real sheet and \(2i\) folds occur between them. Thus \(i\) whole oval circles occur there by the preceding matching result. But the local degree-three covering is connected by positive cross winding at the triple root, with Euler characteristic \(3-2i\), hence capped genus at most \(i-1\). Its through arc requires one further circle, impossible. The only possible alternative is that \(Q\) is a polynomial proportional to \((z+e)^5\), incompatible with its two highest terms.

Take \(p\not\equiv0\). Then \(W=2pQ'-3p'Q\) is nonzero by growth at infinity, of degree at most six for polynomial \(Q\), at most eight after clearing the squared denominator otherwise. For the transferred depressed coefficients off the cuts the same expression \(W_j\) has opposite signs at consecutive simple folds with the same label, by differentiating the discriminant. Thus each such gap uses a zero counted against the limiting degree by convergence with derivatives. On three-real-root intervals the endpoint labels agree as proved above. A change across a one-real-root interval requires \(p_j>0\) at a zero of \(Q_j\), hence consumes two zeros of \(p\) in the limit. Thus there is at most one such change. If \(Q\) has a pole at \(-e\), twelve folds in two segments give at least nine Wronskian zeros, impossible.

Now \(Q\) is polynomial. If \(\ell=0\), ten folds give at least seven Wronskian zeros, again impossible. If \(\ell>0\), \(W\) has order at least \(\ell-1\) at the regular marked value. Indeed if \(p(-e)\ne0\) differentiate the discriminant divided by \(p^3\). Otherwise \(p\) has a simple zero there since \(e\ne0\). At a simple zero of \(p\) and simultaneous zero of \(Q\) of order \(i\), the discriminant order is \(\min(3,2i)\), and \(W\) has order \(i\). In particular \(\ell\le7\). The \(10-\ell\) remaining folds in two segments would require another \(8-\ell\) zeros without a change. Equality therefore requires one change, folds on both sides of the mark, and no further Wronskian zeros. This forces \(p(-e)<0\), since both zeros of \(p\) are used off the cuts. On **each** side the nearest fold must have label opposite to \(Q(-e)\), since otherwise a further Wronskian zero occurs between that fold and the fixed cut. At a sufficiently small cut the derivative of the normalized discriminant points away from zero in absolute value in the outgoing direction, with \(Q\) of the marked sign. The same signs persist on transfer, giving this test against the nearest simple fold. Both further gaps must be three-real-root intervals since the sole possible one-real-root change is already used. Therefore \(\ell\) is even, \(\ell\ge2\).

In particular \(w<0\) and, reflecting the first coordinate to take \(e>0\), both roots of \(p\) lie to the right of \(-e\), since one is zero. They cannot coincide. Otherwise \(p=w z^2\), and the required change forces \(Q(0)=0\). For order one or two the local contradiction for \(p\equiv0\) applies verbatim at zero since the discriminant order is still twice the order and the adjacent cuts have only one real sheet. Order at least three gives Wronskian order at least five there by cancellation, so \(\ell=2\). Write \(Q=z^3 Q_2(z)\). Then \(W=2w z^5 Q_2'(z)\), contradicting the required zero at \(-e\) since \(Q_2'(-e)=3b^2 e\ne0\).

At either simple zero of \(p\) the value of \(Q\) is nonzero as well. Otherwise the singular fiber has three equal roots. For \(Q\) of order one we have two folds and the same local genus contradiction. At higher order the point is an ordinary node with two real tangents by the nonzero mixed term in the depressed cubic. Its three nearby folds include a complete three-root interval with matching labels, producing a compact oval inside the node box. But a smoothing of a real transverse crossing has only the two through arcs there by real Morse coordinates.

### The two simple roots of the quadratic

Write \(t=z+e\), and denote the two roots of \(p\) by \(0<r<s_0\) in this coordinate. One is \(e\). Put
\[
 A(t)=2(-p/3)^{3/2}=K((1-mt)^2-h^2t^2)^{3/2},\qquad
 m=(1/r+1/s_0)/2,\quad h=(1/r-1/s_0)/2,\quad K>0
\]
on the two real rays. The quintic \(Q\) now starts with \(b^2(6e t^4-t^5)\) in descending degrees. The labels on the left ray are positive except at the mark \(t=0\), which has negative label. The right-ray labels are all negative. Indeed the two extreme signs are determined by \(Q\) at the tails because the only possible change over a one-real interval uses both quadratic zeros in an internal gap. The two mark comparisons change signs twice. Thus there are even numbers \(L,R\ge2\) of folds on the left and right, away from the mark, giving \(L\) roots of \(Q-A\) and \(R\) roots of \(Q+A\) respectively with multiplicities by compact convergence. Their sum is \(10-\ell\).

If \(\ell=2\) there are three unmarked circles, all with the same label. Indeed interpolate a quadratic in \(Y\) as a function of \(z\) through one point in each disk between the corresponding adjacent sheets. The evaluated cubic has opposite signs at points of opposite labels. Each disk requires entry and exit, so any intervening change forces seven zeros by parity. This exceeds degree six. To justify passage to the limit, extract bounded converging section coefficients or divide by their diverging norm. The evaluations converge on compact segments off the mark to a nonzero polynomial of degree at most six, by the leading quintic of \(Q\) for a limiting section of degree at most one, by the sixth-degree term for a quadratic, or after division by the cube of the norm. Choose small fixed cuts about the mark after taking this limit, avoiding limiting roots at the ends. A sign jump over the deleted segment costs at least one limiting root inside. The remaining roots cost their multiplicity by holomorphic convergence. All three unmarked disks stay away from this cut since their intervals have folds on the same side and cannot touch the marked fiber.

At least one unmarked circle lies to the right since the switch is internal and the right ray has no mark. Hence \(R=6\), impossible because \(Q+A\) has strictly negative fifth derivative there. Indeed the fourth derivative of \(A\) is a positive constant times \(((t-r)(t-s_0))^{-5/2}\), decreasing on the right.

For \(\ell\ge4\), \(Q+A\) vanishes through order three at \(t=0\), so
\[
 Q=b^2t^4(6e-t)-P,\qquad
 P=K\big((1-mt)^3-\tfrac32 h^2t^2(1-mt)\big)
\]
by the Taylor expansion of \(A\). The positive fourth derivative gives \(\ell=4\). On \(0<t<r\) the function \(Q-A\) increases strictly, since \(P'<A'<0\) by Taylor's theorem and \(r\le e\). On \(t=-u<0\) write
\[
 (Q-A)/u^3=b^2 u(6e+u)-Kh^3 J((m+1/u)/h),\qquad
 J(z)=z^3-3z/2+(z^2-1)^{3/2}.
\]
Since \(J'=\tfrac32(z+\sqrt{z^2-1})^2>0\) on \(z>1\), this has positive derivative in \(u\). Thus \(L=2\), requiring \(R=4\).

For \(t>s_0\), instead
\[
 (Q+A)/t^3=b^2t(6e-t)+Kh^3 J((m-1/t)/h).
\]
Its derivative is \(b^2(6e-2t)+Kh^2 B(t)\), where \(B=J'((m-1/t)/h)/t^2>0\). With \(D=(1-mt)^2-h^2t^2,\ x=\sqrt D\) one has \(tB'/B=2(1/x-1)\). Thus \(B\) increases up to \(t=r+s_0\) and then decreases. If \(r+s_0\le3e\), the derivative has at most one zero. Otherwise \(r=e,\ s_0>2e\), and on the increasing segment
\[
 t^2 x^3 B''/B=4x-12x^2+6x^3-2(mt-1)<0.
\]
Indeed \(0<x<1,\ 2(mt-1)\ge 2h s_0>1,\ 4x-6x^2\le2/3\). Thus the derivative is strictly concave until \(r+s_0\) and strictly decreasing thereafter. It has at most two zeros with multiplicities. Four right roots are impossible by Rolle. This proves the proposed \(b=0\) exclusion.

## A surviving pole at the simple line

Now \(b=0\). First consider \(R(1,-e)=d+u e^2\ne0\). Use \(U=1,\ x=X,\ h=1-eX\) as affine chart in the scaled coordinates. The limiting determinant is \(X^2\) times the irreducible primitive quartic
\[
 Y^3+pY+Q,\quad p=3\alpha X^2+2\mu Xh+wh^2,\quad
 Q=\beta X^3+\lambda X^2h+vXh^2+c h^3-(dX^2+u h^2)^2 .
\]
It has one totally ramified pole at infinity. The contact polynomial is \(T=Y^3+wY+c-u^2\).

The surviving primitive quartic argument of 08-flat applies with the simple line in place of the outer quartic. In original coordinates the two-sheet tube near \(x=0\) meets the simple line transversely at \([0:1:0]\), and on the \(Ms\) cut the one simple sheet near \(-1/e\) joins the pole as before. In the scaled box include every local contact of the double line \(X=0\) with the primitive quartic, projecting transversely there. Disconnection of this complement would force separated graphs with negative difference winding on every contact circle by the cross-product argument, and winding minus one at the outer transverse contact, contradicting total one. For clarity the finite transverse changes including \(X=x/(1+ex)\), \(Y=y/(s(1+ex))\) preserve the line coordinate at \(x=0\) up to constant scaling and are harmless on overlaps: the two roots remain in separate groups over each transverse disk throughout interpolation, using uniform convergence on thin fixed tubes about the punctured line. This applies to every use below.

Thus all marks over zero and infinity are real on one normalization circle. Retain the cubic transfer on the punctured base with the caps over those two values as above. The pole and full fiber at zero spend all ramification besides the two folds per unmarked circle. In particular the degree-eight discriminant has only real roots. For a simple fold over zero one may include the cap fold itself with the same sign tests, since all three roots are finite there and the limiting Wronskian is nonzero nearby. If the fiber at zero has a simple fold and a single point, the other fold on the marked circle and this fold delimit a mixed three-root interval containing no unmarked circle. Indeed the marked circle has three preimages on this interval, passing from one single strand to the other, so the adjacent pairs differ. Off this interval every complete three-root interval is matched.

### Removing \(u\)

Take the small strip in the original chart \(h=1\) with \(x=lZ\) and \(y=sY\),
\[
 l=\max(s^{5/4},\sqrt{|a_j|},|b_j|/s^{3/2}).
\]
For \(u\ne0\), divide the scaled first and mixed entries by \(l^2,l\). The limit is exactly the model in “The mixed linear coefficient” of 08-flat,
\[
 (Z^2+A+u\tau Y)(Y^3+wY+c)-(uZ+B)^2,\quad
 (A,B,\tau)=\lim(a_j/l^2,b_j/(s^{3/2}l),s^{5/2}/l^2).
\]
For example the extra \(e_j x^3/l^2\) is \(O(l)\), the mixed \(d_j x^3/(s^{3/2}l)\) is \(O(l^2)\), and the normalized terms \(\mu_j y^2/(s^{3/2}l), v_j y/(s^{3/2}l)\) are \(O(s^{5/2}/l)\). On \(Ml\le|x|\le\delta\) the determinant divided by \(x^2\) is uniformly close to \(T\) for bounded \(Y\). The large-\(|Y|\) ends in \(Z\) reach the simple line by the same tube, with difference squared winding odd or zero as in 08-flat. Hence the marked double-cover and split-graph arguments there apply, yielding \(u=0\). Thus \(d\ne0\).

### More than one contact value

Suppose \(T\) has two or more distinct roots, hence \(w<0\). Use
\[
 l=\max(s^{5/2},\sqrt{|a_j|},|b_j|/s^{3/2},\sqrt{s|u_j|}).
\]
In the same coordinates the limiting equation is
\[
 (Z^2+L)T-D^2,\qquad
 L=A+JY+\rho^2(\lambda Y^2+\alpha Y^3),\quad
 D=B+\rho(vY+\mu Y^2),
\]
with \(A,B\) defined as before, \(J=\lim su_j/l^2,\ \rho=\lim s^{5/2}/l\). The term linear in \(x\) in the first diagonal is \(O(s^5)\) on bounded \(Y\), and the corresponding term after initial division in the mixed entry has coefficient tending to zero. Thus the same annular estimate holds and the positive contact winding of the quartic comes from irreducibility. If \(D^2-TL\ne0\) the grouped attachment argument of 08-flat applies verbatim. In particular the outer group has squared winding at most three and must be connected through the transverse contact. This leaves \(D^2=TL\), including the possibility \(D=L=0\).

### Cancellation with \(D=L=0\)

Then \(\alpha=\lambda=\mu=v=0\), and put \(h_*=2(-w/3)^{3/2}\). In \(z=h/x\) the discriminant zeros come from the two quartics
\[
 Z_C=Cz^3(z+e)+\beta(z+e)-d^2,\qquad C=c\pm h_* ,
\]
including the marked point at infinity when a coefficient vanishes. Reflect so \(e>0\). For nonzero \(C\) all four roots must be real. This requires \(C<0,\ \beta>0\). Indeed at every derivative root \(Z_C=-3Cz^2(z+e)^2-d^2\), negative for \(C>0\), impossible at the intermediate maximum (including equality cases). For \(C<0\) three real derivative roots require the sign stated by \(Z_C'=Cz^2(4z+3e)+\beta\), with \(\beta=0\) excluded by the multiple derivative root at zero where \(Z_C\ne0\).

Since \(T\) has three real roots counted with multiplicity, this leaves \(c=-h_*\) and \(C=-2h_*\). Write \(z_*=d^2/\beta-e\). At \(z=0\) a simultaneous zero \(z_*=0\) gives the local two-fold impossibility above (order one of the depressed constant). In particular \(z_* \ne 0\). The fold at \(z_*\) has negative label in \(U=1\) coordinates if \(z_*>0\), positive if \(z_*<0\). If \(z_*<0\), the adjacent three-real interval goes left from \(z_*\), since
\[
  0<(\beta-d^2/(z+e))/z^3<2h_*
\]
is the three-root condition. The other end lies between \(-e,z_*\) and has negative label, a contradiction. If \(z_*>0\) this interval goes right. At least one root of \(Z_C\) occurs to the right of \(z_*\): there are at most three negative roots by the derivative count on the negative axis, and no positive root up to \(z_*\). Its first such endpoint has positive label, again impossible. In both cases root multiplicities cause no difficulty because all limiting orders are realized as real folds and the first fold in the other cluster has the stated label. Thus we have contradicted the matching required away from the marks.

### Nontrivial cancellation

By \(D^2=TL\) necessarily \(T=(Y-r)^2(Y+2r)\), \(r\ne0,\ \alpha=\lambda=0,\ v=\mu r,\ \mu\ne0\). There is a simple fold over zero, since \(C_{*,X}\) on the double root equals \(3\mu r\) for \(C_*=Y^3+pY+Q\) in the \(U=1\) chart. Thus eight real folds occur including this mark, with precisely one mixed three-root interval involving it. The three unmarked circles have the same label by the quadratic interpolation argument above. Its proof applies unchanged because the leading term of \(Q\) is now quartic, still precluding an identically zero evaluation at a section of degree at most one.

As a polynomial of \(X\), \(2pQ'-3p'Q\) has degree at most five and is nonzero at the marked fold. Hence the seven finite gaps require a change in a one-real interval as well as the mixed interval. This consumes both roots of \(p=(1-eX)(2\mu X-3r^2(1-eX))\). Thus \(2\mu+3r^2 e>0\), both quadratic roots are positive and both extreme labels are negative by the leading quartic term. The two changes occur first on the mixed interval touching zero and then across the quadratic roots. Indeed the marked point cannot have a switch at a preceding one-real gap, and no complete matched interval can straddle zero. In particular the first quadratic zero has weakly positive \(Q\), by passage from the positive label to that zero inside a negative-discriminant gap, where \(Q\) cannot change sign before \(p\) becomes positive. In fact neither quadratic root can have zero \(Q\). At a simultaneous zero away from the mark the preceding local two-fold or three-fold argument applies since a matched interval lies inside that cluster. In particular \(Q(1/e)=\beta/e^3-d^2/e^4\ne0\).

First let \(\mu>0\). The second quadratic zero is \(1/e\), hence \(Q(1/e)<0\) by the analogous sign test. The mixed interval ends at zero since the discriminant derivative there equals \(-324\mu r^4\). Its right label is positive, giving \(r>0\).

Use the original chart \(h=1\), and set \(t=2\mu x/(3r^2)\). With \(E=3er^2/(2\mu)>0\) the normalized constant term is
\[
 Q/r^3=2+\tfrac32 t+B t^3-D t^4/(1+Et),\qquad D>0,
\]
and the thresholds are \(\pm2(1-t)^{3/2}\). The labels in this chart reverse relative to the previous chart on \(t<-1/E\) only.

If the three matched intervals all have positive label, their six endpoints are on \(0<t\le1\). For \(0<t<1\) they are zeros of
\[
 \frac{2+3t/2-2(1-t)^{3/2}}{t^3}+B-\frac{Dt}{1+Et}.
\]
Its third derivative is strictly negative. Indeed the expansion starts with \(9/(2t^2)-3/(4t)\) followed by a power series with negative coefficients, and the rational correction also has negative third derivative. Thus there are at most three zeros with multiplicities. If \(t=1\) is also a zero, continuity at that endpoint lowers the interior count to two by Rolle, while the discriminant order at one is at most three since the quadratic coefficient \(p\) vanishes simply. This is still insufficient.

If all matched intervals have negative label then the six endpoints and the left end of the mixed interval have negative label. On \(-1/E<t<0\) with \(u=-1/t>E\), the equation for such folds is
\[
 B=2u^3-\tfrac32u^2+2(u(u+1))^{3/2}-D/(u-E).
\]
The derivative is strictly positive since \(\sqrt{u(u+1)}>u\). This leaves six required on \(t<-1/E\) or \(t=+\infty\), the latter impossible by \(Q(1/e)<0\), and on the former the equation is
\[
 B=2u^3-\tfrac32u^2-2(u(u+1))^{3/2}+D/(E-u),\qquad 0<u<E.
\]
Its third derivative is strictly positive because the third derivative of \((u(u+1))^{3/2}\) increases to six, by the same fourth derivative identity used above. Hence at most three roots occur. Now suppose \(\mu<0\). The mixed interval begins at zero with negative label by the discriminant derivative, so \(r<0\). Use the reciprocal variable \(z=3r^2 h/(2\mu x)\), and \(k=-3er^2/(2\mu)>1\). Thus \(X=3r^2/(2\mu(z-k))\). Dividing the constant term by \((2\mu rX/(3r^2))^3\) gives
\[
 V(z)=2z^3+\tfrac32z^2+B+\frac{D_0}{z-k},\qquad D_0>0,
\]
with thresholds \(\pm2(z(z-1))^{3/2}\). Now \(1/e\) is the first quadratic zero, so \(V(0)>0\), giving \(B>D_0/k\).

If all matched labels are positive, six folds occur at \(z=-u<0\) with
\[
 B=2u^3-\tfrac32 u^2+2(u(u+1))^{3/2}+D_0/(u+k).
\]
The fourth derivative is strictly positive, impossible. If all are negative, the six folds are on \(z>1\). For \(z>k\) we have \(V(z)>2(z(z-1))^{3/2}\), so only \(1<z<k\) remains. Here the equation is
\[
 0=V(z)+2(z(z-1))^{3/2}.
\]
At zeros of its derivative,
\[
 D_0=(k-z)^2z^2\left[6+3/z+3(2-1/z)\sqrt{1-1/z}\right].
\]
The bracket is positive concave, as pointed out by 08. Indeed for \(b(t)=3-t+(1+t)\sqrt t\) on \(0<t<1\), \(b'\ge\sqrt3-1,\ b''=(3t-1)/(4t^{3/2})\le1/2\). With \(t=1-1/z\), the second derivative of \(b(t(z))\) is \((1-t)^3[(1-t)b''-2b']<0\). Thus the right side has strictly negative second logarithmic derivative, giving at most two derivative roots counted with multiplicities. This exhausts cancellation, proving \(T=Y^3\) when \(d+ue^2\ne0\).

## No surviving pole, reduced cubic

Now \(b=d+ue^2=0\). The limit after rescaling is
\[
 x^2 U C_*,\qquad C_*=Y^3+pY+q-u^2U(h-ex)^2 .
\]
Suppose first \(C_*\) is reduced. Put \(T=C_*|_{x=0,h=1}\), \(S=C_*|_{x=1,h=-e}\). Then \(u=d=0\) and **\(T=Y^3\)**.

To see this, take two pieces. The first comprises the doubled tube near \(x=0\), its finite contact disks and the transverse contact at \([0:1:0]\) in original coordinates. The second comprises the simple line near \(U=0\) and its finite contact disks. Both are connected, the first by the same negative winding argument as for the surviving quartic, the second by the ordinary local reduced winding criterion. Each has a single seam to the other through the simple line. The rest can be taken as the smoothing of the primitive cubic off these two fiber groups. Every normalized component of the cubic reaches both groups by monicity. In particular conjugate components are impossible by maximality: attaching both by at least two seams each to the connected exterior would add genus and no real points. The same argument rules out conjugate singular points away from the two groups. All marks toward the two groups are real and on one circle of each normalized component. For these attachment tests one may take all the normalized pieces with finite singular disks off the two groups omitted, and cap all unused seams.

The binary sextic discriminant of \(C_*\) has only real zeros. Indeed on each component of degree \(n\) and normalization genus \(g\), each of the \(g\) unmarked circles costs two ramification units by avoiding a complete fiber. The two marked fibers are in disjoint cyclic blocks on the marked circle. Attaching the first connected piece separates the intervals between its marks, and the other group has to stay on one resulting circle. Thus a fiber with \(j\) distinct preimages requires \(n-j\) units there and at least \(j-1\) between adjacent ones in its block by Rolle, using the other fiber as infinity. This exhausts \(2g+2n-2\) and proves the assertion including reducible cases.

In removing \(u\), the same strip and mixed linear proof as above apply. In place of the punctured quartic joined to the exterior through the pole, use all truncated cubic components joined to the simple line through the \(S\) contacts. In the annulus toward \(T\) every component reaches its outer end and hence one of these components. The same applies to the second strip when \(T\) has at least two distinct roots. The disjoint root groups there still have one common connected exterior after the infinity group is attached separately through its single seam to the simple line. At a double root the positive outer discriminant winding follows from reducedness. Therefore \(u=d=0\), and if \(T\) has at least two distinct roots we must have \(D^2=TL\).

In the nontrivial cancellation case take \(h=1,\ t=2\mu x/(3r^2)\) as before. The fold equations are
\[
 2+\tfrac32t+B t^3=\pm2(1-t)^{3/2}.
\]
The zero at zero is simple. For \(t<0\), put \(z=-1/t>0\). Then
\[
 B=2z^3-\tfrac32z^2\pm 2(z(z+1))^{3/2}.
\]
The plus expression strictly increases from zero and the minus one strictly decreases, by \(\sqrt{z(z+1)}>z\). Thus at most one negative root occurs. For \(0<t<1\) each sign gives a strictly increasing function of \(t\) for \(B\). Indeed for the plus sign its derivative times \(t^4\) is \(6+3t-3(2-t)\sqrt{1-t}>0\), and the minus sign is immediate. Each ends at \(-7/2\). At this terminal value there are no interior positive roots, and \(t=1\) gives discriminant order two since the constant has derivative \(-9\) there. For \(B\ne0\) this counts at most four real roots, a contradiction. For \(B=0\) only zero occurs at finite distance and the cubic discriminant polynomial gives order three at infinity, again insufficient.

In the remaining case \(D=L=0\) we have
\[
 C_*=Y^3+w h^2Y+c h^3+\beta x^3,\qquad w<0.
\]
If \(\beta\ne0\), one of \((c\pm2(-w/3)^{3/2})h^3+\beta x^3\) has nonreal roots. If \(\beta=0\), reducedness gives three distinct real lines through \([x:Y:h]=[1:0:0]\). Each joins both pieces above and the local smoothing of this ordinary triple crossing, which is connected by positive cross winding. This yields a \(K_{3,3}\) obstruction. Indeed the quotient by conjugation of the smooth eleven-circle surface is a sphere with eleven holes by Euler characteristic. The six connected invariant pieces, three truncated lines and the three contact groups, descend to disjoint connected regions joined by the nine real seams. Contracting a tree inside each region that connects its seam endpoints gives a planar drawing of \(K_{3,3}\), impossible. One may ignore the extra seam between the first two pieces. This proves the assertion.

## Removing the linear coefficient, both pole cases

Here I prove **\(v=0\)** when \(b=u=w=c=0\), assuming either a surviving pole or no pole with reduced \(C_*\). No sign or nonvanishing condition on the limiting \(\alpha,\mu,\lambda\) is needed. This argument uses discussions with 08 on the additional poles and cancellations. Suppose \(v\ne0\). Work in the original chart \(h=1\), writing
\[
 \sigma=s^{5/2},\quad \bar u=u_j/s^{3/2},\quad
 \bar b=b_j/s^{3/2},\quad \hat w=w_j/s^2,\quad \hat c=c_j/s^3 .
\]
Use hats likewise for the current coefficients in the scaling at the head of this note. Thus near \(x=Y=0\) the three entries in those scaled variables have expansions
\[
\begin{split}
 A&=x^2(1+O(x,\sigma Y))+a_j+\sigma\bar u Y
      +O(\sigma^2 Y^2(1+|x|+|Y|)),\\
 B&=\bar b+\bar u x+\sigma\hat vY+O(x^3,\sigma Y^2,\sigma xY),\\
 C&=Y^3+\hat w Y+\hat c+\hat v x+O(xY,x^2).
\end{split}
\]
All bounds apply on complex compact boxes. Put
\[
 r=\max\{\sqrt{|\hat w|},|\hat c|^{1/3},|a_j|^{1/6},
              |\bar b|^{2/9},|\bar u|^{2/3},\sigma^{2/7}\}.
\]
Use \(x=r^3 z,\ Y=r y\), dividing the entries by \(r^6,r^{9/2},r^3\). Write \(a,b_0,L,\rho\) for the limits of
\(a_j/r^6,\bar b/r^{9/2},\bar u/r^{3/2},\sigma/r^{7/2}\).
We get
\[
 F=(z^2+a+Jy)(p(y)+v z)-(Lz+q(y))^2,\quad
 J=\rho L,\quad q(y)=b_0+\rho v y,\quad
 p(y)=y^3+\lim(\hat w/r^2)y+\lim(\hat c/r^3).
\]
In particular the extra mixed linear term is retained even for very wide rates.

### The common exterior

Use the degree-three projection to \(y\) on a large fixed disk at this scale. The large end \(z\sim-y^3/v\) joins the simple branch of \(C_*\) over \(x=0\) (or the primitive quartic branch) and through it the simple line. Indeed for \(Mr\le|Y|\le\delta\) divide by \(Y^9\) after substituting \(x=Y^3 Z\). The limiting comparison polynomial \(Z^2(1+vZ)\) is uniformly close on bounded \(Z\) by the displayed bounds when \(M\) is large, \(\delta\) small and the sequence advanced. For example \(\sigma\bar u/Y^5=O(M^{-5})\), \(\bar u/Y^{3/2}=O(M^{-3/2})\), and \(\sigma Y/Y^{9/2}=O(M^{-7/2})\) in absolute value. Thus two other sheets continue as a group, on to the fixed \(Y\)-tube, disjoint from that branch. In the no-pole case the branch through zero reaches the simple line via an \(S\)-contact, since its component is finite of positive degree over the base. In the pole case use its pole collar.

The other two ends join that same exterior whenever their squared difference has winding \(k\le 3\) on the large \(y\)-circle. Indeed for odd winding they interchange. For even winding disconnectedness would give separated graphs in the tube. In the scaled homogeneous chart \(Y=1\) near \(x=h=0\), the limiting curve is \(x^2(h+ex)\) times a unit to leading order, with one simple sheet separated from the other two over a small fixed punctured circle for the projection to \(h\). Here \(e\ne0\). On the disk take the three local sheets by contours. The simple sheet cannot separate from both others by positive cross winding. If only one other sheet separates, the difference of the doubled pair has winding minus one on this circle, since its product with the difference against the simple sheet has winding zero. Transforming by \(h=1/Y,\ x_{\rm new}=x/Y\) forces winding two for the graph difference in the tube, or \(k=4\), impossible. The intermediate annular winding is preserved in the split case. This proves the claimed common attachment. The same test applies on a further scale if the small sheets remain grouped outside its large cut.

### The directional test when \(J\ne0\)

This step uses the compactly supported Euler calculation checked with 08. Here \(k=1\), since the two small ends have \(z^2\sim-Jy\). Use the degree-four projection to \(z\). At infinity one end has \(y\sim-z^2/J\), unramified, and the other \(y^3\sim-vz\), ramified of index three. Both comparisons follow by dividing out the leading powers and using the simple scaled roots, also showing that the two ends of the \(y\)-projection are precisely these. The collars between large cuts on the limiting normalization are compact regular annuli and persist. The discriminant has degree fourteen: the three differences against the large root have order two each, the other three have order \(1/3\) each. In particular \(F\) is reduced. The finite smoothing is connected. If the ends belonged to different algebraic components, the first would be a polynomial graph of degree two by monicity up to a constant and its single simple projection pole. Substitution into the monic remaining cubic has growth of degree six by the other three asymptotic roots, hence there is a finite contact. Local smoothings connect by cross winding.

Take the four sheets over a sufficiently large fixed disk by contours. By convergence the fourteen discriminant roots are retained counting multiplicity. The two cap disks add two ramification units, giving genus five. By the common exterior both marks are on one circle. Thus five circles are wholly interior. At the two real cuts there are two real roots each, and the parabolic end occupies the same extreme position on both cuts. Two through arcs connecting opposite cuts would preserve order by disjointness in the rectangle, and the natural caps would then place the marks on separate circles. Hence each side joins to itself. Between the two roots at either cut the determinant has sign \(-J\), by the leading coefficient in \(y\). On the graph end the trace is positive and on the parabolic end its sign is \(-J\), by the first and second diagonal respectively. Trace cannot vanish along a smooth determinant arc of a symmetric matrix, so \(J<0\).

For this real calculation use a symmetric matrix agreeing with the actual scaled sequence on a large fixed box and with the displayed polynomial model outside twice the box. A semialgebraic cutoff of class at least \(C^3\) suffices. Choose all fixed boxes first, then take the sequence sufficiently advanced. The four ends stay regular, with the same topology, by convergence on the fixed intervening region and the asymptotics beyond. We can take the box so large that all finite directional critical points of the model are well inside. Indeed for direction \([T:1]\), the directional equation is
\[
 G=T^2(z^2+a+Jy)+2T(Lz+q(y))+p(y)+v z=0.
\]
At zero and infinity the fibers are regular graphs. Otherwise eliminating \(z\) by stationarity gives the monic cubic
\[
 y^3+P y+Q,\qquad
 P=p_1+2\rho v T+JT^2,\qquad
 Q=p(0)+2b_0 T+aT^2-(2LT+v)^2/(4T^2)
\]
where \(p_1\) denotes the linear coefficient of \(p\). Its discriminant multiplied by \(T^4\) has degree ten and nonzero constant term. Thus there are only finitely many finite critical points, even over the complex numbers. On the fixed transition region the compact real direction circle and absence of stationary zeros give uniform persistence of that absence.

Use a generic smooth perturbation before the cutoff, so that all stationary zeros are Morse in the spatial variables and at distinct angles. For instance at a fixed real direction and finite point the jets through order two of the directional cubic are free. At two distinct points its first jets are independently free by cubic interpolation. This gives the usual incidence codimension counts. Write \(e_1,s_1\) for the numbers with definite and indefinite spatial Hessian, respectively. All actual ones are on two fixed compact rays \(\delta\le |T|\le M\) by compactness within the box and the unchanged exterior. They are counted by simple real zeros of the discriminant of a perturbed depressed cubic with coefficients \(P_j,Q_j\) converging holomorphically to \(P,Q\) there. Indeed take a fixed large complex \(y\)-disk containing all roots over these rays, solve for the stationary \(z\) by the implicit function theorem near \(-(2LT+v)/(2T^2)\), and take the three zeros in \(y\) of the resulting analytic value by contours, depressing the monic cubic afterwards. This uses the analytic pre-cutoff matrix on arbitrarily large fixed compact sets. The real boxes may be enlarged for these calculations after taking rays enclosing all model discriminant roots on the real axis away from their boundaries. No actual stationary zeros can escape the original small box into these added fixed regions. The analytic unit multiplying the prepared cubic is positive on the relevant real set by convergence to one. At a double root the Hessian in \(z\) is positive, so the definite events have positive \(Q_j\) (double root positive), and the saddles negative \(Q_j\). Simplicity follows from Morse nondegeneracy and smoothness of the incidence surface, which follows in turn from regularity of the determinant. In particular \(s_1+e_1\le10\).

Let \(N\) of the five interior ovals bound regions immediately negative inside. The Euler characteristic with compact supports of the open negative set equals
\(1+N-(5-N)\). Indeed the two proper arcs cut off positive sides, leaving one strip before inserting the ovals. Each insertion changes this Euler characteristic by one with the indicated sign. The incidence surface of null directions has two points over every negative point, one over the determinant locus, and none elsewhere. The latter locus has compactly supported Euler characteristic \(-2\) from the two proper arcs. Hence the surface has characteristic \(4N-10\).

Projecting the incidence surface instead to the direction circle gives
\[
                   e_1-s_1=4N-10 .
\]
Indeed at every angle the unchanged polynomial ends have two real exits in total. For finite nonzero \(T\) this follows by completing the square in \(z\) and using the cubic in \(y\), and at zero and infinity by the graphs. Thus the regular fiber has compactly supported characteristic \(-1\), including zero and infinity. A solitary critical point adds one, a transverse node subtracts one by counting valence. Semialgebraic Euler integration over a circle gives zero contribution from the constant baseline.

Each of the \(N\) bounded negative regions gives a compact connected incidence component by doubling with identification along its boundary. It misses \(T=0\), whose fiber has no compact component since on the fixed box its derivative in \(z\) stays nonzero. Thus each supplies two definite endpoint events, giving \(e_1\ge2N\). Consequently all ten events are used and \(e_1=2N\). In particular each definite pair delimits an entire positive-discriminant interval on its ray. To justify this last assertion, the component misses infinity too by the nonzero \(y\)-derivative there. At regular interior angles it supplies a compact oval. Its minimum and maximum in \(y\) give two distinct real stationary-\(z\) values of \(y\) on \(G=0\), so the prepared cubic has three distinct real roots. No other discriminant zero can intervene since all ten available zeros are simple and real. The compact components stay in the initial real box, which is included in the contour calculation above.

There are thus no label changes across positive-discriminant intervals between events. A change across a negative-discriminant gap needs two zeros of \(P_j\), since \(P_j\) is negative at the endpoints and positive where \(Q_j=0\) inside. There is at most one such change across both rays by convergence to a quadratic. At least seven of the at least eight intervening gaps on the two rays therefore have like endpoint labels. Each requires a zero of \(2P_j Q_j'-3P_j' Q_j\) by differentiating the discriminant at the endpoints. But \(T^3(2P Q'-3P' Q)\) is a nonzero polynomial of degree at most six, nonzero by the second-order pole of \(Q\) at zero. Convergence on fixed complex collars of the rays contradicts this count. This excludes \(J\ne0\).

### Constant first diagonal correction

Let \(J=0\). If \(L=0,\ q\ne0,\ a=0\), use the depressed flex obstruction under “The unrestricted linear term” in [08-pure](08-pure.md), which allows any affine nonzero \(q\) and needs no exterior hypothesis. If \(L=0,\ a\ne0\), apply the proof there under “Wider scales” with nonzero graph coefficient \(v\). Indeed the large end and both small ends over \(z^2=-a\) attach together by the preceding exterior test with \(k=0\). For \(q=0\) this is precisely the two line contacts with equal-mean triples, and otherwise the stationary threshold proof there applies.

If \(L\ne0\), then \(\rho=0,\ q=b_0\). First suppose \(a\ne0\). The same three ends attach through that exterior, so \(a<0\). On deleting possible vertical lines the equation becomes
\[
 p(y)+v z-(Lz+b_0)^2/(z^2+a)=0 .
\]
Its constant term has simple poles at infinity and each uncanceled root of \(z^2+a\), so it is irreducible by the rational-root test. Each such pole provides a mark of index three for projection to \(z\). A canceled root still provides an entire marked fiber via the vertical line and its finite contacts. All these marks on the normalization attach to a connected exterior. If none is canceled, the three poles spend six units of ramification, contradicting the four available on the marked circle. Indeed every unmarked normalization circle still avoids a full fiber, requiring two units each. If one is canceled, its \(j\) distinct preimages use \(3-j\) at that fiber and \(j-1\) by Rolle between them using infinity as a pole, again impossible.

Suppose \(L\ne0,\ a=0,\ b_0\ne0\). The two small ends have squared-difference winding \(-3\) since \(z^2\sim b_0^2/y^3\). Projection to \(z\) gives the irreducible primitive cubic with constant term
\[
 Q=p(0)+v z-(L+b_0/z)^2 .
\]
The two poles have index three and are marked on one circle. As for the surviving quartic, retain the degree-three cover away from their cap disks with all finite smoothings. All six remaining folds are real in matched pairs by ramification and maximality. If \(p_1>0\), there are no folds. If \(p_1=0\), a zero of \(Q\) gives the local pure-cube contradiction used above. For \(p_1<0\), use the half-line with \(v z>0\). Its two extremes have opposite signs of \(Q\), so the end cuts have opposite labels. The transferred linear coefficient remains negative on this whole compact segment. Thus a label change inside a three-root interval is required, contradicting matching.

### Final narrow strip

The only remaining possibility is \(a=q=0\), hence \(\rho=0\), and the equation at this scale is \(z^2(p(y)-L^2+vz)=0\). Write \(a',b',L',\rho'\) for the prelimit values defining \(a,b_0,L,\rho\). Set
\[
 \ell=\max\{\sqrt{|a'|},|b'|,\sqrt{|L'\rho'|},\rho'\},\quad z=\ell Z.
\]
Divide the first two entries by \(\ell^2,\ell\). The resulting limit is
\[
 (Z^2+A+Jy)p(y)-(LZ+B+D y)^2,
 \quad (A,J,B,D)=\lim(a'/\ell^2,L'\rho'/\ell^2,b'/\ell,v\rho'/\ell).
\]
Here \(J\) is new. At least one entry of this tuple is nonzero. Indeed the error of the first diagonal from \(\sigma^2 Y^2/r^6\) is \(O((\rho')^2r^3)\) even before the new division. In the mixed entry the terms from \(x^3\) and \(\sigma Y^2\) cost \(O(r^{9/2}\ell^3+\rho' r)\) before the new division. All estimates are uniform on fixed boxes.

If \(L\ne0\), then \(D=0\). This is precisely the mixed linear case of 08-flat, with \(T=p-L^2\). To check its attachments, on \(M\ell\le|z|\le\delta\) division by \(z^2\) leaves a uniformly small perturbation of \(T+vz\) on bounded \(y\), by the same estimates. Thus all ends over \(T=0\) attach to the residual graph and through its large end to the stated exterior. In particular the roots of \(T\) are real by the marked-pole or vertical-line criterion there, even if initially unknown. In the square case the graph with poles sees all these roots and reaches infinity, hence its pole marks are real as well. Over the large \(y\)-cut the other two ends have squared-difference winding \(\le1\) by the mixed linear equation. They continue in a group out to the preceding annulus, since the graph at the \(r\)-scale is separated there. More explicitly, choose a large fixed \(y\)-circle on which the graph is separated from zero. Both small sheets there are those selected at the narrow scale, by their count and convergence. Apply the common exterior test. Thus the whole mixed linear exclusion applies, including a putative triple root of \(T\), which already makes \(p\) have nonreal roots.

If \(L=0\), then \(p\ne y^3\) by selection of \(r\). The numerator \((B+Dy)^2-p(A+Jy)\) is nonzero by degrees. Use the grouped attachment obstruction for a nonvanishing numerator in 08-flat. The squared-difference winding at the large cut is at most one. The same contact annuli as just described now have residual graph \(p+vz=0\). At any double root of \(p\) the outer discriminant winding is one by \(v\ne0\). Thus the connectivity argument there applies, including vertical components and their contacts. For clarity, nonreal simple roots of \(p\) would already give nonreal seams to the connected exterior via a pole or a vertical line. In the two-graph case each graph attaches to that exterior over every root and infinity, so a conjugate pair of graphs or any nonreal mark is impossible. This finishes the exclusion of \(v\ne0\).

## Nonreduced residual cubic

Write
\[
 C_*=(Y-\ell)^2(Y+2\ell),\qquad \ell=r x+k h .
\]
This form is forced by monicity and absence of a quadratic term. Write \(\mathcal D,\mathcal P\) for the doubled and single lines. The following reduction gives \(u=d=0\) and excludes \(k r\ne0\).

### Local lemma at a simultaneous crossing

Suppose \(k\ne0,\ r=ek\). At the meeting with \(U=0\) in \(x=1\) we have a symmetric determinant with limiting entries
\[
 U,\quad 0,\quad Y_0^2(Y_0+3kU),\qquad Y_0=Y-kU .
\]
Indeed first subtract \(u(h-ex)\) times the first basis vector from the second. **The two simple lines belong to one connected local piece.** Take the local disk using a projection transverse to all three lines. Any piece must contain a doubled-line sheet by positive cross winding. Thus separation of \(U\) from \(\mathcal P\) would yield two disjoint pieces, each containing one doubled-line sheet. This gives holomorphic factors \(F_1,F_2\) converging to \(U Y_0,\ Y_0(Y_0+3kU)\), respectively, up to a common nonvanishing unit in the determinant. Indeed use the monic factors of their sheet groups and Weierstrass preparation on a smaller bidisk, multiplying by constants for the indicated limits. The two factors have no simultaneous zero near the center.

Take the actual first diagonal as coordinate \(U\). At \(U=0\) the product is a square up to a unit, so all zeros of each restriction have even order. Translate \(Y_0\) by the unique nearby double root of \(F_2(0,Y_0)\), and denote the resulting coordinate by \(y\). The restriction \(F_1(0,y)\) is nonzero at zero and has a holomorphic square root on a fixed small disk by even orders. Its square root tends uniformly to zero, giving \(F_{1,y}(0,0)=o(\sqrt{|F_1(0,0)|})\) by Cauchy's estimate. Rescale both coordinates by
\[
 \eta=\max\{\sqrt{|F_1(0,0)|},|F_{1,U}(0,0)|,|F_{2,U}(0,0)|\}
\]
and the factors by \(\eta^2\). Passing to a subsequence gives
\[
 U y+aU+d,\qquad y^2+3kUy+mU,
\]
where at least one of \(a,d,m\) is nonzero. Their resultant in \(y\) is
\[
 (aU+d)^2-3kU^2(aU+d)+mU^3 .
\]
It is nonconstant and nonzero. Every root gives a finite common zero because the second equation is monic in \(y\), including \(U=0\) if it occurs. Such a common zero persists on bounded boxes by taking the product of the first factor over the two nearby roots of the second and using the argument principle. This contradicts disjointness and proves the lemma.

### Connectivity along the doubled line

Assume \(k\ne0\). Use the same two strips as for the surviving pole, the first only for \(u\ne0\) and the second after removing \(u\). Their equations are unchanged with \(T=(Y-k)^2(Y+2k)\). For the second strip assume \(H=D^2-TL\ne0\). Over the simple root the group attaches to \(\mathcal P\), and the large-height group to the \(U\)-line by the same transverse contact argument. The \(\mathcal P\) and \(U\) groups reach one another independently of the strip by their ordinary crossing or the local lemma.

Include the assembly over \(k\) out along the doubled line to its crossings with \(\mathcal P\) and \(U\), including the crossing disks with seams to the simple lines. This assembly is connected. Indeed disconnectedness would require two separated sheets, as each piece reaches a doubled-line sheet. The difference of their graphs on the punctured line has local windings summing to one, by the normal coordinate change of [09-outer](09-outer.md). Each ordinary crossing contributes minus one by cross winding, or the combined crossing contributes minus two since its two simple lines stay together. At the strip end the winding would also be negative, as follows.

* For the mixed strip with \(B\ne0\), the pole over \(k\) of \(Z=(uB+\sqrt H)/T\) on the noncanceling sheet has order two, giving exchange already. Here \(H=P(B^2-TL)\) as in the mixed proof. For \(B=0\) and \(L(k)\ne0\), the two ends given by \(TZ^2=-LP\) differ at order \(1/Z\) in \(Y\), giving winding minus one. For \(L(k)=0\), the simple vertical line and primitive pole differ at order \(1/Z^2\), giving minus two if still separate.
* For the second strip, \(D(k)\ne0\) likewise gives winding minus one. Otherwise there is a doubled vertical line. Its primitive contacts at finite \(Z\) are nonempty since the primitive part is a quadratic in \(Z\) with nonzero leading coefficient there. Each contact contributes negative winding for separated sheets by the cross-product argument. Include these disks and use the shear \(x+\ell_j\kappa(Y-k)\), where \(\ell_j\) denotes the strip width, as in 08-flat.

For these winding comparisons carry the two sheets along \(M\ell_j\le|x|\le\delta\) by dividing by \(x^2\), as before. Use \(Y-k-rx\) as transverse coordinate at the exterior cut. Subtracting \(rx\) leaves differences unchanged in the unsheared projection. A sheared projection can be moved back on this fixed collar since the thin group remains isolated throughout. Thus no positivity of the discriminant winding of a *reduced* residual is required.

The mixed-strip exclusion in 08-flat now applies: all marks have one connected exterior, which is all that proof requires. For \(k=0,\ u\ne0\) one does not even need this exterior. Then \(P=Y^3+u^2\) has a nonreal pair of simple roots. In the nonsquare case the primitive double cover has a real branch and must have only real branch points by maximality. Cancellation at both nonreal roots requires \(B^2+u^2L\equiv0\), the square case. There the two graphs have a real finite crossing and two nonreal ones. Connecting by the real one and then adding the conjugate pair gives positive genus without new real circles, impossible. This proves \(u=d=0\).

### Four marks at the simultaneous crossing

For the second strip, still with \(k\ne0,\ H\ne0\), use the grouped obstruction of 08-flat. If \(r\ne ek\), take the two ordinary crossing disks on \(\mathcal D\) in the \(k\)-group. The lines \(\mathcal P,U\) remain joined by their separate ordinary crossing, as required there. For \(r=ek\), leave the combined crossing disk with the exterior. The same reasoning works if the \(k\)-marks are attached by one connected group even after this omission. Indeed in all cases this leaves three separate groups over infinity, \(-2k\), and \(k\). Each has a seam to a common connected exterior, so the nearest-interior-mark or two-graph argument in 08-flat applies.

Otherwise the two marks over \(k\) reach the combined crossing separately, one on each doubled-line sheet. No further splitting is possible by the preceding connectivity proof. The combined disk is connected, since any piece in it includes at least one of these sheets and the assembled group is connected. Denote the four seams to that disk by \(U,\mathcal P,D_1,D_2\). These seams are real, and the four marks on the capped disk must lie on one circle. Indeed the other ends all join through the normalized primitive part of the second strip, with the infinity and simple-root groups. If the primitive is two graphs these groups connect the graphs since each contains a mark from both. Nonreal graphs are impossible by attaching them to the connected group assembly, which would add genus with no real gains.


First suppose \(D(k)\ne0\). Then \(k>0\), since the two marks are real and \(T/(Y-k)^2=3k\) at \(k\). The normalized cover must be connected: for \(\rho\ne0\) the pole order at infinity is three, and for \(\rho=0\) there is a simple pole at \(-2k\) since \(D\) is a nonzero constant. Thus the projection of its marked circle is an interval (there is at least one real branch, and maximality makes all branch points real). If infinity has two preimages on this circle, attaching their group first places both other roots on the same side of infinity. If infinity is an endpoint this holds as well. If the nearer root were \(-2k\), attaching its group would separate infinity from \(k\) while their exterior still connects them. Consequently the interval contains the whole ordinary ray from \(-2k\) to \(+\infty\).

It follows that every root of \(H=D^2-TL\) lies on \((-\infty,-2k]\). Indeed nonreal roots off the contacts are impossible: odd ones give nonreal branching, even ones give conjugate finite singularities attaching twice to the connected primitive normalization. An interior zero on the indicated positive ray would have even order and hence a finite crossing of two real branches. Attaching that local smoothing first separates the two endpoint groups, again impossible. For \(\rho\ne0\), however, the top two terms of \(H\) are
\(\rho^2 r^2(Y^6-6kY^5)\), contradicting the root sum. If \(\rho=0,\ J\ne0\) the ratio of its quadratic to quartic coefficient is \(-3k^2<0\), also impossible. If \(\rho=J=0,\ A\ne0\) the cubic root sum is zero.

This leaves \(\rho=J=A=0,\ B\ne0\). Put \(l=|\bar b|\), with bars and \(\sigma\) as in the linear-coefficient proof. Then \(l\to0,\ \sigma/l\to0\), and
\[
 R=\min\{(l^2/|a_j|)^{1/3},(l^2/(\sigma|\bar u|))^{1/4},
                    (l/\sigma)^{1/3}\}\longrightarrow\infty ,
\]
omitting undefined terms. At \(Y=R z,\ x=l R^{-3/2}Z\) the two-sheet equation, after division by \(l^2\), tends to
\[
 z^3 Z^2=1-A_1z^3-J_1z^4-\alpha_1 z^6 .
\]
Here the three coefficients are limits of \(a_jR^3/l^2,\sigma\bar u R^4/l^2,\hat\alpha\sigma^2R^6/l^2\), at least one nonzero since \(\alpha=-r^2\ne0\). The mixed terms in addition to \(\bar b/l\) vanish by \(\sigma R^3\le l\), bounded scaled coefficients and \(x/l=O(R^{-3/2})\). In the first diagonal the linear-in-\(x\) error after division by \(l^2/R^3\) is \(O(\sigma^2 R^{7/2}/l)\), tending to zero. The two sheets on fixed \(z\)-annuli persist by contours. Capping both ends of such a double cover, on an annulus containing all numerator zeros strictly between the cuts, gives a connected cover with a real branch at zero. Maximality forces all its branch points real. The numerator must therefore have only real roots with multiplicity. This is impossible by its missing first and second coefficients, which would make the sum of reciprocal squares zero.

Now \(D(k)=0\), so a doubled vertical line occurs in the strip. In the split configuration under consideration its two primitive marks are distinct on the normalization. The winding of the difference of its two line sheets on the large \(Z\)-circle is even and strictly negative. If the two contact points are distinct, each contributes minus one. Otherwise the primitive right side \(H/T\) has a zero of even order \(2m>0\) at \(k\). In the local transverse projection the two primitive branches have intersection multiplicity \(m\), and each meets the vertical line transversely. Each split group contains one primitive branch, so the cross product requires winding \(-(2+m)\). Here \(m=2\): for \(\rho=0\) the right side is affine, and otherwise
\[
 D=-3\rho rk(Y-k)^2,\qquad
 L=A+JY+\rho^2r^2(6kY^2-Y^3).
\]
A zero of order at least two of \(H/T\) forces \(L=\rho^2r^2(Y-k)^2(4k-Y)\), giving \(H/T=\rho^2r^2(Y-k)^4/(Y+2k)\).

Consequently on the combined crossing circle, the difference between its two doubled-line graphs has **odd** winding: the two windings on the line sum to one. We may measure this winding over the local coordinate \(U\) along the doubled line rather than a transverse shear, since on a fixed punctured collar the two graphs over that line remain separate. The difference is real at the two real cuts, and conjugation symmetry makes its signs opposite by the odd winding. Thus the order of the two actual labels in slope \(Y/U\) is the same at the opposite cuts.

On the crossing disk circle the \(D\) marks are adjacent. Indeed take a small round cut in \((U,Y)\). This gives the same marks since on a split exterior collar each doubled sheet is a graph tending with derivatives to its line, and the other arms are regular. On each of \(\mathcal P,D_1,D_2\) the trace has sign \(U\) at the cut by the first entry and rank one. On the \(U\)-line it has sign \(Y\) by the second entry. Thus each sign occurs in one block of four arms. The three finite slopes \(k,k,-2k\) and the vertical slope, with the order just checked, give identical cyclic orders of the four labels up to reversal in these two blocks, with \(D_1,D_2\) adjacent. The pairings within each sign must be noncrossing. The two signs cannot give the same pairing on the labels, since all marks lie on one capped circle and each cap joins opposite signs. Of the two noncrossing choices one joins the two \(D\) arms and the other does not. Thus one sign joins those two, proving adjacency.

In contrast, on a single normalized primitive component, if its marked circle covers the full real base twice, the two preimages of infinity already separate those of the simple root. Otherwise its image is an interval. All other marks are on one side of infinity in interval order by attaching the infinity group first. If the nearer root is \(-2k\), attaching its group splits the other two groups, again impossible. If the nearer root is \(k\), the two \(k\)-marks on this circle separate the infinity marks from the \(-2k\)-marks. Choose one mark of each of these latter types and the two \(k\)-marks. On the primitive circle the four are alternating with respect to membership in the \(k\)-pair. On the crossing disk circle they are not. Joining along four disjoint routes is impossible in the planar quotient by conjugation. Indeed shrinking each of these two regions to a vertex with the indicated order of the four boundary seams would give four parallel edges on the sphere whose orders do not agree up to reversal.

In the two-graph case the same planar quotient has a four-cycle consisting alternately of the two graphs and the two groups over infinity and \(-2k\). There is an edge to the crossing disk from each of its four vertices, the graph edges being the \(D\)-connections. The order around the central vertex must alternate as on the four-cycle, again impossible. In these planar arguments the quotient of each marked piece has all the used seams on one boundary by the common-circle criterion. Connected groups used only for paths may simply be contracted. This proves \(H=0\).

We now have \(\alpha=-r^2\). If \(r\ne0\) then \(D^2=TL\) forces \(\rho=0\) by the top term of \(TL\). But then \(D\) is constant, \(L\) affine, and both must vanish, contradicting the strip maximum. Consequently \(kr=0\).

## No pole and homogeneous residual

Here \(b=u=d=v=w=c=\lambda=\mu=0\) at the original maximum, including the nonreduced possibility \(k=0\) above. Thus
\[
 C_*=Y^3+3\alpha x^2Y+\beta x^3,\qquad
 g(z)=z^3+3\alpha z+\beta
\]
with \(g\ne z^3\). All roots of \(g\) are real. This follows in the reduced case from the full marked fiber at \(U=0\), and otherwise holds automatically. In particular \(\alpha<0\). I claim exclusion subject to the previous central arguments.

Use (1) of [08-flat](08-flat.md) with \(t=s^5\), replacing its \(e_jt^{3/8}\) by \(e_j\) as in [08-split](08-split.md). The parameters in (1) now are
\[
 \hat\alpha,\hat\beta,\hat d,\quad
 \hat\lambda,\hat\mu,\bar u/\sqrt t,\hat v,\hat w,
                  a_j/t,\bar b/\sqrt t,\hat c .
\]
Here \(\hat d\to0\). The transverse bound in 08-split gives boundedness of the whole list. Indeed the annular zoom on the doubled vertical line there is unchanged, and the simple line is connected to every residual line through their crossings. For a doubled residual line the following detail checks the inner connection in the zero-winding case. Away from the origin include the doubled residual tube and its crossing with \(U\) as in [09-outer](09-outer.md). If that piece splits, the difference of its two graphs has winding two at the small-origin cut in normal coordinates \(Y-rx\), since the crossing contributes minus one. Around the origin take a fixed small disk in a generic transverse height. On it there are five sheets, two vertical and three from the slopes. A group containing only vertical sheets has positive cross winding against the slope sheets, with nonnegative contribution from a split vertical pair in the zero-winding case. If the doubled residual piece splits, the positive winding just calculated makes *every* cross product separating these sheets have positive winding. If it does not split, every residual sheet already reaches the exterior through \(U\). The projection change to the generic transverse height at the fixed cut preserves winding for a split pair by the thin-group homotopy in 09-outer. This verifies the needed connection.

At \(x=\sqrt t Z\) the two outer strip sheets at large \(Y\) have squared-difference winding three by \(\alpha<0\). Their exterior up to \(U\) is a cylinder, by the transverse three-sheet computation of 08-split. The sign at the mark is preserved from \(x/Y\) on \(Y>0\) to \(x/Y\) on the line \(U=0\). On that line the trace in \(x=1\) has sign \(g(z)\). At each simple crossing the trace on the other line has sign \(h+e\); smoothing identifies equal signs. Thus all simple-line attachments are exactly those of 09-outer with the rational graph there replaced by \(h=-e\). At a doubled root \(r\), the chart \(x=1,\ z=Y/x\) has limiting equation
\[
                      (h+e)(z-r)^2(z+2r)=0 .
\]
The two graph arms therefore have trace sign \(r\), as required for the doubled-line proof there.

The constant mixed and first-entry tests of 08-flat force
\(\bar b/\sqrt t,\ a_j/t,\ \bar u/\sqrt t\to0\).
For three distinct slopes use their three simple arms joined through the simple line in place of the punctured quartic. At a doubled slope use the argument under “Connecting the tube” in 09-outer: a single three-cycle attaches all arms in the nonzero mixed case. Otherwise if the first-entry constant or linear correction survives, the vertical pair has separation winding zero or \(1/2\) on a small sheared height circle, and the preceding positive cross-winding argument applies there. The two-mark sign obstruction uses \(\lambda=\mu=0\).

Finally take the maximum \(\tau\) with the eight lower coefficients of (1) weighted as in 08-pure including the pure cubic correction, and set \(x=\tau X,\ Y=\tau Y'\). It is nonzero by the prescribed maximum degeneracy test at the origin (all lower layers zero there would give multiplicity at least five). Then \(t,\hat d,e_j\) become \(t\tau,\sqrt\tau\,\hat d,\tau e_j\). On the intermediate collars the comparisons in “If the quartic has no linear slope term” of 08-flat apply unchanged. The slope and strip limiting polynomials there are \(g(z)\) and \(Z^2+\alpha\) respectively. In the doubled case the old exterior cut is exactly the doubled line crossing just identified, so use the doubled-*line* argument of 09-outer, not simple ramification. In particular if the new central residual separates, the doubled exterior needs winding two for split graphs while the new cut has positive winding in reciprocal slope coordinates. If the doubled line persists at the next scale, include its tube and use the same crossing contribution minus one. For its corner-sector derivative test in the old \(x=1\) chart one has \(A_h=1+o(1),\ B_h=O(\tau),\ C_h/\tau=-1+O(1/M)+o(1)\) in the normalized balanced case on \(|h|\lesssim1/(M\tau)\), with all second derivatives \(O(\tau^2)\). These estimates follow from the powers of \(\tau\) of the lower parameters, the term \(e_j\) being constant here. Thus the trace and negative-sector conclusions are unchanged.

The central and directional comparisons of 08-flat with the cubic-entry corrections in 08-split now apply. The new extra coefficient \(\tau e_j\) is bounded and tends to zero, so neither it nor \(\sqrt\tau\,\hat d\) survives in the node tests. This gives the proposed exclusion also in the case of the homogeneous residual.

## No pole with nonzero slope term

Here
\[
 b=u=d=v=w=c=0,\quad L(z)=2\mu z+\lambda\not\equiv0,\quad
 g(z)=z^3+3\alpha z+\beta-eL(z).
\]
The residual is reduced. Use \(x=1,\ z=Y,\ U=h+e\). The outer curves are the line \(U=0\) and \(g(z)+U L(z)=0\). The latter includes a vertical line at a common root. The \(U\)-line has one mark toward the doubled tube at infinite slope. The residual has one mark there too, and one more at \(z_0=-\lambda/(2\mu)\) when \(\mu\ne0\), corresponding to \(U=\infty\). All these marks attach to a common piece by no-pole connectivity, so they lie on one circle of this outer assembly.

### Signs at the residual contacts

All roots of \(g\) are real by the marked fiber over \(U=0\). The assembly has capped genus two: without common root its two normalized spheres meet in total multiplicity three. A contact of order \(j\) uses a piece of capped genus \(j-1\) by the two-sheet projection with \(2j\) branch orders. At a common root add a third sphere, the vertical line. For a simple common root this replaces one contact with two ordinary contacts along the added line. At a common root of multiplicity \(j=2,3\), the three branches have pairwise orders \(1,1,j-1\), so the local capped genus is \(j-1\) by transverse projection (three sheets, \(2j+2\) branch orders, three ends). The same total genus follows. In each case there must be two unmarked circles.

Normalize \(\mu=1\) by reflection and scaling when nonzero. Then \(z_0\) is at least the largest root of \(g\); if \(\mu=0\) then \(\lambda<0\). A contact of order \(j>1\) with \(L(z_i)>0\) is impossible. Near it use the simple first entry as transverse coordinate. The determinant has positive second derivative in this coordinate and is nonpositive at coordinate zero. Thus its two roots stay real at each nearby real slope, with no folds (a generic perturbation avoids simultaneous zeros of all entries). This rules out the required \(j-1\) local circles. Indeed the two branch marks share a circle since the complement connects through the other contacts or the doubled line.

For several distinct contact slopes there must be one additional whole circle per consecutive pair, using both the intervening \(U\)-line interval and its counterpart on the residual. More explicitly, use one vertex for each contact and the two sets of edges joining consecutive contacts. Omit the two external intervals to infinite slope, since they contain marks. For a simple common root regard its two crossings joined by the segment of the vertical line avoiding its mark as a single vertex. For a multiple common root its vertical branch contributes no further interval avoiding the mark. The available residual intervals are those on the ordinary graph between successive contacts, possibly interrupted by \(z_0\). The local pieces contribute at most \(j-1\) whole circles apiece, since their marks cohabit a circle by the connected complement. Every other whole circle uses an intervening \(U\)-line interval: the graph alone would be a path using distinct edges, since a local two-branch attachment joins different branches and a three-branch attachment cannot join the two arms of a single branch to one another. Thus all the finite \(U\)-line intervals are needed. In particular if \(L>0\) at the highest root and that root is simple, its incoming \(U\)-line arm pairs to the *higher* slope side on the residual, since the trace signs are \(g\) on the line and \(-g/L\) on the graph. This side leads to the mark at infinite slope without another contact, a contradiction. If there is only one contact slope it is multiple, already treated when \(L>0\).

When \(L(z_i)<0\), the line and residual connect on corresponding sides also for a multiple root. They must connect to each other, and planar order gives the side matching: the two graphs are ordered on both sides when \(j\) is even, and for odd \(j\) use trace signs. At a simple common root on top, the incoming inter-root interval must close as just proved. In the case of a double common root at the top \(z_0>0\), the negative arms in \(x=1\) are the higher-slope side of the graph and the negative vertical arm. The four positive arms in cyclic order are line-left, graph-left, vertical-positive and line-right. The line arms cannot join one another because all three marks lie on one circle. Hence line-left joins graph-left. This gives the same pairings toward the center as in 09-outer. The triple common case \(g=z^3,\ z_0=0\) is kept separate below.

### Bounding the transverse rates

For \(\alpha\ne0\) the transverse argument used in the homogeneous case works directly by reducedness, and for \(\mu\ne0\) use the final rate bound of 08-split. I give the remaining case \(\alpha=\mu=0,\ \lambda=-1\) after scaling. Then \(g=z^3\) since its roots are real. I claim
\[
                   a_j=O(\sigma^2),\qquad \bar b,\bar u=O(\sigma).
\]
Suppose otherwise, with the maximum of these three absolute ratios tending to infinity. Put
\[
 r=\max\{\sigma^2,|\bar u|^{2/3},|\bar b|^{1/3},|a_j|^{1/3},
       |\hat\mu|^2,|\hat v|^{2/3},|\hat w|^{1/2},|\hat c|^{1/3}\}.
\]
Then \(r\to0,\ \epsilon=\sigma/\sqrt r\to0\). Use \(x=r^{3/2}z,\ Y=ry\), dividing all three entries by \(r^3\). This is exactly the scaling of 08-wide with \(t/d\) there equal to \(\epsilon^2\), allowing the additions of 08-flat and 08-split. Write
\[
 (L',B',A',m',V')=(\bar u/r^{3/2},\bar b/r^3,a_j/r^3,
                   \hat\mu/\sqrt r,\hat v/r^{3/2}),
 \qquad p_j=y^3+\hat w y/r^2+\hat c/r^3.
\]
With primes omitted for limits we have
\[
             (z^2+A)(p(y)+(2my+V)z-z^2)-(Lz+B)^2.
\]
Indeed the rescaled mixed entry on fixed boxes is
\(L'z+B'+\epsilon(V'y+m'y^2+2\hat\lambda zy+O(rzy^2+r^{3/2}z^2y))+O(r^{3/2}z^3)\);
the first diagonal is
\(z^2(1+O(r^{3/2}z+\sigma r y))+A'+\epsilon L'y+
 O(\epsilon^2 y^2(1+r |y|+r^{3/2}|z|))\).
On \(Mr\le|Y|\le\delta\) set \(x=Y^{3/2}Z\) locally. Division of the determinant by \(Y^6\) gives the comparison \(Z^2(1-Z^2)\) on bounded sets, by these powers and \(\sigma/\sqrt{|Y|}\le\epsilon/\sqrt M\). The single large end of the residual thus reaches the simple line. The other two sheets as a group reach the outer tube. As before they join the exterior whenever the squared-difference winding is at most three.

If \(A\ne0\), the primitive equation as a cubic in \(y\) over \(z\) has a pole of order two in its constant term at infinity, giving irreducibility and a full marked fiber there. Its other two marked fibers over \(z^2=-A\) are uncanceled poles or full fibers attaching by deleted vertical lines. The common exterior test applies with winding zero. This contradicts ramification exactly as in the two-finite-poles argument of 08-split. If \(A=0,\ B\ne0\) the winding is minus three and there are two poles of order two. The discriminant of the primitive cubic has eight zeros away from both caps. With the two fully ramified marks these transfer to eight real folds in matched pairs on the two rays, as in the two-pole proof of 08-split. Here
\[
       P=p_1+2mz,\qquad Q=p(0)+Vz-z^2-(L+B/z)^2.
\]
If \(P\ne0\) there are at least six matching gaps: the affine coefficient stays negative between consecutive folds on a ray by monotonicity or the nonzero constant limit. But \(z^3(2P Q'-3P'Q)\) has degree at most five and is nonzero. For \(P=0\) use the pure-cube contradiction at a finite nonzero root of \(Q\).

Let \(A=B=0\) and put
\[
       \ell=\max\{\sqrt{|A'|},|B'|,\sqrt{\epsilon|L'|},\epsilon\}.
\]
Then \(\ell/\epsilon\to\infty\), since the disputed ratios are \(r^2 A'/\epsilon^2,r^{5/2}B'/\epsilon,r L'/\epsilon\). The narrow strip in 08-split now has exactly the same entries. The residual
\(p-L^2+(2my+V)z-z^2\) is irreducible by the odd-degree discriminant in the quadratic projection. It supplies the necessary attachments via its end at infinity. In particular a double contact at \(z=0\) has positive outer winding, and the small pair on the large \(y\) cut has winding at most one in this narrow strip. The mixed linear and grouped attachment arguments thus force \(L=0,\ p=y^3\). If \(V\ne0\) apply the \(v\)-exclusion in the current note inside this scale, as in 08-split. Its error estimates are unchanged since the only new order-two term \(-z^2\) is permitted in the final entry. The smooth residual branch at zero reaches the remaining exterior by irreducibility.

Otherwise \(m\ne0\) by the maximum. Apply the mixed-slope rate bound of 08-split inside this scale with small parameter \(\epsilon\) and current variables \(z,y\). The normalized \(A',B',L'\) tend to zero, and the disputed ratios divided by \(r^2,r^{5/2},r\) are precisely those tested there. The residual \(y^3+2myz-z^2\) has the two ends over zero joined through the same normalization. For the small group near \(z=0\), all further annular windings are still measured in the same tube: the coefficient \(y^3\) is nonzero on every fixed annulus, and the two small roots continue into the outer collar at large \(y\). The estimates on shrinking boxes follow from the displayed entry powers, including \(O(r^{3/2}z^3)\) in the mixed term. Thus that bound contradicts \(\ell/\epsilon\to\infty\).

### The shifted cubic can have a triple root

Here is a strengthening of the cluster argument in 09-outer. When the limiting angular invariant pair \(P,Q\) consists of two nonzero constants on an affine zoom, any real discriminant root of order \(j\ge3\) attracts its full multiplicity of real roots, even without a second distinct root. As there, write \(D=4P^3-Q^2\) and apply saturation to the perturbed Wronskian. The rescaled function \(D/P^3\) has exactly \(j-1\) critical points in a fixed small disk about that root, all real simple, with an intervening real zero between each two consecutive ones. On the interval from first to second critical point the function is strictly monotone, so the first extremal value has sign opposite to the incoming tail at the disk boundary. Indeed that boundary sign is opposite to the entering derivative sign by the limiting multiplicity. The same holds at the other end. There is a further real zero on each outside segment, proving the claim.

Use \(t=s^5\) and the lower parameters of the homogeneous-residual proof, reusing \(a,b,u\) for the new bounded limits. When \(\alpha\ne0\) the direct strip tests of 08-pure and 08-flat give \(a=b=0\), as the residual is reduced with all components reaching the simple line, and the transverse cylinder is unchanged. The same tests force \(\alpha<0\): if \(\mu\ne0,\ u\ne0\) use the reciprocal Wronskian in 08-split, and if \(\mu\ne0,\ u=0\) use the marked interval there. For \(\mu=0\) this follows from real-rootedness of \(g\). In the case \(\alpha=0\) we already have \(\lambda<0\): for \(\mu=0\) by the contact argument, and for \(\mu=1\) since \(z_0\ge\max\{g=0\}>0\) (the linear coefficient \(-2e\) is nonzero). Thus the two-node crossing construction of 08-split applies. Its \(b\)-test over zero uses \(Y^3(\lambda Y^2+uY+a)-(\mu Y^2+b)^2\), still with missing linear term for \(\mu=0\). Its \(a\)-test for \(\mu=0\) is the one in 08-wide, “The remaining constant”: the conic \(Z^2=-\lambda Y^2-uY-a\) is attached at both ends to the crossing piece, with a single distinguished seam to the outer assembly. If \(u=0\) the marks at zero separate; otherwise use the modified scale of 08-pure. Here the residual \(Y^3-x^2+O(x^2Y,x^3)\) has separated roots on a small fixed punctured cut and one end. Thus again \(a=b=0\).
