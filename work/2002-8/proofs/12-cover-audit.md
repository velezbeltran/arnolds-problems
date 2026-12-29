# [2002-8](../../../catalog/2002/2002-8.json) · Residue input and transfer · 29 December 2026

**Candidate proof audit.** For positive integral compositions and a fixed
irreducible order of rank at least four, I checked the following parts.

* [13-fourier, Fixed rational frequencies](../attempts/13-fourier.md),
  SHA-256 20f65f41483b31d96faac26519e81e98bbac9844c0e8d2b8c9714fdd55ba156d.
* Its input [13-positive-law](../attempts/13-positive-law.md),
  SHA-256 5fd861ce03ee5e71a00afe1391ab15930fe6ca7d847c2dbb30ca0fcae3265db9,
  for the full cone only.
* [11-incidence, §4](../attempts/11-incidence.md),
  SHA-256 f35040d7ed28817d42f20f5d1c34cd2cf71bd231eb7fc69eaf712ac024915ab9,
  through the profinite law for the count and normalized rows.

I found no gap in these steps given the cited stratum results and the
incidence and scale estimates of §§1–3. My prior obstruction in
[12-two-ended](../attempts/12-two-ended.md) concerns exact path
identifications. It does not obstruct an approximation by averaging
over distinct terminal height columns, the mechanism here.
This review does not cover later extensions to exact cyclicity or
direct sums. A quantitative error term remains beyond this transfer.

## Ergodicity on a connected component of the finite cover

I checked the saddle-connection norm and its continuity in
[Avila–Gouëzel–Yoccoz, Propositions 2.10–2.11, pp. 6–7](https://arxiv.org/pdf/math/0511614#page=6).
The norm of a real period variation cannot increase under forward
diagonal flow with horizontal contraction. The numerator scales by
the minimal singular value and the denominator by at least that much.
This uses the bijection on saddle connections. The reverse statement
holds for imaginary variations. Compactly supported smooth tests
extended by area normalization have bounded derivatives in this norm
on every compact positive range of areas. It is unnecessary for the
entire orbit or the image of a chart to remain in a compact set.

The two time averages therefore have uniform directional Lipschitz
bounds in a small period box. Their common limit exists almost everywhere
on the box by radial disintegration and the pointwise ergodic theorem.
For two independently chosen points the mixed-coordinate corner avoids
the same exceptional set by Fubini, so one gets a Lipschitz bound for
almost every pair. Taking averages over pairs of shrinking balls proves
the bound at every pair of Lebesgue points. The representative extends
continuously across local finite quotient charts. Invariance, first
almost everywhere for each time, then everywhere by continuity and full
support, passes to the ordered list on the finite fibers. Base ergodicity
follows from [AGY, Theorem 2.14, p. 8](https://arxiv.org/pdf/math/0511614#page=8)
by applying mixing to smooth compactly supported tests. Each entry
of that list is thus constant almost everywhere. The continuous lifted
function takes values in a finite set on a dense set and hence everywhere.
Connectedness gives constancy. This proves the needed cover ergodicity
without assuming transitivity of an entire frame fiber under monodromy.

For the integer shear step the upper-right entry of the displayed
three-matrix product is exactly zero when $n/r$ is integral, and
the lower-left entry tends to zero. Unitarity allows the unbounded
outer factors, since both fix the vector. Thus invariance passes to
rational positive diagonals and then the full diagonal group.

## From area to a residue in a period box

The proof of [DGZZ, Theorems 1.4 and 1.7, pp. 8–10](https://arxiv.org/pdf/1612.08374#page=8)
uses domination by the unrestricted grids, shear invariance, and a
known total limiting mass. These hold on the finite cover. For the
last assertion, after naming the diagram, positive saddle lengths
satisfy linear equations, and the half-open twist ranges are linear
inequalities. At fixed widths the parameter cell is convex. In a
transported frame every path of the relative basis can be represented
by vertical boundary segments and signed cylinder crossings. Hence
its real period stays fixed. The admissible lifts on that cell have
constant multiplicity. Naming and dividing with orbifold weights avoids
a varying multiplicity at symmetric points. Twist seams are lower
dimensional for each fixed width list. The count of lifts is bounded
by the degree of the cover independently of the widths. Thus the
summable volume majorant of 13-positive-law still applies. In that
majorant, thickening an integer point changes each positive saddle
length by less than half its value and changes the area by at most a
fixed factor independently of widths. This uniformity is essential.

Integer vertical shear preserves real periods in the transported
frame and all vertical widths and circumferences. Finite projection
ensures no escape of the unrestricted lifted grids. The resulting
proportionality constant on the area-one cover suffices by radial
differencing for the rescaled period boxes. Forgotten regular marks
cause no residual congruence obstruction on the full cone. Extending
the reduced lattice basis by paths to these marks gives a unimodular
coordinate change, which remains invertible modulo every fixed modulus.
A fixed polygon and the indicated suspension vector transport the
chosen local basis across the connected length cone. No identification
of unrelated components of the frame cover is required.

## Exact-total transfer

The occupation argument in 13-positive-law uses rational independence
to rule out a repeated position even in a closed-label coding. The
displacement relation would give a nonnegative nonzero vector in the
left kernel, impossible against the strictly positive height vector
in the image. Thus limiting stationary measures charge no endpoint.
Unique ergodicity gives uniform occupation over the cycles by compactness.
A fixed residue restriction preserves convergence in probability, since
its grid density is positive. For moving paths the terminal occupation
error is multiplied by at most $C/\delta$ using the extreme column sums.
Summation over cycles costs no factor of their number because the
normalized lengths sum to one. First return preserves the count exactly.

The uniform square estimate in §1 then permits replacement of the
test on the moving paths by its terminal value, including the part
near coordinate planes by exhaustion. The identity
$M^{-k}R^{-k}N=N^{1-k}$ yields the stated normalization. For the shell
of width $2\eta$ the congruence average contributes $P_Q(N)/Q$,
since the loop product is unimodular and preserves the residue means.
The shell volume and prefactors give exactly
$((1+\eta)^k-(1-\eta)^k)/(2k\eta)$ times the summed path volumes.
Keep the discarded mass fixed before choosing $Q$, then $\eta$, then
the total. No uniformity in a growing modulus is used. The resulting
periodic predictors form a uniform Cauchy sequence because every
residue at a fixed common period appears arbitrarily far out.

## Frozen manuscript §9 · update

I checked the changes to the geometric input in [paper.tex](../paper.tex)
SHA-256 d13fa939fb6af1b676973d5ae091045b314e0d8f4ce3d0728ce59e1108a43e02.
Section 9 is also identical to that of snapshot 3145132d8ff8.
I found no material defect. The earlier discussion of forgetting regular
marks and of a summable volume majorant describes the earlier attempts.
The frozen section handles both issues directly.

* [AGY, §2.2.1 and Theorem 2.8, p. 5](https://arxiv.org/pdf/math/0511614#page=5)
  permits positive integer angle multiplicities, including one, uses
  relative periods and supplies finiteness and componentwise ergodicity.
  [AGY, p. 7 immediately before Corollary 2.13](https://arxiv.org/pdf/math/0511614#page=7)
  supplies the thick-set compactness criterion in that setting.
  The transported finite basis and shear argument from the audit above
  applies unchanged with all marks retained.
* For a connected diagram, fixing any one edge coordinate reduces
  the length dimension $k-j$ by one because the positive solution
  witnesses a nonzero functional. Projecting to independent remaining
  coordinates gives a uniform $O(A^{k-j-1})$ count. The twist count
  cancels the denominators in the width bound for fixed lengths,
  including loops in the incidence graph. This gives both the stated
  width tail and $O(A^{k-1})$ for a prescribed vertical saddle length.
  Any saddle connection sent to vertical by an integral unimodular
  matrix is an edge since it has no interior mark. Discarding residue
  conditions here and summing over nonzero lattice vectors up to
  $\varepsilon\sqrt A$ proves tightness also on each finite cover.
  Radial differencing is legitimate since both residue and row tests
  use the original integral periods before rescaling.
* [Kontsevich–Zorich, Lemma 18, p. 30](https://arxiv.org/pdf/math/0201292#page=30)
  gives the one-cylinder differential in the unmarked component.
  Labelling along a path and placing the extra regular marks on the
  boundary preserves the one-cylinder property. With width one the
  incidence equations vanish and the positive length and twist cell
  has full dimension. [DGZZ, Corollary 1.15, p. 16](https://arxiv.org/pdf/1612.08374#page=16)
  concerns band counts on a full mesh, as used in the comparison.
  Neither the residue law nor fixed-total convergence is attributed
  to that corollary.
