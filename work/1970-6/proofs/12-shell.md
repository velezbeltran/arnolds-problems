# [1970-6](../../../catalog/1970/1970-6.json) · Multiplicity argument audit

29 December 2026. **Pass on the stated scope.** I read the draft with SHA-256
~~~
be1cf09f0991866c3c7b2c9d7b07a239979c4656162d9d2988d7d8ec3ab3a748
~~~
§13, lines 1647–2039, together with the corresponding statements in the abstract, guide and referenced two-wave and regular-circle criteria. This verdict assumes the earlier density, index and conjugate-interval results as stated. It does not independently audit the square absence certificate, the other parts of the guide or the later appendices.

## Two tests and cutoff

Rescaling and the complex harmonic test preserve the sign. In particular one first approximates the strict negative witness in the continuous relaxed form, then fixes a frequency for that approximation and only then dilates the cutoff. The invariant term has no transport derivative. The dual inequality is strict since the proposed gain gives \(\|\nabla h\|^2>\|w\|^2\). The non-shear hypothesis for the density argument is met even with only two independent directions.

I get two equal cross contributions \(-2\alpha d v\) in the gradient cost of the first test. The second uses \(\int a=0\); its two cross terms total \(4d C\) after division by \(d\), by integration by parts. For the mixed moment the expansion gives \(-2m^2+2(m-n)m+2sv\), hence the displayed \(2(sv-mn)\). The discarded terms are zero by sign symmetry. The chord count is valid for arbitrary phases since the zero sum is separated first and a nonzero midpoint fixes the pair on a circle, including a doubled point. The fourth-moment estimate includes the constant \(s^2\) separately. Combining the inequalities gives exactly \(4-10d-4d^2\).

For the reduced basis, reducing the second coefficient and then the horizontal component yields squared length at most \((|a_1|^2+|a_2|^2)/4<|a_2|^2\) if the second coefficient is nonzero, or a shorter first vector if zero. The nonnegative weighted identity also covers an orthogonal basis with zero third weight. The excess estimate follows from monotonicity of \((u-2b)/(u-b^2)\) and \(1+u-2b\) on \(u\ge2b\). The diagonal bound uses both diagonal entries of the covariance in the third direction's frame. I recovered the coefficients \(2651/729,-4,25787/23328\) and minimum \(336889/61842528\) by rational substitution. This excludes equality at the cutoff.

## Geometry and small shells

I verified that below the cutoff the square only needs eigenvalue five for at least three directions. The coefficient table for the two triangular shells agrees exactly with substitution in the matrix formula. Distinct unordered pairs require both orders inside the square and equal sharing over the two ordered entries. Equal indices and equal signs give a single term and the denominator sixteen. A zero output frequency has zero numerator, including if a shift hits the origin exactly.

With \(M>4/27\) the vertical spacing is strictly above \(1/3\), so no boundary third row occurs. If only three rows are active and there are at least three directions then the horizontal pair and both upper intersections must occur. Their difference forces \(2t=m/N\), regardless of phases. The strict \(m>N\) contradiction follows from \((N+1)^2>N^2+1\). For \(m<N\) the averaging is over an entire finite character cycle, even when \(m,N\) have common divisors. The two chosen vertical circles are disjoint leaves of the primitive horizontal phase map and enclose an annulus. A separating regular level must have an essential component. For \(m=N\) the range separation for a unique largest amplitude follows from
\(|R(v)|+|R(w)|\ge a|e^{iv}-e^{iw}|\)
and strict positivity of each radius. The two winding graphs therefore have nonzero transverse derivative and their finite lifts remain essential. The \(N=1\) case really is the full triangular first shell, since the horizontal primitive and the upper-row point have determinant equal to the basis area. All remaining cases have \(r\le1/2\).

In the three-row gain the four sign choices per oblique direction in rows \(\pm b\) have distinct frequencies, since \(0<t<1\). Their average squared frequency is \(2+r^2\). In row zero the \(m=1\) side at frequency zero has zero coefficient. For \(m=N>1\) the two side gains indeed cost \(\nu^2r^2/2\) together. The final bound uses the positive slope \(3/16-5/36\) in \(\nu^2\) after setting \(r=1/2\). Both strict margins hold at the stated boundaries.

## Five rows

Checked the source and reran the three certificates with hashes as follows.

* [16-five.py](../experiments/16-five.py), SHA-256 prefix 3835dc2ae64b70ea. Python 3 gave 81 forms, 409 accepted leaves and maximum 72. Completing the square gives the index bound six including both signs and the boundary \(r=1/5\). The three projectively distinct directions determine the form. Supersets of potentially occupied rows cause no problem since zero masses are permitted. The row update after column averaging includes the correct midpoint diagonal.
* [00-gram.py](../experiments/00-gram.py), prefix df9060979e5f5aae. Python 3 confirmed all 81 forms with one positive combination.
* [17-five.cpp](../experiments/17-five.cpp), prefix b2240f69fa0c3f51. The stated C++20 build with assertions and undefined-behavior sanitizer gave 666 boxes and minimum pivot \(5905346/2^{32}\). The horizontal inequality gives \(t^2\le.26<.51^2\). Discarding one duplicate at \(t=0\), the endpoint conventions, and lowering the multiplier at small shifted lengths all preserve validity on genuine representatives. Dividing by \(|k|^2\) before interval evaluation removes the horizontal singularity. The grid bounds enclose the closed box, signed products are widened before evaluation, reciprocal and square-root bounds round outward, and all off-diagonals in the lower matrix stay nonpositive. Subtracting the upward-rounded loss is conservative on nonnegative vectors at each pivot.

The abstract's sole unsettled shape for three or more waves is consistent with the proof. A minor clarification in the guide would restrict “only the two analytic tests” explicitly to the positive assertions for three or more directions. The low two-wave cases also use the preceding pair theorem, and absence for the equal square first pair uses its own computer-assisted theorem. The text of §13 already distinguishes these.
