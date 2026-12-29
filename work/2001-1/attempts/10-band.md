# [2001-1](../../../catalog/2001/2001-1.json) · Small quartic perturbations along a family of quintics with four marks

**Candidate local obstruction, 29 December 2026.** Put
$$
 F=x^5+m^{-2}\Re(x+iy)^5,\qquad m=\sqrt k+1/\sqrt k,\quad 13\le k\le400.
$$
There is an open neighborhood of this compact family of leading forms and an $\epsilon>0$ such that for leading form in that neighborhood and
$$
 \|F_4\|\le\epsilon\max(\|F_3\|^{1/2},\|F_2\|^{1/3})
$$
the affine Hessian has at most twelve components including isolated points. The norms are fixed coefficient norms, and one can translate first. This uses the prior results and hypotheses in [10-separation](10-separation.md), [10-collisions](10-collisions.md) and [10-harmonic](10-harmonic.md). Below are the changes needed in those proofs.

## Limits and residues

As in 10-collisions normalize the maximum to one and argue by subsequence converging to an exact member of the displayed family. The pure quadratic limit is excluded as there. The identically zero discriminant argument of 10-separation also applies. Indeed the leading Hessian is squarefree since there are four simple real marks and the other two are conjugate. For the polar square exclusion the ordinary coefficients of the rescaled polar in direction $(u,v)$ are
$$
 ((m^2+1)u,-4v,-6u,4v,u).
$$
If $v\ne0$ the two extreme coefficients of a square must agree by comparing odd powers, giving $u=0$ which is impossible. If $v=0$ the square condition gives $m^2=8$, also impossible.

The remaining limiting discriminant has four nonreal roots. For the two-marked-oval case there are twenty nearby simple real directional roots. In the one-marked-oval case the same count applies whenever one exterior extremum is forced. We explain how to use the residue tests when this count holds and there are two changes of label. In the regular two-marked-oval perturbations both labels occur and there are exactly two changes. The single-marked-oval use below is only after the large-$X$ test.

At most one distinguished direction can have a nonreduced cubic, as the limiting cubic term is nonzero. In this event the residue argument forces $S$ to vanish there and drops that summand. The nested sign test of 10-harmonic remains strict for three nonzero weights. In any corner product with positive coefficient the exceptional entry must be inactive, since all corner values have the same weak sign at the distinguished point and their sum there vanishes. Thus every mixed corner support used in the proof still has its required nonzero divisor and its positive linear bound applies.

For the disjoint sign test it suffices to have all the nonexceptional signs negative. Choose the roots of $S$ directly next to the first and last definite directions, in the respective switch gaps, allowing the same limiting root twice. Since the nonexceptional distinguished directions are saddles, the definite block cannot span any of them. When there is a nonreduced direction, at least one root of $S$ limits there by the diverging residue argument. No definite node can limit to the interior of a split interval. Indeed the only possible affine limit is the origin, requiring $L_v=0$ by stationarity. This would give a second multiple root of $F_3$. Thus the other limiting factor also has its zero on the adjacent closed nonsplit interval. If both converge to the exceptional direction take that same interval. The corner supports of the disjoint test are again strict with the exceptional entry inactive in every used corner.

If all four distinguished signs are negative and no exceptional entry occurs, the definite block lies between consecutive distinguished directions. Suppose the containing interval has split leading cubics. Its endpoints cannot be limits of definite nodes by the endpoint computation in 10-harmonic. In the two-marked-oval case both changes of sign occur across negative discriminant gaps, forcing at least four limiting octic roots between these same distinguished directions by [10-c4](10-c4.md). There are none at the endpoints. Within the split interval the octic is a positive definite quadratic form in $L_v$ varying analytically with direction. Thus all four roots must coincide at a multiple root of $F_3$ and its multiplicity in $F_3$ must be three. Indeed a double root makes $L_v$ vanish simply and gives octic order two.

This possibility has an elementary contradiction. Up to positive scaling $F_3=-(x-\lambda y)^3$ with $|\lambda|<1/\sqrt k$, by the signs on all four spatial directions, and $S=-(1-\lambda t)^2$ by choosing its roots adjacent to the definite block. For $J=1$ the real sum in the residue inequality divided by $m^2$ is
$$
 \sum_{\rm real}\frac{1}{(1+t^2)(1-\lambda s)}\ge2
$$
by pairing opposite slopes. The complex sum equals
$$
 -4\Re\frac{i}{m(1+(1+im)\lambda^2)}
 =\frac{-4\lambda^2}{(1+\lambda^2)^2+m^2\lambda^4}>-1.
$$
This contradicts the residue inequality. All other disjoint cases use the nonsplit test of 10-harmonic.

## The remaining single marked oval

By the local arguments of 10-separation and 10-collisions only a limiting nonreduced cubic over the pocket $Q$ needs treatment. Use their normalization with spatial and angular basis vectors $(1,1/\sqrt k),(1,\sqrt k)$ respectively, reflecting first if necessary. The leading form, up to positive scaling, is
$$
 (a x^5+5b x^4y+5c xy^4+d y^5)/20,\qquad
 (a,b,c,d)=(k+5,k+1,k(k+1),k(5k+1)).
$$
This follows by direct polarization using $(1+i/\sqrt k)(1+i\sqrt k)=im$. The angular marks of the cubic discriminant are $0,-p,-r,\infty$, where
$$
             p=2/(k+1),\qquad r=(k+1)/(2k).
$$
The reversal of pairs and assignment of spatial intervals are as in 10-collisions. The two finite nonzero pairs have $c(t^2+2st)+dst^2>0$ by substitution, so $X>2p+r$ is again necessary.

For $X\ge2$ we have $X>2r+p$, giving three ordinary saddle signs. The other pocket fold forces an exterior extremum. The check below proves that the affine sextic $U$ of 10-collisions has at most two real roots. As there, the octic count excludes four changes of label and the resulting two-change, seven-term residue test above gives a contradiction. This use for a single marked oval always has the nonreduced direction, so it needs no assumption about which gaps change sign.

For $2p+r\le X\le2$ the local graph count of 10-collisions is unchanged. That proof used only $b,c>0$, the simple folds, the sign at the opposite saddle and the direction budget. It leaves $g=0$ or $g=1,\ 2bE=3bX-a$. The next tests contradict real splitting of $T$ in these cases.

## Exact verification

Run **python3 work/2001-1/experiments/10-band.py**. The imported checks of [10-collisions.py](../experiments/10-collisions.py) run first. The new checks take about forty seconds on the development machine. All tests are over integers.

* For the bound on $U$, set $X=2+u$. The coefficients by ascending powers of $t$ have signs $+---+++$ for $k\ge13,u\ge0$, from their coefficients in $k-13,u$. On $[-r,-p]$ substitute $t=(-4k-(k+1)^2 v)/(2k(k+1)(1+v))$ and clear the sixth power of the denominator. All coefficients in $k-13,u,v$ are nonnegative with strictly positive constant in $u,k-13$ at each power of $v$. The $k$ degree before and after substitution is at most four and sixteen respectively. This verifies the Descartes and split-interval argument in 10-collisions.
* At $g=0$ interpolate $X$ between $2p+r$ and 2 using $u\in[0,1]$ with common denominator $2k(k+1)$. Use $E=v/(1-v)$ as before. The cleared polynomial has degrees at most $10,6,4,20$ in $t,u,v,k$, since $h,V,\delta$ before clearing have coefficient degrees at most $2,6,8$ in $k$ and the evaluation vector has clearing scale of degree two. Compute the 35 Bernstein controls in $u,v$ as in 10-collisions. For each control interpolate its polynomial in $k$ at integers $13,\ldots,33$. On each interval $[l,r]$ use $k=(l+rs)/(1+s)$, clearing to degree twenty. This gives a further 21 controls per control with nonnegative weights. Subdivide only $u,v$ alternately, carrying the full vector of 21 rows in every step.
* Use the same degree-ten substitutions as 10-collisions, now with the full Newton bound. For adjacent coefficients $P,Q,R$ centered at $j$, real splitting implies
$$
          (j+1)(11-j)PR\le j(10-j)Q^2.
$$
  The selected witness violates this at **every** control with the same strict sign of $P$. This suffices by convexity of the positive definite cone, applied after a common sign to the matrices with diagonal $P,R$ and off-diagonal $Q\sqrt{j(10-j)/((j+1)(11-j))}$. The counts and depths for the five successive intervals cut at $13,25,50,100,200,400$ are $(19,8),(39,12),(121,16),(117,14),(221,16)$.
* At $g=1$ write $X=(a+2u)/b,\ E=(a+3u)/b$ as before. The allowed interval for $u$ is $[-(k^2-1)/(4k),(k-3)/2]$. Use $u=kw$, so $-1/4\le w\le1/2$ suffices. At $u=0$ the discriminant would vanish identically. Otherwise use the same Bézout matrix for $T/u^2$, retaining its leading minors of orders five through eight. The cleared $T$ has degree at most eighteen in $k$ after substitution, by the same degrees of $h,V,\delta$ and the linear scales $a,b,u$. Thus the minors have degrees at most $288$ in $k$ and $64$ in $w$. Their values as polynomials in $w$ come from the previous fraction-free interpolation in $u$ and multiplication by $k^j$ at coefficient $j$. Interpolate $k$ on integers $11,\ldots,299$. The identities that $T$ has no terms below order two in $u$ and none above degree nine in $t$ are checked on this grid, hence hold identically.
* Strip common powers of $k,1+k$ and a positive integer content from each minor. Remove the lowest power $w^i$ on substituting $w=e z/4$ with $e=-1,2$, keeping the factor $e^i$. Use the same cleared substitution for $k$ as in the zero case. For $z\in[0,1]$ use ordinary Bernstein controls times $D!4^D$ in the remaining degree $D$. Indeed $\binom{D-h}{j-h}j!(D-j)!=D!\binom jh/\binom Dh$ at coefficient $j$ for power $h$. Apply midpoint subdivision only in $z$. At each leaf some minor is strictly negative in every control including the entire $k$ range. For $[13,20],[16,64],[64,400]$ the respective pairs of counts and depths are $(8,7),(7,6)$ then $(7,6),(8,7)$ then $(4,3),(10,9)$. This completes the exclusion.
