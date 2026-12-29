# [2001-1](../../../catalog/2001/2001-1.json) · The outer directional intervals

Candidate restriction in the bounded regime of [09-balanced](09-balanced.md). If \(a>0\), then \(|m|>2\) by [08-K](08-K.md). Reflect to \(m>2\). For any inner disk, I claim its optimizing direction in the limit must satisfy \(T<-1\).

## Ordering critical values

Use the notation \(U,D,E,p,q\) there. Put
\[
 R=T+1/T-m,\quad H=2T-(m-2T)/U,\qquad
 L=p^2-3(g+vH).
\]
On \(T>1\) both \(R,H\) strictly increase since \(H'=2TE/U^2\). The identities
\[
 p'=RH',\qquad L'=2H'(Rp-3v/2)
\]
follow. On either side of the zero \(d\) of \(R\), \(p\) is strictly convex in \(1/R\) by 09-balanced.

Suppose the optimizing direction lies on this ray. The bracketing argument there gives at least four roots of \(L\). In fact there are exactly four. If \(v>0\), on \(1<T<d\) the strictly convex difference \(p-3v/(2R)\) tends to positive infinity at both ends and has at most two zeros with multiplicity. On \(T>d\) it increases from negative infinity to positive infinity. For \(v<0\) the roles reverse, with the strictly decreasing difference on the first interval. Neither derivative count includes \(T=d\) since \(L'\ne0\) there. For \(v=0\), \(p\) has a single strict minimum, with nondegenerate second derivative there, giving the same bound directly unless \(g=0\), already excluded by 09-balanced.

Write the roots \(t_1\le t_2\le t_3\le t_4\). Define
\[
 x_i=p(t_i)/3,\qquad B_i=x_i^3-\frac{v^2}{4U(t_i)},\qquad
 r(T)=aT^2+2bT+k.
\]
Then the \(B_i\) have the same order as the \(x_i\). For \(v=0\) this is immediate. Otherwise \(3x_i^2=g+vH(t_i)\). For \(i<j\) with \(t_i<t_j\) we have
\[
           v=(x_i+x_j)\,\frac{p(t_j)-p(t_i)}{H(t_j)-H(t_i)}.
\]
If \(x_i<x_j\) then \(B_i<B_j\) directly. If \(x_i>x_j\) the quotient belongs to \((2-m,0)\), so \(|v|<(m-2)|x_i+x_j|\). Since
\[
 H-(2-m)/U=2T+2/(T+1)
\]
is strictly increasing,
\[
 \frac{v^2}4(1/U(t_i)-1/U(t_j))
 <\frac34 (x_i-x_j)(x_i+x_j)^2
 \le x_i^3-x_j^3 .
\]
This proves the ordering.

## Contradiction on the positive ray

The sign interpolation argument of 09-balanced applies with the sign of \(U\) reversed. It uses only the two bounding saddle clusters (here at 1 and infinity), the intervening definite pair, and exhaustion of four octic zeros. Consequently \(r+B\) is weakly nonpositive at the first and last roots and weakly nonnegative at the other two.

For \(v>0\), the two left critical points of \(L\) (possibly coincident) have \(p<0\) and bracket \(t_2\) by Rolle with multiplicities. Thus \(p(t_2)<0\), and \(g+vH(t_2)>0\). The zero of \(p\) to the right of \(d\) therefore has \(L<0\). From there to the right endpoint \(L\) has just one zero, the last, since only one critical point occurs on that half and it is a minimum with \(p>0\). So \(x_3<0,\ x_4>0\), and \(x_3\le x_1\) by monotonicity of \(g+vH\). Hence
\[
                     B_3\le B_1,\qquad B_3<B_4 .
\]
The signs contradict strict convexity of \(r\) if \(t_1<t_3\). When \(v<0\), reverse the order in this argument. The two critical points on the right have negative \(p\), the left zero of \(p\) has \(L<0\), and \(B_2\le B_4,\ B_2<B_1\), impossible if \(t_2<t_4\). For \(v=0,\ g>0\) the inner two roots have negative \(p\) and the outer two positive, also impossible.

For completeness suppose \(v>0,\ t_1=t_2=t_3=t_*\). Write \(B(T)=p^3/27-v^2/(4U)\). We have \(B'(t_*)<0\). Indeed at this critical point \(v=2x_* R\), \(x_*=p(t_*)/3\), so
\[
        B'=x_*^2 R(H'+2RT/U^2)<0,
\]
where the positive parenthesis follows by differentiating \(H+(m-2)/U\) and using \(R>2-m\). The angular invariant \(Q\) has nonnegative derivative here since the first two approaching octic roots have negative and positive \(Q\), respectively. Moreover
\[
 Q/U^3=27(r+B)-3pL,
\]
so \(r'(t_*)+B'(t_*)\ge0\) by \(Q(t_*)=L(t_*)=L'(t_*)=0\). This contradicts \(r(t_4)<r(t_*)\) and strict convexity. For \(v<0,\ t_2=t_3=t_4\) the derivative \(B'\) is positive, \(Q'\le0\) and \(r(t_1)<r(t_4)\), giving the reversed contradiction. Thus the positive ray is excluded.

## Both remaining intervals

**Candidate conclusion.** Under the outer hypotheses of 08-pure, no sequence of quintics tending to the normalized pure fourth power plus transverse quintic has eleven projective components. Continue the reductions of 08-wide, 09-balanced and 08-K. We have \(a\ne0,\ |m|\ne2\). If \(a>0\), the remaining ray after the preceding section and a further reflection has \(m<-2,\ T>1\). If \(a<0\), we have \(|m|<2,\ -1<T<1\). These are the two cases below. Use the angular estimates of 09-balanced through the sign interpolation step, with the corrected derivative \(L'=4E(Dp-3vT/2)/U^2\).

On either interval put
\[
 \sigma=\operatorname{sign}U=\operatorname{sign}a,\qquad
 D=T^2-mT+1,\quad E=T^3-3T+m,\quad U=T^2-1 .
\]
Then \(D>0\). There is exactly one root \(t_0\) of \(E\) inside and \(E'=3U\). Use \(p,q\) of 09-balanced and write
\[
 u=\frac{vT}{2D},\qquad L=p^2+3q,\qquad
 w=r-\frac{v^2}{4U},\qquad J=-2p^3-9pq+27w .
\]
These \(u,J\) are local notation. The angular invariants in the normalization there are \(P=U^2L,\ Q=U^3J\). Completing the spatial square of \(G_T\) in \(x\) gives the reduced function
\[
              h(T,y)=y^3-py^2-qy+w .
\]
We record the identities
\[
 p'=2DE/U^2,\quad p''U^3=2E^2+6D^2,\quad
 q'=-2p'u,\quad L'=2p'(p-3u).
\]
These follow by differentiation, using \(U^2=TE+D\).

### Two switches and an optimizer

The inner disk of 09-balanced supplies an optimizing point of \(G_T\) inside the disk, minimizing for \(\sigma=1\), maximizing for \(\sigma=-1\). Work on the actual smooth matrices as there. The optimization can equally be done after multiplying each \(G_T\) by any smooth positive function of \(x,y,T\) tending to 1 with all derivatives on compact sets and identically 1 outside a fixed compact set. Indeed the opposite boundary and interior signs persist. Large directions cannot optimize because their spatial Hessian is indefinite. Any limiting optimizer has the same stationarity and weak Hessian conditions as before, so its direction stays off \(\pm1\) and belongs to the prescribed interval after subselection. Moreover the direction is still in the image of the incidence sphere by the boundary sign argument.

By 09-balanced the limiting \(P\) has at least four zeros on this interval. There are at most four, since \(p-3u\) has at most two zeros counting multiplicity by strict second derivative of fixed sign in \(T/D\), and \(p'\) has only one simple zero. Thus, as in its sign interpolation proof, each side of the definite pair has one negative-discriminant switch and no mixed intervals. Each switch spends two simple real octic zeros. For clarity, each side needs a switch in a negative gap by saturation and the matching saddle clusters. This exhausts all four available roots. An even number of mixed pairs on either side is then necessary by parity. Each such pair must touch the unique negative switch by the deletion rule, and two flanking it cannot both be deleted at a loss of four changes. Thus the switches run from saddle to definite on the left, definite to saddle on the right.

If \(v=0\), the four roots require \(g\ge0\). The case \(g=0\) was excluded in 09-balanced. For \(g>0\) the outer two roots have \(p=\sigma\sqrt{3g}\) and the inner two \(p=-\sigma\sqrt{3g}\), since \(\sigma p\) has just one minimum and tends to positive infinity at both ends. At a root \(J=27r+p^3\). Thus \(\sigma r\) is negative at the two outer roots and positive at the inner roots, contradicting strict convexity. Henceforth \(v\ne0\).

Write \(t\) for a limiting optimizing direction. Between the two octic zeros of each switch take a minimum of the current \(L=P/U^2\), which is strictly negative there. Denote the limiting abscissae by \(c_-\le t\le c_+\). In either switch the current angular Wronskian has no zero. In the coordinate \(T\), \(2P Q'-3P'Q\) is negative in the left switch and positive in the right. Indeed at a zero of \(Q\) in a switch, \(P<0\), and the signs of \(Q\) run from negative to positive on the left and conversely on the right. Dividing by \(U^5\) gives \(2LJ'-3L'J\). Thus at the left minimum \(\sigma J'>0\) and at the right \(\sigma J'<0\). Passing to limits,
\[
 L(c_\pm)\le0,\quad L'(c_\pm)=0,\quad
 \sigma J'(c_-)\ge0,\quad \sigma J'(c_+)\le0 .
\]

### Exact Taylor inequality

Define
\[
 \phi=w'+p'u^2=r'+\frac{v^2T}{2D}.
\]
Then
\[
 h_T=\phi-p'(y-u)^2,\qquad
 J'/27=\phi-p'L/9\quad\text{at a critical point of } L.
\]
The latter uses \(p'=0\) or \(p=3u\). At the limiting optimizer write \(b_*=y-u(t)\). Spatial elimination is legitimate because \(U\ne0\). Stationarity and semidefiniteness give, with derivatives at \(t\),
\[
       \phi=p'b_*^2,\qquad
       \sigma\phi'\ \ge\ \sigma(p''b_*^2-2p'b_*u').
\]
Take \(c=c_-\) if \(t<t_0\), \(c=c_+\) if \(t>t_0\). For \(t=t_0\) take either one different from \(t\). There is such a choice since otherwise all four octic roots would coalesce there, whereas \(L'\) has order at most two there by \(u'=-vU/(2D^2)\ne0\).

Suppose first \(\delta=c-t\ne0\), and put \(\eta=\sigma\operatorname{sign}\delta\). Then \(\eta E(t)\ge0,\ \eta E(c)>0\), so the switch inequalities require \(\eta\phi(c)\le0\). Yet exact subtraction gives
\[
 \phi(c)=\phi(t)+\phi'(t)\delta+
          \frac{v^2\delta^2(E+U\delta)}{2D^2 D(c)}
\]
with unmarked letters evaluated at \(t\). Thus \(\eta\phi(c)\) is bounded below by \(\eta\) times
\[
        (p'+p''\delta)b_*^2-2p'u'b_*\delta
                    +\frac{v^2\delta^2(E+U\delta)}{2D^2D(c)} .
\]
This is strictly positive. Indeed the signed quadratic coefficient is positive by the formulas for \(p',p''\), and its product with the constant term minus the squared half-linear coefficient is \(v^2\delta^2/(2D^3D(c))\) times
\[
 D(p'+p''\delta)(E+U\delta)-p'E D(c)
       =4p'D^2\delta/U+6D^3\delta^2/U^2>0 .
\]
This is the desired contradiction.

### A switch coalescing with the optimizer

The only possibility left is \(c=t\ne t_0\). In particular \(p'\ne0\) there. We make an analytic choice of representatives around every limiting octic zero with \(U p'\ne0\) before optimizing, so a change of optimizer causes no issue.

After the limiting completion of the square the homogeneous family is
\[
             U X^2 z+y^3-p y^2 z-q y z^2+w z^3 .
\]
The point \((1,0,0)\) is a simple flex even if the affine cubic is singular. In the chart \(X=1\) the local graph of \(z\) starts with \(-y^3/U\), so its second derivative has a simple zero. The continued flex and its tangent are analytic in the local parameter and coefficients by the implicit function theorem. A projective transformation tending to the identity sends them to the displayed point and \(z=0\), for instance by subtracting the flex coordinate in \(y\) and the tangent line in \(z\). The restriction to \(z=0\) is now a nonzero multiple of \(y^3\). Scale the equation and the \(X\) coordinate by factors tending to 1 to recover the two leading coefficients. Completing the square in \(X\) and translating \(y\) lets us keep the exact coefficient \(-p\), so the actual reduced cubic is
\[
                 h_j=y^3-p y^2-q_j y+w_j,\qquad q_j\to q,\quad w_j\to w
\]
with convergence of all derivatives. The affine version differs from the transformed original by a positive multiplier tending smoothly to 1 on the fixed optimizer box, from the homogenizing coordinate and the scalar factor. Use exactly this multiplier in the optimization there, extending it to 1 by a smooth cutoff outside slightly larger boxes and directional neighborhoods. All limiting arguments above thus apply.

The new \(L_j,J_j\) from these coefficients correspond to the original angular invariants divided by \(U^2,U^3\), up to common positive weights of powers two and three by the transformation laws. Hence the Wronskian sign argument at a negative minimum of this new \(L_j\) is unchanged. The two octic roots bounding the minimum still converge to \(t\). Take \(c_j\) to be this minimum's abscissa and \(t_j\) the optimizing direction. Then \(\delta_j=c_j-t_j\to0\) with strict sign, since \(L_j(t_j)\ge0\) by spatial stationarity and the sphere lies after the left switch and before the right switch.

Define \(u_j=-q_j'/(2p')\), \(\phi_j=w_j'+p'u_j^2\). The formulas for the derivative in \(T\) and for \(J_j'\) at \(c_j\) hold exactly. At the optimizer put \(b_j=y_j-u_j(t_j)\). The absolute value of the spatial \(yy\) entry of the reduced Hessian there is \(2\sqrt{L_j(t_j)}\). This is at most \(C|\delta_j|\) by Taylor at the negative minimum and uniform second derivative bounds. The mixed entry is \(-2p'b_j\). Thus semidefiniteness strengthens the earlier inequality to
\[
 \sigma\phi_j'\ge \sigma(p''b_j^2-2p'b_j u_j')
                          +c_0 b_j^2/|\delta_j|
\]
with fixed \(c_0>0\), as \(p'\) stays away from zero. When the spatial entry vanishes the mixed entry vanishes too and the estimate still holds.

Set \(\eta=\sigma\operatorname{sign}\delta_j=\operatorname{sign}p'(t_j)\). Taylor expansion now gives, using \(\phi_j(t_j)=p'b_j^2\) and the limiting identity \(\phi''=2p'(u')^2\),
\[
  \eta\phi_j(c_j)\ \ge\
      |p'|(b_j-u_j'\delta_j)^2+(c_0-O(|\delta_j|))b_j^2
                                      +o(\delta_j^2).
\]
This is strictly positive since \(u'\ne0\). Yet the switch sign and \(L_j(c_j)<0\) require \(\eta\phi_j(c_j)<0\). This contradiction finishes the coalescing case.

The argument is conditional on the cited reductions and the angular tests. It does not address all leading forms, or arbitrary limits away from this pure fourth power configuration.
