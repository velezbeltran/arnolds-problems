# [1983-5](../../../catalog/1983/1983-5.json) · Thirty-eight maxima of a quartic in four variables

29 December 2026. Candidate proof using the [coordinator's profile](00-profile.md) and the nested radial expansion of [12-quartic](../attempts/12-quartic.md). The new ingredient is a small linear tilt in the cubic angular coefficient. It produces an additional maximum at a diverging coordinate. For sufficiently small positive tilt, the family below has **38 real maxima, 37 real saddles of index three, and six nonreal simple critical points**. Thus it does not address full reality by itself. The unrestricted upper bound is 41 by [15-higher](15-higher.md).

## Data and quartic

Use the polynomials of [00-profile](00-profile.md), with exact decimal coefficients:
\[
 \begin{split}
 D_0&=x^2+1,\qquad A=x^2+1.866318x+1.742461,\\
 p&=-2x^2-1.866298x-1.878186,\qquad q=y^2+p,\\
 J'&=-8.000035x^3-16.796787x^2-17.663438x-6.744283,\qquad J(0)=0.
 \end{split}
\]
The planar rational function
\[
 H=J+3Aq-q^3/D_0
\]
has 23 real Morse critical points, twelve maxima and eleven saddles. This is the sole input needed from the profile proof.

Set \(\lambda=16/147,\ \delta=\lambda h^2\) for \(h>0\) small, and put
\[
 \begin{split}
 D&=x^2+(1+hy)^2,\quad Q=q+3D,\quad a=D/9+\delta Q,\\
 B&=-\tfrac{32}9\delta DQ-4\delta^2 Q^2
       +\tfrac92\delta^3(J+3Aq+9q^2+27Dq+27D^2).
 \end{split}
\]
In coordinates \(x,y,u,v\), write \(u+iv=r e^{i\theta}\) in the last plane and take
\[
 F=B+2(a-D)r^2+\tfrac83\{x(u^3-3uv^2)+(1+hy)(3u^2v-v^3)\}-r^4 .
\]
This is an ordinary real quartic. All scale limits below on compact neighborhoods of selected points are smooth with the requisite derivatives. Only positive changes of scale in the height are used.

## The bounded region

For \(r>0,\ D>0\) the three angular maxima have cubic contribution \((8/3)\sqrt D\,r^3\), with strictly negative second derivative. At them the radial derivative is \(4r(a-(r-\sqrt D)^2)\). The nonzero roots \(r_\pm=\sqrt D\pm\sqrt a\) when positive have strictly negative and positive radial curvature respectively, and the angular-radial mixed term vanishes. On the plus branch the reduced height is
\[
 B+f(a,D),\qquad f=a^2+2aD-D^2/3+(8/3)a\sqrt{aD}.
\]
Taylor expansion at \(D/9\) gives
\[
 f=\tfrac{32}9\delta DQ+4\delta^2Q^2-\tfrac92\delta^3 Q^3/D+O(\delta^4).
\]
Since \((Q^3-q^3)/D=9q^2+27Dq+27D^2\), the reduced height divided by \(9\delta^3/2\) tends to \(H\). Each of its 23 selected points yields three Morse points by persistence and the Schur complement. This gives **36 maxima and 33 saddles of index three**.

On \(u=v=0\), divide the height by \(32\delta/9\). Its limit is
\[
 -D_0(y^2+R(x)),\qquad R=p+3D_0=x^2-1.866298x+1.121814.
\]
The cubic \((D_0R)'\) has positive leading coefficient and discriminant between \(-281\) and \(-280\) by substitution. On \(y=0\) this gives one real simple maximum and a conjugate pair of simple stationary points. The other criticals satisfy \(x=\pm i,\ y^2=-R(x)\ne0\); all four are nondegenerate because the two vanishing factors have independent gradients. At the first three points \(D_0\ne0\), and the two transverse Hessian entries tend to \(-32D_0/9\). At the four intersections use \((D,Q)\) as complex analytic coordinates for small \(h\), since at \(h=0\) their Jacobian is invertible there. In these coordinates the stationary equations for the axis function \(B\) imply
\[
 Q=O(\delta^2),\qquad D=\tfrac{243}{64}\delta^2 A(x_*)+o(\delta^2),\qquad x_*=\pm i .
\]
Indeed \(B_D=0\) gives the first bound after division by \(\delta\), and \(B_Q=0\) then gives the second since the derivative of the last parenthesis with respect to \(Q\) at \(D=Q=0\) is \(3A(x_*)\). Here \(x\) is locally a smooth function of \(D,Q,h\), and at \(h=0\) is independent of \(Q\). Thus the transverse entry \(4(\delta Q-8D/9)\) is nonzero since \(A(\pm i)\ne0\). The mixed axis-transverse block vanishes identically on the axis. These points give **one more maximum and six nonreal simple points**.

## An escaping maximum

Put \(V=hy,\ t=1+V\), keeping \(x,u,v\) fixed. In the limit \(D=x^2+t^2,\ \delta Q\to\lambda V^2\); the term multiplied by \(\delta^3\) tends to zero. On the axis the limit is
\[
 B_*=-\tfrac{32}9\lambda V^2(x^2+t^2)-4\lambda^2 V^4.
\]
At \(x=0,\ V\ne0\) the critical equation becomes
\[
 (1+V)(1+2V)+\tfrac94\lambda V^2=0.
\]
The roots are \(-7/10,-7/11\). The \(V\) derivative is a positive multiple of this quadratic there since \(V<0\), giving negative and positive second derivative respectively. Both have strictly negative \(x\) curvature and zero mixed derivative. At both roots \(\lambda V^2<(8/9)t^2\), so the transverse entries are strictly negative. This supplies **one maximum and one saddle of index three**. Together with the bounded region it already proves the lower bound of 38.

## Remaining angular points and exhaustion

In the same escaping chart the lower radial branch gives three further points. Write \(b=\lambda V^2/D\) and \(s=1-\sqrt{1/9+b}\), so \(r_-=\sqrt D\,s\). We work near \(x=0,-1<V<0,\ 0<s<2/3\). The reduced limiting height is \(D^2 U(b)\), where direct substitution of \(b=(s-4/3)(s-2/3)\) gives
\[
 U=(s-4/3)^3(8/3-3s),\qquad U_b=-6(s-4/3)^2.
\]
Its derivative in \(D\) at fixed \(V\) is \(D(2U-bU_b)=(4/3)D(s-4/3)^3<0\). Thus at \(x=0\) the reduced \(x\) curvature is negative and the mixed derivative vanishes. Along \(x=0\) the derivative in \(V\) is
\[
 4t^3(s-4/3)^3\left(\tfrac23-3t(s-2/3)/V\right).
\]
It vanishes at \(s=20/177,\ V=-147/206\). The factor in parentheses has strictly positive derivative: \(s\) increases with \(V\) and the positive quantity \(t(s-2/3)/V\) has square \(\lambda(s-2/3)/(s-4/3)\), strictly decreasing in \(s\). This proves negative \(V\) curvature. With angular curvature negative and radial curvature positive we get **three saddles of index three**. They are separate from the two axis points and from the bounded chart.

The 81 simple points exhaust the four cubic gradient equations by Bézout. Even an additional point on an excess projective component would be impossible: perturb the four cubics independently, arbitrarily slightly, still vanishing at that fixed point and making their differentials independent there by local linear terms in a projective chart. The earlier 81 simple points persist in disjoint neighborhoods, contradicting the isolated-intersection bound.
