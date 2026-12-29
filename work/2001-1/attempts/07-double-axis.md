# Cutting the double axis · 29 December 2026

[2001-1](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate neighborhood obstruction.** In the exceptional cases left by [09-neighborhood](09-neighborhood.md), consider the normalization
\[
 f_0=(x^4+\sigma y^4)/12+a x^5/20+b x^4y/4+g y^5/20,\qquad \sigma=\pm1 .
\]
Assume \(b\ne0\). For \(\sigma=-1\) allow all \(a,g\). For \(\sigma=1\) assume \(g\ne3b\). In a coefficient neighborhood of \(f_0\) the Hessian zero set has at most nine projective components, hence at most nine compact affine components and twelve affine components in total. The argument actually bounds all nearby **smooth complex projective sextics** defined over the reals by nine real circles. The singular transfer for Hessians is as in [09-neighborhood](09-neighborhood.md): an irreducible sextic with ten real components can be perturbed in the cubic matrix entries to have at least ten regular projective circles, then as a sextic to be complex smooth. A reducible sextic cannot have ten real projective components. The coincident-contact section also covers \(\sigma=1,\ g=3b\) for compact affine components only. The later separable section covers \(b=0,\ ag\ne0\) for compact affine components.

**Guide.** Together with [07-last-axis](07-last-axis.md) these arguments give the candidate nine-compact-component bound in all the displayed cases with a nonzero fifth-degree part. The proof for the last case uses the weighted perturbations and intrinsic cut below. The final supplementary section gives stronger projective results at selected relative rates. The other ingredients of the squarefree-quartic neighborhood argument are in [09-neighborhood](09-neighborhood.md) and the notes cited there. Uniformity on compact sets of normalized pairs then follows by a finite subcover. No claim about quartics with repeated factors is included.

## Four attachments

Use projective coordinates \([x:y:z]\). The limiting matrix and determinant are
\[
 \begin{pmatrix} x^2(z+a x+3b y)& b x^3\\ b x^3& y^2(\sigma z+g y)\end{pmatrix},
 \qquad x^2 R,\qquad
 R=y^2(z+a x+3b y)(\sigma z+g y)-b^2 x^4 .
\]
The quartic misses \([1:0:0]\). Its projection onto \([x:y]\), after resolving the origin \(O=[0:0:1]\), has quadratic equation in \(\ell=z/y\), with \(t=x/y\),
\[
             (\ell+a t+3b)(\sigma\ell+g)=b^2t^4 .
\]
The discriminant, up to a positive factor, is
\[
         (a t+3b-\sigma g)^2+4\sigma b^2t^4 .
\]
Thus the quartic is irreducible except when \(a=0,\ g=3\sigma b\), in which case it consists of two smooth conics. Indeed a polynomial square with nonzero leading coefficient but vanishing cubic term would be the square of an even quadratic. Its linear term forces \(a(3b-\sigma g)=0\), and comparison of the other coefficients then gives the exception. No component is lost on \(y=0\).

The intersections with the line \(D=\{x=0\}\) are as follows.

* At \(O\) there are two smooth transverse-to-\(D\) branches tangent to one another, \(y=\pm b x^2/\sqrt{\sigma}+O(x^3)\) in \(z=1\). They are exchanged by conjugation for the minus sign.
* In \(y=1\) there are the two points \(\ell=-3b,-\sigma g\), each transverse if distinct. At coincidence the two branches are still smooth transverse to \(D\). For \(a\ne0\) their tangents are distinct by the equation. For \(a=0\) the conic branches have contact two.

Consequently four simple branch contacts are counted, including both branches at a multiple point. At distinct contacts use small disjoint base disks on \(D\), meaning one disk for each spatial point, including one disk for the two branches at \(O\).

## The strip on the line is connected

We detail this step since treating the two sheets of a perturbed double line as independent can give a spurious extra circle. Use a real linear projection to \(D\) from a point off \(D\) and the quartic, fixing \(D\) and avoiding all tangent directions at the contacts. Its fiber coordinate normal to \(D\) is a local coordinate of the bundle \(\mathcal O_D(1)\), by writing the ambient vector as a vector of \(D\) plus a multiple of the center. Let \(w\) denote this normal coordinate. Outside the base disks the two roots near \(D\) form a degree-two sheeted surface, possibly branched. Over each base disk include the two line roots **and** the local quartic branches at that contact. Use small normal disks there, with all other roots excluded. These finite coverings with multiplicities persist for every sufficiently small smooth perturbation by the argument principle on the fiber circles. The groups glue by the separation on the base boundaries. Choose base disk radii to avoid critical values on the boundaries for the actual smooth curves, e.g. by arbitrarily small variations in fixed intervals of admissible radii. All separation estimates hold on collars of those boundaries. This gives a compact complex surface with boundary in the sense of a bordered Riemann surface, called the core. Its only boundary circles are the four single-sheet quartic boundaries. The construction respects conjugation.

Each connected piece over a base disk must meet at least one of the two line sheets on its boundary. Otherwise that piece would have only quartic ends. Form the product of all differences of its fiber roots from the remaining roots over the disk, in a local trivialization. The product is holomorphic by symmetry and removable singularities at branch values, and has no zero because distinct pieces are disjoint. But on the boundary its winding is positive. At the limit each cross difference between distinct quartic branches vanishes to order one or two at the center and each difference from a line sheet has order one. These boundary windings persist even if the line sheets exchange, using their product. This contradicts the argument principle.

If the outside two-sheet surface is connected the claim follows. Otherwise it consists of two unbranched degree-one graphs. Suppose that no disk joins them. Over every disk there are then exactly two pieces, one for each line sheet. Use the same product of cross differences. Its winding must again be zero, but this time one factor on the boundary is the difference of the two outside graphs. Every other factor contributes a positive winding by the preceding local expansions, and at least one such factor occurs. Thus the difference of those two graphs has **negative** winding at every base disk boundary oriented around the disk. This is impossible. It is a nowhere-zero section of \(\mathcal O_D(1)\) on the outside region, and the sum of its windings in the disk trivializations is one. For an elementary check divide by a linear form with a simple zero inside one disk. The quotient is single-valued and nonvanishing on the outside, so its boundary windings sum to zero. This proves connectivity.

## Counting the real circles

When \(R\) is irreducible the exterior of the core is connected. Indeed the smooth part of the quartic away from small disks at the four branch contacts and any other singularities is connected by normalization. This compact piece persists by smooth convergence. Filling the remaining small neighborhoods of isolated singularities cannot add a separate closed complex component in a ball, by the maximum principle. More explicitly take disjoint balls transverse to each punctured singularity germ. Outside the balls and the core there is uniform convergence on compact regular pieces and no other limiting points. Inside a ball every piece meets a boundary circle already on the connected part. These observations also identify the exterior in the two-conic case, where the two conics only meet on \(D\). There it consists of two punctured spheres.

We use the following elementary topological counts, as in [09-cusps](09-cusps.md). A compact connected complex curve of genus \(h\) with conjugation has at most \(h+1\) real circles by the Euler characteristic of the quotient. This works also after capping cut boundary circles by disks, with reflection for an invariant circle having two fixed points and paired disks for conjugate circles. Cutting and capping along \(m\) circles whose removal leaves a connected surface reduces genus by \(m\). If the removal leaves \(r\) pieces the sum of their capped genera is lowered by \(m-r+1\). Finally joining two reflected caps by a real neck instead can reduce the real count by one if it connects different circles, or increase it by at most one in any case. These counts follow by cutting the two real cap intervals and pairing their four ends.

For \(\sigma=-1\) and irreducible \(R\), cut the two conjugate boundary circles at \(O\). The surface remains connected, since the core and exterior are connected and still attached at the other two boundaries. Neither cut sees any real point. Capping therefore gives the same real count on a genus-eight surface, at most nine. For two conjugate conics cut all four necks. The resulting two spheres are exchanged and have no real points in their union. The core has capped genus \(10-(4-3+1)=8\), again sufficient.

For \(\sigma=1,\ g\ne3b\), the discriminant quartic is strictly positive on the real projective direction line and has four simple complex roots. Indeed its two quadratic factors have no common root, and their individual discriminants have nonzero imaginary parts. The normalized exterior after capping has genus one by the degree-two covering, with two real circles. Each contains one of the two points over \(t=0\): the roots in \(\ell\) are ordered and separated on the real affine line and do not exchange at infinity since the leading behavior is \(\pm |b|t^2\). In particular both circles are marked by cuts. The core has capped genus \(10-3-1=6\) and at most seven real circles. Of the four real gluings do first the two connecting the two different exterior circles to the core. Each reduces the real count by one. The last two can add at most one each. Thus there are at most \(7+2-2+2=9\) real circles. This proves the stated bound.

**Checks.** The argument uses ordinary complex normalization and the genus ten of a smooth plane sextic. The connectedness proof concerns the whole strip, including all collision scales, and does not assume that the leading perturbation splits the sheets simply. It awaits independent review.

## Coincident contacts with the plus sign

For \(\sigma=1,\ g=3b,\ b\ne0\) the same neighborhood still excludes ten **compact affine** components. Here I make no claim of nine projective components. At infinity \(\ell=3b\) in the shifted variable \(\ell=z/y+3b\), the residual equation is
\[
                 3b(3b+a t)-b^2 t^4=0 .
\]
There are simple real roots of both signs, since the function is strictly concave with positive value at zero and tends to negative infinity in both directions. They belong to separate exterior arcs cut off by the core boundaries. Indeed on an exterior arc \(t\) avoids zero and infinity, since at the limit the locus \(x=0\) or \(y=0\) on the quartic is confined to the contact neighborhoods. This separation persists for the actual compact regular exterior pieces, and the two transverse intersections persist.

If \(a\ne0\), the residual normalization has genus zero: dividing the discriminant by \(t^2\) leaves \(a^2+4b^2t^2\), giving exactly two simple complex branch points. Its real locus is one circle by genus zero and the exhibited real points. The only singularities are at the two contacts, so the capped exterior is exactly this sphere with conjugation. When \(a=0\) there are two real conics and the two selected points are on the **same** conic, since \(3b=\pm b t^2\) selects only the plus sign. Again each capped exterior piece is a sphere with one real circle. Write \(r\) for the number of exterior spheres, one or two. The connected core has capped genus \(10-(4-r)=6+r\) and hence at most \(7+r\) real circles. Each exterior sphere is attached at real cuts, so at least \(r\) gluings decrease the count. The upper bound is \(7+r+r-r+(4-r)=11\).

If there are at most ten projective circles, the intersections at infinity already exclude ten compact ones. For eleven projective circles exactly \(r\) gluings must decrease the count. First attach each exterior circle once to the core, then do the remaining attachments in any order. Every remaining surgery therefore splits a real circle. In particular the distinct exterior arcs of the circle with the two selected points must end on distinct final circles. Indeed after its first attachment that circle minus the first cut is a single interval in one circle. At each later cut on that interval the other cap being removed is in the core, so a splitting surgery separates the two resulting exterior subintervals. A split at other caps cannot reunite any previously separated pieces. Therefore at least two projective circles meet infinity, again proving the compact bound.

For an irreducible singular Hessian with ten compact components take disjoint projective neighborhoods of those components avoiding infinity, and use the cubic-entry perturbation of [06-singular](06-singular.md) inside the same coefficient neighborhood. It retains a real zero in each neighborhood with zero-free boundary, hence a compact circle in each after a further complex smoothing. This contradicts the preceding argument. As before a reducible determinant cannot have ten compact components. The following section treats a further separable case.

## Separable leading terms, both nonzero

Assume now \(b=0,\ ag\ne0\). I obtain the same bound **nine compact affine components** for Hessians nearby, both signs. The case with just one nonzero pure quintic term is treated separately. In this section, after rescaling the independent coordinates, write the limiting matrix as
\[
       \operatorname{diag}\big(x^2(z+x),\ \sigma y^2(z+y)\big) .
\]
Indeed take the new coordinates \(a x,\sigma g y\) and rescale the entries by a positive diagonal congruence. For the three entries \(A,B,C\) in the order top left, mixed, bottom right the derivative identities in the affine chart are now \(B_x=\kappa A_y,\ B_y=\kappa^{-1} C_x\) for a fixed nonzero \(\kappa\).

Suppose counterexamples converge to this limit. As before make arbitrarily small cubic-entry perturbations preserving ten compact components and yielding smooth complex projective determinants. This last generic choice is possible in the matrix family itself. At a prescribed projective point the rank-zero stratum imposes three independent conditions. At a rank-one matrix, determinant zero and the two tangential derivatives impose three, by freedom of the first jets of the entries. Varying the point costs only two dimensions, so the bad set is contained in a proper complex algebraic subset, by the projective incidence dimension bound. I specify how small to take these perturbations for the plus sign below. At infinity the limiting determinant is \(\sigma x^3y^3\), which changes sign. Thus at least one component meets infinity and the perturbations must have **eleven projective ovals**, the Harnack maximum.

### The four exterior arcs

Use a core about the two double axes. It includes the crossing \(O\) of the axes and four contacts, one per intersection of an axis with either of the lines \(z+x=0,z+y=0\). Each contact is a transverse double-line and single-line intersection. Cut off the four single branches as before. The exterior is a four-holed sphere with a single real circle after capping. Indeed outside the axes the two lines cross once at \(Q=(-1,-1)\). Smoothing this node connects the punctured lines by one annulus and connects their real circles by one neck, regardless of which saddle resolution occurs. To see the local annulus one may use complex Morse coordinates with parameter, in which the equation is \(uv=\epsilon\) with small \(\epsilon\ne0\). The rest consists of regular pieces as before.

The core is connected, by the following extension of the winding argument. Take a common real projection center missing the four lines and all the excluded tangent directions, so that the five contacts \(O\) and the four single-line contacts have distinct projections. Over each double line minus its three incident base disks take the two nearby sheets. At \(O\) use a disk covering with four roots, two from each axis on the boundary. At the other contacts use three roots, two from one axis and one from a single line. As before take the small fiber neighborhoods in local trivializations and avoid boundary branch values. In the common projection both axes are sections of the complement of the center, a line bundle \(\mathcal O(1)\) over the base. All other groups are separated on the indicated boundaries.

If the core were disconnected, partition it into two nonempty unions. Over each contact disk the cross-difference product between roots of different groups has winding zero, including the empty product. Sum over the five disks. Each cross difference between roots from distinct limiting lines contributes positively, with winding one, stable under the perturbation by separation on the boundary. If the roots on one of those lines exchange, take the full product over the permuted pairs in this calculation. When the two outside sheets of a given axis lie in different groups they are separate single graphs, and the windings of their difference over the three disks total one by the same line bundle argument. Otherwise no difference within that axis enters. All contributions are therefore nonnegative, and a nontrivial partition forces some positive contribution. Indeed without any such contribution each whole axis is in a single group, the groups agree at \(O\), and the four single branches agree with them. Every disk piece meets the boundary by the maximum principle. This proves connectedness.

The core capped genus is now seven. Equality in \(8+1-1+3=11\) forces the four open exterior arcs between the cuts to belong to four **distinct** final ovals by the same splitting argument as before. One useful consequence is that these arcs cannot have the same two adjacent complementary regions. Each oval is separating in the projective plane and disjoint from the others. A short path crossing one oval once and avoiding the rest cannot join the same two regions as such a path across another oval.

### A sign argument for the minus case

Here and below fixed compact paths avoiding the limiting zero set survive on all sufficiently close perturbations. Also a connected path on which the actual determinant is nonpositive lies in the closure of just one negative region. This follows from regularity and the local half-plane model along its zeros. In particular the entry curves \(A=0\) and \(C=0\) may be used to connect negative sides.

For \(\sigma=-1\) consider the two exterior arcs containing \(x=-1,\ y>0\) and \(y=-1,\ x>0\), respectively, away from the cuts. They are distinct since neither passes through \(Q\). Their positive sides are connected at the limit through infinity: the regions \(x<-1,\ y>0\) and \(y<-1,\ x>0\) join along a projective ray with opposite signs of the coordinates. Their negative sides are also connected after perturbation. The side \(-1<x<0,\ y>0\) connects to the central square \((-1,0)^2\) across \(y=0\) near \(x=-1\), by following \(A=0\). Indeed \(A_x\ne0\) in the limit there, and at both ends \(y=\pm c\) with small fixed \(c>0\) the determinant crosses regularly towards the stated negative side. Likewise \(-1<y<0,\ x>0\) connects to the same square across \(x=0\) along \(C=0\) near \(y=-1\). This contradicts distinctness as just explained.

### Plus case and the separation requirement

For \(\sigma=1\), all negative regions of the limiting complement are represented in **one** negative region \(N\) of the perturbed curve. More precisely, any fixed finite list of limit-negative points is contained there for sufficiently close perturbations. The two opposite regions \(x<-1,\ y>0\) and \(y<-1,\ x>0\) are connected via infinity. The region \(-1<x<0,\ y<-1\) connects to \(x>0,\ y<-1\) using \(C=0\) near \(y=-1,\ x=0\). The region \(-1<y<0,\ x<-1\) connects to \(y>0,\ x<-1\) using \(A=0\) near \(x=-1,\ y=0\). These exhaust the limiting negative complement.

In contrast, the four positive quadrants near \(O\) must stay in **distinct** regions. The regions \((-1,0)\times(0,\infty)\) and \((0,\infty)\times(-1,0)\) each meet one of the two exterior arcs avoiding \(Q\). The quadrant \((0,\infty)^2\) connects via infinity to \(x,y<-1\), while \((-1,0)^2\) meets the other positive sector at \(Q\). These last sectors are incident to the two different exterior arcs traversing the resolved saddle. Indeed the positive sectors at \(Q\) have opposite definite signs of the matrix in the affine chart. They cannot join across the local smoothing, and the two ends of each have equal trace sign, which fixes the matching. Thus all four are incident with different exterior arcs, and those arcs all have \(N\) on their negative side. This proves the separation requirement. It applies in particular to the opposite sides of either axis wherever the limiting transverse quadratic term is positive, by following the fixed regions just listed.

We show that \(N\) is the **only** negative region. This is impossible for eleven ovals: the exterior has negative sign since the odd-degree matrix cannot stay definite along the noncontractible loop in the exterior, and a single negative region would imply eleven unnested ovals. This scheme is excluded by the smooth sextic classification, for example [Kaihnsa et al., Theorem 1.1 and Table 7](https://arxiv.org/pdf/1703.01660).

### Controlling small negative regions

Use a sequence of negative points outside \(N\), passing to limits on the compact projective plane. A regular point of the limiting zero set is impossible by the implicit function theorem and the adjacent fixed negative side. At \(Q\) the saddle model similarly connects every local negative point to a fixed negative side. We give the elementary local arguments used at the other points, also for the rescalings below.

* Along a regular part of a double axis with negative transverse quadratic coefficient, use a transverse segment of fixed small length on which the determinant remains strictly concave. A negative point can be joined along the segment to a negative endpoint and hence to the known region. With positive coefficient the determinant is strictly convex and the endpoints are in distinct positive regions. It must have a negative minimum in between. Otherwise the segment is nonnegative and joins the same positive region by regularity, which is forbidden. These negative fiber intervals form one connected strip over every compact subinterval along that axis, by continuity of the minimizer. It therefore suffices to reach \(N\) at one such fiber.
* At a transverse contact of a double line with a simple branch use analytic coordinates \(X,\ell\) so that the limit is \(X^2\ell\), absorbing the nonvanishing unit into \(\ell\). After a small change of just the second coordinate each perturbation is exactly
\[
                       \ell X^2+\alpha(\ell)X+\beta(\ell).
\]
For clarity, solve \(H(X,\ell+\phi(X,\ell))=\ell X^2+\alpha(\ell)X+\beta(\ell)\) by the Banach implicit function theorem at the limit. Use power series with absolutely summable coefficients weighted by fixed small bidisk radii, inside a larger bidisk of analytic convergence for the original data. The composition then depends analytically on \(\phi\) and the nearby polynomial coefficients. The derivative in the three unknown functions is \((\phi,\alpha,\beta)\mapsto X^2\phi-X\alpha-\beta\), a bounded isomorphism by taking the first two \(X\)-coefficients and dividing the remainder by \(X^2\). On a slightly smaller bidisk this gives a near-identity real diffeomorphism.
* On a fixed small rectangle in these coordinates the determinant is strictly increasing in \(\ell\) on both side edges \(X=\pm c\), whose lower ends are negative and upper ends in the two distinct positive regions. The bottom edge is near the negative-coefficient part and the top near the positive-coefficient part. Any negative fiber component meeting a negative side edge reaches the lower end. Any other negative interval requires \(\ell>0\) by the quadratic formula and both side values nonnegative. It continues to the top since the side values then increase and a nonnegative full fiber would connect the two distinct positive regions. If a side value is exactly zero the same conclusions follow by regularity or a small perturbation of the negative point. Thus the only issue is whether the top negative interval reaches \(N\).

The top negative interval always reaches the lower ends. Follow the intervals down to the first side zero. The side segments above it lie in the two prescribed positive regions, so at that level the endpoints still belong to the closures of those distinct regions. The fiber cannot be nonnegative throughout, since every connected nonnegative path for a regular zero level lies in the closure of a single positive region. Thus there is still a strictly negative point, and the fiber is strictly convex since its two ends are nonnegative. Its negative interval abuts the zero side endpoint by convexity. The preceding intervals reach this one by continuity of the strictly negative interior point. The zero endpoint in turn belongs to the closure of the negative side segment below, and regularity puts the two negative regions together. This proves the required connection.

For each axis the positive-coefficient portion is one projective interval bounded by the two contacts and punctured at \(O\). Each half reaches one of these contacts. The preceding local arguments along a compact chain of segments therefore exclude every limit on the axes except \(O\).

### The central scale

Before the cubic-entry perturbation translate the origin slightly so that \(A_x=C_y=0\) there. This is possible by the implicit function theorem at the limiting diagonal matrix. Put
\[
 r=\max\big(\sqrt{|A(0)|},\sqrt{|B(0)|},\sqrt{|C(0)|},
                              |A_y(0)|,|C_x(0)|\big)
\]
in the translated coordinates. If \(r=0\), the determinant vanishes to order at least four by the derivative identities. For the original counterexample this is impossible. A reducible sextic has at most nine projective components. An irreducible one with a quadruple point loses at least six units of genus at that point and can recover at most one isolated component there, by the normalization bound in [06-singular](06-singular.md). Take the smoothing changes to the matrix entries \(o(r^2)\) in these coordinates.

Substitute \((x,y)=r(X,Y)\) and divide each entry by \(r^2\). Passing to a subsequence gives a limiting matrix
\[
 \begin{pmatrix}
 X^2+uY-a_0 & b_0+\kappa u X+\kappa^{-1}vY\\
 b_0+\kappa u X+\kappa^{-1}vY & Y^2+vX-c_0
 \end{pmatrix},
\]
where the five displayed parameters are not all zero. For large fixed \(M\) the four diagonal rays with \(|x|=|y|\) between \(Mr\) and a small fixed radius belong to the corresponding distinct positive regions. This follows uniformly by dividing the matrix by \(x^2\): on these rays the lower terms cost \(O(1/M)\), and higher terms cost \(O(|x|)+o(1)\).

If \(u\ne0\), take \(Y=\operatorname{sgn}(u)M\), \(|X|\le M\). The two diagonal entries are bounded below by \(|u|M-O(1)\) and \(M^2-O(M)\), and the mixed term is \(O(M)\). Thus a positive segment joins distinct regions, a contradiction. Interchanging variables gives also \(v=0\). The same segment test then forces \(a_0,c_0\ge0\). The central limiting determinant is
\[
                    (X^2-a_0)(Y^2-c_0)-b_0^2 .
\]

In the intermediate region \(Mr\le |x|\le c,\ |y|\le |x|\), with \(M\) sufficiently large and \(c\) small fixed, the transverse second derivative \(H_{yy}\) of the actual determinant is strictly positive. Indeed after division by \(x^2\) it equals \(2+O(1/M)+O(c)+o(1)\) by Taylor expansion. Terms of degrees zero and one in the entries have coefficients \(O(r^2)\) and \(O(r)\) respectively, the quadratic coefficients converge to the diagonal model, and the cubic coefficients are bounded. The same holds in the exchanged wedges. The two endpoints at each transverse slice are distinct positive sectors, so all negative points on these wedges connect by the unique negative intervals to slices near fixed nonzero distance, already known to lie in \(N\). Thus any remaining negative points must have bounded rescaled coordinates.

When \(b_0\ne0\), every strictly negative point of the central limit connects by a compact negative path to a distant negative slice. Indeed the lines \(X=\pm\sqrt{a_0}\), \(Y=\pm\sqrt{c_0}\) are strictly negative. In either variable one can move its square to the corresponding threshold while keeping the expression negative by linearity in that square. At regular zeros the local negative side reaches such a path. The only possible singular zero is the origin when \(a_0c_0=b_0^2>0\), a strictly negative definite quadratic maximum. Every nearby negative point then reaches the negative boundary of a small disk by strict concavity. Thus all actual negative points here reach \(N\).

For \(b_0=0\) and \(a_0,c_0>0\), the limit consists of two horizontal and two vertical lines. All strict negative regions extend to distant negative slices, and the only singularities are transverse saddles, handled as before. Finally if just one parameter is positive, for example \(c_0>0\), the limit is \(X^2(Y^2-c_0)\). The negative side regions extend to distant negative slices, the transverse double portion between the contacts is concave, and the two outside portions are convex with distinct positive regions on the two sides. Those positive regions reach the corresponding distinct diagonal rays by fixed paths in the scaled limit. The elementary segment and contact arguments apply, and here the convex portions also lead directly to distant negative slices. The case \(a_0>0\) follows by exchange. All parameters zero is excluded by the choice of \(r\).

This proves uniqueness of the negative region and yields the required contradiction. These arguments are candidate proofs pending independent checks, especially the assignment of exterior arcs and the use of the local coordinates at contacts.

## A single pure fifth power with the minus sign

Take \(a\ne0,\ b=g=0,\ \sigma=-1\) in the initial notation. Again the compact affine bound is nine. The argument here uses the original line at infinity for the equality case, so it gives no nine-circle bound for arbitrary projective arrangements. The last normalized squarefree-quartic compact case handled separately in [07-last-axis](07-last-axis.md) is a single pure fifth power with the plus sign, up to coordinate exchange.

Normalize as before. The limiting matrix is now
\[
                 \operatorname{diag}(x^2(z+x),-y^2z).
\]
Use the same contradiction sequence, first arranging smooth complex projective determinants retaining ten compact components. The core about the two double axes has the contact \(O\) of the axes, a triple contact at \(I=[0:1:0]\) of \(x=0\) with both simple lines \(L=\{z+x=0\}\) and \(M=\{z=0\}\), and two separate contacts \(J_L=[-1:0:1]\), \(J_M=[1:0:0]\) on \(y=0\). The same projection and winding argument applies verbatim: at \(I\) the four sheets on the boundary comprise two nearby sheets of \(x=0\) and one of each simple line. All cross differences from distinct limiting lines have winding one. Thus the core is connected. The two exterior pieces are now spheres with two holes each, each carrying two real arcs between its cuts. The capped core genus is \(10-(4-3+1)=8\), hence its real circle count \(k\) is at most nine.

In the finite chart write \(P_+\) and \(P_-\) for the two positive sectors \(x<-1\) with \(y>0\) and \(y<0\) respectively. Their labels on nearby curves denote the regions containing fixed interior representatives. Let \(N_L\) be the negative region represented by \(-1<x<0\) on either side of \(y=0\), joined by \(A=0\) near \(J_L\). Let \(N_M\) be the analogous negative region for \(x>0\) on either side of \(y=0\). For this last identification use \(C=0\) near \(I\) in the chart \(y=1\). Its two ends at fixed small \(x/y=\pm c\) lie along the regular part of \(M\). On its negative side \(x/z>0\), and \(y/z\) takes opposite signs at those two ends, so the nonpositive path connects the required two sides.

The two \(L\) arcs connect \(P_\pm\) respectively to \(N_L\), and the two \(M\) arcs connect \(P_\pm\) respectively to \(N_M\), by testing on either side of fixed regular exterior points. The adjacency graph of complementary regions of disjoint projective ovals is a tree, since each new oval splits one region into two. Therefore \(P_+=P_-\) or \(N_L=N_M\), since otherwise there would be a four-cycle. Also each adjacent pair determines just one oval. Consequently the number \(q\) of final ovals containing exterior arcs is at most two. If \(c\ge1\) capped core circles meet the four caps, the final real count is exactly \(k-c+q\). Thus it is at most ten. To retain ten compact components requires \(k=9,\ c=1,\ q=2\) and **no point at infinity** on the real perturbed curve.

If \(P_+=P_-\), the two arcs on each exterior sphere must be on the same final oval. For \(q=2\) there is then no core path joining an \(L\) end to an \(M\) end. Capping cannot join them either, contrary to \(c=1\).

It remains to treat \(P_+\ne P_-\), \(N_L=N_M\). Each final exterior oval contains one \(L\) arc and one \(M\) arc of the same label. Its trace sign is negative throughout the ordinary affine chart, by testing on the \(L\) arc where the limiting remaining diagonal entry is \(-y^2\). Every point is affine by the equality condition. At \(J_L,J_M\) there are four ends in total. Within the core no such negative-trace arc can reach \(I\) or the other axis away from these ends. Indeed choose the contact neighborhoods small and a fixed barrier \(x=-1/2\) in the ordinary affine chart. The \(J_L\) ends have \(x<-1/2\), and the \(J_M\) ends do also: near the regular \(M\) boundary the coordinate \(x\) in this chart tends to infinity in absolute value, and \(A=x^2(1+x)\) in the limit has positive sign on the positive-infinite side, uniformly after dividing by \(x^3\) in this chart with bounded \(y/x\). A negative-trace rank-one matrix has \(A\le0\). On the core along the barrier, \(A\) is bounded below by a positive constant whenever \(y\) stays bounded. To deal with potentially unbounded \(y\), use the following fixed compact subregion. The portion
\[
                 x\le-1/2,\qquad |y|\le \delta |x|
\]
with sufficiently small fixed \(\delta>0\) contains both \(J\) cuts in its interior and misses the cuts at \(I\). The two sloping sides avoid the limiting axes and the contact points even projectively. Any limiting intersections on these sides are on regular exterior arcs of \(L\) or \(M\), since the cuts can be chosen much closer to the \(J\)'s than \(\delta\). Hence these sides miss the actual core for all sufficiently close perturbations. On the remaining side \(A>0\) as required. A compact affine arc cannot leave through infinity.

Thus the four \(J\) ends pair among themselves, and the four \(I\) ends likewise. Each cap connects two ends at the same site. This requires at least two capped core circles, the last contradiction. The argument is pending independent review.

## A single pure fifth power with the plus sign, weighted perturbations

Here is a partial obstruction in the last squarefree-quartic case. Start with the limiting matrix
\[
                  \operatorname{diag}(x^2(z+x),y^2 z).
\]
Consider **any** convergent sequence of symmetric cubic matrices with this limit, admitting a scale \(h\to0^+\) such that in the chart \(y=1\), setting \((x,z)=h(X,Z)\), the three entries divided respectively by \(h^3,h^2,h\) converge coefficientwise to
\[
     ((X^2+\lambda)Z+P_0(X),\ e+vZ,\ Z+g),
\]
where \(P_0\) is a real monic cubic. Subtract \(v\) times the second row from the first and likewise for columns, and set \(W=Z+g\). The limiting determinant becomes
\[
   U(X)W^2+P(X)W-E^2,\qquad
   U=X^2+\lambda-v^2,\quad E=e-vg,\quad
   P=P_0-2ve+v^2 g-g U .
\]
Each of the following conditions suffices for at most **nine projective components** eventually, for Hessians including singular examples, or for smooth complex projective determinants without the Hessian assumption.

1. \(E=0\), and \(P\) has a nonreal conjugate pair of roots and no common root with \(U\).
2. \(E\ne0\), and \(D=P^2+4E^2U\) has no real root and is squarefree.
3. \(E\ne0,\ U=X^2,\ P(0)=0\).

In particular suppose the largest entry coefficient change is \(O(t)\) and the coefficient of \(y^3\) in the first entry divided by \(t\) has a nonzero limit \(d\). Then \(h=t^{1/3}\) gives case 1 with \(P=X^3+d\). Thus this covers a generic first-order direction of approach. It also covers the same rate bound with that coefficient of order \(t^{3/2}\) and the mixed entry's \(y^3\) coefficient divided by \(t\) tending to a nonzero limit. Take \(h=\sqrt t\) and pass to convergent subsequences, giving \(P=X^3+d, U=X^2\). For \(d\ne0\) the factors \(X^3+d\pm 2i E X\) are coprime and have nonreal discriminants, giving case 2. For \(d=0\) use case 3.

As before any singular Hessian counterexamples may first be smoothed with entry errors \(o(h^3)\), preserving both the limits and ten real projective components. In the scaled affine chart every compact regular subsurface with smooth boundary of the limiting complex curve persists equivariantly on the perturbed curve, by the implicit function theorem on a compact collar and a conjugation-invariant tubular projection.

In case 1 there is a line \(W=0\) and the graph \(W=-P/U\). At the three roots of \(P\) they meet transversely. Each local smoothing gives a connecting annulus by complex Morse coordinates. Cut the two annuli corresponding to the conjugate pair along their middle circles. These cuts do not disconnect the complex curve, since their ends are also connected via compact paths in the punctured line and graph and the third annulus. Neither cut sees any real points. Thus the capped genus is eight and the real count at most nine.

In case 2 the smooth compact normalization is a double cover of the \(X\)-sphere branched at six points, hence has genus two. Its real locus is a single circle, since \(D>0\) and the two choices of \(\sqrt D\) exchange across infinity in the degree-three trivialization. The affine equation is smooth, including where \(U=0\), since a finite point there requires \(P\ne0\). Remove small disjoint disks at its missing points, using conjugate disks or real reflected disks as appropriate. The remaining connected surface persists. Upon capping, it contributes at most one real circle instead of the Harnack maximum three. This two-unit loss persists after all gluings. Indeed for \(V\) invariant connected pieces joined by \(m\) real necks one first joins along a spanning tree, losing one real circle each time, and each further neck adds at most one. The corresponding maximum is the sum of capped genera plus \(m-V+2\). Here one may ensure only real necks by noting that missing points lie over infinity or roots of \(U\). If a pair is nonreal, treat its two necks as follows. A pair joining the distinguished piece to one invariant complement piece can first connect the pieces with no cost in real circles, and consumes one extra genus, matching the same Harnack accounting. If the complement pieces are exchanged, they contribute no real points at all and cost no genus beyond their own genera for these two connections. Remaining nonreal necks add no real circles. All complements attach directly to the distinguished piece.

In case 3 put \(Q=P/X\). On the affine curve \(X\ne0\), and
\[
              XW=(-Q\pm\sqrt{Q^2+4E^2})/2 .
\]
The quartic under the square root is squarefree since the real monic quadratic \(Q\) has real critical value. The compact model is elliptic with two real circles, one per sign, as the square root has even degree at infinity. The four missing points are the two over zero and the two over infinity. Both circles therefore carry cuts.

To use both marked circles we check that the complement of this elliptic piece in the actual complex curve is connected. As in the separable section take a common generic linear projection with center off the limiting lines. The fiber through \(I\) is transverse to all three limiting lines there. A base coordinate near \(I\) in the scaled variables tends after division by \(h\) to a linear form \(s\) in \(X,Z\) nonzero on each limiting direction. For instance write the projection locally as a linear numerator in \(x,z\) divided by a linear form equal to one at \(I\). In the scaled limit the projection \(s\) has a simple pole at each of the four missing points. Cut at \(|s|=R\) for a sufficiently large fixed \(R\), using the actual scaled projection for the perturbations. The persistent elliptic piece has four single-sheet boundaries. It is exactly the part over this disk near \(I\), since the covering degree four already exhausts the four local roots.

Between this cut and a fixed small base circle at \(I\), the sheets group as two near the double axis and one each near \(L,M\). Indeed on rescaling at any intermediate base radius \(r\in[Rh,\epsilon]\), the entry normalizations by \(r^3,r^2,r\) differ from the unperturbed local leading terms by \(O(1/R)+o(1)\) on bounded sets. This follows term by term since every lower homogeneous degree gains a factor \(h/r\). The auxiliary projection differs from its linearization by \(O(\epsilon)\). On unit base circles the three directions are separated, giving the grouping by the argument principle. On the inner cut the difference of the two roots near the double axis has winding **minus one** in a regular fiber coordinate. In the scaled model those roots have \(X=k_\pm/W+O(W^{-2})\) with distinct nonzero constants \(k_\pm\), and \(W\) grows linearly in \(s\) there. The difference is therefore a nonzero constant times \(1/s+O(s^{-2})\), up to a fixed nonzero coordinate factor. This winding persists for the actual cut.

Now repeat the summed winding argument on the complement, with only the disks at \(O,J_L,J_M\) included, keeping the regular exterior portions of both simple lines. If the two outside sheets of \(x=0\) are assigned to different groups in a disconnected partition, their contribution over the included disks is \(1-(-1)=2\) since the disk at \(I\) is omitted. For \(y=0\) the contribution when split is still one. All distinct-line contributions in included disks are positive when present. Without any positive contribution both double axes are unsplit and agree at \(O\), and each simple line agrees with them at its own \(J\). This exhausts the complement, a contradiction. Thus both real circles of the elliptic piece attach to the same connected complex complement. Two of the four real gluings can be taken first to decrease the circle count, giving the claimed two-unit loss.

This scaled argument is a candidate proof pending review. It does not address every approach, for instance when \(U\) changes sign and the limiting discriminant has six real roots, or when the indicated scales fail to exist.

### An intrinsic cut at the triple contact

Here is a stronger local argument, independent of the relative rates used to obtain the two strips. The matrix near \(I\) in the chart \(y=1\) tends to \(\operatorname{diag}(x^2(z+x),z)\). Assume the projective determinant is complex smooth. We construct a connected piece containing the ends of both simple lines. It attaches by one or two boundary circles to the rest of the double-axis side. The construction also works if the coefficients of the actual matrix satisfy no derivative identities.

Translate \(x,z\) slightly and subtract a small multiple of the second row and column from the first by congruence to arrange exactly
\[
                  C(0)=B_z(0)=A_{xz}(0)=0 .
\]
The linearization in the \(z\)-translation, congruence multiplier and \(x\)-translation at the limit is triangular with diagonal \(1,-1,2\). Let \(h\) be the maximum of the absolute quadratic coefficients of \(A\), the square roots of its absolute linear coefficients, the cube root of its absolute constant, the absolute linear coefficients of \(B\), and the square root of its absolute constant. It is positive by smoothness. Rescale \((x,z)=h(X,W)\), dividing the entries by \(h^3,h^2,h\) respectively. After taking a subsequence the determinant becomes in the limit
\[
 W\{X^2(W+X)+pX^2+rW^2+sX+tW+u\}-(bX+E)^2,
\]
with at least one of the seven displayed parameters nonzero.

Use a generic linear base projection near \(I\), as above, tending after scaling to \(W+\eta X\) for fixed generic \(\eta\). At a sufficiently large fixed scaled base radius \(R\) the two simple sheets have distinct nonzero slopes. The other pair is near the axis. In the following list take the first applicable row. The winding of the squared difference of that pair is
\[
 \begin{array}{c|rrrr}
 \text{condition}&r\ne0&t\ne0&u\ne0&s^2+4E^2>0\\ \hline
 \text{winding}&1&0&-1&-2 .
 \end{array}
\]
Indeed the leading equations for the pair are respectively \(X^2\sim-rW,\ X^2\sim-t,\ X^2\sim-u/W\), and \((XW)^2+s XW-E^2\to0\). In the last case use the difference of the distinct limiting roots, even if one root is zero. These expansions follow by rescaling \(X\) on a large base circle and separating the limiting roots. They are unchanged by the tilt since \(X=o(W)\). All other differences have winding one.

This persists on the actual cut of base radius \(Rh\). From there to a fixed small radius the grouping into two simple sheets and a pair persists by the homogeneous comparison used earlier. The inner disk is connected by the cross-difference argument. Even a split between the two near-axis sheets with negative difference winding has cost at worst minus one, and then at least two positive cross differences from the simple branches are present. Include the two outgoing simple collars in the inner piece. The remaining one or two boundary circles are those of the near-axis pair.

There is one remaining scaled limit,
\[
                X^2\{ W(W+X+p)-b^2\},\qquad (p,b)\ne(0,0).
\]
Instead use the residual conic inside a large scaled disk, with small disks removed at its two intersections with the axis. Both contacts are real, simple and distinct, since \(W(W+p)=b^2\) has two simple roots. For \(b\ne0\) the conic is smooth and connected. For \(b=0\) the two lines meet transversely away from the axis, so their local smoothing is one connecting annulus. Hence this inner piece is connected, including its outgoing collars as before. At each contact it attaches by one single-sheet boundary. The near-axis side now includes the region through the whole scaled disk about the double line and both contacts. Inside this disk the grouping away from small contact disks holds by compact convergence to the displayed scaled limit. For a generic projection the two contact base coordinates and, when present, the node's base coordinate are distinct. The use of a large scaled disk gives just two outgoing simple ends, since the two simple directions are transverse at infinity. All cuts can be taken equivariantly under conjugation.

## Supplementary projective bounds

### Two comparable transverse scales

The following complementary partial case allows \(U\) changing sign and arbitrary multiple roots on the two strips. In affine coordinates let the entries be
\[
\begin{aligned}
 A&=x^2(1+x)+3b x^2y+3cxy^2+d y^3+\lambda y^2+uy+a,\\
 B&=b x^3+3c x^2 y+3d xy^2+e y^3+2\lambda xy+u x+v y+m,\\
 C&=y^2+c x^3+3d x^2y+3e xy^2+g y^3+\lambda x^2+v x+k.
\end{aligned}
\]
These obey both derivative identities. Suppose as \(t\to0^+\)
\[
 (b,m)/t\to (b_0,m_0),\quad
 (a,u,\lambda,k,v,c)/t^2\to(a_0,u_0,\lambda_0,k_0,v_0,c_0),
 \qquad d=o(t^2),\ e=o(t),\qquad g=o(1).
\]
Assume
\[
              m_0\lambda_0(m_0-b_0)(b_0^2-c_0)\ne0 .
\]
Then the same nine-projective bound holds eventually. We can again take a contradiction sequence and make the determinants complex smooth with entry errors \(o(t^3)\).

Cut the curve into the following invariant pieces.

* Over the axis \(x=0\) away from \(O,I\), use \(x=tX\). After division by \(t^2\) the limiting equation is
\[
        y^2 X^2=D_x(y)=m_0^2-y^2(a_0+u_0 y+\lambda_0 y^2).
\]
The two marks over zero use \(yX\), and the two at infinity use \(X/y\). Each pair is distinct.
* Over \(y=0\) away from \(O,J_L,J_M\), put \(y=tY\). The corresponding equation is
\[
 x^2(1+x)Y^2=D_y(x)=(m_0+b_0 x^3)^2-
         x^2(1+x)(k_0+v_0x+\lambda_0 x^2+c_0 x^3).
\]
There are two marks at zero using \(xY\) and one simple ramification mark at each of \(-1,\infty\). The latter use \(1/Y\) at \(-1\) and \(x/Y\) at infinity.

Precisely, delete small fixed base disks at the indicated points. Both two-sheet pieces exist with their boundaries by the argument principle, since the leading quadratic coefficients are nonzero on the remaining compact bases, and exactly two local roots are captured. Cap by the model local coverings over the disks, identifying boundary coverings equivariantly by closeness. All branches elsewhere on each actual piece are simple by complex smoothness and degree two. Their numbers with multiplicity near any limiting branch polynomial root are given by its multiplicity, by the argument principle on the local quadratic discriminant (the two symmetric functions of the bounded roots converge holomorphically). Thus the capped pieces are connected covers with respectively four and eight simple branch points, of genera one and three. The model caps include the two indicated ramification points on the second piece. Small disks around other roots can be fixed disjoint from these caps, even for multiple roots.

Here are details verifying the intervening gluings. At \(O\) the pieces connect by two invariant annuli, one per choice of \(xy/t\) close to \(\pm m_0\). Indeed on \(|x|,|y|\le\epsilon\) the determinant differs from \((xy)^2-t^2(m/t)^2\) by at most
\[
        O(\epsilon+o(1))(|xy|^2+t^2).
\]
This follows by substitution, using the coefficient bounds above. Hence in this box every root has \(xy/t\) close to one of those two values. Conversely solving in \(xy/t\) at fixed nonzero \(x\) gives one graph per sign by the argument principle, uniformly up to both ends using a slightly larger box. The same description in \(y\) gives the matching collars, and no other roots can occur. At \(J_L\) the two variables \((x+1,y)\) are small, and the derivative in \(x\) after division by \(y^2\) is close to one on \(R t\le |y|\le\epsilon\), for large \(R\). Thus the portion towards the regular line is one annulus parametrized by \(y\). At \(y=tY\), bounded \(Y\), the limiting equation above is smooth in a sufficiently small neighborhood of the pole in the reciprocal parameter, since \(m_0-b_0\ne0\). More explicitly \(x+1\sim (m_0-b_0)^2/Y^2\) there, giving a single collar connecting to the two-sheet boundary. At \(J_M\), in the chart \(x=1\) replace \(x+1,y,Y\) by \(z,y,y/t\) in that chart. The derivative in \(z\) is again close to one after dividing by \(y^2\), and the pole expansion is \(z\sim (b_0^2-c_0)/(y/t)^2\). These uniform estimates follow by dividing the entries in the displayed equations and taking \(\epsilon\) small then \(R\) large. On the bounded scaled part convergence on compact collars suffices. This identifies the two annuli attaching the second piece to the regular exterior lines, one per ramification mark.

The remainder at \(I\), including the regular exterior lines up to those annuli, is connected. Indeed project near \(I\) as before. There are four single sheets on the boundary of a fixed sufficiently small disk, two simple lines and two axis sheets, since on this boundary in the chart \(y=1\) the separation of the latter divided by \(t\) tends near the nonzero constant \(2\sqrt{-\lambda_0}\), up to a regular nonzero coordinate factor. Thus its winding is zero. This follows also by substituting \(x=tX\) at fixed nonzero \(z\) in the chart, giving \(X^2=-\lambda_0-u_0 z-a_0 z^2+m_0^2 z^4\). Tilting the projection does not change this expansion on the limiting axis. Every partition over the disk would have positive cross-difference winding, since all other differences have winding one and some such pair must cross the partition. One may switch the transverse coordinate of the cut from the axis base to this generic projection by taking a thin collar near the boundary on the separate sheets. This completes the gluing description. Denote this last capped piece by \(T\).

If \(\lambda_0>0\), cut the conjugate pair at \(I\) without disconnecting, since both strips still connect through \(O\) and the second strip connects to \(T\). This loses two genus units. Otherwise all six necks are real. The pieces form a triangle with two necks on each side. On each piece **all marks must belong to a single real circle** to permit ten circles. Indeed if one piece has two marked circles, first join the other two pieces once and then join each of these two marked circles once to the rest. These three decreasing gluings instead of two lose two units. Also the sum of the individual Harnack deficits is at most one.

For the genus-one strip, four real branch points would have to lie on the same side of zero to keep the marks at zero and infinity in the same connected real image interval. This is impossible, since the limiting quartic has nonzero constant and leading terms and no linear term. Its four roots counted with multiplicity cannot all be real of the same sign, by summing their reciprocals. If there are no real branches, both circles if present carry a point over zero. Thus this strip has at least one unit of deficit.

On the genus-three strip maximality now requires eight real branch points (a ramified real double cover with \(2s\) real simple branches has \(s\) real circles, one per allowed interval). Two are the ramification marks at \(-1,\infty\). The interval with these endpoints must contain zero. Thus all six other roots lie on \(x<-1\). Passing to the limit again contradicts the vanishing linear coefficient by summing reciprocals, since \(D_y\) has nonzero constant and leading terms. This proves the promised partial case. The degenerations of the marked points excluded by the nonvanishing hypotheses remain to be handled.

### Allowing collisions at either simple-line contact

In the preceding comparable-scale result one may weaken the nonvanishing hypothesis to
\[
 m_0\lambda_0\ne0,\qquad D_y\text{ is nonconstant}.
\]
Indeed at either \(J\), work in the original contact coordinates \((Y,\ell)\) where here \(Y\) is **unscaled**, namely the affine \(y\) or the homogeneous \(y\) in the chart \(x=1\), and \(\ell=x^2(1+x)\) in the affine chart or \(\ell=z(1+z)\) at \(J_M\). These coordinates give the limiting determinant \(\ell Y^2\). Apply the analytic contact reduction above. In the new coordinates
\[
             H=\ell Y^2+\alpha(\ell)Y+\beta(\ell),
             \quad \alpha=o(t),\quad
             \beta/t^2\to -D_y(x)
\]
at the finite contact, with \(-z^6D_y(1/z)\) in the last limit at infinity. Here \(x,z\) in the limits are the original inverse functions of \(\ell\). Indeed before the coordinate change the constant and linear coefficients in \(Y\) are respectively of order \(O(t^2)\) and \(o(t)\) by substitution. The constant term has the stated limit. Evaluating after the near-identity substitution for \(\ell\) preserves the limit, and in the linear term the additional chain rule term is \(O(t^2)\) by holomorphic convergence on a slightly larger disk.

Cap by extending \(Y\) to the projective line in this local model over a fixed small \(\ell\)-disk. For \(|Y|\) above any fixed small radius the reciprocal equation \(\ell+\alpha(\ell)/Y+\beta(\ell)/Y^2=0\) is a single graph by the implicit function theorem with uniform convergence. Thus this adds just a reflected disk with a mark over \(\ell=0\), attaching where the simple line exits. The capped model is smooth by the graph description and original smoothness. Neither fiber can be a whole projective line, since \(\alpha(0)=\beta(0)=0\) would give an intersection of the factor \(\ell=0\) with the residual quadratic at a small complex \(Y\). Consequently this is a genuine degree-two covering. Its discriminant divided by \(t^2\) tends to \(4\ell D_y\) in the respective local trivializations. All the limiting multiplicities, including the extra one per contact, therefore persist as counts of simple branch points. In attaching the disk covers to the outside strip, use a small collar about the chosen base circle. There the two roots are separated after division of \(Y\) by \(t\) and converge locally as analytic graphs. The changed base projection is arbitrarily close in first derivatives to the initial one there, so the boundary coverings are equivariantly identified by deforming that projection on the collar. This construction gives the same capped genus-three double cover, with marks over \(0,-1,\infty\) in the original base coordinates. The two contact marks need no longer be ramification points.

Again maximality requires eight real branches, with all marks over a single allowed interval. All eight branch values then lie in the closure of one of the three components of the real projective line minus \(0,-1,\infty\). In the limit at least one branch value occurs at each of \(-1,\infty\), so the only choice is the closure of \(x<-1\). As before this contradicts zero linear coefficient in \(D_y\), since at least one root is finite. In these scales a constant \(D_y\) requires
\[
 k_0=0,\qquad v_0=c_0=b_0^2=-\lambda_0,\qquad b_0=2m_0,
\]
by direct coefficient comparison. The next argument treats this ratio.

### Removing the constant-polynomial exception by cyclic order

In fact **only** \(m_0\lambda_0\ne0\) is needed under the comparable-scale hypotheses. The argument with the six necks precludes an alternating order on any one of the three marked circles, independently of the remaining deficit. Suppose on the second strip the two marks towards the first strip alternate with the two towards \(T\). First join the first strip to \(T\) via one neck. Then join to the second strip via a first-to-second neck. These are the two decreasing gluings already allowed by the Harnack count. The other first-to-second neck must now split a circle. But its two cuts divide the two second-strip marks towards \(T\) onto different circles by alternation, while both \(T\) marks towards the second strip remain together. Next use the second-to-\(T\) gluing with ends on different circles, giving a forbidden third decrease.

If \(D_y\) is constant, the same limiting branch argument applies through the conclusion that all eight real branches must lie in the closure of \(x<-1\). The allowed interval containing the four marks therefore runs from one branch value near \(-1\) through \(0\) to another near infinity, using the side \(-1<x<\infty\). Its real circle doubles this interval. The two lifts of zero separate the mark over \(-1\) from the one over infinity, precisely the forbidden alternation. This closes the constant case too. The first outstanding degenerations of these scales are \(m_0=0\) and \(\lambda_0=0\).

### A criterion using only the second strip

Retain the displayed Hessian family of the comparable-scale section, but now require only
\[
 (b,m)/t\to(b_0,m_0),\qquad (k,v,\lambda,c)/t^2\to(k_0,v_0,\lambda_0,c_0),\qquad
 u,d=o(t),\quad a,e,g=o(1),\qquad m_0\ne0 .
\]
In this paragraph the symbols refer again to the affine family, not the scaled limit at \(I\). Suppose also
\[
               b_0\ne m_0\quad\text{or}\quad \lambda_0>-m_0^2 .
\]
Then there are eventually at most **nine projective components**. In particular this treats the previously missing \(\lambda_0=0\) in full, including all contact collisions. As usual use arbitrarily small cubic-entry smoothing before taking subsequences.

Construct just the genus-three second strip as before, including the analytic contact caps at \(J_L,J_M\). The limits there and on compact sets above \(y=0\) outside the omitted disks are unchanged. Indeed \(A(x,0)\to x^2(1+x)\), \(B(x,0)/t\to m_0+b_0x^3\), \(C(x,0)=O(t^2)\), and \(C_y(x,0)=o(t)\). Its two ends at \(O\) are distinct single sheets. On their fixed small base circle the difference of the transverse coordinates has winding minus one since
\[
           Y^2=D_y(x)/(x^2(1+x)),\qquad D_y(0)=m_0^2\ne0 .
\]
As in the other cut constructions the local coordinates defining the circle may be varied to a common generic projection, since the boundary sheets are separated after rescaling and their unscaled slopes tend to zero on this fixed collar.

Use the intrinsic cut at \(I\) for the other piece containing the simple lines. I claim the remaining middle piece, containing the double axis and the disk at \(O\), is connected. To see this, suppose it is partitioned into two nonempty unions of components. Use one generic projection center for the two axes, and sum the cross-difference windings over the disk at \(O\) and, in the residual conic case, the two scaled contact disks. The arguments count only roots belonging to the middle piece in each disk. In the regions along the double axis outside these disks the near-axis pair is a double covering. If it splits between groups, the two single graphs have a difference in \(\mathcal O(1)\). Its winding sum over the included disks is one minus the winding at the omitted inner cut, hence at least one by the list. In the residual conic case there is no omitted disk for the axis, so the sum is exactly one. These statements allow different disk radii at the two ends. If the pair does not split, no such term enters.

At \(O\), separating the two second-strip ends contributes minus one, but then each of the two axis sheets contributes at least one positive cross difference from those ends. If the ends stay together, all distinct-line contributions are nonnegative. At each scaled contact the cross differences between the simple line and the axis roots have winding one by transversality in the scaled limit. Thus every nontrivial partition gives a strictly positive sum, impossible for the holomorphic nonvanishing cross products. Indeed if there are no positive contributions, the pair is unsplit, it agrees with both ends at \(O\), and with each simple contact when present. All disk pieces meet the boundaries. This proves the claim.

The three connected pieces form the triangle used above. There are two real necks on each side of the genus-three piece and one or two on the remaining side. Two conjugate necks already lose two genus units, since cutting both leaves the triangle connected through the genus-three piece. If the near-axis pair exchanges, its single invariant cut is reflected: one real base endpoint has two real lifts and the other none, by the odd discriminant winding and conjugation. Thus in all remaining cases the all-marks and nonalternation requirements apply to the genus-three piece. They only used one gluing on the side opposite it.

There must be at least six real branch values of the genus-three cover, since the allowable deficit is at most one. With all four marks on one circle, every real branch value must be in the closure of a single complementary interval of \(0,-1,\infty\). The choice \(x<-1\) gives precisely the forbidden alternation, since the two lifts over zero separate the two other marks on the doubled allowed interval. With eight real branches there is no other choice by the two limiting contacts. With six real branches consider the two remaining possibilities.

* If the real values are confined to \(-1<x<0\), the missing contact at infinity has to absorb the one conjugate pair. The six remaining branch values converge to finite negative points, since zero is excluded. At least five are roots of \(D_y\), and every finite root of \(D_y\) is negative. This contradicts the vanishing linear term by summing reciprocals.
* If they are confined to \(x>0\), the missing contact at \(-1\) absorbs the conjugate pair. Necessarily \(m_0=b_0\) and all finite roots of
\[
 D_y/(1+x)=m_0^2(1-x+x^2+x^3-x^4+x^5)
                     -x^2(k_0+v_0x+\lambda_0x^2+c_0x^3)
\]
are positive. But the constant term is positive and the fourth coefficient negative by hypothesis, impossible by expanding the product of normalized linear factors.

This gives the stated criterion. It remains a candidate proof, notably the common-projection winding calculation in two scales. Under these broader scaling assumptions the first exceptions are vanishing \(m_0\) and the joint equality \(m_0=b_0\) with \(\lambda_0\le-m_0^2\). The latter is already excluded under the earlier, stronger comparable-scale assumptions.

For compact components the full conclusion without these rate hypotheses follows from [07-last-axis](07-last-axis.md).
