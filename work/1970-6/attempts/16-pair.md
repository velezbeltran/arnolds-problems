# [1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 · Two projected angular orders with arbitrary other orders

**Candidate computer-assisted partial result.** For \(H=\cos x+\cos y\) on the square torus, work in either open cell. Let \(h=(i\omega+L)f,\ L=\{H,\cdot\}\) for a smooth complex stream, and use the angular convention \(e^{-ij\theta}\) of [16-symmetric.md](16-symmetric.md). The temporal index of [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6) splits over residues \(j\bmod4\) by quarter turns. The contribution of an entire residue class, including arbitrary couplings inside the class, is nonnegative in these ranges:

| Residue | Frequency range |
|---|---|
| \(2\) | \(0.40\le\omega\le0.74\) |
| \(3\) | \(0.52\le\omega\le0.74\) |

The first remaining issue for the second row is how far its lower endpoint can be decreased. Other residues need separate proofs. No conclusion on overall positivity at all temporal frequencies follows from this note.

## Coordinates and projection

Take \(a=|H|/2,\ z=-\log a,\ K=K(a)\) the quarter period, \(K_0=\pi/2,\ E=dK/dz,\ g=K_0/K,\ m=Ka\). The action measure is a fixed multiple of \(m\,dz\). Write \(P(z,\theta)\) for position and \(G\) for the metric on coordinate gradients, so \(G^{-1}\) is the Gram matrix of \(P_z,P_\theta\). By [16-axis.md](16-axis.md) pointwise
\[
 G\ge D=\operatorname{diag}(R,T),\quad
 1/R=2a^2/(1-a^2)+2(E/K)^2,\qquad T=g^2/(2(1-a^2)).
\]
Here \(R\) is in the \(z\) coordinate. The subtracted potential for order \(j\ne0\) is \(V_j=jK_0/(jK_0-\omega K)\). Fix \(n=2\) or \(3\), \(l=n-4\), and retain \(u=(h_n,h_l)^t,\ N=\operatorname{diag}(n,l)\). All remaining orders in this residue satisfy \(j\ge6\) or \(j\le-5\), so [19-reduced.md](19-reduced.md) pays their entire potential with the fraction \(p=3/5\) of their diagonal metric \(D\), on the full cell.

Apply the remaining metric \(G-pD\) to the whole field. If \(F=(G-pD)^{-1}\) with entries \(X,Z,Y\) in order (off-diagonal \(Z\)), set, using angular averages,
\[
 X_\pm=\overline{(1\pm\cos4\theta)X},\quad
 Y_\pm=\overline{(1\pm\cos4\theta)Y},\quad
 b=\overline{\sin(4\theta)Z}.
\]
The angular origin is at \(t=0,\ s=\arccos a\) in the positive cell, with \(s=(x+y)/2,\ t=(x-y)/2\). In the other use an isometry mapping the positive cell to the negative and preserving flow time, by composing translation through \((\pi,\pi)\) with reflection. Reflection in the initial axis makes the diagonal entries even and the mixed entry odd.

The least residual energy of a vector field with the same two prescribed Fourier coefficients as \((h_z,h_\theta)\) is the quadratic form on \((u',Nu)\) of the inverse of
\[
 M=\begin{pmatrix}
 X_0&X_4&0&b\\
 X_4&X_0&-b&0\\
 0&-b&Y_0&Y_4\\
 b&0&Y_4&Y_0
 \end{pmatrix},
 \qquad X_0=(X_++X_-)/2,\quad X_4=(X_+-X_-)/2
\]
with the same notation for \(Y\). Indeed the projection map takes coefficients of the first component and of \(i\) times the second. Its product with multiplication by \(F\) and its adjoint gives exactly \(M\), since \(n-l=4\). Minimization follows by completing the square, with no requirement that the minimizing vector field be a gradient.

For \(\sigma=+,-\), define
\[
 L_\sigma=X_\sigma-b^2/Y_{-\sigma},\quad
 c_\sigma=(1+pR L_\sigma)^{-1},\quad
 j_\sigma=L_\sigma c_\sigma,\quad d_\sigma=b c_\sigma/Y_{-\sigma},
\quad U_{-\sigma}=pT+1/Y_{-\sigma}+pR c_\sigma(b/Y_{-\sigma})^2 .
\]
Let \(J,U\) be symmetric two-by-two matrices with eigenvalues \(j_\pm,U_\pm\) respectively on the sum and difference directions, and set
\[
 D_1=\frac12\begin{pmatrix}
 d_- -d_+ & d_++d_-\\
 -d_+-d_- & d_+-d_-
 \end{pmatrix}N.
\]
Adding \(pD\) for the retained pair to the projected residual energy and completing the square in the sum and difference directions gives the following lower bound for their form, in units \(m\,dz\):
\[
 (u'-D_1u)^*J^{-1}(u'-D_1u)+u^*(N U N-V)u,
 \qquad V=\operatorname{diag}(V_n,V_l).
 \tag{1}
\]
On any chosen radial interval one may instead use just the full diagonal bound on the pair. The contribution reserved for other modes is unaffected. In (1) this means \(J=R^{-1}\mathbf1,\ D_1=0,\ U=T\mathbf1\).

## A matrix differential inequality

The following checks concern (1). At \(0<z\le z_0=1/128\), \(R\ge .996z,\ T\ge .246/z,\ V_j\le1.6\) for the retained orders. These use \(K\le K_0/a,\ E/K\le1/2,\ e^{2z}-1\ge 2z\). Since \(m\) decreases, integrating the diagonal bound by the arithmetic-geometric mean inequality gives at least
\[
 m(z_0)u(z_0)^*S_0u(z_0),\qquad S_0=.45\operatorname{diag}(n,-l).
\]
Here the nonzero coefficients vanish at the center.

On successive closed mesh intervals from \(z_0\) to a cutoff \(z_c\) before the first retained resonance \(K_n=nK_0/\omega\), construct a continuous real symmetric piecewise affine matrix \(S\) starting at \(S_0\) and satisfying
\[
 S'\le NUN-V-(E/K-1)S-D_1^t S-S D_1-S J S
 \tag{2}
\]
in matrix order. Since \(m'/m=E/K-1\), subtracting \((m u^* S u)'\) from the weighted form and completing the derivative square proves that the integral up to \(z_c\) is at least \(m(z_c)u(z_c)^*S(z_c)u(z_c)\).

The cutoff satisfies \(K_c=K(z_c)>4,\ 0<\delta=(4/3)(K_n-K_c)<.08\). Denote the resonant location by \(z_n\); \(z_n-z_c\le\delta\) since \(E\ge\pi/4\). For \(z\ge z_c\) use the diagonal metric. Since \(K\le K_0+z\), for \(K\ge4\) one has
\[
 1/R\le (2+2K^2/(\exp(2(K-K_0))-1))/K^2\le2.4/K^2.
\]
For order \(l\) use \(R|v'-v/R|^2\ge0\) and integrate by parts. The result is at least \(-m(z_c)|v(z_c)|^2\), since
\(1-E/K-1/R\ge .60\) and \(V_l\le .52\) on that interval. The latter uses \(K/K_n\ge4/4.06\), and the boundary at infinity vanishes by boundedness. For order \(n\) only \(z<z_n\) requires a payment. There
\(V_n\le13/(z_n-z)\) since \(K_n\le 3K_0/.52\) in the second case and \(K_n\le2K_0/.40\) in the first. By \(h_n(z_n)=0\), Cauchy–Schwarz and \(m(z)\ge(1-\delta)m(z_c)\), the lower bound for this interval is
\[
 m(z_c)\left((1-\delta)K_c^2/2.4-13\delta\right)
 \int_{z_c}^{z_n}|h_n'|^2\,dz
 \ \ge\ m(z_c)\frac{5K_c^2}{16\delta}|h_n(z_c)|^2.
\]
For \(z>z_n\) the order \(n\) potential is nonpositive. Thus it suffices to finish with
\[
 S(z_c)+\operatorname{diag}(5K_c^2/(16\delta),-1)>0 .
 \tag{3}
\]

## Enclosing the angular moments

This section explains the certified quadrature in [16-pair.cpp](../experiments/16-pair.cpp). Use (1) with the diagonal choice up to \(z=1/8\). Thereafter \(1/8\le z\le 8.25\) gives \(K<10,\ A=1-a^2>.22\). Use the nome \(q=\exp(-2t_0)\), \(t_0=K_0 K(\sqrt{1-a^2})/K\), and let \(t_0'=-g^2/A\) in the \(z\) coordinate. These identities and the following angular series follow from [20-schur.md §1](20-schur.md) and [DLMF 22.11.2](https://dlmf.nist.gov/22.11#E2). In the notation
\[
 G^{-1}=\begin{pmatrix}X^*&Z^*\\Z^*&Y^*\end{pmatrix}
\]
the constant terms are
\[
 Y^*_0=4AE/(K_0g),\quad
 X^*_0=(t_0')^2\sum_{j>0\ {\rm odd}}
       \frac{32q^j(1-q^j)^2}{(1+q^j)^4},\quad Z^*_0=0 .
\]
For \(j\ge1\), use \(C_j=\operatorname{csch}(4jt_0),\ H_j=\coth(4jt_0)\). The cosine moments of \(Y^*,X^*\) and sine moments of \(Z^*\) at \(4j\theta\) are
\[
 a_j=16j C_j,\quad
 (t_0')^2\left(2 Y^*_0 C_jH_j-a_j(1+2 C_j^2)\right),\quad
 t_0' a_j\left(-H_j+EA/(4jKg^2)\right)
\]
respectively. The computation in the cited note for \(j=1\) applies verbatim with Fourier shift \(4j\): the telescoping hyperbolic tangent difference sums to \(4j\) and the divergence equation divides by \(4j\). Also \(\det G^{-1}=4a^2/g^2\). Consequently
\[
 F=\frac{G^{-1}-p\det(G^{-1})\operatorname{diag}(T,R)}
 {1-p(RX^*+TY^*)+p^2RT\det(G^{-1})}.
 \tag{4}
\]

For clarity, scale (4) on both sides by \(D^{1/2}\). Put \(Y_*=D^{1/2}G^{-1}D^{1/2}\). Its eigenvalues lie in \([0,1]\). The new denominator lies in \([.16,1]\) and the numerator \(Y_*-p\det(Y_*)\mathbf1\) has norm at most one. On each radial interval truncate the three series to \(j\le d=\lfloor4K_{\rm upper}\rfloor+1\), retaining the **exact** determinant in both places. Here \(q\le e^{-\pi^2/(2K)}<.612\). The omitted matrix, in scaled coordinates, has norm less than \(4\cdot10^{-10}\). Indeed \(R<82,\ T<2.28,\ |t_0'|<4.55,\ Y^*_0<17,\ EA/(Kg^2)<4.1\). For \(j>d\), \(C_j\le2.01q^{2j}\) and \(H_j\le1.01\). The sum of the absolute scaled Fourier coefficients at order \(j\), including the factor two to recover coefficients from moments, is below \(4\cdot10^5 j q^{2j}\). Use \(q^{2d}\le e^{-4\pi^2}<7.2\cdot10^{-18}\), \(d\le41\), and sum the geometric tail. The denominator changes by at most \(1.2\) times the matrix error. The scaled quotient therefore changes by less than \(2.4\cdot10^{-8}\).

For the truncated quotient use \(24(d+1)+4\) equally spaced midpoint nodes over a full period of \(4\theta\). Evenness reduces the sum to half. The truncated denominator \(x\) lies in \([.1599,1.0001]\). There is a polynomial of degree 23 approximating \(1/x\) with relative error at most \(2(.43)^{24}\): use
\[
 \frac{1-T_{24}((b+a-2x)/(b-a))/T_{24}((b+a)/(b-a))}{x}
\]
with Chebyshev polynomial \(T_{24}\), \(a=.1599,b=1.0001\). This follows from the elementary formula for \(T_j\) outside \([-1,1]\), since \((\sqrt b-\sqrt a)/(\sqrt b+\sqrt a)<.43\). After this substitution all weighted moments have trigonometric degree at most \(24d+1\), so midpoint summation is exact by orthogonality. The truncated scaled quotient has norm below 2.51. For unweighted moments or weights \(1\pm\cos(4\theta),\sin(4\theta)\), the combined scaled error is bounded by
\(2(2.4\cdot10^{-8})+4(2.51)\cdot 2(.43)^{24}<10^{-7}\).
These error intervals are included in the code, rescaled for the individual entries.

## Reproduction and verification status

Use a temporary executable outside the source tree, on a platform using IEEE binary64 round-to-nearest, correctly rounded arithmetic and square root, with gradual underflow. From the repository root run

    clang++ -std=c++20 -O3 -fno-fast-math -ffp-contract=off work/1970-6/experiments/16-pair.cpp -o /tmp/arnold16pair
    /tmp/arnold16pair

The verification uses outward intervals by taking the next representable number on each side of a rounded endpoint. The period and its elasticity are enclosed by the AGM recurrence of [16-diagonal.md](16-diagonal.md). Exponentials use the Taylor polynomial of degree 19 on \([-1/2,1/2]\) with error below \(10^{-23}\), followed by squaring. The trigonometric table reduces by quadrants and uses the degree-25 Taylor polynomial for sine, error below \(10^{-20}\). The constant series for \(X^*_0\) stops when the next power of \(q\) has upper bound \(10^{-17}\), adding \(10^{-15}\) before scaling by \((t_0')^2\). In the Fourier dot products the code uses ordinary rounded centers with interval radii summed separately. It includes for each coefficient center \(c\) an extra \(10^{-11}|c|+10^{-20}\) for the trigonometric table and rounding. Indeed each table error is below \(10^{-12}\) by direct interval comparison. At most 44 products and additions give absolute error below \(10^{-13}\sum |c|+10^{-300}\) by the elementary product bound \((1+2^{-52})^{100}-1\). All other estimates of the matrix entries use interval operations.

Use mesh widths \(1/1024\) and \(1/8192\) for the two rows. Starting with frequency intervals of width \(1/50\), recursively bisect a band if no certificate is found. The multipliers in (2) are replaced by their upper bounds over each band. On each radial mesh segment a trial affine slope is proposed. The test evaluates the right side of (2) over the full segment with that slope, subtracts the slope, and requires both diagonal lower bounds to dominate the absolute off-diagonal upper bound. The choice of the proposed slope needs no accuracy assumption. Any accepted interval ends with the positive principal minor tests of (3). The cutoff may differ between frequency bands. My run gave 93 and 104 accepted bands respectively. No ordinary differential equation approximation is used as evidence of sign. This is a candidate interval proof requiring independent checking, especially the scaling and signs of the mixed moments.
