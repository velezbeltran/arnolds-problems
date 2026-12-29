# [1970-6](../../../catalog/1970/1970-6.json) · A fixed-data dichotomy for the printed shear

29 December 2026. **Candidate theorem.** Use the sign, normalization,
and Fourier conventions in [16-shear-jacobi](16-shear-jacobi.md),
with horizontal velocity \(\cos y\), real initial data \(v\), and
material displacement \(J\). Let \(\sigma_j\) denote the initial
vorticity coefficients at \((1,j)\). Set
\[
 c(v)=\sigma_0+\sum_{j\ne0}(-i)^{|j|}\sigma_j,\qquad
 \Phi(z)=\int_0^1 (1-s)e^{isz}\,ds.
\]
For each fixed divergence-free \(v\in H^2\), there is an \(L^2\)
field \(J_\infty\) such that, with \(U=\cos y\), \(e_x=(1,0)\),
\[
 J(T)=2\,{\rm Re}\left[-i c(v)e^{ix}T^2 U'(y)\Phi(T U(y))\right]e_x
             +T J_\infty+o_{L^2}(T).                              \tag{1}
\]
Thus either \(\|J(T)\|_2\sim (2/\sqrt3)|c(v)|T^{3/2}\)
or \(\|J(T)\|_2\sim C(v)T\) with \(C(v)\ge\|v\|_2\) for
nonzero data in the kernel of \(c\). In particular no third growth
type occurs on fixed smooth data. This is a fixed-input refinement
of the operator estimates in the companion proof. I make no
priority claim. Main checks are the endpoint spectral bound
and the square-integrability of the exceptional remainder.

## Spectral bound including both edges

Write the complementary matrix on a single horizontal frequency
\(k\ge1\) as \(B=DWD\) as in the companion: \(W\) is the free
adjacency with off-diagonal \(1/2\), \(D_j^2=1-1/(k^2+j^2)\).
Use each Dirichlet half-line \(j\ge1\) for \(k=1\), and the
whole vertical line for \(k\ge2\). Then \(D^{-2}=1+V\) with
\(V_j=1/(k^2+j^2-1)\). I claim the spectral density of **each**
unit coordinate vector satisfies
\[
 \rho_j(\lambda)\le C/\sqrt{1-\lambda^2},\qquad -1<\lambda<1,       \tag{2}
\]
with an absolute constant. The spectrum is contained in this closed
interval since \(D,W\) are contractions, and the endpoints cannot be
eigenvalues since \(\|Du\|<\|u\|\) for nonzero \(u\).

Truncate \(V\) to \(|j|\le M\), calling the new matrix \(V^M\),
and define \(D^M,B^M\) accordingly. For \(\lambda\in[0,1)\) let
\(\kappa=\sqrt{1-\lambda^2}\), \(\rho=\exp(-i\arccos\lambda)\).
We first check that every real solution of
\[
 u_{j+1}+u_{j-1}=2\lambda(1+V^M_j)u_j                              \tag{3}
\]
with the given boundary condition has supremum \(\le C A\) if its
free oscillatory tails have amplitudes bounded by \(A\). The
boundary condition on the half-line is \(u_0=0\).

Call a site forbidden if \(\lambda(1+V^M_j)>1\).
They form a central interval, if any. On all other sites
\(\sum V^M_j\lesssim\kappa\). Indeed for \(\lambda\le1/2\)
use summability. Otherwise each term outside the forbidden interval
is bounded by \(2(1-\lambda)\le2\kappa^2\), and nonzero indices
also have \(V^M_j\le j^{-2}\). The sum follows by splitting at
\(1/\kappa\). On the right tail transfer inward using coefficients
in the free basis \((\rho^j,\rho^{j+1})^t\) and its conjugate.
Passing from \((u_j,u_{j+1})\) to \((u_{j-1},u_j)\) leaves the
coefficients unchanged for \(V^M_j=0\) and adds an operator of
norm at most \(C V^M_j/\kappa\) in general, since the determinant
has modulus \(2\kappa\). Hence they stay bounded by
\(C A\exp(C\sum_{\rm allowed}V^M_j/\kappa)\lesssim A\).
Do the same from the left on the whole line. Inside the forbidden
interval the maximum of the absolute value cannot exceed that on
the adjacent sites (or zero boundary), directly from (3).
For \(\lambda=0\) this includes the free recurrence.

Let
\[
 g=(W-\lambda(1+V^M))^{-1}e_j
\]
mean the outgoing boundary value from the upper half-plane.
On each infinite end \(g\) is an outgoing multiple
\(a_\pm\rho^{|n|}\) beyond the source and truncation.
Summing the recurrence against \(\overline g\) on a finite
interval ending there and taking imaginary parts yields
\[
 {\rm Im}\,g_j=(\kappa/2)\sum_\pm |a_\pm|^2                         \tag{4}
\]
with one end on the half-line.
This also proves existence of the boundary value. The finite
linear system with outgoing conditions \(g_{\rm next}=\rho g_{\rm end}\)
is invertible since the corresponding homogeneous identity forces
zero tails and then zero everywhere. The entries thus have
continuous limits from nonreal parameters, where the roots with
modulus less than one impose the square-summable condition.

The imaginary part of \(g\) solves (3) with tail amplitudes
\(\le\max |a_\pm|\). Therefore (4) and the preceding supremum
bound imply \({\rm Im}\,g_j\lesssim1/\kappa\). The diagonal
resolvent of \(B^M\) differs by the factor \(1+V^M_j\le2\).
As in the companion, the Poisson kernel gives (2) on compact
interior intervals, also on the negative side by alternating
signs. Since \(B^M\to B\) in operator norm, continuous test
functions pass the same bound to the limiting spectral measures.
There is no mass at the endpoints as already checked.

## Integrated control of the complementary velocities

For any initial vector \(z\), write \(\rho_z\) for its spectral
density, which exists since (2) holds for a complete basis.
The mixed density \(\rho_{j,z}\) satisfies
\(|\rho_{j,z}|^2\le\rho_j\rho_z\) a.e., by positivity on pairs.
The quadratic form inequalities
\[
 1\pm B=D(1\pm W+V)D\ge D V D
               =\operatorname{diag}((k^2+j^2)^{-1})
\]
give
\[
 \int \frac{\rho_z(\lambda)}{1\pm\lambda}\,d\lambda
       \le\sum_j(k^2+j^2)|z_j|^2.
\]
Indeed invert after adding a positive scalar and pass to the limit.

Combining with (2) and Plancherel on the real time axis gives
\[
 \int_\mathbb R |(e^{-iktB}z)_j|^2\,dt
   \le \frac Ck\sum_n(k^2+n^2)|z_n|^2 ,
\]
uniform in \(j\). For initial complementary vorticity take
\(z=D\sigma_{\rm comp}(0)\), noting \(D\ge1/\sqrt2\).
The vertical velocity has multiplier \(-ik/(k^2+j^2)\).
Since \(\sum_j k^2/(k^2+j^2)\lesssim k\), the complementary
velocity at nonzero horizontal frequencies satisfies
\[
 \int_\mathbb R
  (\|\xi^\perp\|_2^2+\|\nabla\xi_2^\perp\|_2^2)\,dt
     \lesssim \|v\|_{H^2}^2 .                                    \tag{5}
\]
The full velocity term uses the smaller squared multiplier
\(1/(k^2+j^2)\). The negative horizontal frequencies follow
by conjugation.

## The exceptional coefficient

At \(k=1\), put \(F(t)=\sum_\pm\langle b,e^{-itB}z_\pm\rangle\)
using the notation of the companion and linearity in the second slot.
Its mixed density \(p\) satisfies
\[
 p\in L^2,\qquad (p(\lambda)-p(0))/\lambda\in L^2(-1,1).
\]
For the first claim apply the preceding computation to the first
coordinate. Near zero, (3) of the companion gives
\[
 p(\lambda)=\pi^{-1}\sum_{\pm,j\ge1}
          \sigma_{\pm j}\sin(j\arccos\lambda)+O(|\lambda|)\|v\|_{H^2}.
\]
The error uses \(\sum|\sigma_{\pm j}|\lesssim\|v\|_{H^2}\).
The sine series is \(H^1\) in angle by Parseval. Apply Hardy to
its difference from the central value on both sides of zero in
the \(\lambda\) chart, which is smooth there. This proves the claim.

Thus for \(t>0\)
\[
 \sigma_0(t)=\sigma_0-i\int_0^t F(s)\,ds=C_*+r(t),
 \qquad r\in L^2(0,\infty).
\]
Indeed subtract \(p(0)\) on \([-1,1]\). For the difference the
integrated transform is a constant plus an \(L^2\) transform by
the previous quotient estimate. The constant density contributes
a multiple of the sine integral, constant up to \(O((1+t)^{-1})\).
All bounds are continuous in the initial \(H^2\) norm.

To identify \(C_*\), take Abel limits as \(\epsilon\downarrow0\).
Multiplying by \(\epsilon e^{-\epsilon t}\) and integrating for
positive time eliminates \(r\). On the other hand
\[
 C_*=\sigma_0-\lim_{\epsilon\downarrow0}
     \sum_\pm\langle b,(B-i\epsilon)^{-1}z_\pm\rangle .
\]
Since \(B\) is real symmetric, transpose onto \(b\) without
conjugation. The companion resolvent calculation gives
\([(B-i\epsilon)^{-1}b]_j\to-D_j^{-1}(-i)^j\) uniformly bounded,
and each \(z_\pm\) is summable. Hence \(C_*=c(v)\).

## Material limit

Remove the horizontal mean, which contributes \(T v_{\rm mean}\)
exactly, and remove the real vertical velocity
\(2\,{\rm Re}[-ic(v)e^{ix}]\). The remaining velocity \(u\) has
(5) on positive time by the preceding \(L^2\) remainder estimate.
Its unweighted integrals in the material formula divided by \(T\)
are \(O(T^{-1/2})\) by Cauchy–Schwarz. For its weighted integral
use the bounded operator
\[
 G\mapsto U'\int_0^\infty G(t,x+tU,y)\,dt
 \quad\text{from } L^2_t L^2_x H^1_y\text{ to }L^2_{x,y}
\]
on zero horizontal mean functions. This follows by the same
frequency trace argument as in the companion proof, first for
finite time and then by density. Apply it to
\((1-t/T)_+ u_2\to u_2\) in the domain norm to obtain the
weighted limit after division by \(T\). This and the horizontal
mean define \(J_\infty\).

The removed vertical velocity gives precisely the first term of
(1) in the horizontal component. In the vertical component its
time average tends to zero by bounded convergence, since \(U=0\)
only on a null set. To compute the leading squared norm divided
by \(T^3\), orthogonality of the two horizontal modes gives
\[
 \frac{2|c(v)|^2}{\pi}\int_{-T}^T
      \sqrt{1-(z/T)^2}\,|\Phi(z)|^2\,dz
 \longrightarrow \tfrac43|c(v)|^2
\]
by Plancherel.

Finally \(\|J(T)\|_2\ge T\|v\|_2\) by convexity. Indeed the
intrinsic group sectional form through a constant-pressure field
on a flat torus is nonpositive by the Gauss formula (its normal
acceleration vanishes). Equivalently the constrained index in
this case is the ambient derivative squared integrated in time,
so subtracting the projected derivative squared gives the negative
curvature term. The Jacobi equation and Cauchy–Schwarz then give
\((\|J(t)\|_2)''\ge0\) wherever the norm is positive, starting
with slope \(\|v\|_2\). The initial calculation for smooth fields
extends by density to \(H^2\), taking the Jacobi evolution there
to mean its continuous extension on finite time intervals via
the material formula and the estimates above. This proves the
dichotomy subject to review.
