# [2001-1](../../../catalog/2001/2001-1.json) · A directional discriminant test for quintics

**29 December 2026 · candidate partial theorem and exact program.** Target: obstruct or certify ten or eleven smooth compact ovals of \(H=f_{xx}f_{yy}-f_{xy}^2\), with \(f\) a real bivariate quintic. Regularity means that the gradient of \(H\) does not vanish along the oval. The argument gives necessary conditions and sometimes a count, including a second certificate for the nine-oval example in [08-even.md](08-even.md). The first unresolved step is constructing a ten-oval candidate meeting these conditions, or proving stricter constraints on the signed count. This does not address arbitrary singular components or the full range of graphs in the printed question, pp. 137–138, comment pp. 621–622.

## Polynomial and statements

Homogenize the entries of \(D^2 f\) separately to ternary cubics in \(x,y,z\). Call the resulting symmetric matrix \(M\) and put
\[
 G_v(x,y,z) = v^t M v,\quad v=(s,t),\qquad
 J_v=\det D^2_{x,y,z} G_v .
\]
Form the six-by-six matrix \(L(v)\) whose rows are the coefficients of the three partials of \(G_v\) followed by the three partials of \(J_v\) in the same basis of ternary quadrics. Its determinant \(R(v)\) is a binary form of degree 24, possibly identically zero. By [Cox, Little and O'Shea, *Using Algebraic Geometry*, 2nd ed., Chapter 3, §2, p. 89, (2.8)](https://doi.org/10.1007/b138611), this is Salmon's resultant formula up to a nonzero constant, applied to the three partials of the ternary cubic. In particular its roots correspond to singular projective cubics, over the complex numbers.

**Root test.** If \(H\) has at least \(m\ge4\) regular compact components, then either \(R\equiv0\) or the number of real projective roots of \(R\), with multiplicities, is at least \(2(m-1)\). Hence ten ovals require at least 18 roots and eleven require at least 20. This test allows additional singularities and noncompact components.

**Signed test.** Suppose \(R\) is squarefree and the three entries of \(M\) have no common projective zero. Let \(N\) count real directions with a nodal cubic whose quadratic term at the node is indefinite and \(P\) count those with a definite quadratic term. All real roots are of one of these types. If \(a,b\) count ovals of \(\det M=0\) in the real projective plane at even and odd depths (the depth counts containing ovals), then
\[
 a-b = 1 + (N-P)/2.
\]
In particular \(N-P=18\) forces exactly ten unnested projective ovals. Similarly \(P-N=18\) forces one oval containing nine. Indeed in both cases use \(a+b\le11\), and \(a\ge1\) when \(b>0\). Strict negativity of the top Hessian form on real directions then puts all ten in the affine chart. When the line at infinity intersects an oval, the signed test does not count its affine pieces separately.

More generally the ten-oval projective schemes permit only \(N-P\in\{18,14,2,-2,-14,-18\}\), and the eleven-oval schemes only \(16,0,-16\). This uses the six and three types respectively listed in [Kaihnsa et al., *Sixty-Four Curves of Degree Six*, Theorem 1.1 and Table 7, PDF pp. 1–2, 24](https://arxiv.org/pdf/1703.01660). The restrictions on the signed difference are necessary, not in general sufficient. For example, 16 also occurs for nine unnested ovals.

## Proof of the tests

First assume the hypotheses of the signed test. At a simple root of \(R\), the matrix \(L\) has corank one. At any singular point \(p\) of \(G=G_v\), \(D^2G(p)p=2\nabla G(p)=0\). Thus \(\operatorname{adj}D^2G(p)\) is a multiple of \(pp^t\). Contracting against a third derivative matrix shows \(\nabla J(p)=0\), since \(p^t(\partial_iD^2G)p=2G_i(p)=0\). The vector of quadratic monomials evaluated at \(p\) therefore lies in the kernel of \(L\). Two distinct projective singularities would give two independent vectors. Hence the singular point is unique and is real for a real root.

Its ternary Hessian has rank two. Otherwise choose \(w\) independent of \(p\) in its kernel. Then \(\nabla G(p+u w)=O(u^2)\). Also \(D^2G(p+u w)p=0\) by symmetry of third partials, so \(\nabla J(p+u w)=0\) by the same contraction against \(pp^t\). Differentiating the Veronese vector at \(p\) in direction \(w\) produces a second independent kernel vector, impossible. The induced quadratic term on the projective tangent plane is consequently nonsingular.

The total surface
\[
 Y=\{(p,v)\in\mathbb{RP}^2\times\mathbb{RP}^1:G_v(p)=0\}
\]
is smooth. Indeed at a singular point of a fiber with local parameter \(u\) the derivative \(\dot G(p)\) in this parameter cannot vanish. Otherwise \(p^t\nabla\dot G(p)=3\dot G(p)=0\), so the Hessian equation \(D^2G(p)w=-\nabla\dot G(p)\) has a solution. Then \(\nabla G_u(p+uw)=O(u^2)\). Modify the coefficients of \(G_u\) by \(O(u^2)\) to make the gradient there exactly zero. This is possible since the gradient evaluation of ternary cubics at a nonzero point is surjective, as is seen at \((1,0,0)\) using \(x^3,x^2y,x^2z\). The modified resultant vanishes, hence the original resultant is \(O(u^2)\), contradicting simplicity.

Over a zero of \(\det M\) the matrix has rank one by the no-common-zero hypothesis. Completing the square in the direction coordinate gives the local fold model of \(Y\) over the plane, with discriminant proportional to \(-\det M\) by a positive smooth factor. Smoothness of \(Y\) thus gives regularity of the real projective sextic. For the sextic classification, if needed perturb its coefficients slightly off the complex discriminant, preserving its regular real scheme by compactness. The signed test also applies to the empty real scheme.

The projection of \(Y\) to the direction circle has only Morse critical points. By the implicit function theorem at each node its local Hessian is the local quadratic Hessian of the fiber divided by a nonzero scalar. The dual vector field of the pullback of an angular one-form therefore has index \(+1\) at each definite node and \(-1\) at each indefinite one. Poincaré–Hopf gives \(\chi(Y)=P-N\), component by component. For the index theorem see, for example, [Libgober, Theorem 6.1](https://www.math.uchicago.edu/~may/VIGRE/VIGRE2010/REUPapers/Libgober.pdf).

On the other hand, the projection to the projective plane has two sheets over \(\det M<0\), one on the branch curve and none over \(\det M>0\). Its Euler characteristic over any closed negative region is twice that of the region since the boundary is a union of circles. This follows by removing a thin boundary collar, using multiplicativity on the unbranched cover and gluing back annuli or circle bundles of Euler characteristic zero. The sheets need not be globally labeled. The exterior region has negative determinant. Otherwise along a noncontractible loop avoiding the outer disks a continuously lifted definite matrix would return as its negative, since the entries have odd degree. The determinant changes sign at each oval. Starting at \(\chi(\mathbb{RP}^2)=1\), subtract one disk for each even-depth oval and add one for each odd-depth oval. Thus \(\chi(Y)=2(1-a+b)\), proving the signed test.

If there are at least four projective ovals there cannot be three nested ovals. A generic line through a point inside the innermost and a point inside the fourth would then meet four ovals at least twice each, contradicting Bézout. Hence the exterior region contributes \(2(1-a)\) to \(\chi(Y)\) and each of the \(b\) inner disks contributes 2. The absolute values of these Euler characteristics bound the numbers of critical points over the respective regions from below by Poincaré–Hopf. There are at least \(2(a-1)+2b\) critical points and all their directions are distinct. This proves the root test in this case.

Finally the two genericity hypotheses used here are dense, also for real quintic coefficients. Indeed squarefreeness of the binary form is nonvanishing of a polynomial in the coefficients. A sufficient condition for no common projective zero is full rank of the map from three ternary quartics to ternary septics given by multiplication by the three entries and summation. Both polynomial conditions are witnessed by the first integer example below. They remain dense even if one prefers to perturb by general symmetric matrices of ternary cubics instead of Hessians. Any selected regular compact ovals persist in disjoint compact annuli. Provided \(R\not\equiv0\), real projective roots with multiplicities cannot decrease in number upon taking the coefficient limit. One can take convergent subsequences of the roots on the complex projective line, using compactness and continuity of the product of their linear factors up to scale. This proves the claimed general root test.

## Exact checks

Run from the repository root with standard Python 3.11 or newer, without disabling assertions.

```sh
python3 work/2001-1/experiments/10-directions.py
python3 work/2001-1/experiments/10-directions.py 1 -37 -6 -52 9 -12 -19 -59 -4 41 -13 -25 64 -29 -11 9 -4 -2
```

The optional 18 integer coefficients run from degree two to degree five, with increasing exponent of \(x\) in each homogeneous part. The script tests the septics rank modulo \(10^9+7\), so success implies full rank over the rationals. It avoids a root at infinity in direction space by choosing the first integer \(s_0\) from 0 to 24 with \(R(s_0,1)\ne0\) and using \(v=(1+s_0t,t)\). Failure to find such an integer proves identical vanishing. Real root counts with multiplicities are obtained by recursively counting distinct real roots of the gcd with the derivative. The strict top sign is checked on the independent spatial direction line.

For the signed test, replace row \(i\) of \(L\) by the coefficients of \(x^2+y^2+z^2\) to obtain determinant \(A_i\), or by those of \(\operatorname{tr}(\operatorname{adj} D^2 G)\) to obtain \(B_i\). At a simple real root the relevant cofactor vector is proportional to the Veronese vector of the singularity. Some such vector is nonzero. Therefore \(W=\sum_i A_iB_i\) has the sign of the product of the two nonzero eigenvalues of the ternary Hessian there. If a row of degree \(d=2\) or 6 is replaced, the degrees of the two factors are at most \(24-d\) and \(28-d\), respectively. Thus \(W\) has degree at most 48. Integer interpolation at 49 consecutive points recovers it up to a positive scale. The signed remainder chain for \(R,R'W\) gives the sum of signs \(P-N\) by [Basu, Pollack and Roy, *Algorithms in Real Algebraic Geometry*, 2nd ed., §2.2, Proposition 2.57 and Theorem 2.58](https://perso.univ-rennes1.fr/marie-francoise.roy/bpr-ed2-posted2.pdf). Replacing the second entry by its remainder changes no pole of the corresponding quotient. All polynomial normalizations in the script use positive factors.

Observed exact outputs, 29 December 2026, in program order:

| Input | Real roots with multiplicities | \(N\) | \(P\) | \(a-b\) | Strict negative top |
|---|---:|---:|---:|---:|---|
| [Ortiz-Rodríguez and Sottile, Fig. 3(a), p. 6](https://arxiv.org/pdf/math/0504040) | 14 | 14 | 0 | 8 | yes |
| Same paper, Fig. 3(b) | 14 | 14 | 0 | 8 | no |
| [08-even.md](08-even.md), coefficient \(99/20\), cleared denominators | 16 | 16 | 0 | 9 | yes |
| Perturbed radial quartic plus harmonic quintic, coefficients in script | 0 | 0 | 0 | 1 | yes |
| [Lead family](../paper.tex), all coefficients one, \(t=1/1000\) | 16 | — | — | — | yes |
| Additional command above, example from slot 08 | 20 | 15 | 5 | 6 | yes |

All six pass the common-zero exclusion. Only the fifth has repeated roots and is used here solely for an upper bound. For the third input the signed test forces at least nine ovals and the root test excludes ten. All nine are unnested and affine. The fourth row illustrates why the root test assumes at least four ovals. Its polynomial is \(100(r^4-r^2)+\operatorname{Re}(x+iy)^5-y^2+xy+y^3-xy^2+2x^2y+x^3\), with \(r^2=x^2+y^2\). The radial part has Hessian eigenvalues \(-200+400r^2,-200+1200r^2\). The harmonic term has Hessian norm \(20r^3\), and the remaining terms have Hessian norm at most \(3+16r\) by row sums. Thus the determinant signs at the origin, on the circles of radii \(1/2\) and 1, and at infinity alternate starting positive. Each intervening annulus contains a separating oval by regularity and these signs. This gives a triple nest despite the absence of real directional roots. For the final row the independent program `09-certify.py` gave six unnested compact ovals, with no unbounded components. The total of 20 directional roots alone would have allowed eleven.

A further counterexample from slot 08 excludes a bound of sixteen on the number of saddle directions alone. The exact output for

```sh
python3 work/2001-1/experiments/10-directions.py 49 -85 30 299 -16 -34 -148 282 292 -11 223 -476 -1 -20 -12 106 -125 48
```

has 17 saddles, one definite node, negative top Hessian and both genericity checks passed. It gives \(a-b=9\), which by itself does not distinguish nine unnested ovals from ten outer ovals with one inner.
