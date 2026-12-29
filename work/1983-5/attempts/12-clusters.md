# [1983-5](../../../catalog/1983/1983-5.json) · Paired directions

**29 December 2026. Candidate proof.** For all \(d\ge2\) one can attain \((d-1)(d-2)/2\) maxima with split simple leading form, and for every even \(d=2k\) one can attain \(2k^2-2k+1-r\) maxima with exactly \(2r\) real directions at infinity for every \(0\le r\le k\). When \(r=0\) the leading form is negative definite. All points are Morse, all \((d-1)^2\) critical points are real, and there are no minima. This extends the shell construction of [14-shell](14-shell.md). The next target is the optimal odd-degree count with fewer real directions. I make no claim of novelty pending comparison with the Shustin papers cited in the [record](../../../catalog/1983/1983-5.json) and the book comment on p. 423.

## Shell lemma

Write \(A,B\) for relatively prime real binary forms of degrees \(d-1,d\), both with simple complex projective roots. Given \(P\) with leading form \(A\), pass to \(P+\lambda B\) for small positive \(\lambda\). All previous Morse points persist, and after writing the variables as \(\lambda^{-1}z\) and multiplying by \(\lambda^{d-1}\) the function tends smoothly on compacta to \(A+B\). Away from the origin in a directional chart \(z=\rho(t,1)\), nonzero stationary radii have
\[
 \rho=-\frac{(d-1)A(t)}{dB(t)},\qquad R(t)=(-1)^{d-1}\frac{A(t)^d}{B(t)^{d-1}} .
\]
Here and below the same symbols denote dehomogenizations. The value at this radius is \(R\) times a positive constant. The radial second derivative has sign opposite to \(R\), by the radial equation. By the Schur complement a positive simple maximum of \(R\) gives a planar maximum, and a positive minimum or negative maximum gives a saddle. The stationary directions off \(AB=0\) are zeros of the binary form represented by \(dA'B-(d-1)AB'\), degree \(2d-3\), not identically zero since the roots are simple and disjoint. Thus locating \(2d-3\) distinct stationary directions including those forced just by value comparisons proves simplicity and exhaustion. The corresponding Morse points persist after scaling back, escaping every fixed compact set. This gives the full count since \((d-2)^2+2d-3=(d-1)^2\). These statements are on the real projective circle, so a gap going through infinity is counted just once.

## Split induction with freedom of pairs

In degree two any two real directions give a nondegenerate saddle. In passing to even \(d\) with split prescribed \(B\), compress all directions of the previous split form into one negative gap of \(B\) by a real invertible linear change. On each of the \(d-2\) interior gaps between these directions, \(R\) is positive and zero at the endpoints, giving one maximum. On each of the \(d-1\) remaining gaps of \(B\) the ratio diverges at both ends with constant sign, giving a saddle. Thus one can prescribe the entire split form in even degree, up to the positive coefficient \(\lambda\) which can be removed by scaling the polynomial.

For odd \(d=2k+1\) prescribe the previous even form, in one chart, as
\[
 A(t)=t(1-t)\prod_{j=1}^{k-1}(t-s_j)(t-s_j+\epsilon),\qquad
 0<s_1<\cdots<s_{k-1}<1.
\]
Take \(\epsilon\to0^+\), \(\delta=\epsilon^4\), and put
\[
 B(t)=(t-u)(t-u-\delta)(t-v)
       \prod_{j=1}^{k-1}(t-s_j+\delta)(t-s_j+2\delta),
 \qquad 1<u<v .
\]
This places three poles in the exterior negative gap and two in each short negative gap of \(A\). Each negative gap contributes one saddle between each consecutive pair of its poles, giving \(2+(k-1)=k+1\).

Off the limiting roots of \(AB\), the ratio converges to
\[
 \frac{[t(1-t)]^d\prod_{j=1}^{k-1}(t-s_j)^2}
 {[(t-u)^2(t-v)]^{d-1}} .
\]
This limiting function is positive between successive entries of \(0,s_1,\ldots,s_{k-1},1\) and extends by zero at each entry. Thus there are \(k\) disjoint fixed closed subintervals inside these gaps with a value strictly higher inside each than at either endpoint. They give \(k\) positive maxima for small \(\epsilon\). Additionally at \(s_j+\delta\),
\[
 R(s_j+\delta)\asymp\epsilon^d\delta^{2-d}
 =\epsilon^{8-3d}\ \longrightarrow+\infty .
\]
The ratio vanishes at \(s_j\), and is bounded at the left endpoint of the following fixed subinterval. This gives a further maximum before that subinterval, with a positive minimum between the two maxima. Equivalently, a minimum is forced between the spike sample and the fixed interior sample by the lower value at the intervening endpoint. These extra \(2(k-1)\) critical points bring the total to \(k+1+k+2(k-1)=4k-1=2d-3\). Exactly \(2k-1=d-2\) of them are maxima. This also covers \(k=1\) with no short gaps.

The odd output has one singleton direction \(v\) and \(k\) closely spaced pairs, with common separation \(\delta\) tending to zero, at arbitrary distinct fixed limiting positions as above. For each sufficiently small \(\delta\) the earlier construction and its scales may be chosen anew. No uniformity in the earlier polynomial is required. The cumulative maximum count in the split case is \(\sum_{j=3}^d(j-2)=(d-1)(d-2)/2\).

## Even final degree, arbitrary number of real directions

Take \(d=2k\ge4\). By the preceding odd step the degree-\((d-1)\) form \(A\) can have \(k-1\) pairs \((a_j,a_j+\epsilon)\) with distinct fixed limits and one separated singleton. Here \(\epsilon\) is the pair separation in the odd output, and the \(a_j\) may move by \(O(\epsilon)\). Normalize to monic by a positive factor. For \(r\ge1\) choose a split form \(D\) of degree \(2r\) with all those limits in the interior of a single negative gap. Use \(k-r\) of the pairs, with index set \(J\), and take
\[
 B(t)=D(t)\prod_{j\in J}\big((t-a_j+\delta)^2+\delta^2\big),
 \qquad \delta=\epsilon^4 .
\]
For \(r=0\) instead take \(D(t)=-(1+t^2)\) and use every pair. The two forms have simple disjoint roots for all sufficiently small \(\epsilon\).

Inside every close pair the ratio \(-A^d/B^{d-1}\) is positive with zero endpoints, so gives \(k-1\) maxima. On the interval containing the directions, between successive limiting locations of the pairs and singleton, the limiting ratio is positive and extends by zero to the endpoints. Indeed each chosen pair has net exponent \(2d-2(d-1)=2\), every other pair exponent \(2d\), and the singleton exponent \(d\). As above choose fixed compact subintervals giving \(k-1\) further positive maxima when \(r\ge1\), or \(k\) when \(r=0\) by including the wrapping gap on the projective circle. Each chosen pair has a spike at \(a_j-\delta\) with ratio comparable to \(\epsilon^d\delta^{2-d}\to+\infty\). It is followed by the zero at \(a_j\). Before the spike in the same positive gap there is a fixed interior sample and then a lower sample from the preceding compact subinterval. If this pair is first in the nonwrapping order for \(r\ge1\), use instead a fixed point in the preceding exterior part of the negative \(D\)-gap and the positive divergence at its left endpoint. Thus each spike forces a positive maximum and a positive minimum. To make the disjoint count explicit, in any gap with a preceding fixed peak, maximize first between its fixed endpoints, then between the right fixed endpoint and \(a_j\); minimize between the two resulting peaks. In the first exterior gap minimize between a sufficiently high sample near the pole and the spike sample, and maximize between a fixed lower sample and the zero. The intervening lower value separates the extrema. Finally for \(r\ge1\) each of the other \(2r-1\) gaps of \(D\) gives a saddle by divergence.

For \(r\ge1\) the count of directions is
\[
 (k-1)+(k-1)+2(k-r)+(2r-1)=4k-3=2d-3.
\]
For \(r=0\) it is \((k-1)+k+2(k-1)=4k-3\). No minima occur. Including the predecessor's \((2k-2)(2k-3)/2\) maxima gives \(2k^2-2k+1-r\) in both cases. For \(d=2,r=0\) take the negative squared radius. All strict sample inequalities and simple-root choices allow rational parameters and coefficients, by choosing the scales sufficiently small in the indicated order or by a final open perturbation.

For simple leading forms the plane index at infinity is \(1-\#\{\text{real directions}\}\). Thus the examples saturate the Morse and Bézout bound for their leading type. For unrestricted strictly isolated maxima of even degree the upper \(2k^2-2k+1\) follows by a generic small perturbation preserving at least one maximum inside each of any finite set of disjoint witness disks, followed by the same count.

## Odd degree with every prescribed number of real directions

For \(d=2k+1\), retain the preceding split even construction. In the odd step choose any \(k-r\) of the \(k\) root pairs of \(B\) and change each pair of real roots \(a,a+\delta\) to a conjugate pair \(a+\delta/2\pm i\delta/2\). Leave \(v\) unchanged. This gives \(2r+1\) distinct real directions. All positive baseline and spike comparisons survive, with the same limits off the centers and constant-factor changes in the spike sizes. In a short negative gap with neither pole now real, the negative ratio has zero endpoints, so it has a negative minimum replacing a saddle. If the exterior pair near \(u\) was changed, the ratio at \(u\) tends to \(-\infty\) as \(\delta\to0\), but remains finite at fixed points of \((1,u)\) and \((u,v)\). Thus there is a negative minimum near \(u\) and then a negative maximum between that minimum and the remaining pole \(v\). Again the count exhausts the angular degree. These changes give a total of
\[
 \#\max=(d-1)(d-2)/2,\qquad \#\min=k-r,\qquad
 \#\mathrm{saddle}=(d-1)^2-\#\max-\#\min.
\]
All points are real and simple. In particular this yields six maxima in all three leading types for quintics. The simpler reflection-symmetric controls in [12-quintic.py](../experiments/12-quintic.py), checked by exact rational signs and a derivative bound on four isolating intervals, instead give six, six and five maxima. Their search used the identity
\(4x^2(c/4-bb'/(2x)+b^2/(4x^2))=\prod_{j=1}^5(1+jx)(1-15x)\)
where \(f=xy^4+b(x)y^2+\int c(x)\,dx/4\), followed by sampling integral coefficients of \(b\) and then verifying the selected examples exactly. The independent [reflection result](13-reflection.md) explains why this symmetry loses a maximum in the split case.
