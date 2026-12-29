# [1983-4](../../../catalog/1983/1983-4.json) · Odd balanced separation and the equality pattern

**Candidate proof, 29 December 2026 UTC.** Use the [draft](../paper.tex) notation. Assume the arrangement of \(n=p+t\) lines is simple projectively, \(n\) even, \(p\ge3,\ t\ge1\), and all **finite** vertices of the \(p\) old lines \(L\) belong to a single open affine chamber of the \(t\) lines \(T\). The assignment of groups matters.

* For \(p>t\), \(\Delta\le\lfloor(n^2-4)/6\rfloor\).
* For \(p=t=q\) odd, \(q\ge11\), attaining the unrestricted integer ceiling \(U(2q)=\lfloor2q(4q+1)/12\rfloor-1\) requires \(q\not\equiv1\bmod3\). Every parallel pair is in \(T\), there are exactly \((q-1)/2\) such pairs, and their strips all contain the specified affine chamber. Adjoining infinity \(H\) to \(L\) gives a simple projective arrangement with every black face triangular, with the coloring oriented to agree with the full majority in that chamber.

At 26 the ceiling is achieved by an unrestricted example in the draft, but cannot hold with a separated split into two groups of thirteen. At 106 a balanced separated ceiling example would need 26 pairs of the stated type. The [straight witness](01-106.md) gives 1878, two short.

## Signed identity for odd groups

Write \(\ell,m,d\) for parallel pairs of types \(LL,LT,TT\) and \(k=\ell+m+d\). Normalize as in the draft's separation theorem, with all \(T_i\) positive in the chosen affine chamber. Call the final majority black and choose old black to agree there. Let \(\Delta_L\) be the signed affine difference for this coloring, possibly negative. Write \(h'\) for the number of white-flanked doubles on \(H\) involving \(T\), and \(b\) for the number of adverse \(TT\) crossings, those where the two sectors having equal incident signs are black. Then
\[
 \Delta=\Delta_L+\binom t2+m+d-2b-2h'. \tag{1}
\]
For even groups this was established by [04-separated](04-separated.md). For odd groups perform the same vertical sweep in \(Z=1\), comparing with the projective arrangement of \(L\) plus \(H\), with factor \(Y\) for \(H\). Its projective signed count equals \(\Delta_L\) since deleting this input at infinity gives that affine coloring in \(Y=1\). The auxiliary infinity is generic, so the alternating interval correction vanishes in both arrangements. Both initial terms agree. The finite old pair terms agree since the new product and the old \(Y\) are positive on their representatives in \(Y=1\).

Use the notation of the draft's sweep, with \(X=a_js+b_j,\ Y=1,\ Z=s\) on old line \(j\), and let \(l_j,r_j\) count finite mixed crossings to the left and right of its old vertices. At a single old hit put \(A=\operatorname{sgn}\prod_{h\ne j}(a_j-a_h)\). The old remaining sign at both extremes is \(A\). An odd-length side contributes \(A\operatorname{sgn}b_j\), an even side zero. Without a mixed parallel one side has odd length. With one, both lengths have the same parity and the mixed parallel vertex contributes \((-1)^{r_j} A\operatorname{sgn}b_j\). In either case the total is \(A\operatorname{sgn}b_j\), precisely the old \(j,H\) term.

For an old double \(a_j=a_h=a\), let \(A=\operatorname{sgn}\prod_{i\ne j,h}(a-a_i)\) and \(P=\operatorname{sgn}\prod_i T_i(a,0,1)\). The old triple \(j,h,H\) contributes zero because the sweep adds two adjacent gaps of opposite signs there. The two extremes of line \(j\) now have opposite remaining signs, the right one \(A\operatorname{sgn}(b_j-b_h)\). Exactly one side has odd length and \(P=(-1)^{r_j}\). Thus the total mixed contribution there is
\[
 -PA\operatorname{sgn}(b_j(b_j-b_h)).
\]
Together with the analogous term for \(h\) and the new old-pair term \(-PA\operatorname{sgn}(b_jb_h)\), this gives \(-PA\). The affine chart correction for this double is \(PA\), canceling that change. Only the new pair terms and new interval corrections remain, proving (1).

For \(p>t\) use \(m+d\le t\) and \(\Delta_L\le p(p+1)/6-1\). The latter follows from the old affine identity at odd \(p\), and from the unrestricted ceiling at even \(p\). Put \(n=2q,\ p=q+s,\ t=q-s\), \(1\le s\le q-1\). Thus
\[
 6\Delta\le4q^2+4q-4qs+4s^2-2s-6.
\]
The right side is convex in \(s\), giving \(4q^2-4\) at 1 and \(4q^2-2q\) at \(q-1\). This proves the unbalanced bound.

## Balanced equality

Put \(p=t=q\ge11\) odd, \(C=\binom{2q}2,\ u=2C\bmod3\in\{0,2\}, K=(q-1+u)/2\). Thus \(U(2q)=(C-3-2u)/3+K\). Let \(D_0,D\) be black projective defects for \(L\cup H\) and the full arrangement. The former has \(\ell\) triple points losing three each, so \(3\Delta_L=\binom{q+1}2-3-3\ell-2D_0\). Since \(C-\binom{q+1}2=3\binom q2\), \(D_0\equiv u\bmod3\). Hence (1) gives
\[
 \Delta=(C-3-2u)/3+k-2c,\qquad
 c=(D_0-u)/3+\ell+b+h'.
\]
At the ceiling \(k=K+2c,\ D=u+3c-3h\) by the projective identity, with \(h\) counting all white-flanked doubles. At least \(2k-q-h\) black intervals connect two doubles, each crossing a distinct face diagonally. Thus \(c+2h\le1\). In particular \(h=0\), and when \(c=1\) all defects consist of \(3+u\) black quadrilaterals cut diagonally by \(H\).

Write \(B\) for the open projective \(T\) chamber containing the chosen affine chamber, \(I=1\) if \(H\) meets \(B\) and \(0\) otherwise. Every \(L\) line meets \(B\). Every exterior \(LL\) vertex lies on \(H\).

For \(b=0\), the draft's exterior chamber argument in the parity refinement applies unchanged since the sign transitions concern the product of all \(2q\) forms. Every exterior chamber has an even positive number of chords, and the average is two. Its black corner pieces are either triangles with one old side or quadrilaterals with an old crossing. The latter cannot supply a mixed endpoint on \(H\), since the old crossing lies on \(H\) and is adjacent to both mixed corners. Thus
\[
 2m\le q-m-2d+2I,\qquad m\le q-2(k-\ell)+2I .
\]
If \(d=0\) then \(m=k-\ell\ge K\ge5\), whereas this bound gives \(m\le3\). Hence \(d>0\), and all \(TT\) pairs have opposite oriented normals since \(h=b=0\). Thus \(I=0\) and \(m\le 1-u-4c+2\ell\le1-u-2c\), forcing \(u=c=\ell=D_0=0\).

To exclude \(m=1\) use an argument from reviewer 04. Every \(T\) line supports \(B\). Indeed start on a supporting side and follow a lifted half-turn along its line. At successive crossings the remaining \(T\) sign omitting the two incident factors alternates. Favorability forces the \(L\) product to alternate too. Thus at least \(q-2\) old hits lie off the side, leaving at most two there. The \(2q\) ends of old chords force all \(T\) lines to support.

Make the mixed parallel lines vertical. Each incident black triangle has a \(T\) side opposite the double. These are distinct lines \(U,V\), since each supplies a single hit. They give the lowest and highest intersections on the old vertical. Hence \(U\) is positive above its hit and \(V\) below its hit, since the old vertical meets the specified chamber. Their order reverses on the new vertical: in either triangle the two vertical edges extend to opposite affine ends because \(H\) cuts its opposite side in the interior. No point on the new vertical makes both forms positive. This contradicts support, since \(H\) misses \(B\) and a supporting side has finite points in the affine closure. Thus \(m=0\).

If \(b=1\), then \(c=1,\ \ell=0\). The \(2m\) black incidences at mixed doubles can use at most two incidences in \(B\), one per chord end, and at most \(2(3+u)\) on quadrilateral diagonals. Each exterior triangle contributing a mixed incidence must use a single \(T\) hit because no exterior \(LL\) crossing exists. Thus
\[
 2m\le q-m-2d+2I+2(3+u),\qquad m\le3+u+2I .
\]
If \(I=1\), every \(TT\) double has similarly oriented normals and is adverse, so \(d\le1\). Then \(m\ge(q+1+u)/2>5+u\) since \(q\ge11\) and for \(u=2\) one has \(q\ge13\). If \(I=0\), the number of new single hits \(q-m-2d=m-3-u\) is nonnegative. Hence \(m=3+u\), using all quadrilateral ends for mixed doubles and all mixed incidences on quadrilaterals. Thus each mixed hit must have mixed neighbors on both sides in the cyclic order, impossible since there are other hits.
