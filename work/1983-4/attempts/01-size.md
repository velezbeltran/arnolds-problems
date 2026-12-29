# [1983-4](../../../catalog/1983/1983-4.json) · How unequal can the separated groups be?

**Candidate proof.** In the setting of [odd separation](01-odd-separation.md), a projectively simple arrangement of even size \(n=p+t\), \(p,t\ge3\), has old group \(L\) of size \(p\) and second group \(T\) of size \(t\). All **finite** old crossings lie in one open **affine** chamber of \(T\). Color the full majority black, and the old arrangement to agree on that chamber. Retain the notation of the [draft](../paper.tex). In particular \(D\) is the projective black defect and \(h\) counts white-flanked double hits on infinity \(H\). Let \(D_a(L)\) count old affine black defect, \(\ell\) old parallel pairs, and set
\[
 E=D+3h,\qquad F=D_a(L)+2\ell,\qquad s=t-p.
\]
Then
\[
 E\ge F,\qquad (3s-2)(E-F)+3(s-2)h\ge s(p-2s+2)\quad(s\ge2).
\]
In particular \(F=p/2+D_L+3h_L\) when \(p\) is even by the old affine and projective identities. For odd \(p\), \(F=D_0+3\ell\) from adjoining \(H\) to the old group.

## Interior pieces

Use the projective chamber \(B\) of \(T\) containing the specified affine chamber, lifted so all \(T\) signs are positive. A compact polygonal section exists by pointedness. Call its side count \(f\) and the number of corners black on the inside \(v\). Let \(z\) count old crossings exterior to \(B\), necessarily on \(H\). Let \(h_i,h_o\) count white-flanked old doubles inside and outside. No old crossing lies on the boundary. Each old line has at least one finite old crossing and cuts \(B\) in a chord. All finite old crossings in this lift are on the positive side of \(H\), by our choice of sign for \(H\).

Let \(B_a\) count old affine black regions and \(B_i\) black pieces inside \(B\). The portion of \(B\) on the positive side of \(H\) is the specified affine chamber, and there are at most \(B_a\) black pieces meeting it by convexity. Every other black piece has a chord edge. Indeed join an interior point to a generic point in a different piece and take the first crossing. Starting on such an edge and following its chord toward a finite old crossing, one meets \(H\) before any positive-side old crossing. If this point on \(H\) is no old double, the piece reaches the positive side. At an old double, only the sector wholly on the negative side can fail to reach the positive side. If black this requires a white-flanked double. Hence \(B_i\le B_a+h_i\).

Chord edges count once each for the interior black pieces, totaling \(p+2(\binom p2-z)\). Black boundary arcs give \(p+v\) sides. As \(3B_a=p(p+1)-2\ell-D_a(L)\) by the affine count, interior defect satisfies
\[
 D_i\ge F-2z+v-3h_i.
\]

## Exterior charges

Each black-flanked exterior old double on \(H\) costs two exterior defect units. In affine coordinates its two incident black sectors each use opposite affine ends of the parallel lines. The first vertex along either bounding ray, starting at the double, must be mixed because the lines enter \(B\) before reaching any finite old crossing. No single \(T\) line supplies both first vertices. Indeed its form is positive at every finite old crossing, so on the two parallel lines it can cut off empty outgoing rays only in the same direction. Both incident black faces are therefore nontriangular. If one exterior face carries two such doubles, it has at least six sides, since adjacent old doubles on \(H\) would force a line of the arrangement to equal \(H\). The two runs of at least two old sides need two separating \(T\) sides. There cannot be three such doubles on one face by convexity.

Also charge one unit for each gap, black on the outside, between consecutive old chord ends along a single side of \(B\). There are at least \(p-f\) such gaps since the \(2p\) arcs alternate and at most \(f\) contain corners. They use distinct exterior faces. Indeed the chambers across different sides have different sign vectors even up to reversal, and a face cannot use two disjoint edges of one side. A triangular face here must have a white-flanked old double at its apex by the ray argument, so all triangular exceptions together cost at most \(2h_o\). A nontriangle carrying one already charged double and such a gap has at least five sides. In a quadrilateral with an old double and a gap the cyclic letters would be three old lines and one new, forcing two consecutive old doubles. A face with two charged doubles already has at least six sides. Hence the gap charge can be paid in addition to the double charge. Writing \(D_o=D-D_i\), this gives
\[
 D_o\ge2(z-h_o)+\max(0,p-f-2h_o).
\]
Consequently
\[
 E-F\ge v+h_o+3h'+\max(0,p-f-2h_o),
\]
where \(h'=h-h_i-h_o\). In particular \(E\ge F\) and \(f\ge p-(E-F)-h\).

## Supporting lines

Use \(b\) for the number of adverse \(TT\) crossings as in [odd separation](01-odd-separation.md). The signed identity (1) there, together with the full projective identity and the old affine identity, gives
\[
 E-F=3(b+h')-s(t-1)/2.
\]
Follow a half-turn on a supporting line starting in its side. At successive \(TT\) vertices the remaining product of \(T\) signs omitting the two incident forms alternates. Unless either vertex is adverse, the old product must also alternate, forcing an intervening old hit. Thus a supporting line with \(b_j\) adverse vertices has at least \(t-2-2b_j\) old hits off its side. The \(2p\) chord ends therefore satisfy
\[
 2p\le (2-s)f+4b.
\]
Substituting the bound on \(f\) and the signed identity for \(b\) proves the second inequality.

## At the unrestricted ceiling

The projective defect at \(U(n)\) has \(h=0\) and \(D\le5\), by [the incidence count](03-projective.md). Hence an even old group has size at most ten. For \(p<t\) the second inequality gives \(p<2s+13\), equivalently \(p<(2n+13)/5\). For \(p>t\) the bound in [odd separation](01-odd-separation.md) forbids \(U(n)\) for \(n\ge16\). Thus for large \(n\) the only possible splits with old group larger than this threshold are odd balanced splits, with the rigid pairing pattern proved there.

