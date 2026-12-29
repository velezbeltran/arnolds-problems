# [1983-5](../../../catalog/1983/1983-5.json) · Double runs ending at a double ray

29 December 2026. Additional sector family in the fan of [14-radial](14-radial.md). In the notation of [15-double-run](15-double-run.md) replace $n=3J+2$ by $n=3J+1$, $J\ge1$. This contributes the additional leading saving
$$
 \sum_{J\ge1}\frac{2+2J}{4\pi^2 n(2n+1)(2n+3)}
$$
for negative maxima plus right folds with negative numerator, taking any finite cutoff first.

Take coprime $P,H$ satisfying
$$
 P/(n+1)<H<P/n,\qquad P-nH<d-2P<H.
$$
As in 15-double-run take positive vectors $p,h$ of these sizes with $\det(p,h)=1$, discarding bounded strips at all inequalities to have coordinatewise comparisons, at $O_J(d)$ cost. Put
$$
 w_j=p-jh,\quad q_j=2w_j,\quad a_j=2w_j-h,\quad z=3w_J-h.
$$
In clockwise order use
$$
 p+h,\quad w_0,a_0,w_1,a_1,\ldots,w_{J-1},a_{J-1},w_J,z .
$$
Successive determinants are $-1$. The $w_j$ are double rays since $3|w_J|=|z|+H>d$ and $2P<d$, and all others single since $|a_{J-1}|>2|w_J|$ and $2|p+h|>d$. All are consecutive since $|w_J|+|a_{J-1}|=|z|+2H>d$ and $2P+H>d$. In particular
$$
 |z|>|q_0|>|a_0|>\cdots>|a_{J-1}|>|q_J|.
$$

Isolate the sector from $p$ to $z$ with strong endpoint bends, then use tiny generic angular bends. In basis $p,-h$ its hull is $0q_0 z$ since all successive terminal points before $z=(3,n)$ lie on the row $(2,i)$ from $i=0$ through $2J<2n/3$. The origin sectors force the edges of that row, so the remaining triangles are $q_j a_j z$ and $a_j q_{j+1}z$ for $0\le j<J$. There is no horizontal edge on the affected faces.

Require $z_y$ odd. Negate each $a_j$ coefficient and replace $f_p(U)$ and $f_{w_J}(U)$ by the corresponding $f(-U)$. These substitutions preserve the terminal signs. For the first and last double rays this is a common character on their two sectors each, since $(p+h)+a_0=3p$ and $a_{J-1}+z=5w_J$, with just one of each neighboring pair negated. At $p$ neither sector has positive numerator. At $w_J$ both neighbors are above its terminal, so each sector has one positive numerator. Their combined charge is preserved even if both exchange sides.

At $0<j<J$, both neighboring single rays are negated. As in 15-double-run apply $Y\mapsto-Y$ on $w_j$ when $h_y$ is odd and $(X,Y)\mapsto(-X,(-1)^{z_x}Y)$ otherwise. Each character negates $Z^h$ since $\det(z,h)=3$, hence works simultaneously on both sectors. Their one positive numerator on the left stays left if $h_y$ is odd and becomes right otherwise. All radial stationary tests survive, and ordinary nonradial tests are sign independent.

On every residual triangle this change acts by $(X,Y)\mapsto(-X,(-1)^{z_x}Y)$. In $q_j a_j z$ the middle ordinate is at $q_j$, with the right horizontal ray entering the triangle, so the bad right fold becomes left. In $a_j q_{j+1}z$ the even-even vertex is lowest, so the numerator stays negative. This saves $J$ when $h_y$ is odd and one otherwise.

For compatibility, the first double ray alone has both neighbors below its terminal, so no other double run can start internally. Distinct runs have disjoint interior since an interior start would be necessary for overlap and $p,a_0$ determine $H,J$ and the end type. The first saving of [13-single](13-single.md) needs the clockwise neighbor above and the other below, absent here. For each $j<J$ the second chain step $3w_j-2h$ has size at least $|z|+2H>d$, while the final $w_J$ already has the first step above. This rules out earlier clockwise chains and both the threefold and fourfold endpoint modifications. No row of [11-row](11-row.md) can enter these double rays. In [15-quad-run](15-quad-run.md) each interior double ray has both neighbors below but the second chain step is present, so it cannot be $p$ here. Conversely no quadruple ray occurs here. The unchanged preceding slope $p+h$ cannot be an altered interior ray of any of these rules as its successor is $p$, which has both neighbors below and lacks a second step. Likewise $z$ has predecessor $w_J$ with both neighbors above.

The same triangle area $d^2/[4n(2n+1)(2n+3)]$ and parity densities as in 15-double-run apply. Indeed the tests on $z_y$ and jointly $z_y,h_y$ give mean primitive densities $4/\pi^2$ and $2/\pi^2$ in the two coordinate conventions by the odd determinant. Count one plus a possible $J-1$ further savings, then choose the better convention for all families together.

## A triple before the end

There is a further additive gain $1/(336\pi^2)$ using
$$
 P/4<H<P/3,\qquad 2(P-3H)<d-2P<H.
$$
Take $p,h$ as before. Write $w=p-h$ and take consecutive clockwise rays
$$
 p+h,\quad p,\quad a=2p-h,\quad w,\quad r=3w-h,\quad b=2w-h,\quad c=3w-2h .
$$
The terminal points at $p,w,b$ are respectively $q=2p,z=3w,B=2b$. Indeed $|q|<|z|<|B|<d$, with consecutive differences $P-3H>0$. Each consecutive determinant is $-1$ and all consecutive sums of degrees exceed $d$. For the last two pairs use $|b|+|c|=5P-8H>2P+H>d$ and $|r|>|c|$. Thus $b$ is double since $|b|>P$ and $w$ is triple since $4|w|>|z|+H>d$. The other rays are single and
$$
 |a|<|q|,\qquad |c|<|r|<|z|.
$$

Isolate the cones from $p$ to $w$ and from $w$ to $b$ by strong bends at those three rays. Their hulls $0qz$ and $0zB$ have normalized area six each, with $z$ the midpoint of $qB$. In the first, $a=q/2+z/3$, in the second $r=z/3+B/2$. The origin sectors use area five in each, leaving precisely $qaz,zrB$ as residual triangles.

Require $w_y$ odd. Negate $a,r$ and use $f(-U)$ at $p,b$. This works simultaneously on both sectors at each of those double rays since $(p+h)+a=3p$ and $r+c=3b$. Both neighbors are below each respective terminal, so there are no positive numerators there. At $w$ the argument is unchanged and the two neighbors negated, consistent since $a+r=5w$. Multiplicity three has one positive numerator on each side, so the combined charge stays the same. As before the radial tests persist. In $zrB$ the even-even point is highest, so the numerator remains negative. In $qaz$ the even-even point is middle and the right horizontal ray enters. Negating $a$ alone acts by the reflection $X\mapsto-X, Y\mapsto(-1)^{z_x}Y$ since $z_y$ is odd. This saves one.

The initial $p$ lacks a second step since $3P-2H>2P+H>d$. Hence the preceding slope is unchanged and $p$ starts no earlier chain or wedge, and no double run above or in 15-double-run can use this start since $P/H$ lies strictly between three and four. An overlap entering the initial double through the preceding single is impossible for a double run, which would require the initial double to have a higher neighbor. The interior triple prevents any prior rule entering through it or crossing it, since the unique earlier triple in [15-triple-end](15-triple-end.md) has two preceding singles, not a double and a single. The last $b$ has both neighbors below and its second step $4w-3h$ is below $B$, excluding both earlier endpoint rules. It cannot start a double run because the parameter corresponding to $H$ there is $|2b-c|=|w|>|b|/3$. It cannot be internal to a quadruple run as its second predecessor is triple. The only possible earlier change based at $b$ is a chain of 14-radial of length at least three, which preserves $c$ and the terminal $B$. Such a chain is compatible, using a shared endpoint bend and no change on the first neighboring single. Two copies of this triple construction cannot overlap except possibly at their end rays since a second start at $b$ would require absence of the second step. All comparisons apply in either orientation.

The area of this parameter triangle is $d^2/1344$, using $3d/7<P<d/2$ and maximum vertical width $d/48$ at $P=7d/16$. The density test on $w_y$ gives the same $4/\pi^2$ in the mean as before.
