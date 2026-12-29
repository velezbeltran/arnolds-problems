# Independent check of the signed plane and preferred direction for 1983-5

I reviewed 11-signed (47a20d9f), 14-bias (137750e3), and 11-preferred (ae5a8522) against the square and raising arguments in the appendix. **No blocking gap identified.** In the plane paragraph of 11-preferred the phrase “all but \(O(d)\) of them” should explicitly refer to the **positive numerator projections**. It would be false for all projections together.

## Mesh and signs

The basic integer slack is \((q-p/2)^2+3p^2/4-p\), positive except the specified three lattice points. Raising a center by one creates its planar hexagon. The translates by \(2u,2v\) meet only at single vertices if at all. In 14-bias parity identifies the same denominator \(\cosh(a(e_i))\) for either adjacent center. Subtracting the local common constant gives opposite changes, and the chosen sum is strictly negative by the hyperbolic addition identity. The opposite-vertex slack equals minus two thirds that sum. Lowering the center slightly leaves three ears and creates three incident faces. Finiteness at fixed degree suffices. Raising the origin preserves all distant faces and other exposed points.

For an independent count, put \(w=-u-v\). A positive-direction period contains two unchanged triangles
\[
 (u,u+v,2u+v),\qquad(v,u+v,u+2v)
\]
and three pairs \((p,q,0),(p,q,-r)\) for cyclic permutations of \((u,v,w)\). In increasing second coordinates \(l<m<n\) put \(h=(n-m,l-n,m-l)\). Solve \(X^iY^j=\epsilon\operatorname{sgn}h_k\) on signs at each vertex \((i,j)\) of index \(k\). Then \(f_{yy}\) has sign \(\epsilon\) and \(f_x\) has sign \(\epsilon X\operatorname{sgn}\sum_k i_k h_k\). I obtain these pairs in the order just given:
\[
 (\operatorname{sgn} f_{yy},\operatorname{sgn} f_x)
 =(-,+),(-,-),\quad (+,-),(-,-),\quad (-,-),(-,+),\quad (-,-),(-,+).
\]
Thus one eighth have positive numerator, all with negative derivative, and four eighths have both negative. The latter are exactly the negative ordinary height Hessians. Reversing the star negates derivative signs in aggregate. The alternating choice in 11-signed balances them in each numerator class. Strip and boundary errors are linear.

Radial internal edges have ordinary even endpoint and neither opposite vertex even by unimodularity. Off-line slack increases with speed at least one in the signed primitive coordinate from its supporting plane toward the midpoint. Thus only the two opposing vertices contribute after transverse differentiation and rescaling. The longitudinal root is positive, giving two real transverse roots. For horizontal internal edges no special center belongs to either incident triangle. At \(X=1\) in even rows the two transverse coefficients are positive, and at \(X=-1\) in odd rows they are negative. Again both roots persist. The corner prevents overlapping radial-edge losses away from the axes. Boundary losses are \(2d-1\) and \(d\) respectively. The top edge splits by exposed consecutive segments.

## Transfer and weights

The new flag only needs full affine stationary and projection counts immediately before shifting. The raise for those counts uses test 1 and test 3 of power one on old initial last charts, and stationary counts on incoming first charts of suffixes. In the square these weighted counts use power \(1/2\) in the lower degree and one in the lower dimension. Incoming inversion uses the borderline power of the constructed lower-dimensional input. Translation then restores the borderline power by a constant-factor limit. The additional radial point \(p s_r/(p+d)\) for nonborderline powers is nonzero, different from \(s_r\) and nondegenerate. Later shifts are coordinate translations on earlier tests.

At a proper suffix of length \(r>1\), the incoming height is proportional in the limit to \(s_r s_{r-1}/x_i=-1/x_i\). Its derivative is positive, preserving the ordinary Hessian sign. The defining function also has positive factor \((s_r/x_i)^d\). This checks restoration of the preferred product after moving the height to side \(s_r\). Rank one uses root alternation. Last charts inherit through positive dilations.

Sheets preserve the height Hessian and give opposite numerators. Negative scales preserve the sheet positivity test by even degree. For \(j\ge2\), ratios of scales are positive. Negative numerator and preferred height give \(\rho\partial_1E<0\), matching \(bb''<0\). Rank \(k=1\) uses precisely roots with \(\rho E'<0\). The extra coordinate sign \(b^{1-e}/\partial_1E\) agrees with both blocks. Height has sign \(s_j s_k=s_r\). For \(j=1\) reflection changes both height and Hessian, including the extra coordinate through the constraint multiplier. Thus all inverse roots work. The normalized coefficient of the old preferred count is \(2^{1-r}\), contracting after the degree ratio for \(r\ge3\).

Terminal full affine maxima can be made positive by adding a constant, without polar tests there. Initial last charts inherit positive maxima by positive scaling and translation. At a positive maximum of \(E\), the remaining block of \(b^e E\) requires precisely \(bb''<0\), and the normal sign is negative. The zero-dimensional case uses the positive first axis. This gives \(D_j=2^{-j}U_j\) with no further halving.

For \(\beta=16\) (balanced) or \(8\) (preferred), let \(R=1/(1-D)\). With \(D_1=1/2\) I used
\[
 (2^n-2)D_n=\sum_{k=1}^{n-1}D_k R_{n-k}
       +\mathbf1_{n>2}R_{n-2}/\beta,\qquad T_n=R_n+R_{n-2}/8
 \quad(n\ge2).
\]
I get \(23/64,507/1792,48413/215040\) and \(35/96,65/224,37727/161280\) at ranks three through five, respectively. Iterating the dilation identity from scale \(2^{-90}\) numerically gives reciprocal radii \(0.797285078307\) and \(0.806927445771\). The dyadic enclosure in the appendix applies with the updated multiplier at each scale since \(D_j\le 2^{-j}\) and iteration is increasing before the pole.
