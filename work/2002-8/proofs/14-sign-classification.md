# [2002-8](../../../catalog/2002/2002-8.json) · Recovering the total up to sign

**Candidate proof, 29 December 2026 UTC.** For an irreducible pattern of inversion rank $r\ge4$ suppose the left and right endpoints of the suspension represent **distinct genuine zeros** $P,Q$. Take uniformly random ordered positive compositions in $k$ blocks at total $N$. Then the normalized row law converges along a growing sequence of totals exactly when, for every integer $d\ge2$, the unordered pair $\{N,-N\}\bmod d$ eventually stabilizes. The criterion also holds for the joint limit with discrete row count and for the coordinatewise topology. This covers the remaining endpoint case beyond the coincident-endpoint criterion in [14-bilinear-audit](14-bilinear-audit.md) and the positive regular-endpoint case of [13-positive-law](../attempts/13-positive-law.md).

I assume the candidate [pointwise transfer](../attempts/11-incidence.md) and its geometric inputs, [the paper](../paper.tex) §§6–7, and the two-color computation of [13-endpoint-dichotomy](../attempts/13-endpoint-dichotomy.md), including its extension to biased colors due to slot 13. The first external dependency beyond the odd reversal proof is the strict positivity of that color contrast **on the particular numbered component**. The general proof below uses no classification of binary Rauzy orbits beyond the transitive orbit. The two-color formula and the extension require independent verification before treating this as a resolution.

## Common conventions and sign

Write $K_\rho$ for the normalized law at a profinite total obtained by transfer. Then $K_\rho=K_{-\rho}$ by rotation through $\pi$ on the level cover as detailed at the end of [14-bilinear-audit](14-bilinear-audit.md). This is an equality of the unmarked row laws. If all pairs stabilize then any two profinite cluster points coincide up to sign, since some one sign works along infinitely many factorial moduli. This proves sufficiency. Coordinatewise limits agree with the $\ell^1$ and discrete-count description because the bounds on the shortest cycle and count give tightness and no vanishing rows in the limit. In particular the count is almost surely the number of positive coordinates, recoverable from the row law itself.

Use $H$ for the count, $g(a)=\gcd(\Omega a)$, and $L(X)$ for the additive integer span of the limiting rows. Fix $d\ge2$. Condition the limiting law on $1/d\in L(X)$ and record the multiplicity $M$ of rows exactly $1/d$. The proof of Theorem 7.2 of the paper identifies the conditioning event almost surely on every extracted graph-state limit with $d\mid g(a)$. It has positive probability $d^{-r}$ since $P\ne Q$. Indeed kernel vectors mod $d$ are arbitrary differences of vertex colors along upper edges, with $P$ pinned to zero, by the same prefix equations as in that proof. The sum is the color of $Q$, a free coordinate.

## Layers on the exact grid

Write $N=dq+z$, $0\le z<d$, and work along a sequence converging profinitely. On $d\mid g(a)$ write $s_i$ for the representative in $[0,d)$ of the prefix through upper edge $i$, $s_0=0$, $s_k=z$. Each vertex class has a single such color. With $b_i$ successive differences of the floors of prefixes divided by $d$, we have
$$
 a_i=db_i+s_i-s_{i-1},\qquad \sum b_i=q.
$$
Each assignment of the free colors therefore gives the same positive composition model for $b$, up to $O_{k,d}(q^{k-2})$ exceptions with a bounded coordinate. The other vertex colors are asymptotically independent uniform residues. For a subset $I$ of vertices put $e_I(i)=\mathbf1_{s(i)\in I}-\mathbf1_{s(i-1)\in I}$, where $s(i)$ here denotes the **vertex**, not its color, at upper prefix $i$. This is an integral radical vector, and $e_{I^c}=-e_I$.

Sites counted from zero stay in their residue class under the permutation. The layer $j\in\{0,\ldots,d-1\}$ is the same exchange on
$$
 b_j^*=b+e_{\{V:\operatorname{color}(V)>j\}},\qquad
 |b_j^*|=q+\mathbf1_{j<z}.
$$
Indeed these are differences of the counts of sites $j\bmod d$ below each prefix, and each block respects their order. Conditional on colors this is a uniform positive composition at its own total up to vanishing boundary errors. For $j<l$,
$$
 b_j^*=b_l^*+e_I,\qquad
 I=\{V:j<\operatorname{color}(V)\le l\}.
$$

Retain the colors and the $d$ transitivity indicators on any further subsequential limit. Then $M$ is almost surely the sum of these indicators. Each transitive layer contributes exactly one limiting row of this size. A nontransitive layer contributing a row within $\eta$ of normalized $1/d$ forces another row of size at most $\eta+1/N$. This has probability $O_{k,d}(\eta+1/N)$ under the conditioning by Theorem 6.1 of the paper. Thus the identification is valid even for atoms.

## First moment and parity

Let $t_0,t_1$ denote the limiting transitive probabilities at even and odd totals. They exist by formula (2) of 11-incidence because $P\ne Q$. We have
$$
 \mathbb E[M\mid 1/d\in L(X)]=(d-z)t_{q\bmod2}+zt_{(q+1)\bmod2}.
$$
If $t_0\ne t_1$, the coefficient of $t_1$ is recovered since the two coefficients sum to $d$. That coefficient is $\min(N\bmod 2d,(-N)\bmod 2d)$ using least nonnegative residues, proving necessity. Henceforth assume $t_0=t_1$.

## Two-layer probabilities at fixed total

Let $T(x)$ indicate transitivity on positive lengths. Fix $I$ not containing $P$ and write $e=e_I$. For uniformly sampled $x$ at total $n$, the probability of $T(x)T(x+e)=1$ tends to a constant $c(I)$ independent of the sequence of $n$. Here and below bounded-coordinate errors are negligible.

First, on the unrestricted full-dimensional grid, this joint event has limits on every prescribed vector residue. Indeed the map $x\mapsto 2x+e$ gives a single residue modulo $2m$ for a given class modulo $m$. As $e$ is the difference of zero-one vertex colors with $P$ pinned to zero, its two layers are exactly $x,x+e$. Thus the event is $H(2x+e)=2$. The fixed-residue region law for this count applies, as changing the scaled region by a fixed translation before scaling back costs a vanishing grid fraction. The unrestricted probability $c(I)$ is therefore $2^k$ times the full-grid joint mass of $H(a)=2$, $a=e\bmod2$.

To pass to the exact total, let $B$ be a loop length matrix. Then $Be=e$: under a Rauzy step the kernel vector transforms by the inverse matrix, leaving its labelled prefixes unchanged since heights vanish. A letter is nonlast in at least one row, so at the same terminal order its entry is determined by differences of these unchanged prefixes. See [15-density, final paragraph](15-density.md). Therefore both factors are preserved under $B$ when $x,x+e$ are positive. On the terminal grid the exceptions have vanishing fraction uniformly in the chosen paths. The joint-test residue means are invariant under every fixed loop by the branch bijection, hence under the transvections of [11-residues](../attempts/11-residues.md). They vanish outside the transitive orbit because of the first factor, and are constant on it. Their sum is fixed by $c(I)$, so their periodic predictors are exactly $c(I)/\alpha$ times the transitive predictors, where $\alpha>0$ is the unrestricted transitive probability. The transfer theorem applies to the joint test extended by zero on inadmissible inputs. As the two parity means agree and have average $\alpha$, the claimed limit follows. Define $c(I)=c(I^c)$ for $P\in I$. Consequently for **ordered** distinct layers the joint probability depends only on the two-coloring by membership in the directed residue arc between them, including arcs crossing zero.

## The color weights

At $a=e_I\bmod2$ all translations are even. Thus $H(a)=2$ forces the two layers to be transitive, giving limiting rows $(1/2,1/2)$. Conversely that limiting atom in the joint full-grid law at this residue has $H=2$ almost surely. On the frame cover $a=e_I\bmod2$ means precisely that every absolute real period is even and that the real relative phases of vertices are the two prescribed colors up to common translation. To verify this equivalence, use the suspension edges as a basis of the relative lattice. Edge differences of colors telescope along any integral chain, and conversely periods of paths from $P$ define the phases when absolute periods are even. The fixed named vertices are retained in this identification.

The computation in 13-endpoint-dichotomy therefore gives $c(I)$ as a common positive factor times the volume weight of the named unordered coloring $I,I^c$. In fact all cylinder configurations contributing to the two-row atom have even absolute real periods, and their phases are constant on each boundary piece, differing by one between the pieces if there are two. These conditions are independent of the path marking in the cover, so the sheet multiplicity is common. Forgotten regular vertices merely require independent extra real period residues, each of density $1/2$, since the paths to them supplement an integral basis. Thus the weights depend only on the colors of true zeros. We need only the following consequence, with the same positive factor in all four terms. If every other vertex independently enters $I$ with probability $p$, write $c_{ij}(p)$ for the average with membership bits $i,j$ specified at $P,Q$. Then
$$
 D(p)=c_{00}(p)+c_{11}(p)-c_{01}(p)-c_{10}(p)>0
 \quad (0<p<1).
$$
This is the biased two-color contrast of slot 13. Using the unbiased contrast only at $p=1/2$ would not justify the argument below.

## Second moment

For each distance $1\le u<d$ use all $d$ oriented arcs $(j,j+u]$ modulo $d$. Each remaining vertex has independent inclusion probability $p=u/d$. Set $m_u=\min(u,d-u,z,d-z)$. The numbers of arcs with membership bits $00,11,01,10$ are $d-u-m_u,u-m_u,m_u,m_u$. Indeed each endpoint belongs to $u$ arcs, and the two sets of starting positions are length-$u$ circular intervals shifted by $z$, whose intersection has size $(u-z)_++(u-d+z)_+$. It follows that
$$
\mathbb E[M(M-1)\mid 1/d\in L(X)]
 =\sum_{u=1}^{d-1}\big[(d-u)c_{00}(u/d)+u c_{11}(u/d)-m_u D(u/d)\big].
$$
This is strictly decreasing in $\min(z,d-z)$ on $0,\ldots,\lfloor d/2\rfloor$, since no $m_u$ decreases and the middle choice $u=\lfloor d/2\rfloor$ increases strictly. Hence the limiting law recovers $\{N,-N\}\bmod d$. Two different stabilized pairs at any $d$ give different limits after profinite extraction, proving necessity.

The proof is analytic. I used no numerical evidence in either moment computation. In particular the conditioning and multiplicity are read from the *limiting* rows only after checking the discrete lifts, not by assuming weak continuity of either event.

## Direct sums with at least two irreducible pieces

**Further candidate consequence.** Let $s\ge2$ be the number of irreducible pieces. If there is a singleton or a piece with distinct endpoints at least one regular, the coordinatewise limit is unconditional by [13-endpoint-dichotomy](../attempts/13-endpoint-dichotomy.md). A singleton precludes $\ell^1$ tightness. Otherwise each piece has either coincident endpoints (type C) or distinct genuine endpoints (type D). In this case:

* If every piece is C, convergence is equivalent to stabilization of every divisibility test.
* If any piece is D, convergence is equivalent to stabilization modulo simultaneous sign, as for one D piece.

Here convergence holds equivalently for coordinatewise normalized shapes or jointly in $\ell^1$ with discrete row count. We use the direct-sum model in [11-incidence](../attempts/11-incidence.md), §4, version `35cf86e6e08c1c37c53bf6fb9d4cc2865e79f49f86ad1d41f86a99b9310a2d6a`. Conditional on the profinite total $\rho$, the profinite subtotals $Z_i$ are Haar subject to summing to $\rho$, independently of Dirichlet mass proportions. Conditional on these variables the component laws are independent. Type C includes two-run rotations whose component law is the rectangle with $\gcd(U,Z_i)$ rows, $U$ independently Haar. This definition is needed only Haar-almost everywhere. Three-run rank two has distinct regular endpoints and has already been excluded. The proof below was discussed with and checked in outline by slot 13.

Sufficiency follows by multiplying every subtotal by the same profinite unit for type C only, or simultaneously negating all subtotals in the mixed case. This preserves relative Haar measures. For C pieces the laws are unit invariant by [14-bilinear-audit](14-bilinear-audit.md) or the gcd description. Profinite integers with the same valuations differ by a unit by choosing local units separately. All components are invariant under negation. Each subtotal is Haar marginally, so exceptional null sets for rotations do not matter. The limiting row count is finite with no vanishing rows almost surely by the cited direct-sum result.

### Recovering a product from the unlabelled rows

On a finite positive row list take the rational linear matroid of its entries, joining indices lying in the same minimal dependent subset and taking connected components. This is measurable, since rational dependence is a countable union of linear tests. Every rational relation restricts to a relation on each connected component. Indeed relations are spanned by minimal-support relations by subtracting a multiple to cancel a nonzero coordinate and inducting on support. If a piece has a row of relative size $1/d$, the relation $d x_j=\sum_i x_i$ within that piece forces it to be connected. Any component omitting $j$ would have positive sum equal to zero. Conversely almost surely there is no minimal relation involving two different pieces. Conditional on the internal row lists, a relation would impose a homogeneous linear equation on the Dirichlet proportions. This equation holds almost surely only if every coefficient is zero, and each other equation has probability zero. There are countably many choices.

Consequently for $a=1,2$ the product of the $a$th powers of the multiplicities $M_{i,d}$ of relative $1/d$ within the pieces can be recovered from the combined row list. If the number of connected components is not $s$, return zero. Otherwise take each component, divide by its own mass, and form the product. Whenever a piece is disconnected the desired product was already zero. Its expectation thus gives the convolution, evaluated at $\rho$, of the functions
$$
 f_{i,a}(t)=\mathbb E[M_{i,d}^{a}\mid Z_i=t]
$$
on the profinite integers with normalized Haar measure. Whenever a factor depends on residues modulo $m$ only, the convolution is the finite normalized convolution of the averages of all factors on those residue classes. To see this, choose that factor's variable as the last subtotal and freely sample every other one.

### Component kernels

The multiplicity is zero unless $1/d$ is in the integer span of the rows. Thus unconditioning the layer calculations above only multiplies the moments by the conditioning probability.

* For D pieces this probability is $d^{-r}$. The first moment function is the triangular function already calculated, with this common multiplier. It is constant if $t_0=t_1$. Otherwise it is a constant plus a nonzero multiple of $d/2-\operatorname{dist}_{2d}(t,0)$, where distance denotes the shortest cyclic distance. The second moment is periodic modulo $2d$, since the same joint-test proof without assuming equal parity means gives $c(I)t_{|b_l^*|\bmod2}/\alpha$ for each pair $j<l$. Its average over the two lifts of $t\bmod d$ is strictly decreasing in $\operatorname{dist}_d(t,0)$: averaging restores exactly $c(I)$, so the biased contrast proof applies, and the averaged first moment is constant. When the parity means agree no averaging is needed.
* For C pieces of rank at least four the probability is $d^{1-r}\mathbf1_{d\mid t}$. When $d\mid t$, all layers have the same total $q=N/d$, and the free colors are again independently uniform as $P=Q$. The argument with $2x+e_I$ works for every pair with $e_I$ of sum zero. The periodic predictors for its joint test are proportional to those for transitivity by orbit support, whether or not there is now an odd-prime Euler product. Thus for either exponent the kernel is a strictly positive constant times $\mathbf1_{d\mid t} T(t/d)$, where $T$ denotes the continuous transitive predictor in (2) of 11-incidence and division is used only on $d\widehat{\mathbb Z}$. Positivity follows already from the first-moment term. The product for $T$ is uniformly positive since $r\ge4$ and the transitive binary orbit has both parities (a unit vector and the sum along an inversion). Its means over the two parity classes are $t_0,t_1$.
* For two-run rotations the kernel is
$$
 d^{a-1}\mathbf1_{d\mid t}\prod_{p\mid t/d}(1-1/p).
$$
Indeed one needs $\gcd(U,t)=d$. The product is positive almost surely since $\sum_p p^{-1}\Pr(p\mid Z)=\sum_p p^{-2}<\infty$ for Haar $Z$. Its two parity averages differ by a factor two, so we count this component as biased.

For all C pieces alone, the convolution is positive if and only if $d\mid\rho$. Necessity follows from support, sufficiency by restricting all but one subtotals to multiples of $d$, a positive Haar event on which the last is also a multiple. Since $s\ge2$, each divided subtotal is then Haar marginally, so every factor is positive almost surely.

### Mixed convolution

Suppose some D piece occurs. The convolution reduces to modulus $2d$ by that factor. If any piece has equal parity means use $a=2$. The projected kernel of that piece factors through modulus $d$ by the preceding calculations (a C factor is supported at $0,d$ with equal masses). Hence the convolution reduces further to modulus $d$. The C factors are now positive multiples of the point mass at zero, while every D factor is strictly decreasing in cyclic distance. Their convolution is strictly decreasing in that distance.

For clarity, on a circle of size $m$ any even strictly decreasing function of distance is a constant plus positive multiples of centered interval indicators of radii $0\le j<\lfloor m/2\rfloor$. Convolving such an indicator with another even decreasing function $g$ gives successive differences at $i,i+1$ proportional to $g(i-j)-g(i+j+1)\ge0$ for $0\le i<\lfloor m/2\rfloor$. This follows by comparing cyclic distances. The radius-zero coefficient gives strictness when $g$ decreases strictly. This proof also works for signed functions.

If every component is biased use $a=1$ at modulus $2d$. Each D factor is a constant plus a nonzero multiple of the same centered triangle $h(t)=d/2-\operatorname{dist}_{2d}(t,0)$. It has mean zero and $h(t+d)=-h(t)$. The D convolution is therefore constant plus a nonzero multiple of a convolution power of $h$. That power remains strictly decreasing in distance and changes sign under shift by $d$. Each C factor is supported on $0,d$ with unequal masses. Convolution with it thus multiplies the nonconstant part by a nonzero scalar. In either case the combined law recovers the total up to sign modulo $d$. Taking all $d$ gives the claimed necessity.

## A finite-coefficient formula for the cyclic probability

**Related candidate consequence, all irreducible orders of rank $r\ge4$.** Let $f=\dim(\ker\Omega\cap\mathbf1^\perp)$ and $r_0=k-1-f$. There is a polynomial $p$ of degree at most $f$, with $0<p(1/h)\le1$ for every positive integer $h$ and $p(1)=1$, such that
$$
 C_N=\sum_{h\mid N} h^{-r_0}p(1/h)\,T_{N/h}+o(1).
$$
Here $C_N$ is the cyclic probability, $T_n$ the transitive probability with $T_n=0$ for $n<k$. Substitution of (2) of 11-incidence gives the corresponding formula with just its explicit transitive predictor. In particular the power is $r-1$ at coincident endpoints and $r$ otherwise. The case $f=0$ is already in the manuscript.

For fixed $h\mid N$ the probability of $h\mid g(a)$ tends to $h^{-r_0}$. Give all vertex classes colors in $\{0,\ldots,h-1\}$ with both endpoints zero. The other $f$ colors are independent uniform in the limit. For a coloring $s$ let $\Delta s$ be the increments along the upper row. Put
$$
 J_s(b)=\prod_{j=0}^{h-1}T\big(b+e_{\{V:s(V)>j\}}\big).
$$
This product includes $T(b)$. It is exactly the event $H(hb+\Delta s)=h$ off the bounded-coordinate exceptions, with all shifted totals equal to $N/h$. Repeat the two-layer test argument with $h$ layers. Every shift is fixed by loops, the event is supported on the transitive orbit, and its full-grid means exist on every residue via the count at $a=hb+\Delta s$. Thus if $c_s$ is its unrestricted full-grid mean, the exact-total probability equals $(c_s/\alpha)T_{N/h}+o(1)$ for fixed $h,s$. In particular $0\le c_s/\alpha\le1$. The standard fixed-width volume method can compute $c_s$: it is $h^k$ times the full-grid mass of count $h$ and edge residues $\Delta s$ modulo $h$. On the numbered surface that residue test just prescribes divisibility of all absolute real periods by $h$ and the vertex phases $s$, by telescoping as before. This uses only a finite family of cylinder diagrams and positive integer widths summing to $h$. For the unrestricted mean alone the test needs no choice of homology frame on the numbered surface.

The product depends on the ordered nonempty color classes, including the group pinned at zero. Repeating an identical factor does not affect an indicator. For each ordered partition $\mathcal B$ of the vertex set into the zero class containing both endpoints and $j$ further nonempty classes, write $c_{\mathcal B}$ for its mean, computed for instance at $h=j+1$. Then define
$$
 p(1/h)=h^{-f}\sum_{j=0}^f\binom{h-1}{j}\sum_{\mathcal B}c_{\mathcal B}/\alpha .
$$
This is polynomial in $1/h$ since $j\le f$. It is an average of ratios, and the all-zero coloring has ratio one. Finally $H=g=h$ is equivalent to $H=h$ and $h\mid g$. Use Theorem 7.1 of the paper and the uniform $O(1/R)$ tail for counts exceeding $R$. The proposed series tail is bounded by $\sum_{h>R}h^{-r_0}$. This proves the formula.

### Consequences for individual cyclic probabilities

The polynomial obeys $p(1/(bh))\le p(1/h)$ for positive integers $b,h$. Indeed couple each free color uniform in $0,\ldots,bh-1$ with its coarse color by taking the integer part after division by $b$. Each coarse threshold occurs among the fine ones. If any all-layer test loses positive full-grid mass relative to transitivity, some one further factor already loses positive mass. With just two colors one therefore has $p(1/2)<1$. Whenever $p$ is nonconstant the inequality is strict for every $b\ge2$ and every $h$: with positive probability the coarse colors are all zero and the refinement uses just zero and one to realize that bad pair.

In the two-color calculation, $p\equiv1$ holds exactly when all true zeros must have the same color, including when there is only one. If they always have the same color, every binary test has the full one-piece mass and the preceding union argument applies. Otherwise put one free true zero $A$ alone in the second color. If its cone multiplicity $\kappa_A$ is even, the split mass is zero. If it is odd, the unsigned loss relative to the single piece is proportional to the covariance of $f_A(x)$ and $\prod_{i\ne A}f_i(x)$ in the notation of 13-endpoint-dichotomy. Both are strictly increasing in $|x-1/2|$ as the remaining true zeros include an even number of antisymmetric factors and at least one true zero. This gives strict positivity by integrating the product of differences over pairs of points. The signed spin terms cancel as in that note, and the hyperelliptic correction is exactly its two-zero computation. Thus the loss is positive on the component in question.

Here is the resulting cluster-set distinction. On odd totals outside the image the transitive predictor is a positive constant, so the cyclic predictor strictly increases upon adding an odd prime factor by the positive divisor sum. On odd totals in the image it equals
$$
 K\,\mathbb E\,p(1/D),\qquad
 D=\gcd(N,U_1,\ldots,U_{r-1}),
$$
for independent Haar profinite $U_i$ and $K=\alpha A_2(1)\prod_{p'>2}(1-(p')^{-r})^{-1}>0$. Indeed $\Pr(D=h)=h^{1-r}\prod_{p'\mid N/h}(1-(p')^{1-r})$ for $h\mid N$. If $p$ is nonconstant, adjoining any new odd prime strictly decreases this expectation by the coupling above. In either strict case there are continuum many cluster values. Inductively at each finite stage include or omit a new odd prime, chosen sufficiently large that both extensions of each current total have predictions in its own disjoint open interval. Their strict difference permits disjoint smaller closed subintervals inside it with the two predictions in their interiors. Use diameters tending to zero. The changes tend uniformly to zero for a new prime growing to infinity by the summable divisor bound or the gcd coupling. Infinite branches taking infinitely many primes give distinct limits along unbounded totals.

In the image case $p\equiv1$, all odd Euler factors cancel in the divisor sum. The cyclic prediction at $v=v_2(N)$ is
$$
 \alpha\prod_{p'>2}(1-(p')^{-r})^{-1}
 \left[A_2(0)\sum_{j=0}^{v-1}2^{(1-r)j}+A_2(1)2^{(1-r)v}\right].
$$
Slot 11 observed that the bracket cannot be constant. Indeed if it were constant then $A_2(0)/A_2(1)=1-2^{1-r}$. Every binary radical element is an allowed two-color shift since the sum vanishes on the radical. As $p(1/2)=1$, every such shift preserves the transitive orbit $S_2$: otherwise a positive mass of transitive inputs in some residue would be lost under the shift. The ratio of even and odd counts in the quotient by the radical would therefore be $(2^{r-1}-1):2^{r-1}$, forcing every nonzero class in that quotient to belong to the orbit. But $Q(x)=\sum x_i+\sum_{i<j\text{ inverted}} x_i x_j$ is one on the orbit by permutation sign. Its polar form is $\Omega\bmod2$, hence orbit stability forces it to vanish on the radical and descend to the quotient. It cannot equal one off zero there. On a three-dimensional subspace the sum of every quadratic over the eight vectors vanishes modulo two, whereas seven ones have nonzero sum. This proves a countably infinite cluster set including the value at $v=\infty$. In particular no irreducible pattern of rank at least four has a convergent cyclic probability along all totals, subject to the cited inputs.
