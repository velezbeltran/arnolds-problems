# [1983-5](../../../catalog/1983/1983-5.json) · Universal cubic base for the outer recursion

**29 December 2026, candidate proof.** For each odd \(D\ge5\), consider the outer polynomial
\[
 F=\frac{y^{D-2}}{D-2}+\frac{y^{D-1}}{D}A(t)+\frac{y^D}{D}B(t),
 \qquad t=x/y.
\]
I give an explicit linear \(A\) and cubic \(B\) with two maxima and two saddles off the origin, serving as a seed for slot 14's outer recurrence. This leaves the inner polynomial to be constructed. Write
\[
 \delta=1/D,\quad \alpha=1-\delta,\quad s=11/12-2\delta,\quad
 b=10/s,\qquad a=(2+2\delta/s)/\alpha .
\]
Use
\[
 A=a+bt,\qquad B=1+2\delta/s+b(t+25t^2/8-5t^3/12).
\]
In coordinates \(z=1/y,t=x/y\), the partials are \(-z^{-D-1}r,\ \delta z^{-D}h\), with
\[
 r=z^2+\alpha Az+B,\qquad h=zA'+B'.
\]
These vanish at \((t,z)=(0,-1),(1,-6)\). At a critical point the negative Hessian times \(z^{D+1}\) has entries
\[
 U=2z+\alpha A,\quad V=-\delta z A',\quad
 W=-\delta z(zA''+B'').
\]
For those two points \(U\) is respectively \(2\delta/s,\ (5/6+12\delta)/s\). The determinants divided by \(\delta\) are \(25\delta/s^2,\ (375/2-900\delta)/s^2\). Both are positive since \(0<\delta\le1/5\).

Eliminate \(z\) by \(z=-B'/b\); the quartic
\[
 N=B'^2-\alpha A b B'+b^2 B
\]
satisfies \(r=N/b^2\) on this branch. At each critical point the determinant above divided by \(\delta\) is \(zN'/b\) by differentiating \(r\) along \(h=0\). Thus 0 and 1 are downward crossings of \(N\). Also \(B'>0\) on \([0,1]\), and at its first positive zero \(t_*>1\) we have \(N=b^2B>0\). Consequently the quartic has a further root in each of \((0,1),(1,t_*)\). Both are simple ascending crossings with \(z<0\), yielding saddles. The cubic \(B\) itself has exactly one real root, simple: its local maximum is positive as just seen, and its local minimum exceeds zero as well. For the last claim its negative stationary point lies in \((-.16,-.15)\). On this interval \(t+25t^2/8-5t^3/12\ge -2/25\) by the quadratic minimum. Thus \(sB\ge 11/12-4/5>0\). The leading coefficient is negative as needed for the next step.

## Matching linear seed on the second layer

Given the same cubic \(B\), let \(\beta=1+1/D\). Both signs of the final term admit an affine \(C\) giving two off-axis Morse maxima of
\[
 G=y^D(B(t)+y C(t)\pm y^2/\bigl(1+2/D\bigr)),\quad t=x/y .
\]
In fact, reflecting \(y\) reduces the minus case to the plus case with \(\widetilde B(t)=-B(-t)\) and \(\widetilde C(t)=C(-t)\). Hence assume the plus case and that \(B\) is any cubic of leading coefficient \(-c<0\) with a positive local maximum or negative local minimum, say at \(t_*\). Both cubics above satisfy this hypothesis.

Use \(C(t)=a+bt,\ b=-\sqrt M\) with \(M\) sufficiently large. The radial and angular stationary equations are \(r=y^2+\beta Cy+B=0,\ h=by+B'=0\). On \(h=0\) they reduce, away from \(B'=0\), to
\[
 y=-B'/b,\quad M r=B'(R-\beta b a),\qquad
 R=B'+M(B/B'-\beta t).
\]
At such a root the radial second derivative has sign of \(2y+\beta C=(MB-B'^2)/(bB')\). The Hessian determinant has sign of \(R'\), since the two rows are \(D y^{D-1}\nabla r,\ y^D\nabla h\) in coordinates \(y,t\), and the Jacobian determinant of \(r,h\) equals \(-b\) times the derivative of \(r\) along \(h=0\).

Set \(t_1=-M/(6c)\), and choose \(a\) by \(\beta b a=R(t_1)\). Then
\[
 R(t_1)\sim M^2(6\beta-5)/(36c),\quad
 MB(t_1)/B'(t_1)^2\to2/3,\quad
 R'(t_1)=B''(t_1)(1-MB/B'^2)(t_1)-M/D
 \sim M(1/3-1/D).
\]
Thus \(t_1\) gives a maximum. At \(t=t_*-v/M\), the rescaled \(R/M^2\) tends smoothly for \(v>0\) to \(-B(t_*)/(v B''(t_*))\), a positive strictly decreasing reciprocal. Consequently for large \(M\) another simple crossing with \(R'>0\) occurs at such a point, with \(v\) near a fixed positive constant. Here \(B'\) and \(B\) have the same sign and \(MB\) dominates \(B'^2\), so the radial sign is again negative. This proves the seed claim.

## Four maxima on a merged pair of transitions

This is an independent verification of the local middle model suggested by slot 11. Set \(n=2j+3,\ j\ge1\) odd, \(k=j+2=(n+1)/2\). In coordinates \(r=-x,\ s=y/x\), take
\[
 G=r^n(p+M r A+r^2 B),\quad
 p=(1+s/e)^2+\epsilon s^2,\quad A=s^k(1+s),\quad
 B=s^n q,\quad q=(1-s)^2+\epsilon s^2.
\]
Here \(e>0\) is small, then \(\epsilon>0\) sufficiently small, then \(M\) sufficiently large. The claim is four Morse maxima at \(rs\ne0\). In the reciprocal coordinates \(y,t=x/y\), this is
\[
 y^n\left[-t^{n-2}\big((1+t/e)^2+\epsilon\big)
      +My t^{j+1}(1+t)-y^2\big((1-t)^2+\epsilon\big)\right].
\]
Thus both perturbed quadratic factors can be normalized to constant term one by positive scalings of \(y,G\).

First let \(r=M w\), dividing by \(M^{n+2}\). The limit \(w^{n+1}(A+w B)\) at \(w=-(n+1)A/((n+2)B)\) has negative radial second derivative wherever \(A>0\). The restricted value is a positive constant times
\[
 H=\frac{A^{n+2}}{B^{n+1}}=s^{-K}(1+s)^{n+2}q^{-n-1},
 \qquad K=n(n+1)-k(n+2)>0 .
\]
On \(s<-1\) this is positive, tending to zero at both ends, so has a maximum. On \(s>0\) it diverges at zero, is bounded at \(1/2\), becomes very large at \(1\) and is bounded at \(2\), yielding a trough and another maximum. All three stationary points are simple since \(s(1+s)q H'/H\) has degree at most three. Both maxima give Morse maxima by the negative radial derivative test and the Schur complement.

Next take \(r=w/M\), multiplying by \(M^n\). The limit \(w^n(p+wA)\) at \(w=-np/((n+1)A)\) has negative radial second derivative for \(-1<s<0\), where \(A<0\). Its restricted value is a positive constant times \(p^{n+1}/|A|^n\). With \(\epsilon=0\), put \(s=-v,\ e<v<1\). The derivative of the logarithm with respect to \(\log v\) equals
\[
 2(n+1)v/(v-e)-nk+nv/(1-v).
\]
It is positive at both ends and negative at \(\sqrt e\) for small \(e\), as \(2(n+1)<nk\). Its numerator has degree at most two, so the first crossing is a simple maximum, which persists for small positive \(\epsilon\). This gives a third Morse maximum.

Finally put \(s=M^{-2}v,\ r=M^n w\), dividing by \(M^{n^2}\). The limit is \(w^n(1+w v^k+w^2 v^n)\). Its angular stationary branch \(w=-k/(n v^{k-1})\) at \(v>0\) has angular second derivative \(w^{n+1}k(k-n)v^{k-2}<0\). The restricted derivative in \(v\) is
\[
 w'(v) w^{n-1}(n-k^2(n-2)v/n^2),
\]
with a simple positive-to-negative crossing. This is another Morse maximum. All four maxima transfer by smooth convergence, and the three radial scales separate them.

The calculation does not assume that the reciprocal transition at \(t\to0\) is a maximum. In fact its corresponding limit \(u^n(-t^{n-2}+u t^{j+1}-u^2)\) gives a saddle for positive \(t\), by the same test applied to \(u=(n-2)t^j/(j+1)\).

## Matching the last two centers without uniform estimates

Here is my check of the parameter order for slot 11's grouped continuation. It suffices to use strict interior comparisons on compact sets because the final polynomial can be made Morse by a generic perturbation. In particular take strict local maxima of a radial profile, enclose each in a compact small box on which the center value exceeds the boundary values, then preserve the finitely many positive margins. Throughout use coordinates with nonzero radius.

Let \(j\ge1\) be odd, \(\lambda=2j+1\), \(D\ge\lambda+4\) odd. Suppose the degree-\(\lambda\) angular polynomial of the previous group has leading term \(-t^\lambda\). Consider the two new pairs at a scale separated from it, giving in scaled coordinates
\[
 B=-s^\lambda P(s),\quad
 P=(1+s)^2+\delta s^2+(1+\delta)s^2(2s/L+(1+\rho)s^2/L^2).
\]
The first pair is near \(-1\) and the second near \(-L\). Take the dual expression
\[
 y^D(B+h y C-y^2),\qquad C=s^{j+1}(1+s/c).
\]
For all sufficiently small fixed \(\delta,\rho>0\), then sufficiently large \(L\), then sufficiently small positive \(c\), then sufficiently large \(h\), there are four strict interior peak comparisons.

1. On \(s<-c\), use \(y=w/h\), multiply by \(h^D\), and take the limit. Optimizing \(w^D(B+w C)\) at \(w=-DB/((D+1)C)\) gives positive multiples of \(B^{D+1}/|C|^D\) where \(B\ne0\). Remove the factor \(c^D\) and take \(c\to0\) to get \( |s|^{\lambda(D+1)-D(j+2)} P^{D+1}\). At \(s=-v\) with \(0<v<1\), this tends as \(L\to\infty\), then \(\delta\to0\), to \(v^{\lambda(D+1)-D(j+2)}(1-v)^{2D+2}\). At \(s=-Lv\), removing the constant \((1+\delta)^{D+1} L^{(\lambda+2)(D+1)-D(j+2)}\), it tends as \(L\to\infty\), then \(\rho\to0\), to \(v^{(\lambda+2)(D+1)-D(j+2)}(1-v)^{2D+2}\). Both exponents of \(v\) are positive, the smaller being \(D(j-1)+\lambda\). These limits each give a strict peak on a fixed compact subinterval of \((0,1)\), hence two peaks in disjoint regions, in the indicated order of parameter choices.
2. On \(-c<s<0\) use \(y=h w\), dividing by \(h^{D+2}\). The limit \(w^{D+1}(C-w)\) peaks radially at \(w=(D+1)C/(D+2)\), positively with zero endpoint heights. This is a third peak.
3. Put \(s=h^2 v,\ y=h^{\lambda+4}w\). Divide by \(h^{(\lambda+4)(D+2)}\). The limit is
\[
 w^D(-K v^{2j+5}+w v^{j+2}/c-w^2),\qquad K=(1+\delta)(1+\rho)/L^2 .
\]
Its positive region in \(v,w>0\) is nonempty and bounded, since \(0<v<1/(4Kc^2)\) and \(w<v^{j+2}/c\). A positive level below its maximum thus encloses a fourth interior peak away from the axes.

For the passage back to the old angular chart put \(s=t/U\), add \(-t^\lambda(P(t/U)-1)\) to the previous \(B\) and add \(hU^{\lambda/2} C(t/U)\) to the previous dual coefficient of degree at most \(j\). Both additions vanish on old compact sets as \(U\to\infty\). With \(t=Us,\ y=U^{\lambda/2}w\) the displayed new dual expression is recovered after dividing by \(U^{\lambda(D+2)/2}\). Thus \(U\) can be chosen last. Fixed positive changes in the coefficient of \(y^2\) are absorbed by scaling \(y\) and the free middle coefficient.

## Explicit reciprocal overlap with multiplicative pairs

The previous check also works with \(P=((1+s)^2+\delta s^2)((1+s/L)^2+\rho s^2/L^2)\), since the two scaled limits are unchanged. Here is an algebraic way to match the stages using such factors. It checks the transition order independently of the number of stages. Constants on the two outside terms of a three-term model may be prescribed in magnitude by positive rescalings of radius and amplitude, adjusting its middle coefficient accordingly.

Use \(n=2j+3\) as in the merged calculation, and write its normalized middle model as
\[
 y^n[-t^{n-2}P(t)+yH(t)-y^2 Q(t)],
\]
where \(P(0)=Q(0)=1\), the quadratic leading coefficients are \(a,b>0\), respectively, and \(H=t^{j+1}(h_0+h_1 t)\). The reciprocal calculation gives \(P\) with a nearly double negative root and \(Q\) with a nearly double positive root, in the sense of two nearly coincident conjugate roots. Use \(s=-1/t,\ X=-x\), so \(y=Xs\). Suppose the following data have been constructed.

* A previous dual stage \(w^n[B_0(v)+w C_0(v)-w^2]\) with \(\deg B_0=n-2\) and leading coefficient \(-1\), \(\deg C_0\le j\).
* A new first stage \(z^n[a+z A_1(u)+z^2 B_1(u)]\), where \(\deg B_1=n\) with leading coefficient \(-b\), \(\deg A_1\le j+1\). This first stage stops one pair short of its final degree \(n+2\).

Introduce positive \(\ell,m\) tending to zero and use in the \(y,t\) expression the replacements
\[
 \begin{aligned}
 -t^{n-2}P&\longmapsto \ell^{n-2}B_0(t/\ell)P,\\
 H&\longmapsto H+\ell^{(n-2)/2} C_0(t/\ell)
       +s^{-(n+1)}m^{n/2}A_1(s/m),\\
 -Q&\longmapsto -Q\cdot\frac{m^n B_1(s/m)}{-b s^n}.
 \end{aligned}
\]
All are polynomials in \(t\) within their angular degree budgets. The last fraction has constant term one in \(t\). On the fixed chart away from \(t=0\) these perturbations vanish. On \(t=\ell v,\ y=\ell^{(n-2)/2}w\) the first stage in the bullet list returns after dividing by the common positive factor \(\ell^{(n-2)(n+2)/2}\). Indeed \(H\) has order \(j+1>(n-2)/2\), and the reciprocal addition to it starts at degree \(j+3\) in \(t\).

In reciprocal coordinates the first coefficient equals \(s^n\ell^{n-2}B_0(-1/(\ell s))P(-1/s)\), with constant term \(a\). The last coefficient equals \(m^n B_1(s/m)s^2 Q(-1/s)/b\). The middle coefficient is \(m^{n/2}A_1(s/m)\) plus terms starting at \(s^{j+2}\), with bounded coefficients. Thus \(s=mu,\ X=m^{-n/2}z\) recovers the second stage in the bullet list after multiplication by \(m^{n^2/2}\). All these limits hold on compact sets jointly in \(\ell,m\) for fixed old data. Angular separation of the two inserted charts and the fixed chart is automatic, even at zero angular coordinate in either inserted chart. The new leading angular polynomial is exactly the multiplicative extension by \(s^2Q(-1/s)/b\) with a negative center.

There is a further order check when the second bullet itself uses a compressed group. Write \(d=1/U\), and suppose
\[
 B_1=d^{n-2}B_2(u/d)P_1(u),\qquad
 A_1=d^{(n-2)/2}A_2(u/d)+\eta u^{j+1},
\]
with \(P_1(0)=1\), \(\deg B_2=n-2,\ \deg A_2\le j\), and fixed data normalized for the stated \(a,b\). At \(s=mu\) the bounded coefficients of \(B_1,A_1\) converge as \(d\to0\), yielding the new single-pair model. The old model is seen at
\(s=md\,v,\ X=m^{-n/2}d^{-(n-2)/2}z\). In the bracket after removing \(X^n\), the extra middle term coming from \(H\) and \(C_0\) is \(O(m^{1/2}d^{3/2})\), and that from \(\eta\) is \(O(d^{1/2})\) on compact sets. The two outside terms give \(a\) and \(z^2 B_2(v)\) in the limit. Thus \(d\) may be taken sufficiently small after \(m\) has set the separation of the two newest centers, exactly as required in the grouped dual construction.
