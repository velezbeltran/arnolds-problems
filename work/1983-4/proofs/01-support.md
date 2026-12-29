# [1983-4](../../../catalog/1983/1983-4.json) · Supports of connected groups of flips

**Candidate proof, 29 December 2026 UTC.** From the 171 witness in
the [paper](../paper.tex), a path to a straight arrangement of
imbalance 172 requires **at least twenty-two** individual projective
triangle mutations. Changes of affine chart are free. Intermediates
may be simple pseudoline arrangements with transported signs. This
strengthens the [ten-flip bound](00-flips.md) for the geometric
mutation model and gives no existence conclusion. In particular,
the argument uses actual local triangle mutations, beyond their
numerical mark counts.

## Cluster lemma

A flip has three line labels. Connect two flips of a sequence if they
share at least two labels, and call a connected component a cluster.
The support of a cluster consists of all line labels it uses. A
cluster of $k$ flips has support size at most $k+2$, by adding flips
in connected order.

Any cluster can run first, preserving every flip's change to the
signed excess. Indeed, consecutive flips sharing at most one label
commute. Their sets of three pair intersections are disjoint. To see
the locality explicitly, take the triangle for the inverse of the
first flip and the triangle of the second in the intermediate
arrangement. They share no vertex and hence have disjoint closures,
since a shared edge would have shared endpoints. The two operations
therefore take place in disjoint small neighborhoods. Reversing their
order preserves all triangle colors and yields the same arrangement
up to isotopy. Repeated interchanges bring any chosen cluster to the
front without changing its internal order.

Run such a cluster first. Omit coordinates in its support $T$.
All its mutations take place in the *same* sign region of the lines
outside $T$. In fact all three intersections involved in one move
have the same outside signs up to simultaneous reversal, and the
small disk of the move avoids the outside lines. The outside signs
of a particular pair intersection do not change through the cluster.
Thus flips with a common pair reach the same outside region, and
connectivity propagates the assertion.

Write $j$ for the number of deletions of white triangles minus the
number of deletions of black triangles in this cluster. Recall the
initial black faces include eight quadrilaterals and otherwise only
triangles. Mark each black face of degree $d$ with $d-3$ marks.
If $j>0$, at least $3j$ initial quadrilaterals must lose an original
white neighbor sometime in the cluster. Indeed the total mark count
decreases by $3j$, as in [the local flip rule](00-flips.md), whereas
a quadrilateral whose neighbors all persist keeps its four original
adjacencies and can never itself be deleted. More explicitly, among
surviving labels no edge is destroyed by a mutation unless it is an
edge of the disappearing triangle, in which case one label does
disappear. Consider the first deletion of an original neighbor at
each of the selected quadrilaterals. This is a local mutation
affecting that quadrilateral, so all the selected black labels agree
on the complement of $T$ after suitable simultaneous-sign choices
per face.

Moreover **every original side label of each such deleted white
neighbor belongs to $T$**. Otherwise an original vertex on that
side is an intersection involving a line outside $T$. Its four
sectors keep all their original labels because none of the mutations
passes through that pair intersection. Thus the white label cannot
disappear.

## Integer check and conclusion

Use the initial topes and notation of [00-flips](00-flips.md).
For each selection of $r=3$ or $6$ marked labels, fix the sign
representative of the first and try both representatives of every
other. The union of coordinates differing from the first is mandatory.
For each selected label adjoin the complete original side set of one
of its four possible white neighbors. Minimize the union size over
all choices, allowing different selected labels to use the same
neighbor. The [short integer check](../experiments/01-support.py)
uses projective Hamming distance one to identify the sides in the
straight input, exactly as justified there. Run from the repository
root with Python 3.10 or later and assertions enabled.

    python3 work/1983-4/experiments/01-support.py

| Selected faces | Minimum sizes with counts in parentheses |
| --- | --- |
| 3 | 11 (8), 12 (8), 18 (8), 19 (24), 20 (8) |
| 6 | 20 (4), 26 (4), 27 (20) |

The signed projective excess changes from 159 to either 163 or
$-163$ by the equality conditions of the draft. The latter takes
at least 161 flips. For the former, the cluster contributions $j$
sum to two. Every positive contribution is at most two, since the
cluster can run first and only eight marks are initially available.
If some cluster contributes two, its support has size at least
twenty, requiring eighteen flips. Otherwise at least two clusters
contribute one each. Each has support size at least eleven, requiring
nine flips apiece. This proves the preliminary bound. At eighteen flips these
support inequalities leave equality cases and do not certify a path.

## Excluding equality

A second part of the same checker excludes all tight supports and
raises the bound to **twenty**. A cluster of contribution $j=1$ with
nine flips, or $j=2$ with eighteen flips, must have support size
exactly $k+2$ in the notation above. Every triple therefore occurs
only once, since in a connected ordering every flip after the first
adds a new label. Also exactly $3j$ original quadrilaterals lose
an original white neighbor. The same union test for $3j+1$ labels
finds no support at the respective limits 11 and 20. Hence the
$8-3j$ final marks after this cluster runs first are all committed
to the untouched quadrilaterals. Every initially black triangle
that persists must still be triangular at that endpoint.

Call a pair frozen if its intersection cannot participate in any
flip of this cluster. Freeze every pair involving a line outside the
support. Iterate the following two operations.

1. In an initially black triangle with two frozen vertices, freeze
   the third vertex. Indeed the edge between the frozen vertices
   stays present throughout, because its endpoints cannot switch
   order with any crossing. The adjacent black sector therefore
   retains its label. At the endpoint it is triangular and the side
   directions out of those same two vertices are fixed, so the same
   third pair intersection closes the triangle with its original
   signs. To see this for oriented signs, lift the retained edge
   consistently to the sphere. At its third vertex each line other
   than the triangle sides has the sign on the retained edge, and
   the line of the retained edge has the sign of the adjacent black
   sector. Equivalently, the two departing sides follow the same
   rays and meet without any intervening crossing. The vertex lift
   can be tracked by the ray on either departing side from its
   frozen endpoint, since it cannot pass through that endpoint.
   Each mutation of the pair would toggle one sign at the vertex,
   the sign of the third line of the flip. No such sign could
   toggle back, by uniqueness of triples.
2. A possible triple must avoid all frozen pairs. On each of its
   lines, its two intersections must also lie in the same open
   interval cut out by the frozen vertices on that line. Neither
   can pass a frozen vertex and they must be consecutive at the
   mutation. For the test compare their initial signs restricted
   to the lines meeting this line at frozen vertices. They must
   agree up to simultaneous reversal, since the interval contains
   no such crossing. Freeze any pair in no remaining possible triple.

At $j=1$ the 32 possible supports all freeze completely, as do all
16 supports at $j=2$. A support with every pair frozen cannot have
any flips. Thus eighteen flips are impossible and nineteen has the
wrong parity. The next case allows repeated triples and larger
supports, so this test alone does not settle it.

## The twenty-flip case

The final part of the checker excludes twenty flips. We may assume
a shortest path. By the preceding bounds and parity, a positive
cluster with $j=1$ needs at least eleven flips. Thus a twenty-flip
path requires just one positive cluster of contribution two.
Write $s$ for its support size and $k$ for its length. We have
$20\le s\le k+2\le22$. Seven initial quadrilaterals cannot be
touched in this support by the same union test. Again there is no
available final mark on any originally triangular black region.

Here is a useful observation due to slot 05. The slack $k+2-s$ of
a connected cluster dominates the slack of every connected subset,
by ordering the subset first. **At slack at most two a shortest
path cluster has no repeated triple.** Indeed choose a line outside
the support as infinity and choose a closest repetition of a triple
$ijk$ in the cluster, running the cluster first. If every intervening
flip commutes by disjoint pair sets, the two copies cancel. Otherwise
some intervening flip uses a fourth line $l$ and two of $ijk$.
On line $i$, the crossings with $j,k$ are consecutive at both
occurrences of $ijk$. The crossing with $l$ therefore changes order
with both or neither, so $ijl,ikl$ have equal intervening parities.
The same argument on $j$ gives the same parity for $jkl$. By shortest
repetition these intervening triples each occur at most once.
Hence all three occur, giving a connected subset of five flips on
four labels, of slack three. This contradicts the bound.

The freezing test thus still applies. Additionally we freeze every
pair whose sign pattern outside the support disagrees with the chosen
marked group up to reversal. No flip of this cluster can touch such
a pair. At support limits 21 and 22 we pad the mandatory unions to
the indicated size, considering all supersets. This is a relaxation
since it only removes constraints. At 21, all 176 tests freeze
completely, excluding all $s\le21$. At 22, 876 of 884 tests freeze
completely, leaving eight cases with $s=22$, $k=20$ and zero slack.

### Edges forced by four-line restrictions

Decone at a line outside the support. For any flipped triple $e=ijk$,
consider its initial bounded triangle in this three-line restriction.
If another line $l$ cuts it on sides $i,j$, then **$ijl$ must flip
before $e$**. Otherwise, to make the two crossings consecutive on
each of $i$ and $j$, both $ikl$ and $jkl$ must occur before $e$.
This gives three connected flips on four labels and positive slack.
The cut is tested by the lone vertex whose sign at $l$ differs from
the other two. In the opposite direction, if $ijk,ijl$ both occur,
one such cut relates them. No other triple on the four labels can
occur. If $ijl$ is first, along each of $i$ and $j$ the crossing with
$l$ must initially be between the mutual intersection and the
crossing with $k$, since the first swap must permit the second.
Thus $l$ cuts the original $ijk$ triangle on $i,j$.

Start with all triples of the support avoiding frozen pairs. For each
triple close under its forced predecessors. Discard it if the closure
uses any forbidden triple or has positive slack, since this closure
is connected and the whole cluster has zero slack. Join surviving
triples by undirected edges for all these direct cut relations.
By the converse, the actual cluster occupies a connected subgraph.
It has only twenty vertices.

For each selected initial black label take as its target set all
surviving triples whose initial bounded triangle contains an original
white neighbor. This means simply that the three signs of the neighbor
in the chosen decone agree with those of the bounded triangle. Each
target set must contain a cluster vertex. Indeed when the white
neighbor is deleted, it lies in the bounded triangle of the deleting
triple. That triangle has the original three signs since the order
of its own crossings has not changed before this unique flip and
infinity is untouched. The checker computes the largest pairwise
minimum distance between the six target sets by breadth-first search.
In all eight cases that distance is 24, exceeding the maximum 19
possible in a connected subgraph of twenty vertices.

This proves the bound of twenty-two. It uses neither a search
through realizations nor a claim that the bound is attained. With
more flips the tight four-line argument can fail, and the method
does not settle the unrestricted 32-line maximum.
