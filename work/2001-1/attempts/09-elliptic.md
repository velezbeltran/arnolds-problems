# [2001-1](../../../catalog/2001/2001-1.json) · Elliptic partition test for nine projected nodes

Candidate necessary conditions, 29 December 2026. Complement to the [rational partition calculation](09-resolvent.md). This does not exclude ten solitary points in general. The conditions apply without a Hessian representation, for example to the remaining nondivisible case of [08-double](08-double.md) regardless of projection ramification.

## Statement

Let a real irreducible sextic have only ten real points, all ordinary solitary nodes. Project from any one node. Use a coordinate $x$ along the lines through this node and homogeneous base coordinates $(y,w)$, so the sextic is
\[
 a x^4+c x^3+b x^2+d x+e=0
\]
with binary coefficients of degrees $2,3,4,5,6$ respectively. Normalize $a$ to be positive definite. No condition on the ramification or monodromy of the projection is needed. Define
\[
 I=b^2-3cd+12ae,\quad
 J=72abe+9cbd-27ad^2-27ec^2-2b^3,\quad
 \Delta=(4I^3-J^2)/27.
\]
Let $N$ be the real binary nonic whose nine roots are the projections of the other nodes, counted with repetitions. No multiplicity exceeds two.

* There are binary quadratics $P,C$ positive definite and cubics $Q,G$ such that $4P^3-27Q^2\ge0$ on the real circle and, for a suitable normalization of $N$,
\[
 \Delta=(4P^3-27Q^2)N^2,\qquad N=G^3-PGC^2+QC^3.
\]
* Set $H=C^2P-3G^2$. Then
\[
 H^2-C^2 I=9GN,\qquad H/C=\sqrt I\quad\text{at the roots of }N
\]
with first derivatives agreeing at double roots. Among all real quadratics $C_0$ and sextics $H_0$, the linear congruence $2IH_0+J C_0\equiv0\pmod N$ has exactly the one-dimensional space of solutions proportional to $(C,H)$. In particular the denominator in this interpolation must be definite. Any nonzero scaling of $N$ gives the same congruence.
* In an affine base chart with no root of $N$ at infinity, put
\[
 m_j=\sum_{N(\xi)=0}\operatorname{Res}_{y=\xi}
       \frac{-y^j J(y)}{2I(y)N(y)}\,dy,\qquad 0\le j\le3
\]
summing once per distinct root. Then $m_0 X^3+3m_1 X^2Y+3m_2 XY^2+m_3 Y^3$ has three distinct real projective roots. Equivalently the two rows $(m_i,m_{i+1},m_{i+2})$ for $i=0,1$ are independent with cross product the coefficients of a definite quadratic in ascending order.
* $I>0$ on the whole real circle. The binary Wronskian of $I,J$, proportional in an affine chart to $2IJ'-3I'J$, has degree eighteen homogeneously and only real roots. Each projection of multiplicity $r$ contributes $2r-1$ roots. Each intervening open arc contributes one simple root.

## Constructing the partition cubic, including singular cases

Work on the rational normalization with complex parameter $s$ and real involution $s\mapsto-1/\bar s$. This form follows by sending a conjugate pair to zero and infinity and rescaling, since the involution has no fixed points. Pull back the plane coordinates as binary sextics
\[
 [X:D F:D K],
\]
where $D$ cuts out the two preimages of the center and $F,K$ are coprime quartics. The pencil through the node has exactly that simple base divisor. The two values $[F:K]$ over $D=0$ are the two distinct nonreal tangent directions, precisely $a=0$. The real pencil can be scaled so that the quartics are fixed under coefficient conjugation followed by substitution $(s,t)\mapsto(-t,s)$. The transformed pair gives the same rational map, hence differs by a common unit-modulus scalar removable by scaling.

Let $s_i$ be the four roots of $wF-yK$, leading coefficient $h$ in the affine parameter. For the three pair partitions form
\[
 z_{ij}=h(s_i s_j+s_k s_l)-\tfrac13 [s^2](wF-yK).
\]
Their differences are $h$ times products of two root differences, and they sum to zero. In a determinant-one change of parameter the differences are unchanged by the fractional linear difference formula and transformation of $h$. Thus we can always use a local chart where $h\ne0$. The $z$ values have degree one under rescaling and regular symmetric functions. They are the roots of a cubic
\[
 z^3-Pz-Q=0.
\]
This model allows singular or reducible cubics. For a real base point in a simple fiber, conjugation permutes the roots in two antipodal pairs. All three $z$ values are real, by $h\prod s_i=\bar h$ and reality of the middle coefficient. Ordering $z_1<z_2<z_3$, the conjugate pairing is $z_2$. Indeed label the pairs $12,34$. Then
\[
 (z_{12}-z_{13})/(z_{12}-z_{14})
 =-\frac{|1+s_1\bar s_3|^2}{|s_1-s_3|^2}<0 .
\]
The only possible real ramification is two conjugate points of index two, since there are no real points on the normalization. There two $z$ values coincide while the third stays distinct. This proves $P>0$ and $4P^3-27Q^2\ge0$.

For the corresponding partition of quartic roots define
\[
 L=-a(x_i+x_j)(x_k+x_l)=a(x_i+x_j+c/(2a))^2-c^2/(4a).
\]
We claim $L=U+Gz-Cz^2$ with polynomial binary coefficients of degrees $4,3,2$. Interpolate on the three generic values of $z$. By symmetry the coefficients are rational, and their degrees follow by rescaling. To check regularity choose $w=1$ and a parameter chart with $h\ne0$. Then $x_i=X(s_i)/(D K)(s_i)$ and
\[
 h^6\prod (D K)(s_i)=\text{constant}\cdot a(y,1)
\]
by the resultant with $D$ and $K$ separately. The latter is constant and the former vanishes at the two distinct tangent values. Each $L$ is locally bounded because the product defining it has only terms with distinct indices. Moreover for $V=D K$, the polynomial
\[
 B(s,t)=(X(s)V(t)-X(t)V(s))/(s-t)
\]
is symmetric. Thus $(L_{12}-L_{13})/(z_{12}-z_{13})$ is a common regular factor $a/(h\prod V(s_i))$ times $B(s_1,s_4)B(s_2,s_3)$. The other such quotient with $13$ replaced by $14$ uses $B(s_1,s_3)B(s_2,s_4)$. Their difference contains the factors $s_1-s_2$ and $s_3-s_4$ by symmetry, so dividing again by $z_{13}-z_{14}$ leaves a bounded expression. This proves regularity of all interpolation coefficients, including at simultaneous collisions and poles. Interchange the base coordinates for the other chart. The coefficients are real by interpolation on simple real fibers.

The conjugate pairing has strictly largest $L$ on unramified real fibers. After centering the four roots by their mean, the conjugate pairing has real sum and each other pairing has purely imaginary sum. Equality would require zero sums for both pairings and hence coincident roots. At a node the gap is still strict, since a real doubled root with a conjugate nonreal pair or two distinct doubled real roots give this directly. No such node fiber can have additional ramification. At a smooth double nonreal pair the two largest $L$ coincide, both coming from the pairs joining opposite nonreal clusters. There remains a strict gap from the smallest value. For every simple fiber
\[
 L_i-L_j=(z_i-z_j)(G+Cz_k)
\]
gives $G+Cz_1<0<G+Cz_3$. At a real ramified fiber the inequalities persist weakly and equality in both is impossible since the three $L$ values are not all equal. Thus $C>0$ everywhere.

## The collision identities

The discriminant of the three $L$ values is the original quartic discriminant $\Delta$, since each difference is $a$ times a product of two differences of the $x_i$, up to sign. Taking the product in the last display gives the first claimed identity with $N=\prod_i(G+Cz_i)$. For real parameters at a node a coincidence requires $G+Cz_2=0$. At each real node one conjugate pair meets with first-order difference, by distinct tangents and absence of projection ramification. Two simultaneous nodes contribute two such factors, so the nonic is exhausted and has exactly the specified multiplicities.

Directly centering the three values gives
\[
 \sum L_i=-2b,\quad
 \sum (3L_i+2b)^2=6 I,\qquad
 \prod (3L_i+2b)=-J.
\]
For example the three values $L_i+b$ are $a(x_i x_j+x_k x_l)$ and have monic polynomial with coefficients $1,-b,cd-4ae,4abe-ad^2-c^2e$. These identities also give $I>0$ and $J=-2 I^{3/2}$ at the collisions, the latter since the repeated value is the smaller. Substituting the formula for $L$ gives
\[
 I=C^2P^2+3G^2P-9CGQ,
\]
which yields the identity for $H^2$. At a collision $H/C=C(P-3z_2^2)>0$ by the negative derivative of the cubic at its middle root. The squared identities give the asserted congruence including multiplicities, since $I,C$ are nonzero and the indicated signs fix the analytic square roots.

The forms $H,C$ have no common projective root even over the complex numbers. Otherwise also $G=0$ there, forcing a nonreal root of $N$. For a second solution the form $C H_0-C_0 H$ is divisible by $N$ and has degree at most eight, hence is zero. This proves uniqueness. In the affine chart reduce $-J C_0/(2I)$ modulo $N$ to a polynomial of degree at most eight. It has degree at most six exactly when its quotient by $N$ has vanishing coefficients of $1/y$ and $1/y^2$ at infinity. These are the two stated moment rows applied to $C_0$, by partial fractions. Hence the kernel is the line spanned by the definite $C$. The binary cubic of the moments is nonzero and killed by a definite differential operator (if $C=c_0+c_1y+c_2y^2$, the operator is $c_0\partial_X^2+c_1\partial_X\partial_Y+c_2\partial_Y^2$). A real linear change makes the operator the Laplacian, so the cubic is a nonzero real part of a complex multiple of $(X+iY)^3$ in those coordinates.

Finally the derivative of $J/I^{3/2}$ in any chosen affine chart is the Wronskian divided by $2 I^{5/2}$. Its value function has minimum $-2$ at each collision with contact order exactly twice the multiplicity in $N$, by the discriminant identity. Each arc between collisions contributes another stationary point. The resulting count exhausts degree eighteen.

## Scope

The moment test can be performed using only polynomial remainders, without factoring the nonic. For a projected candidate one can recover its monic nonic by taking the real roots of the discriminant where $J<0$, with halved multiplicities. The conditions concern quartic pencils from sextics. They have not yet been shown incompatible with the derivative equations of a general Hessian.

A consistency check on both symmetry classes of Robinson nodes is [09-elliptic.py](../experiments/09-elliptic.py). Run `python3 work/2001-1/experiments/09-elliptic.py`. It evaluates the moments directly with rational arithmetic, using derivatives at the three doubled projections in each pencil. In coordinates $(x,x+t,r x+1+4t)$ the resulting denominators are $1+8t+33t^2/2$ for $r=0$ and $1+7t+13t^2$ for $r=1$. The first differs from the tangent quadratic $1+8t+24t^2$, so replacing one definite form by the other would not be valid in general.
