# Restricting an eleven-oval reflection-symmetric example · 2026-12-29

[2001-1](../../../catalog/2001/2001-1.json) · **Candidate necessary condition, for independent checking.** Target eleven regular affine ovals. This argument leaves a specific axis ordering unresolved and does not address ten.

Use the notation of [the transition search](09-transition.md). Suppose $k>0$, $P$ and $q$ cubic, $H(x,y^2)=0$ smooth over the complex projective plane after homogenizing to degree six, with no real points at infinity. Write
$$
 H(x,t)=Pq+Bt+Ct^2-t^3,\quad B=Pr+3sxq-q'^2,\quad C=3sx r-2q'.
$$
I claim that if there are eleven ovals, after possibly replacing $f(x,y)$ by $-f(-x,y)$ the six axis intersections $x_1<\cdots<x_6$ must consist of the first two roots of $P$ and first root of $q$ in some order, followed by the second and third roots of $q$, then the last root of $P$. Moreover $sr>0$ on $[x_4,x_5]$.

**Two real structures.** By [Kaihnsa et al., p. 2, below Table 1](https://arxiv.org/pdf/1703.01660#page=2), an M-sextic has a unique nonempty oval enclosing an odd number of inner ovals (one, five or nine). Thus reflection preserves that outer oval and at least one inside it. Every invariant affine oval meets the axis twice by connectedness and the action of reflection on a circle. Crossings are transverse by evenness and smoothness. An odd number of ovals are invariant, so there are exactly three, giving six distinct real roots of $Pq$.

By [Fiedler's theorem in Orevkov, §1.3, Theorem 1.4, p. 17](https://www.math.univ-toulouse.fr/~orevkov/5211e.pdf#page=17), the complementary sextic $K=H(x,-y^2)=0$ has three nested ovals. Each is invariant and meets the axis twice since there are six intersections. The isolated fixed point $O=[0:1:0]$ in coordinates $[x:y:z]$ lies outside the outer disk. Otherwise a path in the disk from $O$ to an axis point, followed by its reflected reverse, lifts to a path on the sphere joining opposite lifts of $O$, impossible in a disk. Thus the exterior has sign $K>0$.

The axis point at infinity has $K=-k<0$. It is in the ring between the outer and middle ovals. Indeed it cannot belong to the inner disk since the line at infinity meets $K=0$ at just two real points. To check this, in $u=(y/x)^2$ the equation there is
$$
 u^3+3su^2+(3sk+6)u-k=0.
$$
For $s=1$ this is increasing on the positive axis. For $s=-1$ the original leading form at $t=1$ is $2k-10$, necessarily negative, so $k<5$. Substituting $u=1+w$ in the mirror gives $w^3+3(1-k)w+4(1-k)$, of discriminant $108(k-1)^2(k-5)$, with just one distinct real root even for $k=1$.

The inner disk cuts the axis in $(x_2,x_3)$ or $(x_4,x_5)$. Reverse the abscissa as stated to take the first. The outer oval then has endpoints $x_5,x_6$ and the middle one $x_1,x_4$. For $x\in(x_2,x_3)$ the vertical line cuts all three mirror ovals twice, so $H(x,t)$ has three negative roots, $C(x)<0$, and the original sextic has no points above this interval. Thus $x_1,x_2$ pair on an original oval. The nested invariant pair must span $[x_3,x_6]$ and $[x_4,x_5]$.

**Signs of Hessian matrices.** In the original outer disk with the inner closed disks removed the Hessian is definite, since $H<0$ outside all original ovals. This connected region joins the axis intervals $(x_3,x_4)$ and $(x_5,x_6)$ and projects onto all of $(x_3,x_6)$. Hence $P,q$ have the same respective signs in both intervals. In particular $x_4,x_5$ are roots of the same factor.

On the mirror ring between outer and middle ovals, the Hessian of $f(x,iy)$ has determinant $-K>0$. Its homogeneous matrix entries are cubics, so use a continuous lift to the sphere over the entire outer disk. On the affine axis from $-\infty$ to $x_5$ this lift can be taken with $z>0$, since the whole interval is in that disk. The definite matrix therefore has the same sign on $(-\infty,x_1)$ and $(x_4,x_5)$, namely $s$, from its diagonal entries $P,-q$. Each of $P,q$ has an even number of roots among the first four, necessarily two each. Thus $x_5,x_6$ are of opposite types.

**Excluding $x_4,x_5$ of type $P$.** Suppose these were $P$ roots. The second $q$ root $v$ is $x_2$ or $x_3$, so $C(v)\le0$. In the original definite region just described the sign is $-s$, from $q$ on $(x_3,x_4)$. On $[x_4,x_5]$ the sign of $P$ in the interior is $s$ and $f_{xx}=P+3sxt$ must attain the opposite sign for some $t>0$ at every such abscissa, endpoints included. Thus $-1/\sqrt3<v<x_4<x_5<0$, using the critical points of $q$.

Put $B_0=3sxq-q'^2<0$ by strict real-rootedness of $q$. Since $H(x_4,t)>0$ somewhere at $t>0$, we need $C(x_4)>0$ and $S(x_4)>0$ for $S=B_0+C^2/4$. If $s=-1$, then $C=-3x^2-3bx-2$. Positivity at $x_4$ gives $b>\sqrt3$ by minimizing $u+2/(3u)$ on $0<u<1/\sqrt3$. Then $C$ decreases on $[v,x_4]$, impossible.

If $s=1$, then $q'<0$ throughout this interval and $C(v)\le0$ forces $r(v)>0$. At a point in $[v,x_4)$ where $C=0$, we have $S<0$. But
$$
 S=3xJ,\quad J=q-rq'+3xr^2/4,\quad J'=-2q'-3xr/2+3r^2/4>0.
$$
Thus $J$ is already positive there and stays positive up to $x_4$, contradicting $S(x_4)>0$.

The remaining ordering has $x_4,x_5$ of type $q$ and $x_6$ of type $P$. The original definite region has sign $s$, so $f_{yy}=q+rt$ must attain this sign even where $sq\le0$ on $[x_4,x_5]$. This proves the claimed restriction. The argument has not ruled out four additional pairs of upper and lower ovals in this ordering.

**Further restriction on the remaining order.** Write $p_i$ for the ordered roots of $P$ and $q_i$ for those of $q$. Then
$$
 p_1<p_2<0,\qquad sr>0\quad\text{throughout }[q_1,q_3].
$$
Indeed for *each* $x\in[x_1,x_4]$ the point $(x,0)$ belongs to the closed middle disk of the mirror curve. The vertical segment toward $O$ first exits the outer disk at some finite height, passing through the ring before exiting. It therefore contains a point with $u=y^2>0$ where the mirror Hessian has sign $s$ in the affine chart. The lift used above stays in that chart up to first exit. Its diagonal entries there are $P-3sxu,-q+ru$. For $x\in[p_1,p_2]$ the inequality $sP\le0$ now forces $x<0$. For $x\in[q_1,q_2]$ the inequality $sq\ge0$ forces $sr>0$. Combine with the previous restriction.

Any extra off-axis oval must have its projection in $x<x_2$ or $x>x_5$, allowing endpoints by closure. Indeed no original point projects into $(x_2,x_3)$. On $(x_3,x_4)$ the mirror point on the axis lies in the middle disk, so the vertical line meets the two surrounding mirror ovals twice each, leaving at most one positive root in $t$ and no room for an off-axis oval. On $(x_4,x_5)$ the two nested original ovals already require two positive roots, and there cannot be four. A nonconstant projection of another upper-half-plane oval would require at least two more for generic abscissas in its interior. Consequently the discriminant in $t$ must have at least eight positive-sheet folds counted with multiplicity in these two tails for an M-example. The leading cubic coefficient is constant, and each distinct off-axis oval needs two extrema of $x$ in the upper half-plane, counting just one oval per reflected pair. No bound eliminating eight such folds in the tails is established here.

## A test against ruling out the axis pattern itself

The surviving order really occurs with three nested mirror ovals and the required original invariant pairings. This refutes a stronger obstruction based solely on incompatibility of the two axis patterns. It supplies only **five** original ovals. Use
$$
 s=-1,\quad d=-3/8,\quad b=-4,\quad k=19/4,\quad
 (p_1,p_2,p_3)=(-7/10,-5/8,9/2).
$$
Here the order is $p_1,q_1,p_2,q_2,q_3,p_3$. The following is an exact real calculation, independent of complex smoothness assumptions. As in [the twelve-component certificate](../proofs/09-twelve.md), let $A=Pq$, $D=C^2B^2+4B^3-4AC^3-27A^2-18ABC$. Use consecutive rational bounds
$$
 -100,-10,-1,-.75,-.71,-.701,-.67,-.64,-.62,-.6,0,1,1.17,1.3,1.4,1.5,1.7,2,3,5,10.
$$
Numbering the first bounded gap 1, the Descartes variations of $D$ are 1 on gaps 1,3,5,13 and zero elsewhere including both tails. Those of $A$ are 1 on gaps 6,7,8,10,12,19 and zero elsewhere. No endpoint vanishes. The sign of $D$ starts negative and alternates across its four simple roots. The counts of positive roots at the bounds, by sign variation of $(A,B,C,-1)$ if $D>0$ and sign of $A$ otherwise, are
$$
 0,2,2,0,0,0,1,0,1,1,2,2,1,1,1,1,1,1,1,0,0.
$$
All original and mirror events are regular by simplicity. The two positive folds close one off-axis loop in the quotient. The axis events pair as $(1,2),(3,6),(4,5)$ in axis order, giving three invariant ovals plus the reflected pair. The first negative fold (gap 5) creates two smaller roots in $u=-t>0$ below the persisting large root. To check this, $W=3(-9A-CB)-2C(C^2+3B)$ is positive with zero variations on gap 5. At a double root $w$ in $t$ the sign of $W$ is that of $w-(C-2w)$ by coefficient comparison. The smallest $u$ disappears at $x_1$, reappears at $x_2$ and disappears at $x_3$. The next disappears at $x_4$. A new one born at $x_5$ joins the large root at the second negative fold (gap 13). At $x_6$ the single real $t$ root becomes negative and extends to infinity. Thus on the mirror the pairs are $(1,4),(2,3),(5,6)$, the last via infinity. Indeed the leading cubic in $t/x^2$ has just one real root, simple and negative. The two affine mirror ovals nest, and the disk of the third contains the axis interval through infinity since $K<0$ there and $K>0$ at $O$. It contains both affine ovals. Consequently an exclusion of eleven still needs to constrain extra original loops.

## A further directional restriction from the quartic argument

The [quartic incidence argument](../proofs/09-quartic.md) gives the following candidate necessary condition. Let $M$ be *any* real symmetric two-by-two matrix of ternary cubics with real projective determinant zero set regular and consisting of three nested ovals. Suppose its determinant is negative in the exterior, as for the mirror Hessian above. Then for every real $v\ne0$ the cubic $v^t M v$ is nonsingular at all its real projective zeros. Its real locus contains an oval in the closed annulus between the inner and middle ovals of the sextic and a pseudoline in the closed exterior of the outer oval.

Indeed rank zero is excluded by regularity. The incidence surface $Y=\{(x,[v]):v^t M(x)v=0\}$ is smooth by the same fold argument as for quartics. It lies over the two closed negative regions. Over the annulus $A$ the two sheets before gluing are separately labeled by the sign of the angular derivative in $v$, since the middle disk lifts to the sphere and thus fixes representatives for $M$. Joining them at the folds gives an orientable torus. Over the closed exterior $E$ the surface has Euler characteristic $2\chi(E)=0$ by multiplicativity on the interior after removing a collar. There is no requirement that this latter surface be orientable.

For now take the projection to $[v]$ to be Morse with distinct critical values. At a regular value the fiber over $A$ has at most one circle. All its circles are ovals in the plane since they lie in a disk, and two such ovals would use at least four intersections with a generic line meeting both interiors, impossible for a cubic. A Morse saddle on the torus has nonempty fibers on both sides and changes the number of circles by one. Equivalently, the oriented cobordism over a small interval containing just that saddle has Euler characteristic minus one and hence an odd number of boundary circles. This excludes every saddle there. Euler characteristic zero then excludes all extrema. The torus projects onto the entire direction circle by openness and compactness. Each regular cubic thus has one oval in $A$ and one pseudoline in $E$, the latter required by odd degree and unique by mod-two intersection. These account for the whole real cubic. On the exterior surface each regular fiber has one circle, so there is no local birth or death at an isolated extremum. Euler characteristic zero excludes the remaining saddles.

The genericity step uses perturbations of matrices, without requiring them to remain Hessians. At a fixed $x,[v]$ a critical point imposes the three independent real linear conditions of vanishing value and first derivatives on the directional cubic. Its two-jet is free, so singular second derivative imposes at least one more condition. The variables $x,[v]$ have dimension three. Two distinct critical points at a common direction impose six conditions with five variables, since cubics prescribe independent first jets at two points (take the points to be coordinate vertices). These bad sets project to sets of measure zero by covering the incidence conditions by smooth charts of smaller dimension, separating rank zero and one of the two-jet matrix. Small perturbations preserve the smooth real sextic scheme and signs. If there were any real singularity of a directional cubic for the original matrix, one could first make its second derivative nonsingular by a small change preserving its first jet at that point. The direction derivative is already nonzero by smoothness of $Y$. The resulting Morse critical point persists under a further generic small perturbation, contradicting the argument above. The original family is therefore a submersion on both surfaces and the same fiber descriptions follow.

In the even potential notation this rules out a real singular projective cubic
$$
 v_1^2(P-3sxy^2)+2v_1v_2y(-q'+y^2)+v_2^2(-q+r y^2)
$$
for *any* real direction of a putative eleven-oval example. It does not exclude singularities over nonreal points, so no nonvanishing of the complex discriminant is inferred without additional hypotheses. It remains to turn these restrictions into a bound on the extra real folds.
