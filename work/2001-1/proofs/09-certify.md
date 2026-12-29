# Exact topology by five rectangles · 2026-12-29

[2001-1](../../../catalog/2001/2001-1.json), pp. 137–138, unsigned pointer pp. 621–622. **Partial result, independent computational proof candidate.** For a rational polynomial with nonconstant Hessian determinant, certify every real compact and unbounded component of its zero set, regularity there and the nesting of compact components. A successful certificate does not address complex singularities. A [later application](09-ten.md) certifies a ten-oval quintic.

## Algorithm and justification

The [Python implementation](../experiments/09-certify.py) uses only integer arithmetic after clearing denominators by positive factors. It computes the determinant directly by multiplying second derivatives. The ordered pair of monomials with exponents $(a,b),(i,j)$ contributes their coefficient product times $a(a-1)j(j-1)-abij$ at $(a+i-2,b+j-2)$.

Write $H$ for the determinant and $n$ for its actual degree. Cover the affine plane by the rectangle $[-A,A]\times[-B,B]$ and four closed sectors meeting only on their boundaries. The two horizontal sectors use
$$
(x,y)=(\pm A/t,B(2u-1)/t),\quad 0\le u\le1,\quad 0<t\le1,
$$
and the other two use $(A(2u-1)/t,\pm B/t)$. The sector polynomial is $t^n H(x,y)$. At $t=0$ it records directions at infinity, retaining opposite directions separately. This gives a disk with a square outer boundary. For the projective count identify antipodal points on that boundary. Each sector map has invertible differential for $t>0$, and near its boundary at infinity these are ordinary projective coordinates. The two limits on opposite sectors differ at most by the sign $(-1)^n$ after reversing $u$.

On each unit square, including the linearly rescaled center, use tensor products of Bernstein polynomials $B_i^n(u)=\binom ni u^i(1-u)^{n-i}$. The binomial theorem gives
$$
u^k=\sum_{i=k}^n \binom ik B_i^n(u)/\binom nk.
$$
Thus scaling by the square of the least common multiple of the $\binom nk$ yields integer coefficients. Midpoint subdivision replaces a univariate row $b_i$ on the left by $2^{-j}\sum_{i=0}^j\binom ji b_i$ at index $j$, from expanding $B_i^n(u/2)$. The right half follows by reversal. The code multiplies both outputs by $2^n$ and implements these sums by successive neighbor additions. This explains why the tests remain exact even after many splits.

Each accepted leaf uses one of two tests.

1. All coefficients have the same strict sign. Nonnegative basis functions summing to one exclude zeros throughout.
2. One coordinate derivative has fixed strict sign throughout, certified by strictly signed consecutive differences in every row in that direction. This follows by differentiating the Bernstein basis. No corner vanishes. Every edge has zero or one coefficient sign change ignoring zeros, with two changes in total. An edge with no change has no root. With one change it has opposite endpoint signs and exactly one simple interior root. Indeed the substitution $u=z/(1+z)$ followed by multiplication by $(1+z)^n$ reduces to a polynomial with a single coefficient sign change. Dividing by the monomial at the sign split leaves a strictly monotone Laurent polynomial with nonzero derivative on $z>0$. The implicit function theorem gives a compact regular one-manifold in the leaf, transverse to the edges. The fixed derivative makes projection onto the other coordinate injective, excluding circles. Two endpoints therefore give just one arc. It separates the rectangle into two sign regions.

Otherwise subdivide. A zero vertex, a tangency or a singularity can obstruct termination. A depth or cell limit gives no conclusion. For example, a box with $A=2,B=3$ causes trouble at dyadic axis tangencies of the even example below. Changing the box to $11,9$ works. There is no rounding or acceptance at the depth limit.

A leaf edge is encoded as the ordered alternating list of sign regions and arcs met along it. At a split, matching these lists on the common side pairs the same simple crossings in the same order. The method allows unequal refinement on the two sides. On concatenating external sides only the repeated region at the shared nonzero vertex is removed. Induction and gluing the sector edges give all disk components. An affine unbounded component has precisely two ends by transversality at infinity. The rest are compact circles. Gluing crossings across opposite sides reverses the edge order and gives the projective count. The nesting output is a forest of sign regions, rooted at all regions incident with infinity and connected across compact ovals. Each compact oval separates its interior from a unique exterior neighbor by the Jordan curve theorem. Unbounded arcs have both ends at infinity, so cannot enter a compact oval. Thus each tree records the inclusion order within one exterior region. This does not encode the entire cyclic arrangement of unbounded arcs.

## Reproduction and a sign discrepancy

Run from the repository root with standard Python 3.11 or later.

```sh
python3 work/2001-1/experiments/09-certify.py
python3 work/2001-1/experiments/09-certify.py --box 5 3
python3 work/2001-1/experiments/09-certify.py --box 11 9 \
  --rows='-3/20 0 297/1280; 0 1/2 0 33/1280; 5/12 0 0 0 -891/1920; 0 1/4 0 -1/2 0 99/400'
```

The last command tests [slot 08’s even example](../attempts/08-even.md). Each row gives a degree $k$ from 2 upwards, ordered from $y^k$ through $x^k$. The row for degree 2, for instance, is $-3y^2/20+297x^2/1280$. The resulting nine regular ovals have disjoint interiors with positive determinant there, and the determinant is negative outside them. This is independent of slot 08’s projection-event method. It matches the degree-five lower bound in [Bertrand and Brugallé, Theorem 1.1](https://arxiv.org/pdf/0904.4652).

The other inputs are from [Ortiz-Rodríguez and Sottile, Real Hessian Curves, pp. 3, 5–6](https://arxiv.org/pdf/math/0504040) and the [authors’ companion page](https://franksottile.github.io/research/stories/Hessian/index.html). The table reports actual counts and terminal cell numbers with the default unit box except for the last row.

| Input | Compact | Unbounded | Projective | Empty leaves | Arc leaves |
|---|---:|---:|---:|---:|---:|
| Theorem 2 | 4 | 0 | 4 | 41 | 48 |
| Fig. 2a | 3 | 2 | 4 | 64 | 86 |
| Fig. 2b | 2 | 4 | 4 | 49 | 72 |
| Fig. 3a | 8 | 0 | 8 | 198 | 224 |
| Fig. 3b | 7 | 2 | 8 | 81 | 125 |
| Fig. 4 as printed | 3 | 4 | 5 | 61 | 58 |
| Fig. 4 companion polynomial | 6 | 4 | 8 | 89 | 84 |
| Even example | 9 | 0 | 9 | 636 | 580 |

The printed polynomial for Figure 4 starts with **$+60y^2$** in both the preprint and [2007 journal version, p. 163](https://www.smm.org.mx/boletin_anterior/v13/n1.pdf#page=159). Its component count disagrees with the stated one. Changing that single sign gives the stated counts. The [authors’ Maple file](https://franksottile.github.io/research/stories/Hessian/6o4u.maple) uses **$-60y^2$** in the first entry of POLYS selected for drawing. Its other terms of degrees two through five agree with the printed expression. The affine terms do not affect the Hessian. This evidence suggests a transcription error, with no challenge to the existence claim.

The verifier was also tested on nested circles $(x^2+y^2-1)(x^2+y^2-4)$ and the hyperbola $x^2-y^2-1$ using $A=5,B=7$. They give $(2,0,2)$ with nesting and $(0,2,1)$ respectively. The isolated zero of $x^2+y^2$ fails certification under the same limits, as required. These controls help detect incorrect gluing. They are not a formal verification of the software.

The second example in [the draft](../paper.tex), $k=501/100$, returns $(7,4,9)$ with 684 empty cells and 664 arc cells. Reproduce with

```sh
python3 work/2001-1/experiments/09-certify.py --box 11 9 \
 --rows='-3/20 0 1503/6400; 0 1/2 0 501/19200; 5/12 0 0 0 -4509/9600; 0 1/4 0 -1/2 0 501/2000'
```

An additional asymmetric input from reviewer 08 gave nine unnested regular ovals with positive interiors, no other affine components and no real point at infinity. The run used 378 splits with 178 empty leaves and 205 arc leaves.

```sh
python3 work/2001-1/experiments/09-certify.py \
 --rows='49 -85 30; 299 -16 -34 -148; 282 292 -11 223 -476; -1 -20 -12 106 -125 48'
```
