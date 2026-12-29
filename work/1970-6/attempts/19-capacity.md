# [1970-6](../../../catalog/1970/1970-6.json) · A strict capacity test on any regular annulus

Candidate results for an arbitrary smooth stationary Euler stream \(H\) on the unit round sphere. Write \(X=J\nabla H,\ L=X\cdot\nabla,\ v=|X|,\ d\Delta H=q\,dH\) on the regular set. Fix an annulus \(U\) of regular orbit circles. It need not be maximal. It may abut separatrices. We use only this annulus, including in the equality case of the compact test. The input does not require any bound on \(q\).

## A null output solves the full equation

Use the stationary form \(\mathcal E(z)=\int(|dz|^2+q|z|^2)\) on complex outputs \(z=Ly\) supported in \(U\), first with smooth compactly supported primitives there. If bounded gaps between positive times conjugate to zero fail, then
\[
      0\le\mathcal E(z)-2\operatorname{Re}\int d\bar f\cdot dz
                                   +\int |df|^2                       \tag{1}
\]
for every smooth compactly supported first integral \(f=f(H)\) there. This is the slow test of [19-local-spin](19-local-spin.md) with no rotation, applied to real and imaginary parts. Indeed \(Lf=Mf=0\) for \(M=J\nabla\Delta H\cdot\nabla\), so the stream \(a(t)f-a'(t)y\) has precisely the right hand side multiplying \(\int (a')^2\), plus \(\|dy\|_2^2\int(a'')^2\). A negative leading coefficient gives a strictly negative compact temporal test by dilation.

Inequality (1) extends to the closure in \(\int |dz|^2+(1+|q|)|z|^2\). All outputs have time mean zero on almost every circle, a property preserved by local \(L^2\) convergence on compact regular subannuli. Conversely every compactly supported \(H^1\) function of zero time mean is in that closure, by smoothing in time-angle coordinates and removing the orbit average before taking a smooth periodic primitive.

**If \(\mathcal E(z)=0\) in that closure, then \((-\Delta+q)z=0\) on all of \(U\).** In fact polarization with other outputs gives the weak equation against every smooth compactly supported test of zero time mean. Varying \(f\) in (1) gives \(\int d\bar f\cdot dz=0\), and \(\int q\bar f z=0\) by the mean. This covers the remaining tests by splitting off the averages. In particular no nonzero compactly supported output in the closure can have zero form. For example use stereographic projection from a point of the complement, if necessary first restricting to a relatively compact subannulus containing the support. Extension by zero gives \(\Delta_{\rm flat} z=V z\) on the plane with bounded compactly supported potential \(V\). With the origin outside the support, the logarithmic radial coordinate puts this on the infinite cylinder with bounded potential. The half-integer exponential-weight Fourier estimate of 19-local-spin applied to the entire compactly supported solution forces zero. Local \(H^2\) follows from the equation, or directly by Fourier transform after extension.

## The capacity

Let \(u>0\) be any smooth real amplitude in \(U\). Use \(h=H\) and angle \(\theta\) increasing along \(X\) with period \(2\pi\) and
\[
          d\theta=\frac{2\pi u\,dt}{\oint u\,dt}
\]
along each circle, \(dt\) flow time. The angular origin may be any smooth section. On the quotient cylinder \(B\) with \(\theta\bmod\pi\), put
\[
        M=\sum_{\theta,\theta+\pi} u^2\sqrt{\det g}\,g^{-1},
        \qquad M^\#=M/\det M ,
\]
using the physical metric matrix \(g\) in these coordinates at both preimages. Define
\[
 \mathcal C(u)=\inf_{\psi}\int_B d\psi^t M^\# d\psi\,dh\,d\theta ,       \tag{2}
\]
over smooth real functions identically zero at the lower end and one at the upper end, with derivative compactly supported. The value is independent of angular origin by the coordinate change rule, since this change has Jacobian one.

Suppose \(u\) has finite \(\int |du|^2+(1+|q|)u^2\), and there are smooth radial cutoffs \(0\le\chi_j(h)\le1\) of compact support in the height interval tending pointwise to one with
\(\int u^2|d\chi_j|^2\to0\). Write
\[
                     K(u)=-\int_U(|du|^2+qu^2).
\]
The following **strict obstruction** holds if the closure above has no nonzero null output of modulus \(u\):
\[
             K(u)>0\qquad\Longrightarrow\qquad
             K(u)\mathcal C(u)<\pi^2                                \tag{3}
\]
unless there are bounded gaps. In particular this applies to any \(u\) extending by zero to a compactly supported \(H^1\) function in a larger regular annulus. In this latter case we use the closure in the larger annulus. For the input \(u=v\chi(h)\) with smooth positive \(\chi\) vanishing smoothly at two interior end heights, the cutoff hypothesis is automatic and
\[
             K(u)=\int_U v^2(\chi^2|dT|^2-|d\chi|^2),\qquad T=X/v .
\]
Here \(dT\) is ambient. This follows by testing the equations \(\Delta X_i=qX_i\) with \(\chi^2 X_i\) and summing, first for compact cutoffs. The last formula uses no derivative of vorticity.

For proof, a locally \(H^1\) real phase with increment \(\pi\) around \(B\) gives \(z=u e^{i\Theta}\) on \(U\) of zero time mean by pairing the two sheets. Its form is
\[
                  -K(u)+\int_B d\Theta^t M d\Theta .
\]
If this energy is finite, the cutoff hypothesis puts \(z\) in the closure by dominated convergence and compact approximation. The least possible phase energy is exactly \(\pi^2/\mathcal C(u)\), attained if \(\mathcal C(u)>0\). Indeed a locally square-integrable one-form \(\alpha\) on \(B\) is such a phase derivative precisely when
\[
                 \int_B d\psi\wedge\alpha=\pi
                           \quad\text{for every competitor in (2)}.
\]
Subtracting competitors gives distributional closedness. Testing with radial \(\psi\) gives period \(\pi\). Equivalently integrate the angular coefficient minus one by its mean-zero Fourier primitive, with radial derivative equal to the radial coefficient minus its angular mean by closedness, then add the radial primitive of that mean and the angle itself. This proves sufficiency at the asserted regularity.

In the real Hilbert space of covectors with squared norm \(\int\alpha^t M\alpha\), the Riesz representatives of these tests form an affine set with squared distance \(\mathcal C(u)\) from zero, by \(J^tM^{-1}J=M^\#\) for the coordinate quarter-turn \(J\). Project zero onto its closure. If the projection is nonzero, multiply it by \(\pi/\mathcal C(u)\) to get the minimizing form. The lower bound in all cases follows from Cauchy. This proves the energy claim. Hence \(K\mathcal C>\pi^2\) gives a negative test, and equality gives a nonzero null output, proving (3).

## A strict deficit for the unpaired problem

Suppose now \(U\) is a maximal annulus at both ends of which \(v\) tends to zero uniformly on the circles. No hypothesis on the number or degeneracy of critical points is needed. Take \(u=v\), so \(\theta\) is normalized arclength. Then \(v^2\lesssim |h-h_*|\) at each end \(h_*\), by integrating the bounded height derivative along the normal flow. Consequently a cutoff over width \(\epsilon\) has \(v^2|d\chi|^2=O(1)\) in the shrinking collars, as \(d h\) has norm \(v\). All integrability hypotheses hold by \(|q|v\le|\nabla\Delta H|\) and the smoothness of \(X\). In particular
\[
 K=K(v)=\int_U v^2\rho^2,\qquad \rho=|dT|=\sqrt{1+|\nabla T|^2}
\]
with \(\nabla\) intrinsic. Let \(E\) denote the minimum of \(\int_U v^2|d\Phi|^2\) over **all** locally \(H^1\) phases of increment \(2\pi\) on \(U\), without any mean constraint. Unless there is a round level circle with a nonzero point of \(X\), one has
\[
                              0<E<K .                                \tag{4}
\]

Here are details addressing degeneration near either end. As in [19-frame](19-frame.md), every simple essential loop has length at least \(2\pi\) in \(\rho\,ds\). Its oriented frame \((x,T,JT)\) lifts to a path between antipodal unit quaternions of speed at most half the metric speed. The lift parity follows by homotopy to a regular orbit and the turning of an embedded circle in a disk. In fact there is a strict uniform gap for loops meeting any chosen compact subannulus. Otherwise start there, parametrize by constant metric speed on \([0,1]\), and take a uniformly convergent subsequence of their lifted frames. The limiting lift has speed at most \(\pi\) and opposite endpoints. Thus it is a minimizing semicircle, so the frame rotates about a fixed axis through one full turn.

The first column cannot be constant: this would force uniform convergence of the loops to a regular point, and the frames would converge to its constant frame. Thus it traces a round circle. At every parameter with nonzero \(X\), including the starting parameter, its second column is the actual \(T\) by continuity. Since both columns rotate together, that second column has constant component in the spherical unit normal of the circle. The flux of \(X\) across the circle is zero, and \(v\) has positive integral on it. Thus the component is zero. This argument also works if the circle passes through stagnation, since the second column need not agree with any prescribed direction there. The entire circle is a level of \(H\), contradicting the exclusion.

Decrease \(\rho\) by a small fixed fraction on a compact subannulus, tapering the change smoothly. The resulting density retains the loop bound, hence a phase of increment \(2\pi\) with derivative dominated by the decreased density exists by the deck-distance construction in 19-frame. This gives finite energy strictly less than \(K\). Existence of the minimizer and positivity follow from the same closed-form Hilbert space argument as for (2), now on the full annulus with target period \(2\pi\). This proves (4).

In this situation **equality in (3) still gives bounded gaps**. Otherwise the minimizing paired phase \(\Theta\) gives \(z=v e^{i\Theta}\) solving the full equation above throughout \(U\). It is smooth there by elliptic regularity, so
\(\operatorname{div}(v^2d\Theta)=0\) by taking imaginary parts locally. The phase derivative is smooth by \(d\Theta=\operatorname{Im}(dz/z)\). This divergence equation implies that it minimizes even the unpaired energy. Indeed differences of any two such phase derivatives are \(df\) for a single-valued locally \(H^1\) real \(f\) with \(\int_U v^2|df|^2<\infty\). Truncation of \(f\) at large absolute levels approximates its gradient in this norm. For fixed truncation multiply by the radial cutoffs above to approximate by compactly supported functions and smooth locally. Hence \(d\Theta\) is orthogonal to every such difference in the weighted norm. But then \(E=\int v^2|d\Theta|^2=K\), contradicting (4). In the excluded circular case bounded gaps already follow from 19-local-spin.

## How much failure of half-turn symmetry is necessary?

Write \(M=M_1+M_2\) for the two terms above at \(u=v\), and use the measurable half-turn defect
\[
             \delta=\|M^{-1/2}(M_1-M_2)M^{-1/2}\|_{\rm op}<1 .
\]
It compares the weighted energy tensors at opposite arclength points, including the transverse distortion of that pairing. It is coordinate independent by the equivalent Rayleigh quotient definition. Under the end condition of (4), absence of bounded gaps requires
\[
 \boxed{\quad
    \|\delta\|_\infty^2>1-E/K .
       \quad}                                                       \tag{5}
\]
Both \(E\) and \(K\) are independent of the pairing. By (4) the right side is strictly positive whenever the circular argument does not already apply. Thus this compares a distortion to an intrinsic deficit without requiring that either the speed ratio or the curvature variation around one circle be small.

Indeed take \(\beta=d\Phi\) attaining \(E\), with values \(\beta_1,\beta_2\) on the two sheets. Write \(b=(\beta_1+\beta_2)/2,\ c=(\beta_1-\beta_2)/2\). The form \(b\) descends as a phase derivative of period \(\pi\) on \(B\). Its energy there is finite if \(\|\delta\|_\infty<1\), by
\[
 E=\int_B b^tMb+2b^t(M_1-M_2)c+c^tMc
          \ \ge\ \int_B (1-\delta^2)b^tMb .
\]
This follows by completing the square, and works even when \(c\) changes sign across a seam. But \(\int_B b^tMb\ge\pi^2/\mathcal C(v)>K\) under absence by (3), proving (5). When the essential supremum is one, (5) is automatic. In the former case the same argument gives the potentially stronger necessary inequality
\[
                      \int_B\delta^2 b^t M b>K-E.
\]
The test covers exact half-turn isometries as a special case even if they are assumed only on one such annulus. It does not bound the distortion for every spherical steady stream.

*29 December 2026.*
