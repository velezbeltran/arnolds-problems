# [2001-1](../../../catalog/2001/2001-1.json) · Two collisions along a double line

**Candidate strengthening, 29 December 2026.** Combine this argument with [10-separation](10-separation.md). For $F$ near $\frac{67}{16}x^5+5x^4y+5xy^4+y^5$ there is a constant $\epsilon>0$ such that a quintic with layers $F+F_4+F_3+F_2$ has at most **twelve affine Hessian components**, including singularities, whenever
$$
   \|F_4\|\le\epsilon\max(\|F_3\|^{1/2},\|F_2\|^{1/3})
$$
in fixed coefficient norms. One may first translate the potential. The proof is local in the leading form. The prior analytic and topological arguments, including the previous note's dependencies, and two finite polynomial checks are required.

Indeed scale the maximum to one as in [06-nonremovable](06-nonremovable.md) and argue by subsequence at the displayed leading form. A zero maximum with the quartic zero just gives the homogeneous determinant. A pure nonzero limiting quadratic is excluded by the eight nonreal directional roots counted with multiplicities as in [10-residues](10-residues.md). Thus only a nonzero limiting cubic needs consideration. All limits considered below have zero quartic. The previous argument leaves one marked oval among ten projective ovals on arbitrarily close generic cubic matrices, a nonzero limiting directional discriminant, and one nonreduced angular fiber over the pocket gap $Q$. Here we handle the two remaining degeneracies on its double line.

## Normalization and signs

Use the spatial double root as the first coordinate vector and the corresponding critical direction as the second. Thus use the ordinary axes or the pair $(1,-1/8),(1,-2)$ from the previous note. After a positive scalar multiplication write the leading form as
$$
    (a x^5+5b x^4 y+5c x y^4+d y^5)/20,\quad
   (a,b,c,d)=(67,16,16,16)\ \text{or}\ (519,248,2048,6144).
$$
For the angular direction $(1,t)$ the binary leading cubic has coefficients in binomial convention
$$
 (A,B,C,D)=(a+2bt,b,ct^2,2ct+dt^2).
$$
The four distinguished real directions in the new chart are $0,-p,-r,\infty$ with $(p,r)=(1/8,2)$ or $(1/16,1)$, by the change of axes. Their spatial double roots are $\infty,-r,-p,0$, respectively. The first two spatial roots are in $R$ and the other two in $Q$.

At infinity in the angular variable the nonreduced condition gives $F_3$ divisible by $x^2$ and $F_2$ divisible by $x$. The coefficient of $x^2y$ in $F_3$ must be strictly negative. In fact the two critical points over $R$ must be ordinary saddles. Each lies in the exterior. The other fold over $Q$ (at $-r$) already uses the only available exterior extremum or the only available additional conjugate pair, by [10-separation](10-separation.md). A cubic or quartic stationary variation over $R$ would need a further nonreal pair or a further exterior extremum by the alternation argument there. Another nonreduced fiber is impossible since the cubic term is nonzero. Thus the opposite signs of the spatial quadratic and transverse quadratic terms at $t=0$ give the claimed sign, since $b>0$.

By a common rescaling of space, including a possible reversal and renormalization to keep the fifth layer fixed, we can therefore write
$$
 F_3=-\tfrac b2 (X x^3+3x^2y),\qquad F_2=bE x^2+2bgxy,\qquad
 j(x)=b(x^3-3x+2g).
$$
Here $j$ is the restriction of the mixed Hessian entry to the double line $y=0$. Thus the two remaining collisions are $g=0$ and $g=1$, allowing the reversal which negates both $E,g$. At a finite pair with angular slope $t\ne0$ and spatial slope $s$ the sign determining the type is the sign of
$$
     -[c(t^2+2st)+d s t^2](X+2t+s).
$$
Indeed the first factor in brackets gives the spatial quadratic up to a positive factor, and the second with the negative sign gives the transverse quadratic up to a positive factor. Direct substitution makes the bracket positive at both pairs. The saddle over $R$ therefore requires $X>2p+r$, i.e. $X>9/4$ or $X>9/8$ respectively.

## Three polynomial identities

Write $h=h_t$ for the leading cubic and set
$$
 U(x,y)=(B^2-AC)x^2+(BC-AD)xy+(C^2-BD)y^2,\quad
 \delta=(BC-AD)^2-4(B^2-AC)(C^2-BD),
 \quad V=(h_x U_y-h_y U_x)/3 .
$$
Evaluate $U,h,V$ at $(-1,X+2t)$ when no arguments are shown. Put $Q_0=E+2gt$. We use
$$
 V^2-4 U^3=\delta h^2,\qquad
 c_4\ \propto U,\qquad
 \operatorname{disc} G_t\ \propto\delta T,\quad
 T=b^2h^2-2b V Q_0^2+\delta Q_0^4 .
$$
The proportionality constants are nonzero and independent of $t$.

For verification take a general ternary cubic $h+(\ell x+m y)z^2+qz^3$ and evaluate at $(-m,\ell)$. The $c_4$ formula follows from [10-c4](10-c4.md). For $h=x^3+y^3$ we have $U=\ell m$, $V=\ell^3+m^3$, $\delta=1$. The affine critical equations are $3x^2=-\ell,3y^2=-m$. Their critical values have product proportional to
$$
 (V+27q^2/4)^2-4U^3 .
$$
This gives the ternary discriminant up to scale since none of the critical points is at infinity and the four critical values are distinct for generic $\ell,m$. The coefficient of $q^4$ is constant by homogeneity with the weight of $z$. The first identity is immediate too. For general squarefree binary $h$ make a complex invertible two-dimensional substitution of determinant $d_0$. The evaluation vector becomes $d_0$ times the inverse acting on the old vector. Thus the evaluated $h,U,V$ acquire factors $d_0^3,d_0^4,d_0^6$ and $\delta$ acquires $d_0^6$. Hence $(V+27\delta q^2/4)^2-4U^3$ has the same weight twelve as the discriminant and the two identities follow in general by continuity. In our coordinates $(\ell,m)=-3b(X+2t,1)$ and $q=2bQ_0$, giving the displayed formulas.

The binary discriminant $\delta$ accounts for four nonreal roots. **All finite roots of $T$ must be real.** Even when the second fold over $Q$ costs a nonreal pair instead of an exterior extremum, the pair approaches a real direction and the limiting discriminant therefore still has only the four nonreal roots.

## Large $X$

Take $X\ge5$ or $X\ge3$, respectively. Then the three other distinguished angular roots give ordinary saddles. The other fold over $Q$ therefore forces an exterior extremum on the nearby surfaces. Hence there are twenty simple real directional roots and exactly one exterior extremum.

In this range $U$ has at most two real affine roots counted with multiplicity. The sextic has at most two positive roots by Descartes, since its coefficient signs in ascending order are $+---+++$. On $[-r,-p]$ it is strictly positive by the coefficient check below. At all other negative arguments $h_t$ splits strictly, so its negative Hessian $U$ is positive definite. Indeed the only simple real binary discriminant roots are the four indicated ones, and at $0$ the leading term of $\delta$ is $8b^3ct$, negative to the left, the split sign. Also $U(0)>0$. Consequently the degree-eight $c_4$ has at most four real roots including two at infinity, the leading sextic coefficient being positive.

By [10-wronskian](10-wronskian.md) the cyclic sign sequence at the twenty roots has at most four switches. Four would require three or more switches across negative discriminant intervals, hence at least six real $c_4$ roots by [10-c4](10-c4.md), impossible by passage to the limit. There are therefore two switches, as both node types occur. The all-negative residue test of [10-separation](10-separation.md) now applies in the **original** coordinates. The three ordinary marked signs are negative. All four nonreal roots are simple in the limit by the count, and the nonreduced direction forces the separating quadratic to vanish there by the diverging-residue argument. The seven-term version of the test in the section on quartic perturbations gives the same contradiction. This reduces $X$ to the indicated closed bounded ranges.

## A double zero of $j$ with $a-3bX+2bE\ne0$

Here $g=1$. The marked points on the double line are $x=0$ (the other linear factor), $x=-2$ (a simple root of $j$), and $x=1$ (a double root). At least six real critical points and no exterior extremum must approach the exceptional direction, as in the last section of 10-separation. The charts there apply away from the double root. We count the contributions near $x=1$.

In direction $(t',1)$ eliminate transverse stationarity in $y$, using $G_{yy}\ne0$ at the double root. At the limit the reduced equation is divisible by $t'$, and after division it starts with $2j(x)+(a-3bX+2bE)t'$ near $x=1$. Indeed the mixed Hessian entry has zero $y$ derivative there, so the first derivative of the stationary $y$ with respect to $t'$ is zero. Hence the limiting equation locally consists of $t'=0$ and a graph $t'=h_*(x)$ with a strict quadratic extremum at 1. Reverse $t'$ if necessary to have $h_*>0$ off that point.

By analytic preparation in $t'$ the perturbed stationary graph is
$$
                  t'=m(x)\pm\sqrt{D_*(x)}
$$
where $m,D_*$ converge analytically to $h_*/2,h_*^2/4$ on a small neighborhood. There are at most four real zeros of $D_*$ near 1 counting multiplicity, and all are simple by smoothness of the incidence surface. At such endpoints the projection to $t'$ is regular along the graph, so none is a critical point. On each open graph the transverse sign is fixed, being the sign of the negative transverse second derivative of the equation divided by the direction derivative. The same alternation argument thus permits at most one critical point on each graph. All graph portions being used may be taken in a small fixed angular interval about zero disjoint from the other fold's contribution. In fact any critical point here must approach the exceptional direction, since the other limiting graph has nonzero derivative off $1$.

On the outer subintervals the minus graph continues the original stationary graph on the punctured line. Count these continuations with the three arcs between the three marks, using the graph joins in 10-separation. If $D_*$ has real zeros, the outer plus graphs have **no** critical points. Their derivatives at the fixed cuts have signs minus on the left and plus on the right by convergence to $h_*$. The same signs hold near the first and last zeros from the outside by simplicity. One simple critical point is therefore impossible, and two are excluded by alternation. At most one bounded positive interval of $D_*$ remains between the outer ones, giving at most two additional critical points. If $D_*$ has no zeros, the minus graph can be divided at a regular cut near the mark, and the plus graph contributes at most one. This gives at most $3+2=5$ in either case, a contradiction.

We are left with $g=0$, or $g=1$ and $2bE=3bX-a$.

## Exact finite checks

Run [10-collisions.py](../experiments/10-collisions.py) with Python 3 and assertions enabled. All tests are integer calculations. The following gives the scales and the logical content.

The polynomial dictionary uses variables $t,u,v$. In the function computing $T,U$, the evaluation vector is multiplied by a scale $s$ and the angular coefficient $Q_0$ is given with denominator $d_1$. The outputs include factors $s^6d_1^4,s^2$ respectively. For the large-$X$ test take $8X=Y+u$ for $Y=40,24$, respectively, and $u\ge0$. The code checks the stated coefficient signs termwise. Substituting
$$
      t=\frac{-1-r W v}{W(1+v)},\qquad W=1/p
$$
and clearing the denominator to power six yields a polynomial with nonnegative coefficients and positive constant term. This proves strict positivity through the interval except possibly at $-r$, where the spatial quadratic and transverse quadratic are nonzero so $c_4\ne0$ by the double-root formula in 10-separation.

For $g=0$, let $X$ traverse its closed interval affinely in $u\in[0,1]$ and put $E=v/(1-v)$ for $v\in[0,1]$, sufficient since $E$ occurs squared. The resulting $T$ after clearing has degree at most ten in $t$, six in $u$ and four in $v$. Suppose its binary form of degree ten splits over the reals. Then for coefficients of every real linear substitution Newton's inequalities imply the weaker test
$$
         j(10-j)c_{j-1}c_{j+1}\le(j+1)(11-j)c_j^2
         \qquad(1\le j\le9).
$$
This holds also for signed roots by differentiating to a quadratic in homogeneous coordinates and using Rolle. The script constructs three-row witnesses by expanding $t=(n+mz)/(d+z)$ or $(n+z)/d$ after clearing to degree ten. Reversing the coefficient order before and after substitution is also used. The choice of witness indices only affects speed.

For each box the code stores the eleven coefficients in tensor Bernstein form, up to one common positive integer factor. Conversion of $u^i$ uses the coefficients $\binom{j}{i}/\binom{6}{i}$, and likewise in degree four for $v$. Hence each substituted coefficient is bounded by its extreme values on the 35 control vectors. At a leaf the two neighbors have the same strict sign, and the product of the lower absolute bounds already violates the inequality with the upper absolute bound for the middle term. Otherwise take both halves along alternating axes by midpoint de Casteljau subdivision, clearing denominators uniformly. The two runs give 189 and 169 leaves, both at maximum depth ten.

Finally take $g=1$, $X=(a+2u)/b$, $E=(a+3u)/b$. The polynomial $T$ is divisible by $u^2$ and has degree at most nine in $t$. At $u=0$ it vanishes identically, excluded by the nonzero discriminant hypothesis. Form $P=T/u^2$. If all finite roots were real then the symmetric matrix of
$$
                 \frac{P(x)P'(y)-P(y)P'(x)}{x-y}
$$
in the powers zero through eight would be positive semidefinite. Indeed partial fractions for $P'/P$ express the quotient as a sum of positive multiples of $P(x)/(x-r)$ times $P(y)/(y-r)$ over distinct real roots $r$. This applies also if degree drops. Each leading principal minor would therefore be nonnegative.

The code constructs the matrix by summing the shifted coefficient differences from division by $x-y$. The nine leading minors have degree at most $9\cdot8=72$ in $u$. They are computed at integers 1 through 73 by fraction-free elimination with nonzero pivots and interpolated exactly by Newton differences. For each endpoint $u_0$ of the allowed interval, substitute $u=u_0 z$ with $0<z\le1$ and remove the lowest power of $z$ in each minor. The tests use $16u_0$ as integer input. Conversion to Bernstein coefficients again uses binomial ratios, clearing by the degree factorial and the appropriate power of 16. At each leaf some minor has all coefficients strictly negative. The leaf-count and depth pairs are $(4,3),(6,5)$ and $(4,3),(7,6)$ respectively. Thus $P$ cannot have only real finite roots. This finishes both collisions.
