# [1970-6](../../../catalog/1970/1970-6.json) · Five rows at small horizontal spacing

29 December 2026. **Candidate lemma.** Normalize the eigenvalue to one as in [00-dual](00-dual.md). Suppose the reciprocal lattice has vectors
\[
 (r,0),\ (s,b),\qquad 0<r\le1/5,\quad |s|\le r/2,\quad 0<b\le1/2,
\]
and all active modes of a real non-shear eigenfunction have heights in \(\{0,\pm b,\pm2b\}\). Then a compact negative test exists, hence there are conjugate times to zero with bounded gaps. This concerns the small-spacing case of the [five-row reduction](00-five-rows.md). The only computation is a three-parameter dyadic interval certificate in [17-five.cpp](../experiments/17-five.cpp).

## Reduction

Reflect horizontally to arrange \(s\ge0\). Normalize \(\int H^2=1\) with area average and use
\[
 t=\sqrt{1-4b^2},\quad x=\sqrt{1-b^2},\qquad
 p_1,\ldots,p_5=(1,0),(x,b),(-x,b),(t,2b),(-t,2b)
\]
as representatives modulo sign. Give them masses \(m_i=2|H_{p_i}|^2\), zero if absent. If \(t=0\), assign the single vertical pair to just one representative and set the other mass zero.

For horizontal modulation, [17-square, (1)](17-square.md) implies
\[
 4\sum_i m_i p_{i,x}^2p_{i,y}^2
 \le (1+r^2)\sum_i m_i p_{i,y}^2
\]
if no negative test exists. This implication also holds if the left side vanishes or there are only two active directions, by the displayed quadratic in that note. Since \(x\ge t\) and the right-hand sum is positive, \(4t^2\le1+r^2\). Hence it suffices to treat the box
\[
            0\le r\le.20,\qquad 0\le s\le.10,\qquad 0\le t\le.51.
\]

## A matrix for each direction

For each of \(k=(r,0),(s,b)\) let \(e=k/|k|\), \(g=e^{ik\cdot y}\) in spatial variable \(y\), and \(L=J\nabla H\cdot\nabla\). Use
\[
 w=L^2g/|k|,\qquad
 G(k)=\sum_{h\ne0} (|h|^{-2}-1)|\widehat w_h|^2.
\]
By [00-dual](00-dual.md), \(G(k)>0\) suffices. With determinant notation \([p,q]\), define
\[
\begin{split}
 E(P,Q)&=[P,k+Q][Q,e]+[Q,k+P][P,e],\\
 U(z)&=\frac{1}{\max(z,\lfloor 2^{32}/5\rfloor/2^{32})}-1,\\
 M_{ij}(k)&=(1-|k|^2)[p_i,e]^2[p_j,e]^2\\
 &\quad+\sum_{P=\pm p_i,\ Q=\pm p_j,\ P+Q\ne0}
 \frac{U(|k+P+Q|^2)E(P,Q)^2}{8(1+\mathbf1_{i=j})}.
\end{split}
\]
Then \(G(k)\ge m^T M(k)m\). Indeed the coefficient at \(k\) is \(-|k|\sum_i m_i[p_i,e]^2\), giving the first term. A nonzero sum \(P+Q\) fixes its unordered pair on the circle. The coefficient of \(w\) at \(k+P+Q\) is \(H_PH_Q E(P,Q)\) when the vectors are distinct, and half this when equal. Sharing the squared coefficient between both orderings in the distinct case and substituting \(|H_{p_i}|^2=m_i/2\) gives precisely the second term with a lower multiplier. The absent mean is harmless since \(E=0\) when \(k+P+Q=0\). In the duplicate case \(t=0\) we may define all entries involving the unused index arbitrarily. The code simply uses the same formula skipping opposite signs only at equal indices. For interval purposes the first direction is taken as \(e=(1,0)\) even at the added endpoint \(r=0\).

## Certificate

For each box form an entrywise lower bound for \(M((r,0))+M((s,b))\), further replacing positive off-diagonal entries by zero. Because the masses are nonnegative, positive definiteness of this lower matrix suffices. Eliminate its first diagonal entry \(a>0\) by completing the square and subtracting \(vv^T/a\) from the trailing block, where \(v\) is the rest of the first column. Round those subtractions upward in magnitude. All off-diagonal entries stay nonpositive, and each rounded Schur complement is below the exact one entrywise. For rigor, run the inference backwards: positivity on nonnegative vectors for the rounded smaller matrix implies it for the unrounded Schur complement. Completing the square then gives positivity on nonzero nonnegative vectors in the larger dimension. This suffices at every step. It also implies positive definiteness for the clipped matrices because taking coordinatewise absolute values cannot increase their quadratic forms.

The code represents intervals by inclusive endpoints in units of \(2^{-32}\). Products use four signed wide products and outward shifting, using C++20 signed arithmetic shift. The reciprocal uses positive integer division on reversed endpoints. The square root uses a binary search for the integer floor, with one extra upper unit. The stopping test checks each pivot exceeds \(\lfloor 2^{32}/1000\rfloor\) grid units and the subtraction amounts are bounded. It bisects a longest side when inconclusive. Assertions and the signed arithmetic sanitizer are enabled.

Run from the experiments directory with a compiler supporting signed 128-bit integers:

```sh
clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all 17-five.cpp -o five
./five
```

My run reported `666 boxes, min pivot 5905346 / 2^32`. Thus at least one direction has strictly positive gain throughout the box. This result uses the common density, harmonic and endpoint arguments. It requires independent checking of the matrix normalization and interval implementation.
