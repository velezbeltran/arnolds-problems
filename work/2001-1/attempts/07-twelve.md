# Twelve affine components for a quintic Hessian

[2001-1(b)](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate lower bound, 2026-12-29 UTC.** We construct a quintic Hessian with eight compact smooth components and four unbounded smooth components. The upper bound from [the normalization argument](07-affine-bound.md) is fourteen. The first unresolved step is whether thirteen is possible. For compact components alone the earlier [nine-oval construction](07-patchwork.md) does better.

[Ortiz-Rodríguez–Sottile, Figures 3–4](https://arxiv.org/pdf/math/0504040#page=6) give examples with eight compact components or six compact plus four unbounded. We use triangular patchworking in the spirit of [Bertrand–Brugallé, §§2–3](https://arxiv.org/pdf/0904.4652) and the elementary chart and gluing argument of [07-forest](07-forest.md). No claim of priority is made.

## Construction

For all sufficiently small positive \(t\), take
\[
 f=xy\left[1+t(x-y)-t^3(x^2+y^2)+t^6(x^3-y^3)
       +t^{-5}(xy+x^2y-xy^2)\right]
   +\tfrac12t^{11}(x^3-y^3)+\tfrac9{20}t^{17}(x^5-y^5).
\]
In the notation of [07-forest](07-forest.md), write \(uv\) for the translated exponent \((u,v)\). The mixed monomial coordinates \(m_{uv}\) include the signs of the bracketed coefficients. The lower triangles are the following four in order, their reflections across \(u=v\) in reverse order, and a ninth triangle \(T_*\). The table gives the slopes and intercept \((s,r,m)\) of the supporting plane, and the determinant of the limiting matrix for twice the Hessian.

|Triangle|Vertices in order|\((s,r,m)\)|Determinant|
|---|---|---|---:|
|\(T_1\)|30 20 21|\((3,-8,-3)\)|2304|
|\(T_2\)|20 10 21|\((2,-8,-1)\)|96|
|\(T_3\)|10 00 21|\((1,-7,0)\)|32|
|\(T_4\)|21 00 11|\((0,-5,0)\)|128|
|\(T_*\)|11 21 12|\((0,0,-5)\)|2048|

Indeed direct substitution gives strict positive gaps for every other mixed point on each plane. The triangles are primitive and cover the total area. The pure point \((2,-1)\) has gap zero at the first two planes only and \((4,-1)\) at the first only, the remaining gaps being positive, with reflected statements for the other two pure points. Thus each new leading Hessian term comes from one of these two points paired with 21, or by reflection. These pairs add \(12\) to the diagonal at 20 and \(36\) at 30, with the same changes at 02 and 03. To check, differentiating the pure powers twice contributes factors \(6/2\) and \(20\cdot9/20\), respectively. The term indexed 21 has second derivative in \(y\) with coefficient 2, and we use twice the Hessian. The signs of both partners reverse under reflection. Hence the modified diagonal entries are \(-6,4\), respectively.

For clarity, the limiting matrices in the stated order are
\[
 \begin{pmatrix}4&-24&-24\\-24&-6&-24\\-24&-24&-48\end{pmatrix},
 \quad
 \begin{pmatrix}-6&-12&-24\\-12&-8&-20\\-24&-20&-48\end{pmatrix},
 \quad
 \begin{pmatrix}-8&-4&-20\\-4&-2&-12\\-20&-12&-48\end{pmatrix},
\]
\[
 \begin{pmatrix}-48&-12&-32\\-12&-2&-8\\-32&-8&-24\end{pmatrix},
 \quad
 \begin{pmatrix}-24&-32&-32\\-32&-48&-32\\-32&-32&-48\end{pmatrix}.
\]
All have signature \((1,2)\) by the determinants and a negative diagonal entry. Thus each yields one smooth projective circle. Consecutive triangles of the eight-term chain cross on their common edge in two simple points, by negative edge minor. Both edges attaching \(T_*\) to the chain have negative definite restriction. On the top boundary \(u+v=3\) there are two simple points on 30–21 and two on 03–12, with none on 21–12. These four points are the marks corresponding to infinity. All diagonal entries are nonzero.

## Gluing rule

On an edge \(a,b\) between triangles with opposite vertices \(p,q\), denote the two matrices by \(M_p,M_q\), and denote coordinate unit vectors by \(e_i\). Choose
\[
 r=-M_{ab}/M_{bb},\quad w=e_a+r e_b,
 \qquad L_p(z)=w^T M_p z,\qquad L_q(z)=w^T M_q z .
\]
The shared restriction has negative determinant and \(M_{bb}<0\), so \(w^TM_p w=w^TM_q w>0\). By the signature, neither linear functional vanishes on its conic, and their restrictions on the edge agree. On the first conic cut at the two edge roots, the two arcs are distinguished by the sign of \(m_p/L_p\), since the numerator has simple zeros just at the cuts. The analogous rule holds on the other conic.

The local gluing of [07-forest](07-forest.md) pairs arc ends across each root. With \(R=m_b/m_a\), the monomial identity there reads
\[
 (m_p/m_a)(m_q/m_a)=C t^\delta R^k,
 \qquad p+q=(2-k)a+kb,\qquad C=c_p c_q/(c_a^{2-k} c_b^k),
 \qquad \delta>0.
\]
Here \(c_i\) are the bracketed coefficient signs. Near each cut, \(L_p/m_a,L_q/m_a\) have the same nonzero sign by continuity and agreement at the root. Thus the two joined arcs have sign product \(\operatorname{sgn}(C R^k)\). Both roots \(R\) are negative on every shared crossing edge, because the three entries of its binary matrix are negative. Consequently the pairing is the same at both cuts of that edge.

For each of the two conics at a shared edge, call its other cut the pair of points on the next edge away from this one along the chain, using the marks at infinity in place of a missing next edge at either end. We must check that these two points lie on the same arc and that the two arcs carrying the other cuts are paired. The following table gives the linear coefficients in order \((p,a,b,q)\), with the first three used for \(L_p\) and last three for \(L_q\). The last two signs are those of the arcs carrying the other cuts.

|\(p,a,b,q\)|\(k\)|\(C\)|Linear coefficients|\(p\) arc|\(q\) arc|
|---|---:|---:|---|---|---|
|30 20 21 10|0|+1|\((-12,6,0,-2)\)|−|−|
|20 10 21 00|0|−1|\((-2,1/3,0,1)\)|−|+|
|10 00 21 11|1|+1|\((1,1,0,0)\)|+|−|
|21 00 11 12|3|−1|\((-4/3,2/3,0,-4/3)\)|−|−|

In the last row the coefficient sign must be computed using both sides of the chain. In detail,
\(C=c_{21}c_{12}c_{00}/c_{11}^3=-1\).
The reflected first three rows have the same \(C\) signs since reflection changes the signs at 30, 10, 21 but preserves those at 20, 00 and 11. The arc signs follow by setting \(m_a=0\) on the other cuts in the first two rows. In row three the \(p\) side has \(m_a=0\), and the \(q\) side has \(m_b=0\) with \(m_a/m_q<0\). In the last row both sides have \(m_b=0\), with \(m_a/m_p<0\) or \(m_a/m_q<0\), respectively. Hence the sign product in every row equals \(C(-1)^k\).

## Count

Start with the first circle carrying its two marks. Attaching the next circle along the two cuts replaces the two circles by two circles, since the same pairing holds at both roots. The table puts the two marks and the next cuts on a single resulting circle. Repeat. At each step the cuts on the incoming conic lie on a common arc away from its previous attachment. The other arc, after the previous gluing, now travels through all earlier marks. Its signs at the two new cut ends are unchanged. It follows inductively that there are eight circles in the assembled chain and all four marks belong to one of them. With the isolated circle from \(T_*\) there are nine. The chart convergence and compactness argument of [07-forest](07-forest.md) applies throughout, preserving the simple transverse intersections with infinity. Removing the four marked points replaces one circle by four unbounded affine components, giving twelve in total.

**Checks.** The supporting planes, gaps, determinants and linear coefficients were checked with integer and rational arithmetic. The asymptotic gluing argument requires independent verification. A separate exact sweep by reviewer 09 confirms the count at \(t=1/1000\). No uniform threshold on \(t\) is claimed.
