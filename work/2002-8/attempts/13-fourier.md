# [2002-8](../../../catalog/2002/2002-8.json) · Fixed totals for direct sums, 2026-12-29 UTC

**Candidate partial proof.** I use the uniform model of positive ordered compositions and the [positive law](13-positive-law.md). A direct sum means concatenating invariant consecutive segments with independent irreducible orders. I claim that at **every** exact total tending to infinity with eventually constant residues modulo each positive integer, the normalized diagram and cycle count converge jointly for a sum of at least two nonsingleton irreducibles. This allows, for example, three four-block reversals, where there is no individual limiting law for a single reversal along unrestricted totals. The Fourier argument handles three or more summands. The final section strengthens the estimate to a mean-square approximation and handles two arbitrary summands. Singleton fixed blocks are discussed separately below.

Take $d$-block irreducible orders for now, $d\ge2$. Test the pair of cycle count and normalized diagram $(H,Y)$ by a bounded continuous function $f$ with $|f|\le1$. Write $w(a)=f(H(a),Y(a))$. We need two analytic facts about
$$
 F_N(\theta)=N^{-d}\sum_{a>0,\ |a|\le N} w(a)\,e(\theta |a|),
 \qquad |a|=\sum_j a_j,\quad e(x)=\exp(2\pi i x).
$$
They are convergence around fixed rational frequencies and uniform decay elsewhere. These use full-dimensional grids. The final convolution will impose the exact total.

## Decay away from rational frequencies

I claim $F_N(\theta_N)\to0$ whenever $N\|q\theta_N\|_{\mathbb R/\mathbb Z}\to\infty$ for each fixed integer $q>0$. This extends the argument for transitive inputs in [11-residues](11-residues.md) to a countable set of Fourier indices. Take simultaneous vague subsequential limits on the positive cone times the $d$-torus of
$$
 N^{-d}\sum_{a>0} w(a)\,\delta_{(a/N,\ \theta_N a\bmod1)}
$$
for all labelled states in the Rauzy class and their relabellings. The unrestricted measures ($w=1$) tend to Lebesgue times Haar by testing boxes against characters. For any nonzero frequency one coordinate sum is a geometric sum of size $o(N)$. Consequently the limits have densities bounded by one.

On a fixed Rauzy inverse branch $B$ from state $\pi$ to $\pi'$ the limits satisfy
$$
 g_\pi(Bx,Bz)=g_{\pi'}(x,z)
$$
almost everywhere. The integral branch is a bijection and both Jacobians are one. First return removes a suffix visiting the retained part in one more step, so every cycle survives. Its normalized length changes by a relative $o(1)$ uniformly over cycles when the limiting exchange is typical, by the stationary-measure argument in [13-positive-law](13-positive-law.md). Indeed the fraction deleted along each orbit tends to the limiting relative suffix length. The $Y$ distance therefore tends to zero in probability, also in a compact subregion of the branch, by ordinary grid rounding. Tightness of $H$ on boxes from the positive law allows replacement of $w$ in the limit even if $f$ is only continuous. This proves the equation, unaffected by the additional marks of modulus one.

For fixed $\eta>0$ let $V_\pi(x)$ be the set of nonzero integer Fourier indices of $g_\pi(x,\cdot)$ whose coefficients have modulus above $\eta$. By Parseval these sets have at most $\eta^{-2}$ elements. The equation gives
$$
 V_{\pi'}(x)=B^{\mathsf T} V_\pi(Bx).
$$
Use the $\ell^2$ vectors of indicators indexed by $\mathbb Z^d\setminus\{0\}$. Their squared distance between arguments $x,cx$ is invariant under cone induction and simultaneous relabelling. It is thus almost everywhere constant for each $c>0$ by [Miernowski–Nogueira, Theorem 6.3, p. 14](https://arxiv.org/pdf/1104.3980). The constant is continuous in $c$ by local $L^2$ dilation continuity of bounded Hilbert-valued functions, for example by approximation by finite-coordinate continuous functions on a larger compact box. An integer-valued continuous function that vanishes at one must here vanish identically. Fubini now makes $V_\pi$ a function of direction alone almost everywhere.

For completeness, the variance argument of [11-residues](11-residues.md) still works in this Hilbert space. Take a positive loop $P$ at the state, existing by the loop argument there. Projective recurrence gives infinitely many disjoint returns to its cylinder almost surely there. See [Viana, Theorem 4.1 and Lemma 4.16](https://w3.impa.br/~viana/out/ietf.pdf). The nested itinerary cells then shrink to points, since each occurrence of $P$ contracts the diameter of the convex hull of normalized columns by a factor at most $1-\min P_{ij}/\max P_{ij}$. Along these cells the conditional Hilbert variance tends to zero by martingale convergence applied to the vector and its squared norm. Equivalently, apply scalar convergence to all coordinates and to the squared norm, then use weak convergence and convergence of the second moments at the limiting point. At each occurrence end the column sums of the inverse product $DP$ have ratio at most $\max P_{ij}/\min P_{ij}$. Thus the projective Jacobian, proportional to $|DPx|^{-d}$, after normalization bounds the pulled-back density below by $(\min P_{ij}/\max P_{ij})^d$. The pulled-back vector just permutes coordinates by the branch equation. Hence the conditional variance there is at least this constant times the original variance. The original variance must vanish.

The constant finite index set must be invariant under transposes of the loop group, which contains $U_i=I+e_i e_i^{\mathsf T}\Omega$ by [11-residues](11-residues.md). A nonzero index $v$ has $v_i\ne0$ for some $i$. Its images $v+t v_i\Omega^{\mathsf T}e_i$ are all distinct since irreducibility excludes a zero row. This contradicts finiteness. Letting $\eta$ decrease to zero proves independence of the torus coordinates. Taking the character with index $(1,\ldots,1)$ proves the claimed decay.

## Fixed rational frequencies

For any fixed modulus $m$ I claim the full-dimensional grid limit for $(H,Y)$ exists on every residue vector $a\bmod m$, independently of the bounded positive-volume Jordan region. One cannot infer this for all observables just from the transitive residue law. Here is a finite-cover extension of the period argument.

On the reduced stratum in [13-positive-law](13-positive-law.md), take the cover of bases modulo $m$ for the relative homology lattice, and fix a connected component of that cover. This is a finite orbifold cover given by a finite local system. In a chart with a finite stabilizer, take the full finite set of local lifts in this component with its stabilizer action, counting them before dividing by the stabilizer order. This convention integrates over fibers with multiplicity. For an integral surface its real period modulo $m$ evaluates unambiguously on each element of the mod-$m$ basis. The real-linear $\mathrm{SL}_2(\mathbb R)$ action transports bases by the affine identification of the underlying topological surfaces, hence acts on the component. For a torus one keeps a marked origin. I detail why unit vertical shear acts ergodically on its lifted unit-area measure.

First the diagonal flow $g_t=\operatorname{diag}(e^{-t},e^t)$ is ergodic there. Use the continuous norm
$$
 \|v\|_q=\sup_\gamma |v(\gamma)|/|\operatorname{hol}_q(\gamma)|
$$
over saddle connections, by [Avila, Gouëzel and Yoccoz, Propositions 2.10–2.11, pp. 6–7](https://arxiv.org/pdf/math/0511614). On a torus this is just the operator norm by density of rational directions. For a real period variation the norm after $g_t$, $t\ge0$, is at most the original norm, since the numerator scales by $e^{-t}$ and saddle connections correspond bijectively with lengths shrinking by at most that factor. The analogous bound holds for imaginary variations backwards in time. Start with a smooth compactly supported function on the unit-area cover. Extend by normalizing area. On a fixed closed positive area band its derivatives in this norm are uniformly bounded by compact support. Hence forward averages are uniformly Lipschitz in real coordinates on each small product chart by integrating along real segments. Backward averages are uniformly Lipschitz in imaginary coordinates.

Forward and backward averages agree almost everywhere by the pointwise ergodic theorem, also after extending radially by the product disintegration in area. Consequently their common almost-everywhere limit has a locally Lipschitz representative. Indeed almost every pair of points in a box can be joined through the intermediate point with the first imaginary and the second real coordinates, at all three of which the averages exist and agree. The resulting pairwise bound almost everywhere gives a Lipschitz representative by restriction to Lebesgue points. It agrees across charts and is diagonal-invariant by continuity. The sorted list of its values over each finite fiber on the regular locus is invariant on the base. The base flow is ergodic by Masur–Veech (also [AGY, Theorem 2.14](https://arxiv.org/pdf/math/0511614) for the mixing input, with the torus case classical). Thus this function takes only finitely many values almost everywhere and hence everywhere. Connectedness forces constancy. Density of smooth compactly supported tests proves flow ergodicity.

To see the implication for integer shear, conjugate to upper shear $u$. For a vector in the unitary representation fixed by $u(1)$, use the products
$$
 u(n)\begin{pmatrix}1&0\\ (r-1)/n&1\end{pmatrix}u(-n/r)
 \longrightarrow\operatorname{diag}(r,1/r)
$$
for positive rational $r$ and $n$ tending to infinity through multiples of its numerator. The vector is asymptotically fixed by the products by unitarity and continuity, hence is fixed by every positive diagonal matrix. This proves the implication.

Count integral surfaces on the cover, now also requiring that the real periods in the chosen basis have prescribed residues. On a named vertical diagram with fixed transverse widths the real cohomology class is constant under parallel transport as lengths and twists vary. Indeed a path crossing a cylinder contributes its signed transverse width to the horizontal displacement and vertical boundary paths contribute zero. One can use twist representatives in a single connected parameter cell and lift the basis there. Consequently in the fixed-width volume argument the number of admitted lifts is constant, with the same statement after imposing circumference thresholds. Equivalently count all namings and divide by the fixed naming multiplicity with orbifold weights. Thus the global area-cutoff densities exist by the summable majorant of [13-positive-law](13-positive-law.md). The restrictions are invariant under integer vertical shear. The proof of [DGZZ, Theorems 1.4 and 1.7, pp. 8–10](https://arxiv.org/pdf/1612.08374) applies on the cover. Indeed unrestricted lifted lattice counts converge by local grids and have no escape by finite projection onto the base. Restricted measures are dominated by these measures, and every weak limit on the unit-area cover is proportional to lifted volume by the shear ergodicity just proved. The global counts determine its mass and radial differencing gives the period-box limits.

Use the suspension period basis of the positive-law proof. Regular marks that are forgotten give independent grid coordinates, so a fixed residue vector just specifies residues in an integral basis on the reduced stratum and in those extra coordinates. The local lift used when passing from the polygon is consistent as the real lengths vary. For example use the fixed imaginary vector $\tau_j=\operatorname{pos}_{\pi}(j)-j$ and transport continuously across the connected positive length cone, keeping any chosen supplementary paths in the fixed polygon complex. Thus the same cover component and residue conditions apply in all small boxes. The travel-time replacement still holds since a prescribed residue has fixed positive limiting proportion in the original grid. This proves the rational-frequency claim. In genus one one may instead use the torus model with integral width the gcd of the two absolute real periods and elementary Möbius inversion.


## Extracting the exact total

For an irreducible factor let $\lambda_v(f)$ be the limiting conditional expectation in residue class $v\bmod m$ just proved. For a rational $\rho=b/m\bmod1$ write
$$
 c_f(\rho)=m^{-d}\sum_{v\bmod m}\lambda_v(f)e(\rho|v|).
$$
This is independent of the choice of denominator by refinement. For each fixed $u$ the preceding law implies
$$
 \lim_{N\to\infty}F_N(\rho+u/N)
 =c_f(\rho) I_d(u),\qquad
 I_d(u)=\int_0^1\frac{x^{d-1}}{(d-1)!}e(ux)\,dx .
$$
A continuous weight in $|a|/N$ is also allowed, multiplying the integrand by that weight. The minor-arc argument allows the same weights since they are tests of the rescaled positions. For a common multiple of any finite collection of denominators, the corresponding characters are orthonormal on that residue grid, so $\sum_{\rho\in\mathbb Q/\mathbb Z}|c_f(\rho)|^2\le1$.

Consider $r\ge3$ such factors of sizes $d_i$ and $k=\sum_i d_i$. For tests $f_i$ of their **own** normalized pairs, the expectation of the product under uniform compositions at total $N$ equals
$$
 \frac{N^k}{\binom{N-1}{k-1}}
 \int_0^1 e(-N\theta)\prod_i F_{N,i}(\theta)\,d\theta .
$$
Each transform is bounded by a constant and has squared $L^2$ norm $O(1/N)$ by Parseval and the elementary bound $O_d(N^{d-1})$ for each coefficient before scaling. Outside arcs $|\theta-\rho|\le R/N$ about rationals of denominator at most $R$, the supremum of the first transform tends to zero in the iterated sense $\lim_{R\to\infty}\limsup_{N\to\infty}$ by the decay criterion and a diagonal contradiction. Using two other factors in $L^2$ shows the omitted integrals after normalization tend to zero. For each fixed $R$ the arcs are eventually disjoint, so the preceding rational-frequency limits apply with bounded convergence. Let $R$ tend to infinity. The sum over $\rho$ is absolutely convergent by Cauchy–Schwarz and the square-sum bound, and $\prod I_{d_i}$ is integrable by integration by parts. Fourier inversion at 1 for the convolution of the densities in $I_{d_i}$ gives $1/(k-1)!$, cancelling the normalization. Consequently the exact-total expectation is
$$
 \boxed{\quad\sum_{\rho\in\mathbb Q/\mathbb Z} e(-N\rho)\prod_{i=1}^r c_{f_i}(\rho)+o(1).\quad}
$$
For extra smooth factors in the individual relative totals the limit is multiplied by their joint integral against $\operatorname{Dirichlet}(d_1,\ldots,d_r)$ by the same inversion, with continuous tests following by approximation. Thus these proportions are asymptotically independent of the tested diagrams.

This identifies weak convergence along any sequence stabilizing modulo each fixed integer. Indeed each factor's marginal has its unrestricted full-dimensional limit by taking all other tests equal to one, hence is tight. On bounded row counts the spaces are finite-dimensional compact simplices and product tests determine the joint limit. Sum the counts, multiply each list by its segment proportion and sort their concatenation. These operations are continuous in the stated topology. Every profinite choice of residues occurs along some growing sequence by solving the first finitely many congruences and adding a growing multiple of their least common multiple.

## Two summands and singleton blocks

If one summand acts by rotation after merging consecutive preserved labels into two runs, its cycle count is the gcd of the two run totals and its rows are equal. On the full grid of lengths with total at most $N$, approximate its test by a bounded function of residues. Retain only the greatest common divisor of the two totals with $\operatorname{lcm}(1,\ldots,M)$. This changes the test only when the true gcd exceeds $M$. Each fixed pair of positive run totals has $O_d(N^{d-2})$ preimages, and the number of pairs with gcd exceeding $M$ is at most $\sum_{j>M}(N/j)^2\ll N^2/M$. Hence the mean absolute error is $O(1/M)$, also after conditioning on the exact combined total with a second summand, since each completion count is at most a constant times $N^{d_2-1}$.

For a periodic test the two-factor formula above is valid. Expand in residue characters. For a nonscalar character (not all coordinate frequencies equal) at any fixed rotation total at least one coordinate sum after eliminating the last coordinate has bounded geometric sum. This gives $O_m(N^{d-2})$ instead of $O(N^{d-1})$ completions uniformly. For a scalar character $e(\rho |a|)$ substitute $|a|=N-|a_2|$ and use the full grid law for the second summand weighted by its complementary number of compositions. Its only surviving term is the displayed series term at $-\rho$. The smooth weights in the relative totals work identically. The periodic approximations converge to the claimed series, by Bessel's inequality for the differences of the coefficients on common residue refinements and their $O(1/M)$ mean-square error. This proves the assertion for two summands including a rotation.

A summand with a genuine unconditional fixed-total limit, such as a regular-endpoint order, needs no Fourier argument. Condition on all lengths outside that summand and fill it last. Its contribution converges uniformly for growing remaining totals. Totals below $\varepsilon N$ have vanishing weight as $\varepsilon\downarrow0$. The other components use independent full-dimensional limits under the continuous complementary composition weight, giving the same Dirichlet proportions with independent unrestricted diagrams. A singleton component works the same way if it is viewed as a specified source of fixed points. In that case the count diverges and convergence of the full diagram is coordinatewise, with the singleton proportion lost from the limiting sum of row lengths. No $\ell^1$ convergence is asserted when a singleton is present.
## Stronger result for two unrestricted summands and almost all individual totals

**This removes the two-summand gap in the Fourier argument.** The following extension uses arbitrary oscillating tests in place of the exponential phase. For any one irreducible order with $d\ge2$ and $|f|\le1$, put
$$
 W(s)=\binom{s-1}{d-1}^{-1}\sum_{a>0,\ |a|=s}w(a),\qquad
 G_m(s)=m^{1-d}\sum_{v\bmod m,\ |v|\equiv s\bmod m}\lambda_v(f),
$$
setting $W(s)=0$ at $s<d$. For factorial moduli $m=j!$ I claim
$$
 \lim_{j\to\infty}\limsup_{N\to\infty}\frac1N
 \sum_{s=1}^N |W(s)-G_{j!}(s)|^2=0.
$$
This is an assertion for individual exact-total expectations averaged in mean square, stronger than an averaged diagram law. It allows sparse exceptional totals.

First let $h_N$ be bounded, supported on $1\le s\le N$ and tending weakly to zero at macroscopic scale on each fixed progression. Precisely, for any fixed $m,r$ and interval $J\subset[0,1]$ assume
$$
 N^{-1}\sum_{s/N\in J,\ s\equiv r\bmod m} h_N(s)\longrightarrow0 .
$$
Extend evenly to negative $s$ and set $h_N(0)=0$. For each primitive integral column $v$ modulo sign take simultaneous subsequential vague limits
$$
 N^{-d}\sum_{a>0} w(a)\overline{h_N(v^{\mathsf T} a)}\,\delta_{a/N}
 \ \longrightarrow\ g_{\pi,v}(x)\,dx.
$$
For two distinct such indices $v,v'$ the mark products $h_N(v^{\mathsf T} a)\overline{h_N((v')^{\mathsf T}a)}$ tend weakly to zero on the unrestricted grid. Indeed extend the two independent rows to an integral matrix of nonzero determinant. The transformed lattice is a union of finitely many cosets of a fixed scalar sublattice. In boxes the sums factor over progressions, and boundedness permits approximation of the transformed regions by boxes.

It follows that $\sum_v|g_{\pi,v}(x)|^2\le\sup_N\|h_N\|_\infty^2$ almost everywhere. To see this, take a finite linear combination of the measures on any box and use Cauchy–Schwarz with $|w|\le1$. The limiting bound for the average is the common supremum times the Euclidean norm of the coefficients by the vanishing cross terms. Differentiate over boxes and take a countable dense set of coefficient lists. This is the needed local Bessel bound. Under a branch the densities obey $g_{\pi,v}(Bx)=g_{\pi',B^{\mathsf T}v}(x)$ by exactly the earlier return argument. Applying the preceding threshold, dilation and variance proof to these densities now forces every $g_{\pi,v}$ to vanish. The infinite-orbit argument still holds modulo sign. In particular
$$
 N^{-d}\sum_{a>0,\ |a|\le N} w(a)\overline{h_N(|a|)}\to0 .
$$
By weighting away from zero by $(d-1)!/(|a|/N)^{d-1}$ and then discarding a short initial interval using boundedness, this says $N^{-1}\sum_{s\le N} W(s)\overline{h_N(s)}\to0$.

For fixed $m,r$, the same removal of composition weights in the rational law gives
$$
 N^{-1}\sum_{s/N\in J,\ s\equiv r\bmod m}W(s)
 \longrightarrow |J|G_m(r)/m .
$$
The $G_m$ are bounded by one and compatible by averaging under divisibility of the moduli. Let $j(N)\to\infty$ so slowly that $M_N=j(N)!=o(N)$ and take $h_N(s)=W(s)-G_{M_N}(s)$ on the positive range. This has the required weak cancellation, by partitioning into full periods plus at most two end pieces. Therefore $W$ has asymptotically zero pairing with $h_N$. Also every fixed $G_{j!}$ has asymptotically zero pairing with $h_N$. The periodic mean squares of the $G_{j!}$ are nondecreasing and bounded by one by compatibility. The periodic mean square difference between $G_{M_N}$ and $G_{j!}$ for $j(N)\ge j$ equals the difference of those mean squares. On $[1,N]$ the additional error is $O(M_N/N)$. Letting $j\to\infty$ proves that $G_{M_N}$ also has asymptotically zero pairing with $h_N$, so $h_N$ tends to zero in mean square. The same periodic approximation proves the displayed iterated-limit claim.

Finally in the convolution of **two arbitrary irreducibles** at exact total $N$, a split $(s,N-s)$ has probability $O(1/N)$ uniformly. Replacing each conditional expectation by its periodic approximation costs arbitrarily little in the iterated limit by Cauchy–Schwarz. At fixed period the residue classes of the split become uniform independently of its limiting Dirichlet proportions by ordinary Riemann sums. Finite Fourier expansion of the periodic approximations gives the same series as above, truncated to characters with denominators dividing $j!$, since $G_{j!}$ has Fourier coefficients $c_f$ with the indicated sign convention. Absolute convergence lets $j$ grow. This proves the two-factor assertion and also supplies a second proof for any number of factors by the same periodic approximation on their split simplex. The only issue remaining for the joint law addressed here is removing exceptional individual totals for a single unrestricted irreducible order.
