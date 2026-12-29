# [1983-5](../../../catalog/1983/1983-5.json) · A parity complement at a radial chain

29 December 2026. Candidate supplement to [14-radial](14-radial.md), SHA-256 prefix 8023b990, using the reversal of 15 there. This adds $1/(624\pi^2)$ to the leading saving coefficient for the sum of negative maxima and right folds with negative numerator. It uses cases outside the two-step saving there because $3P-H=|v|<d$. The more general parity condition is due to 15.

## Fourfold endpoint

Write $|a|$ for the sum of coordinates. Take coprime positive $P,H$ with
$$
 A=2H-P,\qquad H/3<A<H/2,\qquad 4H<d<5H-2A .
$$
Use $|p|=P$, $|h|=H$, $\det(p,h)=-1$, as in 14-radial. As usual exclude bounded-width strips at the boundaries, costing $O(d)$, so that all strict order comparisons of degrees below hold in each coordinate also. This follows from $h_x=(H p_x+1)/P$, $h_y=(H p_y-1)/P$ and positivity of the coordinates of $p$. The primitive rays
$$
 v=3p-h,\quad p,\quad s_1=p+h,\quad s_2=p+2h,\quad h,\quad r=5h-p
$$
are consecutive clockwise. In fact the consecutive determinants are $-1$, and adjacent degrees sum to more than $d$. The multiplicities are $1,2,1,1,4,1$. Put $q=2p$, $Q=4h$. We use
$$
 |s_1|<|q|<|s_2|=4H-A<|v|=5H-3A<|Q|,
 \qquad |r|=3H+A<|Q|.
$$

The closed angular sector $v$ to $h$ has exactly the points on the five listed primitive rays there, with their multiples and zero. Its support hull is the triangle $0vQ$, of normalized area 12. In basis $p,h$ the vertex $q$ lies inside it, $s_2$ is the midpoint of $qQ$, and $s_1$ is inside $0q s_2$. Put large homogeneous bends at $v,h$ to separate this sector, then a small bend at $p$, then tiny generic positive bends throughout. In addition to the four origin faces of total area $2+2+1+4=9$, the residual triangles are
$$
 q s_1 s_2,\qquad q s_2 v,\qquad Q s_2 v.
$$
Indeed the bend at $p$ alone, after subtracting a linear form, puts $v$ at strictly positive height and the remaining points at zero. The lower faces are then $0qQ$ and $qQv$. The tiny subsequent bends split the latter along $s_2v$, and give the usual two-step chain in the former. These strict subdivisions persist against points outside the sector by the initial boundary bends.

## Change and count

Suppose $(s_1)_y$ is odd. Negate the slope on $s_2$ and replace $f_h(U)$ by $f_h(-U)$ along the fourfold ray, leaving $Q$ unchanged. This is not a change to the physical variables of the whole polynomial. On the two sectors at $h$ this is locally the same character of the sign group in both cases since $s_2+r=7h$. In particular the radial stationary test still works by reflection, retaining both negative maxima there. Each side has one positive numerator since both neighboring ordinates are below $Q_y$. The total of positive-numerator right folds on the two sides is unchanged, as either the character reverses both orientations or it reverses neither. The multiplicity-one sector $0s_1s_2$ has only negative numerator.

In $q s_1 s_2$ the even vertex $q$ is middle and its rightward horizontal ray enters the triangle. Its bad right fold becomes a left fold, since changing just $s_2$ is reflection of $x$ with a possible simultaneous reflection of $y$, using $(s_1)_y$ odd. The other two residual triangles retain negative numerator as their even vertices $q,Q$ respectively are lowest and highest. No horizontal transition sees a changed term. All stationary tests on the other radial rays and the unimodular triangles are unchanged in count. The modified support is off the top boundary.

These sectors are compatible with all the previous clockwise choices. The only ray of multiplicity two in the sector is $p$, and it cannot start a previously selected chain since the right length is two and $3P-H=|v|<d$. No earlier chain can traverse $v,p$ or $s_2,h$ since the second ray has multiplicity above one. Distinct new sectors cannot overlap in angular interior either. In the directed list between their endpoints the positions of the multiplicity-two and multiplicity-four rays force the same starting ray $v$ if an edge is shared. The neighbor $r$ of $h$ cannot be changed by an earlier chain or a different new sector, since every changed single ray has both neighbors of multiplicity one, or is the first step after a multiplicity-two start, or directly precedes a multiplicity-four ray. The last possibility for $r$ in another new sector would require its other neighbor to be of multiplicity one, which $h$ is not.

The region in $(H,A)$ has area $d^2/2496$, by $3d/13<H<d/4$ and $H/3<A<(5H-d)/2$. The integer coordinate change from $P,H$ is unimodular. For $P+H$ odd exactly one coordinate of $s_1$ is odd, so the two coordinate conventions count this once. For $P+H$ even both work. The mean primitive density is $4/\pi^2$ by the same odd-divisor estimate as in 14-radial. Thus the mean of the two totals gains at least $d^2/(624\pi^2)-O(d\log d)$, before choosing the better total globally.
