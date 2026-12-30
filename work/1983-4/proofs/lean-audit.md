# [1983-4](../../../catalog/1983/1983-4.json) · Statement audit of the checkerboard formula

**30 December 2026.** This internal AI review concerns the [question on p. 50](../../../book/arnolds-problems.pdf#page=65), for a set of $n\ge1$ distinct affine lines. Parallel classes and arbitrary finite multiple points are allowed. The theorem and its dependencies are in [Certificate.lean](../lean/Certificate.lean). See the [manuscript](../exact.tex) for the finite formula. The formula gives an exact integer expression for each $n$. Its size leaves numerical evaluation at 36 beyond the direct calculation here.

## Does the theorem measure the requested quantity?

The target in Lean is `IsGreatest (possible n) (formula n)` for every natural $n$. This entails both the upper bound and the existence of an attaining arrangement with a valid coloring. The predicates defining the left side are independent of the computation on the right.

* In [Board](../lean/Board.lean), `Arrangement` requires an injective family of $n$ subsets of the plane. A set must be an entire affine line $ax+dy+c=0$ with at least one of $a,d$ nonzero. Distinct equations of the same line cannot occupy two slots. Vertical lines and unbounded regions are included.
* The components are connected components of the complement in the ordinary real plane. `adjacent` requires a point common to their closures lying on exactly one line. A small disk there misses every other line and has precisely two open halves. Each half is connected, so distinct incident components occupy opposite halves and share a genuine edge. Conversely any shared edge has such a point. Meeting only at a vertex imposes no constraint.
* `Checkerboard` makes the Boolean coloring constant on every component, with opposite values across each edge. Values on the lines play no role. `painted` collects the components as sets, so repeated representatives count once. The two finite cardinalities are subtracted in $\mathbb Z$ before taking absolute value. `possible` ranges over every such arrangement and coloring.
* The shear $(x,y)\mapsto(x+ty,y)$ makes every pulled-back line a graph for $t$ off finitely many exceptional values. [Axes](../lean/Axes.lean) transports the components, adjacency, coloring and counts. Its `painted_finite` rules out any reliance on the value of `Set.ncard` on infinite sets. [Unique](../lean/Unique.lean) proves uniqueness up to color reversal using connectedness of the plane with the finitely many vertices removed.

## Can a multiple vertex improve the maximum?

Normalize the sign of a region to $(-1)^r$ for $r$ lines below a point in the region. Any two regions can be joined from interior points by a segment chosen to avoid the finite set of vertices. The sign alternates across each edge, so the only other checkerboard coloring reverses every sign.

Remove one line temporarily. For a frozen region $C$, let $w(C)$ be its normalized sign. Restoring the line gives contributions $w(C),-w(C),0$ according as $C$ lies below it, lies above it, or meets it. In the third case each open half is a single region by convexity. Choose a witness in every original open region. Finiteness allows small shifts up and down preserving all witness signs and the order of parallel lines. Both shifts can be chosen to avoid every frozen vertex.

* The original cuts persist, including when the moving line originally went through several multiple vertices. The witnesses for both halves remain on opposite sides.
* A new cut on moving down removes $+w(C)$. A new cut on moving up removes $-w(C)$. An unsplit region cannot jump from one side to the other because its witness persists.
* If $a$ frozen lines cross the moving line, either shifted line has $a+1$ open intervals. Distinct intervals lie in distinct frozen regions by convexity. The first interval has the same sign in both shifts, since slopes and the order within the parallel class are unchanged. All later signs alternate. The sums of $w(C)$ over the two lists therefore agree. Deleting the common old cuts preserves equality.

Thus the original signed sum is the average of the two displaced sums. At least one displaced arrangement has at least as large an absolute sum. Repetition preserves regularity on lines already processed since new finite multiple points would have to involve the moving line. See [Displace](../lean/Displace.lean) and [Simplify](../lean/Simplify.lean).

## Does the sweep get the right sign?

Consider lines $i,j$ with different slopes. Write $d=m_j-m_i$ and let $v_k$ be the signed height of the $k$-th line **above** their crossing. Direct substitution gives
$$
 L_{ijk}=d v_k,\qquad
 p_{ij}=-d^{2(n-2)}\prod_{k\ne i,j} v_k.
$$
With $r$ other lines below the crossing, the new gap has $r+1$ lines below it. Its sign is exactly $\operatorname{sgn}(p_{ij})=(-1)^{r+1}$, independent of which index is smaller. For $n=2$ the product is empty and the contribution is $-1$. If $k$ is parallel to $i$ or $j$, then $v_k$ is the corresponding nonzero intercept difference. This justifies omitting triples with any repeated class from the wall factors in [StationaryData](../lean/StationaryData.lean). The crossing product still includes those indices.

Distinct crossings at the same abscissa necessarily involve disjoint pairs. Their swaps affect distinct gaps. The old and new middle gaps at a swap have different sign vectors, and a region cannot disappear and later recur because its projection onto the sweep axis is an interval. The $n+1$ initial gaps contribute $1$ for even $n$ and $0$ for odd $n$. This convention counts lines below the point. The product of the signs of all $y-m_i x-b_i$ would introduce an extra global factor $(-1)^n$. See [Sweep](../lean/Sweep.lean) and [Score](../lean/Score.lean).

## Do the stationary equations cover every needed sign vector?

Use $c:[n]\to[n]$ for the direction labels and $2n$ coordinates, including unused slope slots. Each parallel pattern occurs, possibly many times. Let $H$ be the number of pair factors plus twice the number of triple factors of $h$, and set $D=2H+1$. Prescribe all crossing signs at a witness where $h\ne0$. Along positive radial scalings the signs persist by homogeneity. For sufficiently small $t>0$, the objective is proportional to

$$
 (D+1)t^{2H} h(x)^2-t^{2H+2}\sum_i x_i^{2H+2}\qquad (>0).
$$

As the norm tends to infinity the objective tends uniformly to minus infinity, by boundedness of $h$ and positivity of the even power sum on the unit sphere. A maximum on the closure of the prescribed sector therefore exists. At its boundary some crossing polynomial vanishes or $h=0$. The former also forces $h=0$, so every boundary value is nonpositive. Thus an interior maximum solves $x_i^D=\partial_i(h^2)$. Each unused slope slot simply gives $x_i^D=0$. For $H=0$ the same argument permits $x=0$. The sign constraints on all the $p_{ij}$ matter here. Prescribing only the sign of $h$ could lose a desired score.

## Can multiplicities or cancellations change the result?

The relations are monic with lower-degree tails. If a monomial allows reductions at two different coordinates, reserving and then replacing both indicated powers leads to the same polynomial in either order. Total-degree induction gives unique normal forms. Therefore the quotient has dimension $D^{2n}$, whether or not the ideal is radical. The [Hermite signature identity](../lean/HermiteSignature.lean) counts each distinct real character once. For example a real point of multiplicity $m$ contributes a form $m\,w(x)u^2$, whose signature depends only on the sign of $w(x)$. A nonreal conjugate pair contributes a multiple of $\operatorname{Re}(w(x)u^2)$ on a complex coordinate, with zero signature. Weighting by $h^2$ removes wall points even for the empty subset of edges. [MomentRoots](../lean/MomentRoots.lean), [MomentSamples](../lean/MomentSamples.lean) and [MomentTable](../lean/MomentTable.lean) connect these characters to evaluations at the desired points.

For signature calculations by Descartes' rule, zeros between nonzero coefficients require care. For consecutive nonzero exponents with gap $g$, the variations in $f(t)$ and $f(-t)$ sum to one for odd $g$ and at most two for even $g$. Both bounds are at most $g$. The total is bounded by degree minus order of vanishing at zero. For a real symmetric matrix all roots of its characteristic polynomial are real, so Descartes' lower bounds on the two variations already sum to that bound. Both are exact.

After the sign expansion the integer moment $P$ is a sum of even powers over a disjoint union of samples. Write $D_*=2(\binom n2+2\binom n3)+1$ and $\ell$ for binary length. There are at most $n^n D_*^{2n}<2^b$ samples with
$$
 b=n\ell(n)+1+2n\ell(D_*),\qquad U=1+n^2,\qquad q=2Ub.
$$
Repeated parallel patterns are included in this count. Each sample has score at most $U$. If the greatest score $M$ is positive, the first two binomial terms give $(M+1)^U\ge2M^U$. It follows that $M^q\le P<(M+1)^q$. If $M=0$, then $P=0$ and the same inequalities hold. The [threshold count](../lean/Moment.lean) thus recovers the greatest score, and [MomentSize](../lean/MomentSize.lean) proves the disjoint-union statement with these bounds.

## Is any real search hidden in the answer?

The arguments to `momentAnswer` are the parity offset, the finite edge sets of the direction maps and the coefficient-sign counts from [StationaryMatrix](../lean/StationaryMatrix.lean) and [StationaryInteger](../lean/StationaryInteger.lean). [ReductionTrace](../lean/ReductionTrace.lean) constructs each integer matrix entry by summing diagonal coefficients of reduced polynomials. The input consists of the integer partial derivatives of $h^2$ and the weight $h^2\prod_{e\in J}p_e$. Neither the sampled real solutions nor a hypothesis of realizability is an input.

[MomentSigns](../lean/MomentSigns.lean) computes the coefficient of a subset $J$ by toggling one edge at a time. It also proves the equivalent update by subset size. Although individual signed matrix terms can be negative, the outer sum equals a sum of even powers before `Int.toNat` is used. Thus conversion loses no information. [Attainment](../lean/Attainment.lean) proves that every sample gives an admissible score and every admissible score is dominated by one of the samples. Both implications are needed, since the perturbation need not preserve a smaller original score.

The Lean declaration is noncomputable. In particular [Reduction](../lean/Reduction.lean) uses choice for an eligible coordinate of a monomial. The choice ranges over a finite index set and the normal form is independent of the selection, so first eligible coordinate suffices for an implementation. The theorem certifies the finite expression mathematically. It provides no runtime guarantee or compiled evaluator.

## Scale checks

At $n=0$ the additional convention supplied by the theorem gives one component and imbalance one. With one line $h=1$, the only stationary point is the origin and the score is zero. For two lines, each of the four maps $c$ gives $h=v-u$ for two coordinates. The other coordinates vanish at a stationary point. The two equations give $v=-u$ and $u^3=4u$. Exactly $u=\pm2$ survive the wall filter. The two constant maps give score one each time and the two injective maps give score zero each time. Thus $P=4$ at $q=130$, and the output is one. [Reduced calculations through five lines](23-hermite.md) use different samples and can have different moments.

At $n=36$ the all-distinct case has $D=29\,821$, $q=3\,364\,418$ and matrix dimension $29\,821^{72}$, a 323-digit integer. The expression supplies no practical computation of that particular maximum, no classification of extremizers, and no evidence of priority over earlier work.

## Proof replay

The [18 axiom guards](../lean/Checks.lean) passed with exactly `propext`, `Classical.choice` and `Quot.sound`. The [verification script](../lean/verify.sh) exported the named declarations with their transitive dependencies. Lean’s kernel accepted the export in an empty environment. The additional checks by `nanoda_bin`, `con-ron`, `con-leche`, `lean4lean` and `leanchecker-paranoid` all passed. A second build with a fresh project build directory, using the same pinned dependency cache, produced a byte-identical export.

The file contained 410,823,434 bytes. Its SHA-256 digest in this run was `7dd01a0af6c929977e4efd9707c56f6455a5a7e0363a30cbe74e15ef91fb7171`. The [proof guide](../lean/README.md) gives replay commands.

Four AI reviewers checked the [draft](../exact.pdf) against the proof. The text now distinguishes the three direction labels in the triple product, explains why a new gap cannot have occurred earlier and specifies how to collect like terms in the optional acceleration. The declaration `arnold_1983_4` uses integer thresholds. The declaration `arnold_integer_root` gives the equivalent integer-root formula, with nonnegativity of the signed sum proved separately. The optional algorithm and its operation count, the Python calculations and the [earlier numerical results](../paper.pdf) lie outside the theorem. These checks establish neither priority nor independent human review.
