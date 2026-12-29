# [1983-4](../../../catalog/1983/1983-4.json) · Independent audit, 2026-12-29 UTC

**Candidate partial theorem under review.** I checked the distinct real affine line model against the English scan pp. 50, 423. No general position restriction appears there. I read the [draft](../paper.tex) at SHA-256 `ec6856b4ec5aba5baae3c39067c7f6a9544a9e0fe1efe6e4de24fb73ff57caa1` for the bounds and twelve-line result, then `1c6f4c73fe02d0d723bad54983e9e885b875516baf20a9c0055bd4f64576070a` for the direct signed doubling proof. The latter still announced a seed check to be inserted. I give an independent one below. The open issue beyond this review is determining the maximum at the other sizes. This audit does not establish novelty or verify the full bibliography.

## Attempts to break the upper bound

* A finite pencil has $2n$ alternating regions, and all parallel lines give $n+1$ alternating strips. The projective polygon argument cannot be applied to either. For every other arrangement, the homogeneous forms have rank three. In a closed chamber their signed sum is strictly positive away from the origin. Its level-one section is bounded by compactness on the unit sphere, so every chamber has degree at least three, including near-pencil configurations. The same section makes its intersection with the line at infinity connected, even if one or both ends are multiple vertices. A tangency touching only a boundary vertex contributes no split.
* In the affine chart every unbounded face closure has a pointed recession cone. Its two boundary rays meet a circle containing all finite vertices once each, including the case of parallel rays. Thus the $2n$ outer arcs represent distinct regions. The degree estimate counts only bounded edges of bounded black regions, with no repeated edge. Finite multiplicity $m$ contributes $m-1$ to the insertion count and $m$ to the sum of finite line-vertex incidences. Independent substitution into $3(2B-F)$ gives the affine defect $2D_a$ and exactly $q(m)=\binom m2+m-3$ per finite vertex.
* Projective incidence similarly gives $2D_p$ with the same defect function at infinity. The cyclic interval signs switch at precisely the odd direction sizes by restricting the product to infinity. The average of the two neighboring signs is zero at each switch. This remains valid if every direction has even size. Combining with weights $3/4,1/4$ gives slack at least three for any triple vertex, including one at infinity. Since integer rounding of $3\Delta$ loses strictly less than three, degeneracies of higher degree cannot realize the bound. The cap assumes neither generic perturbability of a wiring nor simplicity before this step.
* In the odd residual case $n\equiv1\pmod6$, a single parallel pair splits by rotating one member about a point away from all existing vertices. In a fixed generic sweep the old vertex ranks persist. For the remote new crossing the counts of other lines below it in the two choices sum to $n-2$, so the resulting colors are opposite. The favored choice would beat the simple ceiling if the original did.

## An independent finite exclusion at twelve

Deleting one line from a putative simple projective arrangement with all black cells triangular gives an eleven-line sweep whose black gaps are the even ranks after optional vertical reflection. A triangle incident with the deleted line must use an edge on it since at a simple crossing the line is a boundary of every incident sector. The resulting wedges force each interior even rank to alternate its own swap with a neighbor, beginning and ending with its own swap. The bottom rank forces exactly one swap at position one.

I tested these rules **without** commuting swaps or forcing early execution. The following Python recurrence produced respectively 4, 26, 4937 and 132196 distinct states at 3, 5, 9 and 11 lines, summed over all layers. The terminal layers contained respectively 1, 1, 1 and 0 accepted states. A state remembers in $R$ exactly the even positions whose last relevant swap was their own. The inversion count equals the layer number, so no path can terminate later than the last layer.

```python
for n in [3,5,9,11]:
    E = set(range(2,n,2))
    layer = {(tuple(range(1,n+1)), frozenset(), False)}
    states = 1
    for _ in range(n*(n-1)//2):
        nxt = set()
        for p,R,u in layer:
            for i in range(1,n):
                if p[i-1]>p[i] or (u and i==1):
                    continue
                if i in E:
                    if i in R:
                        continue
                    M = R | {i}
                else:
                    C = E & {i-1,i+1}
                    if not C <= R:
                        continue
                    M = R-C
                nxt.add((p[:i-1]+(p[i],p[i-1])+p[i+1:], M, u or i==1))
        layer = nxt
        states += len(nxt)
    print(n,states,sum(R==E and u for _,R,u in layer))
```

## Direct doubling argument

An earlier intermediate text had the incorrect seed magnitude $m(m+1)/6-1$. It would give zero at index two. I reported it and verified the corrected $(m+1)(m+2)/6-1$ and the resulting recurrence in the second hash. I checked the actual vertical sweep there independently of the orientation-comparison route in the attempts directory.

The order of limits matters. Hold $h$ fixed, shrink $\lambda$, then shrink $\delta$. At fixed small $\lambda$ even the very distant new-pair crossings have finite coordinates, so the old factors there tend to the vertical ones. Along each old line all $m+1$ crossings with axis and new graphs have the other old factors of constant sign. The remaining product has alternating signs by ordering the roots of the $m+1$ increasing affine functions. The even number of other factors makes both end signs positive. This recovers the old single axis contribution without requiring the order of those heights.

For finite nonzero limiting abscissas, the change of slope times $x_*$ gives the asserted sign for regular steps. For aligned steps with like signs the common linear shift cancels, leaving $(c_i-c_j)\cos v/\cos u$ with $\cos v>0$. When $\cos u=0$, the equal initial slopes separate with positive difference for $i<j$ in both constructions. The distant crossing height tends to negative infinity, and the other $m-2$ new factors pick up an even number of sign reversals in switching homogeneous representatives. The factor $A$ is then positive. I recover $\omega$ per new pair including the central case. At a new axis crossing the other new factors have product sign $\omega\sigma_i(-1)^i$ and the old ones $-\sigma_i(-1)^i$, as needed. The intercepts interlace even at the two central positions because $h$ precedes the choice of perturbation.

For the new infinity line, the nonzero antipodal abscissas move inward, and the central one, if present, occurs when $m/2$ is odd. Both give old factor product sign $-1$ locally. On that line the two factors in each antipodal pair have opposite signs off their common hit, so the color on each side of every pair is indeed $\omega$. The degree-two hits give all the gain. Including the former infinity line among the new arrangement lines makes the pre-change projective coloring agree with the previous odd affine coloring in its original chart.

### Seed at index fourteen

The slopes match [Bartholdi, Blanc and Loisel, proof of Theorem 1.3, pp. 8–9](https://arxiv.org/pdf/0706.0723). In units $10^{-12}$ the six positive intercept centers in increasing order are
```
228243474390 481574618808 797473388882
1253960337663 2076521396572 4381286267535
```
I checked opposite signs at each center plus and minus one of the integer polynomial
$$
 P(X)=\sum_{j=1,3,\dots,13}(-1)^{(j-1)/2}\binom{14}{j}X^j(10^{12})^{13-j}.
$$
The roots correspond to real tangents since this is a positive multiple of the imaginary part of $(1+iX/10^{12})^{14}$. The six disjoint positive intervals, their negatives and zero exhaust the degree-13 cap. Append two zero centers for $-h,h$, with $0<h<10^{-12}$. For each pair of centers $A_i,A_j$ with corresponding exact reciprocal slopes $b_i,b_j$ put $y=(A_j-A_i)/(b_i-b_j)$ and $z_k=A_i-A_k+(b_i-b_k)y$. With rational arithmetic I obtained
$$
 \min_{i<j,\ k\ne i,j}\frac{|z_k|}{4+4|(b_i-b_k)/(b_i-b_j)|}>137245284.
$$
The denominator bounds propagated errors even for a uniform radius of two. The sign of $y$ is unchanged except that the central pair has positive true height. Summing $-\operatorname{sgn}(y\prod_{k\ne i,j}z_k)$ with that convention gives 26 positive and 65 negative terms, hence $-39$ by the tilted horizontal sweep.

## Independent straight-line witness counts

I used only the coordinates in [05-count.py](../experiments/05-count.py) (SHA-256 prefix `671966dc3c86`) and the coordinate generator in [12-doubling.py](../experiments/12-doubling.py) (`5904439855fe`). For integral coefficients $(a_i,b_i,c_i)$ of each line, select the least nonnegative integer $t$ with every $a_i+b_it\ne0$. For each pair take its cross product $(X,Y,Z)$, checking it is nonzero and that exactly two lines vanish on it. When $Z\ne0$, add one region to rank
$$
 1+\#\{i:(a_iX+b_iY+c_iZ)(a_i+b_it)Z>0\}.
$$
This is the rank in a sweep along fibers directed by $(1,t)$. Start with one region in each rank zero through $n$. The two rank parities give the following independently recomputed counts.

| Lines | Parallel pairs | Even | Odd | Absolute difference |
|---:|---:|---:|---:|---:|
|12|4|49|26|23|
|22|5|84|165|81|
|6|1|8|13|5|
|10|2|19|35|16|
|18|4|111|57|54|
|30|7|305|154|151|
|34|8|391|197|194|
|58|14|567|1131|564|
|66|16|1463|733|730|
|114|28|4351|2177|2174|

These finite checks concern the specified rational witnesses. The infinite families depend on the direct signed argument above.

I subsequently checked the inserted seed paragraph at SHA-256 `7f3c5bdd62b5f16f0698234befaf9095c523245ad70191a6c4fdfb239749b2f3`. Its coarser brackets contain the intervals above, its $8/D$ error covers both differences, and the product of $U$ with $d$ has the required sign. The special $i=12$ condition in increasing pairs occurs only for the central pair. I found no remaining discrepancy in that check.

At SHA-256 `f99d160ca9cb9979ccd172ab38d654b627c6830b302d00e2ddc2ccebefe1a730` I extracted just the new finite witness dictionary and used the independent fiber test with coefficients $(a,b,-c)$. All nine rows matched, including 42 with 10 pairs and counts 595, 299, and 46 with 11 pairs and counts 713, 358. This also explicitly rules out triple parallel families for these inputs by testing the third-line evaluations when $Z=0$.

## Supplementary audit of the general recursion

**29 December 2026 UTC.** I checked the enlarged candidate at SHA-256
`12a252319ea42b74d3ca5d215a3023fe1cac481ad4811f83c53c128a7a03578f`,
§§3.1–3.3 and their dependencies on the signed sweep and the affine/projective conversion. This is a mathematical audit, independent of finite witness searches. The statements checked are lower bounds.

* In the prescribed grid, moving row zero to infinity changes the old affine sweep into one on an odd number of factors. For odd old size include the homogenizing factor. For even old size the original intervals at infinity alternate, so the signed total is unchanged. The shear used to remove a zero slope keeps all abscissas on the axis. Changing back from the new graph factors really does cost one minus sign per graph since each denominator is positive.
* At a new pair the sign of each residual graph factor is the sign of $Y(x_k-x_i)(x_k-x_j)$. For $s=i+j$ the old count to the left is $s-1-r\mathbf1_{s>r}$. For the first version, reduction of the angle numerator by $n-d$ on the upper branch leaves an offset $2r-n+d$ strictly between zero and two. At the replaced endpoints, odd size and $s=r$ give exactly the last old abscissa before the rightward displacement. Even size with $j=r$ gives limit $x_i$ strictly in the gap. Thus $\varepsilon$ must be fixed before shrinking $u$. The height sign reversal contributes the same parity as subtracting $r$ in the gap count, so the sweep gives $(-1)^r$ for every new pair. Along any fixed old line the new factors are strictly increasing in height. For odd $r$ their residual alternating sum is the former axis contribution, and for even $r$ it vanishes. These checks include $r=2$.
* For §3.3 the new graph slopes are all distinct because no column is infinite. At $X_{i+j}$ the residual graph sign is $(-1)^{j-i-1}$, since $q-2$ is even. At an exceptional column the old pair has opposite slope signs, so its vertical product reverses its horizontal sign. This gives old product $-\tau$ there at nonzero new heights, exactly the needed odd-column value. Coincident limiting heights on an old vertical at that column separate along the actual old line for positive sufficiently small scale: the old line is nonvertical and meets the exceptional vertical only at height zero, whereas every new pair crossing there has nonzero height. The other new crossings avoid all old hits. Mixed terms alternate on each side of zero and cancel since $4\mid q$. Old vertices on the transversal keep their terms by antipodality. The even initial sweep contribution is preserved by adjoining an even number of monic graph factors. Consequently every new pair earns $\tau$, including when $q=2$ and there is no exceptional column.
* In the seed application the displacements $2k\pi/(mq)-\gamma$ place the old grid values in gaps $k$ through $m/2$ and $k+1$ thereafter. The missing gap $m/2+1$ contains the pivot; the two near-zero intercepts fill the outer gaps. Choosing a reference axis hit away from all others allows a strict small tilt. The resulting affine gain is $q/2$ over the projective sum.
* In the iterative corollary, $s-1<s-2+2w<s$ yields all strict new signs before moving the even directions. On the original infinity each short interval between an odd hit and the next even one has an even number of remaining negative factors, including the wrap interval. In the first step $q=2t$ the new product reverses the interval colors. Subsequently it preserves them and all old doubles have positive neighbors. Use the same chart throughout, with positive rescaling of heights, to retain opposite slope signs. Spacing after the last step is $2\pi/n$, so the prescribed initial angular tolerance suffices at every intermediate step. The only single hits left are the original $2t$. Thus the interval correction is $(n-2t)/2$, as stated. The base $t=1$ uses two lines of zero signed excess and also gives the claimed result.
