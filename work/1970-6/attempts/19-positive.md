# [1970-6](../../../catalog/1970/1970-6.json) · No conjugate times on a strictly positively curved analytic sphere

29 December 2026. **Candidate counterexample to an extension beyond the round metric.** There exist a real analytic Riemannian metric of strictly positive Gaussian curvature on the two-sphere and a nonzero real analytic steady incompressible Euler velocity with **no positive time conjugate to zero**. The stream has exactly two critical points, both nondegenerate. Speed varies along every trajectory except the equator and the two stagnant poles. In particular the result does not contradict the constant-speed theorem of [19-curvature](19-curvature.md). The metric is not round. I draw no conclusion of nonexistence on the standard sphere.

## Coefficients

Use coordinates on the ordinary smooth sphere
\[
       (x,y,s)=(\sqrt{1-s^2}\cos\theta,\sqrt{1-s^2}\sin\theta,s)
\]
with orientation \(ds\wedge d\theta\). Define
\[
 \begin{split}
 R&=(1-s^4)/2,\qquad \Omega=e^{-4s^2},\\
 F&=s(1-s^2)^6(1+14s^2),\qquad G=\tfrac32s^2(1-s^2)^6,\\
 A&=R+\epsilon F\cos(2\theta)+\epsilon^2 G\cos(4\theta),\\
 B&=\tfrac{\epsilon}{2}(F'-8sF)\sin(2\theta)
       +\tfrac{\epsilon^2}{4}(G'-8sG)\sin(4\theta),\\
 C&=(1+B^2)/A,\qquad
 g=C\,ds^2+2B\,ds\,d\theta+A\,d\theta^2,\qquad
 X=-\Omega\partial_\theta .
 \end{split}                                                       \tag{1}
\]
Primes mean \(s\)-derivatives. Use any sufficiently small nonzero real \(\epsilon\). The metric is positive definite since \(A/R\) is uniformly close to one and \(AC-B^2=1\). The area is \(ds\,d\theta\). The unperturbed metric differs from the standard one by
\(ds^2/(1+s^2)-(x\,dy-y\,dx)^2/2\). For the perturbation use
\(d\theta=(x\,dy-y\,dx)/(1-s^2)\) and
\(e^{2i\theta}=(x+iy)^2/(1-s^2)\). Hence \((A-R)/R^2\) and \(B/R\) extend analytically at the poles with vanishing values, as does
\(C-1/R=[B^2/R-(A-R)/R^2]/(A/R)\).
These formulas also give analytic dependence on \(\epsilon\) there. The velocity is analytic since \(\partial_\theta\) is the usual rotation generator.

Thus \(X\) is divergence-free with a global stream satisfying \(H'=-\Omega\), with two nondegenerate critical points. Moreover
\[
             \zeta=-(\Omega A)' + \Omega B_\theta=-(\Omega R)'       \tag{2}
\]
is independent of the perturbation. It is a first integral, so Euler holds with a global pressure, since the one-form \(\iota_X dX^\flat\) is closed and the sphere is simply connected. The speed squared \(\Omega^2 A\) varies around every circle with \(0<|s|<1\).

## Strictly positive curvature

At \(\epsilon=0\) the Gaussian curvature is \(-R''/2=3s^2\). It suffices to check in a fixed collar about \(s=0\) by smooth convergence off it. Use the orthonormal frame
\[
 n=\sqrt A(\partial_s-(B/A)\partial_\theta),\qquad
 T=A^{-1/2}\partial_\theta .
\]
Put
\[
 d=\operatorname{div} n=\frac{A_s/2-B_\theta}{\sqrt A}
                       +\frac{B A_\theta}{2 A^{3/2}},\qquad
 e=\langle\nabla_n n,T\rangle=\frac{A_\theta}{2A^{3/2}}.
\]
The latter follows from \(n=\nabla s/|\nabla s|\). The frame derivatives \(\nabla_T n=dT,\ \nabla_n n=eT\) give
\[
                         K=-n d+T e-d^2-e^2 .                     \tag{3}
\]
We claim, uniformly in \(\theta\),
\[
                K=3s^2+\tfrac12\epsilon^2+
                                  O((|s|+|\epsilon|)^3).            \tag{4}
\]
For a direct calculation let \(a=R(0)=1/2,\ c=\cos 2\theta,\ b=\sin(2\theta)/2,\ D=3\cos4\theta\). At \(s=0\),
\[
 A=a,\quad A_s=\epsilon c,\quad A_{ss}=\epsilon^2D,\quad
 B=\epsilon b,\quad B_\theta=\epsilon c,\quad B_{s\theta}=\epsilon^2D.
\]
Then \(d=-\epsilon c/(2\sqrt a)\), \(e=Te=0\), and
\[
 n d=\epsilon^2\left(-D/2+c^2/(4a)+b c_\theta/a\right).
\]
Thus \(K(0,\theta)=\epsilon^2[D/2-(c^2/2+b c_\theta)/a]=\epsilon^2/2\).
For the mixed coefficient use \(F=s+8s^3+O(s^5)\). The coefficient of \(\epsilon\) in \(d\) is
\(( -F'/2+8sF)c/\sqrt a+O(s^4)\) and in \(e\) it is \(F c_\theta/(2a^{3/2})+O(s^5)\). The term of degree one in \(s\) in the coefficient of \(\epsilon\) in (3) is therefore
\((24-16-2/a^2)s c=0\). The perturbation of \(n\) hitting the unperturbed \(d=O(s^3)\) contributes no such term. This proves (4), which is positive away from \((s,\epsilon)=(0,0)\) in a sufficiently small collar and parameter range.

## The undeformed frequency form

Every divergence-free variation has a stream on the sphere. Take its time frequency \(\omega\in\mathbb R\), and use the complex stream \(f\) and output
\[
                    h=i\omega f-\Omega\partial_\theta f .
\]
The spatial form, dividing by \(2\pi\) and using angle average, is
\[
 I_\epsilon(f)=\int_{-1}^1\left\langle
    A |h_s|^2-2B\operatorname{Re}(h_s\overline{h_\theta})
       +C |h_\theta|^2+\zeta'\operatorname{Re}(f_\theta\bar h)
                       \right\rangle ds .                         \tag{5}
\]
Indeed the index expression in [Le Brigant and Preston, §2.3 (6)](https://arxiv.org/pdf/2304.05674v3) uses \(\int |dh|^2+\zeta\{f,h\}\), \(h=\partial_t f+Xf\). Integrating by parts and using time Plancherel gives (5), also by the vector derivation in [19-storage](19-storage.md). We prove \(I_\epsilon\ge0\) **uniformly over all frequencies** by comparison to \(I_0\). The vorticity term is identical by (2).

First use finite Fourier sums in \(\theta\) with modes \(e^{im\theta}\), supported away from the poles for \(m\ne0\). The contribution of \(m=0\) to \(I_0\) is \(\int R|h_0'|^2ds\). For fixed \(m\ne0\) put
\[
       \alpha=\omega/m,\quad w=\Omega-\alpha,\quad
       f_m=(\sqrt R/m)\chi,\qquad h_m=-i\sqrt R\,w\chi .
\]
By (2) the contribution is
\[
     \int R|(\sqrt R\, w\chi)'|^2+
             [m^2w^2+R(R\Omega)''w]|\chi|^2\,ds .
\]
Expand and integrate by parts to obtain
\[
   \int R^2 w^2|\chi'|^2+
      \left[\big(m^2-R'^2/4-RR''/2\big)w^2+RR''\Omega w\right]|\chi|^2\,ds .
\]
Here \(RR''\Omega w=(3sR/8)(w^2)'\). With \(D_0=3sR/8\), a second integration by parts gives the exact form
\[
 \int w^2\left[
      R^2|\chi'-D_0\chi/R^2|^2+
      \left(m^2-s^6+3s^2R-D_0'-9s^2/64\right)|\chi|^2
                 \right]ds .
\]
The last coefficient is at least \(39m^2/64\), since
\(D_0'=3(1-5s^4)/16\) and \(s^6\le s^4\le1\) on the interval. As \(D_0/R\) is bounded, this proves
\[
 I_0(f)\ \ge\ c_0\sum_m E_m,\qquad
 E_m=\int w^2\big(R^2|\chi'|^2+m^2|\chi|^2\big)\,ds
        \quad(m\ne0),\qquad E_0=\int R |h_0'|^2\,ds              \tag{6}
\]
for some absolute \(c_0>0\). We do not divide by \(w\) at its zeros.

## One exceptional angular order

Write \(\|\,\cdot\,\|\) for the unweighted \(L^2(ds)\) norm. All comparisons below have constants independent of \(m,\omega,f\). We need the estimates
\[
 \begin{split}
   |m|\|h_m\|+\|s\sqrt R\, h_m'\|&\lesssim E_m^{1/2}
                                      &&\text{for all }m,\\
              \|\sqrt R\, h_m'\|&\lesssim E_m^{1/2}
                                      &&\text{except possibly if }
       \quad m\ne0,\quad 0<1-\omega/m<1/(10m^2).                  \tag{7}
 \end{split}
\]
There is at most one exception at fixed \(\omega\). Indeed then \(\omega\) has the sign of \(m\) and is within \(1/(10|m|)\) of it. The distinction is important, as the uncontrolled derivative of a mode close to its double resonance can be much larger than the right side.

The mean is immediate. For \(m\ne0\) all derivative terms are immediate from (6) except the one differentiating \(w\), with \(w'=-8s\Omega\). To prove the first bound it suffices to estimate \(J_4=\int s^4R^2|\chi|^2\). Since \(e^{-4}\le\Omega\le1\), integrate by parts to get
\[
 J_4\lesssim -\int s^3R^2 w'|\chi|^2
       =\int w(s^3R^2|\chi|^2)'
       \lesssim J_4^{1/2} E_m^{1/2} .
\]
Indeed \(|(s^3 R^2)'|\lesssim s^2 R\), and the differentiated \(\chi\) term is bounded by Cauchy.

For the second bound take \(J_2=\int s^2R^2|\chi|^2\). When \(\alpha\ge1\), \(|w|\gtrsim s^2\). Integrate \((s^3)' R^2|\chi|^2/3\) by parts. The term with \(R'\) is bounded by \(C J_2^{1/2}\|s^2\chi\|\) and the remaining term by \(C J_2^{1/2}\|s^2R\chi'\|\), as needed. For \(\alpha<1\) write \(d=\min(1,\sqrt{1-\alpha})\); outside the exceptional range \(1/d\lesssim |m|\). On \(|s|\le d/4\) we have \(w\ge 3d^2/4\), since \(1-\Omega\le4s^2\). Thus this part of \(J_2\) is bounded by \(C d^{-2}\|w\chi\|^2\lesssim E_m\). Take a smooth nonnegative cutoff \(\eta\) vanishing on \(|s|\le d/8\), equal to one for \(|s|\ge d/4\), with \(|s\eta'|\lesssim1\). Then
\[
  \int \eta s^2R^2|\chi|^2
      \lesssim -\int \eta s R^2 w'|\chi|^2
      =\int w(\eta s R^2|\chi|^2)'
      \lesssim J_2^{1/2}\big(d^{-1}\|w\chi\|+\|Rw\chi'\|\big)
\]
because \(|(\eta sR^2)'|\lesssim R\) on \(|s|\ge d/8\). This proves (7).

## Absorbing the deformation

Using (1), including the vanishing powers at the ends, we have
\[
 |A-R|\lesssim|\epsilon|\,|s|R,\qquad
 |B|+|B_\theta|\lesssim|\epsilon|R,\qquad
 |B_s|\lesssim|\epsilon|,\qquad
 |C-1/R|\lesssim|\epsilon| .
\]
Both \(A-R\) and \(B\) have zero angular average. Decompose \(h=h_*+h_o\) into the exceptional order from (7), if present, and all other orders. For \(h_o\) the whole gradient perturbation in (5) costs \(O(|\epsilon|\sum E_m)\) by (7) and Parseval. For \(h_*\) both the pure radial perturbation and the mixed term have zero diagonal integral by the two vanishing means. The \(C-1/R\) term costs \(O(|\epsilon|\sum E_m)\) on all modes directly. For the cross terms in \(A-R\), place \(|s|\) with the exceptional derivative to use the first line of (7).

One mixed term, \(B\,\partial_s h_o\,\overline{\partial_\theta h_*}\), is bounded directly. For the other, integrate first in \(s\), and then in \(\theta\) on the second summand:
\[
 \int B\,\partial_s h_*\,\overline{\partial_\theta h_o}
   =-\int B_s h_*\,\overline{\partial_\theta h_o}
     +\int (B_\theta h_*+B\partial_\theta h_*)\,
                                      \overline{\partial_s h_o}.
\]
All integrals use \(ds\,d\theta\). There is no boundary term since the exception is nonzero order with compact radial support. The bounds (7) again give \(O(|\epsilon|\sum E_m)\), since \(\|h_*\|\le\|\partial_\theta h_*\|\) in the product norm. This proves
\[
        |I_\epsilon(f)-I_0(f)|\ \le C_*|\epsilon|\sum_m E_m .
\]
Consequently (5) is nonnegative for every \(\omega\) for all sufficiently small nonzero \(\epsilon\).

## Passing to the full index

For any fixed frequency, approximate a smooth sphere stream first by angular Fourier truncations in smooth norms via the smooth rotation action, and then cut off nonzero orders near both poles. Each such coefficient is \(O(\sqrt{1-|s|})\) with derivative \(O((1-|s|)^{-1/2})\) by smoothness in a polar chart. A cutoff in \(s\) of width \(\delta\) and derivative \(O(1/\delta)\) costs \(O(\delta)\) in the squared gradient norm because \(R=O(1-|s|)\). This applies to \(h\) as well, since its defining operator commutes with these cutoffs. Thus (5) passes to every smooth stream, and time Plancherel proves nonnegative index for all smooth compactly supported variations. There are no harmonic fields on the sphere. Nonnegative compact index excludes smooth two-zero Jacobi fields by [19-storage](19-storage.md), (2) and the endpoint construction. Alternatively extend a smooth two-zero Jacobi field by zero past both ends. It has zero index and belongs by approximation to the time \(H^1\) class of the form on a longer interval. Nonnegativity forces zero pairing with every smooth compact test on the longer interval. Integration by parts on the original interval would therefore give zero endpoint covariant derivatives, impossible for a nonzero Jacobi field. This last implication requires no equality case for the frequency estimates.

The example shows that strict positive Gaussian curvature by itself does not force conjugacy for general stationary Euler velocities. Positive sectional curvature directions on the group remain possible, and in fact occur here by the speed necessity of [19-curvature](19-curvature.md).
