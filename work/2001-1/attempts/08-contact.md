# [2001-1](../../../catalog/2001/2001-1.json) · Contact reduction at the triple scale

29 December 2026. Candidate upper obstruction. This supplies the transfer from the normalized local model in [07-triple](07-triple.md) to [09-horizontal](09-horizontal.md), and resolves its exceptional case. No hypothesis on the singularities of the limit is needed. The argument is for the triple scale, with no general exclusion of eleven asserted here.

Write \(P=y^3+fy^2+hy+i,\ Q=by^2+cy+d\). In the scaled coordinates the limiting **negative** Hessian is
\[
 F=x^4-2xy^4+2(d-by^2)x^2
      -(2y(P-y^3)+aQ')x+Q^2-aP .
\]
At least one of the seven real parameters \(a,b,c,d,f,h,i\) is nonzero. Suppose polynomials of bounded degree tend coefficientwise to \(F\), with regular real zero locus on the fixed large box of [07-triple](07-triple.md), six compact interior loops and two ends paired together on each side \(y=\pm K^3\). We show a contradiction.

## Reduction to perturbations of total degree at most four

After translating \(y\) remove the term \(xy^3\). Call the translated polynomial \(F_0=L+U\) with \(L=x^4-2xy^4\), and assign weights 4 and 3 to \(x,y\), respectively. All terms of \(U\) have weight below 16. They are pure powers through \(y^4\), or \(xy^j,x^2y^j\) for \(0\le j\le2\). Also \(U\ne0\). Otherwise the quadratic coefficient in \(x\) forces \(b=d=0\), then \(Q^2-aP=0\) forces \(a=c=0\), and \(yP\) must be a fourth power of a monic linear form. Its root at zero forces \(P=y^3\).

We will use the real linear map
\[
   (A,B,C,D)\longmapsto A F_0+B(F_0)_x+C(F_0)_y+D ,
       \qquad \deg D\le4 .
\]
Here \(A,B,C\) may be convergent series on an arbitrarily large fixed box. We first show polynomial surjectivity.

Modulo the leading derivatives, the homogeneous relations are
\(x^3=y^4/2,\ xy^3=0,\ y^7=0\), the last following from the first two. The survivors
\[
  1,y,\ldots,y^6,\quad x,xy,xy^2,\quad x^2,x^2y,x^2y^2
\]
are independent. For example the two leading derivatives form a regular sequence by relative primality, with quotient Hilbert series
\((1-t^{12})(1-t^{13})/((1-t^4)(1-t^3))\), obtained by subtracting the two shifted series of multiples successively. This counts exactly the listed terms. Their weights are distinct. Using the actual derivatives in place of the leading ones realizes each reduction modulo terms of strictly smaller weight. All survivors through weight 17 can be represented by \(D\) at the leading weight, including \(y^5\) via \(2x^3y\).

For weight 18, let \(u\) be the top monomial of \(U\), ignoring its nonzero coefficient. Its class is nonzero by the list. It has a monomial partner giving a nonzero multiple of \(y^6\) in the leading quotient. For \(y^j\) take \(y^{6-j}\), and for \(x^k y^j\) with \(k=1,2\) take \(x^{3-k}y^{2-j}\). Multiply
\[
  16 F_0-4x(F_0)_x-3y(F_0)_y
\]
by this partner. The top term has nonzero coefficient since the weight of \(u\) is below 16. This supplies the missing reduction, and descending weight proves the polynomial assertion.

For completeness, take the Banach algebra of real series with sum of absolute coefficients weighted by \(R^{4i+3j}\) at \(x^iy^j\). Choose \(R>1\) so large that the translated compact box lies strictly inside the convergence rectangle. The displayed map has a bounded linear right inverse for sufficiently large \(R\). Indeed each monomial above weight 18 can be written exactly as a sum of monomial multiples of \(L_x,L_y\) with uniformly bounded coefficients and number of terms. Use \(xy^3\) or \(y^7\) as divisors when possible. Otherwise \(x^3\) divides it, and substituting \(y^4/2\) leaves a multiple of \(xy^3\) or \(y^7\) by the weight bound. The fixed identity for \(y^7\) is homogeneous. Replacing \(L\) by \(F_0\) costs at most \(C_*/R\) times the input norm in error, with \(C_*\) independent of the monomial and \(R\). The multiplier norms are bounded by a constant times input norm as well. On weights at most 18 use the exact finite polynomial preimages. Summing gives a bounded approximate inverse with error norm less than one, corrected by a Neumann series.

The nonlinear map
\[
 (A,B,C,D)\mapsto (1+A)(F_0+D)(x+B,y+C)-F_0(x,y)
\]
is polynomial on these spaces and has the preceding derivative at zero. Precomposing with the right inverse gives identity derivative, so the inverse function theorem represents every sufficiently small series perturbation, with all four arguments tending to zero. The input perturbations here tend to zero even at the chosen \(R\) by bounded degree. On the compact box and a collar, \(1+A>0\) and the coordinate map is \(C^1\)-close to identity by termwise differentiation inside the rectangle. It is injective there by the derivative bound on a convex neighborhood. Thus the zero sets, including the loops and the pairings, transfer to \(F_0+D\). The cuts may be restored to their original positions since the limiting ends are simple transverse graphs throughout collars, with no other roots on the boundary.

Undo the translation and divide by the nearby positive leading \(x^4\) coefficient. The \(x^3\) coefficient is affine in \(y\) and tends to zero. Depress the quartic by a shear and translation tending to identity. The result has form
\[
 x^4+p(y)x^2+q(y)x+r(y),\qquad
 \deg p\le2,\quad \deg q\le4,\quad \deg r\le5 ,
\]
tending to \(F\). In particular a \(y^5\) term is allowed, because the shear acts on \(xy^4\). For large \(|y|\) the substitution \(x=|y|^{4/3}z\) gives exactly two real roots, uniformly, by the simple limiting polynomial \(z^4-2z\). On every fixed bounded \(y\)-interval the monic root bound is uniform. We use the box in the hypothesis large enough in \(x\) to contain all these bounded roots for \(|y|\le K^3\). Hence the transferred loops and pairing satisfy [09-horizontal](09-horizontal.md). Additional arbitrarily small generic perturbations of \(p,q,r\) preserve them by regularity on the box and the same uniform end argument.

## Exceptional limit

The sequence assertion of [09-horizontal](09-horizontal.md) now forces
\[
                 I=4(d-by^2)^2+12(Q^2-aP)\equiv0 .
\]
Its leading fourth coefficient forces \(b=0\), the cubic one then \(a=0\), and the remaining sum of squares forces \(c=d=0\). Thus
\[
                    F=x(x^3-2R(y)),\qquad R(y)=yP(y).
\]
The monic quartic \(R\) has no quadruple root by the normalization. Consider each distinct **real** root of multiplicity \(m\) in a separate small complex disk in \(y\) with real center. The special fiber has all four sheets coincident. The discriminant is a nonzero constant times \(R^4\). The nearby four-sheeted pieces are smooth and simply branched after an arbitrarily small generic perturbation, with \(4m\) branch points by the argument principle. The boundary has \(k=1+\gcd(m,3)\) circles by continuation of the zero sheet and the three cube roots around the disk.

Each piece is connected. Otherwise partition the four sheets by connected components, labeling via the separated limiting boundary sheets. The product of all differences from the first group to the second is single valued on the disk, holomorphic by removability and nowhere zero. But its boundary winding is positive since every limiting difference is a nonzero constant times a cube root of \(R\) locally, giving winding \(m/3\) per factor in the product. This contradiction proves connectedness. Capping the boundary therefore gives genus \(g=(4m-k-2)/2\) by Riemann–Hurwitz. The caps can be taken real by extending the unbranched boundary coverings via disks centered above infinity, pairing conjugate circles or extending a reflection on each invariant one.

At each real endpoint of a disk's diameter there are exactly two real roots. Thus at least one circle on the capped real locus uses a cap. By Harnack the number of whole real circles over the diameter interior is at most \(g\), respectively \(0,2,3\) for \(m=1,2,3\). On each bounded gap between these disks there are just two simple real graphs because \(R\ne0\) there. At most one additional compact circle can use each gap, since it must cross a regular fiber in that gap at least twice. No compact circle uses either tail. If there are \(j\) distinct real roots of \(R\), the upper count is thus \(\sum g+(j-1)\), at most five by the partitions of four with parts at most three. This contradicts the six required loops.

## Short analytic route

Reviewer 09 observed that the polynomial contact reduction above can also be bypassed. On a fixed complex disk in \(y\) enclosing the real cuts, enclose all four roots of \(F\) within one large circle in \(x\). The nearby polynomial equations have precisely four roots inside by Rouché uniformly on the closed disk. Their power sums are holomorphic via the contour integrals of \(x^j\partial_x\log F_{\rm nearby}\), and converge uniformly, hence so do the monic quartic coefficients via Newton identities. These quartics describe exactly the real loci in the box and the complex pieces used above. Depress them by holomorphic translation. The analytic version of the fold argument in [09-horizontal](09-horizontal.md) gives the same condition \(I\equiv0\), and the exceptional argument applies verbatim. Generic simplicity on this disk can be imposed by perturbing the quartic coefficients by real affine functions in \(y\) (or higher degree polynomials to prescribe independent jets at nonreal conjugate sites), preserving the real topology by compact regularity.
