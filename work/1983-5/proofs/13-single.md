# [1983-5](../../../catalog/1983/1983-5.json) · A gain from individual radial arguments

29 December 2026. Candidate improvement of [14-radial](14-radial.md) at 8023b990, found independently by 11 and me. The gain for negative maxima plus right folds with negative numerator is
$$
 \Delta=\frac{2(3-2\log 2-\pi/2)}{\pi^2}>0.0086952 .
$$
For even $n\ge2$, take coprime positive $P,S$ satisfying
$$
 \frac d{n+1}<P<\frac dn,\qquad
 nP<S<\min(d,(2n+1)P-d).
$$
Take the usual $p,s$ of degrees $P,S$ with $\det(p,s)=-1$. Discard $P=1$ and $S-nP\le1$. Put $s'=2n p-s$. These are the two neighbors of $p$, with $s$ to the right, since determinants have absolute value one and neighboring degrees sum above $d$. We have $n_p=n$, $n_{s'}=n_s=1$ and $0<s'_i<n p_i<s_i$ in both coordinates by $s_y=(S p_y-1)/P$, $s_x=(S p_x+1)/P$.

Suppose $s_y$ odd. Replace $f_p(U)$ by $f_p(-U)$ alone. The reflection $(x,y)\mapsto(-x,(-1)^{s_x}y)$ negates $Z^p$ by unimodularity, preserves $Z^s$ and thus preserves $Z^{s'}$. Thus both the radial stationary calculation and both sectors are reflected. The negative maxima persist. The positive numerators, previously $n/2$ right on the $s$ side and $n/2-1$ left on the $s'$ side, exchange orientations. This saves one bad right fold. There are no horizontal edges of these sectors, terminal coefficients are unchanged and ordinary nonradial triangles allow arbitrary signs.

These simultaneous reversals are compatible with 14-radial and [13-farey](13-farey.md). An earlier modified single ray has either two multiplicity-one neighbors or one such neighbor and an earlier modified multiple ray. Each earlier modified multiple ray has both neighbors below its terminal ordinate. Thus none of the present three rays has an earlier change.

The triangle has area $d^2/[2n(n+1)(2n+1)]$ from base $d/[n(n+1)]$ and altitude $d/(2n+1)$. Use both orientations as in 14-radial, choosing the better combined total. Even $S$ counts in both, odd $S$ in one, giving mean primitive density $4/\pi^2$. The error through $n\le\sqrt d$ is $O(d\log^2 d)$ by the same odd-divisor count there, since perimeter and maximal divisor are $O(d/n)$, excluded pairs cost $O(d/n)$ per $n$, and tail area is $O(d)$. Finally by harmonic sums and the alternating series for $\pi/4$,
$$
 \sum_{k\ge1}\frac{1}{2k(2k+1)(4k+1)}
 =\sum_{k\ge1}\left(\frac1{2k}+\frac1{2k+1}-\frac4{4k+1}\right)
 =3-2\log 2-\pi/2 .
$$

## A cone with an internal double ray

For the same orientation as before, take $|p|=P,|h|=H$, $\det(p,h)=1$, and
$$
 P/6<H<P/5,\qquad P-5H<d-2P<H,
$$
with $P,H$ coprime. Exclude fixed-width strips at all walls to make the degree comparisons hold coordinatewise, costing $O(d)$ choices by the determinant formulas. The successive clockwise rays are
$$
 p+h,\quad p,\quad a=2p-h,\quad w=p-h,\quad b=2p-3h,\quad z=3p-5h .
$$
Indeed all consecutive determinants are $-1$ and neighboring degree sums exceed $d$. The multiplicities are $1,2,1,2,1,1$. Put $q=2p$, $Q=2w$. We have
$$
 |b|<|Q|<|a|<|q|<|z|<d.
$$
Separate the sector $p$ to $z$ with strong endpoint bends as in [11-row](11-row.md). In basis $p,-h$ its hull is $0qz$, of normalized area ten. The origin faces use seven and the residual triangles are $qaz,aQz,Qbz$. Indeed $qaz$ is supported by a positive multiple of the first coordinate minus two after subtracting a linear form making the heights of $p,a$ zero. All other support points of the cone have first coordinate at most two. The remaining boundary then forces the stated triangles since $a,Q,b$ are collinear.

When $z_y$ is odd apply to every term in the cone the character of $(x,y)\mapsto(-x,(-1)^{z_x}y)$. It negates $Z^p,Z^h$ because $z\equiv p+h\bmod2$ and $\det(p,h)=1$. It fixes $Z^{p+h}, Z^q, Z^z$ so the $p$ sector outside is reflected too. The ordinary radial calculations at both multiple rays are unchanged by reflection. At $p$ both sectors give no positive numerators. At $w$ the left neighbor $a$ is above $Q$ so that sector contributes one left bad fold. The right sector gives none. The residual triangle $aQz$ gives none since $Q$ is lowest, while $qaz,Qbz$ each give one right bad fold since the horizontal right ray enters at the middle even vertex. These three bad folds exchange orientations for a net saving of one.

The only multiple rays here have multiplicity two. Each has its right neighbor below its terminal, excluding the first construction in this note. At $p$ the length-two step would end at $3p-2h$, outside the domain. At $w$ it ends at $z$ but the left neighbor $a$ is already above $Q$, excluding 14-radial's two-step case. Thus no earlier clockwise chains start here or enter through $p$, and neither fourfold construction can overlap since its multiple ray would have to occur in this list or be followed only by single rays on an overlapping arc. More explicitly, the possible edge entering $p$ in 13-farey would have to end at its second vertex, but $p$ there requires its two-step endpoint within the domain. Two copies of this new sector can share no edge since an interior start at $w$ would require both neighbors below $Q$. The preceding $p+h$ cannot be altered as a single ray in these constructions since its successor is a double ray.

The parameter triangle has horizontal base $d/22$ and peak height $d/65$, hence area $d^2/2860$. The parity test is on $3P-5H$, with mean primitive density $4/\pi^2$, giving $1/(715\pi^2)$ as an additional leading saving.
