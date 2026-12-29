# [2001-1](../../../catalog/2001/2001-1.json) · Independent asymptotic audit · 29 December 2026

**Candidate proof review.** For unrestricted real polynomial graphs of
degree $d$, pp. 137–138, I checked the proposed lower bound
$2d^2-O(d^{3/2})$ for compact connected components of the affine
Hessian zero set. The sign proof supports this bound, including for
regular ovals. It gives no optimal lower-order term or exact maximum.

* [06-asymptotic](../attempts/06-asymptotic.md), SHA-256
  008ba81bca33797e064996f5a7a407bf60fea2b5feaf10f0420021eb7cf8cfec,
  passes the sign, separation, perturbation and count checks below.
* [07-asymptotic](../attempts/07-asymptotic.md), initial SHA-256
  8ed53507b30146638404136b19b28d47f6e0d64f670b23c9fcddb27fe0b5db33,
  had an error in the support and edge argument. At the revised hash
  9d611e5e8b3ed3d9333a6821a4832692b963786587b5702644229a84a88130cb
  it is fixed. The local arc pairing is consistent with the sign proof.
  The latter suffices independently of the proposed conic gluing.

The previous bound and triangular construction are in
[Bertrand–Brugallé, Theorem 1.1 and §3](https://arxiv.org/pdf/0904.4652).
The present sign argument does not assume a patchworking theorem for
a globally nonsingular subdivision.

## Edge and boundary checks

Write $n=d-2$. Both $s=(m,1-m)$ and $w=(m+1,-m)$ have coordinate
sum one, so $s+w$ has sum two. In the initial draft a center of sum
$n-1$ would require a diagonal neighbor of sum $n+1$, which is absent.
For offset $(b,\delta-b)$ the cross determinant in absolute value is
$b(i+j)-i\delta$. In all three cases $b-\delta\ge m-1$, including
$b=2m+1,\delta=2$. With $r$ the larger actual degree, $r\ge4$ on
these edges, so the determinant is at least $(m-1)r/2$. Its square
is at least $25dr^2/4$ even for the smaller choice of $m$ in 07.
The two subtraction terms sum to at most $2r^3$ because
$il+jk\le(i+j)(k+l)\le r^2$ and each remaining factor is at most
$2r$. Each diagonal has magnitude at most $2r^3$. Thus the off-diagonal
strictly exceeds both diagonal magnitudes. This stronger inequality
also lets the sign argument work with reviewer 07's $m$.

For the centers $u,v\ge2m+2$ and $u+v\le n-2$, every neighbor
lies in the support with positive coordinates. Subtracting $2m+2$
from each coordinate leaves sum at most $d-4m-8$. The exact number
of centers is $\binom{d-4m-6}{2}$ when $d\ge4m+8$.
Multiplication by four gives the stated error order.

## Independent check of the logarithmic barriers

The score difference for offset $(k,l)$ in the chosen basis is
$kU+lV-k^2+kl-l^2$. The hexagon is the intersection of the six
nearest-neighbor inequalities. At $(1,0)$ the negative score is
$(l-k/2)^2+3k^2/4-k$, and the only zero pairs are
$(0,0),(1,0),(1,1)$. At $(1,-1)$ use the integral isometry
$(k,l)\mapsto(k-l,-l)$ to reduce to the first computation.
Swaps and negation give the rest. No omitted exponent can tie in
the interior of a side. On the positive-quadrant boundary two equal
positive maximal monomials give strictly positive normalized Hessian.
Even a third ratio tending to a value in $[0,1]$ adds a nonnegative
net contribution by the strict off-diagonal bound. Compactness
upgrades this to a uniform sign at fixed degree.

Here is an alternative verification for the other quadrants by a
fixed thin tube in log coordinates. At a side with endpoints involving
third labels $c,d'$ only $a,b,c,d'$ can maximize anywhere on that
segment. Every other label has a uniform strict gap there by compactness
and finiteness. The same restriction therefore holds on a sufficiently
small closed tube of positive radius around the segment. In the selected
quadrant the first pair has the same sign, and the second pair has
the opposite sign to the first. The products obey
$|p_cp_{d'}|=\lambda^{-1}|p_ap_b|$, so $c,d'$ cannot both maximize.
If $a,b$ both maximize, the point lies on the original side, since
the hexagon is the exact dominance region of $a$. This excludes that
pair on the tube boundary. Hence the limiting nonzero normalized
entries on any boundary sequence are a singleton or opposite signs
on an edge with positive cross coefficient. The quadratic is strictly
negative in either case. At the midpoint the maximal entries are
$a,b$ alone, giving a strictly positive limit.

For comparison, the shrinking quadrilaterals of 06 also work.
The determinant expression omits only uniformly disappearing terms
and the $O(\lambda^{-1})$ cross term since $R$ stays in a fixed
compact positive interval. The choices of $J$ and then $K$ give
strict margins on all four edges. The three edge directions are
distinct modulo two because the basis determinant is $-1$. Hence
different directions use different sign quadrants. For the same
direction the dual segments cannot share a point, even a vertex,
because a maximizing triple contains only one edge of each parity.
Distinct compact segments at fixed $d$ have positive separation.
No uniform tube width or growth parameter across degrees is needed.

## Persistence and genericity

At fixed $d,\lambda$ the logarithmic regions map to compact subsets
of open affine quadrants. Compactness preserves their finitely many
strict signs under a sufficiently small perturbation of the polynomial.
A regular zero inside such a set cannot have a component leaving it
across the zero-free boundary. Each counted component is therefore a
compact smooth connected one-manifold. Distinct region interiors do
not intersect, including when two positive hexagons share a boundary.

The derivative of the determinant at a rank-one matrix is contraction
with its adjugate, a nonzero multiple of $vv^t$ for a kernel vector
$v$. Fixing the point and projective direction, choose coordinates
with $v=e_1$. The four jet constraints become
$f_{11}=f_{12}=f_{111}=f_{112}=0$. For $d\ge3$ these are independent.
Point and direction together have dimension three. A zero matrix
requires three independent second jets and only two point parameters.
The smooth incidence charts therefore project to measure-zero subsets
of coefficient space. This argument perturbs the potential itself,
so it requires no surjectivity of the Hessian polynomial map.
The degree stays $d$ by retaining a nonzero leading coefficient.

This audit counts affine ovals only. If projective smoothness is also
desired, the same incidence dimensions work over the complex numbers,
and at infinity a double root of the leading binary Hessian at a
specified direction has codimension at least two. Indeed up to a
constant it is $dgg''-(d-1)(g')^2$ in a dehomogenized leading form.
Either $g=g'=0$ or the two equations determine $g'',g'''$.
Varying the direction costs one dimension. The resulting proper
algebraic exceptional set can likewise be avoided by real perturbation.

## Quantitative refinement, 29 December 2026 UTC

I also checked [00-bands](../attempts/00-bands.md), SHA-256
006ced6d80c80680ad4d42876f527db4e9d80c2769463e65da2ba11a410e9518.
I find the lower bound $2d^2-8d^{3/2}-O(d^{5/4})$ valid. Here the
edge test and count differ from those for the two earlier versions.

* In the notation there the diagonal entries of $V_p+V_q$ are
  $(A^2+w^2)/2-A$ and $(B^2+(\delta-w)^2)/2-B$. The off-diagonal is
  $(AB+w(\delta-w))/2$. Expansion gives the claimed identity.
  Since $\delta^2/(T-2)<\delta$ for $T\ge4+\delta$, the right-hand
  side of the threshold test is strictly below $(T+\delta)/2\le D$.
  The pair determinant is strictly positive even where the integer
  ceiling gives equality in $w-\delta\ge\sqrt D$. This implies a
  positive mixed coefficient, sufficient for opposite signs at
  arbitrary positive ratios. For equal signs one needs positivity
  only at equal weights. A third ratio in $[0,1]$ works by concavity,
  because the coefficient of its square is the negative single
  determinant and the triple endpoint is strictly positive.
* On any retained triangle the plane of $g$ agrees exactly with the
  band restriction. On every outside lattice layer it has a strict
  positive gap, even for the two adjacent layers because the kink is
  at a half-integer. For each retained triangle and outside point take
  the ratio of any deficient original plane gap in absolute value to
  this positive gap. A single $K$ greater than the maximum of that
  finite list makes every needed triangle strictly supporting.
  No control of other facets is necessary. At each end of a retained
  dual edge the indicated three vertices are the only winners, and
  all other inequalities hold on the segment by linearity. A competing
  fourth vertex cannot appear there, so a compact tube may be chosen
  disjoint from all other selected tubes in its quadrant. This works
  across bands with different bases, regardless of their parity.
* At a fixed retained total the negative first-coordinate excursions
  of the star, $s$ edge, $q_*$ edge and diagonal are respectively
  $2m+1,m+1,m,0$. The negative second-coordinate excursion is
  $2m-1$ for all four. The two incident triangles of the $s$ edge
  require $s+q_*$ and $-q_*$, and those of the $q_*$ edge require
  $s+q_*$ and $-s$. The diagonal needs just $s,q_*$ as opposite
  vertices. Thus the losses add to $12m-2$, giving at least
  $4(r-1)-(12m-2)=4r-12m-2$. Every edge has a unique lower total
  endpoint. There are at most $4\lfloor d^{1/4}\rfloor$ discarded
  layers even if the final band is shorter than five layers.
  Summing $m\le\sqrt r+2r^{1/4}+2$ gives a principal loss of
  $12\cdot(2/3)d^{3/2}$ and an error $O(d^{5/4})$.
  This verifies the coefficient eight without any uniform-in-degree
  choice of the size of the perturbation or the logarithmic parameter.
