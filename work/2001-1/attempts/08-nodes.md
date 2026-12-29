# 2026-12-29 · Rank-one Hessian singularities

[2001-1](../../../catalog/2001/2001-1.json) · Partial approach to ten regular compact Hessian ovals for quintics. The unresolved step is to retain sufficiently many components away from prescribed nodes.

For a prescribed point \(p\) and unit vector \(v\), write \(M=D^2 f\). Impose
\[
 M(p)v=0,\qquad \nabla(v^t M v)(p)=0 .
\]
These are four linear constraints on the eighteen nonlinear coefficients of a quintic. Write \(u\) for a perpendicular unit vector, \(L=u^tM(p)u\ne0\), and \(d=\nabla(u^tMv)(p)\). The determinant vanishes to order at least two and its Hessian at \(p\) is
\[
 Q=L D^2(v^tMv)(p)-2dd^t.
\]
A nonsingular \(Q\) yields an ordinary double point. If the constraints for all chosen points are independent, one may prescribe \(M(p)v=\epsilon v\) independently at each point while keeping the other equations. This gives actual quintic perturbations. At each point the determinant changes by \(L\epsilon+O(\|\boldsymbol\epsilon\|^2)\). The corresponding critical point persists nearby and its critical value has the same expansion by stationarity. With all perturbations proportional to a common small parameter, both smoothings are selectable by sign. For definite \(Q\) take the sign opposite to the quadratic form to obtain an oval.

[08-nodes.cpp](../experiments/08-nodes.cpp) orthogonalizes the constraints in a weighted coefficient metric. It rejects small pivots and samples finite perturbations. The local expansion does not by itself justify any finite parameter value. The program uses the [numerical contour test](08-general.md).

## A restriction on a limit with only isolated zeros

Suppose \(H=\det M\le0\), every real zero is an ordinary isolated node (strict negative definite quadratic part), and the Hessian determinant of the leading binary form \(F\) is strictly negative off zero. Write \(r\) for the number of real projective roots of \(F\). There must be **exactly \(r-2\) points with \(M=0\)**. Thus a degeneration of this kind in degree five would require either one or three such points. It cannot consist solely of rank-one nodes.

Indeed write \(Z=f_{xx}-f_{yy}+2i f_{xy}\). Its zeros are precisely points where \(M=0\) since scalar matrices have nonnegative determinant. At such a point write \(A,B,C,D\) for \(f_{xxx},f_{xxy},f_{xyy},f_{yyy}\). The quadratic part of \(H\) in local coordinates is
\[
 (AC-B^2)x^2+(AD-BC)xy+(BD-C^2)y^2.
\]
The Jacobian determinant of \(Z\) is twice the sum of the two square coefficients. It is negative, so each zero contributes winding number \(-1\). The total on a large counterclockwise circle is their sum, by removing small disks around the zeros and integrating the closed angular differential.

On a large circle the winding equals that for the leading form by homotopy. On the unit circle write \(P(\theta)=F(e^{i\theta})\). The gradient of \(F\), represented as a complex number, is \(e^{i\theta}(5P+iP')\). The second factor has winding \(-r\). Indeed all zeros of \(P\) are simple because its vanishing with \(P'\) would give a zero gradient and, by homogeneity, a singular Hessian. At each of the \(r\) upward zeros the factor crosses the positive imaginary ray clockwise, with no other crossings of this ray. On the other hand \(D^2F\) applied to the unit radial vector is four times the gradient and equals
\[
 \tfrac12\big(\Delta F\,e^{i\theta}+Z_F e^{-i\theta}\big).
\]
Here \(Z_F\) is the same traceless expression for \(F\). Strict negativity of the leading determinant gives \(|Z_F|>|\Delta F|\), so the winding is that of \(Z_F\) minus one. Comparing gives \(2-r\) for the latter field's winding. Since the root count is odd, at most five and at least two, the claim follows.

At a prescribed rank-zero node impose the three linear conditions \(M(p)=0\). Smooth by replacing this value by \(\pm\epsilon I\). At the point the determinant becomes positive. The original determinant was strictly concave near the node and negative on a small circle, which persists for sufficiently small perturbations. Hence one regular oval results there. This is compatible with simultaneous rank-one smoothings if all the prescribed linear conditions are independent.

## How many ordinary isolated rank-zero points can coexist with ovals?

**Candidate bound.** Retain strict negativity of the leading determinant but allow arbitrary affine determinant signs and singularities. Let \(k\) count points where \(M=0\) and the quadratic part of \(H\) is negative definite. Then
\[
 2k+2-r\le9, \qquad k\le5.
\]
For \(r=3,k=5\), the rest of the real Hessian curve would consist of precisely two regular ovals. No existence assertion is intended.

For a unit vector \(v=e^{i\alpha}\) the quartic \(f_v=D_vf\) has gradient \(Mv\). Its winding on a large circle is \(2-r\), since its leading term
\[
 (\Delta F\,e^{i\alpha}+Z_F e^{-i\alpha})/2
\]
has winding that of \(Z_F\). Each of the \(k\) points is a Morse saddle of this quartic for **every** \(v\). Indeed the Jacobian determinant there is \(\det D^3 f[v,\cdot,\cdot]\), precisely the quadratic part of \(H\) evaluated at \(v\) by symmetry.

There can be at most nine simple zeros of the gradient of a quartic. For completeness, retain any finite set of simple real zeros and perturb the quartic slightly so the binary leading part has simple complex roots (a nonzero discriminant condition, witnessed by \(x^4+y^4\)). The zeros persist locally. Rotate axes so their first coordinates are distinct and both partials have nonzero constant coefficients on \(y^3\). The Sylvester determinant in \(y\) of the two cubic partials has degree at most nine in \(x\), with degree-nine coefficient the Sylvester determinant of the two leading partials at \((1,y)\). Indeed, indexing rows by shifts \(0,1,2\) for each polynomial and columns by powers \(0,\ldots,5\), an entry in column \(j\) and shift \(s\) has degree at most \(3+s-j\). The leading determinant is nonzero since those univariate cubics are coprime. A relation between them with multipliers of degree at most two would force both multipliers zero by divisibility. Each retained first coordinate is a root of the determinant by evaluation at the corresponding second coordinate.

A sufficiently small regular shift of the gradient preserves the \(k\) saddles and has finitely many zeros, since the leading gradient is nowhere zero on the unit circle. Regular shifts exist arbitrarily close to zero. On any bounded disk, squares of side \(h\) containing a critical point have images within distance \(O(h^2)\) of a segment of length \(O(h)\), by Taylor expansion. Their total image area is \(O(h)\), and a fixed disk captures preimages of all small shifts. Thus if the shifted gradient has \(s\ge k\) saddles it has \(s+2-r\) extrema, proving the first bound.

If equality holds, every other critical point of the original quartic is definite. An extra saddle would persist under shifting. At a degenerate critical point \(p\), adding a tiny quadratic centered at \(p\) can render its Hessian indefinite while preserving the \(k\) saddles nearby their original positions. This perturbed quartic still has the same winding and violates the bound after a regular shift. Consequently the counts of maxima and minima are locally constant for unit \(v\), by persistence and uniform boundedness of all gradient zeros. Replacing \(v\) by \(-v\) exchanges them. The number \(9-k\) of extrema is even, ruling out \(k=6,r=5\) and \(k=4,r=1\).

In equality no further rank-zero point can exist, since its Hessian for \(f_v\) would be definite for all unit \(v\) yet change sign at antipodes. At a rank-one point of \(M\) with unit kernel vector \(v\), one has
\[
 D_v H=(\operatorname{tr}M) D^3 f[v,v,v]\ne 0
\]
by definiteness. Thus the remaining compact real locus consists of regular ovals, with kernel lines transverse to them. The kernel map to \(\mathbb{RP}^1\) is locally invertible by the implicit function theorem applied to \(Mv=0\), again by definiteness. Its degree has absolute value two on each oval. Indeed the line is homotopic to the normal line by transversality, and a simple regular closed plane curve has tangent winding \(\pm1\).

Here is a short verification of the winding fact. Parametrize once by \(\gamma:[0,1]\to\mathbb R^2\) starting at a lowest point with horizontal tangent directed right. On the triangle \(0\le s\le t\le1\), the unit direction of \(\gamma(t)-\gamma(s)\) extends continuously to the diagonal by the unit tangent and to \((0,1)\) by the negative initial tangent. Along \(s=0\) it goes from right to left in the closed upper semicircle, and along \(t=1\) it goes from left to right in the closed lower semicircle. The diagonal in forward order has the same argument increment as those two consecutive sides by homotopy. Thus each oval contributes precisely two inverse images of a given kernel direction, since a circle local diffeomorphism has constant orientation sign. For \(k=5,r=3\) the four extrema give the claimed two ovals.

## Five isolated points and four smooth ovals

**Candidate proof with exact arithmetic.** Use the three rank-zero conditions at \((0,0),(1,0),(0,1)\), and two rank-one conditions as in the first section, taking
\[
 (x,y,v)=(2,-2/5,(5,-4)),\quad (3/4,-1/20,(5,4)).
\]
Normalization of the kernel vectors is immaterial. This defines a rational quintic up to overall scale and affine summands. A second choice is \((2,-2/5,(8,-7))\), \((4/5,-1/20,(5,4))\). I obtained the second choice by normalizing the first three points of numerical trial 32472 at seed 86305 by an affine map and rounding. Further searches with rational coordinates gave the first choice.

Run the following with assertions enabled.

```sh
python3 work/2001-1/experiments/08-solitary.py --short
python3 work/2001-1/experiments/08-solitary.py
```

[The certificate](../experiments/08-solitary.py) finds rank 17 by rational elimination on the 18 nonlinear coefficients, prints a primitive integer generator of the nullspace, and checks \(H=H_x=H_y=0\), \(H_{xx}<0\), \(H_{xx}H_{yy}>H_{xy}^2\) at all five points. It also checks the prescribed ranks by the trace. Here and below \(H=\det D^2 f\).

To check the rest of the curve, translate the origin to \((1/101,1/103)\) to avoid subdivision lines, and run [the regular Bernstein verifier](../proofs/09-certify.md) with central square \([-4,4]^2\) in the new coordinates. There is one additional stopping rule. If a box contains one of the specified points and the determinant polynomial is strictly concave throughout, that point is its unique maximum and every other point in the box is negative. For the purpose of counting regular components this box contributes one negative face and no arcs. Its negative part stays connected after removal of the isolated point. To test concavity on a normalized box, take upper bounds \(a,b\) for the two pure second derivatives from the largest corresponding second differences of the Bernstein coefficients times 30, and an absolute bound \(c\) for the mixed derivative from the largest absolute mixed difference times 36. These factors are \(6\cdot 5\) and \(6^2\) by differentiating the degree-six basis in each coordinate. Require \(a,b<0\) and \(ab>c^2\). Positive scales applied to the whole net do not change the test.

All five points lie strictly in the central square. The checker tracks each in unit coordinates, using exactly the axis chosen by the regular verifier, doubling the split coordinate and subtracting one in the upper child. It checks strict containment through every split. In both cases it reaches five concave leaves. In order of invocation the remaining totals are

| Choice | Splits | Empty | Arc | Regular ovals | Unbounded |
|---|---:|---:|---:|---:|---:|
| First | 602 | 411 | 191 | 4 | 0 |
| Second | 536 | 379 | 157 | 4 | 0 |

Gluing gives four positive interiors with negative exterior. The five isolated points therefore also lie outside all four ovals. The total of nine answers only the existence question for this arrangement. Reviewer 09 independently reran the second certificate and checked the additional stopping rule and coordinate propagation.

## Numerical record

Run from `work/2001-1/experiments`, with `f,g` the two shell variables from [the signed search](08-signed.md).

```sh
c++ -O3 -std=c++17 08-nodes.cpp -o /tmp/nodes
c++ -O3 -std=c++17 08-promote.cpp -o /tmp/promote
for k in 0 1 2 3 4 5 6 7 8 9 10 11; do
  { echo "$f"; echo "$g"; cat 08-shift-seeds.txt; } |
    /tmp/nodes $((95360+k)) 170000 $((1+k%4)) $((k/4))
  n=$((3+k%3)); m=$((k/3)); z=3
  if [ "$m" -eq 2 ]; then n=$((2+k%3)); m=1; z=1; fi
  /tmp/nodes $((86300+k)) 200000 "$n" "$m" "$z" </dev/null
done
```

Arguments are seed, proposals, total prescribed nodes, score mode, and optionally the number of initial nodes of rank zero. Mode 1 puts extra weight on isolated nodes, mode 2 on nesting, and mode 3 fixes the three initial sites. The two batches took about 84 and 83 CPU seconds on one core. Neither exceeded nine. I then used [a moving-node continuation](../experiments/08-promote.cpp), retaining three rank-zero sites and solving \(G=G_x=G_y=G_\theta=0\) at additional moving rank-one sites, with \(G\) as in the signed search for \(B=I\). Newton correction in the coefficients uses the derivative of a critical value, projected onto the subspace preserving the three fixed sites. Modes 2–3 also try partial steps toward a new zero level. The following 2,120,000 proposals reached at most four additional moving nodes and at most nine curves after smoothing.

```sh
for k in 2 3 5 9 10; do
  /tmp/nodes $((86300+k)) 80000 $((3+k%3)) $((k/3)) 3 1 </dev/null |
    awk '/^base /{sub(/^base /,""); print}'
done > /tmp/08-bases.txt
for k in 0 1 2 3; do
  /tmp/promote $((52800+k)) 150000 $((k%2)) < /tmp/08-bases.txt
done
for k in 0 1 2 3 4 5 6 7; do
  /tmp/promote $((72200+k)) 190000 $((2+k%2)) < /tmp/08-bases.txt
done
```

Convergence, rank tests and contour counts here are numerical. Some runs rejected many trials at the contour depth cutoff, especially for nearly coinciding points. No upper bound follows.

I also ran twelve batches with four or five prescribed rank-zero points. Mode 4 allows saddles of the determinant there. In the stricter modes no five-rank-zero state passed the filters, and four rank-zero points yielded at most eight curves after perturbation. Mode 4 reached nine. These 2,160,000 proposals took about 60 CPU seconds.

```sh
for k in 0 1 2 3 4 5 6 7 8 9 10 11; do
  z=$((4+k%2)); n=$((z+(k/2)%2)); m=$((k/4))
  if [ "$n" -gt 5 ]; then n=5; fi
  if [ "$m" -eq 2 ]; then m=4; fi
  /tmp/nodes $((46660+k)) 180000 "$n" "$m" "$z" 1 </dev/null
done
```
