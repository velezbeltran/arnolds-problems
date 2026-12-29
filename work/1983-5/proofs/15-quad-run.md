# [1983-5](../../../catalog/1983/1983-5.json) · Alternating quadruple and double rays

29 December 2026. Candidate extension of [15-double-run](15-double-run.md) and [14-radial](14-radial.md). Reflecting the entire interior in the transverse coordinate keeps every interior charge on its original side. The unreflected terminal triangle then exchanges the charges along a whole row. This adds
$$
 \sum_{J\ge0}\frac{2(2J+1)}{8\pi^2 n(4n+1)(4n+5)},\qquad n=5J+4 ,
$$
in the sense of any smaller fixed positive improvement, after subtracting the old chain saving for the final double ray.

## Geometry

Use any finite list of nonnegative $J$. Take coprime $P,H$ with
$$
 P/(n+1)<H<P/n,\qquad P-nH<d-4P<H .
$$
Choose $p,h$ of these sizes with $\det(p,h)=1$. Remove fixed strips of width $100n$ at the three walls, so the comparisons below hold coordinatewise too by $h_x=(Hp_x-1)/P, h_y=(Hp_y+1)/P$. This costs $O_J(d)$ choices.

Put $w_j=p-jh$ for $0\le j\le J$. The cyclic list begins at $3p+h$ and in clockwise order continues through these groups, one per $j$ in increasing order:
$$
 w_j,\quad a_j=4w_j-h,\quad u_j=3w_j-h,\quad b_j=2w_j-h,
 \quad v_j=3w_j-2h,\quad c_j=4w_j-3h .
$$
The final ray is $z=5w_J-4h$. Consecutive determinants are $-1$ and the multiplicities are $4,1,1,2,1,1$ in each group and one at both ends. Indeed $4P<|z|<d<|z|+H$, and the smallest degree of $5w_j-3h$ is $|z|+H$. This bounds all neighboring sums except possibly $c_j+w_{j+1}$ which is $5w_j-4h$ for $j<J$, again above $d$. The endpoint sums also exceed $d$. The same comparisons give $3|b_J|>d$ and $2|v_J|>d$, whereas $4|w_j|,2|b_j|<d$. Thus the list is consecutive.

In basis $p,-h$ take the row
$$
 t_i=4p-i h,\quad 0\le i\le 4J+3 .
$$
Its four successive terms per group are $4w_j,a_j,2b_j,c_j$. The support hull from $p$ to $z$ is $0t_0 z$. Indeed all points except $z$ lie in $0t_0t_{4J+3}$ since they are on the listed rays through $c_J$ and have first coordinate at most four. Also $4J+3<4n/5$. Force the endpoints $p,z$ by strong angular bends and then make a smaller bend at $c_J$. This raises $z$ alone, giving one lower triangle with third vertex $z$ above the row. Under the subsequent tiny generic positive bends the row is strictly convex in height, so the triangles incident to $z$ are exactly
$$
 0c_J z,\qquad t_i t_{i+1} z\quad(0\le i\le4J+2).
$$
Here the first triangle is an origin sector. The other triangles on the far side of the row have no vertex $z$. All their residual vertices have distinct ordinates. In each group the order down to the next quadruple ray is
$$
 |4w_j|>|a_j|>|2b_j|>|c_j|>|4w_{j+1}|,
$$
and the inner triangles off this row are $a_j u_j (2b_j)$ and $(2b_j)v_j c_j$, forced by the origin sectors. Their remaining vertices are lower than both row vertices, since $|w_j|>2H$. Thus there is no changed horizontal transition.

## Sign rule and counts

Require $h_y,z_y$ both odd. Apply $Y\mapsto-Y$ to all coefficients from $p$ through $c_J$, except on the ray $p$ where we use $f_p(-U)$ instead. Leave $z$ and $3p+h$ unchanged.

The sectors incident to $p$ have a shared sign character since $a_0+(3p+h)=7p$, and $a_0$ is negated. Both neighbors have ordinates below $4p$, so both sectors have one positive numerator and the combined charge is unchanged. The radial stationary count and negative maxima persist. At all other multiple rays the sectors share pure $Y$ reflection, preserving signs of $F_x,F_{yy}$ and the ordinary calculations. All remaining origin sectors are single and keep their negative numerators. In particular the final sector only has two single vertices. Every residual triangle away from $z$ sees pure $Y$ reflection as well, since the sole relevant multiple of $p$ is $4p$.

On the row the odd-indexed terms are negated and the even terms are unchanged. Since $z_y$ is odd this acts by $(X,Y)\mapsto(-X,(-1)^{z_x}Y)$ on each residual triangle at $z$. Indeed this fixes $Z^z$ and negates $Z^h$ by the odd determinant $\det(z,h)=5$. In each triangle $t_i t_{i+1} z$ with $i$ even the even-even point $t_i$ is middle, with the rightward horizontal ray entering. Its bad right fold becomes left. For odd $i$ the even-even point $t_{i+1}$ is lowest and the numerator remains negative. Thus $2J+2$ bad right folds are removed.

## Overlaps

Only the last double ray can start a chain of 14-radial. Indeed at $b_j$ its first step $v_j$ adds $w_j-h$, its second step is $c_j$ below $2b_j$, and its third step $5w_j-4h$ is outside the domain except for $j=J$, when it equals $z$. A fourth step is impossible there by $|z|+H>d$. Count one prior saving against this replacement. The last double ray thus gains no less than before.

Neither the first saving of [13-single](13-single.md) nor the runs of [15-double-run](15-double-run.md) conflict. Every multiple ray has its clockwise neighbor below the terminal point, and $(|w_j|-H)/|b_j|>1/5$ since $|w_j|>4H$. This last ratio would have to be below $1/5$ to start a double run. The same double rays cannot start the two-step sectors in [13-farey](13-farey.md) or [15-triple-end](15-triple-end.md) since $c_j$ lies below $2b_j$. An entering sector of 13-farey ending at $p$ would require its double ray to equal $p+h$ by its preceding neighbor $3p+h$. This contradicts $P+H<1.25P$, below the required ratio of $1.5$. The only possible [11-row](11-row.md) start is $p$, since later quadruple rays have their preceding neighbor above their terminal point. At $p$ the parameter would be $H<P/4$ with $d-4P<H$, outside the required range. Two copies of the present rule cannot overlap except identically, as the start is the only quadruple ray with both neighbors below its terminal point. Similarly the preceding ray $3p+h$ cannot be an altered slope of another choice, since it is immediately followed by a quadruple ray and the entering case has been excluded.

The parameter triangle has base $d/[4(4n+1)]$ on $H=P/n$ in the $P$ coordinate and altitude $d/[n(4n+5)]$ measured vertically. For the two orientations together, $h_y,z_y$ both odd means $(h+z)_y$ even by odd determinant. This occurs in exactly one orientation when $5P-(n-1)H$ is odd. Thus the mean density is $2/\pi^2$ as in 15-double-run. Take the better global orientation after all selections, and increase the finite cutoff to obtain the stated gain.

