# [1983-5](../../../catalog/1983/1983-5.json) · Necessary separation tests for 41 maxima

29 December 2026. These are restrictions on a hypothetical example, not an exclusion of 41. Work with the **negative** $F$ of a quartic with 41 strict maxima in four variables. One can first perturb to simple critical points and smooth projective top as in the paper. The 81 affine critical points then consist of 41 minima and 40 index-one saddles. The argument before the final applications only uses the real complete intersection and determinant signs.

## Statement

Label the minima $+$ and saddles $-$. The following hold.

* Any strict affine linear threshold on the critical points (no point on the threshold) makes at least **31** label errors, in either orientation. Hence the number of minima minus saddles in any open half-space avoiding critical points on its boundary belongs to $[-9,10]$.
* Any strict cubic threshold makes at least **15** errors, including a test by a quadratic or lower-degree polynomial. One may include an arbitrary multiple of $F$ in the score. Thus the signed excess above a regular value of such a score belongs to $[-25,26]$. In particular at most 26 sublevel components coexist at any regular height in the putative 41 case: each minimum creates one and each saddle must merge two.
* For every $a\in\mathbb R^4$, there are at least **15** saddles $x$ satisfying
$$
          (x-a)^T D^2F(x)(x-a)>0 .
$$
Moreover these saddles cannot all lie on any proper quadric, including degenerate quadrics. At a critical center $a$ they are outer radial stationary points on their respective rays, since the positive quartic radial leading term leaves a quadratic after division of the radial derivative by the radius.
* With fivefold symmetry and $a$ the unique fixed point, this forces at least three saddle orbits on the outer radial branch. More generally no invariant cubic score (with or without adding a multiple of $F$) can classify the 16 nontrivial orbits with two or fewer errors. The symmetry-preserving generic perturbation used in [14-five](14-five.md) works here as well.

## Proof

On the critical set $Z$ use the residue sum
$$
 \Lambda(h)=\sum_{x\in Z}\frac{h(x)}{\det D^2 F(x)}.
$$
It vanishes through degree seven. For a direct verification let $P=\nabla F$, and for each $a\in Z$ form the matrix of polynomial divided differences by changing one coordinate at a time from $a$ to $x$. Its product with $x-a$ is $P(x)$. The determinant $D_a$ thus vanishes on $Z$ except at $a$, where it equals $\det D^2F(a)$. The degree-eight part is common to all $a$ because the leading entries of degree two only use the homogeneous cubic terms of $P$ and are independent of $a$.

The filtered coordinate ring has associated graded Hilbert series $(1+t+t^2)^4$. Indeed the four top cubics have no common projective zero and form a regular sequence, with this Hilbert series by multiplying by $(1-t^3)$ at each successive quotient. Their ideal is contained in the initial homogeneous ideal, and the resulting dimension bound 81 is attained by evaluation on the simple points. Thus degree seven has rank 80 and the common degree-eight part of $D_a$ cannot vanish modulo the top ideal, since that would put every interpolation delta in degree seven. Interpolating $h$ via the $D_a$ now gives the asserted vanishing. Evaluation has rank 15 through degree two and 31 through degree three.

If a strict classifier $h$ has degree one (respectively three), let $p$ range through polynomials of degree at most three (respectively two). The identity $\Lambda(hp^2)=0$ forces the evaluation on the wrongly labeled points to have full rank on this space of evaluations: vanishing there implies vanishing also on every correctly labeled point by the strict signs of all remaining summands. This proves both counts, and the numerical excesses follow by subtraction. On $Z$, $F=F-x\cdot\nabla F/4$ has a representative of degree at most three.

For the radial test take $h=(x-a)^T D^2F(x)(x-a)$. Its degree-four part equals $12 F_4$, so again it reduces to degree at most three by subtracting $3x\cdot\nabla F$. At minima it is strictly positive except possibly at $a$. In $\Lambda(hp^2)=0$ the only negative contributions arise from the selected saddles. Hence a quadratic $p$ vanishing on these saddles must vanish on every minimum except possibly $a$. For each coordinate $i$, the cubic $(x_i-a_i)p$ then vanishes on all minima. Applying $\Lambda$ to its square shows it vanishes on $Z$. Thus $p$ vanishes on $Z$ except possibly at $a$, where the same argument applied directly to $\Lambda(p^2)=0$ removes the exception. The injective quadratic evaluation proves the claim even when the radial test has zeros.

In the fivefold case the fixed point is a minimum since 41 is one modulo five. All other points have orbit size five. An invariant threshold with only two nontrivial errors at orbit level could therefore make at most eleven pointwise errors, contrary to the degree-three bound. The radial test at the origin is invariant, so the saddle count also divides by five.
