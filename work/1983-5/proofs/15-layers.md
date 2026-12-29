# [1983-5](../../../catalog/1983/1983-5.json) · An obstruction to a layered quintic

**29 December 2026. Candidate proof, restricted case.** Consider the degree-five polynomial
$$
 f_t(x,y)=\sum_{k=1}^5 t^{k^2} P_k(x,y)
$$
for $t>0$ sufficiently small and real homogeneous binary forms of degree $k$. Suppose the forms are square-free, adjacent pairs coprime, and their angular Wronskians, defined below, square-free. Then eight maxima are impossible in this construction. This does not bound general quintics more sharply than eight, and does not address singular layer limits. This is a negative test for one possible method of obtaining all-real examples. The question concerns isolated local maxima on p. 50, with the comment on p. 423.

## Layer counts

With $p_k(u)=P_k(1,u)$, set $(x,y)=t^{-2k-1}(r,ru)$. After removal of a common factor the leading terms are
$$
 r^kp_k(u)+r^{k+1}p_{k+1}(u).
$$
For $r\ne0$ the radial critical point is $r=-kp_k/((k+1)p_{k+1})$ and the reduced function is
$$
 F_k=C_k(-1)^k p_k^{k+1}/p_{k+1}^k,\qquad C_k=k^k/(k+1)^{k+1}.
$$
The angular equation away from zeros and poles is $W_k=(k+1)p_k'p_{k+1}-kp_k p_{k+1}'=0$, a binary form of degree $2k-1$. It has no roots at the zeros or poles. Other charts give the same critical points. The second radial derivative has sign opposite to $F_k$ by the radial equation, and the Schur complement is $F_k''$. The Morse points persist by implicit function, with distinct scales for distinct $k$. The total is sixteen over the complex numbers counted over the four scales, exhausting Bézout. The same argument for the truncation through $P_j$ exhausts $(j-1)^2$.

For a square-free leading form of degree $j$ with $r_j$ real projective roots the gradient index on a large circle is $1-r_j$. Indeed its radial and tangential components in the moving frame at infinity are $(jP_j,\partial_\theta P_j)$, which have winding $-r_j$ by counting crossings of the positive vertical axis at increasing zeros. If the circle has no roots the winding in that frame is zero. Thus eight maxima require $r_5=1$, all critical points real and no minima. Every truncation must then have no minima, all critical points real, and exactly $((j-1)^2+1-r_j)/2$ maxima. In particular $r_3=3$ because a cubic on the line through two distinct strict maxima cannot have both. The quadratic form $P_2$ need not be definite for this conclusion.

If $P_4$ is negative definite then $F_4<0$ everywhere defined, precluding further maxima. If positive definite the quartic truncation has a minimum by coercivity. If $r_4=4$, there are two negative arcs, at least one free of poles of $F_4$. A negative minimum between the arc endpoints is unavoidable. Thus $r_4=2$ and the only root of $P_5$ is on the negative arc for the same reason. Four quartic maxima and four further maxima are required. On the positive arc $F_4$ vanishes at both ends and four maxima force all seven roots of $W_4$ to lie there.

## Incompatibility of scales three and four

Choose projective coordinates and positive scaling such that $p_4=u(u^2+au+1)$, $-2<a<2$, the positive arc being $u>0$. Choose the sign of the coordinate frame so $p_5=\sum c_j u^j$ is positive there, in particular $c_0,c_5>0$. The alternating coefficients of $W_4$ imply
$$
 c_1<-10a c_0,\qquad 3c_2<6ac_1+15c_0.
$$
The reversed coefficients satisfy the same inequalities by inversion of $u$. For $a\ge1/2$ this forces $p_5(1)<0$. Thus $a<1/2$.

The preceding layer $F_3$ is negative where $p_4>0$. Two roots of $p_3$ there would force a negative minimum, hence at least two of its three roots lie in $u<0$. Put $v=-u>0$, $g=v^2-av+1$. If the three roots in this chart are $\lambda_i$, critical points of $F_3$ off the roots satisfy
$$
 z=\sum_i v/(v-\lambda_i)=q=\tfrac34(1+vg'/g).
$$
Indeed $4(z-q)$ is the logarithmic derivative of $F_3$ in $\log v$. Use dots for derivatives in $\log v$. We have
$$
16g^2\big(\dot q-(q-1)(2-q)\big)
 =5(v^4+1)-4a(v^3+v)+(22-4a^2)v^2>0
$$
by $-2<a<1/2$, pairing $v^4+1$ with the middle powers or using $v^4+v^2\ge2v^3$, $1+v^2\ge2v$. Also $1/2<q<5/2$, the first inequality equivalent to $7v^2-4av+1>0$, the second by inversion.

Between consecutive positive roots write $z=1+A-B+w$. Here $A$ sums $\lambda/(v-\lambda)$ over positive roots below $v$, $B$ sums $v/(\lambda-v)$ over positive roots above $v$, and $w=v/(v+t)$ if the third root is $-t<0$. With all three positive take $w=0$ or $1$ according as one or two roots lie below $v$. For three positive roots we have $\dot z<0$. When $\dot q\ge0$ the crossing is downward. If $\dot q<0$ then $0<a<1/2$ and $4v<a(v^2+1)$. By inversion take $v<1$, so $v<1/4$, $g>7/8$, $q<3/4$, and $|\dot q|<1/4$. Since at least one root is below $v$, $B\ge1-z>1/4$ at a crossing and $\dot z\le-B<-1/4$. With a negative third root, $A,B$ each have only one term. The difference $(z-1)(2-z)-\dot z$ is then $2(1-w)A+2wB+2AB\ge0$. In all cases each interior interval has at most one crossing.

Three positive roots give no exterior crossings since $z<0$ on the left and $z>3$ on the right. With two positive roots $r<s$ a left crossing requires $1/2<q<1$ and $v/(v+t)>q$, hence $t<v<r$ and $5v^2-av-1<0$, giving $v<1/2$. Right crossings analogously require $t>s$ by inversion, so both cannot occur. On the eligible left interval for $0\le a<1/2$, $z$ is strictly concave in $v$ while $q$ is convex since the numerator of $q''$ is proportional to $4-12v^2+6av+2av^3-2a^2>0$. For $-2<a<0$ instead $\ddot z<0$ since $v>t$, and
$$
 \ddot q=3v(1-v^2)(8v-a(v^2+av+1))/(4g^3)>0.
$$
Thus at most two crossings occur on the eligible exterior interval, giving at most one maximum.

This gives at most two maxima in layer three, whereas the cubic truncation has one maximum and the quartic four. The contradiction is confined to the stipulated construction.
