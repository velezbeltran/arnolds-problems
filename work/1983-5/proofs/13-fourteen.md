# [1983-5](../../../catalog/1983/1983-5.json) · Fourteen maxima by splitting a hyperboloid

An independent construction for the [same sharp count](00-fourteen.md), with all eight off-axis orbits on the radially maximizing branch. The [component bound](15-higher.md) gives at most fourteen. All decimals below denote exact rationals.

Let $c=13.48$, $b=5.97$, $d=c^2+b^2$, $P(w)=1+2cw+dw^2$ and choose the unique cubic $A$ satisfying
$$
wA'-4A=U(w)=4.01+40.12w+19.79w^2-55.66w^3 .
$$
Take $0<\epsilon\le 10^{-12}$ and
$$
Q=z^2-x^2-y^2-1,\qquad
F=-Q^2+\epsilon\left[z^4 A(1/z)+\Re\left((x+iy)^3(z+c+ib)\right)\right].
$$
Here $z^4A(1/z)$ is expanded as a polynomial including at zero.

## Sign certificate on the two sheets

At $z\ne 0$, set $w=1/z$ and $(x+iy)/z=u e^{i\theta}$ with $u>0$. At each $w$, the three angular maxima of $F$ are nondegenerate since $P=|1+(c+ib)w|^2>0$. Their common value is
$$
 w^{-4}\left[-(1-u^2-w^2)^2+\epsilon(A(w)+u^3\sqrt P)\right].
$$
On $Q=0$, $u=u_0=\sqrt{1-w^2}$. The derivative of this constrained height is $\epsilon w^{-5}L$, with
$$
 L=U-B\sqrt{(1-w^2)/P},\qquad B=4+7cw+(3d-1)w^2-cw^3.
$$
At the ordered sample points
$$
 1000w=-1000,-500,-56,-43,0,80,300,800,1000
$$
the signs of $L$ alternate starting positive, with $|L|>10^{-3}$. The sample at zero is for the continuous numerator. Here is an exact check comparing $U$ after a shift by the desired margin with the nonnegative radical term.

~~~python
from fractions import Fraction as F
c,b = F(1348,100),F(597,100)
d = c*c+b*b
for j,i in enumerate((-1000,-500,-56,-43,0,80,300,800,1000)):
    w=F(i,1000)
    U=(401+4012*w+1979*w*w-5566*w**3)/100
    P=1+2*c*w+d*w*w
    B=4+7*c*w+(3*d-1)*w*w-c*w**3
    assert P>0 and B>0
    T=U-(-1)**j*F(1,1000)
    N=T*T*P-(1-w*w)*B*B
    assert (T>0 and N>0) if j%2==0 else (T<0 or N<0)
~~~

## Exact perturbation

For $0<|w|<1$ the positive radial critical point satisfies
$$
 u^2-a u-(1-w^2)=0,\qquad a=3\epsilon\sqrt P/4.
$$
It is a nondegenerate maximum in $u$, since the radial derivative is $-4uw^{-4}$ times this quadratic and $2u-a>0$. On this branch, the reduced derivative is $\epsilon w^{-5}L_\epsilon$ by partial differentiation in $w$ at fixed $u$, where
$$
 L_\epsilon=U+wu^3(c+dw)/\sqrt P-4u^3\sqrt P
             -3w^2u\sqrt P+(9/4)\epsilon u^2P .
$$
Indeed $1-u^2-w^2=-a u$. At $\epsilon=0$ the expression gives $L$. On $[-1,1]$ one has $\sqrt P\le16$, $|c+dw|/\sqrt P\le\sqrt d<15$ and $0\le u-u_0\le a\le12\epsilon$. Thus $u<2$ and $|u^3-u_0^3|\le144\epsilon$. Consequently $|L_\epsilon-L|<10^5\epsilon$ including both endpoints and zero by continuity. All eight open intervals in the certificate contain a critical value of the coordinate $w$, each giving three distinct critical points. Four intervals have a sign change of the reduced derivative from positive to negative, two on each sheet since $w^{-5}$ changes sign.

On the axis $x=y=0$ the axial derivative is $-4z(z^2-1)-\epsilon z^3 U(1/z)$, a cubic with signs $+,-,+,-$ at $-1,-0.9,0.9,1$. There are three simple roots, all within $|z|<1$. The transverse Hessian is $4(z^2-1)I$ with no axial mixed terms, giving two maxima and one index-two saddle.

## Exhaustion over the complex numbers

For complex coordinates $s=x+iy$, $t=x-iy$, the leading form is
$$
 -(z^2-st)^2+\epsilon\left[-1.0025z^4+z(s^3+t^3)/2\right].
$$
At $z=0$ its $s,t$ derivatives force $st=0$ and its $z$ derivative then rules out any projective gradient zero. At $z=1$, multiply the $s,t$ derivative equations by $s,t$ and subtract to get $s^3=t^3$. Both zero contradict vanishing of the form by Euler's identity. Write $s=\omega v$, $t=\omega^{-1}v$, $\omega^3=1$. The derivative along $v$ forces $v^2-1=3\epsilon v/4$, hence $v$ real with $|v|\le1+\epsilon$. The form divided by $\epsilon$ would then be $v^3-(9/16)\epsilon v^2-1.0025<0$, a contradiction. This also implies negative definiteness by continuity from $\epsilon=0$ off the cone, since a first contact of a negative form with zero on the unit sphere gives a gradient zero, and the perturbing term is strictly negative on the cone there.

The homogenized three cubics have no common point at infinity. Their intersection is finite as every positive-dimensional projective component meets the hyperplane at infinity. Bézout gives length 27, already attained by the distinct points counted above. All are Morse and each interval contains exactly one root of the reduced derivative. Hence four orbits are maxima, the other four are index-two saddles by the two negative angular and radial directions. With the axis this gives **14 maxima and 13 index-two saddles**. The sum of gradient indices is $-14+13=-1$ as for the inward radial field.

The discovery used interpolation of $U$ against the radical term followed by rounding and the rational tests above. No search data enter the proof.
