# [2001-1](../../../catalog/2001/2001-1.json), pp. 137–138 · A collar at infinity for perturbations of odd potentials

**29 December 2026. Candidate local obstruction.** Let \(G=\det D^2(F_5+F_3)\) for real binary forms and write
\[
 G=A+B+C,\qquad \deg(A,B,C)=(6,4,2).
\]
Assume \(C<0\) on the unit circle and \(A\le0\) there, with at most two real projective zeros, each exactly double. Then in a coefficient neighborhood of \(G\) among all real sextics, each sextic, **with no sign restriction on its perturbed leading form**, has at most nine regular compact ovals. This extends the strictly negative case of [the article](../paper.tex). There are no assumptions of odd symmetry on the perturbation, Hessian structure on the perturbation or simplicity of finite singularities of the limit. The first cases excluded from the statement are higher-order zeros of \(A\) and degenerate or indefinite \(C\).

For a squarefree \(F_5\) with \(A\le0\), the hypothesis on the roots of \(A\) is automatic. The [multiple-root normal form](10-affine.md) shows that a multiple root off \(F_5=0\) is double except in a binomial or pure-power case incompatible with nonpositive nonzero \(A\). Three real double roots are impossible by the supplementary multiplicity argument of [06-singular](06-singular.md).

## Reduction on the projective collar

Suppose there is a contradicting sequence \(g\to G\). Perturb each \(g\) slightly to make its leading form squarefree, then by a constant so its affine zero set is regular, retaining any chosen ten regular ovals. Near the origin the Hessian of the polynomial \(g\) itself is negative definite uniformly on a small fixed disk and the boundary values are negative. This region contributes at most one circle by strict concavity. Outside the disk use unit direction \(w\) and reciprocal radius \(z\), so the equation at the limit reads
\[
 q(w,z)=A(w)+B(w)z^2+C(w)z^4=0 .
\]
In the projective collar \(z\) is signed with \((w,z)\sim(-w,-z)\), and the corresponding perturbed function is \(z^6g(w/z)\), extended polynomially. The infinity line is \(z=0\).

The angular octic \(D=B^2-4AC\) is not identically zero. In fact \(C<0\) makes \(F_3\) split with distinct factors, hence equivalent under real coordinates and scaling to a harmonic cubic. This follows by the normal forms \(x^3\pm xy^2,x^2y,x^3\) or a linear change taking the three real lines to those of the real part of a complex cube. Work in harmonic coordinates and put \(T=\Delta F_5,\ Z_j=(F_j)_{xx}-(F_j)_{yy}+2i(F_j)_{xy}\). Since \(4\det D^2 f=(\Delta f)^2-|Z_f|^2\), an identically zero discriminant implies
\[
 |Z_3|^2 T^2=\operatorname{Im}(\overline{Z_3}Z_5)^2.
\]
But \(|Z_3|^2\) is a nonzero multiple of \(x^2+y^2\), nonsquare even over the real rational function field. Thus \(T=0\), making \(F_5\) harmonic as well. Now \(Z_3,Z_5\) are nonzero multiples of \((x-iy),(x-iy)^3\), respectively, impossible in the displayed identity.

At each projective zero of \(A\) choose a local angle \(x\) centered at the zero. In a small rectangle \(|x|\le h,\ |z|\le\eta\) the second derivative in \(x\) of \(q\) is strictly negative, with negative values on the two sides \(x=\pm h\). For each \(z\) there is a unique interior maximum \(m(z)\), smooth under small perturbations, analytic at the limit. The rectangles can use a common sufficiently small \(\eta\). Outside them in the collar all values are strictly negative.

If \(B(0)\ne0\), the leading term of \(m(z)\) is \(B(0)z^2\). If \(B(0)=0\), let \(j\ge2\) be the multiplicity of this zero of \(D\). Then \(m\) has order exactly \(2j\). To see this set \(t=z^2\) and write
\[
 q=C(x)(t-b(x))^2+d(x),\qquad b=-B/(2C),\quad d=-D/(4C).
\]
For \(j=2\) the Hessian of \(q(x,t)\) at zero is nonsingular by this completed square, and eliminating \(x\) by \(q_x=0\) leaves a nonzero quadratic term by the Schur complement. When \(j>2\), \(b'(0)\ne0\) by \(A''(0)<0\). At the critical point \(x(t)\), the equation gives \(t-b(x(t))=O(x(t)^{j-1})\), so \(x(t)=t/b'(0)+O(t^2)\) and the leading term is the one from \(d(t/b'(0))\). In particular, if \(j>2\), the sign of the leading term of \(m\) is that of \(D\) on the side \(B>0\). This also holds for \(j=2,\ b'(0)\ne0\): the Hessian determinant has sign opposite to that of the quadratic term of \(d\), and \(q_{xx}<0\). If \(b'(0)=0\), necessarily \(j=2\) and the leading term of \(m\) is negative.

Write the order as \(2j\), taking \(j=1\) when \(B(0)\ne0\). The perturbed maximum has at most \(2j\) zeros on \([-\eta,\eta]\) by Rolle, all simple by regularity, and does not vanish at zero by simplicity of the leading roots. A positive interval with both ends interior gives one projective circle by the two graphs on either side of the maximum and the simple endpoints. If it meets \(z=0\), cutting the infinity line leaves no compact oval from that interval. If the limiting maximum is positive for small nonzero \(z\), both ends \(z=\pm\eta\) have positive perturbed maximum. There are at most \(j-1\) positive intervals with both ends strictly interior, including the case with no roots and just one full positive interval. If the leading sign is negative there are no boundary crossings and at most \(j\) extra ovals inside.

## Replacing the collar while retaining all required pairings

On \(|z|\le\eta\) replace the perturbed equation by \(q-\epsilon\) for arbitrarily small \(\epsilon>0\). On \(\eta\le|z|\le2\eta\) interpolate smoothly by an even cutoff to the actual perturbed equation, which is unchanged beyond that band. Choose \(\epsilon\to0\) along the sequence. Away from the rectangles there are no collar zeros, and in them the transition band has only regular angular graphs by the strict sign of \(m\) there. This follows by first choosing \(h\), taking the maximum analysis on a fixed slightly larger collar, then shrinking \(\eta\). In each rectangle \(m-\epsilon\) is either negative everywhere or has just one simple zero on each side, by strict monotonicity away from zero on the small half intervals. Thus in the new collar the two crossings at \(z=\eta\), if present, are paired there and likewise at \(z=-\eta\), with no internal ovals. Any compact affine oval in the original curve entering the collar from outside must return on the same side, since it cannot use an arc through \(z=0\). There are just two available endpoints on that side. Consequently every pairing it uses is retained. The replacement can join previously unbounded arcs but cannot alter or merge the already closed affine components outside the extra ovals. We work with this smooth replacement only for counting, not as a polynomial construction.

Every ray meets the resulting exterior curve in at most two points counted with multiplicity. Here are details for the only potential loss of uniformity. For directions having \(A\ne0\) at the limit, use compactness and Rolle at finite positive roots of the quadratic in \(z^2\), since no root can approach zero. At a zero of \(A\) with \(B\ne0\), the model has at most one root tending to zero on the positive side (exact quadratic on the inner collar), and at most one other positive limiting root, simple. At a common zero of \(A,B\) all roots tend to zero and there are at most two from the exact quadratic there. This subsequence argument proves the uniform bound. A winding oval then precludes any nonwinding oval and there are at most two winding ovals. Indeed any ray has at least one point of a winding oval and a nonwinding oval has two points on some ray. If \(B\le0\) at a zero of \(A\), that exact direction misses the whole exterior curve for sufficiently small perturbations, since \(q<0\) for \(z\ne0\) there and the innermost collar has \(q-\epsilon<0\). In this event there can be no winding oval.

## The angular budget

A nonwinding oval requires two distinct angular critical points. At any positive finite limiting double root in \(z\) we have \(B>0,D=0\) and the radial second derivative is nonzero. The critical radius continues smoothly, with limiting critical value \(-D/(4C)\). Repeated Rolle bounds the number of nearby angular critical points by the order of the zero of \(D\), once per oriented lift. This applies also across the compact transition band. Only finitely many such limiting radii occur, and the collar can be chosen to exclude them.

Any critical points tending to \(z=0\) require \(A=B=0\) at the limiting direction, since on the exact collar the condition is
\[
 B>0,\qquad D+4C\epsilon=0 .
\]
This permits at most one such point per oriented lift near a common zero, and none when the leading sign of \(m\) is negative. In fact \(-D/(4C)=\epsilon\) is monotone-invertible on each sufficiently small punctured side on which the left side is positive. Only the side with \(B>0\) is possible when \(B'\ne0\), and the displayed sign calculation for \(m\) applies. If \(B'=0\), \(D\) is negative on both sides.

Consequently each common zero of order \(j\) in \(D\) pays for at most \(j\) ovals in total, counting the extra ovals and half of all angular critical points at its two lifts. The other available roots pay their multiplicities. Zeros of \(A\) with \(B>0\) cost nothing. This leaves only the distinct zeros of \(A\) with \(B<0\), at most two, each costing at most one extra oval. These costs are covered as follows.

If some point has \(B>0,D>0\), start at a negative-\(B\) zero of \(A\), where \(D>0\), and travel to the specified point along both projective arcs. At the first zero of \(B\), \(D<0\) unless that direction also has \(A=0\). In the former case there is an intervening unavailable root of \(D\) with \(B<0\). At most one of the two arcs can have a common zero as the first zero of \(B\), and neither can if there are two negative-\(B\) zeros of \(A\). Thus there are enough distinct unavailable roots. If there is no point with \(B>0,D>0\), every direction with \(B>0\) has \(D\le0\). The same argument still works on choosing any such direction as the destination, since the first zero of \(B\) is strictly before it. Finally if \(B\le0\) everywhere, there are no finite available roots, and each common zero of \(A,B\) has \(B'=0,\ j=2\), costing at most two. With at most two directions of \(A=0\) the budget is then at most four. In all cases the exterior count is at most eight by the degree of \(D\). Adding the possible central oval proves the assertion.

**Status.** This addresses a limiting regime that was excluded by the strict leading sign in the earlier argument. Allowing unbounded arcs in the original nearby curve uses only the one-sided retention of pairings. The total affine count is not estimated here.
