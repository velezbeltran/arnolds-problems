# [1983-5](../../../catalog/1983/1983-5.json) · Independent signed mesh review

I checked the actual staged text 001f0137ece484fd, lines 1797–2453, against the question on printed pp. 50 and 423. I find no defect in the proposed fixed-dimension lower bound for either parity. The proof does not yield a dimension-uniform error or establish optimality.

## Local signs and global counts in the plane

The even lattice in the coordinates of \(u,v\) is still twice the full lattice. The three classes of \(e_i\) modulo two are distinct. Thus the perturbed values agree at shared vertices, including opposite offsets on the two stars, and the hexagons cannot share interiors or edges. The proposed height offsets give the central triangle a strict supporting plane at each opposite vertex since the gap is \(-2\sum h_i/3\). Lowering the center through that plane affects only this triangle for a sufficiently small change. Raising the origin weakens every previous supporting inequality against the origin, and its new corner plane falls below all other points since their total degree is at least two. Both the original and switched edges in the bulk have nonzero second offsets. The three new diagonal differences have absolute second offsets \(1,4,5\).

For ordinary stationarity, the exponent differences form a lattice basis. Any prescribed nonzero signed ratios have a unique real torus solution. The logarithmic Hessian determinant after value normalization is the determinant of the weighted three-by-three moment matrix, hence the product of the three weights. At a radial edge one endpoint is even-even, never special by the excluded strips, and neither opposite vertex can be even-even by unimodularity. The positive \(U\) solution makes both signed \(V\) solutions simple. The midpoint slack argument handles other points with transverse exponent one since their initial gap is strict. The relative interiors of distinct edge normal cones are disjoint. The axes cost exactly \(2d-1\) triangles, counting the corner once.

For a horizontal edge at odd height both opposite terms at \(X=-1\) have negative coefficient including the parity factor. At even height both are positive at \(X=1\). These edges restore the two missing solutions apiece, leaving only the \(d\) bottom triangles to subtract. For an interior triangle avoiding even-even vertices the three parities sum to zero, so the extreme signs must be negative. At a special vertex only the \(u,v\) triangle has the center extreme, and \(1,-2,1\) force \(X>0,\ f_x<0\). A common positive-degree factor in either system would leave too little degree for the counted simple intersections. Split simple roots on the hypotenuse avoid the coordinate points. Thus there are at most \(d\) open arcs after cutting, with extrema alternating on each. Negative height Hessians number \(d^2/2+O(d)\) and all but \(O(d)\) of these have negative transverse second derivative.

## Scale, inversion and induction

The degree-raising radius is a single signed nonzero solution in its chart. The radial derivative is simple in either calculation. The transverse Hessian uses disjoint blocks with nonzero factors. Taking the small parameter in the top before the degree parameter avoids collisions between the charts. The geometric sums give the stated differences also in one variable.

In inversion at \(u_i\) one uses old bounded local coordinates and normalizes the factor by a signed constant in odd degree. Subsequent shifts act by changes of variables. The original suffix projection has the signed limit \(-1/u_i\), whose derivative is positive at both signs. The defining multiplier has sign \(\operatorname{sgn}(s_r/u_i)^q=+1\). Both height and transverse signature transfer even for odd \(q\). The translation test at \(b=p s_r/(p+q)\) uses a negative second logarithmic derivative \(-p/b^2-q/(b-s_r)^2\) and separates from old centers at \(b\sim s_r\).

For \(l<r\) the ratio \(\delta_1/\delta_l\) is positive. For \(l=r\) in the full space the projected sign reverses, with multiplier \(-1/\partial_1P\) of sign \(s_{r-1}=-s_r\). On a last chart the same index instead uses the top of \(P\). At \(Q=B=0\) the derivative in the \(B\) coordinate gives \(R_z/\tau\to1/\alpha\), so the additional height direction \(2\alpha\) forces negative transverse signature whenever the height Hessian is definite. In the two-sheet case the opposite signs of \(R_z\) select half. The projected and weighted counts both add the same geometric sum to \(2m(m-1)^{r-1}\). A second degree increase has the initial-chart tests from the previous top. The weaker target induction uses only unweighted tests. Its plane base uses the earlier maximum construction with fully split leading form independently of the oriented mesh input.

## Independent rate computation

The recurrence extends through rank two for \(U\), but \(a_2-(1-2^{-2})U_2=1/8\). Likewise \(T_2-D_1 T_1-D_2 T_0=1/8\), giving the numerator. Error contraction tends to \(2^{2-r}\le1/2\) for \(r\ge3\). I computed rational coefficients through rank 61 by convolution. In dimensions three through five they give \(35/96,65/224,37727/161280\). At \(x=10^5/80694\) and \(10^5/80692\), bounding the uncomputed tail by \((x/2)^{62}/(1-x/2)\), I get respectively
\[
 0.99997285719<D(x)<0.99997285720,\qquad
 1.00001609882<D(x)<1.00001609883 .
\]
This verifies the bracket without iterated rounding. Strict positivity in every positive degree excludes any other pole of the same modulus. The simple pole and nonvanishing numerator give the stated residue factor.
