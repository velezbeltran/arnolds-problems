# [2001-1](../../../catalog/2001/2001-1.json) · A directional test including singular components

**29 December 2026 · candidate partial theorem.** Target the cases of at least ten compact or at least thirteen total affine Hessian components of a quintic, including arbitrary singularities. The first unresolved step is producing or excluding curves satisfying the necessary conditions below. The proof uses cubic matrices to bound counts, with no claim that such a perturbation of a Hessian is itself a Hessian.

## Claim

Take the discriminant \(R(v)\) of the homogenized directional cubic \(G_v=D_v^2 f\), as in [10-fibration](10-fibration.md). If a real quintic has ten compact components or thirteen affine components, then the Hessian is a geometrically irreducible sextic, \(R\) is **not** identically zero, and \(R\) has at least **18 real projective roots** counted with multiplicity. For eleven compact or fourteen affine components, at least **20** are required.

## Projective count

Write \(H=\det D^2 f\), \(k\) for the number of distinct real points at infinity, \(m\) for the projective real component count, and use the notation of the [normalization argument](07-affine-bound.md). The lower-degree and reducible cases in that argument give at most twelve affine components. They give at most nine compact components, by summing the projective genus bounds for the geometrically irreducible factors and the conjugate intersection bounds for the other real factors. Compact components survive in the projective curve, since closures of the finitely many other components miss them even at infinity.

For at least thirteen affine components the normalization inequality forces \(k\ge3\). We show there are at most four real branches above infinity in this case. First suppose the leading quintic has a simple real root. In the notation of [07-affine-bound](07-affine-bound.md), the six roots of \(S\) cannot all be real with multiplicity if three or more are distinct. Otherwise the squared-sum argument gives \(p>0\), normalized to one. Then \((S/D)'\) must have at least five zeros with multiplicity by Rolle. For \(q\ne0\) the first factor of its numerator has two simple zeros, both of the sign of \(q\), while the other factor has one simple zero of the opposite sign. For \(q=0\) the function \(S/D\) is even and strictly increasing on the positive axis by the derivative identity, so has at most two distinct real zeros. Thus the total real intersection multiplicity with infinity is at most four by conjugacy.

Otherwise the leading form has a real root of multiplicity at least three. Hence there is one Hessian direction of multiplicity at least four and two others, necessarily simple if \(k\ge3\). Here \(k=3\) and thirteen affine components saturate the normalization inequality. In particular the number of real marks over infinity is exactly \(k+\delta_\infty\). Equality in the branch inequality can hold at a plane singularity only for an ordinary double point. Indeed for multiplicity \(r\) one has \(\delta_P\ge r(r-1)/2\), and the number of branches is at most \(r\). To see the first estimate, truncate each branch parameter at order \((r-1)r_i\) where \(r_i\) is the branch multiplicity. The direct sum has dimension \(r(r-1)\), while downstairs only monomials of degree below \(r-1\) can contribute, at most \(r(r-1)/2\) of them. For \(r=2\), equality with two branches requires distinct tangent directions, since otherwise the two independent linear branch coefficients cannot be prescribed. Thus also here there are at most four real marks.

Deleting points with a total of at most four real branches increases the count by at most three. Indeed group the normalization circles over each connected component of the original real projective curve. In an affected component containing real branches over infinity there are as many cut arcs as marks. The unmarked circles over it are joined to these arcs by chains of intersections at affine points, since they are disjoint from infinity and there are only finitely many circles. Mapping down can only join further arcs. An isolated point at infinity contributes no increase. Hence \(m\ge10\) for thirteen affine components and \(m\ge11\) for fourteen.

## A nonzero directional discriminant

For the geometrically irreducible projective sextic, \(m\ge10\) implies \(\sum\delta_P-\#\{\text{real points missed by real normalization}\}\le1\). In particular the sextic has no point of multiplicity four or more, by the truncation argument above.

Let \(M\) be the symmetric two-by-two matrix of homogenized second derivatives, so \(G_v=v^t Mv\). If \(R\equiv0\), choose a singular point \(X\) over the algebraic closure of the complex rational function field in \(t\), with \(v=(1,t)\). This is possible by the ternary cubic discriminant property. Differentiating \(G_v(X)=0\) with respect to \(t\) leaves only the direction derivative, since the spatial gradient is zero. Differentiation extends to the algebraic coordinates by implicit differentiation of their separable minimal polynomials. Thus \(M(X)v=0\). The spatial singular equations imply by the adjugate formula that \(X\) is singular on \(\det M\), including if the matrix vanishes. This singular locus is finite since the curve is irreducible, so \(X\) is constant in projective coordinates. Identical vanishing of \(G_v\) and its first derivatives there forces all entries of \(M\) to vanish to order at least two, contradicting the exclusion of multiplicity four.

## Smoothing as a cubic matrix

All distinct singular points of an irreducible sextic impose independent conditions on ternary cubics. Indeed the reduced ideal of this finite set has regularity at most \(6-2=4\) by [Eisenbud and Ulrich, *The Regularity of the Conductor*, Corollary 3.3 and proof of Corollary 1.2, pp. 7–8](https://arxiv.org/pdf/1302.5752#page=7). Thus \(H^1(\mathcal I(3))=0\), giving surjectivity of evaluation. At real points real interpolation follows by taking real parts.

Prescribe the three cubic entries of a symmetric perturbation independently at all isolated real points. At each choose the determinant variation of sign opposite to the surrounding sign, using the first differential at rank one or the determinant of the perturbing matrix at rank zero. This works uniformly for a sufficiently small positive perturbation parameter. Each isolated point then gives at least one component in a fixed small disk. Every nonisolated projective component contains a smooth real point and contributes at least one nearby component by transversality. These contributions stay separate by choosing pairwise disjoint neighborhoods of the finitely many compact projective components. On the compact complement the original determinant stays away from zero.

Now perturb the symmetric cubic matrix a little further, retaining these strict inequalities and local crossings. Generic coefficients have a smooth incidence surface, no rank-zero points, and only Morse critical fibers in distinct directions, by the same incidence dimension count as [the paper](../paper.tex), §7.1. Here one can use arbitrary ternary cubics in all projective charts, since integrability is unnecessary. Its smooth real projective sextic has at least \(m\) ovals. The exterior is negative, because a definite odd homogeneous matrix cannot return to its negative along a lift of a noncontractible exterior loop. The Euler count of [10-fibration](10-fibration.md) forces at least \(2(m-1)\) real singular directions. Passage to the limit preserves this lower bound with multiplicity because \(R\ne0\). This proves the test.

## Application to the twelve-component example

At \(s=1/1000\) the [twelve-component example](07-twelve.md) has exactly sixteen real simple direction roots. It therefore lies in an open coefficient neighborhood with at most twelve affine components, even allowing singular perturbations. To reproduce the check from the repository root, use Python 3.11 or later.

~~~sh
python3 - <<'PY'
import subprocess
t=1000
a=[0,20*t**17,0,-10*t**6,-20*t**16,20*t**16,10*t**6,0,-20*t**14,20*t**22,-20*t**14,0,-9,-20*t**11,-20*t**22,20*t**22,20*t**11,9]
subprocess.run(['python3','work/2001-1/experiments/10-directions.py',*map(str,a)],check=True)
PY
~~~

The exact run gave 16 saddles, no extrema, and a squarefree discriminant. The count only supports this particular local application. The general obstruction above is a candidate proof awaiting independent audit.
