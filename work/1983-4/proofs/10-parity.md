# Independent audit of 1983-4, draft ba6a4208f5b1cd50

I found no blocking error. I checked the English question and comment (pp. 50, 423) and the mathematical arguments of the frozen paper, focusing on §§5.1–5.3. This does not certify historical priority, the separate proposed mutation distance, or the external enumeration underlying the conditional symmetry claim.

## 106 lines

I reproduced the supplied checker and independently counted using just its integer rows. On row i with coefficients (a,b,c), I used (x,y) = (bs,−c/b−as). Every b is nonzero. Each other row (d,e,f) restricts to (bd−ae)s+f−ec/b. I sorted its finite zeros as exact rational numbers, checked distinctness on each row, checked nonzero constants otherwise and counted 52 ordered parallel incidences. Starting at negative infinity and flipping one sign per zero, I recorded both signs of row i on each open segment. Every face has a side and each sign pattern is convex. This gave 5646 patterns, 3762 even and 1884 odd.

The target crossings are consecutive on each of rows 18, 41, 49. On their intervening segments I got respectively 53, 52, 53 positive signs excluding the row itself. The only positive target sign is 41 when present. Hence the isolated triangle is odd. A local arc change preserves the six boundary sectors and flips the three internal signs. The improvement by two applies to bends. Straight attainment remains undecided.

## Separated groups

In the auxiliary sweep each old line has finite old vertices by simplicity and p≥4. The mixed signs alternate separately on each side of their common positive chamber. A mixed parallel leaves one odd side, cancelled by the crossing on H. For an old parallel pair, the two finite sums combine to (1−P)A(1−sgn(b_j b_h)). The change at the old vertex adds (1−P)A sgn(b_j b_h), exactly cancelling the interval change. This works even if old and final majority colors differ.

For q=2r with odd r I recomputed the equality cost. The final black interval incidence bound gives D≥2k−q−h, hence c+2h≤1. Equality for c=1 forces every defect onto a distinct quadrilateral diagonal. The old bound on ℓ is valid by integrality. Polygon sections exist because neither lift of the common positive point is in the closed exterior cone, and the cone is pointed. An old line traverses an exterior chamber at most once, entering and leaving on opposite chains by monotonic sign changes on a half-turn.

* With b=0 every chain has even endpoint count and some chain needs endpoints. The mean two chords forces two in every exterior chamber. The transition pieces are triangles for disjoint chords and quadrilaterals for crossing chords. In the latter case H contains the old vertex, so cannot contain an adjacent mixed one. The 3m bound excludes d=0. Otherwise opposite oriented normals exclude an open intersection of H with B. Then d≥r, making the new product negative at every old double and forcing h_L>c.
* With b=1, two pieces of one old face in B must both use boundary arcs, since otherwise that piece is the entire old face. Counting these arcs gives D_i≥1, hence H meets B and d≤1. In the exterior sum a mixed polygon with j old runs contributes its side count minus 3j. A pure new polygon must be triangular since it can have only one nontransition corner. This yields M≤1+P with P≤2. A quadrilateral with a mixed incidence cannot have an opposite old double without an adjacent old double. For d=1 each pure triangle consumes both an adverse incidence and a single hit. The stated inequality gives 3m≤2r+8 for d=0 and ≤2r+4 for d=1, contradicting m≥r+2−d even at r=3.

## Other checks

I checked the sweep signs and changes of chart, endpoint replacements and scale ordering in the grid recursion, old double retention, the binary recurrence and limiting law, the restricted swap argument and the two reflection cases. I ran all three embedded Python blocks, including zero paths at eleven in 1762 states, and the companion scripts for 36, 40, 48, 54, 56, 80, 82, 90 and 162. Their claimed counts reproduced.
