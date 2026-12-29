# [1983-4](../../../catalog/1983/1983-4.json) · A 54-line witness and a deformation rule

29 December 2026 UTC. **Candidate equality $M(54)=489$.** This is a
finite construction. The deformation rule below explains the search
but is unnecessary to verify the bound.

## Exact count

The [integer data and checker](../experiments/05-fiftyfour.py) use
$Ax+By+C=0$ and the two exact routines of
[05-count.py](../experiments/05-count.py). Run from the repository
root with assertions enabled.

    python3 work/1983-4/experiments/05-fiftyfour.py

| Lines | Parallel pairs | Smaller color | Larger color | Difference |
|---:|---:|---:|---:|---:|
|27|0|127|252|125|
|54|13|492|981|489|

All projective triple determinants are nonzero. On each affine line
the first routine samples every interval between consecutive
crossings and both rays. The two adjacent sign vectors give all
regions since each region has a side and is the convex intersection
of its prescribed open half-planes. The second routine sweeps after a
shear, counting the new vertical gap at each finite intersection.
Both return the displayed counts. The [paper's upper bound](../paper.tex)
is $\lfloor54\cdot109/12\rfloor-1=489$.

## A sufficient rule for odd half-sizes

Put $q=m+1$ with $m\ge2$ even. Use an odd seed of $q$ affine lines
$u_i\cdot p+w_i=0$ without parallel pairs or triple points, of
absolute imbalance $J$. Add $q$ outer lines $V_j\cdot p=1$ and
replace the seed offsets by $\epsilon w_i$ with $|\epsilon|$ small.

Define a reference list using the aligned construction of the paper.
Use the notation $A_m,s_j,c_j,\sigma_j$ there. For sufficiently
small $h>0$ and then sufficiently small $\lambda>0$, take
\[
 u^* = (0,1),\ (1,-a)\quad(a\in A_m),\qquad
 V_j^*=(1+\lambda^2c_j)(s_j+\lambda\sigma_j,c_j)
 \quad(0\le j<m),\qquad V_m^*=(-\lambda^3,1).
\]
The reference is in the affine chart $Y+z-\lambda^3x=1$ with
$p=(x,z)$, using $z$ for the homogeneous coordinate of the old
chart. The extra old line at infinity is $z=0$ and the last outer
line is the former axis.

Suppose after relabelling and orienting the seed normals the following
signs agree with the reference.

* All two-row determinants of the entire list of normals, including
  zeros.
* All three-row determinants involving an outer row, with rows
  $(u_i,0)$ and $(V_j,-1)$.

Use generic sweep directions giving the same derivative signs on
the two lists. One may take a direction just to one side of the
oriented kernel of the first seed normal. The two-row signs
determine all other derivative signs.

Then one sign of $\epsilon$ gives
\[
 \Delta=J+\frac{q^2-1}{2}.
\]
The normals of the seed need not form an angular grid.

Indeed the mixed and outer triple determinants are nonzero in the
reference. For two old rows this follows from distinct directions.
For one old row it follows from the separation of outer crossings
from each old abscissa in the aligned step, including the separation
at infinity by distinct slopes. Three outer rows are independent
by simplicity of the new graphs and their distinct axis intercepts.
All these signs thus persist for small nonzero offsets.

Split the signed sweep into its initial term and all contributions
except old-old crossings, totalling $C$, and the old-old terms.
The first part is determined by the stipulated signs. For any finite
crossing the sign of a third form there is its triple sign divided
by the corresponding two-row sign. The signs of the two derivatives
determine the remaining factor of the new gap, and the initial gap
sum is determined by the derivatives at infinity. At old-old
vertices every outer form is negative in the limit. The old-old
sum therefore equals a fixed sign times the signed seed count, since
the seed has odd size and vanishing initial term. Reversing the
offsets of all old lines negates the latter sum because the other
$q-2$ old factors change sign at each crossing. Thus one can obtain
$|C|+J$.

To evaluate $C$, use the paper's aligned step with arbitrary generic
distinct nonzero slopes $b_a$ and with their negatives. In the new
chart the old rows besides $z=0$ are
\[
 (1-\delta b_a\lambda^3,-a+\delta b_a,-\delta b_a).
\]
Both choices have the stipulated signs at small $\delta>0$. Their
old-old sums cancel since the leading triple determinants on old
rows reverse by simplicity of the original seed. On the other hand,
the paper's signed count in these two charts is
\[
 S(F_m) + \omega\bigl(m(m+1)/2+m/2\bigr),
 \qquad \omega=(-1)^{m/2},
\]
up to a single common orientation factor. The term $S(F_m)$ changes
sign upon negating all $b_a$ by reflection in the old axis. Averaging
therefore gives $|C|=m(m+2)/2$, proving the rule. The same argument
allows $V_m^*=(\lambda^3,1)$ on changing both occurrences of the
final cubic shear in the aligned step and chart. It affects no
new-new slope difference, no required sign at an axis intercept,
and only exchanges the order of two consecutive singleton hits
near infinity.

## Discovery

I used the 27-wire projective list of Parpalak and Utkin described
in [05-census](05-census.md), with the same decompressed SHA-256.
The successful input was row 47489, class P27-1xlxif1e1n6zb.
I ranked the 56646 rows by a numerical least-squares fit of the
offsets for fixed near-grid directions, using the order of adjacent
crossings on each old line. I then varied old directions and offsets
jointly with new normal directions and radii, constraining paired
outer normals to remain opposite up to scale. With zero old offsets
the mixed condition at an outer pair reduces to prescribing the sign
of $\det(u_i,V_j-V_k)$. This allows the angular gaps to adjust with
the seed. I fitted a subset of the determinant inequalities,
chose the sign of the seed offsets by testing both, rescaled and
rounded. No assertion about completeness of this search or recovery
of the original projective type is needed. The integer check above
is independent of floating point, the proposed rule and external data.
