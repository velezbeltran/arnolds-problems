# [2001-1](../../../catalog/2001/2001-1.json) · Twelve affine components by changing the quintic form

29 December 2026 UTC. **Candidate alternate construction and limitation.** This uses the local rectangles in [07-triple](07-triple.md). Only one change is needed there to produce twelve affine components instead of the ten compact ones. In this construction at most two infinity marks per component are possible in the generic eight-fold regime described below. This leaves the general thirteen- and fourteen-component problems undecided.

## Construction

Keep the potential of 07-triple, including the same five local positive witnesses and their negative boundaries, but take the homogeneous leading quintic given by
$$
 20G(1,s)=g(s)=s^5+20s^4+125s^3+200s^2+1020s-144.
$$
Only its monic leading term survives in the local limit. In the exterior chart of that note put $N=D^2G(1,s)$ and
$$
 C=g'',\qquad D=5g-4sg'+s^2g'',\qquad L=5gg''-4(g')^2.
$$
Then $N_{22}=C/20$, $N_{11}-2sN_{12}+s^2N_{22}=D/5$ and $\det N=L/100$. The angular product $CD$ controls the squared half-width of the positive interval in $Z$, while $L$ controls whether this interval reaches infinity at $Z=0$.

In this example
$$
 D=5(s+6)(s+4)(s-1)(s-2)(s-3),\qquad C=20s^3+240s^2+750s+400.
$$
The three roots of $C$ belong respectively to $(-29/4,-7),(-5,-4),(-1,0)$ by signs. Thus all eight angular zeros are simple. Moreover
$$
 L=-350s^6-9000s^5-8550s^4+356800s^3+352200s^2-1764000s-4449600.
$$
On $[-29/4,-4],[-4,0],[0,3]$ the respective largest normalized Bernstein coefficients of degree six are less than $-3200000$, $-930000$, $-72000$. To check directly, if $L(a+(b-a)t)=\sum c_j t^j$ use $\sum_{j\le i}c_j\binom ij/\binom6j$ for coefficient $i$. Hence all three bounded positive intervals of $CD$ yield sign disks with closure avoiding $Z=0$. Enclose these by disjoint compact rectangles with strictly negative boundaries in $(s,Z)$ as in 07-triple. They persist together with the five local rectangles for all sufficiently small positive scales.

The coefficients of $L(-29/4-t)$ and $L(3+t)$ in increasing order have signs $-++++--$ and $-++----$. Also $L(-10),L(4)>0$. Thus exactly two simple real roots occur on each tail by Descartes. They give four transverse infinity points. After a sufficiently small quadratic perturbation the affine determinant is regular by the same transversality argument as in 07-triple. Each sign rectangle gives a compact zero component and each marked circle contributes as many open affine arcs as its number of marks. Thus the total is at least $8+4=12$.

## Why four marks cannot all lie on one oval in this regime

Assume more generally that $g$ is monic, $CD$ has eight distinct real roots, $L$ has degree six and four simple real roots disjoint from those of $CD$. I use the extremum observation of reviewer 07. On an interval of fixed nonzero $C$ let
$$
 S=L/C=5g-4(g')^2/C.
$$
At a stationary point either $g'=0$ and $S''=-3C$, or $g'C'/C^2=3/4$ and
$$
 S''/C=-3/2+(9/4)CC''/(C')^2<0 .
$$
The inequality follows from strict Cauchy–Schwarz on the logarithmic derivative of the cubic $C$ with three simple real roots. Consequently stationary points have a single strict type and each interval contains at most two roots of $L$.

For the limiting exterior take a small closed disk around the affine origin. The line $x=0$ has no other intersection near the origin, since its determinant there is the nonzero leading coefficient of $L$ times $y^6/100$. In the projective chart $x=1$, completing the square as in 07-triple gives three circles from bounded angular intervals and two arcs from the tails, all smooth by simplicity. The tail branches satisfy
$$
 Z_+\sim 2s^4,\qquad Z_-=-\det N/Z_+ \sim -[s^6]L\cdot s^2/200.
$$
In affine coordinates $(1/Z,s/Z)$ these ends cut the disk transversely for all sufficiently small radii by their convergent expansions in $1/s$. The five pieces and their markings persist outside the disk for all sufficiently close potentials, by compactness and transversality, including at infinity.

Each bounded circle gets at most two marks. At every angular endpoint $\det N=-(sN_{22}-N_{12})^2<0$ by disjointness. Thus if the leading coefficient of $L$ is positive, each tail has an odd number of marks, necessarily one. Even joining the tails into one component gives at most two.

If that coefficient is negative, both branches near each tail end have $Z>0$. Their affine rank-one matrices have sign given by $C/(20Z^3)$, positive on the right and negative on the left. These signs persist at the cuts. For a regular affine Hessian zero curve, the rank-one sign cannot change along the part inside the disk, because the zero matrix would be singular for the determinant. Thus the two tails cannot join. Each resulting circle gets at most two marks again.

This proves that at least two components carry marks in the construction, for sufficiently small scales and regular perturbations. In particular the projective count is at least ten. Reaching thirteen by this method would require eleven projective components. The argument does not exclude that possibility.
