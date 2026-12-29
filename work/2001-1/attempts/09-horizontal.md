# [2001-1](../../../catalog/2001/2001-1.json) · The horizontal quartic in the ten-compact case

**Candidate necessary test.** In the split family with no restriction on \(B\) from [08-compact](08-compact.md), suppose ten compact affine Hessian components occur. Write the negative Hessian
\[
 F=a x^4+c x^3+b x^2+d x+e,\quad
 I=b^2-3cd+12ae,\quad J=72abe+9cbd-27ad^2-27ec^2-2b^3,
\]
\[
 \Delta=(4I^3-J^2)/27,\qquad W=2IJ'-3I'J,
\]
with prime for the horizontal projection coordinate \(y\). The polynomials are homogenized in that coordinate to degrees \(8,12,24,18\) respectively. Then **\(W\) vanishes identically or has only real projective roots**. This uses the classical quartic discriminant and is distinct from the ternary directional test in [10-wronskian](10-wronskian.md). In addition \(I\) is zero or has at least four real roots counted with multiplicity. The test applies even when some compact components are isolated points. It uses only the degree-four projection and a positive definite \(a\).

For a generic smooth auxiliary equation, the following sharp pattern is necessary. All 18 roots of \(W\) are simple. Write \(2k\) for the real discriminant count, so \(10\le k\le12\). Between successive discriminant roots the numbers of real points are alternately two and either zero or four. A **mixed interval** has four roots and coalescence of the middle two roots at one end, an outer pair at the other. There are exactly \(k-10\) such intervals. Each requires an extra two real zeros of \(I\) in the overall lower bound, making it \(2k-16\). When no mixed intervals occur, each oval has precisely two projection critical points and all the nested ovals occur in one uninterrupted run among the zero- or four-root intervals. Overlaps of projections of separate outer disks are allowed and do not count as nested intervals.

## Closing a circle in the projection

Use the preliminary smoothing of [08-triple](08-triple.md). After smoothing there are ten bounded ovals and no other affine real locus. We may take generic lower coefficients at fixed positive definite \(a\), retaining those properties and giving simple real discriminant roots. Indeed on any real finite fiber the lower coefficients can be prescribed arbitrarily, together with the base derivative of the value. Two double roots, a triple root or a singularity each cost at least two conditions there, and the infinity fiber can separately be made simple with no real roots. Hence the real discriminant roots are ordinary folds, one real double root each. There are at least twenty by the two extrema needed on each compact oval. The limiting assertions on polynomials then follow by compactness of the real projective root factors. In this proof count circles for the auxiliary equation only.

Each interval of \(\Delta>0\) has either zero or four real roots. Assign each endpoint the sign of \(J\). Translating the double root to zero leaves \(J=-2b^3\) there, where \(b\) is the quadratic coefficient after translation. Thus the sign is positive exactly for the middle pair on a four-root interval. It is negative for **either outer pair**, and also at any endpoint of a zero-root interval. In particular a four-root interval need not have positive endpoint signs.

Let \(l\) count mixed intervals. Then the number of ovals is \(k-l\). Start at the zero-root interval through infinity and move along the finite line. At the start of any two-root interval the two sheets are joined to each other in the portion already traversed, besides any circles already closed. Passing to zero roots closes one circle. Passing through a four-root interval inserts an adjacent pair, joined by its birth cap. The death closes one circle exactly when it joins a previously connected pair. If the birth was in the middle the previous pair now occupies positions 1 and 4, so only a middle death closes a circle. For an outer birth both connected pairs occupy outer positions, so either outer death closes one. In every case the two remaining ends are then connected. Counting the closing events once per positive-discriminant interval proves the formula.

## Saturation

Retain the \(k-l=10\) intervals with matching signs. In cyclic order their signs can change at most twice. This is the section argument of [10-wronskian](10-wronskian.md) applied instead to
\[
                    T^3-3 I T-J .
\]
Its discriminant is \(27(4I^3-J^2)\). On a retained interval the same adjacent pair of the three real roots coalesces at both endpoints, enclosing a disk over the interval. Indeed at a double root \(t\), \(J=-2t^3\). The sign of the cubic in this disk distinguishes the two labels. If there were four or more changes, select five intervals retaining at least four. A binary quartic interpolates heights strictly in the five disks, using one direction in each. Evaluating the cubic on this section gives a nonzero binary form of degree twelve. Between each pair of successive selected points there must be at least two zeros, from leaving one disk and entering the next, and the number is odd when labels differ. Thus fourteen are required, a contradiction.

Reinserting a pair of different signs adds at most two changes to the cyclic list of endpoint signs. Write \(s\) for the final number of changes, so \(s\le2+2l\). At a fold \(I>0\) and \(27\Delta'=-(J/I)W\). Alternation of the discriminant derivative therefore forces at least \(2k-s\ge18\) zeros of \(W\), one on each open arc with like endpoint signs, where we use the positive-weight projective coordinate change for \(W\). This exhausts the degree. Consequently \(s=2+2l\), every forced zero is simple and there are no others. The retained intervals have exactly two changes. For \(l=0\) each oval has two folds by the exact count. A middle birth then corresponds to an inner disk and a middle death closes it, while outer pairs come from disjoint disk interiors. This proves the run assertion.

Exactly \(l\) sign changes are inside positive-discriminant intervals. The other \(2+l\) changes lie in negative-discriminant intervals. Each has a zero of \(J\) where \(I<0\), surrounded by positive endpoint values of \(I\). This gives the asserted lower bound \(4+2l\). In fact each such transition has exactly one \(J\)-zero and exactly two \(I\)-zeros. For example on a transition from negative to positive \(J\), the sign of \(W\) is strictly negative throughout by the derivative at the starting fold. At \(J=0\) this forces \(J'>0\), and at \(I=0\) it forces \(I'J>0\). Reverse signs in the opposite transition.

## A sharp obstruction for the local model of the ten-oval example

**Joint argument with reviewer 08.** In the seven-parameter affine matrix of [07-triple](07-triple.md) write
\[
 A=2xy+a,\quad B=x^2+b y^2+c y+d,\quad C=y^3+(2by+c)x+f y^2+h y+i .
\]
If \(F=B^2-AC\) has regular real zero set, it has at most **five compact ovals**. In particular a sixth regular local oval cannot be used to get eleven by that construction. The bound applies to regular compact ovals in a possibly singular member by a small generic perturbation of the three independent constant entries. Indeed the map in the three parameters to symmetric matrices is a submersion, and almost every translation avoids rank zero and is transverse to the rank-one stratum by Sard. Regular ovals persist. This gives no bound for arbitrary quintics.

Take \(b\ne0\) by persistence. The polynomial is
\[
 F=x^4+p x^2+q x+r,\quad p=2d-2by^2,\quad
 q=-2y(y^3+fy^2+hy+i)-a(2by+c),\quad
 r=(by^2+cy+d)^2-a(y^3+fy^2+hy+i).
\]
For either sign of sufficiently large \(|y|\) there are two real roots. Indeed substituting \(x=|y|^{4/3}z\) and dividing by \(|y|^{16/3}\) gives limit \(z^4-2z\) with simple roots. All ends occur here since the quartic is monic. On those roots \(A+C=y^3+o(|y|^3)\). A regular determinant cannot cross the zero matrix, so the noncompact components pair the two ends over \(y\to-\infty\) together and the two over \(y\to+\infty\) together.

For simplicity of the horizontal folds one can now perturb \(p,q,r\) by small affine functions independently. The ends and their pairing persist. Indeed fix large transverse cuts, use ordinary compact stability in between, and use the same simple rescaled roots uniformly beyond. At any finite \(y\) depressed quartics with a triple root or two double roots cost two conditions, and so does a multiple root with vanishing base derivative, using its free first jet. A generic perturbation thus has only simple real discriminant zeros.

Use the same \(I,J,\Delta,W\) with quartic coefficients \(1,0,p,q,r\). Their degrees are now \(4,8,16,11\), with leading coefficients of \(I,J\) equal to \(16b^2,-108\). Thus \(\Delta\) is negative at both ends, while \(W\) has negative leading coefficient and odd degree. Write \(2k\) for the number of finite real discriminant roots and \(l\) for the number of mixed positive intervals as above. If \(m\) counts compact circles, then
\[
                         m=k-l-1.
\]
Indeed artificially cap the two real roots together before the first fold and likewise after the last. This makes \(m+2\) circles by the same-side pairing. Sweeping from the first cap closes \(k-l\) circles before the last cap, by the preceding adjacent-pair count, and one at the last cap.

Suppose \(m\ge6\). Put \(s\) equal to the number of sign changes of \(J\) between successive fold values across bounded intervals of \(\Delta<0\). Let \(t\) count positive signs at the first and last folds, so the two unbounded negative-discriminant intervals supply exactly \(t\) further changes from the negative sign at infinity. Each of these \(s+t\) changes requires two distinct zeros of \(I\), so \(s+t\le2\). Equal consecutive signs force at least \(2k-1-l-s\) real roots of \(W\). Each positive extreme sign forces an additional one on that tail by the leading sign and the derivative identity at the fold. This is the estimate of reviewer 08,
\[
 11\ge2k-1-l-s+t\ge11+l+2t .
\]
Hence \(l=t=0,\ s=2\). The seven positive-discriminant intervals start and finish with negative labels and include at least one positive label in between.

Choose four of these intervals retaining two internal sign changes, for instance the first, last, a positive one and any fourth. In each choose a point in the corresponding disk of \(T^3-3IT-J\), as above. Interpolate their heights by a real polynomial \(T(y)\) of degree at most three. Then
\[
                     T(y)^3-3I(y)T(y)-J(y)
\]
has degree at most nine and is nonzero at the four points. The two outer gaps each require a zero from entering or leaving a disk. Each interior gap requires at least two from leaving and entering distinct disks, and at either sign change the number with multiplicity must be odd, hence at least three. This requires at least ten roots, impossible.

## Stability under a fifth-degree remainder

Here is the extension needed for analytic reductions. Allow **arbitrary** real polynomials
\[
       F=x^4+p(y)x^2+q(y)x+r(y),\quad
       \deg p\le2,\quad \deg q=4,\quad \deg r\le5.
\]
Assume regularity and the same-side pairing of the two ends at each sign of infinity as in the last section. These hypotheses apply to the zero set of the equation and need no determinantal representation. If a sequence of such equations has at least six compact ovals and converges in coefficients to a member with \(\deg r\le4\) and \(\deg q=4\), necessarily
\[
                        I=p^2+12r\equiv0
\]
at that limit. This is a statement about the limit, not about the individual equations.

The argument of the preceding section is stable under small generic perturbations of the coefficients. In fact dividing the rescaled polynomial by \(|y|^{16/3}\) still gives limit \(z^4+q_4 z\), \(q_4\ne0\), uniformly near any given coefficient list. We may therefore take simple real folds and nonzero fifth coefficient of \(r\) throughout the sequence. After a reflection of \(y\) and a subsequence, the leading coefficient of the degree-five \(I\) is positive. The leading coefficient of \(J\) is \(-27q_4^2\), so \(\Delta\) has degree 16 with strictly negative leading coefficient and \(W\) has degree 12 with strictly negative leading coefficient, the latter because \(2\cdot8-3\cdot5=1\).

Write \(k,l,s\) as in the local argument. Put \(t_L,t_R\) equal to 1 for a positive sign of \(J\) at the first and last fold, respectively, and 0 otherwise. The left tail now has \(I<0\) near infinity, hence contributes at least one zero of \(I\); the right tail contributes at least two if \(t_R=1\). Thus
\[
                   1+2s+2t_R\le5.
\]
Since \(W\) is negative at both infinities, there is at least one zero in the left tail if \(t_L=0\) and at least one in the right tail if \(t_R=1\). The number of zeros in total is at least
\[
      2k-1-l-s+1-t_L+t_R \ \ge\ 14+l-s-t_L+t_R.
\]
If \(l\ge1\) this is at least \(11+l+2t_R\), so \(l=1,t_L=1,t_R=0,s=2\) and the bound is saturated. If \(l=0\) then \(s\le1\) by the four-disk cubic interpolation above, still valid since \(\deg(I T)\le8\). This forces \(s=1,t_L=1,t_R=0\) and again saturation. In either case there are **twelve distinct zeros strictly between the extreme folds**.

All fold values stay bounded by the root bound for \(\Delta\) since its degree and nonzero leading term persist. Therefore the degree at the limit of \(W\) cannot drop unless it becomes identically zero: every coefficient is bounded by a fixed multiple of the absolute leading coefficient by factorization over the twelve bounded roots. But the degree does drop to at most eleven. If \(I\) were nonzero in the limit, \(W=0\) would make \(J^2/I^3\) constant, impossible by degrees \(16>12\). This proves the assertion.

## Direct analytic stability on a compact interval

**Stronger version for the confinement argument in [07-triple](07-triple.md).** This avoids a polynomial normal form for the perturbations. The key is to count only internal sign changes, charging one change back for each omitted pair. Here is a self-contained statement of the estimate using the disk argument above.

Let \(Y\) range over a fixed finite closed interval. Take monic real horizontal quartics analytic in \(Y\), converging with all derivatives on this interval to
\[
                 x^4+p(Y)x^2+q(Y)x+r(Y),\qquad
                 \deg p\le2,\quad \deg q=4,\quad\deg r\le4 .
\]
No degree bound in \(Y\) is imposed on the changing coefficients. Assume the limiting endpoint fibers have exactly two real roots and all their complex roots are simple. Assume each changing quartic zero set is regular over the interval and each pair of real endpoints on one side is connected by an arc on that side, meaning the two left ends pair and the two right ends pair. If there are at least six interior circles along the sequence, then necessarily \(I_0=p^2+12r\equiv0\).

Indeed the same arbitrarily small affine additions to the three lower coefficients ensure that all real folds are simple with distinct critical values. This uses the same fiber dimension count, or the implicit function theorem on the incidence of a repeated root, since the perturbation provides the full depressed quartic coefficient space and its jets at each interior point. Such perturbations preserve the compact transverse topology and the convergence. Let \(2k\) be the number of folds and \(l\) the mixed interval count. The artificial cap count gives \(k-l\ge7\). Retain those \(k-l\) positive-discriminant intervals with equal endpoint signs of \(J\).

There is at most one internal change in this retained list for all sufficiently large indices. Otherwise along a subsequence choose four intervals retaining at least two internal changes, then choose one point per corresponding resolvent disk as before. For each index \(j\), interpolate their heights by a polynomial \(T_j\) of degree at most three. This forces at least ten zeros with multiplicity on the fixed interval of
\[
                 D_j=T_j^3-3I_j T_j-J_j,
\]
by the same entry, exit and parity argument. If the coefficient vectors of \(T_j\) are bounded, pass to a convergent subsequence with limit \(T_0\). Then \(D_j\) converges with derivatives to a **nonzero** polynomial of degree at most nine. Indeed \(J_0\) has degree eight with leading coefficient \(-27q_4^2\), \(I_0 T_0\) has degree at most seven, and \(T_0^3\) has degree nine or at most six. If unbounded, take a subsequence with norms tending to infinity and normalized polynomials converging to a unit polynomial. Dividing \(D_j\) by the cubed norms gives the same conclusion, the limit now being the cube of the unit polynomial. Either way the derivative of order equal to the limit degree is eventually nonvanishing on the whole interval. Rolle contradicts ten zeros, even for collapsing intervals of interpolation.

Reinserting each omitted pair adds at most two internal sign changes, including at the first or last position. Thus the \(2k\) signs have at most \(1+2l\) changes in linear order. Every equal pair of successive signs forces a distinct root of \(W_j\) between the folds. Hence
\[
          \#\{W_j=0\}\ \ge\ 2k-1-(1+2l)=2(k-l)-2\ge12.
\]
But \(W_0\) has degree at most eleven and is nonzero unless \(I_0=0\), by the degree mismatch for \(J_0^2/I_0^3\). Applying Rolle again proves the assertion.

For clarity the monic quartics in this argument can be extracted without global analytic division. On any fixed compact complex disk of scaled \(Y\)-values take a circle \(|x|=R\) strictly outside every root of the limiting monic quartic. On this circle the scaled equations converge uniformly to that quartic after choosing the overall sign. The argument principle gives four roots inside, and the first four power sums are integrals of \(x^i F_x/F\) against \(dx/(2\pi i)\) on the circle. Thus the monic coefficient functions converge holomorphically by Newton identities, with all real derivatives on every smaller compact interval. The new equation differs inside by a nonvanishing factor and retains regularity and all marked arcs there. Take the interval with endpoints sufficiently far out in the fixed scaled coordinates for the confinement result and enlarge the complex disk first if necessary. This uses only fixed radii, with no uniform claim on expanding disks.
