# [1997-3](../../../catalog/1997/1997-3.json) · Independent review of the disk formalization

**Verdict.** `Arnold1997_3.not_diskAssertion` refutes the disk assertion
under the boundary convention below. I checked the
[location table](../../../book/locations.csv) against the
[English scan, p. 118](../../../book/arnolds-problems.pdf#page=133) and
the disk proposition in [paper.tex](../paper.tex). This review covers
only the disk assertion. The claim about other surfaces, the Martinet
examples and priority are outside its scope.

## What the statement requires

Write $p=(x,y)$ and $s=x^2+y^2$. The disk is $s\le 1$. At $s=1$,
the tangent space of the disk is the full plane. The boundary tangent
line is $xv_1+yv_2=0$, the kernel of $ds_p$, since $ds_p(p)=2$ there.
The printed hypotheses require a nonzero covector on the plane killing
this line. They allow $\alpha_0=0$. Likewise, $d\beta$ at a boundary
point is evaluated on the plane. Its pullback to the line would
vanish automatically.

## Independent sign and normalization check

Set $F=s(1-s)$ and $G=2-3s$. The coefficient pairs in the manuscript
are $\beta=(-y,x)$ and $\alpha=(P,Q)=(-yF+2xG,xF+2yG)$.
With respect to $dx\wedge dy$,
$$
\partial_x Q-\partial_y P=2F+2sF'=2sG=xP+yQ.
$$
The two terms $4xyG'$ cancel. The last expression is the determinant
of the rows $\alpha,\beta$ in that order. This identity holds at the
origin without division by $s$. At $s=1$, $\alpha_p(v)=-2(xv_1+yv_2)$
and $\alpha_p(p)=-2$. At every point $d\beta_p((1,0),(0,1))=2$.
This single ordered pair witnesses nonvanishing at each point,
including the center and the entire circle.

## Checks against the Lean statements

[Statement.lean](../lean/Statement.lean) imports only mathlib. I inspected
the elaborated `DiskAssertion`. It quantifies over smooth alternating
one-forms, requires the wedge identity on **every ordered pair** at
each point of the closed disk and asks for a point where the **whole**
two-form `extDeriv b p` is zero.

[Disk.lean](../lean/Disk.lean) uses continuous linear functionals.
Both witnesses are smooth on the whole plane, so the Fréchet derivatives
in `d` are genuine derivatives, including on the circle. Their restrictions
give smooth forms on the closed disk. No extension theorem for arbitrary
forms on a disk is needed to disprove the universal assertion.

I imported `Disk` in a separate Lean check. The origin and $(1,0)$
belong to the disk and $(1,1)$ does not. This last test distinguishes
the disk from the product norm unit ball. I checked both the interior
zero of $\alpha$ and the value of $d\beta$ there. At every boundary
point I verified the equivalence $\alpha_p(v)=0\iff xv_1+yv_2=0$.
Finally I derived the existence of a smooth pair with the radial value,
tangency, equation and nonzero derivative above, writing out the
Fréchet derivatives and products without using the project's predicates
in the statement.

In [Certificate.lean](../lean/Certificate.lean), `frontier_disk`
identifies the topological boundary and `boundary_velocity` shows that
all velocities of curves locally in the boundary satisfy the required
orthogonality. This direction suffices because the example kills every
perpendicular vector. The linear isometry `asAlternating` preserves
evaluation, and `extDeriv_on_pair` proves that mathlib's exterior
derivative is exactly `d` in this representation. In a separate import
I checked the converted form on radial vectors and boundary curve
velocities, the equation on arbitrary ordered pairs, and the values
$2$ and $-2$ for the two orders of the coordinate basis.

## Version and dependencies

I compiled the three sources to a separate directory with
`-DwarningAsError=true` using Lean 4.37.1 and mathlib `58f6e1abecd1`.
The SHA-256 prefixes were `930a1c009b37` for Statement,
`50fdaf7914a0` for Disk and `6fb8b2a91f5c` for Certificate.
`#print axioms` reported only `propext`, `Classical.choice` and
`Quot.sound` for `disk_counterexample`, `disk_refutation`,
`frontier_disk`, `boundary_velocity`, `extDeriv_on_pair` and
`not_diskAssertion`.
