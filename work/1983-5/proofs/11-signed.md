# [1983-5](../../../catalog/1983/1983-5.json) · Increasing the fold sign count by a planar triangulation

**Candidate.** 29 December 2026. In the notation of [11-arbitrary](11-arbitrary.md) the ambient-dimension-two projection input admits
$$
 c_2=7/8,\qquad b_2=1/8
$$
instead of $3/4,1/4$, with errors $O(d)$ and all simultaneous tests. The improvement concerns the whole plane, without a claim about plane suffixes in other dimensions.

Motivation is the patchwork approach to the Ragsdale conjecture by Itenberg ([C. R. Acad. Sci. Paris 317 (1993) 277–282, Theorem 1 and its proof](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Itenberg/Itenberg9.pdf)). We use direct polynomial estimates below, independent of the curve topology of that construction.

## Mesh

In the lattice triangle $i,j\ge0$, $i+j\le d$, take a regular unimodular triangulation as follows. Write coordinates $p,q$ in the unimodular basis $u=(1,1)$, $v=(1,2)$. The height $p^2+q^2-pq$ gives the triangular lattice mesh on the infinite plane, with neighbors $\pm u,\pm v,\pm(u+v)$. Indeed on the triangle $0,u,u+v$ the supporting plane is $p$ and every other lattice point lies strictly above it, by the integer inequality $p^2+q^2-pq-p>0$ there. Use symmetry and translation. On truncating, all triangles fully inside the domain retain this property, and all points remain exposed by strict convexity.

Consider even-even points $2p u+2q v$, away from the boundary by a fixed sufficiently large margin. Exclude also a fixed-width neighborhood of the rays from zero parallel to any possible edge in one of the translated neighbor hexagons (a finite list). Call these points special. There are
$$
 d^2/8+O(d)
$$
of them by periodicity. Their closed hexagons are disjoint except for possible single common vertices. Raise each special center by 1. Its hexagon is then one lower face by the common plane at the six neighbors, all other points strictly above. Unaffected interior triangles persist.

For simultaneous alternation, use reviewer 14's observation. Perturb the height at $(2p+1)u+2qv$ by $(-1)^p\epsilon$ only, with $\epsilon>0$ tiny. At each special center the perturbations at its opposite neighbor pairs sum to zero. Choose the three alternating vertices that include the lowered neighbor, so that their perturbations $h_1,h_2,h_3$ sum to $-\epsilon$. This triple spans a lower face when the center is temporarily omitted. Indeed at the opposite point to vertex 1 the affine interpolation of the perturbations gives $-h_1/3+2(h_2+h_3)/3$, below the actual value $-h_1$ by $2\epsilon/3$. The same holds at the other two omitted neighbors. The hexagon is thus subdivided into the central triangle and three ears. Lower the center to just below this new central plane. Thus each special vertex has valence three. Equivalently all these local assertions follow first on the planar lifted hexagon and persist against outside vertices by strict slacks. No edge of a triangle incident to a special point is horizontal, since its three neighbor heights in the second lattice coordinate relative to the center are $1,2,-3$ or their negatives.

Raise the corner $0$ sufficiently high so that $0,(1,0),(0,1)$ is a lower triangle (all other lattice points have coordinate sum at least two). Make an arbitrarily small generic perturbation to ensure a triangulation everywhere, preserving all exposed points and specified triangles. Since every lattice point occurs it is unimodular by Pick's formula. Denote its lifting function by $h$.

## Counts

Set
$$
 f(x,y)=\sum_{a=(i,j)}\sigma_a t^{h(a)}x^iy^j,\qquad
 \sigma_a=\begin{cases}
 -1&\text{both coordinates even and $a$ not special},\\
 +1&\text{otherwise.}
 \end{cases}
$$
Use small $t>0$. We project to $x$. On a triangle whose supporting plane has slope $g$, set $(x,y)=(t^{-g_1}X,t^{-g_2}Y)$ and normalize the value by a positive factor so only the three vertex terms survive smoothly in a compact neighborhood off the axes. Strictness of the supporting plane against all other points ensures this. Different slopes separate such neighborhoods. We also use interior slopes between adjacent triangle planes where the dominant face is just their shared edge.

For ordinary stationary points every triangle with no edge on a line through the origin gives one real Morse point of nonzero value. Indeed in logarithmic derivatives the three terms are proportional to the barycentric coordinates of zero, all nonzero. Their two ratios determine unique nonzero real coordinates by unimodularity. The logarithmic Hessian determinant after dividing the function by its stationary value is the product of those three barycentric coordinates, by taking the Schur complement in the weighted sum of outer products of augmented vertices $(i,j,1)$. This gives persistence.

If an edge lies on a positive ray and is internal, it joins $l a,(l+1)a$ for a primitive vector $a$ with both coordinates positive and $l\ge1$. Use unimodular monomial coordinates $U,V$ in which $U=X^{a_1}Y^{a_2}$ and the new second exponents for opposite vertices are $1,-1$. The even endpoint is ordinary, since no special vertex has a radial edge. Hence the two edge coefficients have opposite signs and the opposite vertices, both not even-even by unimodularity, have coefficient $+1$. Use the slope halfway between those of the triangles. The opposite vertices are the lowest terms off the line, with equal positive slack $\nu$: the slacks of any term vary affinely with the slope parameter and with derivative proportional to its signed second exponent, and on either side all other such terms start strictly higher at the corresponding triangle plane and move at least as fast. Terms on the line may be lower but do not enter the $V$ equation. Thus at leading order the $U$ derivative is that of $\pm U^l(1-U)$, with a simple positive critical argument $U_0=l/(l+1)$ and nonzero value. Dividing the $V$ logarithmic derivative by $t^\nu$ gives the limit
$$
 U^a_0 V - U^b_0/V
$$
at this root, with integer exponents here denoted by $a,b$. There are two simple real solutions. The limiting Jacobian is triangular and invertible, giving two Morse points in place of the two triangles lost.

Every interior radial edge thus contributes both points. Two radial edges can share a triangle only at the origin, where we prescribed the corner. The two axes remove precisely $2d-1$ triangles. Thus $(d-1)^2$ stationary points are obtained.

For the projection solve $f=Yf_Y=0$. On a triangle with three distinct second exponents the term values are determined up to common scale by zero sum and zero first moment in those exponents. They are all nonzero and alternate in sign when ordered by second exponent. Again unimodularity gives a unique real solution. The first moment in the other coordinate is nonzero by affine independence; the second moment in the second exponent is nonzero by the Vandermonde determinant and has the sign of the extreme terms. Thus this is a simple regular projection and the sign of $f_{yy}$ is this extreme sign.

An interior horizontal edge joins $(i,j),(i+1,j)$ with $j\ge1$ and has opposite vertices $(p,j+1),(q,j-1)$. There are no special vertices among these four points. Use again the halfway slope. Divide the normalized polynomial by $Y^j$, denoting the result $F$. At leading order $F=0$ gives $X=\xi=-\sigma_{i,j}/\sigma_{i+1,j}$. In the equation $YF_Y=0$ divide by the equal slack factor of the two opposite vertices as before, giving
$$
 \sigma_{p,j+1}\xi^p Y-\sigma_{q,j-1}\xi^q/Y=0.
$$
If $j$ is even then $\xi=1$ and both coefficients before subtraction are positive. If $j$ is odd then $\xi=-1$ and both are negative by the parity rule. In both cases we obtain two real simple solutions with invertible triangular limiting Jacobian. Horizontal bottom edges remove precisely $d$ triangles. Thus there are $d(d-1)$ regular nonzero projections, all Morse.

## Signs and other tests

All but $O(d)$ triangles are in the periodic bulk far from the removed strips and the boundary. All bulk coefficients are positive. Every bulk edge is nonhorizontal (including the edges across ears), and all triangles have pairwise distinct parity classes of their vertices. If no vertex is even-even the product of the three terms is positive since the sum of exponents is even-even. Hence $f_{yy}<0$ by the alternating signs. Otherwise the even-even term is positive. The sign of $f_{yy}$ is positive exactly if this vertex is extreme in second coordinate on the triangle. Each valence-three center has that property in exactly one of its three triangles, since the horizontal line through it crosses two opposite edges. Hence $d^2/8+O(d)$ projections have positive second derivative, the rest negative.

In the infinite bulk the mapping $a\mapsto 2u-a$ on exponents preserves the triangulation. Indeed the alternating perturbation on odd first lattice coordinates is preserved, and the two opposite choices for the valence-three stars correspond by inversion. Modulo periods $4u,2v$, the numbers of copies of corresponding triangles in the truncated region differ by only $O(d)$. The trinomial under inversion is carried into its partner by inverting both variables and multiplying by an even-even monomial. Thus at the selected solutions $f_{yy}$ keeps its sign and $f_x$ changes sign (as does $xf_x$). Signs of $f_x$ therefore balance to within $O(d)$ inside each class.

The binary top splits simply with nonzero axis coefficients. Indeed every consecutive segment on the hypotenuse has an exposing slope, giving one real nonzero simple root after rescaling, separated by the strict convexity on that edge. Translate to $f(x-L,y)$ for large positive $L$. Each ordinary stationary point persists under multiplication by $|x|^p$ for finitely many prescribed $p$, up to constant normalization since $x/L\to1$ locally.

For $p>0$ or $p<-d$ another $d-1$ points arise with $x=L b$, $y=L(b-1)v$. The limit up to positive factor is $|b|^p(b-1)^d H(1,v)$, with $H$ the binary top. Use $b=p/(p+d)$ and all $d-1$ simple stationary points of the split chart. These are Morse with nonzero values by separation. At the old projected points the sign of $xf_x$ now agrees with the sign of the original $f_x$, giving the desired balance. The line $x=0$ is split by its limit $H(-1,v)$ at $y=L v$. Translate $y$ further to make these roots nonzero with nonzero sum and to make the origin value positive. The old top line has the first three tests by interlacing. Raise degree once as in [15-two-sided](15-two-sided.md) to restore positive axes and full chart conditions, losing at most $O(d)$ in the signed lower bounds. This finishes the proof.

## Propagating to all suffixes

Here are precise modifications to the appendix of the paper at SHA badc2f8dab27. The resulting $T_n$ are for full reality with the same $O_n(d^{n-1})$ errors. This also simplifies the degree rises. Use test numbering of that appendix.

Keep all traditional tests on affine suffixes and last charts, and test 1 on first charts. Add the stronger condition that on each affine suffix, and every last chart, the selected projection heights have one fixed sign. The sign is per suffix or chart. Keep the old split into signs of $xf_x$ in each definite class. Set $s_j^N=(-1)^{N-j+1}$, so $s_N^N=-1$.

In every dimension $N$ we construct our affine polynomial as
$$
 P(X)=P^0(X_1-s_1^N L_1,\ldots,X_N-s_N^N L_N)
$$
with the positive numbers $L_i$ taken sufficiently large, in that order. We require the following **additional** information on the first chart of the top on each suffix of length at least two:

* Projection onto the first free variable on that chart has full count, with projected values all of one sign.
* It has the same signed definite guarantees as an ordinary test of that free dimension, with the two matrix classes interchanged when the scalar $(s_i^{N-1})^d$ is negative, where $i$ is the start of the suffix.

For a one-variable affine input take $P^0$ split with positive leading coefficient and shift all roots to the negative side as prescribed above.

In dimension $N\ge2$ use the square construction of the appendix with degree $m$ input of the same dimension and degree $e$ input of dimension $N-1$ (or in dimension two use the planar construction above before raising degree). Raise degree once or twice as before to make the top a positive multiple, up to positive diagonal scalings, of the homogenization $J$ in coordinate $N$ of the shifted lower-dimensional input. This is the top of $P^0$ and remains so after translation. To obtain $P^0$ we only need tests 1 and 2 on the whole affine space. Hence the raise needs only those two old affine tests, tests 1 and 3 with exponent $+1$ on the old initial last charts, and the first-chart stationary counts of $J$ on suffixes. In particular no perturbation of $J$ for test 4 is needed. In the square step the stated old chart requirements are available by the stationary argument in the appendix, using only powers 1 and $1/2$ in addition to ordinary counts. In the plane construction from the mesh the initial last chart is split, so that test 3 follows by interlacing.

Before translation the **full affine** polar data have the guarantees of the appendix using the improved constants below, with the signs of $P^0_{X_1}$ itself balanced within each guaranteed matrix class. Indeed every sheet family from the old square occurs near projection centers with first coordinate having one fixed sign. Every intersection family for any one $j$ also has a fixed sign of the first coordinate, by the signs of $b$ and $\rho$ (or just $\rho$ in the exceptional case). Thus the old guarantee for signs of $X_1 P^0_{X_1}$ implies the claimed one in each selected family. For the plane case this was proved by the bulk inversion. The additional points from raising degree can be discarded in the signed guarantees since they are lower order.

To see the extra first-chart projections of $J$, write the lower affine variables $u_i,\ldots,u_{N-1}$ on the suffix starting at $i<N$. Inverting at $u_i$ gives the first chart of $J$ on $[i,N]$, with projection $u_{i+1}/u_i$ (use $1/u_i$ for $i=N-1$). Divide by $s_{i+1}^{N-1} L_{i+1}$ in the former case and use the old local variable $u_{i+1}-s_{i+1}^{N-1}L_{i+1}$. This converges smoothly to $1/u_i$ near every old selected point, as all translations through $i$ are fixed first. These points do not depend locally on the later translations, which are just changes of variables. Thus the projections persist, as do their signed balances. More explicitly, on the old hypersurface, the new height Hessian in the limit is $-1/u_i^2$ times the old one. The defining function is multiplied by $u_i^{-d}$ and the new normal derivative divided by the derivative of inversion. Equivalently if $d f=\mu\,d u_i$ at a projected point of the old function $f$, the new multiplier after the stated height scaling tends to $-u_i^{2-d}\mu$. Hence the product of the negative multiplier and height Hessian, which represents the tangent Hessian of the defining function, has the old sign multiplied by $(s_i^{N-1})^d$. The height times multiplier differs in sign by one fixed factor across each class. This proves the extra first-chart claim, with positive diagonal scalings harmless. Other first-chart stationary tests follow by inversion or inheritance exactly as in the appendix. Last charts inherit all requirements directly.

Now translate $P^0$. For $i>1$, before the shift of the $i$th coordinate, the suffix with preceding inputs $-s_j^N L_j$ has tests 1 and 2: scale the free variables by $-s_{i-1}^N L_{i-1}$ and divide by $L_{i-1}^d$. The limit as $L_{i-1}$ becomes large is the first chart just discussed, times a factor of sign $(-s_{i-1}^N)^d$. The product of this and the prior sign is positive since $-s_{i-1}^N=s_{i-1}^{N-1}$. All old projected heights have one sign, so the normal derivative alone has both-sign guarantees. For $i=1$ we have already checked them. The shift of coordinate $i$ puts all projected heights on the side $s_i^N$, preserving the balances. For test 3 or 4, retain each old stationary point by the constant-factor limit of the weight. For test 3 with power $p$ also take
$$
 X_i=L_i b,\qquad X_{>i}=L_i(b-s_i^N)v .
$$
Here the later coordinates are still unshifted. The limit up to positive normalization is $|b|^p(b-s_i^N)^d$ times the first-chart polynomial of the suffix top. Thus $b=p s_i^N/(p+d)$ supplies $(d-1)^{N-i}$ additional Morse points as required. The last shift puts the origin value on the positive side by dominance of the last axis coefficient. For bounded degrees the same inductive translation works from linear inputs, by single degree raises instead of a square or dedicated mesh, ignoring signed asymptotics.

The recurrence for $c_r,b_r$ holds for $r\ge3$ as before, with $C_2=1$, $b_2=1/8$, $c_2=7/8$ replacing the old rank-two step. Affine proper suffixes are supplied by the lower dimension, so contraction for $O_N(1/d)$ normalized errors is only needed in the full rank. The final height argument is unchanged, with either sign usable at each matched extremum. Thus
$$
 c=C-C(z/2)+z/2+z^2/8,\qquad c=z/2+C(z/2)+z^2/8+D c,
$$
$$
 D(2z)=D(z)+(1+z^2/16)\frac{D(z)}{1-D(z)},\quad D'(0)=1/2,\qquad
 T=\frac{1+z^2/8}{1-D(z)}.
$$
The coefficients $T_3,T_4,T_5$ are $23/64,507/1792,48413/215040$ and the exponential base by the same iteration is about $0.79728508$.

