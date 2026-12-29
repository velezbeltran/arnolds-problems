# [2001-1](../../../catalog/2001/2001-1.json) · Separating eight directional residues for all cubic terms

**29 December 2026. Candidate computer-assisted theorem.** With
$$
 F=\tfrac{67}{16}x^5+5x^4y+5xy^4+y^5,
$$
a quintic $f=F+F_3+F_2$ has **at most twelve affine Hessian components**, counting isolated points, for arbitrary homogeneous $F_3,F_2$ of the indicated degrees. The same holds throughout an open neighborhood of $F$ in the space of leading forms. Affine summands and invertible affine changes of coordinates are immaterial. The [earlier residue example](10-residues.md) fixes the cubic term. Here it varies freely. The proof uses the particular leading form. It does not cover the general quartic term or arbitrary leading form.

## The assumed scheme

Suppose there are at least thirteen. The leading Hessian has four transverse real directions. By [10-pocket](10-pocket.md) and [06-singular](06-singular.md) the projective sextic is geometrically irreducible, has eleven real components and has a nonzero directional discriminant. Its marks are on two ovals. The normalization count forces all singularities to be real ordinary solitary nodes. Thus generic perturbations of the cubic matrix opening all nodes produce eleven ovals with the same marked arrangement, by cubic interpolation as in [10-affine](10-affine.md).

Use the angular direction $v$ and spatial direction $u$, writing
$$
 G_v=D_v^2f=h_v(X,Y)+Z^2 L_v(X,Y)+q_v Z^3,
 \qquad A=c_4(G_v),\ B=c_6(G_v),\ D=A^3-B^2.
$$
By [10-affine](10-affine.md) and [10-residues](10-residues.md), the binary cubic discriminant $\Delta=\operatorname{disc}(h_v)$ divides $D$ and has four real and four nonreal simple zeros. For every nearby generic matrix as above, twenty roots of $D$ are required to be real by [10-fibration](10-fibration.md). Thus exactly four are nonreal. There is no exterior extremum of the incidence direction map, as each costs two additional real roots. On each inner sphere there are only extrema, as in [10-wronskian](10-wronskian.md).

## No degeneracy at the eight distinguished directions

At each zero of $\Delta$ write the cubic in a basis of determinant $\pm1$ with the double spatial root first, as
$$
 G_v=U(60k V^2+6lZ^2)+bV^3+cVZ^2+qZ^3.
$$
Here $k\ne0$. We claim $l\ne0$ at all eight. If $l=0$ then $A=B=0$ there by the pencil calculation in 10-residues or the ordinary weight formula applied after scaling $V,Z$ together. A nonreal direction would then be a multiple root of $D$, exceeding the available nonreal count.

Consider a real direction with $l=0$. If $(c,q)\ne(0,0)$ the unique singularity of the projective directional cubic lies at $V=Z=0$ since $\partial_U G_v=60k V^2$. The incidence direction is a smooth angle function near that point by strict indefiniteness of the leading matrix there. On $U=1$ eliminate $V$ by stationarity of this angle, using its nonzero second derivative. Its critical variation on the resulting graph starts at order three in $Z$ if $q\ne0$, order four if $q=0$. Indeed the stationary $V$ starts at order at least two, and in the latter case substitution in $60k V^2+cVZ^2$ gives the nonzero coefficient $-c^2/(240k)$, before division by minus the direction derivative. The direction map therefore has two or three nearby critical points counted over the complex numbers after small generic perturbation, by analytic implicit solution and continuity of zeros. All must be real by the four nonreal roots already accounted for. The simple stationary points of the reduced function alternate types, so there are both a saddle and an extremum. But a small connected neighborhood in the strictly indefinite region meets the same gap at infinity throughout the perturbation. It lies wholly over the exterior or wholly over an inner disk, impossible for these two types together.

If $c=q=0$, apply the nonreduced-fiber perturbation of [09-directional](09-directional.md). Here are the needed details. In a kernel basis the directional family is $L^2 K+2\tau J+\tau^2 C$ where $L,K$ are independent spatial linear forms. On $L=0$ all three zeros of $J$ are determinant singularities, and $J$ cannot vanish identically there by irreducibility. These zeros are distinct real and simple on the line, with $C K<0$, by definiteness of the local quadratic part $CK L^2-(dJ)^2$. Thus none lies at $L=K=0$. Complete $L,K$ by a linear coordinate $Y$. Prescribe the first diagonal perturbation at these three nodes to equal $-K^3+\eta KY^2$ for small $\eta>0$, opening them since its product with $C$ is positive. This is allowed simultaneously with opening all other nodes. On $L=0$ the perturbing entry is then $-K^3+\eta KY^2+\lambda J$. With perturbation size $\epsilon$, set $Y=1,L=\sqrt\epsilon\,w,\tau=\epsilon t$ and divide by $\epsilon$. The limit
$$
 K(w^2-K^2+\eta)+(2t+\lambda)J(0,1,K)
$$
has singular fibers at $t=-\lambda/2$, $K=0,w=\pm i\sqrt\eta$. The spatial Hessian determinant is $-4w^2$ and the $t$ derivative is nonzero. The two nonreal solutions persist under rescaling and further small generic perturbation. By uniqueness at a simple directional root they give two nonreal directions tending to this real one, impossible. This proves the claim.

## Angular signs

Write $v=(1,t)$, $u=(1,s)$ when finite. The four real $t$ in cyclic order are
$$
 0,\quad -1/8,\quad -2,\quad \infty,
$$
paired by reversal as $(0,\infty)$ and $(-1/8,-2)$. The first two are in gap $Q$ and the other two in $R$ in the notation of 10-affine. In fact the leading Hessian divided by 400 is $-t^6+3t^4+(67/16+7)t^3+3(67/16)t^2-1$, negative on $[-1/8,0]$, and the unique real root of $F$ lies below $-2$. The remaining pairs are given by the two roots $z_0,z_1$ of
$$
 t^2+\tfrac12(67/16+p^2)t+p=0,\qquad p=(3+i\sqrt{247})/8,
$$
and their conjugates, by the pairing formula in 10-affine.

Put $F_3=a x^3+3b x^2 y+3c xy^2+d y^3$. Define $m(t)=kl$ at each direction in the chosen representatives. Then
$$
 m(0)=b,\quad m(\infty)=c,\qquad
 m(t)=(2st+t^2+st^2)\{a+(s+2t)b+(2st+t^2)c+st^2d\}
$$
otherwise. This follows by substitution using spatial basis $((1,s),(0,1))$. At a real direction the incidence critical point at infinity is an extremum exactly when $m>0$, and is a saddle otherwise. Its continuation is on the same incidence component over the same spatial gap. If the marked ovals are disjoint then both gaps lie in the exterior, so all four signs are negative. For nested marked ovals one negative interval lies inside the inner disk. This interval must be $Q$: the incidence circle over $R$ projects to the direction circle with odd degree modulo two since a regular $h_v$ has an odd number of simple roots there by the opposite signs at its two ends in a continuous lift. It cannot be on a sphere. Hence the signs in the displayed order are $-,-,+,+$, since the spatial double root is the *opposite* member of each pair.

## The contradiction

At all eight roots the weights $A/B$ are a fixed positive constant times $1/m$ by 10-residues. For each nearby generic matrix the real roots are in ten pairs with matching signs of $B$, and at most two cyclic sign changes. Both signs occur by the eleven-oval scheme. Choose a real binary quadratic $S$ with the matching signs on the twenty real roots, normalized to coefficient norm one. Take a convergent subsequence. Select a root tending to each of the eight distinguished directions, using the four continued real critical points at infinity and the four nonreal roots. The resulting limiting $S$ is a product of real linear forms with weak signs at the four real directions. More precisely it is a limit of quadratics with roots in the prescribed gaps of the perturbed four-point configuration.

For every square $J$ of a real linear form the residue identity of 10-residues applied to $P=SJ$ gives in the limit
$$
             \sum_{t\text{ distinguished}} \frac{S(t)J(t)}{m(t)}\le0 .       \tag{1}
$$
Indeed every omitted summand before passage to the limit is nonnegative. Here evaluation at infinity always means evaluation on $(0,1)$. The exact test below contradicts (1).

## Verification of the sign test

Run `python3 work/2001-1/experiments/10-separation.py` with assertions enabled. All local decisions are integer inequalities. The following describes the finite test, including its treatment of very small denominators.

Use as four real coordinates the two real and two imaginary parts of $m(z_i)$. Invertibility is checked by enclosing the determinant away from zero. A positive rescaling puts this vector on the boundary of $[-1,1]^4$. The matrices and complex roots needed below use interval arithmetic on the grid $2^{-176}$, with outward integer rounding in every operation. The script checks that each coordinate subsequently stored on scale $N=2^{86}$ has error at most one on that scale.

Interpret a pair $(x,y)$ as a linear form $x+ty$. Put
$$
 a=((-16,-8),(-1,-8)),\quad b=((0,-1),(1,0)),
 \quad c=((-16,-8),(-8,0)),\quad d=((-1,-8),(0,-8)).
$$
Nonnegative combinations of each pair give linear factors whose projective zeros range respectively over the closed intervals $[-2,-1/8],[0,+\infty],[-\infty,-2],[-1/8,0]$. In the all-negative pattern the two zeros of $S$ must be in one such interval, since before taking limits the four marked signs are strictly negative. Use minus the product of two factors from the same pair. In the nested pattern use a product of factors from $a,b$ respectively. These choices give the required signs, also by continuity for limiting factors.

For a parameter box, let $m_i=m(z_i)$, $i=0,1$. The following are the three types of allowed leaf.

1. A signed real denominator has strictly negative upper bound, excluding its required strict sign.
2. One complex term dominates the other for a suitable $J$. Let $l_i,h_i$ bound $|x+z_i y|^2$ below and above on unit vectors. The code checks bounds $(.72,3),(.24,2.24)$ by the two principal minors. If $l_i^2 |m_{1-i}|>h_{1-i}^2|m_i|$, take unit factors of $S$ up to scale. Then $l_i\le |S(z_i)|\le h_i$. Choose a real unit linear factor of $J$ so that $S(z_i)J(z_i)/m_i$ is positive real. This is possible since $z_i$ is nonreal. Its magnitude strictly exceeds that of the other complex summand. The real summands are nonnegative.
3. For a fixed square $J$ the left side of (1) is bilinear in the two factors of $S$. It suffices to lower-bound it at four corners of their two cones. Alternatively split each cone at the sum of its two generators, allowing the square to differ on the four smaller products. Values on the new corners are sums of the original corner values. The script checks that each smaller product has some square giving strictly positive lower bounds throughout, or directly covers the entire product. The finite list of squares is only a source of witnesses.

In more detail, centers and half-widths of parameter boxes are stored on integer scale $D_0=2^{38}$. The four linear maps to real $m$ are rounded on scale $N$. A signed upper bound $y$ on scale $ND_0$ uses the center plus absolute variation and adds the sum of the absolute center coordinates and half-widths for rounding. If $w=4096\operatorname{sign}(m)P(t)$, the real contribution on scale $N/D_0$ has lower bound $wN^2/(4096y)$.

The complex denominator $D_0m_i$ lies in a disk of center $a+ib$ and radius $r$ rounded upward from the two half-widths. Use the third test only for $a^2+b^2>r^2$. Inversion maps that disk to the disk with center $(a-ib)/(a^2+b^2-r^2)$ and radius $r/(a^2+b^2-r^2)$. With $x,y$ the rounded coordinates of $NP(z_i)$ and $M$ an upper bound on its modulus, the conjugate pair therefore contributes at least
$$
       2(xa+yb-|a|-|b|-rM)/(a^2+b^2-r^2)
$$
on scale $N/D_0$. All contributions are floored. Subdivision always checks both halves and retains the splitting plane. The only floating calculation chooses a coordinate to split. The run gives maximum depth and counts in the three leaf types
$$
 24,\ (459,177,1459)\qquad\text{and}\qquad 19,\ (172,0,131)
$$
for disjoint and nested respectively. This completes the proposed exclusion.

## Uniformity under variation of the leading form

Continue the eight simple angular roots and their double spatial roots locally. The reversible pair originally at zero and infinity stays reversible by uniqueness of continuation. Use a continuous change of axes keeping that pair at zero and infinity, equal to the identity initially. The other two real roots remain ordered, the gap labels persist, and the same choices of complementary spatial vectors work. With $m$ defined by the coefficient product in the determinant-one chart (allowing determinant $-1$), the four complex coordinate functions and the four real evaluations vary continuously as real linear maps of the cubic coefficients. The complex coordinate system stays invertible.

Keep the **same finite trees** of boxes in those coordinates. Move each cone generator continuously so its zero tracks the corresponding real root. At the real evaluations every signed numerator therefore remains nonnegative, including the entries that vanish identically at a tracked root. For type 1 the strict negative upper bounds persist, taking exact linear maps in the bounds. For type 2 the principal minors and the domination inequalities are strict. For type 3 keep the chosen squares and the same complex denominator disks. The real upper bounds used as divisors are positive, and can be varied continuously by adding a bound for the change of each linear map on the box. Use the exact moving numerator in the complex inversion estimate before rounding. The original strict lower bounds on all required sums persist by continuity. There are finitely many inequalities, so one neighborhood works for all boxes. This argument does not require compactness of the quadratic coefficients or a lower bound on any nonzero real denominator.

## Perturbations in the quartic layer

The following extension uses the additional candidate neighborhood results cited below. Shrink the open set of leading forms if necessary. Fix a leading form in this set and a nonzero cubic term. Suppose the cubic has no multiple root at either of the two directions $v$ for which $h_v$ has a double spatial root in $Q$. In particular **every squarefree cubic qualifies**. Then in an open neighborhood of this leading form, zero quartic and this cubic term, all quadratic terms still give at most twelve affine components. This allows perturbations of the quartic that cannot be removed by translation. For fixed lower terms the weaker hypothesis suffices that $L_v$ and $q_v$ do not both vanish at either of these two directions.

Here and below $F$ also denotes the continued leading form. Its Hessian is squarefree over the complex numbers by the four transverse real marks and degree six. We can also arrange that no nonzero polar $D_p F$ is the square of a quadratic over the complex numbers. Indeed for the stated example the normalized polar with $p=(u,v)$ has binomial coefficients
$$
    [a u+v,u,0,v,u+v],\qquad a=67/16.
$$
Equating it to $(R x^2+2S xy+T y^2)^2$ gives $RT=-2S^2$, $u=2RS$, $v=2ST$, whence all five quantities are nonzero. Then $k=v/u=T/R$ satisfies
$$
 k^2(a+k)=1+k,\qquad 2k(a+k)^2=-1 .
$$
Modulo five, $a=2$ and subtracting twice the first polynomial from the second (both with all terms on the left) gives $4k^2+3$. Its roots have $k^2=3$ and fail the first equation, which reduces to $2k=0$. This proves coprimality. The condition persists by compactness in projective space, since the zero polar is impossible.

Assume counterexamples approach the given top three layers. An unbounded quadratic term reduces to the pure quadratic limit as in [10-residues](10-residues.md), which contradicts the count of eighteen real direction roots. Thus pass to a convergent subsequence of quadratic terms, denoting their limit by $F_2$. If the limiting directional discriminant is identically zero then [06-nonremovable](06-nonremovable.md), in its squarefree-Hessian argument, gives a common real point $p\ne0$ with vanishing second and third derivatives. That argument needs only an open arc on which the leading directional cubic has three distinct real roots, available by [10-pocket](10-pocket.md). Indeed on such an arc with $L_v\ne0$ the four affine critical points vary analytically and are simple. An identically singular branch is constant by finiteness of the determinant singular locus. The tensor identities give $D^2 F_2=2D^2F(p)\ne0$, so a real split direction with $q_v\ne0$ excludes the two purely imaginary critical points there. Translation now gives $F+D_p F$ modulo affine terms.

The quartic $D_p F$ has no triple root. A triple root $u$ implies $D^2F(u)p=0$ and $D^3F(u)[p,p,\cdot]=0$, contradicting simplicity of the Hessian root by the adjugate formula. Thus it is squarefree or has just one double root, necessarily real. In the squarefree case [09-neighborhood](09-neighborhood.md) applies, since its exceptional leading quintic would have Hessian divisible by a squared linear factor. In the double case $F$ does not vanish at the double root, since $D^2F(u)p=0$ and $F(u)=0$ would give $\nabla F(u)=0$ by Euler in both the proportional and independent cases. A repeated factor of $F$ contradicts squarefreeness of its Hessian. Thus the first result of [07-repeated](07-repeated.md) applies. Both neighborhood results exclude the counterexamples.

Otherwise take generic matrix smoothings along the sequence. The limiting discriminant still has four nonreal roots, so at most twenty real roots are available. For a single marked oval the proof of the final section of [10-c4](10-c4.md) applies directly with this budget. Each of the two extrema on the infinity circle over $Q$ forces one exterior extremum, except when a cubic stationary point unfolds into two nonreal critical points. Each such exception costs two additional nonreal roots. The two contributions thus require at least $18+4=22$ directions apart from the four reserved nonreal roots. This argument permits $L_v=0$ if $q_v\ne0$, since the stationary variation still starts at order three. In choosing the missing split direction simply avoid the finitely many directions with $L_v=0$.

For two marked ovals the eleven-oval argument above works as written for ordinary, cubic and quartic stationary points. One possible change is a limiting nonreduced cubic with $L_v=0=q_v$ at a real distinguished direction. At most one can occur, because a nonzero cubic has at most one multiple root. At that direction $A=B=0$, and a real root of each nearby generic discriminant tends to it since the four nonreal roots are already reserved. Along those roots $|A/B|=1/\sqrt A$ tends to infinity. With $J$ nonvanishing there, the positive signed contributions in the residue identity are bounded by the four complex contributions, whose limiting denominators are nonzero as before. Hence $S$ vanishes at the exceptional direction. Drop its summand in (1), retaining the inequality with seven summands. The limiting product of linear forms still lies in the stated cones. Indeed the three other signs are prescribed strictly before taking limits. If the fourth sign is incorrect, there is a factor zero tending to the fourth direction. With two distinct limiting zeros move this zero to the side giving the required sign, by an arbitrarily small adjustment. With a double zero there both factors can be placed on the same or opposite sides as needed.

The certificate covers this case too. The exceptional denominator is exactly zero, so its coordinate cannot trigger a type 1 leaf. In type 3 leaves all signed upper bounds are strictly positive. In the bilinear corner test keep the real lower-bound term with that upper bound as a formal divisor. Although this term need not bound a true contribution at other corner choices, its bilinear extension at the actual pair of factors is **zero** since $S$ vanishes there. The remaining real terms and complex estimates are unchanged. Type 2 uses only nonnegativity of the retained real terms. Thus the seven-term sum is again strictly positive for some square, a contradiction.

### An additional nodal case

Even when $L_v=0=q_v$ at a fold over $Q$, the fixed-lower-term neighborhood conclusion holds provided all complex singularities of the limiting projective determinant are ordinary double points. Reducibility is allowed. Only the single-marked-oval argument remains to prove. By the previous reductions we may assume the directional discriminant is nonzero.

Pass to a subsequence of generic matrix smoothings with ten projective ovals and one marked oval, keeping the same local smoothings at all real nodes. At each node the two resolutions are distinguished by the sign of the determinant at the continued critical point, by the Morse lemma with parameters. At a solitary node this distinguishes a tiny oval from an empty neighborhood. Outside the node disks the remainder and its four marked points persist by compactness and transversality. Thus reproducing all these signs suffices to reproduce the arrangement, including which side contains the pocket.

Use the basis $(v,w)$ for the matrix, and write
$$
 M=\begin{pmatrix}L^2 K & J_0\\J_0&C\end{pmatrix}
$$
where $L,K$ are independent spatial linear forms. Along $L=0$ write the spatial point as $x u$, with $u$ the spatial double root. In the affine chart the off-diagonal entry restricts to
$$
 j(x)=\alpha x^3+\beta x+\gamma,\qquad \alpha\ne0
$$
by strict indefiniteness at the spatial direction. Each real root is a determinant singularity with quadratic part $CK L^2-(dJ_0)^2$. Hence the real roots are simple, and $C K$ is nonzero at them. A nonreal conjugate pair, if present, is automatically simple too.

Take a real matrix perturbation $\epsilon W$ with $\epsilon>0$, and let $P(x)$ be the restriction of its first diagonal coefficient to the same line (before multiplication by $\epsilon$). At each real node on the line only the sign of $P$ is prescribed, since the first-order determinant change there is $CP$. The magnitudes are free, as are the conjugate values at nonreal roots. At other rank-one real nodes prescribe the signed first-order determinant variation, hence the evaluation in the respective kernel direction.

Here is an interpolation argument allowing a reducible curve. At any subset of the complex rank-one nodes one can prescribe independently the scalar evaluations of a symmetric cubic matrix on the respective kernels. To see this, let $H$ be the nodal sextic, with $N$ nodes and $k$ irreducible complex components. It is reduced by squarefreeness at infinity. For scalar cubics the only linear relations on all $N$ evaluations are sums of residues on individual normalized components. Indeed choose an affine chart with infinity transverse and missing all nodes, using generic coordinates. For a cubic $P$ take the differential
$$
          P\,dx/H_y=-P\,dy/H_x.
$$
It is regular at smooth points including infinity by the degree bound (at a transverse point with $x$ pole, $H_y$ has pole order five). At each node it has at worst simple poles, with residues opposite nonzero multiples of the evaluation, as seen by local analytic coordinates with equation $UV=0$ up to a unit. The residue sums give $k-1$ independent relations, since any two components meet. On cubics through all nodes this construction injects into the direct sum of the holomorphic differentials, since a nonzero cubic cannot vanish on the whole sextic. The sum of the genera is $10-N+k-1$ by the plane genus formula and Bézout. Hence there are at most $k-1$ relations, as asserted.

A dependence among kernel evaluations would thus assign constant symmetric matrices to the components. At each node the difference between the matrices on the two branches must be proportional to $vv^t$ for its kernel $v$, or zero for a node outside the dependence. This follows by applying the scalar relations separately to each entry, using the trace pairing. All pairwise differences have rank at most one by Bézout. Subtract one common matrix so that one component has matrix zero. The remaining nonzero matrices are proportional to a single $vv^t$, since the difference of two rank-one symmetric matrices with distinct images has rank two. All nodes supporting the dependence therefore share one kernel. They are singular points of its directional cubic by the adjugate formula. A reduced cubic has at most three singular points by the genus formula and factoring. For a nonreduced cubic its singular line contains at most three such points, since the mixed cubic entry in a kernel basis does not vanish identically there (otherwise the sextic would have a squared factor). No directional cubic is zero identically, again by reducedness. Any set of at most three distinct scalar evaluations is independent by elementary interpolation, so the dependence is impossible. Real prescriptions together with conjugate ones can be realized by averaging.

At any other rank-zero real node the differential of the matrix embeds the local coordinate plane as a nondegenerate plane for the ternary quadratic form $\det$ on symmetric matrices. Choose perturbations transverse to this plane at each such node. This is possible by genericity since the rank-one tests only require open conditions. This realizes the only possible generic smoothing sign at the node. Indeed near the node take the two plane coordinates of the varying matrix as local coordinates $X$ by the inverse function theorem. Then the determinant is $Q(X)+c\,g(X)^2$ with $Q$ nondegenerate, $c\ne0$ fixed and $g$ the remaining coordinate, whose derivative tends to zero at the continued critical point. Stationarity implies $|X|=o(|g|)$ there, so the sign at a regular smoothing is the sign of $c$. With the prescribed perturbation $g(0)$ has nonzero first variation and the continued critical value is nonzero for all sufficiently small $\epsilon$.

The inward normal test of [10-pocket](10-pocket.md) at this fold requires one specified strict sign of the coefficient of $x^2$ in $P$. This coefficient equals
$$
          \alpha\sum_{j(r)=0} P(r)/j'(r),
$$
by partial fractions and the absence of the quadratic coefficient of $j$. Thus the required sign can be realized unless all three roots are real and the three residues have the same prescribed sign. Whenever realized, the pocket gives one exterior extremum of the corresponding type. The second fold, which cannot be nonreduced, contributes either another exterior extremum of the other type or two nonreal directions as above. Strict signs survive a further arbitrarily small generic perturbation, giving the same budget contradiction.

In the exceptional common-sign case choose generic magnitudes of the residues. The real rational function $P/j$ has four simple nonreal critical points. Indeed its derivative is a sum of terms $-a_r/(x-r)^2$ where all $a_r$ have the same nonzero sign, and its numerator has degree four with no real zeros. Simplicity is possible by taking the third residue sufficiently small. With two residues the two zeros are simple and nonreal, while the double numerator zero at the third pole splits into two simple roots by scaling distance from that pole by the square root of the third residue's absolute value.

Use an affine second coordinate $L$ transverse to the line. In the directional cubic with direction $v+\tau w$ substitute $\tau=\epsilon t$, $L=\sqrt{\epsilon}\,z$ and divide by $\epsilon$. The limit is
$$
      z^2 K(xu)+P(x)+2t j(x).
$$
Each of the four nonreal critical points of $P/j$ gives a singular member at $z=0$ and $2t=-P(x)/j(x)$. Its spatial Hessian is nonsingular since $K(xu)\ne0$ and $(P/j)''(x)\ne0$, and the parameter derivative is nonzero. These four nonreal solutions persist by the implicit function theorem and further generic perturbation. They yield four different nonreal directions by uniqueness of singularities of simple discriminant fibers and conjugation. All tend to the real direction $v$. Together with the four reserved nonreal roots this leaves at most sixteen real directions, contradicting the required eighteen.

### Counting along the double line, without a nodal hypothesis

Here is a stronger independent replacement for the preceding case. In the nonreduced situation keep the notation $L,K,J_0,C,j$ above. Only require that $j$ be squarefree and $j(0)\ne0$. There is **no** condition on the determinant singularities anywhere, including on the double line. The proof treats arbitrary nearby generic cubic matrices after the identically singular directional case is removed.

As before the other fold over $Q$ costs two units, either one exterior extremum or two nonreal roots. Thus near the exceptional direction all discriminant roots of nearby smoothings must be real and give no exterior extrema. Indeed the remaining costs are eighteen real directions and the four reserved nonreal ones. The number of roots tending to the exceptional direction is at least six. In a direction chart centered there write $G_t=L^2K+2tJ_0+t^2 C$. The coefficient orders of $A,B$ are at least two and three respectively. To see this, substitute $L\mapsto\sqrt t\, L$ in coordinates completed by $K$ and a third linear form. The cubic is divisible by $t$ while the invariants have degrees and determinant weights four and six, respectively. Consequently $D$ vanishes to order at least six.

All real critical points tending to this direction approach the projective line $L=0$, the singular locus of $G_0$. Mark on that line the point $K=0$ and the real roots of $j$, giving at most four marks. We claim that each arc between consecutive marks receives at most one critical point, counting on its own side of a mark also the points tending to that mark.

Off the marks the incidence equation gives the angle $t$ as a function of the two spatial coordinates. It vanishes along the line with nonzero second derivative across it. On any compact subarc choose a smooth transverse coordinate and solve for stationarity in this coordinate, thereby getting a graph for the nearby matrices. Critical points are exactly stationary points of the angle along the graph, with the transverse second derivative of constant sign. The graph stays in one incidence component. On such a component the critical points under consideration must either all be saddles (exterior), or all extrema (inner sphere). But at successive simple stationary points on the graph the sign of the reduced second derivative alternates. The Hessian determinant is its product with the transverse second derivative. This proves the claim away from the marks. We give the necessary extensions over the ends of the arcs.

At $K=0$ the assumption $j(0)\ne0$ permits implicit angular solution. The limiting angle is $X Y^2$ in local coordinates since it is $KL^2$ times an analytic unit. Nearby the angle is exactly
$$
                 XY^2+P(X)+cY
$$
after a near-identity analytic coordinate change, with $P,c$ tending to zero. Indeed use the Banach algebra of convergent series with absolutely summable coefficients on fixed small radii, with the weighted sum norm. The map from coordinate changes, $P,c$ to this expression composed with the changes can be inverted by first composing the given angle with the unknown coordinate change and equating to the displayed form. The input angle varies on a slightly larger bidisk, so composition is analytic. The linearized equation spans the monomials divisible by $Y^2$ via the first coordinate change, those $X^i Y$ with $i\ge1$ via the second (restricted to series in $X$), and the rest via $P,c$. Division by these fixed monomials is bounded on the indicated summands. The implicit function theorem gives the assertion. We can take $c\ne0$ by genericity, since adding a small multiple of $Y$ to the angle to first order at the origin is achieved by varying the directional cubic by a linear spatial displacement term in this chart. More explicitly the derivative of $c$ at the limiting family is the coefficient of $Y$ in the varied angle, a nonzero functional on the cubic entries.

The transverse stationary graph now has $Y=-c/(2X)$. On either side of zero the transverse second derivative $2X$ has fixed sign. Between a critical point tending to the mark and a fixed small cut on its side, $|Y|$ never exceeds the value at the critical point. Hence the entire connecting graph stays in the chart and the angle stays near zero.

At a real root of $j$, the transverse second derivative of the **equation** $G_t$ is nonzero, since $K\ne0$. Solve for transverse stationarity first, keeping $t$ as a variable. The resulting equation on the line has limiting form $t$ times a function with simple spatial zero at this point when $t=0$, because $j$ has a simple root. Use that function as the new spatial coordinate $X$, keeping $t$ fixed. The perturbed equation becomes exactly
$$
                 tX+P(X)=0
$$
by a further near-identity change of $X$ depending on $t$. The same Banach argument applies, with the linearized equation now splitting the series into terms divisible by $t$ and series in $X$. Here $P(0)\ne0$, or the incidence would be singular at $X=0,t=-P'(0)$, contrary to generic smoothness. Thus on each side the graph is $t=-P(X)/X$. From any critical point tending to this mark out to a fixed cut on the same side, the contribution $|P(0)/X|$ can only decrease and the remaining quotient tends uniformly to zero. Thus again the intervening graph stays in the chart with small angle. In coordinates after straightening the transverse stationary set, the transverse second derivative of the implicit angle has sign that of the negative transverse second derivative of the equation divided by $X$. This is fixed on the given side.

For clarity, the stationary graphs can be joined without a choice of common angular lift on the whole incidence surface. Use the transverse coordinate lines of the first normal form near $K=0$, and the original transverse lines used to eliminate the transverse variable near the $j$ roots. Extend the transverse foliations over the compact remainder of each arc by smooth interpolation of transverse vector fields, choosing consistent coorientations there. The limiting fields are transverse to the double line and the stationary equation has invertible transverse derivative there. In the overlap near a $j$ root the subsequent longitudinal change depends only on the old longitudinal coordinate and $t$, preserving the transverse stationarity locus at fixed $t$. Hence uniqueness gives the same stationary graph in each overlap. The coordinate along the arc changes monotonically there by smooth convergence away from the marks. At either end, use the normal form graph down to the farthest critical point on that side. Throughout the joined graph the second derivative sign transverse to the graph at stationary points is consistent by these overlaps. The incidence component is the same by connectedness. Critical points too close to a mark to lie on a fixed compact subarc are captured by its chart, and none lies on the separating coordinate $X=0$. This proves the claim, for example by subsequence extraction of all the finitely many critical points and their limiting positions.

At most four critical points can therefore approach the exceptional direction, contradicting six. The remaining exception to this neighborhood argument requires the nonreduced fiber together with a repeated root of $j$ or $j(0)=0$.
