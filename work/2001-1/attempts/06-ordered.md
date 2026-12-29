# [2001-1](../../../catalog/2001/2001-1.json) · Nested infinity, fourth crossing at a root of P

**29 December 2026. Candidate exclusion.** Use the hypotheses, notation and fold conclusions of [10-nested](10-nested.md) through “Locating the folds”. Consider a smooth reflection-symmetric quintic Hessian M-sextic with four transverse points at infinity on two nested ovals. We exclude the ordering $x_4=p_2$. Auxiliary genericity can be imposed by persistence.

Write $L=-P,\ R=-r,\ D=w^2-3xQ$ with $w=Q'$, so
$$
 A=LQ,\qquad B=LR-D,\qquad C=3xR+2w,\qquad
 H=A+Bt+Ct^2-t^3 .
$$
Here $D>0$ by $w^2-QQ''>0$ for a cubic with three distinct real roots. At $p_1,p_2$ there is a strictly negative root from the mirror outer oval, hence both nonzero roots are negative since $B=-D$. Thus $C<0$ at both points. For $u=D/C^2\in(0,1/4)$ the ratio $\mu=W/V^{3/2}$ there equals $(2-9u)/(1-3u)^{3/2}$, strictly decreasing in $u$. The increase of $\mu$ from $p_1$ to $p_2$ implies $D(p_1)C(p_2)^2>D(p_2)C(p_1)^2$.

Dilate to $q_3-p_2=1$ and set
$$
 X=x-p_2,\quad \ell=1+3p_2,\quad d=(p_2-q_1)(p_2-q_2)/\ell^2,\quad
 e=h_0-p_2,\quad a=(p_2-p_1)/\ell,\quad g=p_3-p_2,\quad K=k-5.
$$
Here $0<\ell<1$ since $p_2<0$ and $\ell=(p_2-q_1)+(p_2-q_2)$. Also $0<a,g<1$, $0<d<1/4$, $K>0$ and $e<1$. Then
$$
 3x=3X+\ell-1,\qquad Q=(X-1)(X^2+\ell X+\ell^2d),\qquad
 L=-(5+K)X(X+\ell a)(X-g),\qquad R=3(e-X).
$$
The necessarily positive polynomial
$$
 J=\frac{D(p_1)C(p_2)^2-D(p_2)C(p_1)^2}{a\ell^2}
$$
has only nonpositive Bernstein coefficients on each of the boxes $1/4\le e\le1/2$ and $1/2\le e\le1$, the other variables running over the indicated ranges. Hence $e<1/4$.

Now $C=-3x^2+9h_0x-2\delta<0$ throughout $(q_2,q_3)$. For $x\le0$ use $h_0>q_2$ and the decrease of $-3x^2+9q_2x$ for $x\ge q_2$ when $q_2<0$, giving $C\le 6q_2^2-2\delta=2Q'(q_2)<0$. For $x>0$ use $h_0<1/4$ and $\delta=(1+\ell+\ell^2)/3-\ell^2d\ge1/3$, giving $C\le27/64-2/3<0$.

Each extra loop forces two positive roots counting multiplicity. The remaining root is negative and the loop is upper. This requires $A<0$ and $B>0$ since the negative root exceeds the sum of the two positive roots in magnitude. Consequently $L>0$ and $R>0$. Thus every loop lies over $0<X<\min(e,g)$ and $e>0$. The upper death preceding the loops has $Z>0$, followed by signs $(-,+)^4$ at the four pairs of folds. Therefore all eight roots of $Z$ lie in this shortened interval.

Put $p_j^*=(-1)^j[X^j]Z$. These nine numbers are positive since $Z$ has positive leading coefficient. For $u=e,g$ and $j=0,\ldots,7$ we have
$$
 (j+1)u p_{j+1}^*-(8-j)p_j^*>0.
$$
Indeed every product of $8-j$ roots is strictly less than $u$ times the mean of the products obtained by deleting one factor. Average over those subsets.

## Integer check

Run python3 work/2001-1/experiments/06-ordered.py. It imports the polynomial operations from 06-pockets.py. Use parameter axes in the order $\ell,d,e,a,g,K$. Use the unnormalized basis $t^j(1-t)^{n-j}$ on a unit interval. Convert a power $t^i$ by multiplying by $(t+1-t)^{n-i}$. For the first sign check use multidegree $(6,3,2,3,0,0)$ after $d\mapsto d/4$ and clear $4^3$. Bisect twice in $e$ to test the two stated boxes.

For the remaining range use multidegree $(9,4,4,3,3,2)$ after $d\mapsto d/4,\ e\mapsto e/4,\ K\mapsto K/(1-K)$ and multiply by $4^8(1-K)^2$. The 21 strictly positive tests are numbered from zero, starting with $J,p_8^*,p_0^*,p_1^*,p_3^*$ then the displayed inequalities first for $e$, then for $g$, each in decreasing order of $j$. Read 06-ordered.txt in preorder. A digit selects a bisection axis from zero, left child first. F followed by a row number certifies that row has all coefficients nonpositive. L followed by row and positive integer weight pairs ending in $-1$ makes the same assertion for their weighted sum. Each restriction multiplies all rows by $2^n$ for the split axis of degree $n$, preserving the inequalities. The 151 leaves (maximum depth 36) exclude simultaneous positivity on the full box.

## Transfer to isolated singularities in the nested case

Assume the smooth exclusions above and in [10-upper](10-upper.md) and [10-nested](10-nested.md). I claim that thirteen affine components arising from two nested marked circles on an even quintic Hessian are excluded also in the singular case of four distinct directions at infinity. Use the normalization and preliminary smoothing of the reflection appendix in the paper. Equality requires an irreducible sextic with eleven real projective components, and the only possible defects are ordinary isolated real nodes away from infinity. The two marked circles are regular and survive. Smooth first within arbitrary symmetric cubic matrices with the same parity. Along a sequence to the limit fix the discrete order, oval labels and pairing of the marks. The topological argument and first-fold calculation of 10-nested use only this parity, the topological inputs, the count of real marks at infinity for both structures and strict crossing signs. In particular the first four slots include two of each label by the mirror ring and $x_1=q_1,x_6=q_3,x_5=p_3$. Here these labels designate zeros of diagonal entries at $y=0$.

Only $x_3=x_4$ is possible, since the other two invariant ovals $(16),(25)$ meet infinity, and each collision comes from one shrinking oval. If these slots have different labels then the node is rank zero. Indeed the smoothings converge back to diagonal entries $P,q$ on the axis. The argument of the reflection appendix opens all nodes within the potential family unless slots 3 and 4 are both $P$ and there are four other rank-one node pairs. In detail, slots 3 and 4 cannot both be $q$. Rank zero at any site is avoided by generic perturbation transverse to the negative definite derivative plane. At a rank-one site off the axis the cofactor of $P$ is nonzero by the two conflicting derivative conditions in the appendix. Interpolation in $P$ therefore suffices at up to four distinct abscissas. Distinct pairs have distinct abscissas by degree, and at a $P$-double axis node $B=-D<0$ since $Q\ne0$. There the other roots are nonpositive by taking limits from the three-negative-root gap $(x_2,x_3)$. So no other pair shares that abscissa. The condition of opening a rank-one node is strict, compatible with all rank-zero exclusions.

Consider the remaining exception
$$
 q_1<q_2<p_1=p_2=x_3=x_4<p_3<q_3 .
$$
The tests $p_2<0$ and $h_0>q_2$ are strict at the limit. The mirror definite ring between outer and middle disks has both diagonals negative over the axis segment from $x_4$ to $x_5$ and on its side approaching negative infinity. Above $x_4$ this gives $P+3xt<0$ somewhere at positive squared height, and above $q_2$ gives $Q+3(x-h_0)t<0$ somewhere. These strict tests use the regular first-exit argument of the appendix. The mirror outer boundary stays separate from all inner boundaries off the axis because there are no off-axis real mirror singularities. At $q_3$ the original host gives a positive definite point on a vertical ray, so $h_0<q_3$ as well. At $x_4$ the ring also supplies negative $H(x_4,-t)$ somewhere for $t>0$. Since $H(x_4,T)=T(-D+CT-T^2)$, the two nonzero roots at this abscissa are distinct and negative.

Every off-axis node is a limit of a shrinking loop. Hence its abscissa lies between $x_4$ and $q_3$, strictly so by the root descriptions at $x_4$ and the surviving positive host root at $q_3$ in addition to the axis. Each such node forces a simple zero of $Z$: its root in $T=y^2$ is exactly double by the definite quadratic part, the third root is distinct, and the discriminant has order two in $x$. Differentiating $4V^3-W^2$ gives $-WZ/V$ modulo the discriminant, where $V,W$ are nonzero. Thus the limiting octic is nonzero. All eight roots of the octics of the preliminary smoothings (normalize the leading coefficient in $T$ to $-1$) lie in $(x_4,q_3)$ by the first-fold argument. In fact they lie between the first upper death and the last lower birth. The first upper death stays away from $x_4$ since the limiting cubic there has distinct roots. Consequently $Z(x_4)>0$, by continuity of projective root multisets and of the sign on the exterior interval.

Use $a=0$ in the ordered certificate above. The polynomial $J$ at this endpoint is
$$
 -C(p_2)^4\, (D/C^2)'(p_2)/\ell .
$$
It is strictly positive because $\mu'(p_2)>0$ and to first order at $p_2$ the identity for $\mu$ at a root of $P$ still holds, since $P=P'=0$. The Bernstein check gives $e<1/4$ as before. Therefore $C<0$ and every node uses the upper pair over $0<X<\min(e,g)$. The shrinking loops of the preliminary smoothings also use the upper pair by separation from the third root. All eight octic roots therefore lie between the first upper death and the last loop death. Passing to the limit gives the strict shortened interval for all eight roots with multiplicities, since the first death stays away from $x_4$ and the last loop converges to a node strictly within this interval. The 151-leaf check applies unchanged and excludes this last case.

This argument does not address two disjoint marked circles each individually invariant under reflection, or a single marked circle on a projective curve with only ten components.
