# Independent audit of the ten compact ovals

[07-triple](../attempts/07-triple.md), versions 3b8bc4b9caf98122 and 4fe3626c90be3b8f. Pass as a candidate lower bound of ten. Neither exact maximality nor an explicit numerical value of the scale follows.

I differentiated the rescaled polynomial independently. Every term retained has weight 15, and each extra occurrence of \(x\) in the quintic adds one to the weight. The mixed term has coefficient \(X^2\) in the off-diagonal Hessian entry. The displayed factorization follows by expansion.

From the raw entries \(AC-B^2\), I evaluated each subdivided side at affine parameters \(j/4\), \(0\le j\le4\), and inverted the matrix \(\binom4k(j/4)^k(1-j/4)^{4-k}\) over the rationals. Upper bounds rounded upward for the largest Bernstein coefficient by side were
\[
 (-369,-.0315,-.780,-.0402),\qquad
 (-294,-.00782,-.0001864,-5.36).
\]
The two longer vertical sides for the remaining boxes gave bounds \(-.0323,-.0948\). The row estimate uses \((z+1)^2\ge9/16\). All four discriminants are strictly negative, including the third below \(-1.0236\cdot10^{-22}\). Direct witness values exceed .075, .099, \(2.39\cdot10^{-9},7.81\cdot10^{-11},5.82\cdot10^{-11}\), respectively. Touching sides are negative, so they cannot join positive components.

I independently checked the nine alternating signs using the homogeneous product. The degree-eight product has all eight roots simple. Euler homogeneity gives the determinant \(4(5gg''-4(g')^2)\) in the chart, strictly negative by distinct real factors, extending to the vertical direction by changing chart. Thus each closed bounded lens has positive distance from \(Z=0\), including both tips. Gaps of strictly negative product and a small nonzero lower cutoff in \(|Z|\) justify the three disjoint compact barriers. The two finite tail points have opposite definite signs as claimed. Fixing them first permits strict separation from the shrinking local rectangles.

The generic quadratic perturbation can be made after fixing the scale. Sard applies to the difference of the rank-one inclusion and the Hessian map on their product, with rank zero excluded by the dimension of the image of the Hessian map. Negative leading determinant bounds all positive regions. Each regular zero circle has a connected positive collar, and each positive component has some boundary. Hence ten distinct positive components force at least ten compact circles.
