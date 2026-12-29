# Homogeneous shells for 1983-5 · 2026-12-29

Candidate proof of sharpness for quintics with five distinct real directions at infinity. The construction gives six maxima, zero minima and ten saddles, all finite and Morse. The index formula gives the upper bound six for this leading type even with degeneracies, by Morse perturbation preserving any chosen finite list of strict maxima in small disjoint disks.

Let A,B be homogeneous of degrees d−1,d, simple and relatively prime. In a directional chart v=(1,t), nonzero radial stationary points of A+B occur at r=−(d−1)A(v)/(dB(v)). The critical value along these points is a positive constant times

    R(t) = (−1)^(d−1) A(v)^d / B(v)^(d−1).

The radial second derivative has sign opposite R. Thus any positive nondegenerate maximum of R gives a planar maximum. A negative maximum or positive minimum gives a saddle by the Schur complement. Away from AB=0 the angular derivative reduces to W=dA'B−(d−1)AB', a binary form of degree 2d−3 (the highest term in the chart cancels). Consequently 2d−3 distinct angular critical points in these gaps imply simplicity and exhaust the nonzero points.

If P has degree d−1 and leading form A, pass to P+εB for sufficiently small ε>0. Every previous Morse critical point persists. Scaling x=u/ε and multiplying by ε^(d−1) gives convergence on compact sets with all derivatives to A+B, so all these outer Morse points also persist. The two groups are disjoint since the outer radii escape. Their combined count is d²−2d+1 if P had the full count.

Choose a quartic A4 with four distinct real projective roots. In one negative gap place all three roots of A3. A cubic P=A3+lower terms with four real Morse points and one maximum exists by translating the three linear factors so they bound a triangle, then choosing sign for positivity inside. The vertices give three saddles and the interior gives a maximum, simple by Bézout. Now append εA4. For −A3⁴/A4³ the gaps between the three A3 roots give two positive peaks. Each of the three A4 gaps containing no A3 root gives at least one stationary point by equal-sign divergence at both ends, a saddle by the sign criterion. This accounts for all five outer points.

In one positive A4 gap choose coordinates so the gap is (0,1). Use quintic A5 with roots −δ,−2δ and 1+δ,1+2δ,1+3δ in this chart. For small δ>0 these two clusters lie in the adjacent negative gaps. The ratio A4⁵/A5⁴ at δ and 1−δ tends to positive infinity (orders −3 and −7), whereas at 1/2 it stays bounded. Here take the monic dehomogenization of A5. Hence two positive peaks separated by a positive minimum occur inside this gap. Another positive peak occurs in the remaining positive gap. Between consecutive roots in each cluster the ratio is negative and tends to negative infinity at the ends, giving three more saddles. All seven positions are distinct, so all are simple. Appending a sufficiently small multiple of A5 as above yields the claim.

A further even step is always possible from a fully split leading form, by compressing all its roots into a negative gap of a new fully split even form. This adds d−2 maxima and d−1 saddles by the same counting argument, giving sharpness also for degree six with six real directions. Extending the odd step to arbitrary degree or fewer leading roots requires further work.

## Extension to every fully split degree

For any d≥2 the sharp maximum with d distinct real directions is (d−1)(d−2)/2, and every critical point can be real and Morse. Degree two is an indefinite quadratic. The even step above works for any prescribed simple fully split form, since any finite set of real projective points fits into an arbitrary open arc by an invertible projective-linear transformation. This freedom allows a special even leading form in the next step.

For d=2m+1 choose A with 2m simple real roots and positive leading coefficient in t. Take B of degree 2m+1, its roots all in the negative intervals of A. We construct the ordered list of both sets on the real line. A cluster D_j has 2j roots of A and 2j+1 of B, in the following order, where a letter represents a single root.

    D_1 = A B B B A.
    D_j = D_{j−1} (A B B) A.

Use D_m. The positive bounded intervals between consecutive A roots separate D_{j−1} from the displayed parenthesis for some 2≤j≤m. In each such interval force two positive peaks as follows. Place the left child inside [0,δ], the parenthesized child inside [1,1+δ], and the final A at 2 in coordinates local to D_j. External factors are fixed and bounded away from zero on this local interval. For R=A^d/B^(d−1) evaluated at 2δ and 1−δ the respective powers of δ, up to factors bounded above and below by positive constants, are

    2(j−1)d−(2j−1)(d−1) = 2(j−1)−2m < 0,
    d−2(d−1) = 2−d < 0.

The middle value at 1/2 stays bounded. The estimates are uniform in all internal placements, so one may fix δ first and then recurse inside the left child by positive affine rescaling. Previously secured inequalities persist. Vanishing at both endpoints forces the two peaks and an intervening trough.

The exterior projective interval gives at least one further positive peak. The negative gaps give 2+(m−1)=m+1 negative peaks between consecutive B roots. Together there are 2m−1 positive peaks, m−1 positive troughs and m+1 negative peaks. Their sum 4m−1 exhausts the angular equation, proving simplicity, including for m=1. Thus the odd step also adds d−2 maxima and d−1 saddles. This proves the claim by induction. Slot 15 independently found a distinct geometric-progression construction for this odd step.

## Every even degree and every leading count

Let d≥4 be even. Choose the preceding fully split odd step and move its roots into a small interval by projective transformation. Choose k≥2 even real B roots outside, so the sign of B on the A roots is negative. In the mixed interval between the first A root and the adjacent B root place (d−k)/2 almost-real distinct conjugate pairs of B, with distinct fixed centers and sufficiently small imaginary parts. The ordinary d−2 positive peaks between adjacent A roots and k−1 stationary points between adjacent B roots remain forced. In the mixed interval the positive ratio −A^d/B^(d−1) blows up at the B end and tends to zero at the A end, and becomes arbitrarily large at each pair center while staying bounded at fixed intermediate points. Each pair therefore contributes a peak and a trough. This exhausts all 2d−3 angular roots. The number of new maxima is d−2+(d−k)/2, attaining the index bound.

For k=0 choose negative definite B with all d/2 conjugate pairs almost real in one projective gap between consecutive A roots, with distinct centers. In that gap, positive peaks at least d/2 in number alternate with d/2−1 troughs, and all other d−2 gaps give positive peaks. This again accounts for all 2d−3 roots and yields d−2+d/2 maxima. Combined with the previous (d−2)(d−3)/2 maxima this attains ((d−1)^2+1)/2 for strict maxima without any restriction at infinity. Degree two follows directly.
