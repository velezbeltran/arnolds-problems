# 2001-1 · Concentrating inflections on one of three colors

**29 December 2026 · candidate lower bound for algebraic graphs.** In the single-valued algebraic class of [07-algebraic](07-algebraic.md), combining the strip construction there with the input below gives at least
\[
                  \tfrac43 d^3-O(d^2)
\]
regular compact parabolic components. The construction changes the input curve only. This concerns the final paragraph on p. 138, and does not give this rate for polynomial or rational potentials. The first remaining question here is the optimal leading coefficient.

## Plane curve

Use the lattice points \(p=(i,j)\) of \(d\Delta\), the triangle \(i,j\ge0, i+j\le d\). Color a point red if \(i-j\equiv0\pmod3\). Set \(\delta=1/10\). For positive \(t\) tending to zero take the polynomial
\[
 P_t(x,y)=\sum_{i,j}(-1)^{ij}t^{h(i,j)}x^i y^j,\qquad
 h(i,j)=i^2+ij+j^2-\delta\mathbf1_{\rm red}(i,j).
\]
I will use only points with \(i,j,d-i-j\ge 2\). There are \(d^2/2-O(d)\) of these points, \(d^2/6-O(d)\) of them red by counting residue classes on each row. Each point gives its own compact regular oval. Every red point gives one with at least **six real flexes**. Thus almost all real flexes allowed by Klein's inequality occur on just a third of the selected ovals.

Here is a direct local proof. At \(p\) work in the quadrant with signs \(((-1)^{j+1},(-1)^{i+1})\). Divide by the nonvanishing term of \(p\) and put
\[
 |x|=t^{-(2i+j+U)},\qquad |y|=t^{-(i+2j+V)}.
\]
For each available offset \(w=(r,s)\) the relative term is
\[
 (-1)^{rs+r+s}t^{c_w-rU-sV},\qquad
 c_w=r^2+rs+s^2+\delta(\mathbf1_{\rm red}(p)-\mathbf1_{\rm red}(p+w)).
\]
The six neighbors \(\pm(1,0),\pm(0,1),\pm(1,-1)\) all have negative sign and \(c_w\in[.9,1.1]\). Let \(C_p\) be the hexagon given by their six inequalities \(rU+sV\le c_w\). Each side occurs, as the point at its midpoint for the standard hexagon can be scaled to reach that side with the other five inequalities strict. The hexagon lies in \(\max(|U|,|V|,|U-V|)\le1.1\). For every other nonzero offset put \(l=\max(|r|,|s|,|r+s|)\ge2\). On the hexagon the linear term is at most \(1.1 l\) by the six vertices of the standard hexagon, while \(c_w\ge3l^2/4-.1\). Thus all other monomials have a strict uniform gap even on the hexagon enlarged by a factor 1.05.

On each ray \((U,V)=\lambda W\), \(W\in\partial C_p\), the normalized polynomial is positive at .95 and negative at 1.05 for small \(t\), uniformly in \(W\). Its derivative in \(\lambda\) is strictly negative on this collar. Indeed some active neighbor has \(w\cdot W=c_w\ge.9\), contributing at least \(.9|\log t|t^{.055}\) in absolute value. Other neighbors with positive dot product help, and all opposing terms are smaller by a positive power of \(t\). This gives one simple closed regular oval with the positive sign inside. Distinct points using the same quadrant have both offset coordinates even. Their closed dominance hexagons in common logarithmic coordinates are disjoint by the strict gap for all nonneighbors. Use thinner fixed collars if needed to separate the finitely many hexagons. Their compact disks in the plane miss the axes.

## The six curvature signs

At red \(p\) the hexagon is standard with radius \(a=1+\delta\). Near the corner \(U=V=a\) put
\[
 X=t^{2i+j+a}|x|,\qquad Y=t^{i+2j+a}|y|.
\]
On compact sets of positive \(X,Y\), the normalized equation is
\[
  1-X-Y-t^{1-2\delta}XY+o(t^{1-2\delta})=0
\]
with derivatives through order two. The special fourth term comes from the red offset \((1,1)\), which has negative sign. The remaining neighbors have exponent at least \(a\). Among nonneighbors with \(l=2\), only \((1,1)\) has both \(r+s=2\) and quadratic value three. Larger \(l\) give a strictly higher exponent by the previous bound. At the nearby zero with \(X=Y\to1/2\) the second derivative on a tangent vector tending to \((1,-1)\) is therefore positive. This point belongs to the selected oval by the collar property. The tangent line locally enters its disk.

At the opposite corner \(U=V=-a\) use the same substitutions with \(-a\) replacing \(a\). The limiting equation is \(1-X^{-1}-Y^{-1}=0\). At \(X=Y=2\) its second derivative on the tangent is strictly negative, so at the nearby point the tangent line locally stays outside the disk.

These two calculations give the signs at all six corners by cyclic permutation of the **three homogeneous coordinates**. In fact the relative homogeneous exponents are \((r,s,-r-s)\). Their quadratic value is half the squared norm, the red offset condition means their three entries are congruent modulo three, and the sign is positive precisely when all are even. Thus these rules are invariant under the permutation. In positive local coordinates \(\xi=t^{2i+j}|x|,\eta=t^{i+2j}|y|\) the change is a projective transformation permuting \([\xi:\eta:1]\), preserving local lines and the signs of the normalized polynomial. Only the available far offsets may change, and the same strict gap estimates apply. All required offsets are present by the initial margin of two. The three images of one corner alternate on the hexagon with the three images of the opposite corner. As the oval is a radial graph in logarithmic coordinates, the six samples occur in that cyclic order on it. Along the oval the sign of the second derivative on the tangent to its defining function must change between each consecutive pair. This forces six distinct inflections.

## Counts and the line requirement

The restriction to \(x=0\) has \(d\) simple real zeros for small \(t\). Indeed the successive height differences on this side strictly increase. Balancing consecutive powers of \(y\) leaves their binomial after rescaling, with a simple nonzero real root. The scales are all distinct, as detailed in 07-algebraic.

For fixed sufficiently small \(t\), perturb generically, retaining the ovals, the six strict tests per red oval, and the simple intersections with the axis. We may assume complex projective nonsingularity and all real flexes ordinary. For the latter an order-four contact imposes four independent homogeneous coefficient conditions at a specified real point on a specified line, and the incident point-line flags have dimension three. Thus the bad coefficient set has measure zero by the smooth incidence parametrization. By [Klein's inequality as stated in Brugallé and López de Medrano, Theorem 1.1, p. 74](https://journalofsingularities.com/volume4/brugalle-lopez.pdf#page=1), there are at most \(d(d-2)\) distinct real inflections. Only \(O(d)\) nonred ovals can therefore have any inflection. We retain at least \(d^2/3-O(d)\) compact ovals without inflections, and use the consecutive arcs between all flexes on each red oval, at least \(d^2-O(d)\) arcs in total.

The chart adjustments in 07-algebraic work here as arbitrarily small projective perturbations of the line at infinity and of the line cutting the curve in \(d\) points. Both lines can be kept off all the selected compact disks. This makes the affine Hessian of the defining polynomial strictly negative at the real flexes and the prescribed line intersections noninflectionary. Set \(b=m-2\) with \(m\) the largest odd integer at most \(d\). The strip formula of that note gives
\[
 d\binom{b-1}{2}+
 (d^2/3-O(d))b+(d^2-O(d))\lfloor (b-1)/2\rfloor
 =\tfrac43 d^3-O(d^2).
\]
The small choices are made separately at each fixed degree. No simultaneous limit is needed.

## Optional elementary replacement for Klein's inequality

In fact **all** selected nonred ovals are uninflected. This suffices in the count above, since the red ovals already have the required number of flexes after generic perturbation. Here are details giving a proof without invoking any inflection bound.

Use the same projective permutations and interchange of the first two coordinates. They preserve the sign and norm rules, and a nonred center still has the red offsets specified by one of the two nonzero residues of \(r-s\). Indeed the three entries of \((r,s,-r-s)\) have cyclic differences congruent modulo three, with a common change of sign if two entries are swapped. Thus it suffices to check the two corner types and a side with active neighbor \((1,0)\).

For the corner with active neighbors \((1,0),(0,1)\) write
\[
 \alpha=c_{(1,0)},\quad \beta=c_{(0,1)},\quad
 X=t^{2i+j+\alpha}|x|,\quad Y=t^{i+2j+\beta}|y|.
\]
Here \((\alpha,\beta)\) is \((.9,1)\) or \((1,.9)\). In these coordinates the equation has terms
\[
 1-X-Y-t^h X/Y-t^{h'}Y/X-t^{1.1}XY,
 \qquad h=2\beta-\alpha,\quad h'=2\alpha-\beta.
\]
One of \(h,h'\) is .8 and the other 1.1. All omitted exponents exceed .8. Indeed for the remaining neighbors they are at least 1.8, for \(l=2\) check the offsets with \(r+s=2\) (the two extra ones have quadratic value four), and for \(l\ge3\) use the norm bound. On compact sets of positive \(X,Y\), the first curvature term is therefore a negative multiple of the second derivative of \(X/Y\) or \(Y/X\) along the line \(X+Y=1\), strictly negative. The opposite corner after rescaling by the two active reciprocal monomials again gives \(1-X^{-1}-Y^{-1}\), strictly negative on tangents in the same sense.

For completeness we must check sequences between those compact corner charts. In any sequence on the ovals, the six neighbor magnitudes are bounded and sum to \(1+o(1)\) by the collar gap. Passing to a subsequence, the limiting logarithmic coordinates lie in the hexagon, and only active neighbors can have nonzero limiting magnitude. Two nonzero limits are covered by a corner chart. With just one, arrange that \(X\to1\) and \(Y,W\to0\), where \(W=t^h/Y\) so that \(XW\) is the other adjacent neighbor.

In the equation rewrite each negative power of \(Y\) using \(W\), now viewed as independent. All powers of \(t\) remain nonnegative. For \(s<0\) this is exactly the supporting inequality at the other end \((\alpha,\beta-h)\) of the side, and for \(s\ge0\) it is that at \((\alpha,\beta)\). The limiting equation is \(1-X-Y-XW=0\), since the only zero exponents come from these two endpoint triangles. Solve near \((X,Y,W)=(1,0,0)\) as \(X=\phi_t(Y,W)\), analytic also in \(t^{1/10}\), with \(\phi_0=(1-Y)/(1+W)\). At \(W=0\) the first correction is
\[
 \phi_t(Y,0)=1-Y-
 \begin{cases}
 t^{.8}Y/(1-Y)+o(t^{.8})&h=1.1,\\
 o(t^{.8})&h=.8.
 \end{cases}
\]
The remainder estimate holds with derivatives, by the analytic expansion. On substituting \(W=t^h/Y\),
\[
 Y^2 X''(Y)=Y^2\phi_{YY}-2YW\phi_{YW}+W^2\phi_{WW}+2W\phi_W.
\]
Along the sequence the last three terms are \((-2+o(1))W\), and replacing \(\phi_{YY}(Y,W)\) by \(\phi_{YY}(Y,0)\) costs only \(O(Y^2 W)\). In the first case that derivative is negative, and in the second case its contribution is \(o(W)\). Hence there is no zero curvature in the remaining charts. This proves the claimed elementary alternative.
