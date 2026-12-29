# [1970-6](../../../catalog/1970/1970-6.json) · A reciprocal-space test and a universal cutoff

29 December 2026 · Candidate theorem. Let \(\sigma_2\) be the second minimum of the reciprocal lattice of a flat two-torus, using waves \(e^{ik\cdot x}\). Every real non-shear Laplace stream of eigenvalue
\[
                     \lambda\ge 14\sigma_2^2
\]
has a negative index test of compact time support. Thus its positive times conjugate to zero have bounded gaps by the [index and endpoint argument](../paper.tex). This strengthens the [large-eigenvalue argument](17-variance.md) of 17 using the same frame and pressure identities with a different test. I use the density argument of [17-essential](17-essential.md). The cutoff is sufficient only. No assertion of sharpness or priority is intended.

## Dual form

Use the scaling of [17-variance](17-variance.md) so that \(-\Delta H=H\) and the spatial average of \(H^2\) is one. Write \(X=J\nabla H,\ L=X\cdot\nabla,\ A=LX\), with \(P\) the orthogonal projection in \(L^2\) onto the invariant functions. All spatial integrals use area average. It suffices to exhibit a mean-zero \(w\) perpendicular to the invariants with
\[
              \langle w,(-\Delta)^{-1}w\rangle > \|w\|^2.             \tag{1}
\]
In fact set \(h=(-\Delta)^{-1}w\). Then
\[
 \|(1-P)h\|^2\ \ge\ |\langle w,h\rangle|^2/\|w\|^2
 >\langle w,h\rangle=\|\nabla h\|^2 .
\]
This is the relaxed criterion of [18-cover](18-cover.md), with the non-shear density and small temporal frequency argument as in [17-variance](17-variance.md). The application includes complex test functions by taking real and imaginary parts.

For a reciprocal vector \(k=\rho e\) of the rescaled torus, \(|e|=1,\rho>0\), use
\[
 d=\rho^2,\quad g=e^{ik\cdot x},\quad u=e\cdot X,\quad a=e\cdot A,
 \quad s=\int u^2,\qquad w=L^2g=g(i\rho a-d u^2).
\]
The vector \(w\) is orthogonal to the invariants by skew symmetry and has coefficient \(-ds\) at \(k\). For \(x>0\),
\[
               4(1/x-1)=-x+(2-x)^2/x.
\]
Retain the last positive term at \(k\) only, with \(x\) the squared wave number. By Parseval, (1) follows if
\[
                    (2-d)^2s^2>\|\nabla w\|^2/d.                     \tag{2}
\]
Direct differentiation and one integration by parts give
\[
 \|\nabla w\|^2/d=\|\nabla a\|^2+
 d(\|a\|^2+4B/3+4C)+d^2 B,\qquad
 B=\int u^4,\quad C=\int a\,\partial_e(u^2).
\]
Indeed the two squares are \(\|\nabla a-deu^2\|^2+d\|ea+\nabla(u^2)\|^2\). Also \(\int3u^2|\nabla u|^2=\int u^4\) by the eigenfunction equation.

## Moment estimates

Choose independent unit wave numbers \(p,q\) with law \(\mu(p)=|H_p|^2\). Set \(c=p\cdot q\). Then
\[
 \|A\|^2=1-\mathbb E c^2\le 1/2,\qquad
 \|\nabla A\|^2=2\mathbb E(1-c^2)^2\le1.
\]
Indeed \(A=\nabla((|\nabla H|^2+H^2)/2)\). A nonzero sum \(p+q\) of two unit vectors determines the unordered pair. For distinct vectors its coefficient in \(A\) is \(i(p+q)(1-c)H_pH_q\). Equal or opposite pairs give zero. Counting both orders and using symmetry under \(p\mapsto-p\) yields the identities. The trace-one matrix \(\mathbb E pp^T\) has squared Frobenius norm \(\mathbb E c^2\ge1/2\).

Write \(p=(x,y),q=(x',y')\) in the orthonormal frame \((e,Je)\). Thus \(s=\mathbb E y^2\). The same unique-pair argument for \(u^2\) gives \(B\le 3s^2\). Its constant coefficient contributes \(s^2\) to the squared norm, the remaining terms contribute at most \(2s^2\) by Cauchy on pairs. Also,
\[
 C=-\mathbb E[(x+x')^2(1-c)yy']
   =2\{s v-m n\},\qquad v=\mathbb E x^2 y^2,\ m=\mathbb E xy,\ n=\mathbb E xy^3 .
\]
For the first equality, the coefficient of \(\partial_e(u^2)\) at a nonzero sum of distinct waves is \(-2i(x+x')yy' H_pH_q\), and the other pairs give no contribution to \(C\). For the second, terms odd in one whole vector integrate to zero, and \(\mathbb E x^3y=m-n\).

Put \(h_0=n-m/2\). Then
\[
 h_0^2\le v\,\mathbb E(y^2-1/2)^2=v(1/4-v),\qquad
 -2mn=h_0^2-(m+h_0)^2 .
\]
Since \(v\le s\) and \(v\le1/4\), it follows that \(C\le2sv+v(1/4-v)\le s/2\).

## Combining directions

Let \(a_1,a_2\) be shortest independent reciprocal vectors in the rescaled lattice, ordered by length. Choose their signs with \(b=a_1\cdot a_2\ge0\). Then \(2b\le |a_1|^2\) by comparison with \(a_2-a_1\). Consequently all of \(a_1,a_2,a_1-a_2\) have squared length at most \(2\sigma_2^2/\lambda\le D=1/7\). There are nonnegative weights on their unit directions satisfying
\(\sum t_e ee^T=I\), as witnessed by
\[
 \det(a_1,a_2)^2 I=(|a_2|^2-b)a_1a_1^T+(|a_1|^2-b)a_2a_2^T+
                           b(a_1-a_2)(a_1-a_2)^T .
\]
This is the frame used in [17-variance](17-variance.md). We have \(\sum t_e=2,\ \sum t_e s=1,\ S=\sum t_e s^2\ge1/2\).

If (2) fails in all directions, summing the bounds yields
\[
 (2-D)^2 S\le 1+D(1/2+4S+2)+3D^2S .
\]
This is impossible since
\[
 (4-8D-2D^2)S -1-5D/2\ge 1-13D/2-D^2=5/98>0.
\]
Thus a strict test exists. This proof also applies whenever the given lattice admits any such frame supported on squared lengths at most \(\lambda/7\) before rescaling.
