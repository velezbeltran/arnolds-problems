[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate improvement when $8\mid n$

## Two balanced doublings retaining the first set of pairs

Take $n=2q$, $q=4r\ge8$. With $f(k)=1+\lfloor k(k-3)/6\rfloor$ from [01-angular-grid](01-angular-grid.md), the claimed lower bound is
$$
 M(n)\ge f(n)+3n/8=n^2/6-n/8+O(1).
$$
Here we work in a chart with no input line at infinity. Choose a generic angular phase $\alpha$ and write $t_s=\alpha+s\pi/q$ modulo $\pi$. Let $H$ be the horizontal line $y=0$, with angular parameter $x=\tan t$. All relevant abscissas are finite. The idea is to reuse the double hits formed by one balanced construction on this same transversal in a second doubling.

### The first doubling

Start with $q/2$ lines $L$ obtained from the angular family with signed projective excess of magnitude $f(q/2)$. Take the old infinity to $H$, making the hits there exactly the even-indexed $t_s$. Indeed the original equally spaced normal directions give equally spaced hit angles, which we can rotate. Tilt each hit very slightly toward the corresponding angle $t_{4j+3}$, moving $t_{4j+2}$ forward and $t_{4j+4}$ backward. This is possible by perturbing the individual lines, keeping the projective signs. Choose the extension of these coordinates off $H$ so all old lines are nonvertical and no two parallel. For clarity, the line at infinity of this chart goes through the point at infinity of $H$ and can avoid all finitely many old vertices. A shear along $H$ makes all lines nonvertical.

Use the balanced formula of [04-seed](04-seed.md) with $q/2$ new lines $B$ of form
$$
 y=x\sin\phi_i+\cos\phi_i,\qquad
 \phi_i=4\pi i/q+\beta,\quad 0\le i<q/2,
$$
scaling $L$ by replacing $y$ by $\delta y$ with $\delta$ small and positive. Choose $\beta$ so that **the antipodal pairs of $B$ hit $H$ at $t_{4j+1}$**. Indeed their angles are $\beta+4\pi i/q+\pi/2$ modulo $\pi$. The $B$ pair crossing abscissas are precisely among the odd columns $\tan t_s$, since a pair $i,j$ has abscissa $\tan((\phi_i+\phi_j)/2)$. Thus the $L$ hits strictly interlace the columns, and every column has the correct parity for the balanced count once the old color orientation is chosen.

Here are details of that choice and the sweep convention. For $b$ even and graphs $M_i=x\sin(2\pi i/b+\beta)+\cos(2\pi i/b+\beta)$, at pair $i,j$ the product of the other factors $y-M_k$ has sign $(-1)^{j-i-1}$ for $i<j$, by the identity in [04-seed](04-seed.md). Hence the signed sweep term is the sign of the old product at that crossing times $(-1)^{i+j}$. The old product there has its sign on $H$ by scaling and strict separation. These terms are all equal by interlacing. At the antipodal double hits the sign on the flanking intervals equals this common sign, since the graph product on $H$ off the hits has sign $(-1)^{b/2}$. To make this agree with the old majority, one can choose between two rotations of the initial grid differing by one index, keeping exactly the same unperturbed set of $L$ hits. The cyclically shifted arrangement swaps which intervals are majority along $H$ by alternation, and has the same absolute projective excess. Small tilts preserve this choice at the separated columns.

The old pair terms persist since the new factors all have the same sign at each escaping old crossing. Mixed terms cancel by alternation separately on each old line, since their number per line is even. In the no-infinity convention the sweep has one initial signed term for the even total. This remains unchanged because every added graph has positive vertical derivative and their number is even. Simplicity and the absence of parallels follow for small scale, as the old lines approach distinct verticals, away from graph crossings. Thus the $q$ old lines $L\cup B$ now have signed excess $\tau f(q)$, with $\tau\in\{1,-1\}$, since $f(2b)=f(b)+\binom b2$. Every double hit on $H$ has adjacent signs $\tau$.

### The second doubling

Rescale all old lines by replacing $y$ by $\rho Y$, with $\rho>0$ sufficiently small after fixing the first construction. Add the $q$ graphs $T$
$$
 Y=x\sin\theta_i+\cos\theta_i,\qquad
 \theta_i=2\pi i/q+\alpha,\quad 0\le i<q.
$$
Pair $i,j$ has abscissa $\tan t_s$ for $s=i+j\pmod q$. The antipodal pairs hit $H$ at the even columns because $q/2$ is even. Every pair at an odd column has nonzero height. At a column $s=1\pmod4$ the only old lines meeting $H$ there are one antipodal $B$ pair. Their scaled product at that column is positive for any nonzero height, whereas on $H$ it is negative immediately on either side. Hence the old product at any new crossing there has sign $-\tau$. All other old factors have the same signs as locally on $H$. The two neighboring even columns have old sign $\tau$ because there is no intervening hit. At column $3\pmod4$ the old sign is $-\tau$ since each adjacent gap contains exactly one $L$ hit. Thus every new crossing contributes $\tau$. In particular no new crossing lies on an old line.

All old crossings away from $H$ escape, preserving their terms. At an old crossing on $H$ the added product has sign $(-1)^{q/2}=+1$, so that term also persists. For mixed crossings on an old line with a simple hit on $H$, the same cancellation by alternation applies. On an old line in a double hit, the new graph heights at the limiting column come in opposite pairs with no zero. Hence exactly $q/2$ mixed crossings are above the axis and $q/2$ below, separately even. On either side all other old factors have fixed signs, including the partner of the hit. The new factors restricted to this old line have strictly positive derivative in $Y$ for small $\rho$. The mixed terms therefore alternate and cancel on each side. The initial signed term is unchanged as before. These separations also prove simplicity, and slopes of the old lines diverge so no new parallels occur.

The projective excess is now $\tau f(n)$ by the same recurrence. On $H$ the old doubles retain their adjacent signs because the new factor product is positive. New doubles at even columns have old sign $\tau$ and the same positive graph product on either side. Thus all $q/4+q/2$ double hits add $\tau$ each, proving the bound on taking $H$ as infinity. This argument has no optimality implication. Further iterations require a different verification of the singleton positions.

## Iterating on contracted angular pairs

In fact for $n=2^d m$, $d\ge1$, with $4\mid m$ we have
$$
 M(n)\ge f(n)+(n-m)/2.
$$
The case $m=2$ works as well. This includes a known special case. [Belëv, Parpalak and Utkin](https://parpalak.com/download/arnold.pdf), §6.5 pp. 27–28, already describe defect-preserving elliptic wrapping on wiring diagrams of size divisible by four, and discuss straight realization by tangents and radial lines for their simplest class $n=2^j$, $k=n/2-1$. The point here is to give explicit compatible straight seeds and justify all successive counts. The separate two-step argument above covers $m\equiv2\pmod4$ when $d=2$ as well, but the argument below does not extend that parity in general.

For $m\ge4$ start at the angular grid with offsets $1/6$ in grid units, and replace its angles by
$$
 t_i=(i+1/6+(-1)^i\eta)\pi/m,\qquad 0<\eta<1/2.
$$
Use the updated rows $(\cos t_i,\sin t_i,-\sin3t_i)$. The determinant signs do not change. In a triple of even index sum the perturbation of the sum in grid units is $3\eta$ or $-\eta$, and in a triple of odd sum it is $-3\eta$ or $\eta$. The baseline sum is the index sum plus $1/2$. Since multiples of $m$ are even, both kinds of sum stay between the same consecutive multiples. The ordered angle differences stay in $(0,\pi)$. The signed count remains $f(m)$, for instance by continuity of the projective arrangement throughout the deformation. On the original infinity line at $(\sin t,-\cos t,0)$ the product sign is negative between $t_{2j}$ and $t_{2j+1}$, by counting negative sines, and positive between those pairs. Thus we have arbitrarily close pairs of simple hits centered at angles spaced $2\pi/m$ apart, with majority sign in the large gaps. Take the same chart change to $H$ as before.

Choose $\eta$ so close to $1/2$ that each paired hit is within $\pi/(2n)$ of its center. For a current size $b$, initially $m$, the centers (of still split pairs or of already formed doubles) are spaced $2\pi/b$ apart. Use the next $b$ graphs at angles $2\pi i/b+\beta$ with $\beta$ chosen so that the antipodal double hits occur **midway between successive centers**. As $4\mid b$, these new hits lie at even columns and the previous centers at odd columns. The common rotation of the initial configuration can avoid infinity at all the finitely many columns.

At every step the old product sign between centers is its majority sign $\tau$. At a split pair center its sign on $H$ is $-\tau$. At an old double center the two relevant old lines have opposite slopes of the same magnitude, since they were created as an antipodal pair and only common positive vertical rescalings have been made since. Thus the old sign off $H$ at any bounded nonzero new crossing there becomes $-\tau$ for sufficiently small scale. All old doubles are away from the new antipodal columns. Therefore exactly the same signed sweep as in the second doubling applies. In particular the mixed cancellation at a retained double uses that $b/2$ is even. We obtain signed excess $\tau f(2b)$, all doubles have flanking sign $\tau$, and the graph product on $H$ away from its hits is positive. The new set of centers is equally spaced at half the former angular spacing. This proves the induction, with the vertical scales chosen successively. There are $m$ surviving single hits and $(n-m)/2$ double hits at the end. Taking $H$ as infinity gives the asserted gain.

For $m=2$ start with two simple hits close together and the two corresponding lines in general position. The signed projective excess is zero, so the initial sign of the only graph-pair term may be either sign. Its antipodal hit is in the long gap. The first doubling gives absolute excess one, and the product along $H$ away from the two initial single hits and the new double has this same sign on the long-gap portions, by the antipodal formula. Thereafter $4\mid b$ and the preceding induction applies.

## Stronger starting pairs for the odd core

The following subsumes the preceding bounds. For $n=2^k t$ with $k\ge2$ and $t$ odd,
$$
 M(n)\ge R(n)+n/2-t,
$$
where $R$ is the recurrence of [04-recursion](04-recursion.md). For $t=1$ use the preceding $m=2$ construction. Otherwise begin with $m=2t$ lines. We need **majority** short intervals at the start, because $m/2$ is odd and the graph product on $H$ will be negative in the first doubling.

Use the even case of the reciprocal construction in [04-recursion](04-recursion.md), with $r=t$. First prescribe limiting angular hits of the old $A$ lines at $j\pi/t$, $0\le j<t$, and those of the $t$ added graphs at
$$
 v_i=(i-1+u)\pi/t,\qquad 1\le i\le t,\qquad 1/2<u<1.
$$
Take $x_i=-\cot v_i$ and $D_i=1+x_i^2$ without a perturbation. The pair at $i<j$, $s=i+j$, has abscissa $-\cot((s-2+2u)\pi/t)$. It lies strictly in gap $s-1-t\mathbf1_{s>t}$ and the height has sign positive for $s\le t$, negative otherwise. Thus all required inequalities are strict. We can replace the old angles by $j\pi/(t-d)$ for sufficiently small $d>0$ after fixing $u$, preserving the gaps and the ordered hits. Choose old offsets with signed score $-R(t)$ by [04-recursion](04-recursion.md), and take the old scale sufficiently small. The signed proof there now applies verbatim, giving normalized signed excess $+R(2t)$.

On $H$, the hit of graph $i$ is immediately followed by old hit $i$ cyclically. The short interval between them has positive sign, since there are $2i$ earlier hits in normalized angular order, with the last interval understood cyclically. The long intervals are negative. Take $u$ sufficiently close to one and then $d$ sufficiently small to place the paired hits arbitrarily close to the equally spaced centers $i\pi/t$. Move each nominal center slightly backwards by the same amount, smaller than $(1-u)\pi/t$, so the hits strictly straddle their centers. A common rotation avoids all infinities as before.

At the first doubling, $b=m=2t$. The antipodal columns have **odd** index and fall in the negative intervals, and the even columns fall at the split centers in positive intervals. Thus every new crossing contributes $+1$ by the signed sweep, and mixed terms cancel since all old hits are simple. On $H$ the new product is negative off the hits, changing the long intervals to majority and making the new double hits favorable. Subsequent sizes $b$ are divisible by four, exactly as in the preceding induction. The projective count is $R(n)$ by $R(2b)=R(b)+\binom b2$. The $2t$ singletons survive, and all $(n-2t)/2$ double hits are favorable, proving the formula.
