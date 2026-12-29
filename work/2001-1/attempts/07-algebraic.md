# Cubic growth for single-valued algebraic graphs

[2001-1](../../../catalog/2001/2001-1.json), p. 138, final paragraph. **Candidate order of growth, 2026-12-29 UTC.** Consider globally defined \(C^2\) functions \(g:\mathbb R^2\to\mathbb R\) satisfying a nonzero polynomial equation \(F(x,y,g)=0\) of total degree at most \(d\). Count components of the zero locus of \(H_g=\det D^2g\), equivalently the parabolic locus of the graph in the printed convention. For this class the maximum number of compact components and the maximum number of all components are both of order \(d^3\). The inflection construction below gives at least \(5d^3/4-O(d^2)\) regular compact ovals. An elementary variant gives \(d^3-O(d^2)\). For a simpler construction with many nested ovals one gets at least
\[
                 (m-2)\binom{d-1}{2},\qquad
 m=\text{largest odd integer at most }d,
\]
regular compact ovals for \(d\ge3\), with \(m-2\) nested in each of \(\binom{d-1}2\) disjoint disks. The upper estimate permits singular implicit equations along the graph. The optimal leading constant, finite maxima and general arrangements remain unresolved. This concerns the broader single-valued algebraic class. Its lower bound does not apply to rational functions or to odd roots of polynomials.

## A polynomial with many strictly curved level ovals

Use the parametrization \((x,y)=(t^d,(t-1)^d)\), a special case of the genus-zero Harnack curves in [Kenyon–Okounkov, §4.1, (4.1) and Proposition 4](https://arxiv.org/pdf/math/0311062#page=15), with the three parameter groups concentrated at \(0,1,\infty\). We give the elementary facts used here. Its real defining equation can be taken as
\[
 P_0(x,y)=\prod_{t^d=x}(y-(t-1)^d).
\]
This is polynomial, by symmetry or by taking \(x=u^d\) and using invariance under multiplying \(u\) by a \(d\)-th root of unity. The coefficient of \(y^{d-j}\) has degree at most \(dj\) in \(u\), hence at most \(j\) in \(x\). Therefore its total degree is \(d\). For generic \(x\) there are \(d\) distinct ordinates: equality between two distinct choices of \(t\) forces \(t'=\zeta t\) and \(t'-1=\xi(t-1)\) with \(d\)-th roots of unity, leaving only finitely many possibilities.

For each \(1\le i<j\le d-1\), intersect the upper-half-plane rays from \(0,1\) of arguments \(i\pi/d,j\pi/d\) respectively. They meet uniquely by the angle inequalities. The point \(t\) and its conjugate give the same real pair \((x,y)\). No other preimage occurs: distances to \(0,1\) are determined by \(|x|,|y|\), giving at most two possibilities. This also distinguishes all \(N=\binom{d-1}2\) pairs. Locally \(P_0\) has two smooth conjugate branches there with slopes
\[
 ((t-1)/t)^{d-1}.
\]
These slopes are nonreal, since \(1\le j-i<d\) and \(d-1\) is coprime to \(d\). All other factors are nonzero. Thus the quadratic part at each pair is definite, of either sign.

A polynomial of degree at most \(d-3\) can take arbitrary prescribed values at these \(N\) points. The dimension is \(N\), and a polynomial vanishing at all of them has pullback of degree at most \(d(d-3)\) with \(2N=d(d-3)+2\) distinct roots. A zero pullback forces the polynomial to vanish identically because for generic \(x\) it vanishes at \(d\) distinct ordinates.

Choose such a perturbing polynomial with sign at each point opposite the definite quadratic part. Add a sufficiently small positive multiple to \(P_0\). In small disjoint disks around the points the resulting polynomial \(P\) has definite Hessian, sign at the center opposite the boundary, and therefore a smooth strictly convex or strictly concave zero-level oval in each disk. This follows by taking rays from its local extremum. Perturb the top form slightly, if needed, to have simple complex projective roots while preserving all these properties. Around each oval there are annulus coordinates \((s,w)\in S^1\times(-\eta,\eta)\) with \(w=P\), for example by flowing along \(\nabla P/|\nabla P|^2\). Use a common sufficiently small \(\eta\).

## A monotone inverse and the parabolic ovals

Choose a degree-\(m\) real polynomial \(T\) with \(T'>0\) on the real line and \(T''\) having \(m-2\) simple real roots. Indeed start with a monic polynomial \(T''\) with those roots and add a sufficiently large constant to its primitive, of even degree and positive leading coefficient. Then \(T\) is bijective with smooth inverse. For small \(\epsilon>0\), define the function by
\[
                    \epsilon T(g(x,y))=P(x,y).
\]
This single-valued graph is nonsingular. Its defining equation even has minimal degree \(d\). In fact its projective homogenization has no singularity at infinity over the complex numbers. For \(m=d\) a singularity there would require \(z=0\) by the \(z\)-derivative, and then both derivatives of the top form of \(P\) would vanish at a projective root. For \(m=d-1\) both derivatives of the top form can vanish together only at \(x=y=0\), where the homogenizing-coordinate derivative is nonzero from the \(z^{d-1}\) term. Any nontrivial factorization would give an intersection of the two homogeneous factors on the plane at infinity, by Bézout, and hence a singularity there. Consequently the equation is irreducible. A lower-degree equation vanishing on the graph would have a common factor by the resultant in \(z\), which would vanish on all of \(\mathbb R^2\).

Write \(J_P=\nabla P^T\operatorname{adj}(D^2P)\nabla P\), nonzero on the annuli after shrinking them. Implicit differentiation and the rank-one determinant formula give
\[
 (\epsilon T'(g))^2 H_g=H_P-
        \frac{T''(g)}{\epsilon T'(g)^2} J_P .
\]
In each annulus use \(w=\epsilon T(z)\), so \(z=g\). On a bounded interval covering all the roots of \(T''\) the zero equation is
\[
  \epsilon T'(z)^2 H_P(s,\epsilon T(z))
             -T''(z)J_P(s,\epsilon T(z))=0 .
\]
At \(\epsilon=0\) it has one simple solution circle for each root, since \(J_P(s,0)\ne0\). The implicit function theorem gives disjoint solution graphs over \(S^1\) for all sufficiently small positive \(\epsilon\). Their images are regular compact components and are nested by monotonicity of \(T\) and the annulus coordinates. This proves the lower bound.

## Compressing a second curve into a strip

Here is a stronger construction giving **\(5d^3/4-O(d^2)\) regular compact ovals**. It uses an input curve from the literature. The same argument with just the elementary solitary-node construction gives \(d^3-O(d^2)\). The three contributions in the stronger variant come from a narrow strip with many parallel strands, from uninflected ovals and from arcs between flexes.

Write \(m\) for the largest odd integer at most \(d\) and \(b=m-2\). Assume \(d\ge5\). Take a real affine polynomial \(P(x,y)\) of degree \(d\) satisfying the following conditions.

* The line \(x=0\) meets its zero set in \(d\) distinct real points, with no inflections there.
* There are \(C\) regular compact ovals away from this line without inflections.
* Optionally there are \(L\) compact arcs between consecutive ordinary inflections, also away from this line and disjoint from those ovals. These arcs are on regular pieces of the curve, have disjoint interiors and may share endpoints. At every such endpoint require \(H_P<0\).

We show below how to take \(C=d^2/4-O(d)\), \(L=d^2-O(d)\). For the elementary version take \(C=\binom{d-1}2\), \(L=0\).

### A polynomial with real branches at infinity

First one can impose the line condition on the elementary solitary-node construction in any degree \(e\ge3\), preserving all the \(\binom{e-1}2\) convex ovals. The nodes are off \(x=0\), so interpolate the desired perturbing values by \(x\) times a polynomial of degree at most \(e-3\). The line restriction of the perturbed polynomial is still \((y-(-1)^e)^e\). After fixing this perturbation, change that restriction by adding a polynomial of \(y\) of degree at most \(e-1\), splitting the root into \(e\) distinct nearby real roots. Make the change sufficiently small to preserve all the local regular ovals in the disks off the line. One may perturb again to make intersections noninflectionary. Indeed for an intersection with \(P_y\ne0\), adding a multiple of \(x^2\) varies \(J_P\) with nonzero slope \(2P_y^2\). All these properties are open, so simple complex leading roots can still be imposed.

Apply this construction in degree \(b\), then change affine charts by sending the line of \(b\) intersections to infinity. This gives a degree-\(b\) polynomial \(R(X,z)\) with \(\binom{b-1}2\) regular compact ovals in a bounded rectangle and \(b\) distinct real points at infinity. Choose affine coordinates to keep \([0:1:0]\) off the curve and scale to make \(R\) monic in \(z\). For all sufficiently large \(|X|\) there are \(b\) simple real roots in \(z\), by applying the implicit function theorem to \(X^{-b} R(X,Xv)\) near \(1/X=0\).

Fix
\[
        Q(x,z)=R(x/\delta,z)
\]
with \(\delta>0\) sufficiently small. Each compact oval of \(R\) now lies within a strip where \(P=0\) has \(d\) disjoint graphs \(y_i(x)\) and \(J_P\ne0\) on all of them. Outside this strip on all selected \(P\)-ovals and arcs, \(Q\) has \(b\) simple real roots for each \(x\). To ensure both conditions, first take the union of arcs sharing endpoints and choose disjoint compact neighborhoods of the resulting sets and of the \(d\) intersections, then shrink the strip and take \(\delta\) small.

### A globally single-valued equation

Choose a degree-\(m\) polynomial \(T(x,z)\) by twice integrating \(Q\) in \(z\), with
\[
 T_z(x,z)=\int_0^z Q(x,u)\,du+A(1+x^2)^{(b+1)/2}+B .
\]
Choose \(A>0\) large enough that \(T_z>0\) everywhere for every \(B\ge0\). Indeed on dividing by \((1+x^2)^{(b+1)/2}\) and using \(v=z/\sqrt{1+x^2}\), the integral becomes a degree-\((b+1)\) polynomial in \(v\) with fixed positive leading coefficient and uniformly bounded lower coefficients. Set
\[
                 F(x,y,z)=P(x,y)-\epsilon T(x,z)
\]
for small \(\epsilon>0\). This has total degree \(d\). The equation \(F=0\) gives a global smooth graph \(z=g(x,y)\) by monotonicity and the limits at both ends. If exact minimal degree is desired, after securing the compact regular components perturb slightly within \(P(x,y)-\epsilon T(x,z)\), with the same degree bounds. Positivity of \(T_z\) is open here since its top form in \(x,z\) is positive definite by the same uniform bound, taking \(A\) strictly large enough. Complex reducibility of the degree-\(d\) homogenization is a proper algebraic condition on this family. Indeed the projective multiplication images for all factor degrees are closed, and \(x^d-z\) gives an irreducible example in the family of coefficients. Thus one may choose an irreducible member preserving the selected ovals. As before the resultant in \(z\) rules out a lower-degree equation on its graph.

Near the selected pieces use coordinates \((s,z)\) on \(F=0\). Start with the plane coordinates \((s,w)\) where \(w=P\) as before, and solve \(w=\epsilon T(x(s,w),z)\). On any fixed compact range of \(z\) this gives smooth coordinates including \(\epsilon=0\). Choose this range large enough to cover all selected \(Q\)-ovals and the \(b\) roots over all selected pieces, with spare margins. The projection to the plane is injective for \(\epsilon>0\) by uniqueness of \(g\).

Let \(a=\nabla_{x,y} F\), \(e=(-a_y,a_x)\) and \(n=a/|a|^2\), writing \(a_x,a_y\) for the entries. A tangent basis is
\[
              (e,0),\qquad (\epsilon T_z n,1).
\]
In this basis \(D^2 F\) restricts to a matrix of the form
\[
      \begin{pmatrix} U&\epsilon W\\ \epsilon W&-\epsilon V\end{pmatrix},
      \qquad
      U\big|_{\epsilon=0}=J_P,\quad V\big|_{\epsilon=0}=Q,\quad
      W\big|_{\epsilon=0}=T_z e^T D^2P\,n-e_x T_{xz}.
\]
All entries after extracting these powers are smooth. By twice differentiating the graph equation, this restriction is congruent to \(-F_z D^2g\). Thus regular zeros of
\[
                         -UV-\epsilon W^2
\]
are regular parabolic points for \(\epsilon>0\). At each of the finitely many arc endpoints and each root of \(Q\) there, \(e^TD^2P\,n\ne0\) since \(J_P=0\) and \(H_P<0\). Varying \(B\ge0\) excludes just one value per incidence to ensure \(W\ne0\) at all these points when \(\epsilon=0\).

### Counting regular components

On the \(d\) strip graphs the limiting zero set contains \(d\binom{b-1}2\) regular disjoint circles since \(J_P\ne0\) and \((x,z)\) are coordinates there. Over every selected \(P\)-oval there are \(b\) more regular disjoint circles, since the ordered simple roots of \(Q\) give global smooth graphs and \(J_P\ne0\). All survive for small \(\epsilon>0\) by compactness and the implicit function theorem.

Along each of the \(L\) selected arcs, \(J_P\) vanishes simply at the two endpoints. Indeed in local graph coordinates \(y=h(x)\) one has \(J_P=-P_y^3 h''\). At \(\epsilon=0\) the two endpoint fibers and each consecutive pair of root graphs of \(Q\) bound a curvilinear rectangle. At least \(\lfloor(b-1)/2\rfloor\) of these per arc have \(-UV>0\) inside by alternation. Each selected rectangle yields one regular compact oval. On closed subarcs of its four sides away from the corners the limiting equation has nonzero normal derivative, hence a unique nearby zero arc. At a corner \(U,V\) are local coordinates also for small \(\epsilon\), by the simple zeros in the two independent directions. In coordinates \(U/W^2,V\) the local equation is the ordinary hyperbola with product \(-\epsilon\), since \(W\ne0\). Thus the two adjacent side arcs join inside the chosen sign quadrant, with one separate join for the diagonally opposite positive region. More explicitly, use small fixed coordinate squares in \(U/W^2,V\), whose sides meet the limiting branches transversely. The implicit side arcs end at the corresponding points on these moving square boundaries. The hyperbola joins exactly the two required ends and stays regular. No side is used by two positive rectangles since the sign changes across each side. All resulting circles are disjoint, and regularity makes each an entire component.

The combined lower bound is
\[
           d\binom{b-1}2 + C b + L\lfloor(b-1)/2\rfloor .
\]

### Input with ordinary inflections

By [Brugallé and López de Medrano, *Inflection points of real and tropical plane curves*, definition p. 75 and Proposition 7.2, pp. 101–102](https://journalofsingularities.com/volume4/brugalle-lopez.pdf#page=28), take a nonsingular real projective curve of degree \(d\) with all \(N=d(d-2)\) distinct real inflections on one component and
\[
 C_d=\begin{cases}
 (k-1)^2& d=2k,\\
 k^2& d=2k+1
 \end{cases}
\]
additional convex ovals. Use \(d\ge5\).

We also need a line cutting the curve in \(d\) distinct real points. This follows from the **construction** in the proof of Proposition 7.2, which uses patchworking a nonsingular tropical curve with Newton triangle \(d\Delta\). The polynomial with powers of the small parameter is explicit in Theorem 1 on p. 75, where §7 is cited for applications. Higher-order terms in the coefficients also do not affect the following limits. The primitive triangulation divides each coordinate side into \(d\) unit segments. For clarity, the restriction to the corresponding coordinate line has terms \(c_j t^{h_j}Y^j\), \(0\le j\le d\), with nonzero real leading coefficients, \(t\to0^+\), and strictly increasing differences \(h_{j+1}-h_j\). On substituting \(Y=t^{h_j-h_{j+1}}v\) and dividing by the least power of \(t\), the limiting polynomial is \(v^j(c_j+c_{j+1}v)\). Its simple nonzero real root persists, and all \(d\) roots have different scales. Thus one may retain the line condition under subsequent small perturbations.

We may arrange all flexes ordinary using only the distinct-point bound in Theorem 1.1 on p. 74 of the same paper. At every flex take local graph coordinates \(y=h(x)\) centered at that point with horizontal tangent. Choose a generic polynomial perturbation \(F+tG\) of the homogeneous defining equation. At every flex the linear variation of \(h''(0)\) is nonzero. This avoids only one proper hyperplane per flex, since a local \(x^2\) term can be prescribed. The finite order \(j\) of vanishing of \(h''\) is at least one. For \(t=\pm\tau^j\), rescaling \(x=\tau X\) and dividing the perturbed second derivative by \(\tau^j\) gives the limit \(aX^j\pm b\) with \(ab\ne0\), smoothly on bounded intervals. Across the two perturbation signs the limits together have two simple real roots per original flex, and these persist. Hence for sufficiently small common \(|t|>0\) at least one sign gives at least \(N\) ordinary real flexes. Klein's bound leaves no others. The components persist by smooth compactness and the local flexes remain on the distinguished one. In particular the other ovals are still without flexes.

Choose a line at infinity transverse over \(\mathbb C\), missing every real flex, and take the affine defining polynomial \(P\) in this chart. We can require \(H_P<0\) at every real flex. To see this, write \(F\) for the homogeneous equation and at a representative \(X\) of a flex take an independent tangent lift \(W\). The covector \(D^2 F(X)[W,\cdot]\) vanishes on \(X,W\) by Euler and the inflection condition, so equals \(\mu\,dF(X)\). On taking the affine chart \(\ell=1\) the new tangent vector \(W-\ell(W)X/\ell(X)\) has covector multiplier
\[
          \mu-(d-1)\ell(W)/\ell(X)
\]
before the harmless rescaling of \(X\). Its nonvanishing excludes only a proper hyperplane of choices of \(\ell\) per flex. On the affine tangent plane of the chart this means the tangent-normal entry is nonzero while the tangent-tangent entry vanishes, proving strict negativity.

Perturb the line of \(d\) real intersections to miss infinity on the curve and to avoid all flexes. Take it as \(x=0\) by an affine coordinate change. At most \(2d\) of the convex ovals are lost to the two lines, so take \(C\ge C_d-2d\). In the cyclic order on the distinguished projective component take all consecutive flex arcs except those meeting either line. This gives \(L\ge d(d-2)-2d\). The displayed combined count is therefore at least \(5d^3/4-O(d^2)\). The optimal leading constant remains unresolved.

## Upper bound even on singular branches

We show that selecting a global \(C^2\) branch cannot create a higher order of growth at the singular locus. Remove repeated factors of \(F\) and factors independent of \(z\), preserving the equation on the graph by continuity from the dense complement of the latter factors. The resulting polynomial is squarefree over \(\mathbb R(x,y)\) as a polynomial in \(z\). The resultant of \(F,F_z\) in \(z\) is a nonzero polynomial \(D(x,y)\).

Let \(B\) be the determinant of the bordered Hessian
\[
 \begin{pmatrix}D^2F&\nabla F\\ \nabla F^T&0\end{pmatrix}
\]
in three variables. On the graph one has \(B=-F_z^4 H_g\). Indeed in the first three coordinates use the determinant-one basis \((1,0,g_x),(0,1,g_y),(0,0,1)\). The first two pairings with the gradient vanish and the tangent block of the Hessian is \(-F_zD^2g\). This also proves the identity at singular points, where it cannot by itself distinguish zeros of \(H_g\).

If \(H_g\equiv0\) there is just one component. Otherwise take representatives of any finite collection of distinct components of \(H_g=0\) in the plane. Choose a closed disk of radius \(R\) about the origin containing the representatives and a nonzero point of \(H_g\) in its interior. In this disk the compact zero set can be partitioned into finitely many disjoint compact pieces separating the representatives. For instance use chain components with sufficiently small step bound \(\tau>0\), declaring points equivalent if joined by a finite chain in the zero set with successive distances less than \(\tau\). There are finitely many classes by compactness. If two representatives belonged to one class for every \(\tau=1/j\), the decreasing intersection of these compact classes would be connected: any separation would have disjoint compact parts with positive distance, whose small separated neighborhoods contain the entire class for all large \(j\), contrary to chain connectivity. Such an intersection cannot contain distinct representatives.

Take disjoint relatively open neighborhoods of the pieces in the disk, avoiding the chosen nonzero point and with compact relative boundaries free of zeros. For all sufficiently small \(\epsilon>0\) the levels \(H_g=\pm\epsilon\) together avoid these boundaries. Moreover each neighborhood with a representative contains a point on such a level with \(D\ne0\). To see this, join the representative to a point outside the neighborhood by a segment in the disk with \(D\) not identically zero along it. This is possible by taking the other endpoint near the chosen nonzero point, outside all the neighborhood closures. Stop at the first exit. The value at exit is nonzero, so after the last zero along this segment there is a short interval on which both \(D\) and \(H_g\) are nonzero. Continuity supplies all sufficiently small levels of the appropriate sign. Finitely many representatives allow a common \(\epsilon\).

Now choose \(\sigma>0\) so small that every resulting witness on the graph satisfies \(F_z^2\ge\sigma\), possible since \(D\ne0\) there. Consider the following set in three real variables:
\[
 F=0,\quad B^2-\epsilon^2 F_z^8=0,\quad
 F_z^2-\sigma\ge0,\quad R^2-x^2-y^2\ge0 .
\]
Its intersection with the graph is relatively closed by continuity and relatively open by the implicit function theorem and \(F_z\ne0\). Every connected component containing a witness is therefore on the graph. Its projection cannot cross the boundary of the associated neighborhood since there \(H_g\ne\pm\epsilon\). Thus there are at least as many components as original representatives.

Write each equality \(A=0\) as \(-A^2\ge0\). The sum of the degrees of the four polynomial inequalities is \(O(d)\), since \(\deg B\le4d-6\). [Milnor, *On the Betti numbers of real varieties*, Theorem 3, p. 279](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Milnor1.pdf#page=5) bounds the sum of Betti numbers of this basic closed set in three variables by \((2+D')(1+D')^2/2\), where \(D'\) is the sum of the degrees. This gives a uniform \(O(d^3)\) bound on the number of representatives and hence on all components. The argument also covers global branches without an a priori semialgebraicity assumption.

**Verification status.** The construction uses a known rational plane parametrization and an independent elementary node count. The level-perturbation argument, including its application at singular implicit equations, awaits independent verification. The domain assumption excludes restrictions of branches to arbitrarily chosen open subsets.

## One complex polar count for both signs

**Candidate sharpening.** For \(d\ge2\) in the global \(C^2\) setting the [polar estimate of 06](06-algebraic.md) can be divided by two. For all components, singular ones included, the bound is
\[
                    \frac12 d(4d-4)(5d-4) .
\]
The idea is to keep the nonreal polar points and specialize the entire finite set to the zero level. Each neighborhood uses two points in that common limit, even if only one sign has real witnesses.

Write \(e=4d-4\), \(P_u=B+u F_z^4\) using the reduced \(F\) and bordered determinant above. Unless \(H_g\equiv0\), choose finitely many representatives in distinct components. Use the disjoint disk neighborhoods from the preceding upper argument, keeping their closures pairwise disjoint. Choose all the witness segments in the interior of the disk. On the fixed short interval after the last zero on each segment, \(H_g\) has a fixed sign, and \(F_z\ne0\) on the graph by the resultant condition. Hence for every sufficiently small \(|u|>0\) of the assigned sign the graph contains a witness \(P_u=0\) there. The disk can be shrunk slightly while keeping all the segments inside.

Choose a sequence of positive numbers tending to zero for which both signs give regular values of \(-B/F_z^4\) on \(F=0,\ F_z\ne0\) in real affine space. Sard's theorem applies on this smooth open part, independent of the regularity of the graph at omitted points. For these countably many levels fix a common slightly smaller disk radius \(R\) transverse to all the resulting curves over its boundary, by Sard for \(x^2+y^2\). Also fix one vector \(v\) for which \(v\cdot(x,y,z)\) is nonconstant on every complex irreducible curve component meeting this transverse affine locus for these levels. Only countably many proper subspaces are excluded.

Define
\[
 J_u=(\nabla F\times\nabla P_u)\cdot v,\qquad
 M_u=(x^2+y^2-R^2)J_u,\qquad \deg M_u\le d+e.
\]
Consider the complex solutions
\[
 F=P_u=M_u+\delta=0,\qquad F_z\ne0 . \tag{*}
\]
The order of the two specializations below matters. We first send \(\delta\) to zero for each fixed \(u\), then let \(u\) tend to zero.

### A common limit of finite multisets

Over the algebraic closure of \(\mathbb C(u,\delta)\), (*) is finite and reduced. To see this, the parameter derivations extend to the algebraic closure by differentiating minimal polynomials, whose derivatives do not vanish at the roots in characteristic zero. At any solution \(X\), pair the gradients of \(F,P_u,M_u\) with \(\partial_u X,\partial_\delta X\). The first row gives zero, the second \((-F_z^4,0)\), the third \((-\partial_u M_u,-1)\), where the last partial derivative holds the spatial arguments fixed. Since \(\nabla F\ne0\) this forces the three gradients to be independent. Thus all points are simple and isolated. Their number \(N\) is at most \(de(d+e)\) by Bézout. Equivalently remove common surface factors from \(F,P_u\) since they cannot meet a transverse point, then cut the remaining curve components of total degree at most \(de\) by \(M_u+\delta\), ignoring contained components which also cannot meet transverse points.

Here are details ensuring that no choice of sign gives a different limiting multiset. Use the affine quotient algebra of (*) with one extra variable \(w\) and the equation \(wF_z-1=0\). Over \(\mathbb C(u,\delta)\) choose a monomial basis of size \(N\). It remains a basis after inverting a single nonzero polynomial of the parameters. Indeed clear denominators in the identities expressing 1 and the products of each basis monomial by each variable in that basis modulo the equations, including denominators in the ideal membership identities. This gives spanning, and independence follows already over the fraction field since the localized base embeds in it. Thus after every specialization avoiding that polynomial the basis and multiplication matrices specialize as well. This includes the zero algebra by the same argument.

For four auxiliary variables \(L_0,\ldots,L_3\) take the determinant of multiplication by \(L_0+L_1 x+L_2 y+L_3 z\). Its coefficients are rational in \(u,\delta\). For every allowed complex specialization it is the product of the linear factors corresponding to the solution points with multiplicities, by simultaneous triangularization of the commuting multiplication matrices. Indeed the diagonal tuples solve the equations, and each solution appears since evaluation there is a simultaneous eigenvector of the dual operations. View this homogeneous polynomial up to common scalar. After clearing denominators, divide out the largest common power of \(\delta\) in its coefficients. Setting \(\delta=0\) then gives a nonzero coefficient vector except for finitely many \(u\). Also only finitely many \(u\) could make the original excluded polynomial identically zero in \(\delta\). Discard these levels from the sequence. Now divide out the common power of \(u\) after this first specialization and put \(u=0\). This gives the same projective coefficient vector from either sign. The resulting degree-\(N\) product determines a unique limiting multiset of \(N\) projective points, including possible points at infinity. Indeed the product map from \(N\) copies of compact complex projective space is continuous, and factorization is unique up to scaling and permutation. In particular a closed set containing at least two points counted with multiplicity at every step retains at least two in the limit.

### Why two points survive per neighborhood

For each fixed retained \(u\) take a witness of its sign and the real curve through it on the graph over the smaller open disk with \(F_z\ne0\). Use the disjoint complex projective normalizations of the relevant curve components as in [06-algebraic](06-algebraic.md). The graph condition is relatively open by the implicit function theorem, and closed at all finite limits on the graph by continuity. Over the disk its closure is bounded. At every point with \(F_z\ne0\) on this graph the level is transverse, so there is a unique normalized lift. The selected connected piece is either a circle or an open arc on the normalized real locus. Its closure projects inside the compact graph over the closure of its assigned neighborhood, since the separating boundaries avoid all sufficiently small levels.

On a circle the two extrema of the linear form give two distinct zeros of \(J_u\). On an arc each end at the cylinder gives a zero of its factor in \(M_u\), and transversality there if \(F_z\ne0\) permits only one inside end per point. Any other end must have \(F_z=0\). There \(\nabla F=0\) by the graph identity, and \(\nabla P_u=0\) since every term of \(B\) has at least two first derivative factors. Consequently \(J_u\) vanishes to order at least two on that normalized branch, enough even if both ends coincide. These counts are on the normalization, so distinct branches through the same spatial point cost separately. Neither factor of \(M_u\) vanishes identically on the selected curve by the choices above.

Each counted order-\(q\) zero gives \(q\) distinct nearby complex solutions of (*) for sufficiently small nonzero \(\delta\). In a local complex parameter the pullback of \(M_u\) is a \(q\)-th power after absorbing a holomorphic unit. The nearby points miss \(F_z=0\) and the exceptional points of the normalization since these are isolated on this branch. Thus they are distinct even in affine space. Sending \(\delta\) to zero places at least two factors of the specialized product on the compact graph over the assigned closure. Along the sequence of \(u\) of the assigned sign this persists in the final common limit. The compact sets from the different neighborhoods are disjoint. Therefore twice the number of original representatives is at most \(N\), proving the bound.

This argument uses the [normalization of projective curves](https://stacks.math.columbia.edu/tag/0BY4) and ordinary complex Bézout as in the earlier polar proof. It does not require the affine equations to cut out a proper intersection on the singular locus. Its finite specialization argument is a candidate extension awaiting separate verification.

## Rational functions and odd roots

For the two narrower families on p. 138, the maxima instead have **quadratic order** under the same global \(C^2\) convention. Here the rational numerator and denominator have degrees at most \(d\), or the polynomial under the odd root has degree at most \(d\). One can alternatively impose the total-degree bound on the displayed implicit equation, so for roots the odd index is at most \(d\). The lower construction uses degree at most \(d\), without requiring a polynomial of odd degree to be strictly positive everywhere. The leading constants in these two narrower families are not determined here.

For the upper bound let \(g=P^a Q^b\), either \((a,b)=(1,-1)\) or \((1/m,0)\) with \(m\) odd and \(Q=1\) in the second case. Allow a global \(C^2\) extension from \(PQ\ne0\), assuming neither polynomial identically zero. A zero numerator gives the constant case. On this dense open set, put \(L=a\nabla P/P+b\nabla Q/Q\). Logarithmic differentiation of \(|g|\) gives
\[
 H_g=\frac{g^2}{(PQ)^4}D,\qquad D=\det\left((PQ)^2(DL+LL^T)\right),
\]
where \(DL\) denotes the Jacobian of the vector field \(L\). Thus \(D\) is a polynomial of degree at most \(8d\), independent of the size of the root index. If it is zero identically the conclusion is immediate by continuity.

Let \(A\) be the squarefree part of \(PQD\), of degree at most \(10d\). Off \(A=0\) there is no Hessian zero. At any regular point of \(A=0\) exactly one real irreducible factor \(R\) vanishes. Locally on the complement,
\[
 |H_g|=|R|^e U,\quad
 e=(2a-4)\operatorname{ord}_R P+(2b-4)\operatorname{ord}_R Q+
       \operatorname{ord}_R D,
\]
where \(U\) is continuous and strictly positive across the curve. The exponent cannot be negative by continuity of the Hessian. Its sign determines whether the point is a Hessian zero, so each connected component of the regular locus contributes at most one component. The singular locus has at most \(\deg A(\deg A-1)\) points by Bézout with a generic directional derivative, since \(A\) is squarefree. The regular locus has \(O(d^2)\) components by Milnor's cited Theorem 3 in two variables applied to \(-A^2\ge0, |\nabla A|^2\ge\sigma>0\). Indeed choose any finite list of representatives of distinct regular components and decrease \(\sigma\) to retain all of them. The same argument restricts to the natural open domain \(PQ\ne0\), or to \(Q\ne0\) in the rational case, by adding the corresponding nonvanishing test. This proves the quadratic upper bounds.

For the lower bounds use [07-asymptotic](07-asymptotic.md) at degree at most \(d-2\) to choose a polynomial \(p\) with \(2d^2-o(d^2)\) regular compact Hessian ovals. Under small perturbations in \(C^3\) on compact tubular neighborhoods all these ovals persist by the implicit function theorem. The rational functions \(p/(1+\epsilon(x^2+y^2))\) supply one family. For odd roots, first add a small positive multiple of \(x^{2k}+y^{2k}\) with \(2k\) the largest even integer at most \(d\). This preserves the selected ovals and gives a polynomial \(p_*\) bounded below. Then \(1+\epsilon p_*\) is strictly positive everywhere for small positive \(\epsilon\). For each fixed odd index \(m\) the functions
\[
 \frac{m}{\epsilon}\left((1+\epsilon p_*)^{1/m}-1\right)
\]
converge in \(C^3\) on the selected neighborhoods to \(p_*\). The outside rescaling and translation leave the Hessian zero set unchanged. The index can depend on \(d\), choosing \(\epsilon\) after fixing both. These lower examples are globally smooth.

**Scope.** The polynomial input degree convention and the global smoothness requirement are explicit here since p. 138 does not specify how to count points where a root graph fails to be twice differentiable. No conclusion is drawn about a differently defined singular parabolic locus.
