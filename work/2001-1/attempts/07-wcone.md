# [2001-1](../../../catalog/2001/2001-1.json) · A linear separation test on the Wronskian

Candidate partial result, 29 December 2026. In [06-christoffel](06-christoffel.md) take
\[
 m=200,\quad d=481/25,\quad l=d(m-d)-1=2173014/625,\qquad
 X=-61367/1000,\quad U=-417/125,\quad V=1/2 .
\]
Thus \(F_5=x^5-\Re((x+iy)^5/(l+im)^2)\), \(F_4=0\) and
\(F_3=Xx^3+\Re((U-iV)(x+iy)^3/(l+im))\). In a neighborhood of these three layers every quadratic and lower part gives at most twelve components, including singular examples. This is a separate example where the individual support estimate need only be fairly coarse. It illustrates a test for any support arc, independent of the particular estimates giving that arc.

## Wronskian space

For a zero quartic part the directional ternary cubics have the form \(20h+6w^2L+w^3q\) with \(h=Ax^3+3Bx^2y+3Cxy^2+Dy^3,\ L=P x+R y\). All coefficients depend quadratically on direction. Set \(p=B^2-AC,\ j=BC-AD,\ r=C^2-BD,\ \delta=j^2-4pr\), and \((x_0,y_0)=(-R,P)\). Form
\[
 H(x,y)=p x^2+jxy+r y^2,\quad
 T=H(x_0,y_0),\qquad
 J=\tfrac13(h_xH_y-h_yH_x)(x_0,y_0).
\]
Then \(c_4\) is a nonzero constant times \(T\) by [10-c4](10-c4.md), and \(c_6=\lambda J+\eta\delta q^2\) for universal constants with \(\lambda\ne0\). Indeed all terms in the latter formula have weight six for spatial changes of coordinates, since \(H\) is a scaled Hessian determinant, \((x_0,y_0)\) transforms by inverse times determinant, and \(\delta\) is a scaled binary discriminant. It suffices to check \(h=x^3+y^3\) over the complex numbers by density. Scaling \(w\) gives weight six, hence terms cubic in \(P,R\) and a multiple of \(q^2\) only. Separate cube-root rotations and interchange give the cubic proportional to \(P^3+R^3=J\), while \(\delta=1\). For \(L=x+y,q=0\) the ternary cubic is reducible with \(T\ne0\), so \(c_6\ne0\) by the discriminant identity.

Thus in any binary chart \((1,z)\) the degree-eighteen Wronskian belongs to the span of six columns
\[
             2Tg'-3T'g,\qquad
      g\in\{J,\delta,z\delta,z^2\delta,z^3\delta,z^4\delta\}.
\]
Here the operation is the homogeneous Jacobian up to a scalar, so we may make any invertible linear substitution in the two direction variables first. Independence of these columns suffices for nonvanishing, for every \(q\).

## Input on the directions

Argue by a sequence with thirteen or more components. Unbounded quadratics are excluded exactly as at the end of the first example in 06-christoffel. At any fixed limiting quadratic its proof through the individual support test applies with cuts \(40,16\). These are the details to substitute.

* The real distinguished slopes in order are \(d-m,-d,(m-\sqrt{m^2-4+4l})/2,(m+\sqrt{m^2-4+4l})/2\) with labels \(+,-,-,+\). The first lies below \(-170\), the last above \(170\), the two inner ones strictly between \(-20,20\). The four nonreal ones have nonzero polar by the invertibility check in the trace calculation. At \(d-m\) the no-other-singularity inequality of 06-christoffel holds. Consequently the same smoothing and direction count there require eleven projective ovals and twenty real directional roots. Eight distinguished roots can be selected, including the four nonreal ones.
* The scaled octic has three variations on each ray and alternating signs starting negative at \(0,\pm1,\pm40,\pm250\). The switch through the negative interval containing zero is impossible since \(H_2+40H_1>0\) in the moment notation there. Using \(S=1600-t^2\), the shifted outer gap octic has positive coefficients at \(t=\pm(40+x)\), forcing all sixteen remaining limiting slopes into \((-40,40)\), with negative labels on the sequence. The Hankel matrix is positive definite and the shifted Christoffel gap octic has positive coefficients at \(t=\pm(16+x)\), placing all sixteen strictly in \((-16,16)\). These computations use the same exact tests, with no parity test.

## Separating the root products

By [10-wronskian](10-wronskian.md) the eighteen consecutive negative labels force seventeen distinct Wronskian roots in \((-20,20)\) on the generic sequence. Between the two positive labels through infinity there is one further root outside \([-170,170]\). Consequently the limiting Wronskian, if nonzero, factors with the same allocation on the closed arcs by compactness.

Substitute the binary direction \((u,v)=(1+z,20(z-1))\), so \(t=v/u\). Each of the seventeen factors can be scaled to \(a-bz\), \(a,b\ge0\) not both zero, including either endpoint. The remaining factor scales to a nonnegative linear combination of \(19+15z\) and \(15+19z\), nonzero, by the two outer endpoints. Thus after overall scaling the Wronskian is a nonzero nonnegative combination of
\[
             (-z)^i(19+15z),\quad (-z)^i(15+19z),\qquad 0\le i\le17 .
\]
The [exact certificate](../experiments/07-wcone.py) first runs the support tests above. In ascending coefficients it verifies that the six columns are independent by Gram elimination. It then projects a fixed integer vector orthogonally off the columns and checks that its dot product with each of these 36 polynomials is strictly positive. This excludes the required nonzero Wronskian and proves the stated neighborhood claim.

## A further test on the same root allocation

Use the last section of [07-pocket](07-pocket.md) for the nested arrangement with the same signs and limiting setup as there. Let \([\alpha,\gamma]\) be the resulting support for all sixteen omitted roots. In the notation of [10-means](10-means.md) the omitted factor is \(T=h^2+2Jw+\delta w^2\), with \(w\ge0\) and \(J^2-4U^3=\delta h^2\). Here \(T\) is the residual degree-sixteen polynomial, different notation from the octic above. On either side of the support replace \(\alpha,\gamma\) by any \(x<y\) still enclosing the sixteen roots, for instance by moving the endpoints inward through open intervals where \(U<0\). Choose \(\delta(x),\delta(y)>0\), \(U(x),U(y)<0\), and \(z\) outside \([x,y]\) with \(\delta(z)<0\). Then
\[
 B(v)=\left(\max\{0,h(v)^2-\min(J(v),0)^2/\delta(v)\}\right)^{1/16}
\]
must satisfy
\[
 |z-y|B(x)+|z-x|B(y)\ \le\ (y-x)B(z).
\]
Indeed \(T\) is positive on the exterior by evaluation at \(x\) and even degree. Optimizing the quadratic in \(w\) gives \(T^{1/16}\ge B\) at \(x,y\), with the opposite inequality at \(z\). For every omitted root \(r\) one has
\(
 |z-y|(r-x)+|z-x|(y-r)=(y-x)|z-r|.
\)
Taking the geometric mean over the sixteen roots and using its superadditivity yields the result after multiplying by the sixteenth root of the leading coefficient. This test is independent of the signs of the omitted roots' node labels.
