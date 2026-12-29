# One double quartic factor · 29 December 2026 UTC

[2001-1](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate extension for repeated quartics.** Consider limiting potentials \(A+G\), where
\[
 A=(x^4+2\sigma x^2 y^2)/4,\quad \sigma=\pm1,
\]
and \(G\) is a binary quintic with nonzero \(y^5\) coefficient. These quartics have just one repeated factor and two other distinct linear factors over the complex numbers. For **either sign**, in a whole coefficient neighborhood there are at most **nine projective components**, hence at most nine compact affine components and twelve affine components in total by the earlier normalization argument. For the plus sign write
\[
 Q= D^2A=\begin{pmatrix}3x^2+y^2&2xy\\2xy&x^2\end{pmatrix},\quad N=D^2G,
 \qquad \det(Q+rN)=h+rL+r^2 H_G .
\]
No simplicity or nonvanishing is required of the mixed term at the simple tangent directions.

## The two cuts

Use the smooth complex perturbation by cubic entries of [09-neighborhood](09-neighborhood.md) if there are ten components. The tangent cone at zero of the limiting determinant is
\[
                     3x^2(\sigma x^2-y^2).
\]
The mixed term of degree five at \((0,1)\) is nonzero. Thus the four roots of a generic transverse projection near zero consist of two simple branches and a cuspidal pair, as in [09-cusps](09-cusps.md). In detail, with \(y\) as base the simple roots are \(x\sim\pm y/\sqrt\sigma\); for the cusp substitute \(y=s^2,x=s^3 v\). The equation divided by \(s^{10}\) has a limiting quadratic in \(v\) with two distinct nonzero roots. Hence the discriminant winding is \(10+3=13\), and there are three boundary circles. The projection disk piece is connected by the positive cross-difference windings of every possible partition, as in 09-cusps. Its Euler characteristic is \(4-13=-9\), giving capped genus four.

The exterior is connected too. The limiting sextic is reduced. Repeated factors through zero are impossible from the simple local branches. A repeated factor away from zero could only be a double line by the multiplicity four at zero, and would then leave a homogeneous quartic factor, inconsistent with the cusp. Any two distinct components meeting at zero have local intersection equal to the product of their multiplicities there, since their tangent directions are distinct. By Bézout any component whose degree exceeds its multiplicity meets every other component away from zero. There must be such a component since \(6>4\). Smooth connected pieces of the component normalizations away from all singularities persist, and the smoothing at each other isolated singularity connects its branches. Indeed use a local finite projection with disjoint roots on a small base circle. If a perturbation is disconnected, a partition of its boundary circles is a partition of limiting branches. The product of cross differences then has positive winding, impossible on disjoint components. This proves the claim. The capped exterior genus is \(10-4-(3-1)=4\).

For the minus sign the two simple branches give conjugate necks. Removing both leaves the pieces joined by the cusp neck and loses two genus units without affecting the real count. This proves the first assertion. For the plus sign all three necks are real. By the gluing count in [07-last-axis](07-last-axis.md), ten requires all three marks on one real circle of each capped piece, and at most one unit of total deficit.

## A restriction on the exterior

The exterior comparison of [09-cusps](09-cusps.md) applies, using also the exceptional-fiber reduction of [09-quartic-neighborhood](09-quartic-neighborhood.md). On the blowup of zero the radial pencil has section determinant \(h\). At the doubled direction \((0,1)\) the radial derivative \(L\) is nonzero by the assumed pure fifth coefficient. At the other two marks the direction derivative is nonzero by simplicity of the zeros of \(h\). Replacing the varying normalized entries by their limits sufficiently near the section, with a smooth cutoff, realizes exactly the marked capping. Indeed the two simple branches cross the section transversely and the cusp has contact two, with each branch connecting just its own two ends. The arcs meet the outer edge of a fixed sufficiently small collar transversely, so regularity on this compact part gives the indicated matching. The exterior beyond the cutoff stays unchanged.

An entire real fiber of zeros can occur only at a simple section root. At such a root \(Q\) has rank one and nonzero trace, and the angular derivative of its null diagonal after diagonalization is nonzero. These are precisely the local hypotheses in the exceptional-fiber argument cited above. It replaces the perturbed matrix by an actual pencil on a direction neighborhood, preserving the marked real curve up to isotopy, the definite-section test and smooth convergence to the limiting pencil. In particular it allows us to remove whole fibers even if the limiting matrix vanishes somewhere on one of them. The procedure is local to these simple roots and does not encounter the cusp.

The smooth comparison curve thus has at most two points per direction with simple folds, and their local counts are bounded by the multiplicities of the decimic
\[
                           J=L^2-4hH_G .
\]
Indeed near a limiting double root solve for the unique nearby radial critical point and use its value to compute the local discriminant up to a nonzero factor. It tends smoothly to \(J\) up to a positive unit, so repeated Rolle applies. On a replaced pencil neighborhood this uses the ordinary quadratic discriminant. The decimic is nonzero at the cusp direction. With no folds there are at most two real circles. With folds each doubles an allowed interval. To have ten projective circles, the exterior needs at least four, hence at least eight real folds. Since the three marks lie on one circle, all folds lie in one gap between marked directions. The gap \(|s|<1\), \(s=y/x\), is impossible because \(Q\) is positive definite there: the odd matrix representative changes sign around a projective radial fiber, so there can be no empty fiber on that interval. Reflecting if necessary, all the folds are in \(s\ge1\), allowing limits at marked endpoints. The other side \(s<-1\) has nonempty fibers, so \(J(1,s)\ge0\) there by convergence. We conclude that \(J(1,s)\) has at least eight roots counted with multiplicity in \([1,\infty)\). No limiting roots occur at infinity.

## Angular obstruction

Use binomial coefficients to write \(20G=\sum_{k=0}^5\binom5k a_k x^{5-k}y^k\), with \(a_5>0\) after changing the sign of \(G\) if necessary, which leaves \(J\) unchanged. In directions \((1,v)\) the null equation for \(Q(1,s)\) is
\[
               s^2+3+4sv+v^2=0.
\]
Its two solutions for \(|s|>1\) are parametrized by
\[
 s=(t+1/t)/2,\qquad
 v=-(1-\sqrt3/2)t-(1+\sqrt3/2)/t
\]
at reciprocal values of \(t\). Define
\[
 P(t)=32 t^5 N(1,s)[(1,v),(1,v)]
     =32 t^5 \sum_{k=0}^5 a_k [z^k](1+sz)^3(1+vz)^2
     =\sum_{i=0}^{10} c_i t^i .
\]
The quadratic resultant identity of [07-two-scale](07-two-scale.md) gives \(P(t)P(1/t)=32^2 J(1,s)\), because the coefficient of \(v^2\) in the null equation is one. Each root of \(J\) on \(s>1\) therefore contributes its multiplicity across the two positive arguments. At \(s=1\) the substitution doubles the order, shared equally by the two factors. Thus \(P\) has at least eight positive roots counted with multiplicity. Also the product with its reversed evaluation is nonnegative on the negative ray. Direct expansion gives
\[
 c_0=(7+4\sqrt3)a_5,\quad c_{10}=(7-4\sqrt3)a_5,\quad
 c_1=(34+20\sqrt3)a_4,\quad c_9=(34-20\sqrt3)a_4 .
\]
Ten positive roots are impossible by the signs of \(c_1,c_9\), and nine are impossible by the positive product of all roots. Write
\[
 P/c_{10}=(t^2+q t+b)\prod_{i=1}^8(t-r_i),\quad r_i>0,\quad b>0 .
\]

### Two distinct negative roots

If the remaining quadratic has distinct negative roots they must be reciprocal, since every simple negative root must have a root at its reciprocal by the nonnegative product. Then \(b=1\). Put \(K=c_0/c_{10},\ w=(34+20\sqrt3)/(20\sqrt3-34),\ S=\sum 1/r_i,\ T=\sum r_i\). The identity \(c_1=-w c_9\) gives
\[
                 q=(KS+wT)/(K+w).
\]
Write \(e_j\) for the elementary symmetric functions of \(1/r_i\). For \(i=2,4,6\), Newton's inequalities yield
\[
 \frac{e_i+e_{i-2}}{e_{i-1}}
 \le \frac{9-i}{8i}S+\frac{i-1}{8(10-i)}T<q .
\]
For the second term apply the first estimate to reciprocal variables. The strict comparison follows since \(K/(K+w)>7/16\) and \(w/(K+w)>5/32\). Thus \(c_2,c_4,c_6\) are negative. But
\[
 c_2=(40+24\sqrt3)a_3+(23+12\sqrt3)a_5,
 \qquad (2\sqrt3-1)c_4+(2\sqrt3+1)c_6=\sqrt3(120a_5-144a_3),
\]
a contradiction.

### Remaining quadratic and a finite linear check

Now \(q^2\le4b\), hence \(P\ge0\) on the negative ray. Reverse the coefficients temporarily if necessary to have \(c_1\ge0\), naming the new roots and quadratic as above. Then \(0<b S\le q\) so \(qS\le4\). For \(i=4,5,6\),
\[
 \frac{e_{i-1}}{e_{i-2}}\le \frac{10-i}{8(i-1)}S\le S/4,
 \qquad e_{i-2}-q e_{i-1}+b e_i>0 .
\]
Consequently
\[
                   c_0,c_4,-c_5,c_6>0
\]
also in the **original** order. The following exact sign check uses only these four strict inequalities and \(P(-1),P(-1/2),P(-2)\ge0\).

Run `python3 work/2001-1/experiments/07-angles.py` from the root. For each \(a=1,1.01,\ldots,1.10\) it verifies that either the coefficient variations of \(P\) are below eight or the sum of variations for
\[
        (1+z)^{10}P(az/(1+z)),\qquad P(a(1+z))
\]
is below eight. One of the eleven knots avoids the degree-ten roots, so Descartes' rule bounds the positive roots with multiplicities by seven, the final contradiction.

Here are details of the exhaustive certificate. The polynomial coefficients and all evaluations are linear forms in six variables over \(\mathbb Q(\sqrt3)\). The first six inequalities in the indicated order are independent by the checked determinant. Their closed half-spaces bound a pointed cone whose extreme rays are the columns of the inverse, scaled by the positive absolute determinant. Each ray is stored by its evaluations on the seven tested forms and all three coefficient lists. Clip by the seventh inequality and subdivide on any coefficient having both signs on the current rays. In a half-space keep the old nonnegative rays and include new rays on the cutting plane from opposite-sign adjacent pairs. To see sufficiency, take a compact cross-section by fixing the sum of the first six forms to one. Each new vertex lies on an old edge, since an interior point of a face of dimension at least two would still lie on a segment after cutting by one plane. Two vertices form an edge exactly when no third vertex satisfies all the active equalities common to the pair. Indeed these equalities define their smallest face. The code tests this by masks of vanishing constraints. Ray rescalings use the conjugate of a nonzero entry with sign chosen to keep the multiplier positive, followed by a positive integer common divisor. All signs are exact by squaring opposite-sign terms.

Discard a cone if any strict inequality is impossible. For each list, the two-state recursion bounds variations by allowing each nonzero sign attained on its rays independently. A forced zero is omitted. An optional zero cannot increase the optimum since inserting a sign into a shorter list never decreases variation. Discard whenever either Descartes bound suffices. Otherwise split on the first remaining mixed sign. This terminates as a split fixes a sign on each child. The numbers of visited cones for the eleven knots are
\[
             463,475,473,473,473,477,485,479,483,481,487.
\]
Every final unresolved count is zero. The check uses only integer operations and no external data.

**Scope.** This candidate proof needs independent review, especially the exceptional-fiber comparison and the finite linear certificate. The following extensions treat vanishing fifth coefficient and two double factors.

## When the fifth-degree part vanishes at the double direction

Use the binomial notation
\[
20G= a x^5+5b x^4y+10c x^3 y^2+10d x^2 y^3+5e xy^4
\]
with at least one coefficient nonzero. The same nine-projective neighborhood bound holds here also, **except possibly for the plus sign and a single pure fifth power** in these coordinates.

If \(e\ne0\), use the two cuts at zero exactly as before, but in the near-axis pair substitute \(x=y^2v\). The first equation after dividing the determinant by \(y^6\) is
\[
                    -3v^2-\sigma e v-e^2=0 .
\]
Its roots are distinct nonreal conjugates. Thus the cusp has been replaced by two smooth branches with mutual intersection multiplicity two. All disk-piece cross-difference windings remain positive. The exterior is again connected. There is no repeated factor away from zero, since the near-axis branches are curved, ruling out a remaining homogeneous quartic. Each component containing such a branch has degree strictly bigger than its multiplicity at zero. The only possible excess over the product of multiplicities in a pairwise local intersection at zero is one, from the two tangent branches. If split between different components both have degree strictly larger than multiplicity, more than compensating this excess in Bézout. The other exterior connections are as before. Thus cutting the conjugate pair of near-axis necks leaves a connected curve and excludes ten.

If \(e=0\), the homogeneous sextic has factorization \(x^2 R\) with
\[
 R=\{(3x^2+\sigma y^2)z+a x^3+3b x^2 y+3c xy^2+d y^3\}
             (\sigma z+c x+3d y)
       -(2\sigma yz+b x^2+3c xy+3d y^2)^2 .
\]
At \(O=[0:0:1]\) the quartic has two distinct branches transverse to the axis as before. On that axis
\[
                R(0,y,z)=y^2(-3z^2-8\sigma d yz-6d^2y^2).
\]
When \(d\ne0\) the remaining contacts are transverse at two distinct conjugate points. Otherwise both occur at \(I=[0:1:0]\). For \(c\ne0\), the leading quadratic there is \(-3z^2-8\sigma c xz-6c^2 x^2\), giving two transverse-to-axis conjugate branches. If also \(c=0,b\ne0\), setting \(z=x^2v\) gives the limiting equation \(-3v^2-\sigma b v-b^2=0\), again two smooth conjugate branches, now tangent to each other.

In these three cases the axis core is connected by the double-line winding argument of [07-double-axis](07-double-axis.md). The exterior is connected as well. Every irreducible component meets the axis, and the indicated local branches are reduced. All components have degree equal to the number of their branch contacts since the contacts are transverse to the axis. If any line component occurs, it meets any component of degree at least two also away from the axis: it has only one axis intersection, and the only mutual tangency there involves two genuinely curved branches. If there are only lines, two lines through different contact points intersect off the axis, and there is more than one contact point. If instead there are two conics, their intersections on the axis contribute at most three by the indicated branch contacts, leaving at least one elsewhere. This proves connectivity of the incidence graph off the axis, and the compact smooth pieces and other local smoothings connect as in the first part. Cutting the two conjugate necks leaves the core and exterior joined at the two other necks. Therefore there are at most nine projective circles.

Finally if \(b=c=d=e=0\), then
\[
                 R=z\{(3\sigma x^2-3y^2)z+\sigma a x^3\}.
\]
The cubic is irreducible by coprimality of its two coefficients as a polynomial in \(z\). Its third axis contact at \(I\) is smooth with contact order three with the line \(z=0\). All four individual contacts are transverse to the double axis. The same axis core is connected, since the cross differences between the two simple branches at \(I\) still have positive winding. For the minus sign, the two conjugate branches at \(O\) can be cut away without disconnecting, since both exterior pieces attach directly to the core at \(I\). The plus case of this final configuration is not covered by this argument.

## Two real double factors

Take \(A=x^2y^2/2\). I obtain the same nine-projective bound in a coefficient neighborhood of \(A+G\) for all nonzero quintic forms \(G\). Write \(a,b,c,d,e,f\) for the coefficients of \(20G\) in binomial order beginning with \(x^5\). We treat a single pure fifth power last.

### Both end coefficients nonzero

The tangent cone is \(-3x^2y^2\). There are two cusp branches at zero by the same substitution, with distinct tangent directions. The central capped genus is five as in [09-cusps](09-cusps.md): the disk projection has total branching fourteen and two boundary circles. The exterior is connected by the same argument as for one cusp. Each cusp's component has degree exceeding its multiplicity, since the cusp is curved. A repeated component not passing through zero would leave a homogeneous quartic there, impossible. Thus the capped exterior genus is four. Both necks are real and both marks must lie on one circle of each piece for ten components. In particular the exterior needs at least four circles and eight folds.

Apply the same exterior comparison with two radial-transverse cusp marks and no whole fibers. All folds must lie on one side of the marked directions. Use \(s=x/y\) and reflect so the limiting decimic has at least eight positive roots and is nonnegative on the negative ray. Here the resultant is especially simple. Put \(q_\pm=2\pm\sqrt3\). In direction \((v,1)\) the null equation is \(v^2+4sv+s^2=0\). Thus
\[
 J(s,1)=P_-(s)P_+(s),\qquad
 P_\pm(s)=N(s,1)[(-q_\pm s,1),(-q_\pm s,1)] .
\]
The coefficients in ascending order are \((f,e,d,c,b,a)\) multiplied termwise by the coefficients of \((1+z)^3(1-q_\pm z)^2\). Denote the coefficient ratios from minus to plus by
\[
 m_i=\frac{[z^i](1+z)^3(1-q_+ z)^2}{[z^i](1+z)^3(1-q_- z)^2}.
\]
Then \(m_0=1, m_5=(q_+/q_-)^2\in(190,200)\), all four middle ratios are negative and \(1<|m_1|<2\).

If either factor has five positive roots, normalize its constant term to one, and divide the other by the same constant. Write the first as \(\prod_{i=1}^5(1-r_i s)\), \(r_i>0\). The ratios from first to second are either \(m_i\) or their reciprocals; call them \(w_i\). At \(s=-t\), \(t>0\), the second is
\[
          1+w_5 e_5 t^5-\sum_{i=1}^4|w_i| e_i t^i
\]
where \(e_i\) are the elementary symmetric functions of the \(r_i\). Taking \(t=(w_5 e_5)^{-1/5}\) gives a negative value already from the first middle term by AM–GM: \(5|w_1|/w_5^{1/5}>2\) in either order. This contradicts nonnegativity of the product.

Otherwise both quintics must have four positive roots, with one simple negative root each by the endpoint signs. Their negative roots coincide since the product has constant weak sign there. Scale this root to \(-1\) and normalize the common constant term to one. Each polynomial is now \((1+s)\prod_{i=1}^4(1-r_i s)\) with its own positive \(r_i\). If the two sums of these four parameters are \(S,T\), respectively, then \(1-T=m_1(1-S)\). Hence \(S,T<3\). For each polynomial its cubic coefficient is \(e_2-e_3>0\) since \(e_3/e_2\le e_1/6\) by Newton. This contradicts \(m_3<0\), completing the two-cusp case.

### Vanishing end coefficients

If exactly one end vanishes take \(a\ne0, f=0\). For \(e\ne0\), one cusp at zero remains and the other direction gives two smooth conjugate tangent branches as above. The two disk pieces are connected by the same arguments: in particular the excess one of mutual intersection at the tangent pair cannot exhaust Bézout if they are in different components, as both are curved. Cutting their two conjugate necks leaves the cusp connection. The argument also covers \(a=f=0, b e\ne0\), with two conjugate tangent pairs. If two components meet at zero across both pairs the excess is at most two, smaller than the Bézout surplus since each component has degree strictly greater than its multiplicity. There is no repeated factor away from zero in either case, since that would leave only straight branches there.

If \(e=f=0\), factor \(x^2\) out of the determinant. The residual quartic is
\[
 R=(y^2 z+a x^3+3b x^2y+3c xy^2+d y^3)
              (z+c x+3d y)-(2yz+b x^2+3c xy+3d y^2)^2 .
\]
For \(a\ne0\) the two contacts counted at \(O\) become a single cusp tangent to \(y=0\), by the leading terms \(-3y^2+a x^3\) there. For \(a=0,b\ne0\) they are the conjugate pair with separation of order two, by substituting \(y=x^2 v\). At the other end the contact description for the preceding one-double-factor case applies verbatim when at least one of \(d,c,b\) is nonzero. In particular those two contacts are exchanged by conjugation. The axis core is still connected in the cusp case: the two boundary roots of the cusp exchange and each difference with an axis sheet has order one in the base coordinate to leading order in the Puiseux expansion, giving total winding two against a single sheet. There is only one cusp boundary circle.

For clarity, connectivity of the residual exterior can be checked directly. The component carrying a cusp transverse in tangent direction to the axis has degree at least three, so any other component is a line and must meet it off the axis. Indeed the third possible contact is smooth and transverse, or the two branches there are transverse to each other, or they are both curved. If the branches at \(O\) are the conjugate pair, neither can be a line, and the same line argument and conic count as before apply, except if there is a second order-two pair at \(I\). In that exception \(a=c=d=0,b\ne0\) and
\[
                     R=-3y^2 z^2-b x^2 yz-b^2x^4
\]
consists of two smooth conjugate conics meeting only on the axis. Both exterior spheres are exchanged and have no real points. Cutting all four necks leaves capped core genus \(10-(4-3+1)=8\). In the connected cases cut just the two conjugate necks away from \(O\). The attachment at \(O\) remains, giving the desired loss.

Finally if \(a=b=e=f=0\), with \((c,d)\ne(0,0)\), both axes are double and the residual quadratic is
\[
        -3z^2-8(cx+dy)z-6c^2x^2-8cdxy-6d^2y^2 .
\]
If \(cd\ne0\) it is a smooth conic meeting each axis in a conjugate pair. The two-axis core is connected by the summed winding proof of 07-double-axis. The connected exterior remains attached after deleting one conjugate pair. If exactly one of \(c,d\) vanishes, two conjugate lines meet on one axis, each transversely to that axis. Their other contacts are distinct and transverse. The same core proof works with the two line branches in a common contact disk. The two exterior spheres are exchanged, giving capped core genus eight again.

### Removing a single pure fifth power by rescaling

This covers both the remaining case for \(x^2 y^2/2\) and the outstanding plus case with one double factor. More generally start with
\[
             G=x^5/20,\qquad A=\alpha x^4+x^2 y^2/2.
\]
Normalize any approaching sequence by two small shears removing the quartic \(x^3y,xy^3\) coefficients. The derivative is invertible because the changes to the two mixed terms from \(x^2 y^2\) are independent and the pure fourth power gives only a triangular correction. The mixed \(x^2 y^2\) coefficient still tends to \(1/2\). Use the cubic-entry smoothing for a hypothetical ten-component sequence after these changes. Let \(\lambda\) denote the normalized quartic \(y^4\) coefficient and \(a_i\) the quintic binomial coefficients of the changing potential. Put
\[
              h=\max\big(\sqrt{|\lambda|},\ |a_i|^{1/i}:1\le i\le5\big).
\]
If \(h=0\), the homogeneous determinant has an entire line at infinity because the leading quintic is a pure power. This contradicts the necessary geometric irreducibility for ten projective components. Take smoothing errors smaller than \(h^{20}\).

Replace the potential by \(h^{10} f(x/h^2,y/h^3)\), applying the corresponding coordinate change and congruence to the smoothed entries. The projective component count is unchanged. All lower layers vanish in the limit, the pure \(x^4\) coefficient vanishes, the mixed coefficient stays nonzero, and the extra coefficients are \(\lambda/h^2,a_i/h^i\). At least one of them has absolute value one along a subsequence. The smoothing errors still tend to zero, so all the preceding smooth-matrix neighborhood obstructions apply. If the pure \(y^4\) term survives, interchange coordinates and rescale to the one-double case with nonzero fifth coefficient at the doubled direction. Otherwise the two-double case applies with nonzero \(x^5\) and at least one other quintic term. Both contradict the assumed ten.

**Combined scope after the extensions.** Subject to independent verification these arguments cover every nonzero real binary quartic with a repeated real root but none of order three or four, paired with any nonzero quintic form. They prove an upper bound of nine projective components in a neighborhood, hence nine compact components and twelve total affine components. The neighborhoods for squarefree quartics use the separate arguments cited in 07-double-axis, in part with only a compact bound. No general quintic conclusion follows.
