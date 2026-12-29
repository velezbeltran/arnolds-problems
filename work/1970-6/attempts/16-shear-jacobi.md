# [1970-6](../../../catalog/1970/1970-6.json) · Jacobi growth on the indicated shear

29 December 2026. **Candidate result, hand derivation.** This treats the
variational equation on the exact shear of the printed problem. I use
the flat square \(2\pi\)-torus with the normalized area measure.
By changing sign if needed take \(X=(U(y),0)\), \(U(y)=\cos y\).
Let \(J(t)\) be the material Jacobi field with \(J(0)=0\) and
\(D_tJ(0)=v\), where \(v\) is a smooth zero-mean divergence-free initial
velocity perturbation. Write \(\xi(t)\) for the linearized Eulerian
velocity with initial value \(v\). For \(s\ge1\), define
\[
 R_s(T)=\begin{cases}
 T^{3/2-s}&1\le s<3/2,\\
 \sqrt{\log T}&s=3/2,\\
 1&s>3/2 .
 \end{cases}
\]
Then as \(T\to\infty\)
\[
 \sup_{v\ne0}\frac{\|\xi(T)\|_2}{\|v\|_{H^s}}\asymp_s R_s(T),\qquad
 \sup_{v\ne0}\frac{\|J(T)\|_2}{\|v\|_{H^s}}
                 \asymp_s T^{3/2}R_s(T).
\]
Both lower bounds hold on the real fields of horizontal frequencies
\(k=\pm1\), and for \(s>3/2\) one fixed vertical velocity proportional
to \(\cos x\) suffices. These are operator norms, allowing the data
to depend on \(T\). No claim is made for \(s<1\) or for prior novelty.

## Linearization and the threshold block

The mechanical index along this flow is just the time integral of
\(\|\partial_t J\|_2^2\) for variations satisfying the tangent
constraint, since the pressure is constant and the base is flat.
Thus no nonzero Jacobi field vanishes twice. For growth one needs
the linearized equation. Differentiating the geodesic with respect
to initial velocity gives the Eulerian linearization and
\[
 J_2(T)=\int_0^T\xi_2(t,x+tU,y)\,dt,\quad
 J_1(T)=\int_0^T\big[\xi_1+(T-t)U'\xi_2\big](t,x+tU,y)\,dt .
 \tag{1}
\]
This follows by integrating \(J_t=(DX)J+\xi\circ\eta\), with
\(\eta(t,x,y)=(x+tU,y)\). The zero horizontal frequency has
\(\xi_2=d\) constant, \(\xi_1=v_1-tU'd\), directly from the
linearized equations and spatially periodic pressure. It yields
\(J=Tv\). **This produces linear growth in Eulerian velocity if
\(d\ne0\).** Accordingly the first displayed estimate on \(\xi\)
is to be read for zero-mean velocities. The unrestricted Eulerian
norm has order \(T\), while the material estimate needs no
restriction.

For fixed \(k\ne0\), use complex Fourier coefficients and write
\(\sigma=\operatorname{curl}\xi\). Then
\[
 \dot\sigma=-ik U A_k\sigma,\qquad
 A_ke^{iny}=(1-1/(k^2+n^2))e^{iny}.
\]
Indeed the vorticity gradient is \(U\) in the vertical direction,
and the vertical velocity is \(ik(\partial_y^2-k^2)^{-1}\sigma\).
Different \(k\)'s decouple. The norm of \(A_k^{1/2}\sigma\) is
constant by self-adjointness of multiplication by \(U\).

For \(|k|>1\) this controls the full \(L^2\) vorticity uniformly,
and for \(k=1\) it controls all but \(n=0\). Treat \(k=-1\)
by conjugation. For \(k=1\) split the remaining modes into the
two half-lines with \(j=|n|\ge1\). On each write \(D_j=j/\sqrt{1+j^2}\),
\(z=D\sigma\), \(W\) for the half-line matrix with entries \(1/2\)
on both adjacent diagonals and zeros elsewhere, and
\(B=DWD\). Then
\[
 z(t)=e^{-itB}z(0),\qquad
 \dot\sigma_0=-i\sum_{\pm}\langle b,z_\pm(t)\rangle,\qquad
 b=D e_1/2
\]
with the scalar product linear in the second slot.
Thus consider \(w(t)=\int_0^t e^{-i\tau B}b\,d\tau\). The matrix
is real symmetric, hence the contribution from one side to
\(\sigma_0(t)\) is \(-i\sum_j w_j(t) z_j(0)\).

## Uniform control of the coefficients

I claim
\[
 \|w(t)\|_{\ell^2}\le C\sqrt{1+t},\qquad
 \sup_j|w_j(t)|\le C .                                          \tag{2}
\]
Here is a resolvent proof requiring only the spectral theorem.
For \({\rm Im}\,z>0\) near zero the free resolvent is
\[
 [(W-z)^{-1}]_{ij}=\frac{2(\rho^{|i-j|}-\rho^{i+j})}{\rho-\rho^{-1}},
 \qquad \rho+\rho^{-1}=2z,\quad|\rho|<1.
\]
Substitute into the recurrence with zero at the boundary.
The entries are uniformly bounded and have continuous individual
boundary limits, with \(\rho(\lambda+i0)=\exp(-i\arccos\lambda)\).
Writing \(V_{jj}=1/j^2\),
\[
 (B-z)^{-1}b=\tfrac12 D^{-1}(W-z-zV)^{-1} e_1 .
\]
Now \((W-z)^{-1}V\) is uniformly bounded on \(\ell^\infty\)
by summability. For small \(|z|\), expand by the Neumann series
there; in the upper half-plane the \(\ell^2\) solution is bounded
and must agree. Each coordinate has a continuous boundary limit
by dominated convergence using the summable weights at each
iteration. Its value is
\(-D_j^{-1}\rho^j+O(|z|)\), with uniform error in \(j\).
Consequently the mixed real spectral measure between \(e_j,b\)
has density
\[
 p_j(\lambda)=\frac{\sin(j\arccos\lambda)}{\pi D_j}+O(|\lambda|)
 \qquad (|\lambda|\le\lambda_0) ,                                 \tag{3}
\]
with the same uniformity for small fixed \(\lambda_0\).
Indeed integrating the imaginary part of the resolvent divided
by \(\pi\) against continuous tests supported in this interval
gives Poisson convolution tending to these tests in the spectral
integral. In particular the positive measure of \(b\) has a bounded
density there. Integrating \(\min(t^2,4/\lambda^2)\) gives the
first part of (2).

In the mixed spectral integral use
\[
 W_t(\lambda)=\frac{\sin(t\lambda)-i(1-\cos(t\lambda))}{\lambda}.
\]
The error in (3) contributes \(O(1)\). Outside this interval use
the uniform total variation bound \(\|b\|\) by Cauchy–Schwarz.

For the main term on \(|\lambda|<j^{-1/3}\) replace
\(\arccos\lambda\) by \(\pi/2-\lambda\). The integrated error
is \(O(j\int_0^{j^{-1/3}}\lambda^2d\lambda)=O(1)\).
Expanding the exponentials leaves only symmetric principal values
of \(e^{ia\lambda}/\lambda\), uniformly bounded for real \(a\)
by scaling and one integration by parts on the sine integral.
On the rest of this interval, treat dyadic pieces
\(d\le|\lambda|\le2d\) separately. The phases
\(\pm j\arccos\lambda+a\lambda\), \(a=0,\pm t\), have second
derivative of constant sign and size at least \(jd\). On each
piece the integral of the exponential times \(1/\lambda\) is
\(O(1/(d\sqrt{jd}))\). Indeed where the first derivative has
absolute value at most \(\sqrt{jd}\) use length, elsewhere
integrate by parts with monotone reciprocal derivative. This
is summable from \(d=j^{-1/3}\), proving (2).

It follows that
\[
 |\sigma_0(t)|\lesssim_s R_s(T)\|v\|_{H^s},\qquad 0\le t\le T,\ T\ge2 .
\]
Sum the squares weighted by \(j^{2-2s}\) in (2), using the
pointwise estimate for \(j\le T\) and the norm estimate above
that cutoff. Together with the other modes this gives the
Eulerian upper bound.

## The coherent part near zero spectral parameter

For odd \(j\) the mixed measure is even, since alternating signs
conjugate \(B\) to \(-B\) and preserve \(b,e_j\).
Consider either \(w_j(T)\) or the time average
\[
 \widetilde w_j(T)=\frac{2}{T^2}\int_0^T (T-t)w_j(t)\,dt.
\]
In either case, uniformly on the odd indices \(j\le\eta T\) for
one sufficiently small fixed \(\eta>0\), the integral over
\([-\lambda_0,\lambda_0]\) has the sign of
\(\sin(j\pi/2)\) and magnitude bounded below for large \(T\).
To verify this, first restrict to \(|\lambda|\le R/T\). In
(3) replace the numerator by \(\sin(j\pi/2)\) at integrated
cost \(O(\eta R+R/T)\), using the bound \(2/|\lambda|\).
The real scalar integral is \(2\int_0^R \sin x\,dx/x\), tending
to \(\pi\), or its normalized average with \(R\) replaced by
\(Rt/T\), also tending to \(\pi\). One may insert \(e^{-\epsilon x}\)
in the improper integral, obtaining \(\arctan(1/\epsilon)\)
by differentiation in the frequency, and remove it by the uniform
tail estimate from integration by parts.

For \(R/T<|\lambda|\le\lambda_0\), the error from (3) costs
\(O(\lambda_0)\). For the endpoint multiplier use nonstationary
phase on the main term. On either side of zero the first derivatives
of \(T\lambda\pm j\arccos\lambda\) are monotone and of size at least
\(T/2\), hence the cost is \(O(1/R)\) by integration by parts.
For the averaged multiplier its real part is exactly
\(2(T\lambda-\sin(T\lambda))/(T^2\lambda^3)\), so the tail has
the same bound even in absolute value. Choose \(\lambda_0\) small,
then \(R\) large, then \(\eta\) small.

On \(|\lambda|>\lambda_0\) the error vector in either calculation
has bounded \(\ell^2\) norm depending only on \(\lambda_0\), by
the spectral theorem and the multiplier bound. Thus for
\(1\le s\le3/2\) both vectors have weighted \(\ell^2\) norm with
weights \(j^{2-2s}\) on these odd indices at least
\(c_s R_s(T)-C_{\lambda_0}\). This proves the Eulerian lower
estimate by duality, choosing finite data on the positive half-line
and \(\sigma_0(0)=0\). Complex data can be turned into real fields
by adding the conjugate negative horizontal frequency.
For the displacement estimate use data attaining the corresponding
dual bound on \(\widetilde w\), so that
\[
 \left|\int_0^T(T-t)\sigma_0(t)\,dt\right|
     \ge c_s T^2 R_s(T),\qquad \|v\|_{H^s}=1 .
\]

## Passing to material coordinates

Remove the two exceptional Fourier coefficients \((k,n)=(\pm1,0)\)
from the nonzero horizontal part of \(\xi\), calling the result
\(\xi^\perp\). Its \(H^1\) norm is uniformly bounded for normalized
data by the conserved seminorm. Its contribution to (1) has norm
\(O(T^{3/2})\). Only the weighted integral in \(J_1\) needs proof.
Let
\[
 F_k(\lambda,y)=\int_0^T e^{it\lambda}(T-t)\xi^\perp_{2,k}(t,y)\,dt .
\]
Using the one-dimensional trace bound in \(y\) and changing
variables \(\lambda=kU(y)\) on each monotone half-circle gives
\[
 \int |U'(y)F_k(kU(y),y)|^2\,dy
 \le \frac C{|k|}\int \|F_k(\lambda,\cdot)\|_{H^1_y}^2\,d\lambda .
\]
Summing and using time Plancherel proves the claim. The exceptional
part has the same estimate multiplied in norm by \(R_s(T)\)
using its Eulerian bound.

On the band \(|U(y)|\le\delta/T\), the exceptional contribution
at \(k=1\) has horizontal coefficient
\[
 -i U'(y)\int_0^T(T-t)e^{itU(y)}\sigma_0(t)\,dt.
\]
Replacing the exponential by one costs at most
\(C_s\delta T^2 R_s(T)\) pointwise. For the averaged dual data
take a fixed sufficiently small \(\delta>0\). Since
\(|U'|\ge1/2\) there and the band has length comparable to \(1/T\),
this term has norm at least \(c'_s T^{3/2}R_s(T)\). It dominates
the \(O(T^{3/2})\) remainder for every \(s\le3/2\) under
consideration.

Finally for \(s>3/2\) use only an initial nonzero exceptional
mode. Its Eulerian coefficient remains constant since \(A_1\)
vanishes on it. The same band proves the material lower bound,
now without any remainder. In particular the first-harmonic
example grows superlinearly in material coordinates despite
being stationary in the linearized Eulerian equation.

**Scope and first check.** The linearized vorticity treatment here
uses the square periods and the first nonzero horizontal frequency.
It does not assert the same behavior on all rectangular tori.
The main items to audit are the uniformity in \(j\) of (3), the
averaged lower estimate and the trace estimate in (1).
