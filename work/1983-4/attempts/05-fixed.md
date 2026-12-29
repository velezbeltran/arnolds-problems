# 1983-4 · The remaining reflection case at 32 · 29 December 2026

[Record](../../../catalog/1983/1983-4.json) · English scan pp. 50 and 423.
This candidate argument supplements the [reflection case without fixed
lines](05-mirror.md). It adapts the first-half search designed by
reviewer 01. The key additional constraint forces the bases of the
triangles at every exterior vertex on the mirror. The
[second verifier](../experiments/05-fixed.cpp) uses the same exact
integer certificate test as the first.

## Geometry at the axis

Assume 32 distinct lines attain imbalance 172, with an affine
involution permuting the lines. As before we have projective simplicity,
nine parallel pairs, fourteen single directions, \(D_a=0\), \(D_p=2\),
and all double hits on infinity flanked by black intervals. A half-turn
would force the fourteen single lines through its center. For a
reflection take the axis to be \(y=0\). The axis cannot itself occur,
as a pair of interchanged lines meets on it projectively. Apart from
that axis only vertical lines can be fixed. By parity and projective
simplicity the remaining case is two fixed verticals \(x=a,b\), with
\(a<b\). No horizontal pair can occur since the other eight parallel
directions come in reflected pairs.

Write the 15 nonvertical reflected pairs in the form
\(y=\pm s_i(x-c_i)\) with \(s_i>0\). Their vertices on the axis are
distinct and avoid both verticals by simplicity. On the axis the
exterior intervals \(x<a,x>b\) are white and the strip between them
is black. Indeed near the vertical direction at infinity, both exterior
sides are black, hence the strip at large positive heights is white.
Going down to the axis within the strip crosses 15 nonvertical lines.

There is exactly one vertex in the strip. An invariant chamber meeting
the axis there is bounded, since the strip bounds its horizontal extent
and any reflected pair bounds its vertical extent near the axis.
Its black triangle must have a fixed side. Thus there cannot be two
consecutive vertices strictly inside the strip. There cannot be none
either, since the chamber would then have both verticals as sides and
could not be a triangle.

At every exterior vertex the upward sector is black and is a triangle.
Indeed it cannot be a wedge since the nearer vertical enters it at
a finite height. The base line must have absolute slope strictly
smaller than the slope of the two arms, as it meets both upward rays.
Thus the unique shallowest pair has its vertex in the strip. Call
that vertex \(c_*\) and its absolute slope s. No other pair ties it.

The two directions neighboring the vertical must be paired. Otherwise
the steepest pair is unique. The highest line on the far left then
remains highest until a since the black upper exterior wedge has the
vertical as a side. Likewise the highest line on the far right remains
highest back to b. Those two lines are reflections, so their order
changes between a and b. Their vertex would therefore be the unique
one in the strip, already occupied by the shallowest pair.

## All exterior triangles use the shallowest pair

For \(x<a\) write \(H(x)=s(c_*-x)>0\). I claim every upward triangle
with vertex to the left of a has its base on H. The same assertion
on the right uses \(s(x-c_*)\). Prove both at once by increasing
absolute slope of the exterior pairs, resolving ties arbitrarily.

Take a proposed triangle on the left. Its whole base is strictly to the
left of a, as no side can cross the vertical and there are no triple
points. If the base is not on H, then along that base each of its two
endpoints must lie strictly below H, since both arms start below H
and cannot cross it. A base from an earlier pair with vertex on the
right is impossible. That pair's upward height exceeds H throughout
\(x<a\) because its vertex is farther right than \(c_*\) and its
slope is larger than s. A base from an earlier pair on the left is
also impossible. Its points of positive height below H are exactly
on the two open upper sides of that pair's triangle, by induction
and linearity along each ray. The new contacts would cut those sides.
This proves the claim. Reflection gives the corresponding downward
triangles. In particular for every exterior pair both contacts with
its lower cap are consecutive along that cap.

## Half of a reversed sweep

Sweep by increasing y, using x as the ordered coordinate. All lines
are graphs \(x=m_i y+b_i\), including the fixed verticals. The leftmost
gap is white, since at fixed y it has the same color as the far left
end of the mirror axis. Thus black gaps have odd numbers of lines
to the left. In the masks of [05-mirror](05-mirror.md) the central
double is the vertical pair, with both neighboring directions paired.
This forces mask 85. In slots 0 through 31 from left to right, the
parallel pairs start at \(1,5,9,13,15,17,21,25,29\).
The two verticals are labels 15 and 16, and the shallowest pair has
labels 0 and 31. Reflection permutes labels by the reversal restoring
the order inside each parallel pair. This is the function rev.

As in the other sweep, commute the first even exchanges to the prefix
and group each odd exchange with its two following even neighbors in
a block \(K_i\). There are 157 odd exchanges. Choose simultaneous
disjoint exchanges off the mirror in mutually reversed order at
opposite heights. At height zero there are 14 even exchanges at
exterior vertices and one odd exchange between labels 0 and 31. Indeed
the left and right exterior intervals on the axis are white, the
middle one black. Thus 78 odd exchanges occur below the axis, the
central one at the axis, and the same 78 indices in reverse above it.
The grouping retains this order. Commuting disjoint blocks below
the axis is accompanied by reversing those commutations above it.

Immediately after the 78 blocks the slots consist of reflected
even-odd pairs, except for four consecutive slots
\((15,0,31,16)\) starting at an even index. To see this directly,
take all even exchanges at height zero before the odd one. Each is
preceded by the last base contact of its downward triangle and so
belongs to a block below the axis. For every other even rank no
even exchange can be pending at this moment, since the upcoming
central odd swap is its neighbor. Thus the normalized block boundary
gives precisely the indicated permutation.

## Why the extra pruning is necessary

For a crossing between labels a,b below the axis, their reflected
partners must still have their initial relative order until their own
crossing above the axis. For an axis crossing the reflected pair is
the pair itself. This gives the test legal, including the requirement
that a,b are in strictly increasing slope-group index. The odd step
within any of the first 78 blocks cannot itself exchange reflected
partners.

Write one block as \((a,b),(c,d)\to(c,a),(d,b)\). If a,c are
reflections then their exchange is a left or right exterior axis vertex.
Its last neighboring exchange before it is the base contact of the
downward triangle, so b belongs to the shallowest pair. It can only
be 0, as b moves right. Conversely 0 begins in slot one after the
prefix. Every block touching it moves it two slots right, as 0 cannot
move left. If there are r exterior vertices on the left then 0 ends
this half in slot \(2r+1\). Thus exactly r blocks have b equal to 0.
All r vertices on the left already require such a block, since their
downward bases lie on the left branch, label 0. Hence b equals 0
if and only if a,c are reflections. Likewise c equals 31 if and only
if b,d are reflections. These cases cannot coincide, as labels 0 and
31 meet only at the central odd exchange.

Once a reflected pair closes at the axis it stays in its two slots
to the end of this half. Its two labels have no remaining crossing
below the axis. Thus all labels on the left of a closed pair already
form a reflection-stable set, containing either both verticals or
neither. The same holds on the right. This explains the tests on
the prefix or suffix around a just-closed pair. The terminal check
and the least commuting representative rule finish the enumeration.

The complete word reconstructed with the reversed half has 487
crossings. Each bracket sign, including those involving the line at
infinity, is computed as in 05-mirror. For this sweep use rev instead
of the uncorrected reversal in averaging the logarithms. The two
parallel direction indices in an infinity bracket still reverse as
\(j\mapsto22-j\). Every selected inequality and its reflected version
are checked separately before applying the integer dependence test.

## Reproduction

Keep both C++ sources together. From the repository root the command is

    clang++ -std=c++17 -O3 -Wall -Wextra -Werror work/1983-4/experiments/05-fixed.cpp -o /tmp/arnold-05-fixed
    /tmp/arnold-05-fixed

The intended acceptance criterion is full coverage and zero exit status.

On Apple clang 16.0.0 arm64 this visited **1697344223 states**, found
3220 words, printed **verified 3220 of 3220** and exited zero in 301
seconds. The run used 05-mirror.cpp at SHA-256 prefix 345e446f47d3
and 05-fixed.cpp at dd5848d70418. The archived 05-fixed.cpp at
c4d31ca9ad8e differs by removal of blanks on one empty line.

Thus, subject to the two finite checks and reductions, a ceiling
arrangement at 32 has trivial affine symmetry group. The group acts
faithfully on the finite vertex set, which contains a noncollinear
triple. An even-order element would yield an involution. An odd-order
element fixes a point by averaging its orbit and preserves an inner
product by averaging. A nonidentity such element becomes a rotation
in suitable coordinates, and every line would have orbit size its
full order. No odd order above one divides 32. This conclusion does
not exclude asymmetric realizations with other crossing data.
