# [2001-1](../../../catalog/2001/2001-1.json) · A fourth-degree stationary algebra

Candidate partial theorem, 29 December 2026 UTC. Put \(z=x+iy\). In the harmonic and radial family of [06-minimum](06-minimum.md), suppose the quadratic layer too is radial. Then
\[
 f=\Re(z^5)/20+|z|^4/8+\Re(bz^3)/6+a|z|^2/2,
 \quad b\in\mathbb C,\quad a\in\mathbb R
\]
has at most **nine** compact Hessian components, including singular cases. When \(b\ne0\), this bound persists in a neighborhood of its nonquadratic layers and the traceless part of its quadratic layer, uniformly in \(a\). The ingredients are a necessary critical count from [08-signed](08-signed.md), a multiplicity transfer for stationary points of directional cubics, and a finite root certificate.

## A count stable under limits

Let \(M\) be the real symmetric cubic Hessian matrix. Its leading part is indefinite off zero. Thus all real zeros of its determinant are affine and compact. Suppose it has at least ten components. We can preserve at least ten on perturbing to generic symmetric cubic matrices. Indeed reducibility would allow at most nine, by the degree and normalization bounds in Appendix A of [the paper](../paper.tex). For clarity, real irreducible factors of degrees one through five contribute at most \(1,1,2,4,7\) projective components respectively, even including solitary points by their genus cost. Conjugate pairs of degrees one, two or three contribute at most \(1,4,9\) points. Addition over factors suffices.

For an irreducible sextic the distinct solitary points, at most ten by genus, permit arbitrary cubic interpolation as in Appendix A. Perturb the entries there to give a determinant sign opposite to the surroundings, using the first variation at rank one and a chosen nondegenerate perturbation at rank zero. This ensures persistence of at least one connected component in a disjoint neighborhood of each solitary point. Every nontrivial component has a regular point which persists. Compact separation preserves these counts.

For the perturbed matrix let \(G(X,v)=v^t M(X)v\) on \(\mathbb R^2\times\mathbb{RP}^1\), \(v\) represented by a unit vector. Take \(G\) Morse and take zero to be a regular value with smooth determinant and no rank-zero point. These are generic. At fixed \(X,v\), the value and the two angular jets through second order in the direction variable are independent cubic polynomials in \(X\) as the three entries vary. Thus criticality imposes three independent conditions and degeneracy or zero critical value an extra condition, before varying three parameters. Rank zero imposes three equations on a two-dimensional base. The determinant differential at rank one is controlled by the spatial gradient in the kernel direction.

For each value \(h\), compactify the level \(G=h\) in \(\mathbb{RP}^2\times\mathbb{RP}^1\) by homogenization in \(X\). All directional leading cubics are strictly split, also after sufficiently small perturbation, since before perturbation they are rotations of \(\Re z^3\). Hence these levels are transverse to infinity there and the total compactified family over each bounded interval of \(h\) is smooth with no critical points at infinity. All critical points are in a common compact affine region since the leading spatial gradients never vanish on the unit circle.

At a regular level with smooth determinant \(\det(M-hI)\) having \(m\) ovals, the mod-two Betti sum of the level surface is \(2+2m\), as in 08-signed. Indeed the closed determinant-negative pieces double over their interiors, meeting along the boundary. Each lift is connected since sheets meet and the boundary is nonempty. The exterior with \(j\) boundaries lifts to Euler characteristic \(2(1-j)\); any other negative piece with \(k\) boundaries lifts to Euler characteristic \(2(2-k)\). Each oval is counted once.

For large \(|h|\), scale space by \(|h|^{1/3}\) and divide by \(|h|\). The leading matrix shifted by either unit scalar has one regular oval, by the simple monotone eigenvalues of opposite signs on positive rays, and this configuration persists. Each Morse crossing changes the mod-two Betti sum by at most two as explained in 08-signed, also for simultaneous events in disjoint balls. Thus the perturbed \(G\) needs **at least eighteen real stationary points**, nine on each side of zero.

## Transferring the count

Before perturbation, write \(w=\bar z,\ t=e^{i\theta}\), where \(v=(\cos(\theta/2),\sin(\theta/2))\). Complexify the spatial coordinates and use
\[
 G=zw+a+\tfrac12\{t(z^3+bz+w^2/2)+t^{-1}(w^3+\bar b w+z^2/2)\}.
\]
The spatial critical algebra at \(t\ne0\) has basis \(1,z,w,zw\), with
\[
 z^2=-(t^{-2}z+2t^{-1}w+b)/3,\qquad
 w^2=-(t^2w+2tz+\bar b)/3.
\]
Indeed these monic quadratic relations have relatively prime leading monomials. Their four-dimensional algebra persists locally near any point of the unit circle under coefficient perturbations. In detail, the quadratics after perturbation have coprime leading forms in a complex neighborhood of that parameter, hence four affine intersections counted with multiplicity by Bézout. Their degree-three leading multiples span the cubics by openness, so reduction through degree three and the invertible pivot on \(z^2,w^2\) leave the same basis. Multiplication entries are holomorphic there by solving these systems and reducing higher terms recursively.

Form the Laurent polynomial
\[
 R(t)=16\cdot3^{10}\det\big[\text{multiplication by }2t\,\partial_tG\big].
\]
At a fixed direction, each distinct stationary point contributes an independent evaluation functional in the left kernel of this matrix, up to transpose convention. Independence follows by polynomial interpolation on a finite set. Nullity bounds vanishing order below by multilinearity. Hence if \(R\not\equiv0\), it must have at least eighteen unit-circle zeros with multiplicity. Indeed take disjoint small disks around its circle zeros. Holomorphic perturbations preserve the total multiplicities there, with none on the rest of the circle by compactness. This argument applies to all nearby symmetric matrices, independently of a common additive scalar \(a\).

## Exact certificate for \(b\ne0\)

Run `python3 -B experiments/06-stationary.py` in `work/2001-1`. It computes the Laurent determinant directly by the displayed reductions, with \(b,\bar b\) treated as formal variables. The top coefficient is \(1200 b^3\) in degree twelve. Write \(b=B e^{i\phi}\) with \(B>0\), and put \(t=e^{i\phi}v\). Every monomial \(b^j\bar b^k t^m\) has \(j+k\in[2,6]\), \(j-k+m=5n,\ |n|\le3,\ |m|\le12\). Thus \(R/B^2\) has 48 terms
\[
           c_{m,n,h} v^m \rho^n B^h,\qquad
           \rho=e^{5i\phi},\quad h=j+k-2 .
\]
The coefficients are real. Simultaneous conjugation lets \(\rho\) range over the closed upper semicircle.

For either \(\gamma=(3+4i)/5\) or \(\gamma=1\), use four quarter-circle charts
\[
 v=i^j\gamma\frac{1+(1+i)X}{1+(1-i)X},\quad j=0,1,2,3,\quad X\ge0.
\]
Write \(\rho=(1+iY)/(1-iY)\), \(Y\ge0\), including infinity. Clear the denominators by \(((1+X)^2+X^2)^{12}(1+Y^2)^3\), interpreting the last factor homogeneously at infinity. The resulting real coefficients at powers \(X^0,\dots,X^{24}\) are computed exactly by expanding the paired binomials with integer arithmetic. On replacing \(Y,B\) by their compactified coordinates \(Y/(1+Y), B/(1+B)\), clear the positive projective factors in bidegree \((6,4)\). Thus each ordinary coefficient at \(Y^kB^h\) contributes one Bernstein control value after division by \(\binom 6k\binom 4h\). The script uses a common positive scale to clear these divisions and the denominator of \(\gamma\).

On the parameter square, for each power of \(X\), permit both signs unless all control values are strictly of one sign. The maximum possible sign variation then bounds the number of open-arc roots by Descartes' rule. The script keeps the best variation ending with each possible sign. The sum over four charts bounds the entire circle count, since one may rotate all charts by the same arbitrarily small angle avoiding roots on their boundaries. Strict signs persist and uncertain ones already allow either sign. Deleting zeros cannot increase variation.

If neither choice of charts gives a sum at most seventeen, bisect the parameter rectangle alternately in the \(B\) and \(Y\) coordinates by midpoint de Casteljau, scaling both new nets by the same power of two. The exact run covers the entire square with 808 leaves, maximum depth thirteen, proving the exclusion.

## The rotationally discrete endpoint

For \(b=0\), in polar coordinates \(r>0\) the equation is
\[
      \cos(5\theta)=K(r)=a^2/r^5+2a/r^3+3/(4r)-r .
\]
It goes from positive infinity to negative infinity with at most two stationary points, since
\(-r^6 K'=5a^2+6ar^2+3r^4/4+r^6\). Hence it is either decreasing or has a minimum followed by a maximum. On a connected radial interval with \(|K|\le1\), opposite endpoint values give a single connected set, since the pairs of angular graphs glued at \(+1\) and \(-1\) alternate around the circle. Equal values give at most five components, also for singleton intervals. If there are three disjoint such intervals, the minimum is below \(-1\) and the maximum above \(1\), so all intervals have opposite endpoints. If there are two, the first starts at \(+1\), the last ends at \(-1\), and both edges of the separating gap have the same value. Thus there are at most six noncentral components. For \(a=0\), the additional origin is accompanied by just one circle.

The missing step toward the general harmonic case is to control the stationary norm with an independent traceless quadratic term. The full quintic maximum is not determined here.
