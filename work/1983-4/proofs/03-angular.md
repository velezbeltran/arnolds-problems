[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Computer-assisted candidate proof

## A restriction from rotations

Among arrangements of 28 distinct affine straight lines invariant under rotation by $2\pi/7$, the largest checkerboard difference is **120**. This includes arrangements with parallels or multiple crossings. I also obtain an obstruction for every rotation order $p\ge7$ with at most four orbits of lines. The unrestricted maximum at 28 is **132**, attained by the [integer witness](../attempts/05-census.md#larger-certificates), whose 266 and 134 counts I independently checked by an integer sweep. Sevenfold rotation therefore costs exactly 12 at this size. The first missing step in this approach for larger symmetry classes is extending the angular obstruction to more than four orbits. It does not determine the unrestricted maximum in general.

The segment count and combined bound are antecedents in S. Belev, R. Parpalak and D. Utkin, [Задача Арнольда](https://parpalak.com/download/arnold.pdf), §§5.2, 8.2, pp. 16–17, 40. Their table p. 36 does not impose symmetry. See also [the companion count](../attempts/03-projective.md). The angular sweep and the witness below are my calculations. I make no priority claim.

### Lemma on expanding circles

Let $n=hp$, $1\le h\le4$, $p\ge7$. Suppose there are $h$ orbits under rotation by $2\pi/p$ about the origin, no line through the origin, only simple finite crossings, and at most two lines per direction. For **either** choice of black, some black face away from the origin is a bounded polygon of at least four sides or an unbounded face with at least three finite corners. In the special case $h=4,p=7$ with all directions paired, white center and black in every generic direction at infinity, there must still be such a face after allowing one orbit of bounded black quadrilaterals.

Here a face away from the origin means any face other than the central one. Each such face has orbit size p, since a convex open set invariant by a nontrivial rotation contains the average of an orbit, the origin. Rotation preserves the colors by fixing the central face.

**Motion.** Orient the unit normal of each line to give it a positive offset $r$. There is one offset per orbit. Small independent perturbations of the offsets preserve the simple affine arrangement, including parallel orders, by the strict inequalities between all distinct crossings on each line. Take the offsets distinct, increasing in orbit index $i=0,\ldots,h-1$. Also avoid a vertex at the perpendicular foot of a line. For two lines of one orbit such a coincidence is impossible, and for lines of different orbits it imposes a nontrivial linear equation on the offsets. One may avoid ties between a birth radius and a vertex radius for the same reason, or by varying the independent offsets. Vertex radii within an orbit are of course identical.

Use angular units $2\pi/p$ on the expanding circle of radius R. Each orbit appears at $R=r_i$ and then has two branches of angular positions
$$
 \phi_i+l\ \pm\ \frac{p}{2\pi}\arccos(r_i/R),\qquad l\in\mathbb Z,
$$
where $0\le\phi_i<1$ is its normal angle modulo a unit. Label the minus and plus branches $2i,2i+1$. Their derivatives are ordered exactly as the integers $-(i+1),i+1$, since $r/\sqrt{R^2-r^2}$ is strictly increasing in r. Thus two lifted branches can cross only with the faster on the left, and their final order must agree with their order just after the swap. When the limiting positions coincide, use the reverse velocity order for the final order, as follows by monotonicity of their difference.

For like signs the final positions compare by lift l and then by the weak order of the phases $\phi_i$. For the first assertion of the lemma we omit the final comparison for opposite signs. This enlarges the search. There are 75 weak orders on four phases, obtained by using ranks from 0 to 3 without skipping an intermediate rank. This also covers all prefixes of fewer than four phases.

For the special case all directions are paired. Since 7 is odd, two orbits giving the same directions have phases equal or differing by $1/2$ modulo one. With positive offsets, the first case puts the origin outside all their parallel strips, the second inside all seven. The product of the line forms with positive offsets has positive sign at infinity (each pair contributes its product of leading terms) if both pairs are oriented alike, and changes sign for each pair of orbits with opposite normals, since there are seven matched lines. At the origin its sign is positive. Opposite colors therefore require exactly one matched pair of orbits with opposite normals. After rotation the phases are $0,0,u,u+1/2$ with $0<u<1/2$. This gives twelve assignments to the labelled orbits. All final comparisons, including opposite signs, are the same as at $u=1/4$, since the relative shift of plus against minus is $7/2$. These are the phase lists in mode QUAD.

**States.** Keep one angular period of the infinite ordered list, starting at label 0 with lift 0. Increment all lifts by one in the next period. For each gap record white or the orbit of its black face. A black face can appear in several gaps. Keep its accumulated number of finite corners per face, counting the central face instead by vertex orbits. Names of active face orbits carry no information beyond equality and the special name of the center.

After the first orbit appears the list is minus, plus, both with lift zero. Its middle gap is opposite in color to the center and the other gap has the central color. No corner has been seen. Starting at depth zero here, use these rules.

* For a birth, insert minus then plus with a common integer lift t in any gap, keeping the old face on either side and giving the new opposite face zero corners. For each old plus branch take its last copy before the insertion. The new plus is faster and must finish to its right. For each old minus branch take its first copy after insertion. The new minus must finish to its left. The two comparisons for the first orbit bound t in a finite integer interval. In QUAD mode both comparisons also apply to the other signs, since the new plus and minus have the largest and smallest velocities.
* At a crossing swap adjacent lifted branches subject to the two velocity and final-order tests above. If the intervening gap is white, add a corner to each neighboring black face, twice if the same orbit occurs on both sides. If the gap is black, add one corner to its old face and replace the gap by a fresh black face with one corner. If the old face has lost its last gap it must have had at least two corners before the swap, except for the center.
* A noncentral black face still present after a step can have at most two corners so far, under the negation of the first assertion. A bounded triangle cannot extend past its farthest vertex and the allowed unbounded faces have at most two corners. In QUAD mode allow exactly one extra increment from two to three while active, at most once over the entire path. The center has at most h vertex orbits since it has at most hp sides. It needs no further test.

These local updates follow by examining the two crossing arcs. The newly appearing middle face has a local minimum of radius at the crossing, hence a global minimum by convexity. A face losing its last gap has ended, since its radii form an interval. Every active noncentral face orbit has one gap per period for each active arc per face, by rotational freeness. Distinct simultaneous vertex orbits occupy disjoint angular neighborhoods, so their swaps may be taken in sequence. A face still to lose a last arc in another simultaneous event has a corner still to come. The active corner bounds therefore apply also between such events.

**Finite check.** The [C++17 verifier](../experiments/03-angular.cpp) implements this recursion. The state key includes depth and the entire period with canonically renamed faces, including the flag for a used extra corner. Equal keys have the same successors. A wraparound swap shifts the copy moved past the boundary by one lift, then rebases at branch zero. The function `finish` uses integer keys spaced by 10 to break ties by velocities in $[-4,4]$. Reaching depth 50 in either ordinary search or 55 in QUAD mode exits with an error. Thus finiteness does not assume an unproved bound on the lifts or a successful outcome.

From the repository root, compile and run

```sh
c++ -std=c++17 -O2 work/1983-4/experiments/03-angular.cpp -o /tmp/angular03
/tmp/angular03
```

The output for white center, black center and QUAD respectively is

```
75 phase lists, 987403 states. Maximum depths 2 10 27 49
75 phase lists, 285592 states. Maximum depths 1 8 20 37
12 phase lists, 714108 states. Maximum depths 3 14 29 53
```

The columns give maximum depth at one through four active orbits. Each finite vertex orbit contributes one swap. There are at least $(\binom{hp}{2}-hp/2)/p$ such orbits, since finite vertices are simple, noncentral and at most $hp/2$ pairs are parallel. Adding the $h-1$ later births gives depth at least $ph^2/2-1$. At $p=7$ this is $2.5,13,30.5,55$ respectively, above the first two rows in every column. In QUAD mode 55 is above 53. This proves the lemma subject to the finite check.

### Consequences for the difference

For simple finite crossings and k parallel pairs as the only repetitions of direction, put $C=\binom n2$ and
$$
 D_a=\sum_{\text{bounded black}}(\#\text{corners}-3)
   +\sum_{\text{unbounded black}}(\#\text{corners}-1).
$$
There are $n$ unbounded black faces, seen on a large circle, and every finite crossing gives two black corners. Thus $3\Delta=C+n-3-k-2D_a$ by Euler. The lemma implies $D_a\ge p$, since the offending face has p distinct rotations. For even n the projective count also gives $3\Delta\le C-3+3k$. Weighting these bounds by $3/4$ and $1/4$ gives
$$
 \Delta\le C/3-1+n/4-p/2.
$$

Now specialize to 28 lines with sevenfold symmetry. Here $C=378$ and the general upper bound is 132. A projective pencil gives at most one. For other arrangements the [projective identity](../attempts/03-projective.md) implies
$$
 \Delta\le132-\tfrac13\sum_v(\binom{r_v}{2}+r_v-3)
$$
over projective vertices of multiplicity $r_v$. If a line passes through the origin, at least seven do, costing at least $25/3$. All affine faces then have full orbits and rotation preserves colors (it has odd order). Hence $\Delta$ is divisible by seven and at most 119.

Otherwise there are four free line orbits. Any higher multiplicity occurs in sevens even at infinity. Two orbits of triple points or any higher multiplicity give $\Delta\le118$. One orbit of triples gives at most 125. Since $\Delta\equiv\pm1\pmod7$ by the unique central face, a value above 120 then requires 125. At infinity the seven triple hits give $s\ge7$ in (1) of the companion count, excluding equality. For finite triples perturb the offsets, keeping the normals and rotational symmetry. At each triple some orbit occurs just once since three tangents to one circle cannot concur. Moving that entire orbit slightly resolves all seven triples, adding one small triangular region at each. The two directions of motion give opposite colors to the new triangle, by the local product of the three forms. All seven additions agree by rotation and all older colors persist, with no other change for sufficiently small motion. Choosing the favorable direction would produce 132 with simple crossings, excluded below.

With only pairs at infinity and simple crossings in the plane, $k=0,7,14$. For $k=0$ the projective bound is 125. Equality would give all black projective faces triangular, so every affine black face would satisfy the ordinary sweep limits, since cutting a triangle by a line leaves at most two finite corners on each unbounded piece. This contradicts the lemma. For $k=7$, $D_a\ge7$ gives $3\Delta\le382$. The difference is even since the number of faces is 400. Combined with the residue modulo seven this gives at most 120.

For $k=14$, $D_a\ge7$ gives $3\Delta\le375$, so only 125 needs exclusion. The center is then white by the residue. All generic directions at infinity are black, since a constant white color there would subtract 14 from the projective difference of at most 125. Equality requires $D_a=7$. The ordinary sweep forces a full orbit of bounded black quadrilaterals or unbounded faces with at least three corners. The latter would cost at least 14. Thus there is only one quadrilateral orbit and every other black face is a triangle or a wedge. QUAD excludes this. This completes the upper bound.

### Witness

Take the seven rotations of each of the four lines
$$
 X+ s uY=w,\qquad s=\sin(2\pi/7),\qquad
 10^4(u,w)=(2642,-59),(0,10000),(0,-9315),(-2228,-422).
$$
For an exact check write a normal as $(A,sB)$ and change variables to $x=X,y=sY$. Rotation updates $(A,B)$ to $(cA-(1-c^2)B,A+cB)$ with $c=\cos(2\pi/7)$. This c is the unique root above $1/2$ of $8c^3+4c^2-4c-1$, by the seventh roots of unity identity and monotonicity. The [Python verifier](../experiments/03-seven.py) brackets this root by rational endpoints and uses interval arithmetic for every sign. Run

```sh
python3 work/1983-4/experiments/03-seven.py
```

The seven prescribed pairs are parallel by construction. The script verifies all remaining determinants are nonzero, including those testing every third line at every finite intersection. Sweeping by y starts with 15 and 14 gaps of the two parities. Each crossing adds the region at the gap with index one plus the number of lines strictly below it in x order. Simultaneous crossings at distinct x have disjoint gaps. The result is `[140, 260] 120`, attaining the upper bound.
