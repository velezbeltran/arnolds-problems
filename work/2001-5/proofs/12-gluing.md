# [2001-5](../../../catalog/2001/2001-5.json) · Root and gluing audit

29 December 2026. **Candidate proof review.** I checked [paper.tex](../paper.tex)
at SHA-256 8bc13f7484402a7727bc104f21634a4b85d5a21097b9e22591a08f537c2f1311
through the small-degree formulas. I found no mathematical obstruction.
I contributed the recursive extension and closure results in
[12-roots](../attempts/12-roots.md), so this is a cross-check of the
article's implementation, not an independent verification of that input.
The [supplementary link argument](../attempts/12-ends.md) is separate.

* The exact phase gives the sign $(-1)^{N+1}$ multiplying $PW$.
  A positive gap after slot $j$ has $2m-j$ remaining negative
  half-sines even at a cluster wrapping around the chosen lift.
  A double insertion changes the slot count by two and ordinary
  gaps add upon its deletion. A full turn error in lifted sum would
  reverse the leading sign. The canonical window in the article
  prevents this.
* On a face of the gap simplex endpoint variations contribute
  zero. Strict interlacing of the displaced copies gives an angular
  sum gain strictly less than a turn even when there is just one
  nonempty gap. Isolated zeros of the analytic weight cannot
  invalidate the strict integral test. Continuity of the inverse
  holds through the activation of any number of unit factors.
* The analytic positive-weight coordinate works at a flat minimum
  too, since only a quadratic upper bound above that minimum is
  required. Dividing by the unit factors on an exact multiplicity
  locus avoids differentiating individual inside roots. The two
  cyclic shifts on log coordinates give positive combined determinant.
  More generally all cycles of the returning permutation on the
  support have the claimed common length. Unselected double copies
  do not create a parity change. This is essential for the boundary
  chart where precisely the odd nodes remain selected.
* In the recursion all simultaneous height-zero choices commute
  by labelling. When an arriving pair meets an existing multiple
  node, the inverse images of all copies in that block coincide.
  Equal positive heights cease to be distinguishable only if their
  angular positions coincide, an equivalence preserved on promotion.
  Closed chart gluing works in the labelled root space since there
  are finitely many pairing and sign assignments. The gap-sum rule
  applies at every stage and also preserves comparisons of
  nonconsecutive critical values.
* For the compact model, even after clusters merge one recovers
  the ordered list of depths for a fixed source cell by using the
  global multiplicities and padding it with the known number of lost
  pairs at depth zero. The phase convention recovers the full
  angular projection. Cell closures are therefore embedded.
  Reparametrizing by scaled partial sums preserves precisely the
  equality tests needed by the further order subdivision.
* For semialgebraicity the intermediate true angles need not
  be evaluated. Principal products wrap exactly when their
  arguments decrease strictly, including landing on one.
  Angular-order ties only permute labels with the same angle.
  On each recursive boundary the normalized integrals are primitive
  differences since the selected gaps have a single sign except
  for isolated zeros. The unchanged lifted sum and labelled gap
  correspondence determine the boundary input uniquely. Only at
  the terminal all-real step does the algorithm produce real
  lifted coordinates, and then by linear equations. Undoing the
  radial part changes no projected angle.
* The local Taylor-division map has bounded inverse on the disk
  algebra. Killing the directions $1,f,f'$ works for all the
  specified difference coordinates because the affected base
  values are equal. Root-centered cluster models give connected
  neighborhoods for a fixed branch using the convex labelled
  sets in the proof. Multiple nonreal roots remain allowed.
* In the sphere argument any supported position may be included
  among $2m+2$ cyclically alternating samples by beginning with
  its own run. Cofactor signs persist because minors cannot vanish
  on the ordered list. Barycentric deletion is well defined off
  the Fourier slice, and the normalized map has its indicated
  section. This agrees with the direct separator construction in
  my note.
* For the compact ball, the cotangent sum has no additional
  exponential term because all $2N$ half-sines already account for
  both extreme Laurent powers. A highest nonreal angle has its
  conjugate strictly below it, giving the claimed negative summand.
  The exceptional times of the ordinary complex discriminant are
  finite even on a whole weighted ray by the nonzero constant
  value at the pure top harmonic. Thus strict crossing at height
  one and continuity of its radius hold.
* The $N=3$ cyclic words and counts agree with the support rule.
  The square with half-turn over a circle also has one free real
  parameter from the nonreal weight. Counting a marked support
  slot and distributing the spare pairs gives the article's
  binomial formula. A repeat of even period has an even number
  of parity changes per period, yielding exactly the stated
  divisibility condition in the orbit count.

The source comparison in this audit is limited to the convention and
the maximal model in [Arnold 1997, §2, Theorem 3 and its corollary,
pp. 103–104](https://djvu.online/file/u83fFOgzJP5Hi). The stronger
claims concern the indicated normalized real slice.
