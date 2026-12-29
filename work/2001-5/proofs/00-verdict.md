# [2001-5](../../../catalog/2001/2001-5.json) · Coordinator's checks

29 December 2026 UTC. I checked the [candidate paper](../paper.tex), SHA-256
`8bc13f7484402a7727bc104f21634a4b85d5a21097b9e22591a08f537c2f1311`,
against pp. 140–141 (scan 155–156). The printed slice fixes the phase and
amplitude of the top term and omits the constant. The $n+1$ regions make
sense for simple critical points, with ties between critical values
permitted. Already in degree two, deleting those ties as well would
divide the maximal region into four parts. The paper treats both conventions.
[Arnold's cited chapter](https://doi.org/10.1007/978-1-4612-4122-5_4),
pp. 101–106, concerns the maximal domain. See the [source review](14-sources.md)
for precise comparisons.

## Points at which the proof could fail

* The weighted gap map must work even when the auxiliary weight vanishes
  at finitely many points. The zero integral of the infinitesimal
  variation requires a zero strictly inside each nonempty interval
  unless the variation vanishes identically. Retaining one fewer copy
  of each node and moving the last copy into the next interval strictly
  increases the total argument by less than one turn. The equal phase
  of the product forbids this. This also treats a cluster split across
  the seam. Properness is relative to the open face because precisely
  its prescribed gaps vanish.
* I recomputed the phase change. With the chosen sum, the top coefficient
  of the product of real half-sines and the positive factor is
  $(-1)^N(-i)$. One turn of the sum of pair angles changes the selected
  real sum by minus two turns. Thus the two parity factors are shifted
  simultaneously. Even when both permutations reverse orientation,
  their product preserves it. This justifies using a cylinder for the
  full open product. Individual faces can have twisted return maps.
* The gluing requires moving the nonreal angles. Simply replacing gaps
  of just the real roots would not commute with promotion of a new pair.
  In the paper's recursion, height translation conjugated by the preliminary
  gap map preserves normalized selected integrals. At height zero the
  newly split gap integrates by addition with unchanged sign and total
  denominator. Multiple promotions commute. At equal positive heights
  the descent either ends in simultaneous promotion, where coincidence is
  preserved, or reduces to fewer pairs. This deals with overlapping
  choices of labels, including for the inverse.
* The lifted angles of input roots need not be semialgebraic. The wrap
  count uses only cyclic comparisons and multiplication of unit complex
  numbers. A return to argument zero counts as a wrap exactly when the
  preceding partial product had positive principal argument. At each
  recursive step the absolute primitive increments give the integrals
  up to the common factor $2/N$, which cancels. The uniqueness clause
  of the gap lemma makes the implicit relation a graph. At the last
  step the output lifts are linear in the new gaps. No inverse
  transcendental function is needed.
* At a critical point of multiplicity $b$ the linearized change of local
  coordinate spans the germs divisible by the $b$th power of the local
  variable. Multiplication by a nowhere zero factor or a change of base
  coordinate preserves the interpolation rank on the remaining jets.
  Only differences of constant terms within each tied class matter.
  The three removed directions $1,f,f'$ kill all these parameters and
  project independently to the missing harmonics. This justifies the
  product model even through simultaneous real collisions.
* In the sphere argument the number of changes of parity is counted
  cyclically after zero gaps are removed. Each alternating subset of
  size $2m+2$ supports a dependence with alternating signs by the
  ordered minors. When there are extra runs the choice may start in
  any run and may include any one prescribed element. This suffices
  for the relative interior claim by averaging. A flag containing a
  center outside the kernel with positive coefficient cannot cancel
  that center's contribution, since all avoiding centers of the flag
  lie on a common face disjoint from the kernel.
* On a normalized heat ray the multiple-root times are isolated and
  finite by the simple limiting polynomial. The conjugate root contributes
  $-\coth H$ to the height derivative at a highest root. This controls
  even a tie for maximal height on a simple-root interval. Continuity
  across the exceptional times gives strict crossing of height one.
  It identifies the pair with a ball and its boundary as topological
  spaces. The compactification uses root depth and differs in its
  construction from ordinary radial directions in coefficient space.

## Independent finite incidence check

Run `python3 -B work/2001-5/experiments/00-complex.py`. The
[checker](../experiments/00-complex.py) enumerates every support and
every allowed placement of global depth levels, including level one.
It builds facets by deleting individual gaps, setting the first depth
to zero, merging two successive levels, or raising the last to one.
This check is separate from counting cyclic words. For each cell its
facets are distinct and each codimension-two face appears twice.
A codimension-one cell belongs to two top cells except at infinity,
where it belongs to one.

| Top frequency $N$ | All cells | At infinity | With a repeated real root, including limits |
| --- | ---: | ---: | ---: |
| 2 | 25 | 8 | 8 |
| 3 | 385 | 168 | 168 |
| 4 | 5,537 | 2,656 | 2,656 |
| 5 | 84,481 | 41,760 | 41,760 |

The last two columns agree for a reason. At fixed angular support, pad
the heights at each cluster of size $b$ with zeros to give
$\lfloor b/2\rfloor$ numbers. Replacing each by one minus itself
interchanges a positive multiplicity at zero with one at infinity.
This gives a dimension-preserving bijection of the cell lists. It
need not commute with merging two odd clusters.

Over the field of two elements I checked the homology ranks for the
compact model, the added boundary, the extended discriminant and
every nonmaximal extended chamber closure and frontier, including all
intersections of distinct closures. For the last tests keep the cell
condition $a\le m\le b$ at depth one, where $2a$ counts odd real
clusters and $2b$ is total real multiplicity. For several closures
use their smallest and largest indices in those two inequalities.
Scaling all depths down halfway preserves these conditions and moves
every point away from infinity. The finite and extended versions
therefore have the same homotopy type. All computed ranks agree with
the paper's claims. Finite homology is a check on the model. It cannot
prove the homeomorphisms or the general theorem.

## Decision

The [first](03-integrated.md) and [second](10-integrated.md) readers
from outside the team reviewed this same version independently.
I found no outstanding mathematical defect in the real classification.
For clarity, the intersection theorem refers to the closures indexed
by numbers of critical points, before refining by strict value order.
The affine mirror proposal is realized by gluing explicit alcoves with
depth parameters over collision faces. A prescribed complex monodromy
action, or a single convex chamber for each count, would be a different
requirement. The former remains outside this paper and the latter is
impossible for the nonmaximal domains. This is an internally reviewed
candidate answer, with no claim of priority or formal certification.
