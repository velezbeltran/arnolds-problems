# [2001-1](../../../catalog/2001/2001-1.json) · The paired directions and the quartic sign

**Candidate necessary test, 29 December 2026.** With four transverse Hessian infinity points on one regular projective oval, the sign of the quartic term at either leading polar pair can force an exterior extremum, without a separate missing-direction assumption. This strengthens the pocket test in [10-pocket](10-pocket.md). It does not resolve the unrestricted 13-component question. The remaining issues include positive quartic values at both pairs, and infinity points on two distinct ovals.

Use [10-affine](10-affine.md) throughout. Let the smooth projective real determinant have $m\ge10$ ovals including the single one meeting infinity. Use coordinates with $F_5(t,1)>0$, so the two definite intervals are on the positive lift of the chart. By replacing $f(x,y)$ by $-f(-x,-y)$ if needed, put the middle disk on the $y>0$ side at infinity. Let $D$ be the attached exterior pocket with infinity interval $\overline Q$. The Hessian is positive semidefinite along the finite boundary of $D$ by continuity from the shell of the middle disk. Write
$$
 G_v(p)=D_v^2 f(p)=h_v(p)+q_v(p)+L_v(p)+c_v
$$
for the terms of degrees $3,2,1,0$. Let $(u_i,v_i)$, $i=1,2$, be the two angular extrema of the infinity incidence over $\overline Q$. Thus $u_i\in Q$, $v_i\in R$, $h_{v_i}$ has a double root $u_i$, and $h_{u_i}$ has a double root $v_i$ and its other root also in $R$. Put
$$
 s_i=q_{v_i}(u_i)=q_{u_i}(v_i)
$$
by symmetry of the polarized quartic. Its sign is independent of the representatives and of translation, since the leading gradient vanishes at either double root.

Let $j$ count the **nonpositive** $s_i$. For generic small symmetric cubic-matrix perturbations chosen as below, the number $e$ of exterior extrema is at least $j$. Consequently if $j>0$, the directional discriminant must have at least $2(m-1+j)$ real roots counted with multiplicities, and the octic $c_4$ at least $4(m-10)+2j$, unless the respective form vanishes identically. Indeed apply [10-fibration](10-fibration.md) and [10-c4](10-c4.md) and take limits in the fixed degrees. In particular two nonpositive signs require at least 22 real directional roots and four real octic roots for 13 affine components on ten projective ovals. For 14 on eleven projective ovals they require all 24 and all eight respectively.

## A missing direction from one sign

Suppose first $s_i<0$. Over $\overline Q$ on the chosen lift, $h_{u_i}$ is strictly positive, by its real-root locations and the signs at the definite ends. Thus $G_{u_i}$ is positive near infinity in the closed pocket and nonnegative on its finite boundary. It cannot have a negative value in the pocket. Such a value would have a negative minimum at a finite interior point, whereas on every affine line in direction $v_i$ the second derivative is the strictly negative constant $2s_i$. This uses both $h_{u_i}(v_i)=0$ and $\nabla h_{u_i}(v_i)=0$. The same second derivative excludes an interior zero.

A zero on the finite boundary is impossible as well. On the middle side locally the matrix is positive semidefinite, so a boundary zero would again be a local minimum on the full plane. Hence $G_{u_i}>0$ on the whole closed pocket, with the homogeneous interpretation at infinity. This strict conclusion persists for nearby matrices by compactness of the oriented compactification and stability of the transverse arrangement. In particular the direction projection on the incidence piece over the closed pocket misses $u_i$.

At the angular maximum or minimum corresponding to any negative $s_k$, the inward normal displacement enlarges the range of angles. Indeed the incidence equation in an inward coordinate $z$ starts with $h_v(u)+zq_v(u)$. At $u_k$ the leading term crosses zero in the angle, with the negative side toward the interval of angular values already attained over $Q$. To check the latter sign, the double spatial root is a local minimum of $h_{v_k}$ on the lifted interval since both ends are positive and no other root lies there. Thus $z>0$ and $s_k<0$ move the zero beyond the extreme angle. The comparison persists under perturbation. The angle has a real lift on the pocket piece by the missing direction. Its corresponding global extreme occurs in the interior, on the full exterior incidence surface. If both signs are negative this yields two distinct critical points. Here only the piece with the infinity boundary circle is needed, as in 10-pocket.

For zero signs first perturb $f$ by subtracting $\epsilon(x^2+y^2)^2$, $\epsilon>0$. Its second directional derivative at any nonzero spatial vector before subtraction is strictly positive for each nonzero direction. Thus all nonpositive signs become negative without changing the leading data. Smoothness of the real projective determinant and the transverse infinity intersections preserve the marked arrangement. Now choose the generic perturbation after fixing $\epsilon$ and let both perturbations tend to zero in that order. This limiting step uses real regularity. It asserts no preservation of a singular determinant.

## A split-direction refinement

More generally take any $v$ with all three leading roots simple in $R$. Choose linear coordinates in which $h_v$ is harmonic, possible by projective equivalence of unordered real triples. Then $\Delta G_v=\Delta q_v$ is constant. If this trace is nonpositive, $G_v$ is again strictly positive on the closed pocket, by the same minimum argument, using the strong minimum principle in case of equality. Equivalently one may choose positive weights on the three unit asymptotic root directions of the harmonic cubic so that the weighted sum of their squared directional derivatives is a positive multiple of the Laplacian.

Even if no endpoint sign is negative this gives a test for a direction omitted by the incidence piece. Writing $h_v=ax^3+3bx^2y+3cxy^2+dy^3$ and $q_v=Ax^2+2Bxy+Cy^2$ in arbitrary coordinates, the trace has the sign of
$$
 (c^2-bd)A+(ad-bc)B+(b^2-ac)C .
$$
Indeed the coefficient matrix of $-\det D^2h_v/36$, is positive definite. Contract its adjugate with the coefficient matrix of $q_v$. In harmonic coordinates the first matrix is scalar, and the contraction changes by a positive factor under any invertible coordinate change. At a split endpoint with a double and a simple root this expression has the sign of $q_v$ at the double root, as is seen by sending the cubic to $x^2y$.

## A separate reduction at two double factors

This gives an explicit test for constructing thirteen, including the two possible distributions of infinity marks. The unresolved input is a real affine curve with seven compact components and the indicated ends. I do not have such an example.

Suppose the leading quintic has two distinct real double factors and one further simple real factor. Normalize it to $x^2y^2(x+y)$. Suppose the homogenized Hessian determinant is nonsingular on the real affine plane and has ordinary real nodes with two real branches at both coordinate points at infinity. This is equivalent, for the infinity condition, to writing after translation and omitting affine summands
$$
 f=x^2y^2(x+y+b)+l x^3+r y^3+c x^2 y+dxy^2
         +\tfrac12 e x^2+gxy+\tfrac12 h y^2,\qquad l,r>0.
$$
Indeed vanishing of the normal derivatives at the two coordinate points kills the pure quartics. Translation kills both mixed quartics of types $(3,1),(1,3)$. The degree-six part of the determinant is $-8x^2y^2(3x^2+4xy+3y^2)$. At the horizontal point use $u=y/x,w=1/x$. The quadratic term is $-24u^2+12lw^2$, and similarly at the vertical point with $r$.

Let $K$ count the compact affine ovals. At each of the four ends $x\to\pm\infty$, $y\to\pm\infty$ there are precisely two strands. For example the horizontal strands have $y\to\pm\sqrt{l/2}$. Say a sign $\sigma$ **returns** if the two strands at $x\to\sigma\infty$ connect to each other in the affine plane. This is equivalent to the identical property at $y\to\sigma\infty$. Indeed along the regular affine zero locus the nonzero eigenvalue has constant sign on each arc, given on the four ends by the sign of the diverging coordinate. For example $f_{yy}\sim2x^3$ at the horizontal ends. Thus each sign has either two returning arcs or two arcs joining the horizontal to the vertical end.

**Criterion.** There are arbitrarily close quintics with at least thirteen affine Hessian components if and only if $K\ge7$ and at least one sign returns. The necessity includes arbitrarily close singular examples. The sufficiency yields regular real projective examples with four transverse marks. If $K\ge8$ and a sign returns it gives at least fourteen.

To prove necessity, smooth any sequence with at least thirteen affine components as in [10-affine](10-affine.md), using perturbations by arbitrary symmetric cubic matrices tending to zero. There are four transverse real marks, necessarily two near each node since the other two leading roots are nonreal and simple. Cut out disjoint small disks at the nodes. Outside them all compact ovals and the four connections persist by transversality and compactness. In each disk the nearby real curve has two arcs and no closed components. Indeed the saddle is nondegenerate and persists at a unique nearby point. Use the Morse lemma with parameters near it and smooth convergence on the remaining four collars. The affine part cuts these two arcs at two distinct marks. Thus at most one of the two arcs can be used in an additional compact component. There are exactly four noncompact affine components. Consequently $K\ge7$. If neither sign returns each additional compact component needs both disks and $K\ge8$.

In that last case the fixed curve resolves to at least two real circles through the node preimages. In the oriented compactification the two horizontal strands of positive sign join the two vertical strands of positive sign without crossing. In particular the upper strand on the right joins the right strand at the top. Likewise the lower strand on the left joins the left strand at the bottom. The normalization at horizontal infinity connects the two upper strands to each other and the two lower strands to each other, because each branch has the same finite $y$ limit on the two sides. Similarly it connects left to left and right to right at vertical infinity. This gives exactly two circles in addition to $K$, contrary to the genus-eight bound for $K\ge8$. For precision, geometric irreducibility is automatic here. Without repeated factors a reducible sextic has at most eight normalized real circles in total, from the genus bounds on real components of the normalization (the maximizing degree split is $5+1$). Conjugate components add no real circles. Repeated components containing any real point are excluded by regularity and the ordinary nodes. Removing repeated components with empty real locus only lowers the degree. The irreducible bound follows by genus loss one per node and Harnack.

Conversely choose a returning sign $\sigma$ and perturb by
$$
 -\sigma t(x^4+y^4)+\epsilon t^2(x^5+y^5),\qquad
 0<\epsilon<3/(10\max(l,r)),\quad t>0.
$$
At horizontal infinity the quadratic Taylor expansion in $u,w,t$ of the determinant is
$$
 -24u^2+12lw^2-24\sigma tw+40\epsilon t^2 .
$$
At fixed small $w,t$, maximize locally in $u$ by the implicit function theorem. The maximum has the same expansion with the $u$ term removed. It is strictly convex in $w$ and has two distinct zeros with sign $\sigma$ for every sufficiently small positive $t$, by putting $w=tW$. The negative second derivative in $u$ gives a pair of graphs joined at each simple zero. Thus the arc attached to the $\sigma$ strands avoids infinity entirely and the other arc crosses it twice. This reasoning holds in a fixed small rectangle by taking its $u$ width sufficiently large relative to its $w$ width, so the two lateral sides stay negative. The vertical calculation is identical. The two returning connections of sign $\sigma$ close separately to compact ovals without marks. This gives $K+2$ compact ovals and four unbounded components, proving sufficiency. Replacing the last positive coefficient by a strictly negative one also pairs the strands at each end separately but removes all marks. Hence whenever the criterion succeeds it gives a companion construction with at least ten compact ovals.

Under the additional generic hypotheses below, for such a successful construction the directional discriminant of the fixed input is either identically zero or must have at least eighteen real roots with multiplicities **apart from the axes**. At either axis the corresponding directional cubic has only the real isolated node at infinity as a singular point, even over the complex numbers. In fact it has equation $(6x+2y+2b)y^2+6l x+2cy+e$ in the horizontal case. A finite singularity would require $y^2=-l$ and the cubic would contain the complex line at that constant $y$. Reality then forces the conjugate line too. To avoid this exception impose $(c,e)\ne(l,2bl)$ and likewise $(d,h)\ne(r,2br)$ for the vertical case. Under these additional generic hypotheses the node critical value for $v=(1,s)$, after solving both spatial derivatives in the horizontal chart, starts with
$$
 -4s^2+(20\epsilon-6/l)t^2 .
$$
Indeed before elimination the quadratic part is $6u^2+12su+2s^2+6lw^2-12\sigma tw+20\epsilon t^2$. Therefore no real directional discriminant roots tend to either axis. Apply the projective root test of [10-fibration](10-fibration.md) to the resulting ten or more regular ovals and pass to the limit. This last discriminant assertion uses the extra generic hypotheses only.

### A uniform restriction on these eight coefficients

In fact successful examples in the criterion must have
$$
 |b|\ge \eta\max\left(\sqrt{l+r+|c|+|d|}, (|e|+|g|+|h|)^{1/3}\right)
$$
for some universal $\eta>0$. The proof gives no explicit value.

First I claim that throughout the family with $l,r\ge0$, the directional discriminant vanishes identically only if all terms of degrees two and three vanish. For $v=(1,s)$, $s>0$ small, put $X=sx$, $Y=y$ and multiply the directional cubic by $s/2$. Its affine equation becomes
$$
 P_s + sb(X^2+4XY+Y^2)
 +(3l+2cs+ds^2)X+(cs+2ds^2+3rs^3)Y
 +s(e+2gs+hs^2)/2,
$$
where $P_s=X^3+(6+3s)X^2Y+(3+6s)XY^2+sY^3$. The limit $P_0$ splits into three simple real factors. Consequently any singularity is finite. A conjugate pair of nonreal singularities forces their real joining line to divide the cubic by Bézout. This possibility needs care since the residual conic might meet the line in two nonreal points.

Suppose the discriminant vanishes identically. All singularities are bounded because the leading gradient grows uniformly quadratically. If $l>0$, the limiting equation is $X(X^2+6XY+3Y^2+3l)=0$ and a limiting singularity is necessarily $(0,\pm i\sqrt l)$. Thus for all sufficiently small positive $s$ the singular cubic would be reducible. We can exclude persistent reducibility as follows. The three roots of the leading form over the rational function field $\mathbb C(s)$ are conjugate. Indeed in the original $(x,y)$ coordinates this binary cubic is a quadratic in $s$ with discriminant proportional to $x^2y^2(3x^2+4xy+3y^2)$, a nonsquare, and there is no common spatial factor in the coefficients as polynomials in $s$. Gauss's lemma gives irreducibility in the other variable as well. Infinitely many reducible fibers imply geometric reducibility of the generic ternary cubic, since the reducible locus is the closed projective image of the line-times-conic multiplication map. A unique line factor would be fixed by field automorphisms, contradicting the three conjugate leading directions. Thus the generic cubic must split into three lines, and by closedness so must the limit. But the displayed limiting conic is nonsingular for $l>0$. This contradiction excludes $l>0$. Thus $l=0$ and by symmetry $r=0$.

With $l=0$ the gradient equation gives $(X,Y)=O(\sqrt s)$, forcing $e=0$. If $c\ne0$, divide the spatial variables by $\sqrt s$ and the equation by $s^{3/2}$. A limiting singularity would be a singularity of $P_0+c(2X+Y)$ even over the complex numbers. Euler's identity forces the two terms to vanish separately. They have no common projective zero since $P_0(1,-2)=1$, and the origin is regular. Thus $c=0$ and symmetrically $d=h=0$. The gradient equation now gives $(X,Y)=O(s)$, forcing $g=0$ by division by $s^2$. Conversely without the quadratic and cubic terms every directional cubic is singular at the origin.

For the uniform restriction, scale both spatial variables by the maximum in the claimed inequality, and renormalize the leading quintic. If the inequality fails for a sequence with $\eta\downarrow0$, take a convergent subsequence in this normalization with $b\to0$. We may assume the generic hypotheses of the directional test above by arbitrarily small perturbations of the lower coefficients at each stage. The finite arrangement with its four pairs of ends persists by regularity on a compact truncation and the implicit graphs in the two node charts. The directional discriminant is divisible by the two squared axis factors and the resulting degree-twenty form must have at least eighteen real roots. Indeed the critical values at the two axes vanish to exactly order two at the fixed potential, by the displayed local expansion. The discriminant is simple as a function of a transverse constant perturbation at an ordinary node with no other singularity.

The limiting directional discriminant remains nonzero by the claim. At zero quartic the leading binary-cubic discriminant divides it as in [10-infinity](10-infinity.md). Here that divisor in the chart $v=(1,s)$ is proportional to
$$
 s^2\big((s^2+s+1)^2+s^2\big)
$$
homogenized to degree eight. Thus even after dividing out the squared axes there are four nonreal roots with multiplicity, contradicting the required eighteen by continuity. This proves the restriction.

Subject to the two-axis connectivity argument of [07-repeated](07-repeated.md), the ratio is bounded above as well. Otherwise divide both spatial coordinates by the scale $|b|$ (substitute $|b|x,|b|y$ in $f$ and divide by $|b|^5$). Along a subsequence the limit is $x^2 y^2(x+y\pm1)$. The final conic case of the two-real-double-factors section there excludes ten compact ovals in a neighborhood, whereas the companion perturbation above has at least ten and can be chosen arbitrarily close. Thus it would suffice to examine a compact normalized parameter range, including the limits $l=0$ or $r=0$ on its boundary.

## A global coordinate chart for all four-mark leading forms

Every such leading quintic admits coordinates, overall scaling and a choice of orientation putting it in the form
$$
 F=x^5+\Re(b (x+i y)^5),\quad b=-1/\kappa^2,\quad
 \kappa=l+i m,\quad m>0,\quad m^2>4(1+|l|).
$$
Conversely all such forms have four marks. Indeed choose any nonzero real cubic constant-coefficient differential operator killing $F$, by dimension. Three distinct real factors would put $F$ in the span of the three fifth powers of the linear forms killed by those factors, by dimension and independence. For three nonzero coefficients normalize to $a x^5+b_0 y^5+c(x+y)^5$ with $a,b_0>0$ by relabeling and overall sign. On $x+y=1$ the mark equation is
$$
          \frac1{a x^3}+\frac1{b_0 (1-x)^3}=-1/c .
$$
The interior minimum is $(a^{-1/4}+b_0^{-1/4})^4$ and the exterior stationary value, if finite, is $(a^{-1/4}-b_0^{-1/4})^4$. Thus at most two solutions occur. Zero coefficients plainly fail as well. For a repeated operator factor the annihilated forms are combinations of $x^5,x^4 y,y^5$ or of $x^5,x^4 y,x^3 y^2$ in suitable coordinates. Both have a multiple Hessian root, excluded by [10-affine](10-affine.md). Thus the three factors consist of one real and a conjugate pair. Sending the killed linear forms to $x,x\pm iy$ gives the asserted expression, with nonzero coefficients. The kernel dimension claims here use surjectivity of a nonzero third-order contraction on quintics, dual to multiplication.

For $t=y/x=\tan\theta$ the determinant has the sign of
$$
        \Re(\kappa^2/(1+i t)^3)-1.
$$
The point $x=0$ has negative determinant. The two possible positive maxima of the first term occur at $\theta=\arg(\kappa)/2\bmod\pi/2$ by differentiation. Their values are $(|\kappa|\pm l)^2/4$. Thus four marks require and suffice for the smaller value to exceed one, giving exactly the displayed condition.

Translate to remove the $xy^3$ and $y^4$ terms of the quartic, which is possible since the two derivatives of the leading harmonic part span the harmonic quartics. Write the remaining quartic as
$$
             A x^4+4B x^3y+6C x^2y^2.
$$
Both real reversed pairs $(u,v)$ in slope coordinates are given by $(1+iu)(1+iv)=\pm\kappa$ by polarization. The two quartic values divided by $12$ at these pairs are
$$
        s_\pm=A\pm 2Bm+C(m^2+2\mp2l).
$$
For a general finite directional slope $v$, write $p+iq=\kappa/(1+i v)$. The cubic $h_v/20=x^3+\Re(b_v (x+i y)^3)$, $b_v=-1/(p+iq)^2$, splits with three simple real roots exactly when $|p|<1$, by taking the determinant of the matrix of its negative Hessian determinant. The two split intervals are in $Q$ (the bounded middle gap) and $R$ (the gap through infinity) respectively. Indeed the endpoints are the four paired slopes, and the split arcs contain $v=-l/m$ and infinity. The slope $-l/m$ lies between the two maxima and $p=0$ there. Neither split arc can contain a definite direction since $p^2-\Re(\kappa^2/(1+i v)^3)=(p v-q)^2/(1+v^2)$.

The split-direction trace above, using $h_v/20$ and $q_v/12$ and dividing by $|b_v|^2$, equals
$$
 \tfrac12(1+p)s_++\tfrac12(1-p)s_-+
                  (1-p^2)[2Bv+C(v^2-1)].
$$
Indeed $a=1+\Re b_v$, $b=-\Im b_v$, $c=-\Re b_v$, $d=\Im b_v$ in that trace formula. The three quartic coefficients there are $A+2Bv+Cv^2,B+2Cv,C$. Substitute $m=q+pv,\ l=p-qv$ to obtain the identity. In particular when both endpoint signs vanish this reduces to $(1-p^2)C(v^2+2lv/m-1)$. Its sign for $C\ne0$ is constant on each split interval, opposite on the two, since the last quadratic has its roots at the two definite maxima. This also covers the direction at infinity by homogeneous rescaling.

## A root-strip obstruction for a harmonic polynomial plus one ridge

Continue with any of the four-mark leading forms above. Take
$$
 f=U(x)+\Re V(x+i y),\qquad P=U'',\quad W=V'',
$$
with leading terms $x^5,b z^5$ for $U,V$ respectively. Suppose $P$ has three real roots counted with multiplicities and $r_1,r_3$ are the least and greatest. Then the following conclusions include singular affine components.

* Eleven real projective components require **both** a root of $W$ in $\Re z>r_3$ and a root in $\Re z<r_1$.
* Thirteen affine components require at least one of these two conditions. In particular if all roots of $W$ lie in the closed vertical strip $r_1\le\Re z\le r_3$, there are **at most twelve affine components**. Fourteen are impossible in this family irrespective of the strip.

The last assertion about fourteen uses the argument below that any smooth eleven-oval scheme here must have an inner oval at infinity. The obstruction does not address general nonharmonic lower terms or settle thirteen outside the strip.

### Excluding finite holes

The determinant and trace are
$$
 H=-|W|^2-P\Re W,\qquad \operatorname{tr} D^2 f=P.
$$
Every Jordan curve in $H>0$ bounds a disk in $H>0$. Indeed $P$ has constant strict sign on and inside by vertical lines. The harmonic function $\Re W$ has the opposite strict sign there by the maximum principle. Thus $g=|\Re(1/W)|$ is positive harmonic on the closed disk. The function
$$
                 \log |P|+\log g
$$
is superharmonic since each logarithm of distance to a real root of $P$ has strictly negative second derivative off the corresponding vertical line, and $\Delta\log g=-|\nabla g|^2/g^2$. It is positive on the boundary and therefore throughout, which gives the assertion. In particular, any isolated determinant zero has negative surroundings.

### Winding at a bridge

Write $\theta_1<\theta_2$ for the two angles of positive maxima above in $(-\pi/2,\pi/2)$, and $t_j=\tan\theta_j$. Then $\theta_2-\theta_1=\pi/2$. Suppose the rays $(x,t_j x)$ for sufficiently large positive $x$ lie in the same affine component of $H>0$. That component is contained in $x>r_3$ by the trace. Join their points at $x=R$ by a path in the component. Along this path $W$ lies in the open left half-plane, so its argument changes by less than $\pi$ in absolute value. On the vertical segment from $(R,t_1 R)$ to $(R,t_2 R)$ the change tends to $3\pi/2$ as $R\to\infty$ by uniform convergence of $W/R^3$ to $20 b(1+i t)^3$ there. Hence the concatenation, taking the path in reverse, has nonzero winding under $W$. This forces a zero of $W$ in the simply connected half-plane $x>r_3$. The same proof with $R$ large negative uses the right half-plane of values and forces a zero in $x<r_1$.

### Reading off the arrangement

For a regular projective determinant with at least ten ovals the exterior is negative. Suppose first that all four marks lie on one oval. By [10-affine](10-affine.md) the two positive intervals at infinity then abut a common middle disk on one side. Here the positive lift of both intervals is $x>0$ in homogeneous coordinates by the leading trace $20 x^3$. Equivalently both intervals have the same sign of the trace on that side. The two corresponding rays are therefore joined through the positive part of that middle disk, giving one of the two windings.

Eleven regular ovals require nesting by the sextic classification in [10-directional-cubics](10-directional-cubics.md). An inner oval must meet infinity. Otherwise its compact affine negative disk has an outer parallel Jordan curve in $H>0$, contrary to the disk property. Its host therefore also meets infinity and each receives two marks. On the infinity line the host chord contains the inner chord, with the two positive intervals as the remaining pieces of the host chord. On either side of this chord the region between host and inner oval connects the two intervals. Indeed the outer disk cut along its chord gives two disks, and removing from each its inner disk attached along the subchord leaves a connected region. Any additional inner ovals would be compact and already excluded. Thus both windings are required. Cutting these two ovals gives at most thirteen affine components. For ten ovals, thirteen affine components require a single marked oval, as cutting four points on two ovals adds only two components.

### Singular transfer inside the family

By [06-singular](06-singular.md) and its genus count we need only consider geometrically irreducible determinants. The projective closure always has four simple real marks here. We preserve at least the projective component count and at least the number of compact affine components in a regular smoothing. Every nonisolated component contributes by a smooth real point in an isolating neighborhood. Compact affine components have projective closures avoiding infinity, and different such components cannot belong to the same projective component.

First multiply $P$ by $1+\epsilon$, $\epsilon>0$ small. At every isolated zero with $W\ne0$ the determinant becomes positive by exactly $\epsilon |W|^2$, retaining a component in a small disk with negative boundary. At an isolated zero with $W=0$ any sufficiently close complex cubic still has a root there in the disk, giving a determinant zero. Now perturb the three real roots of $P$ to be distinct, moving the extremes strictly outward, with a perturbation small relative to the preceding strict inequalities. This preserves any required absence of roots of $W$ beyond either extreme, even when a real part was at the endpoint. A further generic small perturbation achieves regularity while keeping all these conditions. Indeed varying the constant of $P$ and the complex constant of $W$ translates the full three-dimensional symmetric matrix. Generic translations avoid rank zero and are transverse to the smooth rank-one stratum by Sard, as in [10-directional-cubics](10-directional-cubics.md). The simple infinity crossings persist. Perturbing the sextic further for the real scheme classification, if necessary, does not alter the topology. There are four unbounded affine components for the regular determinant and at most four for the original, by the eight ends. This proves the asserted transfer.

## Near odd quintics with directions at infinity

Candidate local upper bound, 29 December 2026. Let \(f=F_5+F_3\) be odd up to an affine summand. Write
\[
 \rho^{-2} H_f(\rho e)=C(e)+B(e)\rho^2+A(e)\rho^4
\]
for unit \(e\), where \(H_f=\det D^2 f\), \(C,A\) are the Hessian determinants of the two homogeneous parts. Suppose \(A\) has at least one real zero, every such zero is simple, \(C\) is nonsingular, and \(A,B,C\) have no common real direction. Then for all quintics sufficiently close to \(f\), the affine Hessian has at most **seven compact components** for \(C<0\), **eight** for \(C\) indefinite. Consequently their affine totals are at most eleven and twelve, respectively. This extends the annulus argument in the paper to a second transverse boundary at infinity. When the cubic splits simply over the reals \(C<0\) and the common-ray condition is automatic.

### Two transverse boundaries

First bound compact regular ovals of arbitrary regular sextics \(g\) close to \(H_f\). Put \(\Delta=B^2-4AC\), a nonzero binary octic. Indeed at a simple zero of \(A\), vanishing of \(\Delta\) to order at least two would force \(B=C=0\). Call a root direction admissible if \(C+B t+A t^2\) has a double positive root. This requires \(A,C\) nonzero with the same sign, opposite to \(B\).

Choose a small fixed radius \(a>0\) and large fixed radius \(b\). The region beyond \(b\) contains just escaping arcs since \(s^6g(e/s)\) has simple angular zeros at \(s=0\) and hence only the persisting graphs in \(s\) for \(0\le s\le1/b\). The inner disk has no crossings and at most one oval when \(C<0\), by strict concavity. When \(C\) is indefinite there are four transverse crossings at \(a\), no closed oval inside by indefiniteness of the Cartesian Hessian of \(g\), and at most two compact components crossing that circle.

Use \(a,b\) so all admissible radii are strictly between them. On this closed annulus there are at most two radial zeros on each ray, with multiplicities. Otherwise limits and Rolle give at least three for a quadratic in \(\rho^2\), necessarily a common vanishing direction. Every admissible projective root of order \(j\) allows at most \(j\) radial tangencies near each of its two oriented lifts. Indeed \(\partial_{\rho\rho}(\rho^{-2}H_f)=8A\rho^2\ne0\) at that double point. Solve for the stationary radius. Its critical value at the limit is \(-\Delta/(4A)\), hence the \(j\)-th derivative in angle stays nonzero nearby. Compactness excludes other tangencies. The numbers on each antipodal pair of neighborhoods are thus bounded separately, even without antipodal symmetry in \(g\).

If one open-annulus oval surrounds zero, every ray meets it and no other oval can take two roots on a ray. Thus at most two annular ovals occur. Otherwise every oval has two angular extrema by lifting angle. Its projected arc can meet only rays with the same strict sign on the two boundaries, since there must be two roots counting multiplicities, neither at a boundary. Such an arc lies in a single interval with this property. Choose the fixed radii so all the boundary crossings occur close to the corresponding zero directions of \(C,A\), and so that each angular interval between consecutive directions of their combined zero set has a fixed interior cut containing all its admissible directions. Here a cut is a closed subinterval avoiding the endpoints. On those cuts, signs at the two boundaries are the limiting signs. Across each zero direction some boundary changes sign, so the cuts in distinct intervals with matching signs belong to distinct components of the set of matching strict signs. Any other components have no tangencies available. In particular there are at most eight tangencies per interval, since the angular sectors are paired by antipodes and each contains at most one lift of each admissible direction.

If at most seven orders are admissible in the projective count, the paired upper bounds \(j_I\) per interval give at most \(2\sum_{\rm pairs}\lfloor j_I/2\rfloor\le6\) annular ovals. The same holds if only one interval is occupied, since each has at most eight tangencies.

It remains to consider all eight orders admissible. In an occupied sector of limiting sign \(\epsilon=\operatorname{sgn}A=\operatorname{sgn}C\), both limiting endpoints have \(\operatorname{sgn}B=-\epsilon\). Indeed \(B=0\) there gives an inadmissible root. With sign \(\epsilon\), moving inward until a first zero of \(B\) on the way to an admissible direction changes \(\Delta\) from positive to strictly negative, forcing an intervening inadmissible root. Thus at each actual endpoint of this matching-sign interval the inward radial derivative has sign \(-\epsilon\). At the inner circle use \(\rho^{-2}g\) and the limiting derivative \(2a(B+2Aa^2)\). At the outer circle use \(s^6g(e/s)\) and \(2s(B+2Cs^2)\) at \(s=1/b\). This also applies if limiting zero directions of \(A,C\) coincide, since either circle gives the stated sign at its crossing.

Consequently an arc from each endpoint initially enters this interval. It must turn in angle before reaching a ray cutting the chosen oval twice transversely. Until a turn it has no available boundary crossing inside the interval, and it cannot take a third root on that ray. The two turns are distinct, on opposite sides of the ray, and are spent on arcs meeting a boundary rather than on annular ovals. If at least two intervals are occupied this removes at least four of the sixteen tangencies, leaving at most six annular ovals again. The inner disk count proves the asserted bounds.

### Singular components

If the compact bound failed, take eight or nine violating compact components in disjoint bounded neighborhoods with nonzero boundary values. Such neighborhoods exist by finiteness of semialgebraic components. Each neighborhood containing both signs retains a zero. For the others choose one point per component and perturb with a prescribed sign there, opposite to the original sign at nearby nonzero points. For up to seven chosen points use products of separating lines through the other points and avoiding the chosen one. For eight or nine, any line contains at most three chosen points, since every intersection there costs at least two by one-variable restriction and no line component can meet a compact component. Thus for each chosen point the remaining points group by direction into classes of size at most two. Choose two disjoint pairs from different classes within each pair, using their joining lines and separate lines for the rest. This uses at most six lines. Summing scalar multiples of these products gives simultaneous signs. Use a sufficiently small perturbation and then a generic constant to obtain regularity retaining all witnesses. This gives at least one regular oval per chosen component, impossible. Finally, with \(k\) simple real projective leading zeros there are \(2k\) affine ends. Each unbounded component takes at least two by even local valence of real algebraic curves, equivalently by normalizing the reduced real branches. Here \(k\le4\) by 10-affine. This proves the totals also for singular Hessians.

### Removing the common-ray exception for the affine total

With **four simple marks** and nonsingular \(C\), the bound of twelve affine components near the odd quintic holds even if a common ray occurs. This part is for nearby Hessians. It uses the incidence and pocket arguments of 10-fibration, 10-c4 and 10-separation. Suppose instead that a sequence with at least thirteen affine components approaches this limit. Apply the matrix smoothings of 06-singular and 10-affine to retain at least nine compact ovals and the four marks. Thus either there are eleven projective ovals or ten with a single marked oval.

In the latter case use the final two sections of 10-c4. The linear directional terms never vanish identically as spatial forms, since \(F_3\) is squarefree. Each of the two angular extrema on the boundary of the pocket forces one exterior extremum. Indeed the missing strictly split direction persists since its limiting linear term is nonzero. At an ordinary boundary critical point either the definite point continues or the saddle forces a strict improvement on both sides of the boundary extremum. In the degenerate case the constant spatial term is zero in our odd limit, so the quartic stationary variation there has the sign opposite to the boundary variation, again on both sides. Thus ten ovals here cost at least \(18+4=22\) real roots of the directional discriminant. Eleven cost at least twenty.

The common ray requires \(C\) indefinite. Choose real coordinates and overall scale with
\[
 F_3=\sigma(x^3+y^3),\quad
 F_5=a x^5+10q x^2 y^3+5p xy^4+r y^5,
 \qquad q>0,\quad \sigma=\pm1 .
\]
Indeed an indefinite cubic Hessian means one real and two conjugate simple cubic roots, projectively equivalent to those of \(x^3+y^3\). Its two null determinant rays are the axes. Use the horizontal one as the common ray. The mixed determinant coefficient then kills \(x^3y^2\), and the quintic determinant kills \(x^4y\). Simplicity gives \(aq\ne0\). Overall scaling and equal coordinate dilation permit the sign convention.

Use direction \((1,t)\). Divide the leading directional cubic by 20 to get
\[
 h=a x^3+q y^3+2t(3qxy^2+p y^3)
            +t^2(3q x^2y+3p xy^2+r y^3).
\]
The full ternary cubic in this normalization is \(h+(3\sigma/10)(x+t^2y)Z^2\). The ternary discriminant is proportional to
\[
 \operatorname{disc}(h) R(t)^2,\qquad
 R(t)=h(-t^2,1)=\alpha t^6-3pt^4-6qt^3+rt^2+2pt+q,\qquad \alpha=3q-a ,
\]
using degree eight homogenization for \(R\). Indeed for a generic binary cubic and a linear form the binary discriminant gives a singularity at infinity, and sharing a root with the linear form gives two line-conic intersection singularities. At a generic such pair these are distinct transverse nodes, so the resultant factor occurs at least twice (the two local singularity conditions are independent in the space of ternary cubics by constant evaluations). The two irreducible factors have degrees four and four in all coefficients, exhausting degree twelve with these multiplicities. Generic cubics of this type are smooth by the same singularity equations.

By 10-affine the binary discriminant has four nonreal roots. Since \(R\ne0\), at most twenty real roots are available in the limit. Thus the ten-oval case is impossible. In the eleven-oval case \(R\) must be real-rooted, and no additional nonreal singularities are allowed even above real directions. Specifically, a transverse nonreal line-conic node above such a direction continues into a nearby nonreal singular point at some nearby complex direction. Solve for the spatial critical point analytically near the node. Its critical value has an isolated zero in direction since the limiting discriminant is nonzero, so a zero persists under perturbation. For a generic real matrix with simple discriminant the direction must then be nonreal by uniqueness of the singular point on each singular fiber. This costs a conjugate pair beyond the four reserved roots.

At \(t=\infty\) the cubic is
\(y(3q x^2+3p xy+r y^2+(3\sigma/10) Z^2)\).
Thus \(\sigma=-1\), or the intersections on \(y=0\) are transverse and nonreal. At a finite root of \(R\), the cubic similarly factors by \(x+t^2y\). On \(x=-t^2 y\) the remaining conic restricts to
\[
 3\lambda(t)y^2-(3/10)Z^2,\qquad
 \lambda(t)=(q-\alpha)t^4+p t^2+2qt .
\]
This follows by differentiating \(h\) in \(x\). We prove that some negative root has \(\lambda<0\), giving the forbidden nonreal nodes.

For \(s>0\), half the derivative of \(R(-s)/s^2\) times \(s^3\) is
\[
 g(s)=2\alpha s^6+(1-3s^3)(ps-q).
\]
Let \(s_0\) be the smallest positive zero of \(R(-s)\). We show that
\[
 \lambda(-s_0)/s_0=(q-\alpha)s_0^3+ps_0-2q<0 .
\]
All root counts include multiplicity.

* For \(\alpha>0\), real-rootedness and zero sum of roots imply \(p>0\) by their sum of squares \(6p/\alpha\). Descartes gives at most two positive roots of \(R\), hence at least four negative. The derivative polynomial \(g\) has at most three positive roots by Descartes. Rolle therefore forces its first positive root \(s_1\) to satisfy \(s_0\le s_1\). Since \(g(0)<0\) and \(g(3^{-1/3})>0\), one has \(s_1<3^{-1/3}\) and \(ps_1<q\). These bounds suffice.
* For \(\alpha=0\), if \(p>0\) Descartes gives at most one positive root of \(R\), hence at least three negative, while \(g\) has exactly two positive zeros. Again \(s_0\) is at most the first one, \(\min(3^{-1/3},q/p)\). If \(p<0\) there are at most two positive roots of \(R\), and if \(p=0\) the degree drops to three with at most one positive root. In either case the two negative roots force \(s_0\le3^{-1/3}\) by Rolle. These inequalities give the same strict sign.
* For \(\alpha<0\), write \(k=-\alpha\). Positive stationary points of \(R(t)/t^2\) satisfy
\[
        -p=q/t+2k t^5/(3t^3+1).
\]
The right side is strictly convex, since the second derivative of the last fraction without \(2k\) is \(t^3(20+12t^3+18t^6)/(1+3t^3)^3\). Thus at most three roots of \(R\) are positive. At least three are negative, forcing at least two positive roots of \(g\). Here \(p<0\) by the same sum of squares. All positive roots of \(g\) satisfy \(s>3^{-1/3}\) and
\[
          -p=2k s^5/(3s^3-1)-q/s.
\]
The right side has strictly positive derivative on \(s\ge1\). Descartes gives at most two positive roots of \(g\). Thus its first positive root \(s_1\) lies below one and \(s_0\le s_1\) by Rolle. There
\[
 \lambda(-s_1)/s_1=(s_1^3-1)\big(q+k s_1^3/(3s_1^3-1)\big)<0 .
\]
The polynomial \((q+k)s^3+ps-2q\) is convex on this interval and negative at zero and \(s_1\), as required.

This excludes the common-ray case, completing the local affine bound near every odd limit with four marks and squarefree cubic part. The argument does not yet cover a repeated cubic factor here.

### A double linear factor

The affine bound twelve near an odd quintic with four simple marks also holds when \(F_3=x^2 y\) after coordinate changes. Use the central estimates of the paper in the subsection on a double linear factor. Namely
\[
 C=-4x^2,\qquad B=2y(F_5)_{yy}-4x(F_5)_{xy},\qquad B_0=B(0,1).
\]
The three coefficients cannot vanish together. Indeed \(B_0=0\) makes the vertical a simple root of \(F_5\) by the four marks, so \(A(0,1)<0\). Then \(\Delta\) has order exactly two at the vertical, and is negative nearby off the vertical by the expansion in the paper. In all cases the two-root annulus and admissible-direction bounds above apply.

For \(B_0<0\) the inner boundary is negative with at most two central ovals. There are at most seven admissible projective orders, or all eight. With at most seven, matching-sign cuts in antipodal pairs give at most six annular ovals. Here one need only split at the zeros of \(A\), since the inner boundary is negative throughout. With eight, the endpoint-turn argument at the outer boundary applies. Indeed to approach an admissible direction in a negative interval from an endpoint with \(B<0\) would cost an inadmissible root as before. Thus again there are at most six annular ovals.

For \(B_0=0\) the inner boundary is negative and at most three central ovals occur. At most six projective orders are admissible. Five or fewer give at most four annular ovals by the paired cuts. If all six remaining orders are admissible, each occupied sector of \(A<0\) has positive \(B\) at both endpoints. To see this, travel inward from the endpoint to an admissible root, stopping instead at the vertical if encountered first. An initially negative \(B\) must either reach zero strictly before the vertical, where \(\Delta\le0\), or persist up to the negative-discriminant neighborhood of the vertical. Both alternatives cost an inadmissible root distinct from the vertical. Thus the two endpoint turns apply in every occupied sector, giving at most five annular ovals.

For \(B_0>0\) there are four crossings of the inner circle, two near each vertical lift, with inward-to-annulus derivative positive for the normalized equation. At most one oval lies inside by the central estimate. There are two long inner negative intervals, separated by short positive intervals at the vertical. All admissible directions stay off the vertical. Matching intervals carrying such directions therefore still group by the limiting cuts split at both vertical lifts and at the zeros of \(A\). At a vertical lift the short positive interval separates the two long ones even when both limiting sides have \(A<0\). With all eight orders admissible the endpoint-turn argument applies as before, using the known derivative at an inner crossing. Thus at most six annular ovals occur.

To reach nine compact ovals would require six annular, two crossing the inner circle and one central. In that case the interior arcs join the two nearby crossings on each vertical side to one another. Indeed the central oval has two simple extrema in height, with the maximum over each horizontal slice of the local rectangle strictly negative just beyond either extremal height. This follows from \(g_{xx}<0\) and regularity as in the paper. These extrema approach the origin since the limiting central maximum function is positive for every small nonzero height. Thus an empty horizontal slice separates the two pairs of crossings inside the disk. To have two compact crossing ovals, the exterior arcs must also join each nearby pair separately.

Take a ray cutting one of the annular ovals twice transversely away from the short positive intervals. Neither joining arc can reach this ray. Cut the angular circle there. From each of its endpoints the joining arc initially runs **away** in angle from the short interval between its endpoints, since the radial derivative is positive. Its lifted angle therefore has a minimum and maximum interior to that arc. These require four turns in addition to the twelve spent on annular ovals. Thus all orders are admissible. But every occupied matching-sign sector has at least one nonvertical endpoint of \(A=0\), since four projective marks occur between successive vertical lifts counting an endpoint just once. The turn forced from that outer endpoint belongs to an arc meeting infinity, different from both compact joins. This exceeds sixteen, a contradiction.

The same interpolation argument as above transfers to singular curves. Only the pure cube or zero cubic remains outside these results for odd limits with four simple marks.

### A cube

Take \(F_3=x^3/6\), so \(H_f=W+A\) with \(W=x(F_5)_{yy}\). Any common real direction of \(A,W\) is a simple root of both. At the vertical, a zero of \(A\) requires \(F_5(0,1)\ne0\) by simplicity of the roots of \(F_5\) and Euler's identity, so the factor \(x\) is simple. At any other common direction shear \(y\) to make it horizontal, preserving \(F_3\). Then \((F_5)_{yy}=(F_5)_{xy}=0\) there. Since the matrix has rank one, the nonzero derivative of the determinant forces a nonzero angular derivative of \((F_5)_{yy}\). The number \(k\) of distinct complex projective roots of \(W\) is at least two, since a single root would give \(W\) proportional to \(x^4\), forcing \(x^3\mid F_5\). Repeated roots are real. Thus the local four-sheet argument of the paper in the cube subsection applies unchanged, since it requires only that \(A\) be nonzero at multiple roots. It gives \(m+r\le9-k+r/2\), where \(m\) counts circles and \(r\le4\) counts arcs inside the fixed small projection box of a regular perturbation.

Consider the closed exterior of the box up to the fixed large outer cutoff. Its limiting zero set is a forest of arcs with only transverse ordinary nodes. Indeed remove the common real linear factors of \(W,A\) in the radial equation \(W(e)+A(e)\rho^2=0\). The residual zero set is a graph in angle, since every positive root is simple in radius. It cannot contain a closed loop since the residual leading coefficient still has an unshared real mark. In fact a nonvertical common direction gives a multiple root of \((F_5)_y\), since both its first derivatives vanish there. This nonzero binary quartic allows at most two such directions. Even counting a shared vertical there are at most three.

Each removed oriented ray is a segment, meeting the graph at most once and transversely, so cannot create a cycle. All crossings of the box boundary are transverse by the local binomial calculation and those of the outer cutoff by the simple marks. A sufficiently small regular perturbation can only resolve those nodes and deform the regular arcs, by the Morse lemma with parameters and compactness. A forest cannot acquire a circle in such resolutions since a circle would trace a closed walk using each edge at most once. Thus every compact oval uses the box. Hence eight suffice unless \(k=2,r=4\).

In that case both roots of \(W\) are real double, each supplying four real ends. Indeed the only alternative multiplicities are three and one. The cluster at a triple root has just one real root over each real base endpoint by the simple binomial rescaling in the paper, giving \(r=2\). With two doubles, take a root and move on the direction circle toward a mark of \(A\) without encountering any intervening root or mark (choose a neighboring pair of different types). Along this arc \(-W/A>0\) because the central real ends exist. The square root gives an arc from the central box to infinity. It exits the box transversely by the local projection construction, and crosses the fixed outer cutoff transversely by simplicity of the mark. The intervening compact regular arc persists, so at least one interior arc belongs to an unbounded component. This subtracts one from \(m+r\le9\). The affine bound twelve follows as before.

## Additional support constraints in the nested case

Suppose the determinant is regular and the four infinity marks are on a nested pair, the inner chord being over \(Q\), with the continuous lift on the host disk making the matrix positive on its definite collar. These conditions hold for the nested case of 10-separation. Use \(x=1\) for the lift at infinity in the canonical chart. For **each** \(u\in Q\) and **every** affine line \(z+r u\) there exist \(r_-<r_+\) such that
\[
                 M(z+r_-u)<0<M(z+r_+u)
\]
in the definite ordering. In fact the projective line must leave the host disk by noncontractibility. Starting from infinity along either half of the line, before the first exit it meets the definite collar. The two affine signs are opposite by the homogeneous lift of odd degree three, and the ordering follows by taking the two extreme exits on the affine line. This argument only needs a regular definite collar, regardless of any further holes.

Consequently for any direction \(v\) with \(h_v(u)<0\), the cubic \(G_v(z+ru)\) has three **distinct real** roots for every \(z\), by the signs at \(r_-,r_+\) and at infinity. This gives a direct test with all lower layers allowed. In particular on the centered line, if the quartic has been removed, the notation of the opening section gives
\[
                L_v(u)>0,\qquad
                27(-h_v(u))c_v^2 <4L_v(u)^3 .
\]
The inequalities pass weakly to any coefficient limit preserving the open leading conditions.

Here is a separate constraint in the removable case. Write \(v=(1,t)\), \(J=l+mt\), \(K=m-lt\), \(I=1+t^2\). Put \(L_v(x,y)=P(t)x+R(t)y\), and form the cubic
\[
                    N(t)=J P(t)+K R(t).
\]
A finite singularity of \(G_v\) in either nonsplit interval requires \(J N(t)\le0\), strictly if the spatial point is nonzero. Indeed the derivative of \(h_v/20\) along \((J,K)\) is a quadratic with sign \(J\) and is definite there. Dividing by three gives \(Jx^2-\operatorname{Re}((1+it)^2(J+iK)(x+iy)^2/\kappa^2)\). Since \(J+iK=I\kappa/(1+it)\), its matrix trace is \(J\) and determinant \((J^2-I^2)I/|\kappa|^2\), positive exactly on these intervals. Now use the affine gradient equation. The weak constraint holds for limiting singularities of nearby matrices at every interior nonsplit direction because squarefree leading cubics prevent escape of singular points to infinity.

Write the real distinguished slopes as \(d<c<a<b\), where \(a,b\) have sum \(m\), \(c,d\) sum \(-m\). Assume the nested signs of 10-harmonic, with the polar \(L_v(1,s)\) negative at the two inner slopes, positive at the outer two. At a distinguished slope, \(J=\pm I\) and \(K=Js\) with \(s\) the paired slope. Thus the signs of \(N\) in increasing order are \(-,+,-,+\). In particular \(N\) has simple roots \(\alpha\in(d,c),\beta\in(c,a),\gamma\in(a,b)\). Every further limiting real discriminant root must lie in \([\alpha,\gamma]\), except possibly additional roots at the distinguished outer directions themselves or in the split interval through infinity.

In fact both exceptions disappear in the generic matrix smoothing with this nested arrangement. At the outer slopes the affine derivative along the double spatial root is a positive constant plus a nonnegative square by the leading \(k>0\) and \(L_v(1,s)>0\). The sole projective node is therefore the one at infinity, nondegenerate with nonzero direction derivative. Just one nearby discriminant root can converge there. In the interior of the split interval through infinity the leading cubic has two roots in \(Q\), with strict negative value at some lifted \(u\in Q\). This persists near each such direction. The line test above then excludes any real affine singularity for every nearby smoothed matrix, since a line parallel to \(u\) through the singularity would have a multiple root. There is no singularity at infinity there. A real simple discriminant root would have a unique, hence real, singularity. Thus all sixteen remaining roots in the setting of 06-christoffel have limiting slopes in \([\alpha,\gamma]\).

One strengthening for further definite nodes uses the real negative intervals of the scaled octic \(a(t)\) of 06-christoffel, writing it here as \(A_*(t)\). Direct substitution in the determinant formula of 10-c4 gives, up to a positive constant,
\[
 I|\kappa|^2 A_*=(I^2+K^2)N^2+(I^2-J^2)(K P-JR)^2.
\]
Assume the cubic term is squarefree and all real octic roots simple. Thus \(A_*\) is strictly negative at \(\alpha,\gamma\) and positive on the split intervals. At either sign switch between saddle and definite labels of the twenty real directions there must be a full negative interval of \(A_*\), as in 06-christoffel. If the two nonsplit intervals each have only two octic zeros then the switch gaps necessarily contain \(\alpha,\gamma\) respectively. Every remaining node must therefore be a saddle. Indeed all sixteen are strictly between those two values because \(A_*<0\) there, and all labels between the switches agree with the two inner distinguished labels. More generally this conclusion holds when the intervals from \(\alpha\) to \(c\) and from \(a\) to \(\gamma\) each contain just one octic zero. Thus a nested arrangement with five or nine inner ovals requires an extra negative interval in one of these restricted ranges. This does not yet exclude that possibility.
