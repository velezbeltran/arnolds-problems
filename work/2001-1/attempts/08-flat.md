# [2001-1](../../../catalog/2001/2001-1.json) · Vanishing transverse coefficient

29 December 2026. Candidate continuation of [08-pure](08-pure.md) to the case \(\alpha=0\). Use its normalization with \(w_j y\) retained. Thus
\[
 G_j=y^5/20+\alpha_j x^2y^3/2+\beta_j x^3y^2/2+d_j x^4y/4+e_j x^5/20,
 \qquad \alpha_j\to0.
\]
Write limiting coefficients without subscripts. I assume eleven projective components occur, and take smooth perturbations as small as needed at every scale. The constructions use the maximality of connected invariant pieces and the real attachment criterion proved in 08-pure.

## Three distinct slopes

First \(\beta=0\) is necessary. In fact for \(\beta\ne0\) the limiting determinant has the simple factor \(x\), since \(G_{xx}=3\beta xy^2+3dx^2y+ex^3\) and \(G_{xy}\) is divisible by \(x^2\). After dividing by \(x\) its restriction to that line is \(3\beta y^5\). In coordinates \([1:z:w]\) the equation is
\[
       (w+G_{xx}(1,z))(z^3+\beta)-G_{xy}(1,z)^2=0.
\]
It is reduced, comprising a rational graph and possibly simple lines over common zeros as in [09-outer](09-outer.md). At the origin the three finite-slope branches have distinct tangent slopes given by \(z^3+\beta=0\), separate from direction \(x=0\). Indeed divide by \(x^5\) at \(y=xz\) and apply the implicit function theorem. These together with the line \(x=0\) and the remaining branch account for the full multiplicity five. The remaining branch is smooth and tangent to the line, as also follows by dividing by \(x\) in the original equation.

Cut off the origin in a small generic projection disk. The local smoothing is connected by the winding argument of 08-pure. Outside, the rational graph joined to any common-root lines by their transverse crossings is connected, regardless of crossings at infinity. Take just its truncation and crossings together with the local smoothing, leaving the other end toward the line \(x=0\) capped. The three finite-slope seams between the connected invariant pieces include one real seam and a conjugate pair. This contradicts maximality.

## A cusp when \(d\ne0\)

Suppose now \(\beta=0,\ d\ne0\). Use the full parameter list of 08-pure. Let
\[
 s=\max\left\{|\alpha_j|^{1/2},|\beta_j|^{1/3},
 |\lambda_j|^{1/6},|\mu_j|^{1/5},|u_j|^{1/6},
 |v_j|^{1/9},|w_j|^{1/8},
 |a_j|^{1/6},|b_j|^{1/9},|c_j|^{1/12}\right\}.
\]
It is positive by irreducibility. Pass to a subsequence and denote the limits of each coefficient divided by the corresponding power of \(s\) by the same letter without subscripts, using \(\alpha_*,\beta_*\) to distinguish these from the outer zeros. I claim that necessarily
\[
                              a=0 .
\]
Set \(x=s^3 X,\ y=s^4 Y\). After dividing the three entries respectively by \(s^6,s^9,s^{12}\) the limiting determinant is
\[
 A(Y^3+pY+q)-R^2,\quad
 A=X^2+a,\quad R=d X^3+uX+b,
 \quad p=3\alpha_*X^2+2\mu X+w,\quad q=\beta_* X^3+\lambda X^2+vX+c .
\]
Assume \(a\ne0\). The limit is reduced. At either simple root of \(A\) shared by \(R\) there is a vertical line. The primitive equation \(Y^3+pY+q-R^2/A=0\) is irreducible, since its three roots over infinity grow as the three cube roots of \(d^2 X^4\) and are cyclically permuted. It has one end over each unshared root \(r\) of \(A\), with a pole of \(Y\) and total ramification of \(X\), by the same calculation with \(R^2/A\) having a simple pole. At a shared root the primitive part has three finite values counted with multiplicities. Thus the full limit has just three ends, the one over infinity and one toward \(Y=\infty\) at each root of \(A\), including the ends of the vertical lines when present.

### One exterior for the three ends

At the outer scale the determinant is
\[
           x^2\big[(1+3dy+ex)y^3-d^2x^4\big] .
\]
In projective coordinates replace 1 by the homogenizing variable. The quartic is rational, smooth off the origin and has one branch there. It meets the line \(x=0\) with multiplicity three at zero and transversely at \(y_*=-1/(3d)\). The quartic end at the origin connects to the primitive end over infinity by the ordinary cusp collar. Indeed put \(x=\rho^3,\ y=\rho^4 Z\) for \(Rs\le|\rho|\le\delta\), using \(R\) here as a large cutoff. Dividing the determinant by \(\rho^{18}\) gives a uniformly small perturbation of \(Z^3-d^2\) on bounded sets. All omitted terms tend to zero as \(\delta\) decreases and \(R\) increases by the listed powers of \(s\). The three graphs in this parameter form one collar by the cube-root symmetry.

The other two ends are the two sheets near the double line. Over \(Rs^4\le|y|\le\delta\), use \(|x|\le\epsilon |y|^{3/4}\) with small fixed \(\epsilon>0\). There are exactly two roots in this tube. Indeed on its boundary divide by \(x^2y^3\). The leading terms give \(1-d^2 x^4/y^3\), with second term of modulus \(d^2\epsilon^4<1/4\), and the remaining error is uniformly small by the same scaling, now in \(s/|y|^{1/4}\) and \(|y|^{1/4}\). At the inner cut the two simple sheets have \(X\) close to the distinct roots of \(A\), so their difference in the affine chart has winding zero there.

Continue the two-sheet surface near the rest of the projective line, including the local smoothing at \(y_*\) with its single boundary toward the quartic. It is connected. Here are details adapting [07-double-axis](07-double-axis.md) to the inner cut. Use a fixed linear projection to the line transverse to both curves at \(y_*\), written \(y+\kappa x\) in affine coordinates. Between the inner annulus above and the rest one may change projection on a fixed collar around \(|y|=\delta\). For example take overlapping cuts at \(\delta/2,2\delta\) on the respective sides, and use the tube near the line throughout the overlap. The changes in base coordinates there are uniformly \(o(1)\) since the two retained roots tend to zero. Choose a regular separating circle for the actual curves if necessary. In a small disk at \(y_*\) include all three local sheets for the transverse projection.

If the resulting surface were disconnected, each local piece at \(y_*\) must touch one of the line sheets. A piece touching just the quartic would give a nonvanishing product of its two differences from the line sheets with positive winding two on the disk boundary. Every component away from the disk reaches the inner cut by the degree-two projections. Thus the two line sheets would be separate graphs, each carrying one of the two inner ends. This argument also works across the overlap since every component of the double cover of either collar reaches both of its cuts. The two pieces over the contact disk would then have degrees one and two, the second carrying the quartic boundary. On that disk the product of differences between groups is nonvanishing with winding zero. The difference against the quartic has winding one, hence the difference of the line graphs has winding minus one.

This is impossible. The inner winding stays zero at \(\delta\) for the original projection. It stays zero under passage to the transverse projection there, since for each intermediate shear the two sheets over that circle still lie in the two disjoint groups. More explicitly, each small fiber disk carries two roots, with the number in each group locally constant by continuity, hence one in each. The difference in the \(x\) coordinate consequently varies through nonzero values. But for the transverse projection the sum of the two windings in the affine chart on circles around the removed disks must equal one. Indeed the difference is a nonvanishing section of \(\mathcal O(1)\) on the remaining base, so its expression in this chart has winding one on a large circle, by dividing by the projected base coordinate at infinity. This proves connectivity. Joining the transferred punctured quartic now gives the claimed exterior.

### Projection budget

Take the truncated normalization of the primitive cubic cover, capping all marks for the moment. Each shared root supplies a connected piece consisting of its vertical line and all its contact smoothings, attached to this normalization at every preimage over the root. Local connectivity follows as in the distinct-slopes argument since the full equation is reduced. Join these pieces to the exterior by their line ends. All omitted finite singularities away from the shared roots can remain temporarily capped. Thus a single connected invariant complement attaches at the following marks of the primitive normalization:

* the point over infinity,
* the one pole over each unshared root,
* every preimage of each shared root.

The first is real, so all these marks are real and on a single normalization circle. In particular \(a<0\). Each group associated to a shared root is a block on this circle cut at infinity. Indeed attach just the indicated vertical piece first. The first joining merges two circles, and every subsequent attachment must split. Hence the intervals between successive marks of the group are on distinct resulting circles. The remaining connected exterior, with the other vertical piece if present, must still attach on one circle. In particular no mark of the other root can lie strictly between two marks of this group in the order cut at infinity.

Let the primitive normalization have genus \(g\). Projection to \(X\) has degree three and total ramification \(2g+4\). Of this, two units occur over infinity. By maximality its \(g\) unmarked real circles each consume at least two more, as their \(X\) is real and finite. Thus at most two units remain on the marked circle away from infinity. But the closed spans of the two root groups in the order cut at infinity are disjoint. Each costs at least two units. In fact if a group has \(k\) points then its own ramification is \(3-k\), since the full fiber lies there. Rolle between consecutive points gives a further \(k-1\). This contradiction proves the claim.

## The pole over zero

Still assume \(d\ne0\). I claim also \(b=0\) in the cusp scaling. Suppose otherwise. With \(a=0\) the limiting primitive equation is the entire reduced curve. Its projection to \(X\) has a totally ramified end over zero, with \(Y^3\sim b^2/X^2\), and the old totally ramified end at infinity. The two ends have a connected exterior. Indeed in the tube over \(Rs^4\le|y|\le\delta\) just used, the inner sheets are exchanged since \(X\sim\pm b Y^{-3/2}\). They reach the quartic by the exterior contact calculation. Thus the projection budget now spends all \(2g+4\) ramification units on real points, four at the two ends and two on each unmarked circle. In particular every finite nonzero root of the discriminant
\[
             -4p^3-27(q-R^2/X^2)^2
\]
is real. A root elsewhere would mean either a nonreal ramification or a nonreal singularity. The latter is impossible because adjoining the corresponding local smoothing and its conjugate to the connected truncated primitive normalization increases capped genus without adding real circles. Indeed a multibranch contact adds a graph cycle and a singular single branch has positive local genus. For the latter, in a generic projection of local degree \(k\ge2\) the \(k\) sheets agree to first order, so the discriminant order exceeds \(k(k-1)\), with just one boundary component.

### First transition on the line

On the tube let \(T_j(y)\) be one quarter of the squared difference of the two \(x\)-roots, a holomorphic function on the annulus by symmetry. Put \(D_j=1+3d_j y\) and
\[
             F_j(y)=y^3 D_j^2 T_j(y).
\]
At the inner scale \(F_j(s^4Y)/s^{18}\to b^2+o_{|Y|\to\infty}(1)\), meaning that the limit at each sufficiently large fixed circle is holomorphic toward infinity there with value \(b^2\). This follows directly by solving near the two ends \(X\sim\pm b Y^{-3/2}\), symmetric in the pair.

Define
\[
 M_j=\max(|a_j|,|u_j|,|\lambda_j|,|\alpha_j|,
              \beta_j^2,\mu_j^2,v_j^2,b_j^2),\qquad
 N_j=\max(|a_j|,|u_j-\mu_j^2|,|\lambda_j|,|\alpha_j|,
              \beta_j^2,|\mu_j b_j|,s^{18}).
\]
On the fixed outer circle \(|y|=\delta\), uniformly,
\[
 F_j(y)=\tfrac94\beta_j^2 y^7+
 D_j\big[(\mu_j y^2+v_jy+b_j)^2
    -y^3(\alpha_jy^3+\lambda_jy^2+u_jy+a_j)\big]
       + O(M_j^{3/2}+s^8M_j).
\]

Indeed set \(x=\sqrt{M_j}\,\xi\) and divide the determinant by \(M_j\). On a fixed disk containing both rescaled roots the equation, up to \(O(\sqrt{M_j}+s^8)\), is the quadratic
\[
 y^3\big[D_j\xi^2+3\beta_j y^2 \xi/\sqrt{M_j}
       +(\alpha_jy^3+\lambda_jy^2+u_jy+a_j)/M_j\big]
                     -(\mu_j y^2+v_j y+b_j)^2/M_j.
\]
Take the disk large enough for uniform separation from zero on the boundary. The root power sums to order two have the same error by contour integration, even for coincident roots. This proves the estimate. Its remainder is \(o(N_j)\), since \(M_j=O(N_j+\mu_j^2)\) and \(|\mu_j|\le s^5,\ |b_j|\asymp s^9\).

Suppose \(N_j/s^{18}\to\infty\). The displayed approximation to \(F_j/N_j\) is bounded and tends after a subsequence to a polynomial of degree at most seven with zero constant and linear terms, which is nonzero. Indeed vanishing would force \(\beta_j^2=o(N_j)\) by evaluation at \(y_*\). Then the quadratic coefficient within the brackets forces \(\mu_j b_j=o(N_j)\), hence also \(\mu_j v_j=o(N_j)\). All the remaining entries in the maximum would be negligible as well.

Write \(F_j(y)=\sum_i f_{ji}y^i\) on the annulus. Then \(f_{j0}/s^{18}\to b^2\) by the inner circle, and
\[
                 f_{j1}=O(s^{18})+o(N_j).
\]
For the missing linear term at the transition we need a sharper bound. In fact \(f_{j1}=O(s^{18})\).

To see this, use the inner circle with the current scaled coefficients \(a_j/s^6,\ldots,c_j/s^{12}\) instead of their limits in the cusp equation. Retain also \(s^3e_j X^3\) in \(A\). On this fixed circle the error in the rescaled equation is \(O(s^4)\) on bounded \(X\), by the individual monomial orders. For that approximate equation the two roots near \(X=0\) have symmetric sums equal to those for \(A=0\) up to \(O(|Y|^{-3})\) as \(Y\to\infty\), uniformly by contour integration on \(|X|=1\) after division by \(Y^3+pY+q\). Thus the approximate \(Y^3\) times squared difference has zero coefficients at \(Y,Y^2\). On the fixed inner circle \(D_j^2=1+O(s^4)\), so \(f_{j1}s^4/s^{18}=O(s^4)\), as needed.

Set
\[
              r_j=\min_{1\le i\le7}(s^{18}/|f_{ji}|)^{1/i},
\]
ignoring zero denominators. We have \(r_j\to0,\ r_j/s^4\to\infty\) by the nonzero outer polynomial and the inner Laurent limits respectively. Thus on compact subannuli of \(0<|z|<\infty\),
\[
               F_j(r_j z)/s^{18}\longrightarrow H(z)
\]
after a subsequence, where \(H\) is nonconstant, \(H(0)=b^2,\ H'(0)=0\). Indeed negative indices are negligible by the inner contour bound and indices beyond seven by the outer bound \(O(N_j)\), since \(N_j r_j^7=O(s^{18})\) from a nonzero limiting coefficient. This gives convergence of the tails in the same way on any fixed circle in the new coordinate.

Cut the double cover at \(|y|=\epsilon r_j,\epsilon^{-1}r_j\) with \(\epsilon\) small fixed, enclosing all the zeros of \(H\) between the two circles in the \(z\) coordinate. The inner winding of \(T_j\) is \(-3\), hence this piece is connected with a single inner boundary. It attaches inward to the pole end of the primitive curve, since the tube continues all the way to the cusp scale with degree two. The outer winding is \(\deg H-3\ge-1\). At least one outer boundary connects to the quartic: the piece at the transverse contact must carry an axis sheet by cross winding, and all components of the outer tube reach the cut. It can be joined to the inner mark via the primitive normalization and cusp collar. Use just this connected invariant part of the exterior, leaving any unused outer sheet temporarily capped. As reviewer 09 noted, winding alone need not exclude a detached sheet when \(\deg H=7\). If the connector touches both outer sheets then the attachment criterion forces both marks real. If it touches just one, the unique attachment there is invariant. Thus at least one real outer mark is on the same capped circle as the inner mark, which suffices.

Cap by extending the double projection over the two base disks, unbranched if the boundary has two circles and with one simple branch at the center otherwise. This extension can be taken real by lifting the boundary reflection to the standard disk covers. At zero the branch is real and the real sheets lie on the positive side, by \(H(0)>0\). All branch points must be real, since the number of real circles is half the real branch count while the capped genus plus one is half the total branch count. The mark at zero is on a circle also reaching infinity. Hence there are no positive branch points between the two cuts. The branch points in the annulus are the simple zeros of \(T_j\) by smoothness of the double cover. Consequently all zeros of \(H\) must be strictly negative, counting multiplicities by convergence on small contours. This contradicts \(H'(0)=0\).

### No transition

We are left with \(N_j=O(s^{18})\). Thus \(\alpha_*=\beta_*=\lambda=u=\mu=0\), using \(\mu_j b_j=O(s^{18})\). The finite discriminant above, after multiplication by \(X^4\), has degree twelve, nonzero constant term and only real roots. Yet \(p=w\) is constant and
\[
 q-R^2/X^2=-d^2 X^4+(v-2db)X+c-b^2/X^2
\]
has strictly negative second derivative on each ray. The discriminant can thus have at most eight real roots with multiplicities, by intersecting this graph with the two constant levels (counted twice when they agree). This contradiction proves \(b=0\).

## Surviving primitive quartic

With \(a=b=0\), the cusp limit is now \(X^2\) times
\[
 C_*=Y^3+p(X)Y+Q(X),\qquad
 Q=-d^2X^4+\beta_* X^3+(\lambda-2du)X^2+vX+c-u^2 .
\]
Again \(C_*\) is irreducible and totally ramified over infinity. Write \(T(Y)=C_*(0,Y)=Y^3+wY+c-u^2\). Then:

1. All preimages over \(X=0\) on its normalization are real and lie on the same real circle as infinity. In particular \(T\) has only real roots.
2. The entire discriminant \(-4p^3-27Q^2\) has only real roots.
3. On that circle cut at infinity there are no ramification points outside the closed span of the marks over zero. In particular for \(X\) either side of zero there is just one arc of the marked circle outside this span on the corresponding side. Starting at infinity that arc is the largest root whenever three distinct real roots persist continuously from its being largest. Its position can change across an interval with only one real root.

For the first assertion take the exterior of the truncated normalization, omitting neighborhoods of its finite singularities away from \(X=0\) if necessary. Include the transfer of the double line near \(X=0\), all its contacts with \(C_*\), the outer tube, its contact at \(y_*\), and the outer quartic joined by the cusp collar. These form one connected exterior. Here is the change in the earlier connectivity proof.

Work in the fixed cusp scale over a large \(Y\)-disk, away from the finitely many contacts. There are two roots near the line \(X=0\). Near each contact choose a transverse projection \(Y+\kappa X\), with only one disk per contact value, and include all the local branches. Outside these disks every component of the two-sheet cover meets the cut toward larger \(Y\). Each local piece must meet one of the line sheets by positive cross-difference winding otherwise. The projection changes can be made in disjoint collars exactly as at \(y_*\).

If this exterior were disconnected, there would again be two separate line graphs, their difference having negative winding around each contact. Indeed each primitive branch in a local group contributes positive winding against the opposite line sheet, by a vanishing product on that branch cycle. Apart from the two line sheets, all cross differences limit to differences between distinct branches, so their product extends across the central fiber with a zero. The winding of the line difference at the large \(Y\)-circle would thus be negative. The coordinate rescalings preserve winding and the tube up to the outer fixed cut would preserve it too. This contradicts winding minus one at the transverse contact and total winding one. The attachment criterion now proves assertion 1.

For assertion 2, in the degree-three projection the two units remaining on the marked circle away from infinity are already spent by the single complete fiber over zero and Rolle between adjacent preimages, as in the projection budget. Thus all ramification is real, and assertion 3 follows. The two outside arcs run monotonically from opposite infinities to zero because \(X\) has an odd-order pole at the unique infinity point. Nonreal singularities are excluded by the same gluing argument as in the pole case, proving assertion 2.

## The mixed linear coefficient

In fact \(u=0\) is necessary. Suppose \(u\ne0\). Write
\[
 h=\max\{s^2,\sqrt{|a_j|/s^6},|b_j|/s^9\},\qquad X=hZ.
\]
In the cusp entries scale the first diagonal down by \(h^2\), the mixed entry by \(h\). The limiting determinant is
\[
 K=(Z^2+L)P-(uZ+B)^2,\qquad P=Y^3+wY+c,\quad
 L=A_0+u\tau Y,
\]
where \(A_0,B,\tau\) are the limits of \(a_j/(s^6 h^2), b_j/(s^9 h),s^4/h^2\) along a subsequence. At least one is nonzero. In particular
\[
               (T Z-uB)^2=P(B^2-TL)=:H,\qquad T=P-u^2
\]
on the curve. This polynomial \(H\) has degree seven if \(\tau>0\), six if \(L\) is a nonzero constant, and three otherwise. The primitive part, after removing vertical lines, is birational to this double cover. Vertical lines can only occur for \(B=0\) at a common root of \(T,L\). Such a line is simple since \(L\) then is nonzero of degree at most one. Thus \(K\) is reduced.

On the primitive normalization take all marks over infinity and every pole of \(Z\) over a root of \(T\). At a vertical component also take all primitive preimages over its base value. These marks all attach to a single connected exterior. Indeed on the large fixed \(|Y|\) cut the squared difference of the two \(Z\) sheets winds \(\deg H-6\), odd or zero, so the earlier tube and outer contact argument gives one exterior there. For the cuts toward \(C_*\) use \(Mh\le|X|\le\delta\) in the cusp chart, near each root of \(T\) in \(Y\). The equation divided by \(X^2\) is uniformly close to \(T\) there by the indicated scalings. Every component of this finite cover reaches the outer cut, hence the connected punctured primitive quartic which reaches the exterior through its cusp. The inner cut accounts for all \(Z\)-poles there and for the end of any vertical line, by counting the same roots of the limiting equation at \(|Z|=M\). The finite contact smoothings on any vertical line are connected and join to it. All other finite singularities may remain temporarily capped. Thus the attachment criterion applies.

Each distinct root of \(T\) supplies a mark. Indeed for \(B\ne0\) the numerator of \(Z=(uB+\sqrt H)/T\) is nonzero on one sheet there. For \(B=0\) there is either a pole or a vertical line. First suppose \(H\) is not a square over the complex numbers. Its normalization has a real branch point, at infinity for odd degree, or at an odd root of \(P\) for constant \(L\ne0\), since \(B^2+u^2L\ne0\) in the nonsquare case. All its branch points must be real by maximality. Consequently \(P\) has only real roots. A nonreal pair would be simple, and both roots would have to satisfy \(B^2+u^2 L=0\), forcing this identity and giving a square.

The real circle carrying all marks projects to a closed interval. This interval contains the whole ordinary segment from the first to the last root of \(T\). For odd degree this follows because infinity is a branch endpoint. In the even case the leftmost root \(p_1\) of \(P\) is simple, strictly before the first root of \(T\), and is a branch endpoint whenever reached. Indeed \(T=P-u^2\) having three real roots forces the local maximum of \(P\) to be strictly positive. Thus in neither case can the interval bypass any part of that segment via infinity. The cubics have common critical points \(Y_-<Y_+\), a maximum and minimum. In particular the minimum \(Y_+\) is strictly between the second and third roots of \(T\), and \(P(Y_+)\le0\).

If \(P(Y_+)<0\), its second and third roots are simple, strictly inside the segment. Neither can be a branch endpoint there. This requires \(B^2+u^2L=0\) at both, again impossible. If \(P(Y_+)=0\), \(H\) has a zero of order at least two strictly inside. It cannot have odd order, so both real preimages occur on the marked circle. At this value \(T\ne0\), hence there is a finite singularity joining those two branches. Attach its smoothing first. The two marks with base values on opposite sides of \(Y_+\) lie on different resulting circles, contradicting the connected remaining exterior.

If \(H\) is a square then \(L\) is a nonzero constant and \(B^2+u^2L=0\). Indeed the odd multiplicity of at least one root of \(P\) forces the latter identity. The two graphs
\[
                   Z=-B/u,\qquad Z=B(P+u^2)/(u T)
\]
both reach the connected exterior at infinity. They meet exactly over the roots of \(P\). All contacts are real, since adding a nonreal contact smoothing and its conjugate to the already connected union through the exterior would add genus without real circles. Now take just the second graph first and attach the first by the contact smoothings. Already their attachment through each distinct root splits the intervals in the sense of the projection budget. In detail the first marked seam merges, the others must split, so the different intervals between successive roots of \(P\) on the second graph now belong to distinct circles. But the first root of \(T\) lies strictly between the first root of \(P\) and its next distinct root by the same cubic order. This separates that mark from infinity, impossible. This concludes the claim.

## Three roots coalesce

I next claim \(T=Y^3\), hence \(w=c=0\). Suppose \(T=Y^3+wY+c\) has at least two distinct roots. Thus \(w<0\). At least one of \(\alpha_*,\lambda,\mu,v\) is nonzero. Otherwise \(p=w,\ Q=c+\beta_* X^3-d^2 X^4\). Both quartics \(Q=\pm2(-w/3)^{3/2}\) would have all roots real by assertion 2. But at least one misses \(X=0\), and has at most two real roots with multiplicity by the derivative.

Choose
\[
 h=\max\{s^4,\sqrt{|a_j|/s^6}, |b_j|/s^9,\sqrt{|u_j|/s^2}\},\qquad X=hZ.
\]
It tends to zero since \(u_j=o(s^6)\). Use the same division of entries by \(h^2,h,1\). The limit is
\[
    K=(Z^2+L)T-D^2,\quad
 L=A_0+U_0 Y+\rho^2(\lambda Y^2+\alpha_*Y^3),\qquad
 D=B+\rho(v Y+\mu Y^2),
\]
where \(\rho=\lim s^4/h\), \(U_0=\lim u_j/(s^2h^2)\), and \(A_0,B\) are defined with the new \(h\). In particular \(L,D\) do not both vanish identically by the preceding observation.

### A nonvanishing numerator

Suppose \(H=D^2-TL\ne0\). The primitive part is \(Z^2=H/T\), with either one irreducible component or two graphs. Over each root of \(T\) form a group containing the preimages on the normalized primitive part. Over infinity form a further group. Each group attaches by one connected piece to the same exterior, which includes the truncated \(C_*\) and the outer quartic. The pieces can be taken disjoint from one another. Here are details.

At infinity the two-sheet winding is \(\deg H-3\le3\). The outer tube and transverse contact connect the two sheets up to the quartic boundary. Otherwise the two separated graphs would have difference winding two there, since their contact winding is minus one and the sum must be one. This would require squared winding four. Keep the transferred outer quartic outside this group.

At a simple root the collar to \(C_*\) has degree one, including the simple vertical line with its finite contact smoothings if \(D\) vanishes there. At a double root \(r\) the collar connects both sheets as in “One double root” of 08-pure. Indeed on \(Mh\le|X|\le\delta\) division by \(X^2\) still gives a small perturbation of \(T\) in bounded \(Y\), since the constant terms in the first and mixed entries as polynomials in \(X\) are \(O(h^2),O(h)\), the linear coefficient in the first is \(O(s^8)=o(h)\), and that of the mixed entry is \(o(1)\). At the outer cut the discriminant of the pair has positive winding by separability of \(C_*\). At the inner cut if \(D(r)\ne0\) there are two \(Y\)-graphs approaching \(r\) at order \(1/Z\), so winding minus two and the annulus has branching. Otherwise the line \(Y=r\) is doubled. Its punctured tube and contact disks connect to the collar by the proof in 08-pure with shear \(X+\kappa h(Y-r)\). Specifically every contact piece reaches a line sheet by cross winding, and disconnectedness would force separate graphs whose difference has negative winding at every finite primitive contact and hence at the inner cut. This contradicts the positive outer winding. All preimages of \(r\) attach in either case.

If the primitive cover is connected, all group marks must be real and on one circle. If that circle projects to an interval, the group at infinity either is at an endpoint or has two points over an interior value. In the latter case attach its piece first. The two points split the circle, so all other groups are on the same side in interval order, since they remain connected through \(C_*\). This one-sided conclusion also holds in the endpoint case. Thus the nearest root on that side is interior, and attaching its piece first instead separates infinity from the other root marks, impossible. For an unbranched real circle covering the full base twice, the two preimages of infinity separate those of any other root already, giving the same contradiction.

If there are two conjugate graphs, attaching both to the connected exterior with the groups included costs positive genus and adds no real points, impossible by maximality. Each graph has one mark per group. For two real graphs first join them using the infinity group alone. The remaining root marks must all be on one circle through the two graphs, since their groups still join through \(C_*\). Each root group has one mark on each graph. Choose two root groups, and traverse the arc belonging to the first graph from the infinity attachment. Attach the first of these two groups encountered. Its attachment splits the circle. To see the contradiction, the remaining exterior touches the infinity group as well as both marks of the second group. Its attachment through the infinity group is a single mark at the quartic boundary. Choose the starting graph arc direction so this latter mark precedes the arc, on the connecting segment of the infinity group. Then the first encountered mark separates it from the next one upon splitting. This proves the claim for \(H\ne0\).

### The cancellation

If \(D^2=TL\) then \(T\) has a double root \(r\ne0\) and a simple root \(-2r\). Necessarily
\[
            D=\rho\mu(Y-r)(Y+2r),\qquad
            \rho\mu\ne0,\quad v=\mu r,\quad \lambda=\alpha_*=0 .
\]
In particular \(C_*\) is smooth at the two points over zero, since its \(X\) derivative at the double root is \(3\mu r\ne0\). Its projection discriminant has a simple zero there.

In the transferred cusp curve retain the three sheets over a large fixed \(X\)-disk minus a small fixed disk about zero. They are selected by a fixed large \(Y\)-circle and converge as analytic cubic coefficients by contour integration. Use generic smoothings at each stage, with simple projection folds. This may be arranged by arbitrary small generic sextic perturbations, since prescribing a triple root at a point or two double roots on a fiber imposes respectively three or four independent conditions before varying positions. Over the small inner disk cap with the \(C_*\) projection (one simple fold), and at infinity with its single index-three end. The covers on collars identify equivariantly by continuation of the distinct sheets. They are connected by the monodromy at infinity.

The two inner marks and infinity still lie on one circle after capping. Indeed the complementary connector of the surviving primitive quartic argument is unchanged, and one now retains the finite singularity smoothings away from zero in the projected piece. There are eight finite simple branch points counting the inner cap and complex points, by discriminant degree and compact convergence. Thus the capped genus is three. Each of the three unmarked circles needs two real folds. On the marked circle the inner fiber has a simple fold and another real point, hence requires two more folds by Rolle as before. All eight folds are real.

Write \(p_j,Q_j\) for the transferred depressed cubic coefficients on the annulus, using \(p,Q\) on the inner cap. All folds have \(p_j<0\), and this remains true between the extreme folds, since \(p\) is affine with nonzero slope, strictly negative on the small disk and \(p_j'\) converges to \(p'\) on either real segment. Label a fold by the sign of \(Q_j\), determining which adjacent pair coalesces. The label is unchanged across a one-real-root interval since \(p_j<0\) there. There are four three-real-root intervals. At least three have matching endpoint labels, one for each unmarked circle. Indeed the two folds of each such circle give its two extrema. Between them its two distinct points coexist with a third from the marked circle, which covers the whole real line by the odd pole at infinity. Hence this is an entire three-root interval and the pair closes without meeting the remaining strand.

Thus at least six of the seven consecutive finite gaps have matching labels. Each consumes a zero of \(2p_j Q_j'-3p_j'Q_j\), by differentiating \(-4p_j^3-27Q_j^2\) at its alternating folds. No sign jump occurs at the cuts adjoining the inner cap, since \(2pQ'-3p'Q\) is nonzero at the simple fold over zero and throughout a sufficiently small disk. Hence the six zeros must occur in the annulus. But the limiting polynomial has degree four and nonzero leading coefficient, contradicting compact convergence with multiplicities. This excludes cancellation and proves \(T=Y^3\).

## A bound on the transverse rates

Write \(\bar a=a_j/s^6,\bar b=b_j/s^9,\bar u=u_j/s^6\), all tending to zero. If \(\alpha_*\ne0\), then
\[
                   \bar a=O(s^8),\qquad
                   \bar b=O(s^4),\qquad \bar u=O(s^4).
\]
Indeed put
\[
 R=\max\{1,(|\bar a|/s^8)^{1/3},(|\bar b|/s^4)^{1/3},
                              (|\bar u|/s^4)^{1/2}\}.
\]
Suppose \(R\to\infty\). In the tube take \(Y=Rz,\ X=s^4R^{3/2}Z\). The physical height scale \(s^4R\to0\), and \(s^4R^{3/2}=o(1)\) by the bounds on the coefficients. Dividing the three cusp entries by \(s^8R^3,s^4R^3,R^3\) gives a limiting equation
\[
            (Z^2+\alpha_* z^3+U z+A)z^3-B^2=0,
\]
where \(U,A,B\) are limits of \(\bar u/(s^4R^2),\bar a/(s^8R^3),\bar b/(s^4R^3)\), at least one nonzero. For instance the \(X Y^2\) term of the first entry divided by its scale is \(O(s^4\sqrt R)\), and the cubic \(d_j X^3\) in the mixed entry costs \(O(s^8 R^{3/2})\). The two roots on compact annuli in \(z\) are the tube sheets by their sizes and the count in the cusp collar.

Take just the double cover between small and large fixed \(|z|\) cuts. The outer winding is three. The inner winding is minus three if \(B\ne0\), zero if \(B=0,A\ne0\), one otherwise. In every case all its ends reach one connected exterior. Indeed odd winding gives a single seam. In the zero-winding case, carry both sheets inward to the \(X=0\) contact with \(C_*\) using the tube and the fixed contact disk of the surviving primitive quartic argument. Disconnection of that enlarged inward piece would imply negative winding for the difference around the disk and thus also at the inner cut, impossible. The outward connection is through the transverse contact and the graph attached to \(C_*\) at the cusp.

Cap the two base disks as in the first transition argument. There is a branch at infinity. All branch points must be real and all inner and outer marks lie on a single circle. If \(B\ne0\), the inward sheets are real on the positive side only. The same argument as for \(H\) in that transition forces every zero of \(B^2-z^3(\alpha_*z^3+Uz+A)\) strictly negative, impossible. For \(B=0\) and \(A\ne0\) there are two marks at zero and the interval to the marked infinity point is free of branches. Thus the three roots of \(\alpha_*z^3+Uz+A\) must all be real of the same strict sign, impossible. For \(A=B=0\) the other two roots of \(\alpha_*z^2+U\) are either nonreal or have opposite signs, neither permitting a maximal cover with the zero and infinity marks together. Here the root assertions count multiplicities, by convergence of the squared differences and the argument principle on small contours. This proves the bound.

## Excluding \(v\ne0\)

First if \(v\ne0\), necessarily \(\alpha_*\ne0\). To prove this suppose \(\alpha_*=0\). If also \(\mu=0\), the primitive quartic has the form \(Y^3=-Q(X)\) with \(Q\) of degree four and a simple zero at zero. Its real normalization is a single circle, since each real fiber has exactly one real point on the normalization, even at a multiple root (a cubic-power root yields two further nonreal branches). Thus its genus must be zero. Its total ramification budget is four, spent over infinity and zero. The remaining roots of \(Q\) must therefore form a triple root, necessarily real. This ordinary triple point has one real and two nonreal branch marks, contradicting the seam criterion upon attaching its local smoothing.

If \(\mu\ne0\), use the transferred trigonal annulus as for cancellation, retaining the simple analytic branch over the origin, now totally ramified of index three for projection to \(X\). Indeed \(C_{*,X}(0,0)=v\ne0\), and \(Y^3\) is its restriction to \(X=0\). The inner cap has discriminant order two. The six remaining simple folds are again all real and consumed in pairs by three unmarked circles by the same genus and marking argument. Here \(p=2\mu X\), so the folds can occur only on one side of zero, and \(p_j\) is negative throughout their span. All five intervening label pairs must agree, since every three-root interval is a whole circle off the marked component. This requires five Wronskian zeros on the annulus, again impossible by degree four.

We may now assume \(\alpha_*\ne0\), so the transverse bounds hold. Put \(t=s^8\). Using current scaled coefficients \(U=\bar u/s^4,\ A_0=\bar a/s^8,\ B_0=\bar b/s^4,\ \widehat v=v_j/s^9,\ \widehat w=w_j/s^8,\ \widehat c=c_j/s^{12}\), the cusp entries on a fixed small box have form
\[
\begin{split}
 A&=(1+O(s^3))X^2+t(A_0+UY+O(Y^2)),\\
 B&=d_j X^3+\sqrt t(B_0+\widehat vY+O(Y^2+|X|)),\\
 C&=Y^3+\widehat wY+\widehat c+\widehat vX+O(X^2+|XY|).
\end{split}
\]
Here \(\widehat w,\widehat c\to0\). The triple contact calculation of [08-pure](08-pure.md) under “The unrestricted linear term” applies, with the following checks of the changed terms. Write
\[
 h=\max\{\sqrt{|\widehat w|},|\widehat c|^{1/3},
                    (t B_0^2)^{1/9},t^{1/7}\},\qquad X=h^3\xi,\ Y=h\eta .
\]
After division by \(h^9\) the term \(d_j X^3/h^{9/2}\) within the square is \(O(h^{9/2}|\xi|^3)\). Thus the limit is precisely \(\xi^2(p(\eta)+v\xi)-q(\eta)^2\) with \(p\) depressed monic cubic and \(q\) affine. For nonzero \(q\) the cited trigonal obstruction requires no exterior hypotheses. Otherwise \(p\ne\eta^3\), and the finer scale
\[
 E=\max(|B_0|,h),\qquad \ell=\sqrt t E/h^{9/2}\to0,\qquad \xi=\ell Z
\]
gives the cited double cover since the extra term in the square then costs only \(O(h^{9/2}\ell^2)\) after normalization.

In the collar \(Mh\le|Y|\le\delta\) the residual graph \(X\sim-Y^3/v\) costs an extra \(O(|Y|^9)\) inside the square before division of the determinant by \(Y^9\), hence persists. The small graphs along the imaginary ray still satisfy \(X\sim\pm\sqrt t(B_0+\widehat vY)/\sqrt{Y^3}\), since there \(|X|/|Y|^3\) is bounded and \(X^3/(X\sqrt{Y^3})\) uniformly small. On the contact annuli the same extra term is \(O(h^{9/2}|\xi|^3)\) in the first normalized square and hence negligible also after division by \(\xi^2\) outside \(|\xi|=M\ell\). At \(|Y|=\delta\) the small arms reach the strip at \(X=\sqrt t Z\), whose primitive part satisfies
\[
 Z^2=(B_0+vY+\mu Y^2)^2/Y^3-(A_0+U Y+\lambda Y^2+\alpha_*Y^3)
\]
using limits. This cover is connected and attaches to the outer tube by odd winding at infinity. The residual graph reaches the irreducible \(C_*\), joining the same exterior by the cusp. Thus the marked separation contradiction in 08-pure applies unchanged. This proves \(v=0\).

**First reduction.** For \(d\ne0\) the current first-scale conditions are
\(a=b=u=v=w=c=0\). One of \(\alpha_*,\beta_*,\lambda,\mu\) remains nonzero.

## Slope projection

Set \(g(z)=z^3+3\alpha_* z+\beta_*,\ L(z)=\lambda+2\mu z\). In \(z=Y/X\) the quartic now reads
\[
              -d^2 X^2+Xg(z)+L(z)=0 .
\]
If \(L=0\), the graph \(X=g(z)/d^2\) has all three root marks real, by the fiber over zero. Since the maximum in the cusp scale precludes \(g=z^3\) here, \(\alpha_*<0\).

For \(L\ne0\), all six zeros of
\[
                        D(z)=g(z)^2+4d^2 L(z)
\]
are real counting multiplicities. Indeed retain the normalized quartic plus its finite singularity smoothings except at the origin, as in the transfer above. Away from the origin and infinity this is a double cover in slope. In detail, away also from the finite zero of \(L\), the two nonzero roots over a large disk minus the removed neighborhood are selected by a contour around both roots avoiding zero. At the finite zero \(z_0\) of \(L\) the projection is regular or simply branched after completion at \(X=0\), since \(L'\ne0\). At infinity the two ends are smooth for projection, with \(X\sim g/d^2\) and \(X\sim-L/g\). The caps may use these model disks. Thus the capped cover has six simple branch points by compact convergence and the argument principle (generic smoothings as above), and genus two. It is connected by the simple branching or by persistence of monodromy of the primitive normalization. Maximality forces six real branch points since a real unbranched double cover of the real line circle has at most two circles. Passing to the limit proves the assertion.

For \(\mu=0,\lambda\ne0\), necessarily \(\lambda<0\), and both cubics \(g\pm2d\sqrt{-\lambda}\) have three real roots each. In particular \(\alpha_*<0\), each has at least one simple root, and \(g\) itself is strictly hyperbolic. For \(\mu\ne0\) reflect the first coordinate if needed to take \(\mu>0\). The sextic
\[
                   h(\xi)=g(z_0-\xi^2/(2\mu))+2d\xi,
             \qquad z_0=-\lambda/(2\mu)
\]
has only real roots as well. Indeed a root gives \(D(z)=0\), and conversely \(\xi=-g(z)/(2d)\). Its second derivative is an even real-rooted quartic with negative leading coefficient. Its value at zero must be strictly negative, since equality gives a multiple root of \(h''\) and hence a root of \(h'\) by interlacing, whereas \(h'(0)=2d\). Its quadratic coefficient is strictly positive. Thus \(z_0>0,\ g'(z_0)>0\). In fact \(\alpha_*<0\): the quartic \(h''\) has two positive roots counted with multiplicity, and \(h'\) has roots on both half-lines by interlacing around these roots. Thus \(g'\) is negative somewhere, since \(h'=2d-\xi g'(z)/\mu\) and \(d\ne0\). Consequently \(\alpha_*<0,\ z_0>\sqrt{-\alpha_*}\).

## Returning to the transverse argument

This section gives a candidate transfer back to [08-pure](08-pure.md) and its sequels. To avoid confusion replace the original cusp parameter \(s\) by \(\sigma\), keeping \(t=\sigma^8\). At cusp scale the entries are exactly
\[
 \begin{split}
 A&=X^2(1+3d_j\sqrt t\,Y+e_j t^{3/8}X)+tA_1,\\
 B&=d_j X^3+\sqrt t B_1,\qquad C=C_1.
 \end{split}                                                     \tag{1}
\]
Here \(A_1,B_1,C_1\) have exactly the form of 08-pure at its first scale with pure cubic included, using the homogeneous quintic
\[
 Y^5/20+\alpha'_j X^2 Y^3/2+\beta'_j X^3Y^2/2,\qquad
             \alpha'_j=\alpha_j/\sigma^2,\quad \beta'_j=\beta_j/\sigma^3.
\]
The new lower parameters are
\[
 \lambda_j/\sigma^6,\ \mu_j/\sigma^5,\ \bar u/\sigma^4,\ v_j/\sigma^9,\
 w_j/\sigma^8,\ \bar a/\sigma^8,\ \bar b/\sigma^4,\ c_j/\sigma^{12}.
\]
Reuse \(\lambda,\mu,u,v,w,a,b,c\) for their limits. They are bounded by the transverse rate result, since \(\alpha_*<0\), and \(v=w=c=0\). The other comparisons are made at small \(X,Y\). In (1) the effective residual away from \(X=0\) is \(C_*=C_1|_{\rm lim}-d^2X^4\).

### Outside the small central cut

At large \(Y\) in the strip \(X=\sqrt t Z\), the separation squared of the two \(Z\) roots has leading term \(-4\alpha_*Y^3\), unchanged by (1). The entire side toward the outer quartic between this mark and the cusp mark of the surviving primitive has capped genus zero and preserves signs as follows. Use the outer chart \(y=1\) with coordinates \(x/y,w=1/y\), projecting the tube to \(w+\kappa x/y\) with a fixed generic small shear. The fixed crossing with the quartic is transverse. The squared difference of the line sheets has winding minus one at its large outer circle: winding three in \(y\) is reduced by two by the normal-coordinate division, then reversed. For precision this winding may be taken at the matching large fixed \(Y\) cut. Shearing there costs \(o(1)\) in the rescaled base and the limiting two sheets on that cut are simple.

The two-sheet count holds even in \(|x/y|\le\eta\) on \(M\sigma^4\le|y|\le\delta\) for fixed small \(\eta\). Indeed on \(|x|=\eta|y|\), \(A/x^2\) and \(C/y^3\) in physical coordinates are close to one by the scale bounds, and \(B^2/(x^2y^3)\) is small. For example the \(d_j x^3\) contribution to \(B/(x\sqrt{y^3})\) costs \(O(\eta^2\sqrt{|y|})\), the \(\mu_j y^2\) term \(O(\sigma^5/(\eta\sqrt{|y|}))\), and the \(b_j\) term \(O(\sigma^{13}/(\eta |y|^{5/2}))\). This comparison also works in the sheared projection.

If the squared winding at the crossing cut is \(l\), the annular projection has \(-1-l\) branch orders and the three-sheet disk \(l+4\) by the two transverse differences against the regular branch. Thus the Euler characteristic is \(1+l+3-(l+4)=0\), with two boundary circles. The real arms go through from the positive \(w\) end to the two graph sides by maximality and the remaining exterior connection. They preserve the sign of \(x/y\) between these cuts by planar order in the real rectangle, as in the last section of [09-outer](09-outer.md). In fact the two graph arms leave through opposite sides \(x/y=\pm\eta\), and the only other exits are two on the large positive end of the sheared base. The rational quartic graph continues each side to the corresponding sign at the outer cusp, since it is parameterized by \(x/y\) and has only that crossing and that cusp. Thus the strip infinity mark attaches through this cylinder to the \(X\)-large end of the primitive quartic with the same sign of \(X\).

For \(L\ne0\), the slope cover supplies the entire genus two of the old union of \(O,R\) in 08-center. Its two infinity marks cohabit the real normalization circle with the remaining mark over \(z_0\) when \(\mu>0\). The same holds after filling its singularities away from \(X=0\). Indeed the primitive projection budget still forces these marks together. On the capped slope cover the interval through infinity has two ends beyond the six branch points in the linear order. With \(\mu>0\) all branch values are \(\le z_0\). In particular the arc starting on the large sheet at negative infinite slope first joins the small sheet on that same side, before meeting the mark over \(z_0\). To see that the opposite half, at positive infinite slope, contains this last mark, note that \(D(z)>0\) on \(z>z_0\), while \(z_0\) is either regular or a simple branch. Moreover \(X\) keeps its sign off the marks. The small sheet for large negative slope has \(X<0,Y>0\), and the large sheet has \(X<0\) there as well. The two remaining arms on the large and small positive-slope sides join opposite arms of the \(z_0\) mark. Thus the exact pairing used in 08-center and 08-limit follows, including the positive-\(X\) end matching to the finite-slope arm. With \(\mu=0\) the same argument gives the paired signs of 08-wide since \(X\sim-\lambda/g\) on the small sheet.

The two additional unmarked circles in the \(\mu=0,\lambda\ne0\) case have their negative side connected to the central negative sector used in [09-balanced](09-balanced.md). Indeed here \(D=g^2-4d^2|\lambda|\) and each finite interval with \(D>0\) gives a pair of roots of the same sign. On the nearer root the radial segment toward zero has strictly negative determinant off its start. At a collapsed interval the double zero is an ordinary solitary point, since \(g\) has simple critical points. The small circle produced there by maximality has negative exterior, with the same path through a fixed cut on its inward side. The subsequent paths of 09-balanced apply on a sufficiently small fixed \(X\)-cut since the extra term \(-d^2X^4\) in the residual has favorable sign.

### Recovering the first-scale vanishings

The proof from “The constant mixed entry” through the end of 08-pure now applies to give \(b=a=0\). The strip comparison uses bounded \(Z=X/\sqrt t\); the new terms cost \(O(t)\) in \(B/\sqrt t\) and \(o(1)\) in \(A/t\). For the three-sheet annulus near \(Y=0\) the residual limit \(C_*\) has simple roots at a small generic nonzero \(X\) by irreducibility. All its ends reach the same connected normalization, and the strip attaches through the outer tube. If \(L=0\) one can also use this fact directly. At \(a\ne0\) the strip sign test in 08-pure forces \(\lambda\ne0\), impossible then. In the case \(L=0,\ u\ne0\) the same two-mark test with \(Z^2=-Y(\alpha_*Y^2+u)\) gives a contradiction. More explicitly the inner mark reaches the primitive piece by the three-sheet collar and vertical tube. Alternatively use a small generic sheared height cut through the origin as in 08-zero. The two strip roots there exchange and their squared difference winds once, and the other three sheets are regular on a fixed small cut since \(C_*\) is reduced. A separated component would give positive cross winding, since different slope branches have first-order differences and even a repeated tangent pair has positive squared winding. The two roots away from zero would have to be real of the same sign.

Here are the error checks for those uses and the subsequent central comparisons. In any small-box scaling with bounds \(|X|\lesssim H,\ |Y|\lesssim K\), dividing entries by \(A_*,\sqrt{A_*C_*'},C_*'\) with \(A_*\gtrsim H^2,\ C_*'\gtrsim K^3\), (1) adds errors at most
\[
          O(\sqrt t K+t^{3/8}H),\qquad
          O(H^2/K^{3/2}),\qquad 0 .
\]
These hold as analytic estimates on the rescaled boxes and on fixed slightly larger boxes. In particular they vanish for \(H=O(K)\) and shrinking \(K\). On strips with \(Z=X/\sqrt t\) bounded the mixed error is more directly \(O(t |Z|^3)\) in \(B/\sqrt t\).

### If the quartic has no linear slope term

Here take \(L\equiv0\). All eight lower parameters of (1) tend to zero. Define \(h\) by the maximum of 08-pure, including the pure cubic, applied to those eight parameters. It is positive by smoothness (otherwise the origin itself has zero matrix). Substitute \(X=hX',Y=hY'\), dividing the entries by \(h^2,h^{5/2},h^3\). Equation (1) retains its exact shape, replacing
\[
 t\mapsto th,\qquad d_j\mapsto d_j\sqrt h,\qquad e_j\mapsto e_jh^{5/8}.
\]
The new lower parameters now have maximum one in the same convention. This identity also allows bounded constant normalizations of the parameters when \(L\ne0\).

At fixed cuts in the old chart use the outer graph \(X=g(z)/d^2\). The end at infinity attaches through the genus-zero tube just described, with the signs used by 08-pure. On the intermediate collar \(Mh\le |Y|\le\delta\) the two strip roots are simple in \(X=\sqrt t\,Y^{3/2}Z\) since after division by \(tY^6\) the determinant is close to \(Z^2+\alpha_*\) for large \(M\), small \(\delta\). On the slope collar \(Mh\le|X|\le\delta\), write \(Y=zX\) and divide by \(X^5\). The equation is close to \(g(z)\) on compact sets. At a doubled root the outer end has simple ramification, because the limiting equation there is \(g(z)-d^2 X=0\), with nonzero \(X\)-derivative. Thus the doubled-root proof of [09-outer](09-outer.md) with nonzero mixed coefficient applies, using \(-d^2\) for the coefficient of \(X\) at this crossing. There is no triple root since \(\alpha_*<0\).

This gives all the outer inputs of the transverse argument in the rescaled coordinates. At fixed nonzero \(X'\) the correction \(-d_j^2 hX'^4\) in the residual has disappeared. At its simple slopes the sign of \(X\) on the old outer graph is the sign of \(g\). All the first-scale reductions of 08-pure thus apply, with the adjustments of 09-outer for doubled slopes. In particular the exterior connections in those proofs are unchanged. If the new \(L\) is still identically zero, \(u\ne0\) by the maximum condition and the two-mark contradiction above applies. In the remaining arguments use the new \(t,d_j,e_j\), dropping the primes. Thus \(d_j\to0\) is allowed now.

### Central scales

All the central fixed-box limits in [08-center](08-center.md), [08-zero](08-zero.md), [08-wide](08-wide.md), [09-center](09-center.md), [08-limit](08-limit.md) and [09-balanced](09-balanced.md) are unchanged. The following gives more detail on the uniformity of this assertion.

* In the wider comparisons with \(X=\rho^2 x,\ Y=\rho y,\ \epsilon=t/\rho^3\), divide by \(\rho^4,\rho^{7/2},\rho^3\) respectively. The extra first diagonal and mixed terms in (1) retain exactly their form with \(t,d_j,e_j\) replaced by \(\epsilon,d_j\rho^{5/2},e_j\rho^{25/8}\). In the second scale of 08-wide write \(\rho\) for the quantity called \(d\) there. With \(X=\rho^{3/2}x,\ Y=\rho y,\ \epsilon=t/\rho\), divide all entries by \(\rho^3\). The replacements are \(\epsilon,d_j\rho^{3/2},e_j\rho^{15/8}\). This includes the bounded regime \(\rho=t\) of 09-balanced. The surgery in [08-K](08-K.md) is on fixed finite boxes and a fixed annulus, so needs only convergence there.
* With \(t=s^3,\ X=s^2x,\ Y=sy\) the extra terms in the first entry are \(3d_j s^{5/2}x^2y+e_j s^{25/8}x^3\), in the second \(d_j s^{5/2}x^3\). Here and below a bounded translation of \(y\) may be made afterward. For bounded \(x\) the extra terms in \(z^6F_s(x,1/z)\) begin at \(O(s^{5/2}z^2)\), so do not affect the root removed in 08-limit or the estimates on its quotient. In \(z^5F_s(U/z,1/z)\) on bounded \(U\)-sets the errors are \(O(s^{5/2}/|z|)\) at small \(z\), hence \(o(s)\) for \(|z|\gtrsim s\). This suffices also on the higher pole annuli. The negative determinant is denoted by \(F_s\).
* In the matching strips \(X=\sqrt t\,Y h'\), \(Y\) bounded and \(h'\) bounded, the extra mixed term in \(B/\sqrt t\) is \(O(tY^3)\), and the new first entry divided by \(t\) differs by \(O(\sqrt t |Y|^3)\). In particular division by the extra power of \(Y\) in 08-limit is harmless. In its intervening parabola \(X=\sqrt{t\delta Y}\,h'\), \(Ns/\delta\le|Y|\le c\delta,\ \delta\gg\sqrt s\), the mixed correction relative to the scale \(\sqrt{t\delta Y^4}\) of \(B\) is \(O(t\delta/\sqrt{|Y|})\), tending uniformly to zero. The first diagonal correction relative to \(t\delta Y\) is uniformly small there too.

### Directional estimates

Use only the direct tests on the actual sequence, with arbitrarily small generic perturbation. The change to the cubic coefficients on bounded central direction sets is \(O(s^{5/2})\), including any fixed number of derivatives. Thus the octic, degree-twelve invariant and Wronskian change by that order by polynomiality. In 08-zero the smallest retained octic scale is \(m^4\), with \(s=O(m^3)\). Thus one can make the shear used to estimate the octic on the auxiliary cubic with the extra terms omitted, then compare the invariant itself. This also works at the second scale of 08-wide. For the Wronskian at the reciprocal crossover \(1/T=\sqrt s\,z\) in 09-center the error is \(o(s^{5/2})\), since at the limiting reciprocal cubic \(x^2w\) both invariants and their differentials vanish. For instance an invariant monomial in the coefficients must have the same total exponent in all three variables by diagonal determinant-one substitutions, impossible with all but one factor from \(x^2w\) in either degree four or six.

At reciprocal \(1/T=sz\) take \(X=\sqrt t\,Z\) in (1). After the strip divisions the new \(Z^2 Y\) coefficient is \(O(s^{3/2})\), the new \(Z^3\) coefficient \(O(s^{21/8})+O(s^3)\). Thus the projective shears of 09-center in the case \(u=0\) have these respective orders instead. The \(Z^2w\) coefficient is \(1+O(s^{3/2})\), the coefficients linear in \(Z\) are still \(O(s^{3/2})\). In particular in the projected quartic \(A=O(s^3)\), and \(E\) has the stated expansion there with error now \(O(s^{5/2})\), including direction derivatives, still \(o(s^2)\). This verifies the switch calculation. At the smaller reciprocal scale in 08-wide one uses the initial strip itself, so the two transverse saddles seen there are unchanged.

One correction survives in the small-direction saddle calculation. Write \(d\) again for the limit in (1) after any normalizations.

* For \(\mu=1\), the limit in the chart \(x=1,y=sz,w=s^2V,T=\sqrt s\,\xi\) of 09-center becomes
\[
        (2z+\lambda+\xi^2)V+g(z)+2d\xi .
\]
Indeed the mixed correction contributes precisely \(2d\xi\), and the first correction vanishes after multiplying by \(T^2\) and dividing by \(s^3\). If \(d\ne0\) the critical value \(h(\xi)\) above has a sign-changing root. Otherwise with all roots real it would be a scalar times a cubic square, whose missing quintic and cubic terms would force the linear coefficient to vanish. Thus the nondegenerate spatial saddle supplies a real saddle direction by continuation and the intermediate value theorem. The required inequality \(z_0>\sqrt{-\alpha_*}\) was obtained from the slope projection. For \(d=0\) use the original saddle argument, including the doubled-root variant of 09-outer.
* For \(\lambda=-1,\ \mu\to0\) at the scale of 08-zero, use its \(T=\sqrt{s(-\lambda_t+m\tau)}\). The limiting critical value is now \(g(-\tau/2)+2d\), still with a simple real zero. The same change holds in 08-wide, since the extra factor \(\rho^{3/2}\) in the mixed coefficient cancels the corresponding factor in the divisor \(s^3\rho^{3/2}\). In that chart the new first terms contribute \(O(s^{3/2}\sqrt\rho+s^{9/8}\rho^{3/8})\).
* In the balanced chart of 09-balanced, put \(x=1,\ y=\sqrt t\,z,\ w=tV,\ T=\pm1+\sqrt t\,\xi\). Dividing by \(t^{3/2}\) adds \(\pm2d\) to the limiting cubic. Thus the limiting node tests use \(g(z)\pm2d\), again real-rooted with a simple root. For \(m\ne\pm2\) the cluster lemma of 09-outer supplies all three saddles even if the other two roots coincide. The cases \(m=\pm2\) use the central projection argument in 08-K without this claim.

Subject to the cited central arguments, these comparisons give a candidate exclusion of eleven in the \(d\ne0,\ \alpha=\beta=0\) degeneration. In the balanced case the final step for general nonzero linear coefficient is [08-ray](08-ray.md). No conclusion about a pure fifth term with \(\alpha=\beta=d=0\) is intended here.
