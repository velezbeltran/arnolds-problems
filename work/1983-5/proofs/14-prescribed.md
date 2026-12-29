# [1983-5](../../../catalog/1983/1983-5.json) · A forbidden neighborhood of a leading form

29 December 2026. Candidate proof for prescribed leading terms, independent of the flexible-leading-form results. In degree five there is a neighborhood of $H=x(x^2+y^2)^2$ in the space of leading forms such that every quintic with leading form in this neighborhood has at most seven strict local maxima. In particular the unrestricted sharp count eight is impossible even with simple leading forms in this neighborhood. This is a proposed obstruction, not a claim about prior work.

First, for the exact degree $2k+1$ form $H=x(x^2+y^2)^k$, $k\ge2$, the maximum is at most $2k^2-k+1$, and $(2k)^2$ distinct affine critical points are impossible. Indeed each circular point at complex infinity consumes at least $k-1$ intersections of the homogenized partial derivatives. The local quotient by the two partials maps onto the quotient obtained by additionally imposing the line at infinity. The latter has length $k-1$ from the common order of the binary partials. A common component is excluded for a generic linear perturbation since a generic gradient fiber is finite or empty, and it precludes the full simple count in any case. The large-circle index is zero because the leading form has one simple real direction and no other real direction. Thus for Morse perturbations twice the total extrema count is at most $4k^2-2(k-1)$. Strict maxima pass to such perturbations by disjoint closed disks.

## Normalization of a putative sequence

Assume eight strict maxima occur along a sequence with leading forms tending to the stated quintic $H$. Arbitrarily small generic perturbations retain the maxima in disjoint disks, make the leading forms simple and the critical points Morse, and preserve convergence. By the planar index formula and Bézout there are then exactly eight maxima and eight saddles and no minima. Each polynomial is translated so its degree-four coefficient vector is orthogonal in a fixed monomial inner product to the span of the two partials of its leading form. This is possible since translation changes degree four by exactly such a linear combination. The span has dimension two even in the limit. Remove constants and use $f(x,y)\mapsto L^{-5}f(Lx,Ly)$ to make the largest norm of the homogeneous parts of degrees one to four equal to one. They cannot all vanish. Pass to a convergent subsequence with limit $f\ne H$.

All real critical points stay in a fixed compact disk because the leading gradient is bounded away from zero on the unit circle, uniformly. We will use the following elementary stability observation also after rescaling. For a limiting polynomial with isolated complex gradient zeros in a compact ball and no zeros on the boundary, nearby complexified gradients have the same sum of local real mapping degrees inside the ball. This is homotopy invariance of Brouwer degree in four real dimensions. Each transverse complex zero contributes $+1$ by the squared absolute Jacobian determinant. The limiting degree can be evaluated by a small generic constant perturbation of the gradient. For a limit of degree four with coprime partials this gives at most nine by Bézout. For a quintic with the particular leading form $H$ and coprime partials it gives at most fourteen by the two circular points. One can enlarge the ball slightly to avoid boundary zeros when the limit has finitely many complex zeros. This excludes coprime partials in our quintic limit.

Write $R=x^2+y^2$. A common real factor of the partials has top homogeneous part dividing $R$, their leading gcd. Thus it is a real quadratic $g$ with top part $R$. It is either irreducible over the complex numbers or a pair of distinct conjugate lines. On each component of $g=0$ the polynomial is constant since its gradient vanishes. If there are two lines the constants agree at their intersection. Consequently $g^2$ divides $f$ after subtraction of a constant, by differentiation at smooth points of each reduced factor. After a fixed translation to the center and removal of constants,
$$
 f=(x+a)(R-b)^2 .
$$
The case $a=b=0$ is impossible even after translation: a translate of $H$ has degree-four part in the excluded span, so orthogonality forces zero translation and then no lower terms.

## Reductions at the limiting circle

The residual gradient after division by $R-b$ is
$$
 (5x^2+4ax+y^2-b,\ 4(x+a)y).
$$
These are coprime quadratics. If $b<0$ all real limit critical points are off the circle and hence account for at most four nearby simple points by the same degree argument in small complex balls, using the residual quadratics to evaluate the degree there.

If $b=0$ then $a\ne0$. For $a>0$ the origin is a strict minimum, impossible by compact persistence. For $a<0$ the only other real critical point is the simple saddle $(-4a/5,0)$, so fifteen points must tend to the origin. Center the approximants further by translations tending to zero so that their cubic terms are orthogonal to the two partials of $aR^2$. Such translations follow by the implicit function theorem since the derivative of these two equations is the nonsingular Gram matrix at the limit. For degrees $i=1,2,3$ let $c_i$ be the corresponding coefficient norms. Set $r=\max_i c_i^{1/(4-i)}>0$, positivity following from the Morse condition. Rescale by $r^{-4}f_j(rx,ry)$ after removing constants. Along a subsequence this converges to a quartic with leading term $aR^2$ and some nonzero lower term. All fifteen points stay bounded on this scale. Otherwise at distances $s\to0$ with $s/r\to\infty$ the original gradient divided by $s^3$ is asymptotic on the unit circle to that of $aR^2$, which never vanishes. Coprime limiting partials allow only nine points. A common factor gives $a(R-b')^2$ up to translation and a constant by the same factor argument. The cubic orthogonality precludes translation and $b'=0$ is excluded by normalization. For positive $b'$ the center is a strict minimum, and for negative $b'$ the center is the sole real critical point and simple. Both contradict the fifteen points with no minima.

For $b>0$ use positive dilations and positive rescaling to set $b=1$. Off the circle, the axis roots of $5x^2+4ax-1$ are the only possible real critical points. At these roots the Hessian is diagonal, with entries $(x^2-1)(10x+4a)$ and $4(x+a)(x^2-1)=-16x(x+a)^2$. For $a<1$ the negative root is in $(-1,0)$ and gives a strict minimum. For $a>1$ the normal Hessian along the entire circle is positive, ruling out nearby maxima there, and the two axis roots are simple. Thus $a=1$ is necessary. Then the root $x=1/5$ gives just one maximum, and the normal Hessian along the circle is positive except at $(-1,0)$. At least seven maxima must therefore concentrate at this last point.

## The tangent point

Put $s=x+1,\ t=y$. The limiting polynomial is $s(-2s+s^2+t^2)^2$. In a fixed small complex bidisk the $s$ derivative of each approximant factors analytically as
$$
 U(s,t)((s-b(t))^2-P(t))
$$
with $U$ positive on the real bidisk, $U(0,0)\to12$, and all factors converging analytically. Indeed at $t=0$ in the limit the two roots near zero are separated from the other two roots. Factoring into monic quadratics after taking out the leading coefficient is analytic by the implicit function theorem for coprime factors. The first nearby roots in the limit are $t^2/6+O(t^4)$ and $t^2/2+O(t^4)$, so the limiting $P$ starts with $t^4/36$. Translate $t$ by a quantity tending to zero to make $P'''(0)=0$, using the nonzero limiting fourth derivative. All identities below refer to the centered factors.

For $P>0$ the two branch values at $s=b(t)\mp\sqrt{P(t)}$ are respectively
$$
 E(t)\ \pm\ V(t)P(t)^{3/2}
$$
with analytic $E,V$ converging on a fixed smaller disk and $V(0)\to8$. The average is analytic by Taylor expansion in the centered variable and the half-difference follows by integrating the factored derivative. Explicitly $V=\tfrac12\int_{-1}^1(1-u^2)U(b+u\sqrt P,t)\,du$. The limiting lower value is identically zero, attained on the circle, so the limiting $E$ starts with $t^6/27$. The plus value has negative transverse second derivative and contains every possible Morse maximum. Its derivative is
$$
 A+\sqrt{P}\,B,\qquad A=E',\quad B=V'P+\tfrac32 VP'.
$$

Let $p_i,a_i$ denote Taylor coefficients of $P,A$ at zero. Set
$$
 r=\max\big(\{|p_i|^{1/(4-i)}:0\le i<4\}
 \cup\{|a_i|^{1/(5-i)}:0\le i<5\}\big).
$$
Then $r\to0$ and $r>0$: otherwise $P=P'=E'=0$ at zero would give a critical point with zero $ss$ and $st$ entries. Under $t=rv$ one has along a subsequence, locally uniformly in complex $v$,
$$
 r^{-4}P(rv)\to Q,\quad r^{-5}A(rv)\to K,\quad r^{-3}B(rv)\to12Q'.
$$
Here $Q$ is quartic with leading coefficient $1/36$ and no cubic term, $K$ quintic with leading coefficient $2/9$, and at least one coefficient below the leading terms has absolute value one. All seven maxima stay bounded on this scale. Otherwise for $t\to0$ with $|t|/r\to\infty$ the plus derivative divided by $t^5$ tends to $4/9$ by the same Taylor expansion.

On a fixed small real interval $P^{(4)}>0$, so $P$ has at most four zeros counted with multiplicity. The set $P>0$ has at most three intervals, since separating two positive intervals requires at least two zeros counted with multiplicity. The seven maxima have distinct ordinates because the negative transverse branch is unique. On the same positive interval two successive maxima require a further derivative zero between them. Thus the analytic function $A^2-PB^2$ has at least eleven distinct real zeros on the bounded rescaled interval. Dividing by $r^{10}$ gives limit $K^2-144Q(Q')^2$, of degree at most ten. By Rouché's theorem on a sufficiently large circle this limit must vanish identically.

Consequently $Q$ is a polynomial square (it is a rational square, hence a polynomial square by unique factorization). Write $Q=S^2$, $S=v^2/6+c$, using the missing cubic term. Comparison of leading terms gives $K=12SQ'=8(S^3)'$. The case $c=0$ violates the nonzero lower coefficient normalization. Subtract $E(0)$ and divide both branch heights by $r^6$. Where $S\ne0$ they converge smoothly on real compact intervals to
$$
 8(S^3\pm |S|^3)-8S(0)^3.
$$
If $c>0$, the plus branch is strictly convex on every bounded interval in the limit with strictly positive second derivative, excluding the maxima. If $c<0$, near zero the minus branch has a nondegenerate local minimum. It lies on the positive transverse second derivative branch and yields a local minimum of the approximant by the Schur complement. Both alternatives contradict the stipulated critical points. This completes the proposed obstruction.

## A lower bound for the exact quintic form

Six maxima with fourteen real Morse points are achievable for $H=xR^2$. Take [the weighted construction](../attempts/12-weighted.md) at $\lambda=-36$, obtaining $G(X,Y)=Y^3/3+p(X)Y+q(X)$ with leading terms $-X^4$ and $-6X^6$ in $p,q$ respectively and five maxima, five saddles. Write $c=[X^5]G(X,3X^2)$. Set
$$
 f_\epsilon(x,y)=\epsilon^6G(x/\epsilon,(y+3x^2)/\epsilon^2)
 +10y^4+16x^2y^3+8y^5+\epsilon c(2x^3y^2+xy^4).
$$
The pure sixth power cancels since $9-3-6=0$, leaving the quintic leading term $(8y+\epsilon cx)R^2$, equivalent to the prescribed one by rotation and positive rescaling. On $x=\epsilon X$, $y=\epsilon^2(Y-3X^2)$ the extra terms disappear after division by $\epsilon^6$, giving ten persisting points.

At fixed scale the limit is
$$
 y^3/3+3x^2y^2+10y^4+8yR^2.
$$
On the axis $x=0$ the nonzero stationary ordinates are the two roots of $1+40y+40y^2$. The smaller is below $-3/16$ and gives a maximum, the larger is above $-3/16$ and gives a minimum, by the transverse second derivative $2y^2(3+16y)$. Off the axis eliminate $x^2=-y(3+16y)/16$ by its stationary equation. The reduced function is $5y^3/96+7y^4$ with a simple minimum at $y=-5/896$. There $x^2>0$ and the transverse second derivative in the square variable is $16y<0$. Thus there are also two saddles. These four points persist separately from the ten near the origin. They exhaust the affine bound by the circular-point argument, as a common component would leave at most nine simple intersections. This leaves six or seven possible for the exact prescribed form.

## Constructive bounds in higher odd degrees

The overlapping-layer argument in [the draft](../paper.tex) yields a lower bound for the **exact** form $H=xR^k$, $d=2k+1$, $k\ge2$. I obtain at least
$$
 2k(k-1)+\lfloor k/2\rfloor+1-\mathbf1_{k\text{ odd}}
$$
maxima, compared with the upper bound $2k^2-k+1$. This result is conditional on the angular induction in that draft. It gives six for quintics, with a separate direct proof above.

Use weights $(d-2,d)$ on $(x,y)$. For $k$ even stop the overlapping-layer construction just before attaching $F_d$. The inner polynomial has top weighted part
$$
 y^{d-2}/(d-2)-x^d
$$
after positive rescalings. Its number of maxima witnesses is $2k^2-(d-1)=2k(k-1)$. Indeed the omitted $F_d$ would add $d-1$, and this uses no terminal splitting. For $d=5$ this is the four-point seed.

If $k$ is odd, write $n=d-2\equiv1\pmod4$ and $r=n-2=2j+1$ with $j$ odd. In this last intervening step we can afford to lose one witness. Use a simultaneous angular solution at $r$, append one pair to reach degree $n$ by the draft's first-layer construction and use the very same pair in $G_n$. Explicitly, with old $B$ leading coefficient normalized to $-1$, take
$$
 B_{\rm new}=\ell^rB(t/\ell)((1+t)^2+\rho t^2),\qquad
 C_{\rm new}=\ell^{r/2}C(t/\ell)-h t^{j+1}.
$$
Fix small positive $\rho$ compatible with the first-layer construction, then large $h$, then small $\ell$. In $G_n$ the old witnesses return at $t=\ell v$, $y=\ell^{r/2}w$. On the other scale, at $\ell=0$ set $t=-s$, $y=u/h$ and multiply by $h^n$. As $h\to\infty$ the limit is
$$
 u^n(s^r((1-s)^2+\rho s^2)-u s^{j+1}).
$$
The positive radial maximum has value a positive constant times $s^{jn+r}((1-s)^2+\rho s^2)^{n+1}$, with a peak in $(0,1)$ by comparison at $\rho=0$. Thus $G_n$ supplies $n-2$ witnesses, one fewer than the full goal. The overlapping-layer induction up through $F_n$ supplies $2(k-1)^2$ witnesses as usual. After attaching $G_n$ this makes $2k(k-1)-1$. As in the draft, exchanging and signing the axes gives the displayed weighted top, since $C_{\rm new}$ has degree at most $(n-1)/2$. This includes $n=5$ with no earlier pair additions.

For the outer model choose a positive-leading degree-$k$ real polynomial $A$ whose $k-1$ critical points are real and simple and all their values negative. One can integrate a split polynomial and subtract a large constant. Put
$$
 F=y^{d-2}/(d-2)+M y^{d-1} A(t)+ y^d B(t),
 \qquad B=(u-t)(1+t^2)^k,\qquad t=x/y .
$$
Choose $u>0$ sufficiently large and then $M>0$ large. The lowest weighted part is exactly the displayed inner top. The ordinary leading form is $(uy-x)R^k$, equivalent to $H$ by rotation and positive scaling.

On $y=v/M$ multiply by $M^{d-2}$. The limit $v^{d-2}/(d-2)+v^{d-1}A$ has a positive radial maximum at $v=-1/((d-1)A)$ where $A<0$. Its reduced value is strictly increasing in $A$, by differentiation at the stationary radius. Thus every negative local maximum of $A$ gives a witness. There are $k/2-1$ for $k$ even and $(k-1)/2$ for $k$ odd.

On $y=Mv$ divide by $M^d$. The limit $v^{d-1}(A+v B)$ has radial maxima at $v=-(d-1)A/(d B)$ wherever $A>0$ and $B\ne0$. The reduced profile is a positive constant times $A^d/B^{d-1}$. After multiplying by $u^{d-1}$ this converges on real compact intervals to
$$
 A^d/(1+t^2)^{k(d-1)}.
$$
On each positive tail of $A$ this vanishes at the finite endpoint and tends to zero at infinity, because $kd-2k(d-1)<0$. Thus it has a strict interior peak with a compact comparison interval, retained for large $u$. There are two tails for $k$ even and one for $k$ odd. Taken together these two scales add $\lfloor k/2\rfloor+1$ witnesses.

The weighted insertion does not change the ordinary leading form since every monomial of weight strictly below $d(d-2)$ has degree below $d$. Finally a generic linear perturbation preserves all disjoint witnesses and makes the critical points simple, without changing the prescribed leading form. No full-reality assertion is made for this construction.

## Limitation of the quintic shear construction

There is no gain from freely tuning the residual quartic in the preceding shear model with $b>2$ and $c=b^2-1$. More generally the fixed-scale polynomial
$$
 F=y^3/3+y^4 A(t)+cy^5(1+t^2)^2,\qquad
 t=x/y,\quad A=a+dt+bt^2
$$
has at most one strict maximum off the origin for any $a,d$ and $4c\ge3b^2$, $c>0$. Hence the five inner points of maximum type cannot be supplemented by two separate outer ones in this family. This is a restriction on the particular decomposition.

There is no critical point on $y=0$ except the origin, since $F_y=cx^4$ there. We can take $d>0$, $b\ne0$ and $4c>3b^2$ by reflection and a small perturbation preserving any given strict witnesses. Let $R=1+t^2$, $z=1/y$. The stationary equations are
$$
 z^2+4Az+5cR^2=0,\qquad z(d+2bt)+4ctR=0.
$$
Both $t$ and $d+2bt$ are nonzero. Substitution of $z=-pR$, $p=4ct/(d+2bt)$ gives the quartic
$$
 W=(16c-12b^2)t^4-28bdt^3+(16c+20b^2-32ab-11d^2)t^2
       +d(20b-16a)t+5d^2.
$$
Indeed the first equation becomes $cR W/(d+2bt)^2=0$. Perturbing $a$ if needed makes all roots simple. The coefficient of $a$ is $-16t(d+2bt)$, with neither zero a root of $W$, so only the finitely many critical values of a nonconstant rational function need exclusion. As in the quintic Hessian calculation of the draft the determinant has sign $-tW'$ at a root, by differentiating the substituted first equation and using the second. First take $b>0$. The radial sign needed for a maximum is $2z+4A>0$. The angular sign requires $-z(2bz+4c(1+3t^2))>0$, hence $z<0$. Thus $p>0$, and by the first equation $2z+4A=R(5c-p^2)/p$, forcing $p<\sqrt{5c}$.

Suppose $t=-s<0$ gives a maximum. Write $u=d/s$, $q=2b-u>0$, $p=4c/q$, and
$$
 E=a-ds+bs^2-(1+s^2)\eta(u),\qquad
 \eta(u)=c/q+5q/16 .
$$
The substituted first equation equals $-4pR E$. The condition $p<\sqrt{5c}$ gives $\eta'(u)=c/q^2-5/16<0$. Also $q-2\eta=3q/8-2c/q<0$ since $q<2b$ and $3b^2<4c$. Therefore
$$
 E_s/s=q-2\eta+u(1+s^{-2})\eta'(u)<0.
$$
At the root this forces $W'(t)<0$ in the $t$ coordinate, contradicting positive determinant.

On the positive ray a maximum requires $W'<0$. Since $W(0)>0$ and the leading coefficient is positive, two such roots would require four positive roots. In particular the linear coefficient would be negative, giving $a>5b/4$. With $L=16c-12b^2$ the quadratic coefficient must be positive, giving $L>8b^2+11d^2$. On the other hand the arithmetic and geometric means of the four roots yield
$$
 (7bd/L)^4\ge 5d^2/L,\qquad
 11d^2\ge55 L^3/(2401 b^4)>L
$$
since $55\cdot64>2401$. This is impossible.

For $b<0$ replace $F(x,y)$ by $-F(x,-y)$, keeping $c,d$ and reversing $a,b$. It suffices to show at most one minimum for $b>0$. At $t>0$ we have $0<p<2c/b$, so $2bz+4c(1+3t^2)>0$. As $z<0$ this excludes an angular minimum. But $W(-s)$ has positive leading, cubic and constant coefficients, so has at most two positive roots by Descartes. At most one of them has $W'(t)>0$, as needed for a positive determinant on the negative ray. This proves the limitation.

### Other nonresonant shear parameters

For $c\ne0$ and $4c<3b^2$ the corresponding bound is two strict outer maxima. We use the same reduction to $d>0$ and simple roots. The determinant still has sign $-tW'$ since both factors of $c$ cancel in its sign. For $b>0$ there is just one positive root of $W$: three positive roots would require a positive quadratic coefficient and a negative linear coefficient by Descartes, forcing $a>5b/4$ and then a negative quadratic coefficient.

Suppose $b,c>0$. For a negative argument $t=-s$ the same conditions $q>0$, $p<\sqrt{5c}$ are necessary for a maximum. On this range $\eta'(u)<0$. A maximum requires $E_s>0$ by the determinant test. This is possible only when $3q^2>16c$, and there the condition $E_s>0$ is equivalent to
$$
 \frac{2q(3q^2-16c)}{5q^2-16c}>u(1+s^{-2})
$$
by the derivative formula above. The left side is increasing with $s$, since $q$ increases and the positive fraction $(3q^2-16c)/(5q^2-16c)$ increases. The right side decreases. Thus all candidate roots lie on a single increasing part of $E$, giving at most one. There are also at most two minima: the positive ray is excluded as before, and the negative ray has at most three roots, with at most two having $W'>0$.

Suppose $b>0$, $c<0$. At $t>0$ one has $z>0$ and $2bz+4c(1+3t^2)<0$ by substituting $z=-4ctR/(d+2bt)$. Thus no positive root gives an angular maximum. The negative ray contributes at most two maxima by the determinant sign. A minimum requires $z<0$ by the radial sign, hence $-d/(2b)<t<0$. There are at most three roots there and at most two with $W'>0$, which suffices. Reflection and negation exchange maxima and minima for $b<0$.

For the inner weighted model the top is $Y^3/3+bX^2Y^2+cX^4Y$. Translating $Y$ by $-bX^2$ gives the normalized depressed cubic with $p_4=c-b^2$ and $q_6=2b^3/3-bc$. In the range $4c<3b^2$ we have $p_4<0$ and $q_6^2+4p_4^3/9=c^2(4c-3b^2)/9<0$. With arbitrary lower weighted terms, after depressing the cubic the product of the two critical branch derivatives has degree ten. At infinity the negative branch derivative has positive leading coefficient times $X^5$, and the positive one negative leading coefficient times $X^5$. Thus the two branches together give at most four maxima for generic lower terms. A direct count follows below.

Use the rectangle $|X|\le T$, $|Y|\le C T^2$ in the depressed coordinates with $C$ large and then $T$ large. The gradient is $(q'+p'Y,Y^2+p)$, whose second coordinate is positive on the horizontal edges. On the right edge the first coordinate is positive at the negative root of $Y^2+p=0$ and negative at the positive one. On the left edge these signs reverse. The positively oriented boundary therefore crosses the positive horizontal gradient ray twice downward, giving index $-2$. The polynomial $q'^2+p(p')^2$ of degree at most ten bounds the number of critical points, since one can assume by generic perturbation that $p',q'$ have no common zero. All critical points can also be taken Morse by a generic linear perturbation. There are at most four extrema by the index. Thus in this range at most four inner and two outer maxima are possible.

For completeness when $4c\ge 3b^2$ at most five inner maxima follow by perturbing the weighted top as well. Choose $4c>3b^2$, $c\ne b^2$. If $p_4>0$, the second gradient coordinate stays positive on the large rectangle boundary. For $p_4<0$, the first component now has the same sign at both roots on each vertical side by $q_6^2+4p_4^3/9>0$. The crossings cancel, once again giving index zero. This proves the bound of five inner maxima with no regularity assumption on the initial polynomial. The total is therefore at most six for constructions that count the two disjoint limiting models separately.

## A compactness requirement for seven maxima

For the **exact** $H=xR^2$, $R=x^2+y^2$, perform the translation, constant subtraction and positive dilation in the normalization above. There is a uniform $\eta>0$ such that every normalized quintic with seven strict maxima has
$$
 |f_4(1,i)|\ge\eta ,
$$
where $f_4$ denotes the quartic part. Thus a whole normalized neighborhood of the subspace of quartics divisible by $R$ is excluded. The value at the circular point is unchanged by translation, since the derivatives of $H$ vanish there. The normalization is essential for the uniform bound.

If not, take a sequence with values tending to zero. Perturb by arbitrarily small generic linear terms and renormalize, retaining seven maxima and convergence to zero of those quartic values. The index and the two lost intersections force fourteen simple real critical points with no minima. Every point stays bounded. In the coprime limiting case the two gradient intersections at circular infinity each have length at least two. Indeed the binary leading gradients vanish there with a common simple factor. The gradient Jacobian in the angular and homogenizing coordinates has columns given respectively by the angular derivative of $\nabla H$ and the value of $\nabla f_4$. Both columns are orthogonal to $(1,\pm i)$ by differentiating the Euler identity for $H$ at its double root and using the Euler identity for $f_4$. Thus the intersection is nontransverse. This remains true after a generic constant shift of the gradient, giving at most twelve finite intersections counted with multiplicity. Degree conservation in a large ball now gives a contradiction.

For a common factor, repeat the circle reductions with fourteen points instead of sixteen. At $b=0$, $a<0$ there are now thirteen collapsing points, still more than nine. At $b=1$, $a=1$ at least six maxima approach the tangent point. The tangent analysis still works with this smaller number by sharpening the count of derivative zeros.

In detail, choose a fixed large $M$ so all six rescaled ordinates are in $(-M,M)$ and $P(\pm rM)>0$. At $-rM$ the plus derivative is strictly negative, and at $rM$ strictly positive. These signs follow from the limiting derivative $K+12\sqrt Q\,Q'$ at $\pm M$, whose leading asymptotic is $4v^5/9$. On any one interval of $P>0$ containing $h$ selected maxima there are at least $2h-1$ derivative zeros. If the interval reaches the left endpoint, add a zero before the first maximum by the negative endpoint sign. If it reaches the right endpoint, add a zero after the last maximum by the positive sign. The endpoints both lie in positive intervals, so at most one interval can be strictly internal, since there are at most three in total. Even if a boundary interval contains no selected maximum, this gives at least $2\cdot6-1=11$ distinct derivative zeros. The same Rouché and polynomial-square argument excludes the limit.

In particular the closure of any normalized seven-maximum family would consist of quintics with coprime partials and fourteen finite real gradient intersections counted with multiplicity. Indeed the preceding argument excludes the common-factor limit independently of the quartic value, and the nonzero circular values give simple infinity intersections by the same Jacobian calculation. Neither internal collisions nor seven simple maxima at a fixed regular polynomial have been excluded.
