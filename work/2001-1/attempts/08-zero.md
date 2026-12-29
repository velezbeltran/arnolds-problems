# [2001-1](../../../catalog/2001/2001-1.json) · A vanishing mixed quadratic

29 December 2026. **Candidate necessary conditions.** Continue [08-pure](08-pure.md) under its outer simplicity assumptions and [08-limit](08-limit.md) with the remaining scaled \(\mu\to0\). Use the same hypotheses of eleven projective components and the first scaled variables \(X,Y\), with their coefficients after division by powers of \(t\). We treat a nonzero limit \(u\). A subscript \(t\) on a coefficient in this note denotes the current first-scaled coefficient, not the original one. The scaled determinant has form
\[
 (X^2+tA_1)C_1-tB_1^2,\quad
 \begin{aligned}
 A_1&=G_{t,xx}+\lambda_tY^2+u_tY+a_t,\\
 B_1&=G_{t,xy}+2\lambda_t XY+\mu_tY^2+u_tX+v_tY+b_t,\\
 C_1&=G_{t,yy}+\lambda_tX^2+2\mu_tXY+v_tX+w_tY+c_t.
 \end{aligned}
\]
Here \(G_{t,yy}(0,Y)=Y^3\); all the coefficients \(a_t,b_t,v_t,w_t,c_t\) tend to zero. The same generic smoothings as in the preceding notes are understood.

## The first strip

We necessarily have
\[
 \alpha<0,\qquad u<0,\qquad\lambda<0,\qquad \lambda^2\ge4\alpha u .
\]
Indeed use the fixed sheared height cut \(Y'=Y+\kappa X\) of 08-limit. The residual equation \(R:G_{yy}+\lambda X^2=0\) gives two roots of order \(3/2\) if \(\lambda\ne0\), one boundary cycle. If \(\lambda=0\) it gives three roots of order one on distinct lines, for generic \(\kappa\). The remaining two roots near \(X=0\), after division by \(\sqrt t\), give
\[
                  K:\quad Z^2=-Y(\alpha Y^2+\lambda Y+u) .
\]
Their difference has order \(1/2\) in the boundary winding. All cross-difference windings are positive as in 08-limit, so the central piece is connected. The exterior is connected through the three slope connections to \(O\) and the cusp joining \(O,K\). All three slope seams must be real, hence \(\alpha<0\), and both ends of \(K\) must be on the same real circle of its capped maximal smoothing. The sign and repeated-root argument in the singular transfer of [08-center](08-center.md) then forces \(u<0\) and the two roots of \(\alpha Y^2+\lambda Y+u\) real negative. This proves the claims, including nonvanishing of \(\lambda\).

## An excluded balanced regime

Put \(s=t^{1/3}\). Suppose
\[
                 |a_t|+\sqrt{|b_t|}+\sqrt{|w_t|}+|c_t|^{1/3}=O(s).
\]
We claim \(v_t=o(s)\) is impossible.

Suppose otherwise that \(v_t=o(s)\) on a subsequence. Let \(a,b,w,c\) be limits of \(a_t/s,b_t/s^2,w_t/s^2,c_t/s^3\). At \(X=s^2 x,\ Y=s y\) divide the determinant by \(s^7\). The limit is
\[
 \Psi=(x^2+L)P-(ux+b)^2,\qquad L=uy+a,\qquad P=y^3+wy+c .
\]
The primitive double cover in \(y\) is
\[
            Z^2=P(b^2-LQ),\qquad Z=Qx-ub,\quad Q=P-u^2.
\]
It is irreducible by odd order at infinity. Its point there joins \(K\) at zero. In fact on \(Ns\le |Y|\le\delta\) put \(X=\sqrt{tY}\,\xi\). The divided equation tends uniformly up to small errors to \(\xi^2+u=0\), since \(t/|Y|^3\le N^{-3}\), \(B_1/Y^2=O(\mu_t+N^{-3/2}+N^{-2})+o(1)\) and \(C_1/Y^3=1+O(1/N)+o(1)\) on bounded \(\xi\). As usual send \(N\) large and \(\delta\) small before advancing the sequence.

We need also that each root of \(Q\) has at least one attachment to this cover through which it can reach \(R\), and that all such paths away from the cover join the same exterior. Here are the details. At \(|x|=N\) the three sheets near the roots of \(Q\) are obtained by dividing \(\Psi\) by \(x^2\), then using convergence on the fixed cut. They extend as a three-sheeted branched covering on \(Ns^2\le|X|\le\delta'\) by using the varying \(Y\)-radius
\[
                  R(X)=\min(\delta_0,\eta |X|^2/t)
\]
with \(\eta>0\) small fixed and then \(N\) sufficiently large. Indeed on the boundary \(|Y|=R(X)\), \(tR(X)/|X|^2\le\eta\) and
\[
            \frac{s}{R(X)},\quad \frac{|X|^2}{R(X)^3},\quad
            \frac{|\mu_t X|}{R(X)^2},\quad
            \frac{|v_t X|}{R(X)^3}
\]
are small. On the varying part each ratio is largest at \(|X|=Ns^2\), where \(R(X)=\eta N^2s\). On the constant part take \(\delta'\) small after \(\delta_0\). Therefore \(C_1/Y^3\) is close to one, \(t A_1/X^2\) small, and \(tB_1^2/(X^2Y^3)\) small by \(B_1=O(|X|+R(X)^2)\) and \(t/R(X)^3\ll1\). This gives the covering by Rouché. At the inner cut the same three roots are obtained since \(\eta N^2\) is large and the limiting equation there has only these three roots besides one with \(|y|\sim N^2/|u|\), excluded by choosing \(\eta\) small. Each connected component of the annular cover reaches its outer cut by finiteness. Those ends join the regular \(R\) arcs because \(G_{yy}+\lambda X^2\) has three separated roots there for small generic \(\delta'\). The collar is disjoint from the earlier one toward \(K\), where \(t|Y|/|X|^2\) stays bounded away from zero.

For a root \(r\) of \(Q\) with \(b\ne0\) there is a pole end of \(x\), since \(Q x=Z+ub\) and on one sheet the right hand side tends to \(2ub\). For \(b=0\) the formula is \(x^2=-LP/Q\), again giving a pole unless \(Q\) has a simple root with \(L(r)=0\). In that exception there is a simple vertical line, meeting the primitive part at its two finite preimages over \(r\), since the limiting value of \(-LP/Q\) there is finite and nonzero. The connected smoothings at these contacts and the line reach the same outer cut. The primitive cover therefore has a mark over each root of \(Q\) reaching the exterior, in addition to its real infinity mark. Even when a fiber contains a line and a pole simultaneously it suffices to use the pole. The indicated collars may be joined to the retained exterior, applying maximality to that connected partial surface with unused cuts capped. Thus all these marks must be real and lie on the same circle already on the primitive normalization. Attaching finite singularity smoothings does not merge old circles.

All roots of \(P\) must also be real. Otherwise a conjugate pair gives two nonreal branch points since \(b^2-LQ=b^2+u^2 L\) cannot vanish at a nonreal root of \(P\). This contradicts maximality of the primitive normalization, which has a real branch point at infinity. Let \(p\) and \(r\) be the smallest real roots of \(P,Q\) respectively. Before \(p\), \(P\) is negative, so \(p<r\) since \(P(r)=u^2>0\). But the largest root of \(P\) is strictly above \(r\): otherwise all three roots of \(P\) would be below or equal to every root of \(Q\), contradicting their equal sums and disjointness.

The marked circle projects to an interval starting at infinity on the positive side since \(P(b^2-LQ)\) has positive leading coefficient and odd degree. The largest root of \(P\) lies in its interior, between infinity and \(r\). An odd order of the double-cover right hand side would end the interval there. For even order the two real preimages separate the infinity mark from every mark over \(r\). Here \(Q\ne0\), so these preimages meet at an ordinary finite double-cover contact or a higher order tangency on the affine curve. Attaching the connected local smoothing first must split the marked circle. The two separated marks could then not both attach to the connected exterior. This is again impossible, proving the claim.

## The balanced regime with linear coupling

Under the same boundedness hypotheses suppose \(v_t/s\to v\ne0\). Reflect the first coordinate to have \(v>0\). We show that this case too is impossible. Write \(D=-\lambda>0,\ m=\mu_t\). First the residual sheets force
\[
                m>0,\qquad \liminf m^3/s\ \ge\ 27Dv/8 .
\]

### An elliptic piece before the central limit

Use
\[
       H=\max(s^{2/3},m^2),\qquad
       L=\min(s^{2/3},s/|m|),
\]
omitting the quotient at zero. In \(cL\le |Y|\le NH\), with small fixed \(c\) and large fixed \(N\), take the two residual sheets. To justify this, the full equation has four small \(X\) roots by comparison at a fixed small \(X\)-cut with the order-four zero there at \(Y=0\) in the limit (use \(\lambda\ne0\)). Two strip roots are inside \(|X|\le C\sqrt{t|Y|}\) for a fixed large \(C\) by the same comparison as above, since \(|Y|\gg s\), \(m\to0,\ v_t=O(s)\). The other two therefore give a separated finite double covering of the annulus with branching. Its discriminant means the squared difference of its roots.

If \(m/s^{1/3}\to p\) finite, use \(Y=s^{2/3}\eta,\ X=s x\). Away from \(\eta=0\) the two residual roots converge as an unordered pair to those of
\[
                     -D x^2+(v+2p\eta)x+\eta^3=0.
\]
In fact after division by \(X^2s^2\) the other terms disappear away from \(x=0\), and neither limiting root is zero. For \(|m|/s^{1/3}\to\infty\) use \(Y=H\eta,\ X=H^{3/2} x\) at the outer cut instead, giving the same equation with \(v=0,\ p=\operatorname{sign} m\). At the inner cut \(Y=L\eta,\ X=s x\) gives the nonzero root of \(-D x+v+2(\operatorname{sign} m)\eta=0\), the other root being \(o(s)\) in \(X\). This follows by the same division and the four-root count in a large fixed \(x\)-disk after rescaling.

In both cases the discriminant has winding three at the outer circle and zero at the inner one. The annular cover is connected with three branch orders, which we may take simple after tiny generic perturbation. Its capped double cover has one further branch at infinity and two real points over zero, hence genus one. Maximality requires all three finite branch points real, since a real double cover with some real branching has half as many circles as real branch points.

For bounded \(m/s^{1/3}\) the three zeros of \((v+2p\eta)^2+4D\eta^3\) must therefore be real, counting multiplicities. They are all negative, so \(p>0\) by the linear coefficient. Substituting \(\eta=-r^2,\ r>0\), only one solution comes from \(v=2p r^2+2\sqrt D r^3\). The other equation \(v=2p r^2-2\sqrt D r^3\) requires \(v\le8p^3/(27D)\).

In the unbounded case it suffices to exclude \(m<0\). Put \(Y_0=-v_t/(2m)>0\), and use \(Y=Y_0+Y_0^{3/2}\eta/(2m),\ X=Y_0^{3/2}x\). Here \(\sqrt{Y_0}/|m|\to0\) and \(Y_0/s\to\infty\), so the cut lies inside the annulus for bounded \(\eta\). Dividing by \(X^2 Y_0^3\) gives the limiting residual equation \(-D x^2+\eta x+1=0\) away from \(x=0\). In particular \(t/Y_0^3\to0\) and \(B_1=O(Y_0^{3/2})\) there. The two nonreal discriminant zeros persist, impossible. This proves the claimed restrictions on \(m\).

### Counting the octic roots

Use [09-center](09-center.md) for the invariant formulas and [10-c4](10-c4.md) for the octic test. At \(X=s^2 x,\ Y=s y\) take the same central scaling as before and directions \((d,1)\). The cubic is
\[
 d^2(x^2+u_t y+a_s)+2d(u_t x+m y^2+v_s y+b_s)
       +y^3+2mxy+v_s x+w_s y+c_s
\]
up to errors, where \(v_s=v_t/s,\ w_s=w_t/s^2\) and the current \(a_s,b_s,c_s\) are similarly divided as above. In its quadratic part the \(x^2\) correction is \(s\lambda_t\), the \(xy\) correction is \(O(sd)\), the \(y^2\) correction \(O(sd^2)\). The homogeneous cubic part is
\[
         (G_{t,yy}+2sdG_{t,xy}+s^2d^2 G_{t,xx})(sx,y).
\]
For \(d\) in any bounded complex disk shear \(y\) by a multiple of \(s x\) to remove \(x^3\), choosing the multiplier near a simple root of \(g_0\). This is analytic by the implicit function theorem. The terms in \(x^2y,xy^2\) are then \(O(s^2),O(s)\) respectively. The coefficient of \(y^3\) is \(1+O(s^2)\).

Project from \(x=\infty\) and write \(A,B,C,E,F\) for the five coefficients of one quarter of the quadratic discriminant in \(x\), in descending powers of \(y\). With \(T=d^2+s\lambda_t,\ g_s=u_t d^2+2v_s d+w_s\), direct multiplication gives on bounded \(d\) sets
\[
 \begin{aligned}
 A&=O(s^2),\qquad B=-T+O(sm+s^2),\\
 C&=m^2-2mdT+O(s),\qquad
 E=m(v_s+2u_t d)-Tg_s+O(s),\qquad F=O(1).
 \end{aligned}
\]
Indeed the shear changes the \(x^2\) coefficient by \(O(sm+s^2)\), and the \(xy\) and \(x\) coefficients by \(O(s)\). The normalized octic \(P=C^2-3BE+12AF\) therefore tends to \(-3d^4(ud^2+2vd+w)\).

Two roots converge to reciprocal infinity in \(d\). They are nonreal: in the original directions \((1,z)\), equivalently \(1/d=s\,z\), the first strip gives the limiting cubic
\[
                    \xi^2+uY+\lambda Y^2+(\alpha+z^2)Y^3 .
\]
Its normalized octic is \(\lambda^2-3u(\alpha+z^2)>0\) on the real line, by \(u<0\) and \(\lambda^2\ge4\alpha u\). This quadratic consumes both roots. It remains to count near \(d=0\).

Pass to \(s/m^3\to c_0\le8/(27Dv)\). At \(d=m^{3/2}\tau\),
\[
                   P/m^4\longrightarrow 1+3v(\tau^2-Dc_0),
\]
strictly positive for real \(\tau\). This accounts for two nonreal roots. The following other rescalings exhaust the remaining roots; each follows by the same coefficient estimates, uniformly on compact complex sets.

* If \(w\ne0\), \(d=\sqrt m\,\tau\) gives \(P/m^2\to3\tau^2(v-w\tau^2)\). For \(w<0\) there are at most two real roots in total. For \(w>0\) the two nonzero limiting roots at this scale have opposite signs, as do the two roots of \(ud^2+2vd+w\).
* If \(w=0\), one positive root tends to \(-2v/u\). When \(w_s/m^{1/3}\to c_1\) finite, \(d=m^{1/3}\tau\) gives
\[
               P/m^{5/3}\longrightarrow
                      3\tau^2(v-c_1\tau^2-2v\tau^3).
\]
The last cubic has exactly one simple positive root by Descartes' rule and the end signs. At most two other roots can be negative.
* When \(w=0,\ |w_s|\gg m^{1/3}\) with ratio tending to infinity, set \(a=|w_s|,\ \sigma=\operatorname{sign}w_s\) on a subsequence. Then \(d=a\tau\) gives \(P/a^5\to-3\tau^4(\sigma+2v\tau)\). At \(d=\sqrt{m/a}\,\tau\), \(P/(m^2/a)\to3\tau^2(v-\sigma\tau^2)\). If \(\sigma=-1\) at most two real roots occur altogether. Otherwise the first scale supplies a negative root and the second one of either sign in addition to the positive root tending to \(-2v/u\).

Thus either the octic has fewer than four real roots, or it has at most two on each ray, all outside \(|d|\le C\sqrt s\) for every fixed \(C\) and sufficiently small \(s\). Roots in these arguments are counted with multiplicities, and the bounds persist under the arbitrarily small generic final perturbations.

### Two separating saddles

As in 09-center the reciprocal strip model at \(z=-\sqrt{-\alpha}\) has a real saddle at either crossing of the line at infinity with the conic, since \(\lambda<0\), and the derivative in \(z\) is nonzero. This gives a persistent saddle direction with \(|d|\to\infty\). For the other saddle take \(d=\sqrt{s(-\lambda_t+m\tau)}\), \(x=1,\ y=s z\) and homogenizing coordinate \(s^2 V/m\). Dividing by \(s^3\) gives the smooth limit
\[
                    (2z+\tau)V+g_0(z).
\]
In particular the linear \(x\) term costs \(O(s/m^2)=o(1)\) since \(s=O(m^3)\). The critical value is \(g_0(-\tau/2)\), with three distinct real simple zeros, and the spatial quadratic form is indefinite. Thus a saddle direction persists at bounded \(d/\sqrt s\).

The octic count now contradicts eleven by the two-arc argument in 08-center. Indeed at least four real roots are required, forcing exactly four and no exterior extrema. Yet the two indicated saddle directions partition the direction circle into arcs containing at most two octic roots each. The required definite label forces two switches on one of these arcs, costing at least four roots there.

Consequently under the outer simplicity hypotheses and the nonzero scaled limit \(u\) the simultaneous bounds
\[
          |a_t|+\sqrt{|b_t|}+|v_t|+\sqrt{|w_t|}+|c_t|^{1/3}
                         =O(t^{1/3})
\]
are impossible for eleven.

## Wider scales for \(u\ne0\)

Suppose the indicated bounds fail and take
\[
 r=\max(|a_t|,\sqrt{|b_t|},|v_t|,\sqrt{|w_t|},|c_t|^{1/3})
           \gg s
\]
with diverging ratio. Write \(X=r^2 x,\ Y=r y,\ \epsilon=t/r^3\), and use current coefficients \(a,b,v,w,c\) divided by \(r,r^2,r,r^2,r^3\) respectively, with maximum of the five corresponding sizes one. As in 08-center the rescaled determinant is
\[
       (x^2+\epsilon A_*)C_*-\epsilon B_*^2,
\]
where
\[
 A_*=u_t y+a+O(r y^2+r^2(|y|+r|x|)^3),\quad
 B_*=u_t x+\mu_t y^2+vy+b+O(r|xy|+r^2|x|(|y|+r|x|)^2),
\]
\[
 C_*=y^3+wy+c+(2\mu_t y+v)x
    +r x^2(\lambda_t+3\alpha_t r y+O(r^2|x|)).
\]
These are also the relevant monomial bounds on expanding boxes provided \(X,Y\) are small. At \(x=\sqrt\epsilon\, Z\) the primitive limiting cover is
\[
 Z^2=(vy+b)^2/P-uy-a,\qquad P=y^3+wy+c .
\]
It is connected by the odd pole at infinity, which reaches \(K\) by the comparison at \(Ns\le |Y|\le\delta\) above with \(Nr\) now replacing the lower cut and \(B_1/Y^2=O(\mu_t+1/N)+o(1)\).

### An exterior comparison for all further cuts

On \(N\sqrt{tr}\le |X|\le\delta'\) the three-sheet argument with \(R(X)=\min(\delta_0,\eta|X|^2/t)\) still applies, now with \(r\) in place of \(s\) in the small ratios there. At the inner cut \(R=\eta N^2 r\), the ratios other than \(r/R\) are small by \(t/r^3\to0,\ |v_t|\le r\). These sheets join \(R\) of the first scale. At \(x=N\sqrt\epsilon\) the three bounded \(y\)-roots near the roots of \(P\) are exactly these three, since the fourth has magnitude asymptotic to \(N^2/|u|\) as \(N\) grows. All statements with a modulus cut in \(x\) hold on the whole cut by the same bounds.

In particular \(P\) must be \(y^3\). For the proof use the mark separation of 08-pure with the following outer cut in the **original first-scaled** coordinates:
\[
 h=\min(r^{3/2},r^2/|\mu_t|,r^3/|v_t|),
\]
omitting zero denominators. Then \(h/\sqrt{tr}\to\infty\). At \(X=h\chi,\ Y=r y\) the determinant divided by \(X^2 r^3\) away from \(\chi=0\) tends along a subsequence to
\[
                     P(y)+E(y)\chi+\Lambda\chi^2
\]
with affine \(E\) and at least one of \(E,\Lambda\) nonzero. On \(N\sqrt{tr}\le|X|\le c_0 h\) near a root the same comparison is uniformly close to \(P(y)\) for large \(N\) and small \(c_0\). Indeed \(tA_1/X^2=O(tr/|X|^2+t |X|)\) there on bounded \(y\), and \(B_1=O(r^2+|X|)\) gives \(tB_1^2/(X^2 r^3)=O(tr/|X|^2+t/r^3)\). The outer polynomial is generically simple in \(y\): a nonconstant affine linear coefficient in a depressed cubic has a cube of odd degree, which cannot agree with a square, and otherwise the constant coefficient varies.

It follows that the simple and double root groups attach to the same exterior as in 08-pure. At a double root the outer two-sheet discriminant has positive winding on \(|\chi|=c_0\), while the inner pole or the tube about a double line has exactly the same winding comparison as in “One double root” there. At simple roots either use the pole mark directly or include the simple vertical line and its contact smoothings. The closest-root separation on the normalized primitive cover rules out two or more distinct roots unchanged. This use of the argument needs only that each group reach the exterior and the primitive infinity mark reach \(K\), which the collars just proved ensure.

The limiting \(v\) must now vanish. Otherwise the unrestricted linear-term argument of 08-pure applies with \(\epsilon\) as small parameter and the displayed \(A_*,B_*,C_*\). More precisely at its flex scale \(x=d^3\xi,\ y=d\eta\) with
\(d=\max(\sqrt{|w|},|c|^{1/3},(\epsilon b^2)^{1/9},\epsilon^{1/7})\)
the bounds are \(A_*=O(1), B_*-(b+vy)=O(d^2), C_*-(P+vx)=O(d^4)\), with current coefficients. In the exceptional further cut, the graph \(x\sim-y^3/v\) reaches the residual graph \(y^3+vx=0\) at this scale. It joins \(R\) by regular paths through the three-sheet covering above, since any fixed small nonzero \(x\) is beyond \(N\sqrt\epsilon\). The primitive strip is connected by the odd pole at infinity, and the imaginary-ray bridge uses precisely the bound \(B_*-(b+vy)=O(|y|^2+|x|)\). This is all the exterior information required for that flex argument.

If the limiting \(b\) is then nonzero, the two marks over zero and infinity lie on the same primitive circle. Their exterior connections are the pole of order three toward the three-sheet annulus and the odd pole toward \(K\). As in the constant mixed entry argument of 08-pure all roots of \((uy+a)y^3-b^2\) must be real and strictly negative, impossible by the missing linear coefficient. Thus only the limit of \(a\) survives.

### The remaining constant in the first entry

The primitive strip is now \(Z^2=-uy-a\) with \(a\ne0\), and there is also a triple line. Set
\[
 d=\max\big(\epsilon^{1/3},(|\mu_t|\sqrt\epsilon)^{1/2},
       \sqrt{|w|},|c|^{1/3},v^2,|b|^{2/3},(|v|\sqrt\epsilon)^{1/3}\big),
 \qquad x=\sqrt\epsilon\,Z,\quad y=d\eta .
\]
With current coefficients in this definition, pass to subsequential limits
\[
 M=\lim\sqrt\epsilon/d^{3/2},\quad k=\lim2\mu_t\sqrt\epsilon/d^2,\quad
 e=\lim v\sqrt\epsilon/d^3,\quad \gamma=\lim v/\sqrt d,\quad
 \beta=\lim b/d^{3/2},\quad
 p=\eta^3+\lim(w/d^2)\eta+\lim(c/d^3).
\]
The determinant limit after division by \(\epsilon d^3\) is
\[
           (Z^2+a)(p+(k\eta+e)Z)-(\gamma\eta+\beta+u M Z)^2 .       \tag{1}
\]
The term involving \(\lambda_t\) disappears because of its factor \(r\). As in 08-pure, \(\gamma=0\) if \(M\ne0\) or \(k\ne0\). Indeed \(k\ne0\) implies \(d=O(\epsilon^{1/4})\), and \(M\ne0\) implies \(d=O(\epsilon^{1/3})\), so \(|v|/\sqrt d=O(d^{5/2}/\sqrt\epsilon)=o(1)\).

The two marks at \(\eta=\infty\) over \(Z^2=-a\) reach the primitive strip by the small-\(y\) collars of 08-pure: on \(Nd\le |y|\le\delta\) both \(\epsilon/|y|^3\) and \(|\mu_t|\sqrt\epsilon/|y|^2\) are small, as is \(|v|\sqrt\epsilon/|y|^3\). For the other ends use the three-sheet annulus proved above, since at \(|Z|=N\) the bounded \(\eta\) sheets in (1) account for all three by their degree.

When \(M=0\), the nonzero \(k\) case is exactly the four-mark calculation under (A) of 08-pure. For \(k=0,\ e\ne0\) use the cubic envelope and equal-mean arguments there. If both vanish, the two-infinity-mark comparison with the roots of \(p\) applies, using
\[
                   h=\min((rd)^{3/2},(rd)^2/|\mu_t|,(rd)^3/|v_t|)
\]
in the first scaled coordinates. Again \(h/\sqrt{tr}\to\infty\), by \(k=e=0\), \(M=0\) and the definitions. The comparison near these roots uses \(Y=rd\eta,\ B_1=O(r^2d^{3/2}+|X|)\). After division by \(X^2(rd)^3\) the squared term costs \(O(tr/|X|^2+\epsilon/d^3)\). Hence the same annular grouping and separation applies, giving \(p=\eta^3\), and then \(\gamma\ne0\) by the nonzero-parameter requirement and the nonreal branch pair when \(\gamma=0\). Use the final flex of 08-pure with \(\epsilon\) replacing \(t\). Its comparisons only require bounded coefficients in the local entry errors and a connection of its three larger roots outside. At its cut \(|x|=N l^3/|v|\) one has \(\epsilon v^2/l^6\to0\), hence \(|x|\gg\sqrt\epsilon\). On the whole intermediate \(x\)-annulus down to this cut, a small fixed \(y\)-disk contains the three roots by comparison to \(y^3\), since \(\epsilon/|x|^2\) is small. It connects to the preceding three-sheet annulus on an overlapping fixed cut. The imaginary-ray comparison to the primitive cover is unchanged. This excludes \(M=0\).

### A trigonal count for \(M>0\)

Here (1) has primitive equation
\[
              \eta^3+(p_1+kZ)\eta+p_0+eZ-
                   \frac{(\beta+uM Z)^2}{Z^2+a}=0
\]
where \(p=\eta^3+p_1\eta+p_0\). There are \(m=1\) or \(2\) simple poles, each with one smooth point of ramification index three. The polynomial is irreducible by the pole order test for a rational root. In case \(m=1\) there is also a line over the canceled root \(Z_0\). The primitive part with all its finite singularity smoothings is connected by transitive monodromy. All pole marks lead to the same exterior as the infinity marks via the primitive strip and three-sheet coverings. In particular \(a<0\), since for \(a>0\) there are two conjugate poles but at least one real seam at infinity when \(k\) or \(e\) is nonzero. Even when \(k=e=0\), the cubic sheets at a sufficiently large real base cut give a real point on a boundary cycle, hence an invariant seam.

Work with the cubic on a compact base omitting disks over the poles and infinity, also over \(Z_0\) when present. Retain the three bounded sheets as before. At each omitted point cap the boundary cycles as covering disks. Use the actual limiting fillings at simple poles. At a canceled root all branches at the cut attach to the exterior via the line there. Indeed include the finite contact smoothings and the truncated line as one piece. Each local smoothing is connected by cross-difference winding, and the line has its own mark toward the primitive strip. This applies also when the primitive discriminant vanishes at the canceled root. At infinity use the three-sheet annulus regardless of branching. The complement is thus connected at all marks, forcing every cap real and all on one circle. If a cut has \(j\) cycles its filling consumes \(3-j\) branch orders, allowing exactly one real marked point for each cycle.

Write \(N\) for the branch orders left on the retained base. If \(k\ne0\), the discriminant after clearing squared pole denominators has degree \(2m+3\), with a square-root pair and one unbranched point at infinity. If \(k=0,\ e\ne0\), the degree is \(2m+2\) and there is one index-three point at infinity. When both vanish, work with discriminant degree bound \(2m\), omitting the whole fiber at infinity even when the actual degree drops. These degrees follow from the two terms of the depressed cubic discriminant. In every case the finite orders counted by \(N\) follow by the argument principle and the discriminant does not vanish identically by irreducibility.

Let \(B\) be the total branch order added by all caps. The capped genus is \((N+B-4)/2\). All circles except the one bearing the marks need two extrema each outside the caps since they miss the infinity fiber. Thus \(B\le4\). Two poles already cost four, so for \(m=2\) only three unbranched marks at infinity are possible. Then every branch order outside the caps is used by the other circles. The marked circle is locally monotone even at the two index-three poles, hence covers the real projective line. This is impossible with three points over infinity and only one over a pole.

When \(m=1\), write \(j\) for the cycles over the canceled root. If \(k=0\) and \(e\ne0\), the cost of infinity forces \(j=3\), and the same covering contradiction applies using the canceled fiber. If both vanish, there is a simpler order obstruction on the primitive rational graph. In fact
\[
                 p(\eta)=u^2M^2\frac{Z-Z_0}{Z+Z_0}.
\]
The distinct contacts with the vertical line are the roots of \(p\). The marks at infinity in \(Z\) are the roots of \(p-u^2M^2\). The graph point \(\eta=\infty\) is marked over the pole. All marks are real as above, so these two disjoint triples are real counting multiplicities. Attach the vertical line with its finite contact smoothings first. Its marks split the graph circle into separate arcs, as in the equal-mean argument of 08-pure. The connected remaining exterior still attaches to all the marks with \(Z=\infty\) and the pole, so none of the former may be strictly between two roots of \(p\). But \(p-u^2M^2\) has three real roots. Two must lie strictly between the smallest and largest root of \(p\): its roots cannot lie below the smallest, and only one simple root lies above the largest by strict increase there. This is a contradiction.

Finally suppose \(m=1,\ k\ne0\). Then \(B=3+(3-j)\), so \(j=2\) or \(3\). The pole costs two branch orders without a real extremum, and infinity has one ordinary fold and one regular point. For \(j=2\) the canceled fiber has an ordinary fold and a regular point, with no other extrema available on the marked circle. For \(j=3\) at most one further extremum is available. There must be one, since an ordinary fold changes the real count by two and the count must return. Take all remaining folds simple, away from the marked fibers. Thus on the marked circle the real projection has two critical values, one at infinity and one finite, with the index-three pole locally monotone. The two intervals have one and three preimages respectively since the infinity fiber also has its regular point. The single-sheet interval contains the pole value, which has only one preimage and is not a fold.

For \(j=3\) the three canceled marks thus lie on the three distinct arms over the three-sheet interval. Starting from these marks toward infinity, two arms join at the fold at infinity, while the third reaches the unbranched infinity mark. Hence in traversing the circle from canceled mark to canceled mark, at least two different intervening arcs contain infinity marks. For \(j=2\) one canceled mark is the finite fold and the other is unbranched. Each of the two intervening arcs must contain an infinity mark. In fact every arm over the three-sheet interval issuing from the finite fold reaches infinity before it can reach the unbranched point over the same finite value.

In both cases now attach the connected vertical group first along all \(j\) marks of the canceled fiber. These are all attachments of this group to the truncated primitive piece. Each after the first has to split a circle by maximality. Thus the distinct intervening arcs are separated onto distinct circles, by the same successive-split argument as in 08-pure. The remaining connected exterior still attaches at both infinity marks. This is impossible by the preceding ordering, and excludes the final case of (1).

Subject to the local transfer arguments above, this rules out all nonzero scaled limits \(u\) when \(\mu_t\to0\), under the outer simplicity assumptions. It leaves the case in which only the first-scale coefficient \(\lambda\) survives.
