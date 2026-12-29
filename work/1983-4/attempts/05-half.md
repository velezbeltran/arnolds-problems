# [1983-4](../../../catalog/1983/1983-4.json) · Half the old size

29 December 2026 UTC. **Candidate balanced intrusion bound.**
Under the hypotheses of [05-uniform](05-uniform.md), with even
$q\ge108$, the following stronger estimate holds for every balanced
split and every chamber:
$$
                 \mu\ge q/2-51D .
$$
Here $D\in\{0,2\}$ is the full projective black defect. In
particular at $D=0$ there must be at least $q/2$ intrusions.
This restriction assumes affine equality at the ceiling. It
does not decide that equality. Reviewer 02 independently obtained
a bound with the same leading coefficient by a different argument.

I use 05-uniform at SHA-256 prefix effee607197f and
[03-uniform](03-uniform.md) at fc377f8911ea. Their reductions
apply under the contrary assumption since
$7q/12-3D/2-9\ge q/2-51D$, and the resulting opposite pair
bound still gives $r>6$. Keep the same definitions of clean
triples, $C,J,U$ and all the other variables. Only the
following estimates are needed:
$$
\begin{aligned}
 C+J&\le3\delta,\\
 T_0=Z+W+k-3b-\tfrac32(Q-w)+15D&\ge0,\\
 k&\le D,\qquad Q\le2R.
\end{aligned}
$$
The first inequality also has a short direct proof. The
generalized outgoing marks assigned to $J$ have distinct white
successors, so two cannot occupy a single quadrilateral. A
triangle at a mark would join the successors by a finite edge
using two outward rays, which is impossible. Indeed both old
white successors face the mark along inward rays and a triangle
with two finite edges has a finite third edge. Nonadjacency
therefore bounds the marks by $j-3$ on a $j$-gon.
If that polygon also carries $c>0$ surviving local constructions
and $m$ marks, it is unbounded with at least $c+1+2m$ distinct
bounded edges by the retained endpoints argument in 05-uniform.
Thus $c+m\le j-3$ in this case too.

## Charging adverse incidences

Of the nonempty flanks of adverse crossings off the supporting
sides, at most $2w$ are available by 03-uniform. A flank means the
choice of an adverse vertex, one of its two new lines, and one
direction on that line into a gap with old hits. We prove the
sharper bound
$$
 C\ge \alpha-U-W-J+Q-\tfrac32 w-34D .
$$
Here are the changes required to the local maximum proof there.

After discarding the inward quadrilaterals and the exceptions at
neighboring hits, use a clean triple $P$ with inward wall $V$.
The gap along $V$ contains exactly two old hits, both on its
triangle. There are two negative forms other than $V$ along
the open gap. Near both ends the adjacent black sector is on
the positive side of $V$, since in the middle it is on the
negative side.

If an endpoint is adverse, discard this triple at one such
endpoint. The other incident form $A$ is positive along the
gap, since the two forms have equal signs in this sector.
Thus exactly two nonincident forms are negative at this
adverse vertex. The indicated flank is nonempty and off the
supporting side. Charge one half to that flank. If the black
sector in question is quadrilateral, charge the remaining half
to that corner. There are at most four corners per quadrilateral
and at most two such flanks per corner, so the extra cost is
at most $4D$.

Otherwise this sector is triangular with sides on $V,A$ and
one old line. Charge the remaining half to the other flank
of this same sector, on $A$. It has an old hit and the same
two negative nonincident forms. That flank cannot itself give
such a discard. The old line forming the third side would
contain both terminal triples, with the same two separating
forms in common. They are distinct since the two candidate
triples have different inward walls. They must lie on the same
end of the old line since even one common separator puts them
on a ray disjoint from its retained points. This contradicts
terminality. Nor can the flank be charged from the other side
of its ray, which is white. Hence this assignment costs at
most one half per flank used here.

Now both endpoints of every remaining gap are favorable. The gap
is a level-two maximum flanked by level-one minima on $V$, as
in 03-uniform. For a minimum with at least two hits, retain the
singleton argument there. For an empty minimum retain the pure
base argument. Use the same $8D$ allowance for quadrilaterals.
**Do not discard a maximum merely because one neighboring
minimum has a single hit.** A nonempty minimum with at least two
hits still gives an active supporting label with an internal
white interval. Also, either endpoint label having such an
interval suffices to continue the original proof.

Discard only when neither label has such an interval. Pay
one half for each minimum.

* A one-hit minimum has an adverse crossing at the end away
  from the maximum. Use half the corresponding nonempty
  flank. The other end is favorable, so the maximum using
  this payment is unique. This flank has level one, unlike
  both level-two flanks used earlier.
* An empty minimum gives a pure triangle. Its apex is adverse
  on the label at the maximum end. This label has no initial
  singleton, so use one half of its incidence with that apex.
  There are at most $w$ such incidences. Each determines the
  triangle in the low lift by the sector with both incident
  forms positive. Its base endpoint on this label then determines
  the adjacent maximum uniquely.

Total charges are at most $(2w+w)/2$ apart from quadrilaterals.
The rest of 03-uniform needs just one label with an internal
white interval. Its order from the supporting side toward the
chosen endpoint is determined by the one negative nonincident
form there. In particular this step does not need a singleton
exit in the minimum on the other side. The old allowance $30D$
and the extra $4D$ prove the claimed bound on $C$.

## Combination

It follows that
$$
 A'=\tfrac32w+U+W-Q+3\delta-\alpha+34D\ge0.
$$
This time the two counts alone suffice. Substituting
$b=a+w+R-Q-\alpha+\gamma$, $Z=a+b+R+\gamma+u$ and the
definition of $U$ gives the identity
$$
 \mu=A'+T_0+q/2-50D-k+2R-Q/2+u+2\gamma.
$$
Since $k\le D$ and $Q\le2R$, this proves the estimate.
