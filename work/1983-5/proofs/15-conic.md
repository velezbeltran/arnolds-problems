# [1983-5](../../../catalog/1983/1983-5.json) · Constant pole branch

Candidate supplement to [12-flat](../attempts/12-flat.md), with the notation of its final pole argument. This treats the case where the limiting reduced function at infinity is identically constant **and** the limiting vector $Z=\lim Z_j$ is nonzero. Then either $U+V_0 q_*=C$ identically, or $V=V_0(1+t)$ and $U+V_0q_*=C+bv^2$ for some real $b$. The residual count below excludes both families using the escape bounds of 12-flat. The case of a vertical stationary line is treated separately in 12-flat.

Write $q=q_*$ including its sign, $n=(s,v)=(1+t,v)$, $V=V_0s+\alpha v$, $p=(V_0,\alpha)$, $k=1+|p|^2$, $A=U+V_0q$. Thus $A(0)=C>0$ in the new coordinates. Put $D(n)=|n|^2+(p\cdot n)^2$ and $L(n)=\alpha s-V_0v$. For $n=rd$, $d=(x,y)$, the actual envelope satisfies
$$
 -kR_0=A^2+B^2/D(d),\qquad B=L(d)A+k y q.
$$
Indeed take the squared distance from $(q,0,-U)$ to the span of $(s,v,V)$ and resolve the two orthogonal components using the fixed normal $(-p,1)$ and its cross product with $(s,v,V)$. In this note the origin is the old pole.

By hypothesis we have an analytic arc of stationary points $n=\xi Z+O(\xi^2)$ of $R_0$ approaching zero, of value $-C^2/k$ by the pole expansion or completion of squares. Thus an irreducible real curve through zero occurs with multiplicity at least two in
$$
 D(n)(A^2-C^2)+(L(n) A+k v q)^2 .
$$
Indeed all first derivatives vanish on the arc, so any simple irreducible factor containing it would have infinitely many singular points. The initial quadratic is the square of a nonzero linear form by $Z\ne0$, so the curve is smooth at zero, contains a real arc and has degree at most three.

## Unbounded curves

On any unbounded real sequence of these points $A$ stays bounded and $v=O(1/|n|)$ by definiteness of $q$. Consequently $A(s,0)$ is constant, hence $C$.

A line must therefore be $v=0$, giving $\alpha=0$ by the value identity and $A_v(s,0)=0$ by stationarity. An irreducible conic cannot have such an unbounded branch. Indeed the coefficients of $s^2$ and $s$ vanish and the constant is zero, so $v$ divides it.

A real cubic always has unbounded real points by taking opposite signs on a sufficiently large circle. It would make the whole sextic a square by degree and its initial term. Write $B_*=L(n)A+k v q$. Since $D$ is irreducible, it divides one of the two differences of the square root with $\pm B_*$. Thus the sextic equals $(B_*+D T)^2$ for an affine $T$, and
$$
 A^2-C^2=T(2B_*+D T).
$$
Here $\alpha\ne0$, else the cubic vanishes identically along $v=0$. At $v=0$ the second factor cannot vanish identically since $2B_*=2\alpha Cs$ there. Thus $T=hv$. If $h=0$ then $A=C$ identically. Otherwise the linear terms force $A-C$ to be homogeneous quadratic. Comparing cubic terms forces the linear part of $q$ at the pole to vanish, impossible.

## Compact conics

Write the conic as $Z_2(n)+\ell(n)=0$ with $Z_2$ definite quadratic and $\ell$ nonzero linear. Substitute $r=-\ell(d)/Z_2(d)$, denoting the numerators of $A,B$ over $Z_2^2$ by $a,b$ respectively, homogeneous of degrees four and five. They satisfy
$$
 D a^2+b^2=C^2 D Z_2^4,\qquad
 D a A_r+b B_r=0 .
$$
Here the derivatives are taken before substitution and have denominator $Z_2$, with numerators of degrees three and four. If $a,b$ are coprime, $a$ divides the numerator of $B_r$, so $Z_2 B_r=c_0 a$, $D Z_2 A_r=-c_0 b$ with constant $c_0$. On $d=(1,0)$ we have $b=\alpha a$, $B_r=\alpha A_r$, $a\ne0$ by the first identity. This forces $c_0=0$ since $D+\alpha^2>0$. Thus also $q_r=0$ identically by the definition of $B$. In particular the conic has quadratic form proportional to the quadratic part of $q$, and $A_r=0$ forces the same proportionality on the quadratic part of $A$, allowing zero.

If instead $a,b$ have a common projective root, it must be a root of $Z_2$ since the two roots of $D$ are simple. There $y\ell\ne0$ and hence the degree-two parts of $A,q$ both vanish by the definition of $B$. Thus the same proportionalities hold by conjugation.

Normalize $Z_2$ to the quadratic part of $q$. Write the restrictions
$$
 A=C-\ell A_1/Z_2,\quad q=K-\ell q_1/Z_2,
 \quad B=B_0-\ell(L A_1+k y q_1)/Z_2,
 \qquad B_0=C L+k K y
$$
with linear $A_1,q_1$. At $\ell=0$ this forces $B_0=0$, so $B_0=h\ell$ for $h\ne0$. If $A_1=0$, the vanishing of $B$ forces $h Z_2=k y q_1$, impossible. Otherwise
$$
 (B Z_2)^2=D\ell A_1(2C Z_2-\ell A_1).
$$
Since $D$ is definite and $2C Z_2-\ell A_1$ cannot vanish identically by definiteness of $Z_2$, the latter factor is proportional to $D$. Thus $A_1=u\ell$ with $u\ne0$, and $BZ_2=t_0\ell(2C Z_2-u\ell^2)$ with $t_0=h/(2C)$. Comparing the displayed formulas for $B$ gives
$$
 u L\ell+k y q_1=t_0 u\ell^2 .
$$
At $d=(1,0)$ this forces $\alpha=0$, since $h\ell=\alpha C$ there. Then $\ell$ is proportional to $y$, and the last equation implies $q_1$ also proportional to $y$. This is impossible since $q_1$ is the original linear part of $q$ minus $\ell$, nonzero at $(1,0)$ by $K\ne0$.

## Residual count

In either surviving case, wherever $B=0,A=C$, the stationary lift has gate value $C/k>0$. Indeed when minimizing the sum of three squares, the residual vector there is exactly its fixed normal component. At $n=0$ there is at most one finite stationary point since the $X$ equation has nonzero coefficient of $w$ by $Z\ne0$. The stationary arc above gives a nonlinear algebraic curve in affine three-space. It cannot be a line since $w$ goes to infinity while $n$ approaches zero nontrivially.

No other real stationary point with nonpositive gate belongs to a complex stationary curve. To justify this, any such curve at $n\ne0$ would project locally to a plane curve since $D(n)>0$. It has constant critical value, so gives another repeated factor in the numerator after clearing denominators. We detail why this is impossible, including possible isolated real points on complex components.

If $A=C$ identically, a different value requires $B\ne0$ on a generic point and $B^2/D(d)$ constant nonzero. With variable ray $d$ the radial equation gives $q_r=0$, hence $r$ rational in direction. But $D(1,y)$ is not a rational square, impossible. With fixed ray, use the polynomial in $r$ directly. Constancy requires $y=0$ or $q_2(d)=q_1(d)=0$, where these are its homogeneous and linear terms. The latter cannot occur on any direction, and the former gives $B=\alpha C x$, with transverse derivative of $B/\sqrt D$ depending nontrivially on $q(r,0)$, unless $B=0$. Thus no other level supplies a stationary curve.

If $\alpha=0$ and $A=C+b v^2$, $b\ne0$, a different level has restriction after clearing denominators equal to a nonzero multiple of $s^2$ at $v=0$. Any real repeated linear factor with real points yields an unbounded line of constant value. This forces $v=0$ by the same growth argument as above. A real repeated irreducible conic must have zero $s^2$ coefficient by the restriction, hence has unbounded real points or consists of parallel complex lines with no real point. An unbounded real sequence again forces divisibility by $v$ if the curve passes through zero. Even if it misses zero, no such stationary sequence exists, since the $v$ derivative of
$$
 (C+bv^2)^2+v^2(kq-V_0 A)^2/D(n)
$$
divided by $v$ is strictly positive for large $|s|$ and $v=O(1/|s|)$. A repeated real cubic at a different level would yield unbounded real stationary points too. A nonreal repeated linear factor through a real point would also entail its conjugate, and the restriction to $v=0$ has degree only two, precluding this unless the factors are parallel to that axis, in which case they have no real point.

At the same value the remaining numerator after dividing out $v^2$ is
$$
 (kq-V_0 A)^2+D(n)(2b C+b^2v^2).
$$
It cannot have a repeated conic since its restriction to $v=0$ is
$(kK(s-1)^2-V_0 C)^2+2kb C s^2$, not a square. Indeed a difference of two quadratic squares equal to a nonzero multiple of $s^2$ would force both their sum and their difference to be monomials, impossible by the nonzero linear coefficient and degree two. The same excludes a repeated pair of conjugate lines. Real lines are excluded as above, and $v$ does not divide the remaining numerator.

These algebraic exclusions apply also to complex branches approaching $n=0$ at finite $w$. A branch lying wholly in $D=0$ would require $Q'=0$ along a complex isotropic line through zero. By conjugation this forces its linear term zero, contradicting $Z\ne0$. A vertical branch there was already excluded. A finite point on the closure of the first stationary arc still has positive gate by the polynomial identity along it.

Thus every bounded sequence of negative-gate points limits, on passing to subsequences, to isolated complex zeros of the stationary equations. Their total local intersection multiplicity is at most 21. Indeed the three cubics have a common nonlinear curve of degree at least two. For clarity homogenize, remove any common hypersurface factors (the remaining three equations then have degrees at most two if anything was removed, sufficient by the isolated-point bound). Otherwise two generic linear combinations cut out a curve of degree nine counted with multiplicities, of which at least two are spent on common components. Intersect the residual cycle with the third combination for at most $7\cdot3$ isolated points with multiplicity. At isolated points the removed components do not pass through the points, so these are ordinary local complete-intersection multiplicities. Conservation of local number proves the bound on bounded negative-gate sequences. In particular saturation needs at least three escaping negative-gate points, excluded by the escape argument of 12-flat.
