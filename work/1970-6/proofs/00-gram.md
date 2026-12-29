# [1970-6](../../../catalog/1970/1970-6.json) · One combination for all 81 forms

**Coordinator check, 29 December 2026.** Under the assumptions of [16-five](../attempts/16-five.md), write \(G(k)\) for the left side of (1) minus its right side in [00-dual](../attempts/00-dual.md), with \(w=L^2\exp(ik\cdot x)\). My independent [rational computation](../experiments/00-gram.py) gives the stronger uniform claim
\[
                  2G(1,0)+2G(0,1)+G(-1,1)>0 .
\]
The test uses coordinates in a reduced reciprocal basis. The stream is real with eigenvalue rescaled to one. Its active frequencies are on the five rows \(0,\pm1,\pm2\), at least one on row two, with at least three unoriented directions, and shortest reciprocal length at least \(1/5\). No amplitude or phase choices are made in the claim.

### Enumeration and polarization

Write the squared norm \(Q(m,n)=a m^2+2bmn+cn^2\), with \(0\le 2b\le a\le c,\ a\ge 1/25\). Representatives on the unit shell with \(n=0,1,2\) have \(|m|\le 6\) since \(|m+bn/a|\le5\). Keep only \(m>0\) when \(n=0\). Enumerate every triple of representatives, solving the three linear equations for \((a,b,c)\) by integer determinants. For three distinct actual directions the system must be invertible, since otherwise a nonzero homogeneous binary quadratic vanishes on three projective points. Retaining the inequalities and a point on row two leaves 81 distinct forms. For a fixed Gram form include every possible representative, even one with vanishing amplitude. There are three to five.

For each \(k\), apply the two brackets by direct ordered convolution. Up to the common squared determinant of the reciprocal basis, the coefficient at \(j=k+p+q\) receives
\[
              [p,k]\,[q,k+p] H_p H_q ,
\]
where brackets are integer determinants. A nonzero sum \(p+q\) determines an unordered pair of unit vectors. If the sum is zero all contributions are linear in \(m_p=|H_p|^2\) since the stream is real. Thus summing squared moduli against \(1/Q(j)-1\) gives a quadratic form in the masses, independent of phases. The zero mode of \(w\) vanishes. To recover its whole energy matrix, compute the form for unit coefficients on one pair of opposite waves at a time and then on two such pairs at a time. Subtract the corresponding diagonals from each two-pair result and halve. This recovers the off-diagonal entries.

### Minimum test

Form the indicated linear combination \(T\) of the three symmetric matrices. Check \(x^TTx>0\) on the closed simplex \(\sum x_i=1,\ x_i\ge0\). Diagonals must be positive. In dimension two this suffices if the off-diagonal entry is nonnegative, and otherwise we also require the determinant to be positive. In larger dimension, if the minimum is nonpositive choose a minimizer with the smallest possible support \(F\). The stationary equations on its face give
\[
                      T_Fx=c\mathbf1,\qquad\mathbf1^T x=1
\]
on the restricted coordinates, with \(c\le0\) and \(x>0\). A nonnegative row rules this out by the positive diagonal.

A singular bordered system can also be skipped. Indeed any homogeneous solution \((v,d)\ne0\) gives \(d=x^TT_Fv=c\mathbf1^Tv=0\), so \(v\ne0\). Moving along this vector reaches a proper face without changing the value. This contradicts minimal support. For each remaining face the script tests the unique solution by rational elimination. The test excludes a nonpositive minimum for all 81 forms.

Run from the repository root.

~~~sh
python3 -B work/1970-6/experiments/00-gram.py
~~~

This supplies a direct check independent of the subdivisions used by [16-five](../attempts/16-five.md). Application of the resulting strict dual inequality requires the density and endpoint conclusions cited in [00-dual](../attempts/00-dual.md).
