# [2001-1](../../../catalog/2001/2001-1.json) · A second scale with two vanishing coefficients

Candidate extension of [08-zero](08-zero.md) under its outer simplicity hypotheses. Suppose eleven projective components and first scaled \(\mu_t,u_t\to0\). Use \(X,Y,A_1,B_1,C_1\) there. By [08-pure](08-pure.md) the first scale \(t\) eventually equals the absolute value of the original \(\lambda_j\). I claim \(\lambda_t=-1\) and
\[
 d=\max\left\{\mu_t^2,|u_t|,\sqrt{|a_t|}, |v_t|^{2/3},
          \sqrt{|w_t|},|b_t|^{2/5},|c_t|^{1/3}\right\}=O(t).
\]
This leaves the bounded regime of [09-balanced](09-balanced.md). Use the same arbitrarily small generic matrix smoothings preserving maximality as before, with further perturbation of the equation if needed for purely topological steps.

## The first exterior

Over a small complex \(Y\)-disk take the four small \(X\)-roots by comparison with \(X^2(G_{yy}+\lambda X^2)\), \(\lambda=\pm1\). On the boundary two residual roots have order \(3/2\) and exchange. The others divided by \(\sqrt t\) tend to
\[
               K:\quad Z^2=-Y^2(\lambda+\alpha Y).
\]
Their difference has winding one. Every product of differences across a partition stable on the boundary has positive winding, giving connectedness by [08-limit](08-limit.md). The squared full difference product has winding \(3+2+4\cdot3=17\). There are three boundary circles, hence capped genus six. The exterior consists of the ordinary outer curve \(O\), the residual component \(R\) with \(X=-\lambda/g_0(z),\ z=Y/X,\ g_0=G_{yy}(1,z)\), and \(K\), attached along the same three simple slope collars and one cusp collar as in 08-pure. All are rational, so the exterior has capped genus two. With the three central attachments this accounts for genus ten.

The slope seams must be real, hence \(\alpha<0\). The two \(K\)-branches over zero must be real too, forcing \(\lambda=-1\). Use the exterior matching rule of [08-center](08-center.md). The negative-\(Y\) ends of \(K\) join each other, and its positive ends go via \(O\) to the respective signs of \(X\) on \(R\) near zero. Indeed at each slope crossing \(H_G<0\), so the \(O\)-side has the sign of \(g_0\), also the sign on \(R\). The two finite inter-root intervals of slopes close up. Thus at the positive \(Y\)-cut in order of increasing \(X\) the pairs are 12 and 34, and at the negative cut the two ends pair. Maximality requires the same pairings inside the central piece and six whole circles there.

## Rescaling and two marks over infinity

Suppose \(d/t\to\infty\) on a subsequence. Put
\[
 X=d^{3/2}x,\quad Y=dy,\quad \epsilon=t/d,\quad
 \widetilde G(x,y)=G_t(\sqrt d\,x,y).
\]
Divide \(\mu_t,u_t,a_t,v_t,w_t,b_t,c_t\) respectively by \(\sqrt d,d,d^2,d^{3/2},d^2,d^{5/2},d^3\), omitting subscripts and taking limits on subsequences. The first-scale determinant divided by \(d^6\) has exactly the old form with \(t,G_t,\lambda_t\) replaced by \(\epsilon,\widetilde G,-1\). Indeed the entries are
\[
 \begin{aligned}
 x^2+\epsilon A_* &= x^2+\epsilon(\widetilde G_{xx}-y^2+uy+a),\\
 \sqrt\epsilon B_* &=\sqrt\epsilon(\widetilde G_{xy}-2xy+\mu y^2+ux+vy+b),\\
 C_* &=\widetilde G_{yy}-x^2+2\mu xy+vx+wy+c.
 \end{aligned}
\]
The cubic coefficients are bounded and \(\widetilde G\to y^5/20\). Thus the proofs using distinct outer directions require new collars.

Here the residual curve is
\[
 R_*:\quad P(y)+(2\mu y+v)x-x^2=0,\qquad P=y^3+wy+c.
\]
It is irreducible by its odd-degree discriminant in \(y\) when solving for \(x\). Its unique large end joins \(R\) over zero. At \(x=\sqrt\epsilon\, Z\) the strip equation is \(P(Z^2+L)-Q^2=0\), where
\[
 Q=\mu y^2+vy+b,\qquad L=-y^2+uy+a,\qquad
 K_*:\quad Z^2=S=Q^2/P-L.
\]
The primitive cover \(K_*\) has two real ends at infinity, \(Z\sim\pm y\), joining the two \(K\) marks at zero. Indeed on \(Nd\le|Y|\le\delta\) use \(X=Y^{3/2}\xi\) for the residual pair and \(X=\sqrt t\,Y\zeta\) for the strip pair. At the first substitution \(C_1/Y^3\) is close to \(1-\xi^2\), \(A_1/Y^2,B_1/Y^{5/2}\) bounded and \(t/|Y|\) small. At the second \(C_1/Y^3\) is close to 1, \(A_1/Y^2\) close to \(-1\) and \(B_1/Y^{5/2}\) small. This follows from \(d/|Y|\le1/N\), \(G_{t,xy}(0,Y)=0\) and the expansion of \(G_{t,yy}\). Thus one has separated simple graphs on the respective covers in the order large \(N\), small \(\delta\), then small \(t\).

## First deductions at the second scale

Use the connected exterior just described as the two-ended transition in [09-center](09-center.md), “Distinct roots of \(P\)”, with the single seam to \(R_*\) as the distinguished outer mark. The small parameter is now \(\epsilon\).

1. If \(P\) has at least two distinct roots, every root group is connected and joins \(R_*\). At a simple root use the pole or the vertical line with its contact smoothings. At a double root use “One double root” in 08-pure. For that winding argument the three \(y\)-sheets near the cut \(|x|=\delta'\) are separated for a small generic cut by reducedness of \(R_*\). The pair at a double root has positive discriminant winding there. At the inner cut and along the double line the limiting strip and transverse projection are unchanged. All these groups attach on the residual side to one connected piece by irreducibility. Thus the two-infinity-mark argument of 09-center applies. For an irreducible primitive cover its two marks at infinity must lie on one circle. Joining to the exterior there splits it. All root preimages must lie on just one intervening arc since the residual piece still connects them to the distinguished mark. That arc goes to a branch point and back, since a circle covering the base twice has one preimage on each arc. The nearer root pair separates the farther marks from the distinguished one on attachment. For two graphs the first encountered pair starting from the distinguished mark separates at least one point of another pair, as the two graph arcs each contain one of that pair. Other finite smoothings cannot merge separated circles. Both cases contradict maximality. Hence \(P=y^3\).
2. If \(v\ne0\), use deduction 2 of “Wider scales when the mixed quadratic is present” in 08-center. At its flex scale \(x=l^3\xi,\ y=l\eta\), the errors are \(A_*=O(1),\, B_*-b-vy=O(l^2),\, C_*-P-vx=O(l^4)\) with current parameters. The primitive strip is connected by an odd pole at zero. The graph \(x\sim-y^3/v\) reaches \(R_*\) at a smooth point. Both join the exterior as above. This supplies the connections for the finer strip and imaginary-ray bridge, giving \(v=0\).
3. If \(b\ne0\), the pole of order three at zero reaches \(R_*\) through the same three-sheet annulus of 08-pure. The two infinity marks and this pole must be on the same circle, with connected exterior. All roots of
\[
                 y^5+(\mu^2-u)y^4-ay^3+2\mu b y^2+b^2
\]
must therefore be real and strictly negative as in “The constant mixed entry” there. In fact the marked interval from zero runs along the positive ray to infinity. Odd roots there end the interval, and even roots force a split separating the marks. Nonreal roots cost nonreal branching or nonreal contact attachments. The missing linear coefficient rules this out.

### The remaining constant

Suppose \(a\ne0\). Then \(K_*\) has equation \(Z^2=y^2+(\mu^2-u)y-a\). Use the connected piece formed by this conic and the first exterior, including its possible finite crossing smoothing. It remains connected in the two-graph case since each graph has one seam to the exterior. Its two preimages over zero attach to the triple-line tube and then to \(R_*\), exactly as in “Removing the condition \(\mu\ne0\)” of 08-pure. The transverse shear and annular grouping work because \(R_*\) has separated \(y\)-roots on a sufficiently small generic \(x\)-cut. All tube components reach that cut. Thus with the real mark to \(R_*\) both preimages must be real, giving \(a<0\).

When \(\mu=0\) we also need \(u\ne0\). Otherwise the conic \(Z^2=y^2-a\) has two real graph arcs between its infinity marks, one preimage of zero on each arc. Joining the first exterior at the two infinity marks separates the preimages on maximal gluing, impossible.

For nonzero \(\mu\) now use the four-mark and cubic-envelope proofs of 08-pure as in deduction 4 of 08-center. For zero \(\mu\) use the modified scale of “Removing the condition \(\mu\ne0\)” in 08-pure with \(\lambda=-1,\ u\ne0\). In both applications the hypotheses at the new exterior are the following.

* The two separated preimages at zero and the distinguished mark lie on one connected capped piece. It replaces the old \(K_0\) even when the conic splits. Attachments at finite contacts with the triple line are retained separately. As before all three bounded \(y\)-sheets at \(N\sqrt\epsilon\le|x|\le\delta'\) reach the same residual exterior. The residual cubic at a fixed cut is \(y^3+2\mu xy-x^2\), with the same regularity there.
* All local monomial estimates still hold. In particular \(C_*=P+(2\mu y+v)x-x^2+O(x^2(|y|+|x|))\) with current coefficients. Consequently in the modified scale the surviving quadratic term is exactly \(-M^2 Z^2\), and in the cubic-envelope outer comparison at least one of the affine \(E_*\) or the quadratic coefficient \(\Lambda\) is nonzero. The other entries satisfy \(A_*=a+uy+O(y^2+|x|^3)\) and \(B_*=b+vy+O(y^2+|x|)\) on the small boxes. The tiny perturbations may still be taken negligible compared with every power of \(\epsilon\), since \(\epsilon\ge t\).
* The final flex argument requires only bounded errors with these monomials and exterior paths along the three-sheet annulus. When \(M>0\) in the modified scale the trigonal count needs both \(\lambda\) and \(u\) nonzero, just checked.

Thus those exclusions give \(a=0\). At least one of \(u,\mu\) survives by the defining maximum.

## Matching the inner reductions

If \(\mu\ne0\), after reflection replace \(d\) by \(\mu_t^2\), giving current \(\mu=1\). This changes the scale by a factor with positive finite limit. If \(\mu=0\) leave \(d\) unchanged. Put \(s=\epsilon^{1/3}\). At the second exterior the pieces remaining after the preceding deductions are
\[
 R_*:\ y^3+2\mu xy-x^2=0,\qquad K_*:\ Z^2=y(y+\mu^2-u).
\]
For \(u\ne\mu^2\) the latter is a smooth conic with one mark over zero. For \(u=\mu^2\) take the two lines separately, leaving the crossing to the inner piece. For \(\mu=1\) the residual curve has two arms at zero. In slope \(z=y/x\) it has \(x=(1-2z)/z^3\). For \(\mu=0\) it has a single cusp. In both cases the punctured normalization joins the first exterior at its unique infinity mark.

The inner piece around zero is connected by the same boundary winding as in 08-limit. In detail, project on \(y+\kappa x\) with generic real \(\kappa\) so that the quadratic coefficient in \(x\) of the residual at zero stays nonzero and its tangent lines are not projection fibers. The two residual roots at a small fixed boundary have orders one and two for \(\mu=1\), or both \(3/2\) and exchanged for \(\mu=0\). The two strip roots are of order \(\sqrt\epsilon\) there, with limiting difference after division of order \(1/2\) or one in the boundary parameter. All cross-products for a putative disconnection again have positive winding. This gives exactly the ends stated above, with all residual arms on a common connected exterior. Thus the inner marks lie on one real circle of the capped exterior.

If \(u\ne\mu^2\), then \(u<\mu^2\). Indeed joining \(K_*\) to the first exterior along both infinity seams has to split the circle. Near infinity the two sheet ends on the negative side pair outside, while the positive pair go toward the distinguished residual mark. On the conic the two positive ends pair together and the two negative ends pair together, by the two real branch points. Hence the conic mark over zero must be on its positive pair, since this is the circle containing the distinguished residual mark. This requires \(\mu^2-u>0\). The joined exterior before adding \(R_*\) has capped genus three and three whole unmarked circles. The remaining ends over \(y>0\) near zero are distinguished by sign of \(Z\). If \(u=\mu^2\), both lines attach separately so the genus remains two, with two whole unmarked circles. The negative-\(y\) ends of the lines pair together and the positive ends lead to the corresponding signs on \(R_*\).

For \(\mu=1\) the arm \(z<0\) on \(R_*\) comes from negative \(x\) at infinity and goes to negative \(x\), positive \(y\) near zero. The positive end reaches the finite-slope arm at positive \(x\). The two remaining negative-\(x\) ends pair by \(z>1/2\). These are precisely the pairings of 08-center and 08-limit. Adding the punctured \(R_*\) does not change the capped genus. Thus the entire exterior at the new cut has the same capped genus and marked pairings as in those arguments.

### Inner comparisons used below

Use \(a,b,v,w,c\) for current second-scaled coefficients, now tending to zero. The previously established inner arguments reduce the possibilities to
\[
                  |a|+\sqrt{|b|}+|v|+\sqrt{|w|}+|c|^{1/3}=O(s).
\]
For clarity the following are the dependencies in applying those arguments with the new exterior.

* When \(\mu=1\), use “Wider scales when the mixed quadratic is present” in 08-center if \(u<1\), or “Wider scaling at \(u=1\)” in 09-center otherwise. When \(\mu\to0,\ u<0\), use “Wider scales for \(u\ne0\)” in 08-zero. These comparisons use the current cubic coefficients only through uniform monomial bounds, including divisibility of \(\widetilde G_{yy}-y^3\) by \(x^2\) and of \(\widetilde G_{xy}\) by \(x\). Fixed residual cuts still have three distinct \(y\)-roots, and fixed strip cuts still have the one or two boundary cycles required. The transition in 09-center at \(u=1\) now has inner limiting equation \(-V^2+1\) in its notation, giving the same zero winding. Its \(S\equiv0\) obstruction requires the reciprocal saddle and extremum, verified below.
* When \(\mu\to0\), in the bounded case use 08-zero through its elliptic annulus. The same divisibilities give its annular estimates, and the primitive cover still has the infinity mark on the positive side by \(u<0\). This excludes \(v/s\to0\). In the remaining case reflect to have \(v/s\to v_0>0\). Then \(m=\mu\to0\) is positive and \(s/m^3\) has upper limit at most \(8/(27v_0)\).
* When \(\mu=1\) in the bounded case, use the central coefficients of 08-center after translation and its singular transfer if \(u<1\). The central disk argument, end pairings above and analytic projection bound again give \(f\le0\). For \(u=1\) the crossover argument of 09-center still gives \(a_{\rm central}+f\le0\) since the reciprocal limit in that argument uses only \(u\lambda\ne0\) and bounded cubic coefficients. Use the pole proofs of 08-limit and 09-center to obtain \(f\le0\). In their notation the inner annular limits now have \(\alpha=0,\ D=1\), retaining two simple real roots. The discarded far root in 08-limit is still simple since at \(z=s\zeta\) the polynomial divided by \(s^2\) tends to \(\zeta\). Division gives the same remaining coefficients. This root can be discarded algebraically even as it approaches \(\zeta=0\). All other comparisons are at fixed cuts or use the bounded coefficient estimates. In particular the postulated number of whole exterior circles and the negative-end pairing hold by the preceding paragraph.

## Directional checks as the leading cubic degenerates

In central coordinates \(x=s^2 p,\ y=s q\) use direction \((T,1)\) for the three central entries, before any bounded translation. These entries are the second-scaled ones above with the factors of \(\sqrt\epsilon\) included, all divided by \(s^4,\ s^{7/2},\ s^3\), respectively. Equivalently the pencil is
\[
 T^2(p^2+A_*/s)+2T B_*/s^2+C_*/s^3 .
\]
On bounded \(T\)-sets the octic tests of 09-center for \(m=\mu=1\) and 08-zero for \(m\to0\) use only the limiting coefficients and the stated error estimates. In 08-zero the shear removing the cubic \(p^3\) can still be made analytically and is \(O(s\sqrt d)\). Indeed on putting \(p=1,\ q=s\sqrt d\,z\) the homogeneous cubic part divided by \(s^3d^{3/2}\) is
\[
 G_{t,yy}(1,z)+2s\sqrt d\,T G_{t,xy}(1,z)+s^2dT^2G_{t,xx}(1,z).
\]
Choose any simple root of \(g_0\) at the limit. Thus the original coefficient bounds for the projected quartic continue to hold.

For the separating saddle near zero use the cases \(m=1\) and \(m\to0\) together. Put \(p=1,\ q=s\sqrt d\,z\), homogenizing coordinate \(s^2d V/m\), and \(T=\sqrt{s(1+m\sqrt d\,\tau)}\). Divide the homogeneous equation by \(s^3d^{3/2}\). The cubic terms have the preceding limit, and the quadratic terms give
\[
                      (2z+\tau)V+o(1).
\]
Indeed the \(p^2\) coefficient is \(T^2-s\), the \(pq\) coefficient \(2m-4sT\) and the \(q^2\) coefficient \(2mT-sT^2\). Bounded linear terms cost \(O(s\sqrt d/m^2)=o(1)\), and the bounded constant costs \(O(s^3d^{3/2}/m^3)=o(1)\). The same estimates hold with derivatives on compact sets. Hence at a simple real root of \(g_0(-\tau/2)\) the limiting saddle continues by the implicit function theorem, giving the required direction \(T=O(\sqrt s)\).

At \(1/T=s z\) the reciprocal limits now have \(H=z^2,\ L=-1+2m_0z\), with \(m_0=\lim m\). In particular \(P_{\rm oct}=L^2-3uH\) is 1 at zero. To recover the separating saddle there, use \(z=\sqrt d\,\xi\), corresponding to the original direction \((1,\xi)\) on the unscaled Hessian. In the first coordinates \(X=\sqrt t\,Z\), the original directional cubic divided by \(t^3\) tends to
\[
                     Z^2-Y^2+(\alpha+\xi^2)Y^3 .
\]
In the chart \(Y=1\), at \(\xi=-\sqrt{-\alpha}\) the line at infinity crosses the conic transversely at \(Z=\pm1\), with nonzero derivative in \(\xi\). Thus a real saddle still persists near reciprocal zero. The reciprocal tests apply also before bounded central scaling when needed at \(u=m_0=1\), since they follow directly from \(x=\sqrt\epsilon\,Z\) at the second scale using only the coefficient vanishings. In particular at \(z=1/4\) one has a definite singularity crossing transversely by \(L^2-4H=1-4z\), with \(L^2-3H>0\) between zero and that point. This verifies the saddle and extremum input for the \(S\equiv0\) case above.

For \(m_0=0\), \(u<0\) and the reciprocal quadratic has no real root. The two-arc contradiction of 08-zero now applies. For \(m_0=1\) the finite ray test gives at most two octic roots on each ray since \(f\le0,\ u\le1\). For negative \(u\) the reciprocal quadratic again has no real root. For \(0<u<1\) the larger root \(1/(2-2\sqrt u)\) of \(L^2-4uH\) gives a saddle and both roots of \(L^2-3uH\) lie strictly between zero and that saddle. This gives the three-arc contradiction of 09-center. For \(u=1\) the extremum just checked gives its boundary-value contradiction. Finally at \(u=0\) the two reciprocal roots can meet only at \(z=1/2\), where \(H>0\). The upward-switch proof of 09-center applies unchanged there, as all shear and derivative errors are uniform in the bounded coefficients of \(\widetilde G\). This forces the translated central \(a=b=0\). The last exceptional central curve of 08-center excludes it.

These contradictions exhaust the surviving alternatives at the second scale. Thus \(d=O(t)\), as claimed. The remaining bounded polynomial family and the other outer degeneracies are not excluded by this reduction.
