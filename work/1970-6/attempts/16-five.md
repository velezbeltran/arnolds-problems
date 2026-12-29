# [1970-6](../../../catalog/1970/1970-6.json) · Finite five-row reduction

29 December 2026. **Candidate computer-assisted proof.** On any flat torus after normalizing a Laplace stream to \(-\Delta H=H\), take a reduced reciprocal basis \(a_1,a_2\) as in [00-five-rows](00-five-rows.md). Suppose \(|a_1|\ge1/5\), the active indices have vertical coordinate in \(\{0,\pm1,\pm2\}\), at least three unoriented directions are active, and at least one active index has vertical coordinate two. Then the corresponding Euler flow has bounded gaps in times conjugate to zero. There is no amplitude, phase or parity requirement. The proof is independent of the square-shear or equal-pair numerics. It uses the analytic [00-dual criterion](00-dual.md) (via the density and endpoint arguments of [the draft](../paper.tex)) and a short rational computation. If the second row is absent the three-row test [16-rows](16-rows.md) applies except for equilateral directions.

## Enumerate reduced bases

Write \(Q(m,n)=A m^2+2Bmn+Cn^2\) for the Gram form, so \(0\le2B\le A\le C,\ 25A\ge1\). At \(Q=1\) we have \(|m+nB/A|\le1/\sqrt A\) by completing the square, whence \(|m|\le6\). Take all points with this bound and \(0\le n\le2\), requiring \(m>0\) when \(n=0\). Each admissible spectrum contains three representatives including one in the second row. Their conditions \(Q=1\) determine the three coefficients uniquely: a nonzero homogeneous binary quadratic has at most two distinct projective zeros. Thus exact enumeration of the triples by Cramer's rule gives a finite list independent of the original real metric. For each resulting form take **all** the listed points at \(Q=1\), allowing amplitudes to vanish. Any possible points in further rows are inactive by hypothesis.

## Exact quadratic test

For each \(k=(1,0),(0,1),(-1,1)\) in the reduced basis use \(w=L^2e^{ik\cdot x}\) with \(L=J\nabla H\cdot\nabla\). Normalize \(\sum |H_p|^2=1\) over both signs. On representatives let \(v_p=2|H_p|^2\). Then
\[
 \frac{\langle w,(-\Delta)^{-1}w\rangle-\|w\|^2}
 {|\det(a_1,a_2)|^4} = v^T D(k)v,
\]
\[
 D_{pq}(k)=\left(\frac1{Q(k)}-1\right)[p,k]^2[q,k]^2
 + \sum_{r=\pm p,\ t=\pm q}'\left(\frac1{Q(k+r+t)}-1\right)
 \frac{\big([r,k][t,k+r]+[t,k][r,k+t]\big)^2}{8(1+\mathbf1_{r=t})}.
\]
Brackets denote the integer determinant, omitting \(r+t=0\) and \(k+r+t=0\) from the sum. This is the same computation as in [17-triangular](17-triangular.md) for an arbitrary Gram form. Each application of \(L\) contributes minus a physical determinant times the stream coefficient. At frequency \(k\) the opposite pairs sum before squaring to give the first term. At any other frequency a chord of a circle with prescribed nonzero midpoint is unique up to exchanging its ends. Thus for distinct \(r,t\) the two orders add before squaring and the result is equally shared by two ordered entries. There is also a factor \(1/4\) for converting squared amplitudes to \(v_p v_q\). For \(r=t\), one instead halves the displayed numerator inside the square without sharing the resulting squared term. Frequency zero vanishes by skew symmetry.

## Verification and scope

Run `python3 work/1970-6/experiments/16-five.py` from the root with the standard library. The output `81 409 72` gives the number of Gram forms, total number of accepted simplices, and largest count at any one form. All arithmetic is rational. The domain of \(v\) is the closed probability simplex. On each subsimplex the verifier stores the matrices of \(D(k)\) in its vertex coordinates; if any one has all entries strictly positive then its form is positive on that subsimplex. Otherwise bisect a longest Euclidean edge. The child matrices replace the corresponding column by the average of the two columns and then the row by the average of the two rows **after** that column change, giving exactly the vertex congruence. Both children are checked; the process raises an exception on reaching depth 24 without acceptance. The accepted counts therefore prove a strict dual witness for every \(v\). No assumption is made about whether the remaining supports outside these hypotheses have positive tests.
