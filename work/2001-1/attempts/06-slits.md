# [2001-1](../../../catalog/2001/2001-1.json) · A triple leading root and three directions at infinity

**29 December 2026. Candidate exclusion.** Suppose the quintic is even in $y$ and its leading form is $a x^5+b x^3 y^2$ with $b\ne0$. I claim **at most twelve affine components**, allowing singular curves. This treats the vertical triple-root case of three infinity directions. The case of a smooth or singular double direction with $xy^4$ present requires a different argument.

Use the normalization bound in the reflection appendix. Thirteen requires geometric irreducibility, precisely three real directions at infinity and equality throughout the normalization count. Thus $ab>0$. By sign, scaling, translating $x$ and if necessary replacing $f$ by $-f(-x,y)$, the determinant has the form
$$
 H=(P+3xT)(Q+rT)-w^2 T,\qquad T=y^2,\quad
 Q=x^3-\delta x+d,\quad w=Q',\quad r\ge0
$$
with $P$ cubic of positive leading coefficient. At vertical infinity the projective curve has multiplicity at least two, with quadratic term $3rXZ$ in the chart $[X:1:Z]$. Equality forces an ordinary node with two real branches. Indeed, to recover all defects by extra branch ends requires $m-1=\delta_v$ for $m$ branches all real. The sum of their pairwise intersection numbers is at least $\binom m2$, and a singular unibranch point has positive defect. Thus $r>0$.

There are four real marked points on the normalization at infinity. They must occur on a single real circle, and all other singularities must be solitary ordinary nodes. Cutting that circle gives four unbounded components. Hence thirteen requires nine compact ones. Each compact component meeting the axis spends at least two intersections with the axis. This follows for an isolated point by multiplicity, and for a regular oval by parity. Isolated or regular compact components disjoint from the axis occur in reflected pairs. Write $p$ for their number of pairs. Then $p\ge3$.

The marked normalization circle has two points fixed by reflection, namely the vertical branches, distinguished by their tangent lines. The reflection exchanges the other two marks, hence has no other fixed points on this circle. Indeed a nontrivial involution of a circle with fixed points is orientation reversing with exactly two fixed points. Quotienting this circle by the reflection gives a closed interval. The meromorphic abscissa $x=X/Z$ on the normalization takes endpoint values $0,\infty$ there. The vertical branch tangent to $X=0$ has $X/Z\to0$, the one tangent to $Z=0$ has $X/Z\to\infty$ in the real projective line. The other marks give one additional interior pole. For every $x<0$ the marked circle supplies a positive $T$. To see this, the number of points of the quotient interval over a regular value on that ray is constant modulo two, by continuity and the absence of endpoint values. At large negative $x$, $H$ has precisely one positive root in $T$ since $PQ>0$ and $3rx<0$, and that pair lies on the marked circle. Pass to all negative values by compactness. None of the points obtained can be on the axis.

A compact off-axis pair projects by $(x,y)\mapsto(x,T)$ to one oval or isolated point. Each such projected component costs two real roots counted with multiplicity in
$$
 \Delta=(rP+3xQ-w^2)^2-12rxPQ .
$$
At either abscissa extremum a vertical root must be double. An isolated point has discriminant order at least two by completing the square. Neither can be over zero, since that fiber is linear in $T$ and cannot vanish identically. No such component can meet $x<0$ either, since its extremal double root there would leave no room for the marked circle. Thus these projected components occupy disjoint intervals or singleton abscissas strictly to the right of zero. The two roots over the interior of each interval both belong to the oval by the two arcs from minimum to maximum. Immediately outside the intervals and on both sides of each singleton $\Delta<0$, by simplicity of the extrema and the definite quadratic part at an isolated point. At a regular extremum simplicity follows from $H_x\ne0$ and the quadratic degree in $T$.

Now $\deg\Delta=8$ with positive leading coefficient, so two further roots are needed before and after the projected components. This forces $p=3$. The three remaining compact components exhaust the six axis intersections, so in particular $Q$ has all roots real. Between the two further discriminant roots, on the part with $x>0$, we have $P Q>0$ throughout, both on the projected components and in the gaps of negative discriminant. In fact both factors are positive. If both were negative the discriminant would be nonnegative by $(rP+3xQ-w^2)^2\ge12rxPQ$.

At each of the six required folds, counted with multiplicities, the double root in $T$ is positive. Hence
$$
 rP(x)=\big(|w(x)|-\sqrt{3xQ(x)}\big)^2=:\Phi(x).
$$
Indeed $w^2$ equals $(\sqrt{rP}+\sqrt{3xQ})^2$ there. This factor of the discriminant has the full multiplicity since both square roots are positive. All six equalities occur in a single component of $\{x>0,Q(x)>0\}$. The following lemma contradicts Rolle's theorem applied four times.

## Fourth derivative test

**Lemma.** For a monic depressed real-rooted cubic $Q$, one has $\Phi^{(4)}>0$ on $\{x>0,Q(x)>0\}$.

First assume $zQ(z)$ has four distinct roots. Normalize the largest to 1 by positive scaling, which preserves the fourth-derivative sign. Write $Q=z^3-3m^2 z+d$. Here $1/2<m<1$, $d=3m^2-1$, and the two other roots sum to $-1$. Put slits $L,R$ on the first pair and last pair respectively of the ordered roots of $zQ(z)$. Take
$$
 B(z)=Q'(z)\sqrt{zQ(z)}
$$
on their complement, with square root asymptotic to $z^2$. The square root is positive to the right of $R$ and negative in the central gap. Thus $B(x)=|w(x)|\sqrt{xQ(x)}$ at the points in question. Let $g(s)=\operatorname{Im} B(s+i0)$, which is $-w(s)\sqrt{-sQ(s)}$ on $L$ and $w(s)\sqrt{-sQ(s)}$ on $R$. This follows by multiplying the four principal square roots. Cauchy's formula on a large circle with slit contours gives
$$
 \frac{\Phi^{(4)}(x)}{24}
 =12-6\sqrt3+\frac{2\sqrt3}{\pi}
 \int_{L\cup R}\frac{g(s)}{(x-s)^5}\,ds .
$$
Indeed $B(z)\sim 3z^4$, the slit terms for $B^{(4)}/24$ are the jumps integrated left to right against $(s-x)^{-5}/(2\pi i)$ and the endpoint circles vanish. The remaining polynomial $w^2+3xQ$ has leading coefficient 12.

The right slit lies in $s\ge0$, with $Q\le0$. Its contribution is positive in either case. Integrate $w\sqrt{-Q}=-\tfrac23((-Q)^{3/2})'$ by parts against $\sqrt{s}/(x-s)^5$. The boundary terms vanish and the derivative of the weight is $(x+9s)/(2\sqrt{s}(x-s)^6)>0$.

The left slit lies in $s\le0$, with $Q\ge0$. If $x>1$, any negative contribution comes from $s=-r$ with $r\ge m$. We have $r\le2$ there and
$Q(-r)\le-r^3+3r+2\le4$. Thus the magnitude of the negative part is at most
$$
 \sqrt8\int_0^\infty\frac{3r^2}{(1+r)^5}\,dr=\frac{\sqrt8}4 .
$$
Even after multiplying by $2\sqrt3/\pi$ this is less than $12-6\sqrt3$.

The other case requires that $Q$ have two positive roots, with $0<x<q_2<m$ for the smaller of these. The left slit now runs from the negative root to zero. Pair each negative contribution at $s=-m/v$ with $s=-mv$, $0<v<1$. The latter belongs to the left slit and
$$
 Q(-mv)-Q(-m/v)=m^3(1/v-v)^3\ge0.
$$
The absolute ratio of the negative term to the positive one, including the two Jacobians, is
$$
 \left(\frac{x+mv}{xv+m}\right)^5
 \sqrt{\frac{Q(-m/v)}{Q(-mv)}}\le1.
$$
The rest of the left slit contributes nonnegatively.

The resulting positive lower bound for $\Phi^{(4)}$ is uniform. Approximate an arbitrary depressed real-rooted cubic by ones with distinct nonzero real roots. At fixed $x>0$ with $Q(x)>0$, $w(x)$ cannot vanish by interlacing (the positive stationary point is a minimum with nonpositive value). The derivatives pass to the limit there. This proves the lemma.

## A horizontal double direction

**Further candidate exclusion.** Assume the even potential has leading form $a x^5+xy^4/4$, $a>0$. Thirteen components are again impossible. This uses the smooth exclusions in the reflection appendix and the nested calculation of 06-ordered, 10-nested and 10-upper. Together these two leading cases exhaust the possibility of three distinct directions in the reflection class, after scaling and a change of sign. Use the form
$$
 H=(P+q''T/2)(q+rT)-T(q'+T)^2,\qquad r=3x+b,
$$
where $q$ has degree at most two and $P$ is cubic with positive leading coefficient. As before equality requires saturation of the normalization argument. Thus all affine singularities are ordinary solitary nodes, and the three infinity points have all real preimages, on one normalization circle. The horizontal direction $p$ can be smooth or an ordinary crossing with two real branches. The other two are simple.

**Smooth horizontal direction.** Here $q$ is quadratic. First smooth in the parity-preserving space of cubic matrices of the appendix, splitting the infinity tangency into two real marks. This requires a negative leading cubic perturbation in $q$. A constant change in the same entry independently controls the at most one double $q$ root on the axis. At any rank-one node off the axis, $q+rT\ne0$. Otherwise $q'+T=0$ but stationarity in $x$ would require $q'+3T=0$. At these nodes and any axis $P$-double node the first diagonal can be prescribed by cubic interpolation at the nodes followed by averaging under reflection, as in the appendix. Rank-zero nodes open by genericity, as constant diagonal variations suffice to avoid each definite derivative plane. Thus we obtain a smooth M-sextic of case 2, four infinity marks on one oval. The perturbation has unchanged leading diagonal $P$ coefficient, and the mirror has two simple directions, by persistence of its simple directions and disappearance of its double one.

Recall the preliminary ordering argument for case 2. The axis marks pair as $(12)(36)(45)$ and slots 4 and 5 have the same label. Exactly two of the first four marks are $P$ marks. One $q$ mark, either the first or last, escapes to infinity as we return to the original potential. An axis collision in the affine chart must be $(12)$ or $(45)$. If $(12)$ is a $P$-double, the escaping mark must be 6, but then marks 3 and 4 have label $q$, forcing 5 to be $q$ also. This is impossible. If $(45)$ is a $P$-double, it is an isolated point surrounded by positive determinant inside the host. Yet its coefficient of $T$ is $q''q/2-(q')^2<0$ at that point by real-rootedness and $q\ne0$. Here real-rootedness follows from convergence of the two bounded $q$ marks. Thus there is no rank-one $P$-double node.

Now repeat the smoothing within the potential family. The same perturbation of $q$ and a cubic perturbation of $P$ suffice. The rank-one off-axis pairs have distinct abscissas by degree three in $T$ and there are at most four such pairs by the preliminary smoothing. Hence true Hessian perturbations give the prohibited smooth case 2.

**Crossing horizontal direction.** Here $q=q_0-\lambda x$ with $\lambda>0$ by the two real tangent lines at $p$. There are nine compact components. Exactly one meets the axis, because its finite intersection budget is four and the count is odd. There are therefore four off-axis pairs. To open finite nodes choose
$$
 q_s=q+s(x^2+A_1x+A_0)-\eta s^2 x^3,\qquad
 P_s=P+sP_1,\qquad r_s=r+sB_0
$$
for $s>0$, $\eta>0$, with $P_1$ an arbitrary cubic. At rank one the off-axis pair abscissas are again distinct, and a change in $P_1$ has nonzero effect. A rank-one axis node must be a $P$-double at some $p_*$. At the same abscissa the point $T=\lambda$ necessarily gives an off-axis node pair, since $H=P(q+rT)-T(T-\lambda)^2$. They have rank one, since if $q+r\lambda=0$ the quadratic part there would be degenerate. At these two sites $q$ and $q+r\lambda$ have the same strict sign, opposite that of $P''(p_*)$ by negative definiteness of the local quadratic terms in the respective plane coordinates. Thus a single sufficiently large value of $P_1(p_*)$ of that common sign gives both determinant differentials positive. Interpolate at up to four abscissas and impose the open generic rank-zero conditions as before.

In the chart $[1:Y:Z]$ the determinant near $p$ has leading quadratic in $(Y,Z,s)$
$$
 20a(3Y^2-\lambda Z^2+sZ-\eta s^2).
$$
Hence both new infinity points are real and simple, and the value at the nearby critical point has leading term $20as^2(1/(4\lambda)-\eta)$. We may prescribe either sign. Choose the smoothing that splits the marked normalization circle into two circles. Indeed removing the two preimages of the node from this circle gives two arcs. Each joins ends from different local branches, so precisely one of the two local smoothings closes both separately. The two choices are obtained by the Morse lemma at the nondegenerate critical point. This analysis and the finite node openings give a smooth M-sextic, since no other projective singularities exist and all complex critical points in the node neighborhoods continue uniquely.

The four marks now meet at most two ovals. One marked oval, two exchanged ovals, or two nested ovals are excluded by the indicated smooth results. Two disjoint invariant marked disks are impossible. The center $[0:1:0]$ is exterior since infinity meets no nested pair and has negative determinant there. Each disk meets the infinity line in an invariant interval with endpoints exchanged by reflection, hence contains horizontal infinity. This contradiction completes the three-direction exclusion.

The remaining affine possibility for thirteen in the reflection class has four transverse marks on a single normalization circle, with a loss of one real component. These arguments do not resolve that case or the general quintic maximum.
