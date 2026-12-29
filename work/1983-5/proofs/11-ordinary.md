# [1983-5](../../../catalog/1983/1983-5.json) · Repeated ternary blocks without the reciprocal tests

**Candidate bound, 29 December 2026.** Retain the ordinary graph tests of [15-graphs](15-graphs.md), using the three-coordinate construction in [11-block](11-block.md) with the updated planar height in [14-block](14-block.md). The parameters and estimates here do not require the simultaneous reciprocal tests of [11-projective](11-projective.md). For every fixed $n$ the construction gives
$$
 M_n(d)\ge T_n d^n-O_n(d^{n-1}),\qquad
 T_n\ \gtrsim\ \left(\frac{173+\sqrt{26789}}{768}\right)^{n/3}.
$$
The base is about $.7596540987$. The construction has all critical points real Morse when $d$ is divisible by four. For other degrees only the bound on maxima is claimed, by a small perturbation increasing the degree by at most three. For comparison the unrestricted recurrence in Appendix A of [the paper](../paper.tex) has an exponential base between $.758$ and $.759$ by testing its denominator.

## Ordinary tests

Put $d=2m$ with $m=2a$ even. Construct a polynomial $P_N$ of degree at most $d$ in each dimension $N$. Require the following for any finite list of smooth maps near zero
$$
 (x_1,\ldots,x_k,u)\longmapsto(x_1,\ldots,x_k,\psi(x_1,\ldots,x_k,u)).
$$
The variables $u$ have arbitrary finite dimension. For $k<N$ suppose $b(u)=\psi_1(0,u)$ has a Morse point at $u=0$ with $b(0)\ne0$. For $k=N$ omit $u$ and $\psi$. The pullback should have $(d-1)^k$ selected real Morse points arbitrarily near zero, including at least $T_Nd^N-O_N(d^{N-1})$ maxima in the identity case $k=N$.

When $k<N$ and $b(0)b''(0)$ is definite of sign $\sigma$ require at least $B_{N,k}^\sigma d^k-O_N(d^{k-1})$ maxima, the split uniform over all maps and fixed before the finite list is received. We use lower bounds for
$S_k=B_{N,k}^++B_{N,k}^-$ independent of $N>k$. A zero-dimensional parameter block is admissible for either sign, and a point alone counts as a Morse maximum. Start with the plane of 15-graphs, with
$$
 T_2=1/2,\qquad S_0=1,\qquad S_1=1/2.
$$
The exact split for the seed is $(1,0)$ at $k=0$ and $(0,1/2)$ at $k=1$. Every occurrence of a coefficient or a fraction below is to leading order with an error one degree lower in the relevant count.

## Block counts and signs

Use a degree-$m$ ternary polynomial $R(z,x,y)$ as indicated above, with homogeneous part $H$. Write its coordinates in this order. We recall the needed properties with the signs made explicit.

* There are $(m-1)^3$ Morse points of $R$ of nonzero value. Among them at least $7/24$ of $m^3$ are maxima, and $1/48$ are minima. These come from the sheet, pair, triple, and bounded-chamber contributions of 11-block with 14-block.
* For the projection to $z$ of $R=0$ we have $m(m-1)^2$ Morse points. At each, $R_z\ne0$ and the height Hessian is the restricted Hessian of $R$ divided by $-R_z$. Call the latter restricted Hessian the numerator. At least $13/24$ of $m^3$ are negative definite numerators, and $1/24$ are positive definite. In **each** selected class at least half the corresponding guarantee can be taken to have negative definite height Hessian.

Here are the details of the second assertion, supplementing [15-angular-block](15-angular-block.md). Each of $2\binom a3$ triple maxima on the smoothed plane product yields two height maxima on the sheets with opposite $R_z$ signs, hence $1/24$ in each numerator class. At the lifts with $P=Q=0$ in the notation of 11-block let $dz=\alpha\,dP+\beta\,dQ$ at the limiting point. The new direction of height has curvature sign $\alpha$. At the continued stationary point $R_z/\tau\to1/\alpha$, by evaluating $dR=\tau dP-2Q\,dQ$ on the coordinate direction changing only $P$. Thus every lifted height extremum here has negative numerator. The plane contributions supply $3/8$ more negative numerators, with height signs split equally. Indeed at the paired folds of the smoothed lines of 14-block, the two sheets keep opposite height curvatures on the two folds, one negative numerator per fold. At the simple roots on each line, the signs of the height curvatures alternate by interlacing. The pair-line contributions supply $1/8$ more negative numerators with equally split height signs, since $\alpha$ has sign given by a fixed nonzero multiple of the reciprocal of a univariate derivative at successive simple roots. Thus $1/24+3/8+1/8=13/24$ with the required bias.

* On a sufficiently distant section $z=z_0$ there are $(m-1)^2$ real Morse points of nonzero value. On its zero curve there are $m(m-1)$ Morse projections to $x$, with corresponding negative and positive numerator fractions $3/4,1/4$ and height signs split equally in each class. Indeed the $4\binom a2$ lifts over folds of smoothed line pairs contribute opposite numerator signs over each fold, and opposite heights on the two folds. At the $am$ additional points the numerator is negative by the regular square term in the fiber coordinate. The new height curvature sign alternates on each line. This uses exactly the distant-section limits of 11-block.

* For such $z_0$ and a sufficiently distant $x_0$ the line $R(z_0,x_0,y)$ has $m$ real simple roots. The forms $H(1,x,0)$ and $H(0,1,y)$ have $m$ real simple nonzero roots each. For the former statement about $H$, use the $a$ unsmoothed factors $1-t^2\lambda_i^2 x$ and the strictly positive top height at the roots, as in [15-escape](15-escape.md). For the latter use $-t\lambda_i y-t^2\lambda_i^2$ and positivity near $(x,y)=(1,0)$.
* In $H(z,x,1)$ there are $(m-1)^2$ Morse points of nonzero value, including at least $3/8$ maxima and $1/8$ minima as fractions of $m^2$. There are $m(m-1)$ Morse projections to $z$ of its zero curve, with nonzero projected values and equal signs of the height Hessian. This is the section argument of 15-escape. Explicitly the original lines are $z=t\lambda_i+t^2\lambda_i^2x$, crossing at $x=-1/(t(\lambda_i+\lambda_j))$, $z=t\lambda_i\lambda_j/(\lambda_i+\lambda_j)$. Both projected and height derivatives across these pairs in the two line coordinates have opposite signs. The top pair coefficient is negative there and the planar height is positive there. The height on each line has $m$ real simple roots with $m-1$ interlacing extrema, off the crossings. The counts follow by the same local sheet, pair and off-curve arguments as on the preceding distant section. In particular the maxima include $a(m/2-1)+\binom a2$ from the curves, and minima include $\binom{a-1}2$ from the bounded chambers. Projected values at the height roots tend for fixed small $t$ to $t\lambda_i+O(t^2)$ before the last two smoothings.

## Graph induction

Group the variables from the start into triples. If one variable remains, use $p(v)=\prod_{i=0}^{m-1}(v-i)$. If two remain use $R(z_0,x,y)$. Add a positive multiple of each block to one to get $L$, and put
$$
 P_N=-L^2+\tau P_{N-1},
$$
where the preceding polynomial omits the last variable. Choose blocks in reverse order, with a large positive amplitude for each and then small positive coordinate scales from last to first within that block. Thus
$$
 z=z_0+Z/\delta,\quad x=x_0+X/\eta,\quad y=y_0+Y/\xi.
$$
Take $z_0$ sufficiently distant with sign to be specified, then $x_0$ sufficiently distant negative, then $y_0$ the leftmost line root. Every block vanishes at the origin. All selected $z$ projections have the same shifted sign $-\operatorname{sgn} z_0$ and all selected $x$ projections on the section have positive shifted coordinate.

Consider tails of $L$ after setting some initial free coordinates to zero. With $q$ free coordinates left the required counts are $(m-1)^q$ Morse points of nonzero value and, for $q>0$, $m(m-1)^{q-1}$ Morse projections of the zero locus to the next free coordinate. These projections must have nonzero solved coordinate and be regular in that coordinate. Include the auxiliary parameters as variables of the stationary problem. For a fully free block send its scales to zero in bounded physical variables. Its contribution separates additively from succeeding terms. Use each later stationary point, including the constant one on a point for an empty tail. For large amplitude the assertions follow from the block data on levels near zero, also on sections and single lines. In the latter case a zero root moves off zero by the later nonzero value.

On a projection the Hessian of the solved coordinate is the sum in separate variables of the block numerator and later Hessian divided by amplitude, both then divided by the negative block derivative in the solved coordinate, up to positive scales. Thus when later variables exist both definite signs must match to obtain a definite test. If the free variables end between blocks, the first prescribed tail coordinate dominates as a nonzero constant times $b^m$ by taking its scale small, giving one stationary point and opposite Hessian signs for the two input signs.

For a cut inside a block, let the free scales tend to zero first in taking limits, then the scale of the first prescribed coordinate. Thus the actual scale choices are in reverse order. Normalize this block by that last scale raised to $m$, rescaling its bounded physical free coordinates by the same last scale to first power. The later terms disappear. With one free variable in this block one obtains a split binary form $H(V,b,0)$ or $H(0,V,b)$, with two one obtains $H(V,W,b)$. The partial derivatives in free variables give the stationary points of the charts with last entry $1$ by scaling by $b$. Their critical values are nonzero constants times $b^m$. The solved coordinates on projections likewise have critical values nonzero constants times $b$. Thus after the free directions are eliminated the remaining parameter block is Morse. Each definite ordinary or projected point of these charts acquires matching parameter curvature for one of the two input signs, except that a single solved variable with no free directions left acquires both signs across both tests. For this last case the induced sign is the input sign, since the multiplier of $b\, b''$ is squared. All limits are smooth locally and persistence gives the claims simultaneously for any finite test list.

Now use the graphs of 15-graphs. The tail stationary points supply the off-curve terms. At every projection solve the indicated free coordinate on $L=0$ as a function of earlier free coordinates and remaining parameters, then omit the last ambient coordinate. This gives an induced test with $l-1$ free coordinates for solved index $l$. If $l=N$ it is an identity test on each inverse branch. All neighborhoods may be separated by the first nonzero free coordinate and selected centers. The earlier amplitudes do not interfere because earlier blocks vanish at the origin. After using $P_{N-1}$ on these tests take $\tau>0$ small. Normal elimination gives one extra negative direction on each graph and the total
$$
 (m-1)^k+\sum_{l=1}^k m(m-1)^{k-l}(d-1)^{l-1}=(d-1)^k.
$$

## Counting across signs

For $k=3r+j$, $0\le j<3$, define $u_j,v_j$ respectively from the lists $(1,1/2,3/8)$ and $(1,1/2,1/8)$. They count the definite negative and positive stationary fractions of the partial terminal block across the two signs, or the two available signs of the remaining prescribed tail for $j=0$. Each complete triple added to this suffix multiplies these respective fractions by $7/24,1/48$. For $h$ such triples set
$$
 U=u_j(7/24)^h,\qquad V=v_j(1/48)^h .
$$
When solving a coordinate in the next triple to the left, the definite fractions available across both input signs are at least
$$
 y:\ U+V,\qquad x:\ (3U+V)/4,\qquad z:\ (13U+V)/24.
$$
Indeed the numerator must match the stationary sign, and for $y$ either is allowed.

In every case use at least $S_{l-1}/2$ on average from the preceding dimension. For $y$ discard the one branch near zero and use alternating derivative signs. For $x$ both induced signs are equally frequent within each class to leading order. For $z$ choose $z_0$ positive if $B_{N-1,l-1}^+\ge B_{N-1,l-1}^-$, negative otherwise. Indeed both numerator classes favor negative height Hessians, which multiply by the shifted sign $-\operatorname{sgn} z_0$ to give the induced sign. This choice is simultaneous for all suffixes and all tests since $l$ is fixed for a given triple. In a partial terminal block of two variables, the solved projection has the same average since its unshifted critical values in the unit chart are all positive, of order $t$, and the two height curvatures split equally. Scaling by $b$ changes both the value and curvature by factors of the same sign. All counts, including which old sign is used, can be fixed uniformly for the two input signs since every parameter factor occurs through $\operatorname{sgn}(b b'')$, powers of even degree or a square. The shifts determine the sign of the normally solved coordinate on full blocks. All discarded bounded numbers of choices contribute only lower-order errors.

Consequently one may take $S_0=1$ and the following recurrence. Include $S_{k-1}/2$ if $j\ge1$ from the final free coordinate, and also $S_{k-2}/8$ if $j=2$ from its paired projection. Add to these, for $0\le h<r$ and $p=k-j-3h$, the terms
$$
 2^{-j-3h}\left(
 \frac{U+V}4 S_{p-1}+\frac{3U+V}{32} S_{p-2}+\frac{13U+V}{384}S_{p-3}
 \right).
$$

The factors include conversion from $m$ to $d$ per coordinate. For the identity only the solution $l=N-1$ already gives
$T_N\ge S_{N-2}/8$ for $N\ge3$. Its terminal pair is either the $x,y$ section, the final separate pair, or a solved $y$ with an unsolved univariate coordinate, always providing $m(m-1)$ choices with balanced signs up to lower order. In the last case discard the branch near zero as before.

For transparency define $X_0=Y_0=0$ and, for $r\ge0$, let $X_r,Y_r$ be respectively the contributions proportional to $U,V$ to $S_{3r}$. Then
$$
 S_{3r}=1_{r=0}+X_r+Y_r,\quad
 S_{3r+1}=\tfrac12 1_{r=0}+\tfrac34(X_r+Y_r),\quad
 S_{3r+2}=\tfrac38 1_{r=0}+(19X_r+17Y_r)/32.
$$
Indeed the last term adds $(3X_r+Y_r)/32$ to $S_{3r+1}/2+S_{3r}/8$. Removing the first triple from the recurrence gives
$$
 \binom{X_1}{Y_1}=\frac1{384}\binom{67}{43},\qquad
 \binom{X_{r+1}}{Y_{r+1}}
 =\frac1{384}\begin{pmatrix}111&91\\67&62\end{pmatrix}
 \binom{X_r}{Y_r}\quad(r\ge1).
$$
The larger eigenvalue is $(173+\sqrt{26789})/768$ with strictly positive right and left eigenvectors. This proves the exponential estimate. A small generic perturbation retains every selected point, and Bézout gives full reality in the indicated degree class.

