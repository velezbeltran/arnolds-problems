# 2001-1 · A fourfold point with nonreal branches

**29 December 2026 · candidate local obstruction.** For Arnold's quintic Hessian compact-component question on pp. 137–138, this complements [the split-quartic calculation](10-quartic.md). It also works for unrestricted sextic perturbations. The first missing case is an ordinary fourfold point with all four tangent lines real. A repeated tangent also needs a different argument.

## Statement

Let a real polynomial of degree at most six have at the origin a lowest homogeneous part \(P\) of degree four, with four distinct complex projective roots of which \(s=0\) or \(2\) are real. Then in a coefficient neighborhood there are at most **nine regular compact ovals**. In particular this applies to the Hessian determinant of \(F_5+A_4\) whenever \(P=\det D^2A_4\) satisfies these hypotheses, with no restriction on the homogeneous quintic \(F_5\).

For example \(A_4=xy(x^2-xy+y^2)\) has \(P(t,1)=-9(t^2-1)^2+12t(t^2-t+1)\). Dividing by \(t^2\) and setting \(w=t+t^{-1}\) gives \(-9w^2+12w+24\), with one root above 2 and one strictly between \(-2,2\). Thus \(s=2\).

## Reduction to a cut complex curve

After a real linear substitution arrange that the vertical direction is not a tangent. Rescale both variables by a sufficiently small positive constant and divide by its fourth power. In the projective space of sextic equations the result is arbitrarily close in coefficients to
\[
 z^2 P(x,y).
\]
We prove the bound in a neighborhood of this last polynomial. It suffices to consider smooth complex projective sextics defined over the reals, since they are dense and any specified regular compact ovals persist in disjoint annuli. A smooth complex plane sextic \(X\) is connected by Bézout and has genus ten. We use the usual Harnack inequality as in [Degtyarev and Kharlamov, §2.3.1 and the paragraph following it, p. 9](https://arxiv.org/pdf/math/0004134#page=9). For a closed connected oriented surface of genus \(g\) with an orientation-reversing involution fixing circles this follows by taking the quotient. Its Euler characteristic is \(1-g\), and capping the boundary circles gives Euler characteristic at most two.

In the chart \(z=1\) cut at the boundary of the complex bidisk
\[
 |x|\le 1,\qquad |y|\le M
\]
for \(M\) greater than every absolute tangent slope plus one. For the limiting equation the cut is four disjoint circles, graphs of the four slopes times \(x\) over \(|x|=1\), avoiding the other face. Transversality and these separated graphs persist on a whole complex coefficient ball by compactness and the implicit function theorem. For real coefficients conjugation preserves exactly \(s\) of these circles, with two real points each, and pairs the rest.

Both parts of the cut complex surface are connected, as justified below. Cap each of their four boundary circles with a disk. Conjugation extends over paired disks by exchange, and over an invariant disk by reflection, using the boundary coordinate \(x\). Thus each preserved boundary circle connects its two real endpoints by a single arc in the cap. If \(g_1,g_2\) are the capped genera then Euler characteristic gives \(10=g_1+g_2+3\). The capped surfaces together have at most \(g_1+g_2+2=9\) real circles by Harnack. For \(s=0\) this counts every real circle of the original sextic. For \(s=2\), undoing the first cap pair and gluing across that cut joins two different real circles into one since they lie on opposite surfaces. The second gluing increases the number by at most one. This proves the bound.

## Connectivity check

The smooth complex sextics in the coefficient ball form a path-connected set. The complex line between two smooth equations meets the discriminant hypersurface in at most finitely many points, which can be avoided inside the ball. Along a smooth such path the cut pieces stay diffeomorphic. Indeed the total surfaces and their cut boundaries project submersively to the path parameter by smoothness and transversality. Lift the parameter vector field locally, tangent to the cut on boundary charts, combine by a partition of unity and integrate on the compact family. It therefore suffices to exhibit connectivity for each piece separately. Equations singular away from the piece under consideration may be used if the piece is smooth and transverse, since then a further arbitrarily small generic complex perturbation preserves it by the same argument.

For the interior take \(P(x,y)=\epsilon\) with \(0<|\epsilon|\) small. This curve is smooth by Euler's identity. Over \(|x|\le1\) all four roots in \(y\) lie within \(|y|<M\) by continuity or Rouché's theorem. Projection to \(x\) is a finite degree-four map, so every component meets the fiber \(x=0\) by openness and properness in the open disk. These four points are connected inside the piece. In projective direction space the equation on each radial line is a fourth-root cover, \(r^4 P(u)=\epsilon\), for a local representative \(u\) of a direction. Take a fixed loop based at the vertical direction going to a small circle around one simple tangent root, going once around it and retracing the path. Monodromy cycles the four points, and the lifts stay inside the bidisk for small \(\epsilon\) by compactness of the loop away from the roots.

For the exterior take \(z^2 P(x,y)+\epsilon Q_6(x,y)\), where \(Q_6\) has six simple projective roots disjoint from those of \(P\). Off the origin this curve is smooth and connected. Indeed projection to \([x:y]\) gives the double cover with \(z^2=-\epsilon Q_6/P\) in local direction coordinates, missing the four poles and branched simply at the six zeros. Inside the bidisk and off the origin every branch is a punctured disk. To see this, write \(y=xt\), divide by \(x^4\), and solve
\[
 P(1,t)+\epsilon x^2 Q_6(1,t)=0
\]
for the four simple slope branches over \(|x|\le1\). There are no additional solutions in the bidisk. Otherwise as \(\epsilon\to0\), normalizing \((x,y)\) to unit length would give a limiting direction where \(P\) vanishes, already covered by these branches. Removing the interiors of these four punctured disks keeps the exterior connected, since paths entering them can be rerouted on their boundary circles. This finishes the connectivity proof.
