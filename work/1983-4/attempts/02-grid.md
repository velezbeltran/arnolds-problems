[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Computer-assisted obstructions for tangent grids

## Can the short integer witnesses serve as seeds?

For $n=22,26,28$ let $m=n-2$, and take the corresponding integer arrangement from [05-count.py](../experiments/05-count.py). My claim concerns every realization of **that same projective determinant sign pattern**, allowing permutation of labels, reversing any defining forms, and global orientation reversal. None admits two of its lines as axis and infinity with the remaining $m$ lines meeting the axis at

$$
 \tan(k\pi/m),\quad 0<|k|<m/2,
 \qquad -h_1,\ h_2,\qquad 0<h_1,h_2\le10^{-4}.
$$

In particular the witnesses cannot themselves start arbitrarily long iterations of [02-signed](02-signed.md) in that normalization. The first remaining issue is finding other projective types admitting the grid. A larger separation for a single step, or a different iteration, is also outside the claim.

### Necessary inequalities

Fix an ordered pair $H,W$ of arrangement lines as axis $y=0$ and infinity $z=0$. The other forms can be normalized to $x-b_i y-a_i z$ by simplicity. Write $\chi(i,j,k)$ for the sign of the determinant of the corresponding three original rows $(\text{slope},-1,\text{intercept})$ and $e_i=\chi(i,H,W)$ for $i$ outside the chosen pair. Up to independent reflections one must have

$$
\begin{aligned}
 \operatorname{sgn}(a_j-a_i)&=e_i e_j\chi(i,j,H),\\
 \operatorname{sgn}(b_i-b_j)&=e_i e_j\chi(i,j,W),\\
 \operatorname{sgn}\big[(a_j-a_k)b_i+(a_k-a_i)b_j+(a_i-a_j)b_k\big]
 &=e_i e_j e_k\chi(i,j,k).
\end{aligned}
$$

Indeed let $s$ denote the global orientation change and $r_i$ the row reorientations. Since the normalized determinant on $(i,H,W)$ is 1, $r_i=s r_H r_W e_i$. Thus the three right sides initially have additional factors $s r_H,s r_W,r_Hr_W$. Independent reflections of the $a$ and $b$ coordinates remove these factors, as the third is the product of the first two. Reflection of the intercept grid only exchanges the two permitted small magnitudes.

The first two rows fix the increasing intercept order and the decreasing $b$ order. Write $v_l>0$ for the consecutive gaps in the latter. The last display requires the negative determinant times its required sign to be strictly negative. Substitute $b_i=b_{\min}+\sum_{l\ge\mathrm{rank}(i)}v_l$ with ranks starting at zero. This gives an inequality $R\cdot v<0$. The row coefficients are zero or signed differences of two intercepts because the three coefficients of $b_i,b_j,b_k$ sum to zero.

### Integer verification

Run from the repository root with assertions enabled.

    python3 work/1983-4/experiments/02-grid.py

[02-grid.py](../experiments/02-grid.py) chooses a subset of triples, since any contradictory subset suffices. It uses all ordered pairs of axis and infinity. It approximates the intercepts by integers divided by $D=10^9$, using zero for both central entries. The positive tangents are certified separately by disjoint unit intervals on the scaled axis containing roots of $\operatorname{Im}(D+iX)^m$. The number of intervals exhausts the positive roots by degree after division by $X$ and substitution of $X^2$. Thus each scaled intercept has error at most $E=10^5$, accounting also for the allowed central displacement.

Let $R_j^*$ be the resulting integer rows for the approximate scaled intercepts. A floating simplex routine with a fixed random seed proposes nonnegative integer weights $w_j$. All that is used mathematically is the subsequent integer check

$$
 \min_l\sum_j w_j(R_j^*)_l>2E\sum_jw_j.
$$

The left side therefore stays strictly positive for the true scaled coefficients, since each coefficient changes by at most $2E$. The weighted inequality cannot hold with all $v_l>0$. The optimizer need never certify infeasibility or even reach an optimal solution.

I ran the script for all $462+650+756=1868$ ordered pairs. The smallest integer quotients of the left side by twice the total weight were respectively 2190588, 2196603, and 2980660, each above the required 100000. Different proposed weights would be equally sufficient if the integer checks succeed.

### The larger witnesses

For the same file's witnesses at $n=42,46$ the same exclusion holds with $0<h_1,h_2\le10^{-7}$. Here direct separation of the full rows is unnecessary. Instead we restrict to a subarrangement and change the chosen infinity while keeping $H$ as axis. The script checks all ordered pairs $H,W$ in the original problem, then derives a contradiction for each on this smaller set.

Use zero-based labels in the order of the integer data. At 42 keep all even labels. At 46 keep the even labels below 19 and the odd labels from 19 through 43. To this set add $H$ if absent and otherwise add label 1. No structural property of these choices is assumed.

On the projective axis write $a=-\cot\theta$, with $\theta$ modulo $\pi$. Then $W$ has angle zero. In intercept order the other labels have angles $j\pi/m$ for $j=1,\ldots,m-1$, with the middle angle $\pi/2$ repeated and those two entries displaced by at most $10^{-7}$ from it. For each test choose a retained anchor $x$ other than $H$ and the two middle entries. Replace infinity by $x$. The induced coordinate on $H$ can be taken to be

$$
 a'_i=-\cot(\theta_i-\theta_x).
$$

Indeed rotation in the two homogeneous coordinates on $H$ induces the stated map. Its denominator vanishes on $x\cap H$, so one may extend it to the plane with denominator the same multiple of the form of $x$ on $H$, adding a multiple of the form of $H$ to make the denominator vanish on the entire line $x$. Keeping the form of $H$ as the remaining coordinate gives an invertible transformation. Reapply the sign normalization to the restricted arrangement. The increasing order may reverse, in which case negate all the $a'_i$. Repeated nominal entries at the center do not affect that choice.

Replacing the angles by the nominal grid now introduces an error of at most $10^{-7}/0.04^2$ because all differences from the anchor stay at projective angular distance at least $\pi/44-10^{-7}$ from zero and their sine has absolute value above $0.04$. Rounding the nominal cotangents with the same polynomial test adds at most $1/D$. This total is below $E/D$. The same integer check therefore works, even when the original infinity is discarded from the smaller arrangement.

For each original pair it suffices that **one** retained anchor certifies a contradiction. The checks for the $1722$ and $2070$ ordered pairs respectively gave minimum quotient 2635849 and 1373097. No claim is made about other arrangements at those two sizes.

### Exhaustive data for perfect indices 20 and 22 and pentagonal index 24

**Stronger claim using external enumeration.** At $m=20$ and $m=22$ no perfect affine seed for [02-signed](02-signed.md) has the required noncentral intercepts with $0<h_1,h_2\le10^{-3}$. At $m=24$ the same exclusion holds for the projective types with one black pentagon and all other black faces triangular. It does **not** cover the two-quadrilateral types, which include examples from the repeated index-six construction. This statement uses the coverage of the published projective class lists, which I have not independently re-enumerated. The calculation below is a direct certificate for every entry. It concerns the normalization needed for arbitrarily small central intercepts. For larger intercepts see the final section. This computation does not exclude a general aligned construction at $N=42,46$.

[Parpalak and Utkin, §7 p. 10](https://arxiv.org/pdf/2604.22035v1) already report negative results from a linear feasibility search, describing the evidence there as strong. The purpose of the present check is to exhibit a **uniform separation bound** allowing both intercepts to vary independently, with integer verification. At these indices the desired seed signed excess forces all majority faces on projective closure to be triangles by the edge count. Removing a line of that arrangement as infinity gives a perfect arrangement of $m+1$ lines. In particular every bounded segment borders a bounded majority triangle. This is the class enumerated in [Parpalak and Utkin, §§2.3–2.4, §7.2 Table 1, p. 32](https://arxiv.org/pdf/2607.29236v1), with 18 and 112 projective classes respectively. For $m=24$ I use the single-pentagon part of the classification in the same table, covering 2324 classes.

I used the authors' [21-wire data](https://github.com/parpalak/pseudoline-algorithms/blob/e80f7a2/data/exhaustive/21.uniq-p.txt), [23-wire data](https://github.com/parpalak/pseudoline-algorithms/blob/e80f7a2/data/exhaustive/23.uniq-p.txt) and [25-wire data](https://github.com/parpalak/pseudoline-algorithms/blob/e80f7a2/data/exhaustive/25-b5.skip5.uniq-p.txt) at the commit cited in that paper. Their Git blob IDs are respectively `9d319d338a35404313d4cd10197a7a4cf53c911b`, `5b212a87584ac1c7bbe8aa80f20c301db68e6d9d` and `3b6c12fa9547c940fb694521cbfd7796cc05002c`. The raw files are external inputs. To reproduce the check place those three text files in a private directory and run [02-gridwords.cpp](../experiments/02-gridwords.cpp) there using the commands at its head with the appropriate source path.

For each word orient wire rows as $y-p_i x-q_i z$ in increasing vertical order on the left, so $p_i>p_j$ for $i<j$. Adjoin $z=0$ as last row. The determinant of rows $i,j$ and infinity is negative. For $i<j<k$ the determinant on those three is positive precisely when wire $k$ lies above the crossing of $i,j$, by dividing the determinant by the negative two-row minor. Hence the word determines every sign by simple swaps. This rule uses only crossing orders. Indeed a projective equivalence transporting the chosen infinity transports the affine arrangement, and a vertical cut just before each crossing identifies the side occupied by every other wire. Equivalently signs are determined by the oriented half-planes and the cyclic order of directions at infinity. Reversals of orientation or of individual forms are absorbed by the earlier normalization.

The checker uses $D=10^6$ with $E=1000$. The small table of rounded positive tangents in the program can be verified with this separate Python calculation.

~~~python
from math import comb
for m, u in [(20,[158384,324920,509525,726543,1000000,1376382,
                  1962611,3077684,6313752]),
             (22,[143778,293626,456685,642661,866505,1154062,
                  1556030,2189695,3405687,6955153]),
             (24,[131652,267949,414214,577350,767327,1000000,
                  1303225,1732051,2414214,3732051,7595754])]:
    def P(x):
        return sum((-1)**(j//2)*comb(m,j)*x**j*10**(6*(m-j))
                   for j in range(1,m,2))
    assert all(P(b-1)*P(b+1)<0 for b in u)
~~~

The same inequality test as above uses at most 23 nonzero weights of size at most $10^9$ with row entries strictly below $16\cdot10^6$ in absolute value. The signed accumulations fit in 64 bits. The program accepts only if the minimum quotient is at least 1001. I obtained the following lines, giving projective line count, number of classes, number of ordered axis choices across the classes, and minimum quotient.

~~~
22 18 8316 2190
24 112 61824 1348
26 2324 1510600 1057
~~~

Thus all 1580740 choices are ruled out. The result also tolerates noncentral intercept perturbations up to $0.000999$ because the scaled rounding error is below one, provided the same ordering is used.

For the precise iteration convention of [02-signed](02-signed.md), the central pair and the old axis remain fixed and the current index doubles. A fourth step would start at index $8m$ with $h<1/(80m)<0.001$ in these cases, impossible for any of the excluded initial types. For the less restrictive $h<1/q$ at current index $q$ in BBL Proposition 3.1, the same argument excludes a seventh step. This does not constrain schemes that renormalize the axis or choose a different central pair between steps.

### Removing the small-center assumption at indices 20 and 22

For $m=20,22$ we can go further. Leave the $m-2$ noncentral grid intercepts exactly as specified, and put the remaining two **anywhere in the whole gap**
$$
 -\tan(\pi/m)<a_-<a_+<\tan(\pi/m).
$$
They may even be on the same side of zero. There is no perfect seed on either list. Equivalently, in a projective coordinate on the chosen axis one cannot obtain the full set of $m$ equally spaced projective directions with a single direction replaced by two positions within its neighboring gap. Here the $m$ directions before replacement include the direction represented by the chosen infinity.

This stronger result follows from the additional box test in [02-gridwords.cpp](../experiments/02-gridwords.cpp). In units scaled by $D=10^6$ put $B=u_1+1$ using the first rounded positive intercept. The square $[-B,B]^2$ covers all candidate central pairs. For each ordered choice of axis and infinity, retain the determinant rows at central values zero and their two exact integer derivatives in the variable central intercepts. This is an affine dependence since the triple determinant is linear in the intercept column. In each box propose multipliers using the midpoint. The weighted sum in each gap coordinate has the form $C+U a_-D+V a_+D$, with integer coefficients. Its minimum over the box $[x,y]\times[z,w]$ in scaled units is exactly
$$
 C+\min(Ux,Uy)+\min(Vz,Vw).
$$
Each derivative of a row entry has absolute value at most one. The two correction terms together thus add at most $2B$ times the total weight in absolute value, still well within signed 64-bit range. For the normalized lower quotient one only needs to exceed 1 because the only remaining error is rounding the noncentral intercepts. The certificate requires the floored quotient to reach 2. If it fails, the algorithm bisects a longest side and certifies both children. A box with $x\ge w$ contains no increasingly ordered central pair and may be dropped. Reaching the recursion limit without a certificate is a failure.

The additional output reports tested boxes (including internal nodes) and minimum accepted quotient. For 21 and 23 wires respectively the runs gave

~~~
boxes 104206 2
boxes 488171 2
~~~

In particular, even the starting intercept requirement of [Bartholdi, Blanc and Loisel, Proposition 3.1](https://access.archive-ouverte.unige.ch/access/metadata/8c243162-2bbb-4c6f-a4db-ce49da802e9f/download) is impossible at these two perfect sizes. This concerns the literal input coordinates of that proposition. It does not preclude the 41- and 45-line examples reported by [Parpalak and Utkin, Appendix B](https://arxiv.org/pdf/2604.22035v1), where one realizes the enlarged arrangement by other coordinates. I have not tested the whole-gap assertion for the 25-wire pentagon list.

### The 27-wire seed behind the new 54 construction

The same obstruction applies at index 26 to the projective class `P27-1xlxif1e1n6zb`, row 47489 of [Parpalak's compressed 27-wire data](https://raw.githubusercontent.com/parpalak/pseudoline-algorithms/master/data/exhaustive/27.uniq-p.txt.zst), used in the search for 54 in [05-census](05-census.md). The uncompressed data have SHA-256 `165ff721249b06b2d941cbb6ebd1598810861a75785a25de42d94dde2c498a1b`. The compressed file has Git blob ID `9adb572e8d4fe6005207c508df01b0cc3e375e2c`. The input is external.

As in the smaller tests, the polynomial check above passes with

    m = 26
    u = [121422,246478,379250,524840,690250,885923,1128767,
         1448750,1905341,2636783,4057159,8235741]

The row coefficients are below $17\cdot10^6$ in magnitude and at most 25 multipliers of at most $10^9$ occur. Recompile [02-gridwords.cpp](../experiments/02-gridwords.cpp) as above. At this index it tests a minimum quotient of 11. The sample option checks the supplied rows without requiring the archive size.

    zstdcat 27.uniq-p.txt.zst | sed -n '47489p' | ./gridwords --sample
    sample 28 1 756 1730

For that row all 756 ordered choices are impossible even for central displacements of up to $0.001729$, with the noncentral grid fixed. This rules out using that seed type directly with the exact tangent grid. It does not obstruct flexible interlacing or unrelated constructions at 106.

### Checking the full published 27-wire input

For a complete run on the same data use [02-grid27.cpp](../experiments/02-grid27.cpp), with assertions enabled. The implementation specializes the checker to $n=28$, stores cyclic orders and reuses proven contradictions. The direct checker [02-gridwords.cpp](../experiments/02-gridwords.cpp) also accepts the complete input without the sample option. The specializations are unnecessary for checking individual rows.

    c++ -std=c++17 -O3 02-grid27.cpp -o grid27
    zstdcat 27.uniq-p.txt.zst | ./grid27

Each cached test has the same ordered choice of $H,W$. Index the other labels by their positions in increasing intercept order. These positions give the *same approximate intercepts* in any other test. Retain the triples used with strictly positive weight, the required sign of each, and the relative order of their union of labels by decreasing $b$. If those data agree in another test, the original positive weights still give the contradiction. Indeed one can restrict the weighted expression to the active labels and express it in their consecutive decreasing-order gaps. Each coefficient there equals any coefficient between those labels in the original test, since no inactive label has a nonzero coefficient before passing to gaps. Thus every active gap has the same positive lower bound for all allowed perturbations. The other labels may subdivide those gaps, or be placed beyond the two extremes. No contradiction requires a positive lower bound on gaps involving only labels beyond the extremes. This permits skipping a new search without relying on the floating optimizer.

For fixed $H$, changing the reference $W$ just cyclically rotates the intercept order on $H$. Indeed in a chart with one reference at infinity, the sign multiplier $e_i$ for a new reference changes by opposite factors on its two sides. The comparison therefore reverses just for pairs separated by the new reference, placing the previous reference between the two blocks. Interchanging $H,W$ gives the other order by the same rule since reversing both $e$ factors preserves their product. The cyclic lists exist even for the abstract wire diagrams. On restricting to any three wires, the two possible reduced words give exactly the two possible orders of the other crossings on a given wire, with the sign specified by the determinant convention above.

The single-core run completed in 84 minutes. It reported

    28 56646 42824376 675

Of 42,824,376 ordered choices, 2,326,514 reused an existing certificate. Each reuse inherits the lower quotient of a directly checked one. I have specialized the published run instructions and program to reject other input sizes. The acceptance arithmetic is unchanged. The separate uncached check of row 47489 above gives a direct check on that projective type. No full second run was done.

Consequently none of the 56,646 rows in this archive can realize the prescribed grid with central displacements $0<h_1,h_2\le0.000674$. Noncentral displacements up to $0.000673$ from the given grid are likewise allowed because scaled rounding costs less than one unit. In [02-signed](02-signed.md) with unchanged central pair and axis, a fourth step would require $h<1/(80\cdot26)<0.000674$. Thus no such chain starts at a listed type. This statement concerns the supplied enumeration as a finite input. Extending it to all perfect 27-wire types depends on the completeness of the external classification. The grid obstruction does not rule out two doublings to 106 with a larger central separation or the angular perturbations used by other constructions.
