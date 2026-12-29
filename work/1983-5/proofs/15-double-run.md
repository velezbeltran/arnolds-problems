# [1983-5](../../../catalog/1983/1983-5.json) · Runs of double rays

29 December 2026. This extends and replaces the internal double-ray part of [13-single](13-single.md) in the signed radial fan of [14-radial](14-radial.md). It gives the saving coefficient
$$
 \sum_{J\ge1}\frac{4+2J}{4\pi^2 n(2n+1)(2n+3)},\qquad n=3J+2,
$$
in the sense that any smaller fixed positive coefficient works in sufficiently large degree. A better parity choice improves even the first case $J=1$.

## Geometry

Take any fixed finite list of positive integers $J$, put $n=3J+2$ and choose coprime sizes $P,H$ satisfying
$$
 P/(n+1)<H<P/n,\qquad P-nH<d-2P<H .
$$
Use $p,h$ of sizes $P,H$ with $\det(p,h)=1$, so $h_x=(Hp_x-1)/P, h_y=(Hp_y+1)/P$. As in the other selections discard strips of fixed width $100n$ at all walls, ensuring coordinatewise ordering in the degree comparisons. The loss is $O_J(d)$.

In clockwise order consider
$$
 p+h,\quad w_0,a_0,w_1,a_1,\ldots,w_J,a_J,\quad z,
 \qquad w_j=p-jh,\quad a_j=2w_j-h,\quad z=3w_J-2h .
$$
The $w_j$ have multiplicity two, the others one. Indeed $2P<d<3P-nH+H$, $|z|=3P-nH>2P$, and $|a_J|=2P-(2J+1)H>d/2$. Consecutive determinants equal $-1$. The adjacent degree sums all exceed $d$, as $|p+h|+P=2P+H>d$, $|a_J|+|w_J|=|z|+H>d$, and all earlier adjacent sums among the double and single rays are larger. Thus these rays are consecutive. With $q_j=2w_j$ we have
$$
 |a_J|<|q_J|<|a_{J-1}|<\cdots<|a_0|<|q_0|<|z|.
$$

Use strong angular bends at $p,z$ before tiny generic bends. In basis $p,-h$ all terminal points except $z=(3,n)$ lie on the line with first coordinate two, in order $q_0,a_0,q_1,\ldots,q_J,a_J$. The hull is $0q_0 z$, since $2J+1<2n/3$. The origin sectors force the line segments between consecutive terminal points on that line, and the sector on the last two rays fixes $a_Jz$. Consequently the remaining triangles are exactly
$$
 q_j a_j z\quad(0\le j\le J),\qquad a_{j-1}q_j z\quad(1\le j\le J).
$$
There are no other vertices off the line on that side. Their total normalized area $2J+1$ adds to $4J+3$ from the origin sectors to give $2n$.

## Choices of signs

Require $z_y$ odd. Negate each $a_j$ slope and replace $f_p(U)$ by $f_p(-U)$. The two sectors at $p$ use the same reflection character since $(p+h)+a_0=3p$ and the first neighbor is unchanged. Both neighbors are below $q_0$ so no positive numerator occurs there.

For $j\ge1$ both neighbors are already negated. When $h_y$ is odd apply the sign of $Y\mapsto-Y$ to the argument on ray $w_j$. This represents all changed signs on both adjacent sectors at once, since $a_{j-1},a_j$ have the parity of $h$. Thus their one positive-numerator fold, on the left side, stays left. When $h_y$ is even instead use $(X,Y)\mapsto(-X,(-1)^{z_x}Y)$ on the argument of $w_j$. It negates $Z^h$ as $\det(z,h)=3$, so again represents both sectors at once. In this case the left-side positive numerator becomes right. Each choice preserves the radial stationary count and negative maximum, and keeps $q_j$ unchanged. The final multiplicity-one sector through $z$ retains negative numerator.

Each residual triangle $q_j a_j z$ has the even-even point $q_j$ in the middle, with the right horizontal ray entering. The sole changed coefficient at $a_j$ acts there by $(X,Y)\mapsto(-X,(-1)^{z_x}Y)$. Thus all $J+1$ corresponding positive numerators become left. In each $a_{j-1} q_j z$ the even-even point remains lowest and the numerator stays negative. No affected faces have horizontal edges. The ordinary nonradial stationary count is independent of the signs. Overall the saving is one for $h_y$ even and $J+1$ for $h_y$ odd.

## Compatibility and count

The starting $p$ is the only double ray here with both neighbors below its terminal, so two runs cannot overlap internally. A shared start forces the same next ray, hence the same $h$ and $J$. No right neighbor of any double ray lies above its terminal, excluding the first gain in 13-single. For the chains of 14-radial starting at $w_j$, the second step would have degree $3|w_j|-2H$ which exceeds $d$ except at $j=J$. There the left neighbor lies above $q_J$, excluding the two-step case, and $4|w_J|-3H>|z|+H>d$ excludes longer chains. The fourfold and threefold sectors of 13-farey and [15-triple-end](15-triple-end.md) cannot start with an entering edge to $p$, since their second ray needs its two-step endpoint within the degree triangle. They cannot start through another double ray except possibly the last one, where their next high multiplicity after the two single rays would have to be at $w_J-h$. But $|w_J-h|/d>(2J+1)/(6J+5)\ge3/11>5/19$ by $H<P/n$ and $d<2P+H$. This rules out those threefold and fourfold possibilities. No row of [11-row](11-row.md) with higher multiplicity can overlap. The preceding $p+h$ is followed immediately by a double ray and is unchanged in all these selections.

The region in $(P,H)$ has base $d/(2(2n+1))$ on $H=P/n$ measured by the $P$ difference, and altitude $d/(n(2n+3))$ measured vertically there. This gives area $d^2/[4n(2n+1)(2n+3)]$. As in 14-radial the mean density with $z_y$ odd and the transposed choice is $4/\pi^2$. For the bonus require $h_y,z_y$ both odd. Since $z,h$ have odd determinant, this means $(z+h)_y$ even. That vector is nonzero modulo two, so exactly one orientation works when its total degree $3P-(n-1)H$ is odd, and neither otherwise. The mean density is therefore $2/\pi^2$. The same odd-divisor estimate has error $O_J(d\log d)$. Take the better combined orientation and then increase the finite list to obtain the saving stated above.
