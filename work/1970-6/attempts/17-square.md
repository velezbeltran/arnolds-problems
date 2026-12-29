# [1970-6](../../../catalog/1970/1970-6.json) · Square tori, arbitrary multiplicity

29 December 2026. **Candidate theorem.** On the square torus of periods \(2\pi\), every real Laplace eigenfunction with at least three active unoriented directions gives a compact negative Euler index test, hence conjugate times to zero with bounded gaps. In combination with the separate two-wave and shear analyses this would leave just the shears and the equal-amplitude two-wave fundamental eigenfunctions without conjugate points. The proof here is independent of the two-wave estimates.

## A modulated derivative

As in [17-variance](17-variance.md), dilate lengths by \(\sqrt\lambda\), where \(\lambda\) is the original eigenvalue, and normalize the stream \(H\) to have mean square one. Write \(X=J\nabla H\), \(L=X\cdot\nabla\), \(P\) for orthogonal projection onto the orbit invariants. All norms use spatial average. The low-frequency criterion there, using the density proof of [17-essential](17-essential.md), suffices with a complex function \(h\) such that
\[
 Q(h)=\|\nabla h\|^2-\|(1-P)h\|^2<0 .
\]
In brief, density allows \(h=Lz+b\) with smooth \(z,b\), \(Lb=0\). The harmonic index on \(z+b/(i\omega)\) tends to \(Q(h)\) at zero frequency, after which a long temporal cutoff works.

Take any reciprocal vector \(\rho e\) with \(e\) unit and \(\rho>0\). Define
\[
 g=e^{i\rho e\cdot x},\qquad u=\partial_{Je}H,\quad \psi=\partial_e u,\quad
 s=\|u\|^2,\quad v=\|\psi\|^2,\quad d=\|(1-P)(g\psi)\|^2.
\]
Here \(v>0\) since at least three directions occur. As \(Lg=-i\rho gu\), we have \(P(gu)=0\). Both \(u,\psi\) have eigenvalue one. For a real scalar \(\alpha\), expanding the square and integrating \(\int u\partial_e\psi=-v\) gives
\[
 \rho^{-2}Q\big(g(u+i\alpha\rho\psi)\big)=s-4\alpha v+\alpha^2((1+\rho^2)v-d).
\]
The cross term in the noninvariant norm vanishes since \(gu\) is already noninvariant and \(u,\psi\) are real. Thus if no negative test exists, every such reciprocal vector satisfies
\[
                4v\le s(1+\rho^2-d/v).                     \tag{1}
\]

## The gain from advection

Use the probability law \(\mu(p)=|H_p|^2\) on the unit circle, with \(N\) active signed frequencies. In the frame \((e,Je)\) write \(p=(\cos\theta,\sin\theta)\), \(z=\cos\theta\sin\theta\), \(a=|\mathbb E e^{2i\theta}|\), independent of frame in the case of \(a\). Thus \(v=\mathbb E z^2\). Put \(W=L\psi\). Since \(L(g W)\) is orthogonal to the invariants,
\[
 d\|L(g W)\|^2\ge |\langle g\psi,L(g W)\rangle|^2\ge\|W\|^4
\]
by taking real parts and integrating by parts. For independent directions \(p,q\) (angles \(\theta,\theta'\)), Fourier expansion gives
\[
 \|W\|^2=\tfrac12\mathbb E[\sin^2(\theta-\theta')(z-z')^2],\qquad
 \|\nabla W\|^2=2\|W\|^2 .
\]
Indeed the coefficient at a nonzero sum of two distinct directions is, up to sign, \(\det(p,q)(z-z')H_pH_q\), since the chord with given nonzero midpoint is unique. Equal or opposite vectors contribute zero. Ordered pairs count each nonzero contribution twice. The term \(2p\cdot q\) in \(|p+q|^2\) cancels by \(p\mapsto-p\). Expanding \(2\sin^2 t=1-\cos 2t\) now gives
\[
 2\|W\|^2= v-(\mathbb E z)^2+|\mathbb E z e^{2i\theta}|^2
 -\Re\big((\mathbb E z^2 e^{2i\theta})\overline{\mathbb E e^{2i\theta}}\big)
 \ge (1-a)v-(\mathbb E z)^2+4v^2 .
\]
Here the imaginary part in the absolute square equals \(2v\).

By Cauchy applied in any fixed unit direction, \(\|X\|_\infty^2\le N(1+a)/2\), since the largest eigenvalue of \(\mathbb E pp^T\) is \((1+a)/2\). Therefore
\[
 \|L(gW)\|^2=\|LW\|^2+\rho^2\|u W\|^2
 \le N(1+a)(1+\rho^2/2)\|W\|^2.
\]
Together, also trivially if \(W=0\), these imply
\[
 \frac d v\ge
 \frac{1-a+4v-(\mathbb E z)^2/v}{2N(1+a)(1+\rho^2/2)} .       \tag{2}
\]

## Four reciprocal directions

Take the axes (pair 1) and diagonals (pair 2), with squared lengths \(j/\lambda\) in pair \(j\). In each pair use whichever direction has smaller \(s\). With \(A+iB=\mathbb E e^{2i\theta}\) in the standard axes, the two selected directions satisfy
\[
 2s_1=1-|A|,\quad 2s_2=1-|B|,\quad
 v_1+v_2=1/4,\quad (\mathbb E z_1)^2+(\mathbb E z_2)^2=a^2/4 .
\]
These follow by rotating through \(\pi/4\). Summing (1) after doubling gives, with \(a=\sqrt{A^2+B^2}\),
\[
 \frac3\lambda\ge a+(1-a)\left(\frac{d_1}{v_1}+\frac{d_2}{v_2}\right).       \tag{3}
\]
Separately \(8v_j\le1+j/\lambda\).

Suppose \(\lambda\ge17\) and \(\lambda\ge2N+1\). Then \(a\le3/17<1/5\) and both \(v_j\ge(1-2/17)/8>1/10\). Thus by (2) and (3)
\[
 \frac3\lambda\ge a+\frac{(1-a)(3-2a-5a^2/2)}{2N(1+a)(1+1/\lambda)}
 \ge \frac{3}{2N(1+1/\lambda)}.
\]
Indeed \((1-a)/(1+a)\ge1-2a\) and \(3-2a-5a^2/2\ge3-5a/2\), so the numerator after division by \(1+a\) is at least \(3-8.5a\), and \(2N\ge12\). But \(\lambda^2>2N(\lambda+1)\), a contradiction.

## Small shells

There are at most \(4\lfloor\sqrt\lambda\rfloor+2\) integer points on the original frequency circle, by fixing the first coordinate. Hence \(\lambda>2N\) for \(\lambda\ge73\). The complete list below 73 with at least three directions and either \(\lambda<17\) or \(\lambda\le2N\) is \(5,10,13\). For reproducibility the following bounds even count inactive frequencies.

```python
for l in range(1,73):
    n = sum(x*x+y*y == l for x in range(-8,9) for y in range(-8,9))
    if n >= 6 and (l < 17 or l <= 2*n):
        print(l,n)
```

On each of these shells \(v_1\) is independent of the amplitudes. At 5 and 13 its values \(4/25,36/169\) both violate \(8v_1\le1+1/\lambda\). At 10 we have \(v_1=9/100\), hence \(v_2=16/100\), violating \(8v_2\le1+2/\lambda\). This proves the stated theorem subject to the common density, index and endpoint results.
