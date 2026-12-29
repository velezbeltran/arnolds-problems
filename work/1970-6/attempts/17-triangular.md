# [1970-6](../../../catalog/1970/1970-6.json) · All higher eigenvalues on the triangular torus

29 December 2026. **Candidate theorem.** Let the reciprocal lattice have a basis of unit vectors at angle \(120^\circ\). Every non-shear Laplace eigenfunction with eigenvalue \(\lambda>1\) gives a compact negative Euler index test, hence conjugate times to zero with bounded gaps. This applies to arbitrary multiplicity and arbitrary real coefficients. The first eigenspace is excluded.

The dual test and the affine bound for the inverse Laplacian below are due to the coordinator. Here averaging over three directions makes the derivative cost especially simple.

## Dual estimate

As in [17-variance](17-variance.md), dilate lengths by \(\sqrt\lambda\), normalize the real stream \(H\) to have mean square one, write \(X=J\nabla H\), \(L=X\cdot\nabla\) and use area averages. By the density and harmonic argument in that note it suffices that for some smooth \(w\) in the image of \(L\),
\[
                  \langle w,(-\Delta)^{-1}w\rangle>\|w\|^2.          \tag{1}
\]
Indeed \(h=(-\Delta)^{-1}w\) has \(\|\nabla h\|^2=\langle w,h\rangle\), and \(w\) is orthogonal to the orbit invariants, so the squared norm of the noninvariant part of \(h\) is at least \(\langle w,h\rangle^2/\|w\|^2\).

For a unit direction \(e\) on the original shortest shell put \(d=1/\lambda\), \(g=e^{i\sqrt d e\cdot x}\), \(u=e\cdot X\), \(s=\|u\|^2\), \(A=LX=\nabla F\) with \(F=(|\nabla H|^2+H^2)/2\), and \(b=e\cdot A\). Use
\[
                   w=L^2g=g(i\sqrt d b-d u^2).
\]
At the frequency of \(g\) the coefficient is \(-ds\). Using the exact inverse there and \(1/x\ge1-x/4\) elsewhere on positive modes (the mean vanishes), the left side minus the right side of (1) is at least
\[
                   d(1-d/2)^2s^2-\|\nabla w\|^2/4 .               \tag{2}
\]
Differentiation and integration by parts give
\[
 \|\nabla w\|^2/d=\|\nabla b\|^2+
 d\left(\tfrac43\|u\|_4^4+\|b\|^2-4\int u^2\partial_e b\right)
 +d^2\|u\|_4^4 ,
\]
where \(\|\nabla(u^2)\|^2=4\int u^2|\nabla u|^2=\tfrac43\int u^4\) by \(-\Delta u=u\).

## Directional average

Write an overbar for the arithmetic mean over three unoriented shortest directions. On even polynomials of degree at most four this is the circular mean, by summing the second and fourth harmonics. In particular \(S=\overline{s^2}\ge\bar s^2=1/4\). The fourth moment tensor is \((\delta_{ij}\delta_{kl}+\delta_{ik}\delta_{jl}+\delta_{il}\delta_{jk})/8\), giving
\[
 \overline{\int u^2\partial_e b}
 =\tfrac18\int (|X|^2\Delta F+2X^T DA X)
 =-\tfrac14\|A\|^2.                                               \tag{3}
\]
Indeed \(\int X\cdot LA=-\|A\|^2\). To check the other term, take independent unit frequencies \(p,q\) with probabilities \(|H_p|^2\), and write \(t=p\cdot q\). A nonzero sum of two unit vectors fixes its unordered pair. At a sum of distinct nonopposite vectors the coefficients of \(|X|^2,F\) are \(-2t H_pH_q,(1-t)H_pH_q\) respectively. Equal or opposite vectors give no contribution to \(\Delta F\). Hence
\[
 \int |X|^2\Delta F=2\mathbb E[t(1-t^2)]=0,\qquad
 \|A\|^2=\mathbb E[1-t^2]\le1/2,\qquad
 \|DA\|^2=2\mathbb E[(1-t^2)^2]\le1 .
\]
Here odd terms vanish by reflection, and \(\mathbb E t^2=\operatorname{tr}((\mathbb E pp^T)^2)\ge1/2\). The same pair uniqueness gives \(\|u\|_4^4\le3s^2\) by splitting off the zero coefficient of \(u^2\) and applying Cauchy to at most two ordered pairs at every other frequency.

Consequently
\[
 \overline{\|\nabla w\|^2}/d\le\tfrac12+d(4S+3/4)+3d^2 S.
\]
The mean of (2) is positive if \((4-8d-2d^2)S>1/2+3d/4\), which holds for \(d\le1/6\). This covers every shell from 7 onwards.

## Direct check at 3 and 4

In original basis coordinates write \(Q(i,j)=i^2-ij+j^2\), and denote the ordinary integer determinant by brackets. Enumerating \(-2\le i,j\le2\) gives all shells \(1<\lambda<6\), since \(Q\ge3\max(i^2,j^2)/4\). The following are representatives modulo sign:
\[
 K=\{(1,0),(0,1),(1,1)\},\quad
 R_3=\{(1,-1),(1,2),(2,1)\},\qquad R_4=2K .
\]
Use the exact left minus right of (1), summed over \(k\in K\), and divide by \((\sqrt3/(2\lambda))^4\) to remove the four physical determinants' scale. For \(p,q\in R_\lambda\) set \(m_p=2|H_p|^2\), now labeling coefficients by the original vectors. The result is \(\sum_{p,q}m_pm_q B_{pq}\), with
\[
\begin{split}
 E_k(r,t)&=[r,k][t,r+k]+[t,k][r,t+k],\\
 C_k(r,t)&=\left(\frac{\lambda}{Q(k+r+t)}-1\right)
             \frac{E_k(r,t)^2}{2(1+\mathbf 1_{r=t})},\\
 B_{pq}&=\sum_{k\in K}\left((\lambda-1)[p,k]^2[q,k]^2+
       \tfrac14\sum_{\epsilon,\eta=\pm1} C_k(\epsilon p,\eta q)\right).
\end{split}
\]
Set \(C_k=0\) for \(r+t=0\) or \(k+r+t=0\). The former contributes the first term of \(B\) by summing the amplitude before squaring. The latter is the absent mean. In fact \(L\) acting on a mode \(k\) gives coefficients proportional to \(-[r,k]H_r\) at \(k+r\). Applying it twice and combining the two orders gives \(E_k\), halved when equal. For distinct vectors the squared term is shared between the two ordered pairs. By chord uniqueness these account for every remaining frequency.

By the sixfold symmetry and symmetry in \(p,q\), all diagonal entries agree and all off-diagonal entries agree. Substitution of the first and second representatives in each list gives

| \(\lambda\) | diagonal | off diagonal |
|---|---:|---:|
| 3 | \(50382/1729\) | \(-2943/364\) |
| 4 | \(22928/273\) | \(-464/5187\) |

Each matrix is strictly diagonally dominant with positive diagonal, proving (1) in at least one direction. This completes the argument subject to the common density, harmonic index and endpoint facts.
