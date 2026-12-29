# [1983-5](../../../catalog/1983/1983-5.json) · Odd degree via two-sheet projections

**29 December 2026. Candidate proof.** In degree $d=4k+1$, $m=2k$, we obtain all $(d-1)^3$ complex affine critical points real Morse with
$$
 k(d^2-2d+2)+(2d+2)\binom{k}{2}+16\binom{k}{3}
 =m\binom{d-1}{2}+m\binom m2+2\binom m3+3k
$$
maxima in three variables. This is an improvement of $3k$ over the [paper](../paper.tex) under the same reality requirement. It gives 17 in degree five. We use the local counts in [repeating quadrics](13-quadrics.md), here with two additional scales as in the paper. The projection axis will be $x$.

## Angular height and interlocking data

Fix $E>1$. Take consecutive split planar forms $A(z,y), B(z,y)$ of degrees $d-1,d$ from the odd step of [15-split](15-split.md). In $t=z/y$, place all their roots and all the $2d-3$ angular stationary points by an affine change in a small open interval about $E$ contained in $t>1$. The point at infinity can be avoided since the ratio
$$
 R=A^d/B^{d-1}
$$
has all $2d-3$ angular stationary points off its divisors in the finite chart in that construction. In particular $A$ is positive outside the interval on the projective line. There are $d-2$ positive peaks, $d-2$ positive troughs and one further saddle-producing comparison. Also $B$ is, after a positive scaling, the highest part of a plane polynomial $P$ with $(d-1)^2$ simple real stationary points, at which we take the values nonzero by a constant shift.

For $H=z^2-x^2-y^2-1$ use [13-sextic](13-sextic.md) through degree $d-1$ with the prescribed split top $A(z,y)$ on the infinity cone. Indeed on that cone projection to $t$ is two-to-one for $|t|>1$, ramified simply at $\pm1$, by $x^2/y^2=t^2-1$. Thus the binary form has $2(d-1)$ simple real roots, and the last even split step permits it. Append the odd top $B(z,y)$ with a small positive coefficient and then rescale the whole height positively to have top $B$ exactly. Each previous planar angular point lifts twice with the same type. At the two ramification points we get one further positive peak and one positive trough since $R'$ is nonzero with the same sign at $\pm1$, and the two branch coordinates fold oppositely. The $4d-4$ new points give $2d-3$ maxima. The resulting degree-$d$ height $G$ on $H=0$ thus has $2(d^2-d+1)$ Morse points, including $d^2-2d+2$ maxima.

Use the data of [13-quadrics](13-quadrics.md), taking
$$
 f=(az-M)^2-y^2-\kappa,\qquad
 g=(z-D_1y)(z-D_2y)
$$
with $D_1,D_2$ distinct near $E$, $a>0$ small, $M$ large and finally $\kappa>0$ small. The checks for six Morse points of $f$ on $H=0$, twelve of $g$ on $C=\{H=f=0\}$ and eight simple zeroes of $g$ on $C$ apply verbatim up to the following detail. For each cone section $az\pm y=1$, the restricted $g$ is a quadratic in $z$ with two distinct simple roots lying over $t>1$. Hence one stationary point between them lifts twice, with two more at the branch points by stationarity of the projection. This replaces the argument that the four roots are on one component. Its derivative at either branch in the base coordinate is nonzero. The crossings still have the same-sign derivatives in $az-M\pm y$ because the $z$ derivative dominates as $a\to0$, giving the other four points on smoothing.

Likewise on each such cone section the top $B$ is a degree-$d$ polynomial in $z$ with all $d$ distinct roots in one interval over $t>1$. Its $d-1$ simple stationary points lift twice. On the base the derivative has the same nonzero sign at the two branch values of $z$, because all $d-1$ roots lie outside and on one side of the forbidden interval $z^2-y^2<0$. The branch points give one maximum and one minimum. Thus each section supplies $2d$ Morse points, $d$ maxima. As in [13-quadrics](13-quadrics.md) the crossings add two maxima and two minima, for totals of $4d+4$ and $2d+2$ maxima on $C$. Small generic lower-order perturbations of $G$ arrange the stated noncoincidences there.

## Finite scales

Use the same $\ell_i,Q,F=-Q^2+\tau G$ as in [13-quadrics](13-quadrics.md) with distinct pair sums of the $\lambda_i$. Choose the triple interpolating polynomials of degree at most four. In fact no three of the eight specified points on three quadrics are collinear, since this would give a line of common zeroes through a transverse point. For each target, group the seven others into three pairs and a singleton and use four planes missing the target. Consequently the triple terms do not enter the degree-$m$ part $q$ of $Q$. For $k=1$ simply use $Q=H$.

The same surface, pair, triple and off-surface proofs give
$$
 S=(m-1)^3+2k(d^2-d+1)+(8d+24)\binom k2+48\binom k3
$$
real Morse points with the displayed maxima. Those proofs only require $d=4k$ for the final Bézout equality. Here
$$
 (d-1)^3-S=(m-1)(m+d-2)+(d-1)^2 .
$$

## Outer directions

Write $u=z^2-y^2-x^2$, $f_2=a^2z^2-y^2$ and $q=p(u,z,y)$, where $p$ is monic of degree $k$ in $u$. At $\epsilon=0$ its roots are
$$
 b_i=s\lambda_i f_2+s^2\lambda_i^2 g .
$$
In the next argument $s$ is sufficiently small and fixed, then $\epsilon>0$ sufficiently small. On the projective base $[z:y]$ we may work with unit representatives locally, with $u$ scaling by the square. There are two simple coincidences per pair at $f_2+s(\lambda_i+\lambda_j)g=0$, one near each of $t=\pm 1/a$. These avoid $g=0$, and different pairs have disjoint coincidences. Thus $p_u$ has $k-1$ distinct real roots everywhere, by Rolle even at double roots, and this persists uniformly. Write them in increasing order as $u_j$ and set $q_j=p(u_j,z,y)$.

Near each coincidence write $w=u-(b_i+b_l)/2$ and $v=(b_i-b_l)/2$, using $v$ as base coordinate for that pair. Divide $p$ by the product of the other factors $u-b_h$. This gives
$$
 w^2-v^2+\epsilon^2 (\lambda_i-\lambda_l)^2 g^2/s^2+
 O(\epsilon^2(|w|+|v|)).
$$
Indeed the homogeneous part of $\Delta_{il}$ is negative there. On scaling $w,v$ by $\epsilon$ the limiting equation and its first $w$ derivative give two transverse points. Thus the $q_j$ together have $4\binom k2=m(k-1)$ distinct simple zeroes, all over $|t|>1$. There are no others by compactness off the coincidence neighborhoods and the local scaling, or the degree $2k(k-1)$ of the discriminant. Each sheet has at least one zero in each of the two clusters, since as $t$ passes through a cluster the order of the roots $b_i$ reverses, forcing a swap at each successive rank.

On $x=0$ write $q_0=p(z^2-y^2,z,y)$. This binary form has $m$ distinct real roots close to $t=\pm1$, by first taking $s$ small at $\epsilon=0$ and using $f_2\ne0$ there. They are disjoint from the roots of $B$. They also avoid $p_u=0$ by the preceding coincidence analysis.

On the scale of spatial coordinates multiplied by $\tau^{-1}$ the rescaled limit of $\tau^{2m} F$ is $-q^2+B$. As in the [paper](../paper.tex), eliminate the coordinate $x$ at fixed nonzero base representative and then the common signed radius, away from $qB=0$. The first equation is $x p_u=0$. The second gives radius $2m q^2/(d B)$. The reduced value is a positive constant times
$$
 -q^{2d}/B^{2m}.
$$
Both eliminations are nonsingular where $x=0$ and $p_u\ne0$, or where $x\ne0$ and $u=u_j$. The following comparisons count critical points on these branches.

* At $x=0$, the roots of $B$ lie in a gap between consecutive roots of $q_0$. There are $m-1$ gaps between successive zeroes with no pole, and $d-1$ gaps between successive poles with no zero. This gives $m+d-2$ stationary points. They are simple since the homogeneous derivative numerator $dB\,dq_0-mq_0\,dB$ has degree $m+d-2$ as a binary form on the projective line. By an arbitrarily small perturbation of $B$ common to $G$ and $P$ we ensure that none occurs at a zero of $p_u(z^2-y^2,z,y)$. These latter directions are finite in number, and each gives a proper linear condition since $q_0\ne0$ there. The earlier strict and Morse conditions persist.
* For a sheet $j$ with $n_j$ zeroes, work on the projective arc $|t|\ge1+\xi$ through infinity, with $\xi>0$ small so both zero clusters and the pole cluster are in its interior. Here $x=\pm\sqrt{z^2-y^2-u_j}$ gives two sheets in a continuous local choice of unit representative, since $u_j=O(s)$ uniformly there. The poles near $E$ precede the zero cluster near $1/a$ and then the cluster near $-1/a$ in the order of increasing $t$ through infinity. Thus we get $d-1$ comparisons between poles and $n_j-1$ between zeroes on each lift. Summing over the two lifts and all $j$ gives $2(k-1)(m+d-2)$ points.

Strict comparisons persist by choosing compact subarcs as in the paper and continuing the two eliminated equations. This accounts for $(m-1)(m+d-2)$ further real critical points. For the last scale replace $\tau B$ by $\tau P^{\rm hom}(z,y,\eta x)$ with $\eta>0$ sufficiently small after $\tau$. Since $q(0,0,1)=(-1)^k$ in coordinate order $z,y,x$, substitution $x=\eta^{-d}r$, $(z,y)=\eta x(U,V)$ and multiplication by $\eta^{d(d-1)}$ give the limit $(-1+\tau G_{d-1}(0,0,1))r^{2m}+\tau r^d P(U,V)$ with first coefficient strictly negative. This supplies $(d-1)^2$ more simple real critical points exactly as in the paper. The final small generic perturbation preserves the Morse points and compact comparisons and makes the leading form smooth projectively. Bézout now gives the required full reality. The escaping points all have a positive radial direction by the limiting radial equation, hence add no maxima.
