# [2002-8](../../../catalog/2002/2002-8.json) · Density-one control of exact totals

**29 December 2026 UTC · Candidate proof.** Fix an irreducible exchange on $k\ge2$ labels. Let $F_n$ denote the uniform average over positive compositions of total $n$ of a bounded real test $F$ of the cycle count and normalized diagram, continuous in the discrete and $\ell^1$ topologies. If its ordinary means in every arithmetic progression exist, $F_n$ is approximated in Cesàro mean square by these conditional means. This gives a density-one result, including for transitivity at all irreducible orders subject to the [residue count](../attempts/11-residues.md). I give the joint law for $4321$ below. The first unresolved step is removing the exceptional sparse totals. In particular this does not settle prime totals.

The argument uses the [height recurrence](../attempts/11-slices.md) and [full-dimensional diagram law](../attempts/13-positive-law.md). The summation over many slicing forms via orthogonality is my proposal. Slot 11 supplied the arbitrary strict suspension giving the multiplicity estimate, which removes the need for an invertible skew matrix.

## An orthogonality lemma

Suppose $f(n)$ is bounded and $X\to\infty$ along a sequence on which for each fixed modulus, residue and interval $[u,v]\subset(0,\infty)$,
$$
 X^{-1}\sum_{uX<n\le vX,\ n\equiv a\ (m)} f(n)\to0 .
$$
Then for each bounded Jordan region $J$ in the positive orthant,
$$
 X^{-k}\sum_{a\in XJ\cap\mathbb Z^k} F(a) f(\mathbf1^ta)\to0 .
$$
Here $F(a)$ evaluates the indicated test on the exchange with lengths $a$. For each labelled state $\pi$ and each primitive strictly positive integer column $c$, simultaneously take vague subsequential limits of the measures with masses $X^{-k}F_\pi(a) f(c^ta)$ at $a/X$. They have bounded densities $A_{\pi,c}$ by domination by the full grid.

At almost every $x$ we have $\sum_c |A_{\pi,c}(x)|^2\le \|F\|_\infty^2\|f\|_\infty^2$. Indeed, on any fixed box the weights $f(c^ta)$ and $f(d^ta)$ for distinct primitive $c,d$ are asymptotically orthogonal with grid normalization. Extend the two independent rows to a nonsingular integer matrix by adjoining coordinate rows. The image of the lattice is a union of residue classes modulo the absolute determinant. Tile the transformed box up to arbitrarily small grid volume error by axis-parallel boxes. On each such box and residue class the sum factors, and the first two factors have zero normalized limit. Thus Cauchy–Schwarz against any finite linear combination of the weights bounds the Euclidean norm of the corresponding finite vector of box averages of $A$ by the stated product of norms. Differentiate over shrinking boxes and take the countable union of null sets.

For an inverse Rauzy path $B$ to $\pi'$ we have
$$
 A_{\pi,\mathbf1}(Bx)=A_{\pi',B^t\mathbf1}(x)
$$
almost everywhere. This follows immediately for a test of the count by the unimodular branch bijection. For the diagram, the lifted row of each cycle is its terminal period times its average height $c_i$ over the visited labels, $c=B^t\mathbf1$. The relative visit frequencies approach $x/|x|_1$ uniformly in cycles for grid lengths tending to almost every $x$, by the stationary-measure argument of [slot 13](../attempts/13-positive-law.md). Thus the ratio of each cycle's mean height to the overall mean tends uniformly to one. The $\ell^1$ distance between normalized sorted lists goes to zero in probability on bounded boxes, by rounding almost every real point to the grid. Bounded Lipschitz tests suffice, and for bounded continuous tests use tightness of the count on each box from the same full-dimensional law, then uniform continuity on bounded-count simplices.

## Summing the reverse branches

Choose a strictly positive loop matrix $P$ at the starting state, as constructed in [slot 11's residue argument](../attempts/11-residues.md). Almost every initial direction has infinitely many occurrences of the loop, by projectivized Rauzy recurrence and ergodicity [Viana, Lemma 4.16 p. 136 and Corollary 4.27 p. 144](https://w3.impa.br/~viana/out/ietf.pdf#page=144). Sum over **all** finite paths from the starting state ending in this loop. For $B=DP$ the entries of $c=B^t\mathbf1$ have bounded ratio depending only on $P$.

For fixed $c$ the number of these paths is $O_P(\|c\|_\infty^{k-1})$. Initially choose the integral suspension $\tau_i=\operatorname{pos}_{\rm bottom}(i)-\operatorname{pos}_{\rm top}(i)$ of sum zero. All proper nonempty top prefixes have strictly positive sum and bottom prefixes strictly negative by irreducibility. The initial heights $h=-\Omega\tau$ are positive since $h_i$ is the top prefix before $i$ minus its bottom prefix. At the end $\tau'=B^{-1}\tau$, $h'=B^th$. At a top win only the last top label changes suspension entry, by subtracting the bottom last entry. Top proper prefix sums remain unchanged. Among bottom prefixes before labels only the loser changes, to the old prefix before the loser minus the height of the winner. Thus strictness persists. The new total suspension sum equals the old bottom prefix before the loser, strictly negative. For a bottom win reverse the signs and rows. Hence $\tau'$ and the terminal state determine the last winner by the sign of the sum. In the opposite row the label just after this winner was the loser. Reverse this move, updating both the suspension and $c$ uniquely, until the initial height column $\mathbf1$ is reached. The height sum strictly decreases backwards. This makes the terminal $\tau'$ injective among paths at this $c$.

Moreover $0<h'_i\le \|h\|_\infty c_i$ and each proper prefix has absolute value at most $\max_i h'_i$. Each entry of $\tau'$ is a difference of such prefixes (allowing the empty one) in one of the two rows since the two last labels are distinct. Thus $\|\tau'\|_\infty=O(\|c\|_\infty)$ and $c^t\tau'=\mathbf1^t\tau=0$. Choosing $k-1$ integer coordinates proves the multiplicity estimate.

Fix $L>0$. Sum the integrals of $|A_{\pi,\mathbf1}|^2$ over the initial path cones restricted to $|y|_1<L$. By infinite recurrence the sum diverges unless this density vanishes almost everywhere there. Changing $y=Bx$ in each integral, the sum is bounded by
$$
 C_P\int_{|x|_1<L} (L/|x|_1)^{k-1}
 \sum_c |A_{\pi,c}(x)|^2\,dx<\infty,
$$
since $c^tx<L$ and balance bound $\|c\|_\infty$ by $O_P(L/|x|_1)$. This contradiction proves the lemma. Grid domination handles all Jordan boundaries.

## From orthogonality to mean square

Let $P_j$ be the periodic function assigning the ordinary conditional mean of $F_n$ in each class modulo $j!$. In the inner product of periodic functions given by averaging over a period, $P_j$ is the orthogonal projection of every later $P_l$ onto the $j!$-periodic functions. Thus $\|P_j\|^2$ increases to a bounded limit $V$. I claim
$$
 \limsup_{X\to\infty} X^{-1}\sum_{n\le X}|F_n-P_j(n)|^2=V-\|P_j\|^2.
$$
Indeed along a subsequence realizing the limsup of the second moment of $F_n$, pass to a further subsequence $X_i$ so large that all averages of $P_i$ in rational intervals and residue classes with endpoints, numerators, denominators and moduli bounded by $i$ agree up to $1/i$ with their periodic predictions. Require likewise $X_i^{-1}\sum_{n\le X_i}F_n P_i(n)=\|P_i\|^2+o(1)$, possible since each fixed $i$ uses only finitely many classes. Use the orthogonality lemma with $f_i(n)=F_n-P_i(n)$ and scales $X_i$. Its proof works verbatim for uniformly bounded varying weights whose normalized sums vanish on every fixed progression interval, which holds by projection and approximation of endpoints. Taking $J$ to be shells of bounded total gives
$$
 X_i^{-k}\sum_{uX_i<n\le vX_i}\binom{n-1}{k-1}F_n f_i(n)\to0.
$$
Remove the binomial weight on each compact interval away from zero by uniform step approximation of $(k-1)!t^{1-k}$, then discard a small initial interval by boundedness. Thus the limsup of the second moment is $V$. Expanding the square proves the claim. If $P_j$ converges uniformly to a function $P$ on positive integers, $F_n-P(n)$ tends to zero in mean square and hence outside a set of natural density zero.

## The joint prediction at four reversed blocks

Let $\mu$ be the full-dimensional law of $(H,Y)$ in [slot 13's note](../attempts/13-positive-law.md). Write $\nu$ for the primitive version, conditioned on input gcd one. It exists by Möbius inversion in every full-dimensional bounded Jordan region. Indeed multiplying the lengths by $g$ replaces the diagram by $D_g$, repeating each row $g$ times at $1/g$ of its former size and multiplying $H$ by $g$. For every fixed divisor test the restriction to multiples therefore has limit $g^{-4}(D_g)_*\mu$ before normalization. The tails are summable by grid counting. The primitive mass is $1/\zeta(4)$.

Define
$$
 W(t)=\prod_{p>2}\frac{1-p^{-3}\mathbf1_{p\mid t}}{1-p^{-4}},\qquad
 w(h,t)=
 \begin{cases}
 4/5 & h,t\text{ odd},\\
 6/5 & h\text{ odd},\ t\text{ even},\\
 8/5 & h\text{ even},\ t\text{ odd},\\
 2/5 & h,t\text{ even}.
 \end{cases}
$$
The following probability law predicts the exact-total diagrams outside an exceptional set of natural density zero:
$$
 K_n=\frac1{\zeta(4)}
 \sum_{g\mid n} g^{-3} W(n/g)
 (D_g)_*\big[w(H,n/g)\,\nu\big].
$$
Here prediction means that for each bounded continuous test the error tends to zero in Cesàro mean square. Equivalently the distance of laws in a weak convergence metric tends to zero off a single set of density zero. For the latter, first apply diagonal selection to a countable convergence-determining family including the indicators of bounded $H$. The predicted laws have uniform tails by summability in $g$ and boundedness of the weights, hence so do the actual laws along the chosen set after discarding a finite prefix.

To verify the formula first work with primitive inputs. For each fixed modulus, take the residue-specific limiting densities of bounded continuous tests restricted to these inputs. The [radial comparison proof](15-radial-comparison.md) applies also to these tests. The gcd survives every unimodular move, and the diagram test error on each fixed branch goes to zero as above. Thus on the positive recurrent cylinder the angular averages at every rational radial endpoint are invariant under the conjugates $D_0 R_i D_0^{-1}$ of the elementary generators. The conjugating loop $D_0$ preserves the two possible primitive residue orbits: it preserves primitivity at each prime and modulo two it permutes the weight-one and weight-two set by the transitive-composition argument, hence also its nonzero complement. The shear generators act transitively within each of those orbits. For odd primes and prime-power lifts this is proved in the radial comparison note. At two the complementary weights three and four connect via the all-ones vector by flipping one coordinate. The same lifting proof applies there: at the all-ones vector all four coordinates are available, so the four elementary shears independently adjust the next binary digit. Thus the limiting densities are equal within each orbit on the cylinder, hence in the whole cone by the positive loop identity.

For even modulus the two orbits are separated exactly by the parity of $H$. If there are $j$ odd lengths then the reversal sign is $(-1)^{\binom j2}=(-1)^{n-H}$. Thus $j=1,2$ give odd $H$ and $j=3,4$ even $H$. For odd modulus there is just one orbit and one can still restrict to either parity as the count is invariant. The summed density on each orbit is fixed by the primitive law in every region. Consequently the primitive residue vector, conditional on either parity of $H$ and any diagram test, is uniform on the corresponding orbit in the limit. The sum of the four entries has density relative to a uniform total at an odd prime $p$ equal to $(1-p^{-3}\mathbf1_{p\mid t})/(1-p^{-4})$ because only the zero vector is excluded. At two the counts $4,6$ and $4,1$ give the two pairs of factors in $w$. Higher digits are unrestricted after fixing the first ones. Partial summation as in the radial comparison proof gives these same ordinary progression means.

To see precisely how this gives $K_n$, truncate the gcd sum at $g\le G$. On the slice $n=gt$ the weight of the division by $g$ is $\binom{t-1}{3}/\binom{gt-1}{3}\le g^{-3}$, with limit $g^{-3}$ as $t\to\infty$. The omitted tail is uniformly negligible. For each fixed $g$, averaging the expression in $K_n$ on any progression amounts to averaging the primitive factors over one progression in $t$ when compatible. Each odd prime not dividing its modulus contributes mean one independently by the Chinese remainder theorem, as does the parity factor if the progression leaves parity free. The infinite product converges uniformly. Thus the true means of all tests agree with those of $K_n$. The prediction is uniformly approximable by periodic functions by the same truncations, so its periodic conditional means modulo $j!$ converge uniformly to it. It has mass one at every $n$, since the uniformly periodic-approximable mass function has all conditional means equal to one. Applying the preceding mean-square argument gives the result.

## Balanced return lemma for a pointwise approach

Here is one ingredient for slot 11's separate pointwise strategy. Fix any positive loop $P$. For every $\epsilon>0$ there is $C$ so that for every $R>1$ an initial simplex proportion at least $1-\epsilon$ lies in disjoint inverse path cones ending in $P$ with heights $R/C\le c_i\le CR$. At exact total $N$ these cones still capture at least $1-\epsilon-o(1)$ of compositions if $R^2=o(N)$.

Use the suspension over projective Rauzy induction with roof $t_R(x)=-\log |B^{-1}x|_1$ for the single-step inverse matrix $B$. This is positive and at most $\log2$. It carries a finite invariant measure equivalent to the product of Lebesgue measure and age on each state. Indeed project the normalized pre-stratum measure forgetting the suspension vector, using [Viana, Theorem 4.13 p. 133, Lemma 4.16 p. 136 and (5.18)–(5.20) p. 171](https://w3.impa.br/~viana/out/ietf.pdf#page=171). Equivalence follows from the positive open fibers of suspension vectors of area less than one, or the base density in Theorem 4.1. Start with a uniform initial direction and an age chosen uniformly in its roof interval. This initial probability is absolutely continuous relative to the invariant measure, hence all its forward images are uniformly absolutely continuous by invariance. Almost every orbit eventually completes the loop by base recurrence and ergodicity. The invariant measure of failure to complete it in the next time $L$ therefore tends to zero as $L\to\infty$. Apply this at time $\log R$ and choose $L$ depending only on $\epsilon$. With probability at least $1-\epsilon$ the accumulated return time from the original section at such a completion is between $\log R$ and $\log R+L+\log2$. At this step $|B_{\rm path}^{-1}x|_1$ is the exponential of the negative cumulative time. Since $c^t B_{\rm path}^{-1}x=1$ and $c$ has bounded ratio, the claimed bounds follow. Take the first prefix ending in $P$ satisfying these height bounds to obtain disjoint cones.

For each such path the terminal slice is $c^tb=N$, $b>0$. The primitive covector gives a nonempty affine integer lattice of covolume $\|c\|_2$ within the hyperplane, by extending to a unimodular row basis and slicing a unit-volume parallelepiped. Its covering radius is $O_k(CR)$ by the independent sublattice vectors $c_k e_i-c_i e_k$, $i<k$. The simplex has inradius comparable to $N/R$, with constants depending on $C,k$. Thickening or shrinking by a covering radius bounds the lattice count via Voronoi cells with relative error $O_{C,k}(R^2/N)$. The main term is $N^{k-1}/((k-1)!\prod c_i)$ by diagonal scaling, precisely the leading composition count times the cone's simplex probability. Summing the uniform relative error over disjoint cones proves the assertion.

## Sharper height multiplicity on the selected cones

Let $r=\operatorname{rank}\Omega$. After discarding another arbitrarily small simplex probability in the balanced return lemma, each fixed terminal height $c$ occurs for at most $O_{\epsilon,k,P}(R^{k-r})$ selected paths. This holds both inside and outside the image of $\Omega$. In particular for invertible $\Omega$ the multiplicity is bounded. This refinement addresses slot 11's proposed pointwise incidence method, independently of the mean-square proof.

For a suspension $\tau$ write $u_i$ and $v_i$ for the top and bottom sums strictly before label $i$. Thus $h_i=u_i-v_i$ and $s=\sum\tau_i$. A weak suspension has $u_i\ge0$ and $v_i\le0$. On a top win by $A$ against $b$, $s'=v_b$ and $v'_b=v_b-h_A$, with all other labelled prefixes unchanged. This follows by inserting $b$ after $A$ and replacing $\tau_A$ by $\tau_A-\tau_b$. Interchange rows and signs for a bottom win. Hence whenever a label loses in a row to a positive-height winner its prefix in that row becomes strict and remains strict. Once all nonfirst prefixes are strict, the sign of the new sum determines the last move at each further step, exactly as in the multiplicity proof above.

There is a finite word exposing all nonfirst top labels as losers in that row. By [endpoint reachability](../attempts/11-residues.md) the top first label can be made a right endpoint. It remains first on top and thus is then last in the bottom row. Give it $k-1$ consecutive wins, cycling through the entire top suffix. The analogous word exists for the bottom row. Almost every itinerary encounters both words by base recurrence and ergodicity. Outside a set of arbitrarily small probability they have both occurred within a fixed number $J$ of steps. Restrict the preceding balanced stopping rule to those paths, requiring the words to have occurred by $J$. This costs at most the stated additional error for sufficiently large $R$ since no path of at most $J$ steps has unbounded heights. The extra restriction is determined by the path. Thus disjointness and the grid estimate persist.

**Case $\mathbf1\in\operatorname{im}\Omega$.** Choose a weak integral initial $\tau$ with $-\Omega\tau=\mathbf1$. Indeed any real solution has $s=0$ by skew symmetry. Its prefix equations $v_i=u_i-1$ pin the top first $u$ to zero and the bottom first $u$ to one. For any label with successors on both rows their $u$ values coincide by expressing $\tau_i$ as the difference of successive prefixes. At a label last only on top, the bottom successor has $u=0$, and at a label last only on bottom, the top successor has $u=1$, by $s=0$. These equalities and pins are consistent by existence of a solution. Set every free class to zero. Taking successive differences in the top row with endpoint zero now reconstructs integral $\tau$ with exactly the prescribed prefixes on both rows. This gives the required weak suspension.

The terminal suspension obeys $-\Omega'\tau'=c$, has coordinates $O(R)$ by the prefix bounds, and is integral. The transformed matrix $\Omega'=B^t\Omega B$ has rank $r$. Thus choosing $k-r$ coordinates determines the rest, giving $O(R^{k-r})$ possibilities. Each determines the path backwards until the fixed depth $J$ up to the finitely many prefix choices. More precisely fix a prefix of length $J$ first. Its terminal height sum is fixed. The backwards reconstruction is unique until that height sum is reached since every forward increment is positive. This proves the assertion. In this case $c$ also lies in the fixed rank-$r$ terminal image.

**Case $\mathbf1\notin\operatorname{im}\Omega$.** Adjoin one auxiliary letter $Z$ at the end of the top and the beginning of the bottom row. This device concerns path combinatorics alone. Set its length to zero and whenever it is top last immediately let it lose to the bottom last label, including at initialization. At all other steps follow the prescribed real path. Erasing $Z$ always recovers the real orders, since moving a real loser immediately after its real winner commutes with erasure. The first bottom letter remains $Z$ and $Z$ never wins. A loss of $Z$ cannot leave it last on top, since the winner has a nonempty real suffix there by real irreducibility. Every loss of $Z$ after initialization follows immediately after a real bottom win by the same winner, the only way to expose it at the top end. Include this automatic move also at the end of a path if called for.

The extended skew matrix is
$$
 \widetilde\Omega=\begin{pmatrix}\Omega&\mathbf1\\-\mathbf1^t&0\end{pmatrix},
$$
of rank $r+2$: its kernel consists of $(v,0)$ with $v\in\ker\Omega$ and $\mathbf1^tv=0$, an independent extra condition. Use initial suspension $\tau_Z=-1$ and all real entries zero. All top prefixes before labels are zero and all bottom prefixes except the first are $-1$. The associated heights are one on real labels and zero on $Z$. The initial automatic loss gives $Z$ height one. Every subsequent move increases the height sum strictly. The real heights evolve exactly as in the unextended path. The terminal auxiliary height $z$ is bounded by $1+\sum c_i$ since each later increase can be charged to the identical increase in the immediately preceding real step. All bottom nonfirst prefixes remain strict, and all nonfirst top prefixes, including the auxiliary one, become strict during the word cycling the real top suffix. Indeed the repeated bottom winner is the real top first and automatic losses also cycle through the inserted $Z$. If $Z$ was not reached during the word, its top prefix was already made strict by its initial loss.

There are finitely many possible extended terminal orders. At each one $z$ has $O(R)$ choices and the terminal suspension has $O(R^{(k+1)-(r+2)})$ choices for each fixed $(c,z)$ by rank and the prefix bounds. Reversing uniquely to one of the finitely many extended prefixes as before and erasing $Z$ gives the asserted $O(R^{k-r})$ bound.

**Finite translates, including distinct endpoints.** For any fixed integral basis vector $v$ of the initial kernel, take suspension data $v$ without sign restrictions. Its heights vanish. Consequently every labelled prefix before every label in both rows is unchanged under every step, by the prefix identities above. At the end $v'=B^{-1}v$ belongs to the terminal kernel. Each entry is a difference of two of those fixed prefix values by choosing a row where that letter is not last. Thus $v'$ takes only finitely many values and $c^tv'=\mathbf1^tv$ is fixed. Applying this to a kernel basis gives finitely many fixed translates of the terminal rank-$r$ image containing all heights, as required in [the incidence estimate](../attempts/11-incidence.md). No new endpoint identification is required.

## Pointwise update for four reversed blocks

Assuming the subsequent [pointwise transfer theorem, §4](../attempts/11-incidence.md), the displayed $K_n$ in this note predicts the joint law at **every** large total, in the sense of an $o(1)$ error for every bounded Lipschitz test. Indeed the primitive orbit computation gives full-dimensional residue densities, and summing over fixed gcds gives this also without primitivity by the convergent grid tail. The lift occupation bound and branch argument supply the other transfer hypothesis. Its periodic predictors are exactly the ordinary progression means by the earlier conditional calculation. This upgrade uses the full-dimensional law but does not require a separate finite-cover equidistribution result.

In particular along prime totals the joint limiting law at $4321$ is
$$
 \left(\tfrac34\mathbf1_{H\ \mathrm{odd}}+\tfrac32\mathbf1_{H\ \mathrm{even}}\right)\nu .
$$
The term $g=n$ has mass $O(n^{-3})$ and $W(n)/\zeta(4)\to15/16$. Thus the prime law in four blocks and the [failure on primes in five blocks](15-primes.md) already differ at the level of existence.
