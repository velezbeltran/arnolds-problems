# [1983-4](../../../catalog/1983/1983-4.json) · Distance to a better 32-line arrangement

**Candidate proof, 29 December 2026 UTC.** From the 32-line integer
example of imbalance 171 in the [paper](../paper.tex), reaching a
straight arrangement of imbalance 172 requires at least **ten**
projective triangle flips. Changes of affine chart are free, and
we even permit simple pseudoline mutations between realizable
endpoints. This obstructs short local searches. The existence of a
172 example is still undecided here.

## A constraint on any sequence of flips

Take an even number $n\ge 6$ of oriented projective lines in simple
position, using homogeneous forms. A region has a sign vector modulo
simultaneous reversal, also called a projective tope. Use the distance
between two vectors given by the lesser of their two possible Hamming
distances. This is a metric on the quotient since complementation is
an isometry. Fix the colors by parity of positive signs and call one
parity black. Reorienting a line along a deformation is unnecessary.
Projective changes of coordinates preserve the comparison, and one
can transport the labels continuously.

A triangle flip contracts a triangular face through a triple crossing
and reopens it on the other side. The old triangle disappears and a
new one of the other color appears. The three adjacent faces across
edges lose one side each, while the three faces opposite the vertices
gain one side each. This follows by following the three crossings in
a small disk with six outgoing half-edges, with everything outside the
disk unchanged. All six surviving regions retain their sign vectors.
The operation works identically for pseudolines carrying sign vectors.
Every face has at least three sides, since two projective lines cross
only once. The result below also applies to a sequence specified purely
by these sign and incidence rules.

Put $s-3$ marks on every black $s$-gon. A flip deleting a black triangle
creates three new marks on the black neighbors of the new white
triangle. A flip deleting a white triangle removes one mark on each
of its three black neighbors. In particular every creation or removal
in a flip takes place at a black vector at distance one from the
associated white triangle vector. Choose arbitrarily among available
marks at the correct vector for each removal. The marks on a surviving
face do not move. A triangular face that disappears carries none.

Form a graph with one vertex per flip. A mark created by a flip and
removed later joins those two vertices. Each initial or final mark has
a separate terminal vertex, joined to the flip removing or creating it.
A mark that survives the whole sequence joins its two terminals.
Multiple edges are allowed. For a component with $p$ initial and $q$
final marks, $a$ creating flips and $b$ removing flips, we have
$$
 p-q=3(b-a).
$$
If $p>q$, take any two initial terminals. A simple path between them
passes through an odd number $h$ of flips because the first and last
remove marks and types alternate. The white vectors for consecutive
flips on this path are at distance at most two through their shared
mark. The initial terminals are at distance at most $1+2(h-1)+1=2h$.
Thus a component consuming a net $3j$ marks contains at least $3j$
initial marks and has an odd-length path in flip vertices long enough
to span their diameter. Its total flip count has the parity of $j$.

## Application

The [integer check](../experiments/00-flips.py) removes the common
shear from the input rows in the paper, then enumerates the four sign
vectors at every projective intersection by cross products. Each face
has a vertex and the signs determine a connected chamber on the sphere
before antipodal identification, by convexity. Two distinct topes are
adjacent exactly when their distance is one. Indeed a segment between
appropriately signed interior representatives crosses only that one
plane. Thus the distances give the face sizes.

| Color | Triangles | Quadrilaterals | Pentagons | Hexagons | Heptagons | Octagons |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Black | 320 | 8 | 0 | 0 | 0 | 0 |
| White | 0 | 8 | 25 | 123 | 7 | 6 |

This is a projective difference of 159. Of the eight initial black
marks, every three have diameter at least eight, and every six have
diameter sixteen. These are exact comparisons of eight binary vectors,
which in hexadecimal notation with the first input line in the low bit
are

    00000000  00000003  0033c000  0033f000
    00cc000f  00cc003f  3333fc00  3333ff00

By the two exact counts in the paper a 172 arrangement is simple
projectively with precisely nine parallel pairs, projective difference
163 and two majority marks. If black ceases to be the majority, the
signed projective difference must go from 159 to −163, at two units per
flip, which already exceeds our bound. Otherwise eight marks drop
to two. No component can have more final than initial marks since
a positive increase would be a multiple of three. The net loss of six
therefore requires either two components losing three each or one
losing six. In the former case each has an odd path with at least four
flip vertices, hence at least five. In the latter there is an odd path
with at least eight flip vertices, hence at least nine, and the component
has an even number of flips. Both cases require at least ten in total.

This argument does not count changes effected by a nongeneric
simultaneous crossing as one flip. It applies to actual sequences of
individual mutations. It imposes no limit on the complexity of a path
between distant arrangements.
