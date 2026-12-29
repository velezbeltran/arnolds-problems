# [1970-6](../../../catalog/1970/1970-6.json) · Coupled orders and an explicit inner interval

29 December 2026. I checked [20's coupled proof](../attempts/20-coupling.md)
for \(H=\cos x+\cos y\) on the standard square torus, including its
use of [the single-order inequality](../attempts/20-island.md). I found
no gap in either stated claim. In particular the smooth dependence on
the initial radius and bounded angle justifies differentiating the
cubic error near a center. The outer two-order estimate applies
Cauchy–Schwarz to the entire angular function before identifying the
coefficient. It does not assume orthogonality for the physical gradient.

**Stronger local claim.** At every temporal frequency \(\omega\ge0\)
there is a common \(L=L(\omega)\in[0.001,0.01]\) for both cells such
that the integral of the index density over \(0<I<L\) in each cell is
nonnegative for **all** smooth spatial streams, without a support
assumption. The density meant here is
\(|\nabla h|^2-\operatorname{Re}(h\overline{Xf})\), where
\(h=(X-i\omega)f\), as in the temporal Fourier version of
[Le Brigant–Preston (6)](https://arxiv.org/pdf/2304.05674v3#page=6).
The cutoff depends on frequency. Thus a negative test must have a
frequency with a negative outer integral. This argument does not
control that integral. All decimal bounds below are rational.

## The metric, with explicit errors

Use the action and flow angle \((I,\phi)\) of 20's notes, and set
\(e=2-|H|\), \(r=1-e/2\), \(J=\int_0^I(2-e)\,dI\),
\(\Omega=g(r)=\operatorname{AGM}(1,r)\), \(A=J/\Omega\).
Then \(e'=\Omega\), so for \(0<I\le0.01\),
\[
 e\le I,\qquad 0.995\le r\le\Omega\le1,\qquad
 1.99 I\le J\le2I .
\]
Center the physical coordinates and write them as
\((x,y)=(R\cos\chi,\pm R\sin\chi)\), choosing orientation along
the flow. Here R is the physical radius. Then
\[
 q=\dot\chi=\frac{x\sin x+y\sin y}{R^2},\quad
 e_R=Rq,\quad F=1/q,\quad
 \phi=\Omega\int_0^\chi F(e,\xi)\,d\xi .
\]
These identities hold in both cells. We may start from the nearest
axis by quarter rotations, so \(|\chi|\le\pi/4\) and the two angle
origins differ from the original ones only by constants.
The Taylor lower bound for \(1-\cos x\) gives \(R^2\le2.02e\)
(first use \(1-\cos x\ge2x^2/\pi^2\) for centered coordinates).
Thus \(0.996\le q\le1\). At fixed polar angle, putting
\(t_1=\cos\chi,t_2=\sin\chi\), one has
\[
 D:=F_e/F=q^{-2}\sum_{j=1}^2 t_j^4
 \frac{\sin(Rt_j)-Rt_j\cos(Rt_j)}{(Rt_j)^3}.
\]
The last ratio equals \(\int_0^1 v^2\operatorname{sinc}(vRt_j)\,dv\),
where \(\operatorname{sinc} z=\sin z/z\). Hence
\(0.16\le D\le0.34\). Since \(1/\Omega\) is the polar average
of F, let \(\mu\) denote the F-weighted average of D. Then
\[
 -\Omega'=\Omega^2\mu,\qquad
 |\phi_I|_{\chi\ \mathrm{fixed}}
 =\left|\Omega^2\int_0^\chi F(D-\mu)\,d\xi\right|\le0.145.
\]
Also \(|R_\chi|/R\le R^2/(12 q)\le0.17I\) at fixed I,
by differentiating e and using
\(|\operatorname{sinc} x-\operatorname{sinc} y|\le R^2/6\).

Write P for position and G for the matrix of dot products of the
coordinate gradients in \((I,\phi)\). Its determinant is one since
the coordinates preserve area in absolute value. Consequently
\[
 |G_{12}|=|P_I\cdot P_\phi|
 \le |R_\chi|/R+(q/\Omega)^2|\phi_I|_{\chi\ \mathrm{fixed}}
 (R_\chi^2+R^2)\le0.48 I .
\]
Indeed \(R_I|_\chi=\Omega/(Rq)\),
\(\chi_\phi=q/\Omega\) and
\(\chi_I|_\phi=-(q/\Omega)\phi_I|_\chi\).
The angular mean of \(G_{11}\) is A by the flux formula in 20's
note. Now \(\Omega^2 G_{11}=|\nabla H|^2=2e-(1-\cos x)^2-
(1-\cos y)^2\), whose range at fixed e has width at most
\(e^2/2\) and minimum at least \(2e-e^2\). Thus
\(|G_{11}/A-1|\le0.26I\). Put \(B=\operatorname{diag}(A,1/A)\).
For \(a=G_{11}/A-1\), \(b=G_{12}\),
\[
 B^{-1/2}GB^{-1/2}-1=
 \begin{pmatrix}a&b\\b&-a\end{pmatrix}
 +\operatorname{diag}(0,(a^2+b^2)/(1+a)).
\]
Its operator norm is at most \(0.6 I\). Reflection gives zero
mean off-diagonal entry, and determinant one and Jensen give
\(\overline G\ge B\). These estimates are independent of angular order.

## Absorption and the boundary term

Use 20's notation \(D_n=A|u_n'|^2+n^2|u_n|^2/A\) for angular
coefficients of h and \(D_\perp=\sum_{n\ne1}D_n\). By the metric
bounds, separating just order one gives
\[
 \overline{|\nabla h|^2}\ge
 D_1+(1-0.6 I)D_\perp-1.2I\sqrt{D_1D_\perp}
 \ge (1-2 I^2)D_1+0.8D_\perp .
\]
For the reserve in \(S_n=-(A\Omega')'-2n\Omega'\), use the AGM
iteration \(g(r)=a g(b/a)\) with \(a=(1+r)/2,b=\sqrt r\).
Since g is concave and \(g'(1)=1/2\),
\[
 g''(r)=g'(b/a)b''+a g''(b/a)((b/a)')^2\le-1/(8r^{3/2}).
\]
Thus 20's inequality yields
\(S_1\ge\Omega+J\Omega/(32r^{3/2})\ge\Omega+0.06 I\).
Also \(-\Omega'\ge\Omega/4\) and \(-\Omega'\le0.34\).
For \(n\ge2\), \(0.8 S_n\ge\Omega\). For \(n=1\),
\(p=1-2I^2\) and \(\sigma=\omega/n<\Omega\),
\[
 pS_1-p'(A\Omega'+\Omega-\sigma)
 \ge (1-2I^2)(\Omega+0.06I)-4 I A\cdot0.34\ge\Omega .
\]
This verifies the radial comparison in 20's proof with explicit
constants. Negative orders are covered by \(0.8 n^2/A\ge1\),
and order zero has no subtracted potential.

For positive orders take \(w=(\Omega-\sigma)\exp(n\int^I dt/A)\)
on the portion with \(\Omega>\sigma\). Substitution of \(u_n/w\)
in the radial inequality leaves the upper boundary term
\[
 p\left(n+\frac{A\Omega'}{\Omega-\sigma}\right)|u_n|^2,
\]
where \(p=0.8\) for \(n\ge2\). At an actual resonance this term
vanishes by the factor in \(u_n=i(n\Omega-\omega)f_n\), and the lower
endpoint contribution is zero as in 20's proof. At a nonresonant
cutoff L the only bad case is
\[
 0<n\Omega(L)-\omega<A(L)|\Omega'(L)|\le0.7 L .
\]

It remains to choose L avoiding all these bad cases simultaneously.
For \(0\le\omega<9\), any bad n belongs to
\((\omega,(\omega+0.007)/0.995)\), an interval of length less than
one. If \(L=0.001\) is bad then \(L=0.01\) cannot be bad since
the decrease in \(n\Omega\) is at least
\(0.009\cdot0.995/4>0.0007\). For \(\omega\ge9\) the same interval
has at most \(1.01+0.006\omega\) integers. For each, the total
excluded length is at most \(0.007\cdot4/(0.995 n)<0.029/\omega\)
by monotonicity. The union therefore has length less than 0.009,
as desired. The sum over angular modes is valid by Parseval on the
full coordinate derivatives on each regular annulus and absolute
integrability of the potential pair \(h,Xf\) by Cauchy–Schwarz.

This verifies an inner bound with a frequency-dependent free boundary.
The explicit metric estimates and endpoint selection are my derivation.
The comparison function and quadratic absorption follow 20's method.
No finite-dimensional truncation or numerical evidence is used.

## Application to the finite test across integer frequencies

The following variant of [16's resolvent test](../attempts/16-resolvent.md)
eliminates the divergent multiplier bound as frequencies approach integers
from below. It remains a sufficient criterion. The size of the matrices
can be large and I have not verified their required inequalities.

Apply the boundary selection above on \([0.0001,0.001]\) instead.
The same exclusion argument holds with both lengths and all excluded
widths divided by ten. Let C consist of the two disks \(I<L\), O their
exterior, and \(E=\int_O |\nabla h|^2\) in normalized area. Extend h
from O into C by harmonic filling in the auxiliary flat polar coordinates
\((\sqrt{2I},\phi)\). Subtract a common constant to make the extension
z mean zero. The original and shifted functions give identical nonzero
angular orders on O. I claim
\[
 \int_C |\nabla z|^2\le2 E,\qquad \|\nabla z\|_2^2\le3 E .
\]
Indeed the physical metric on the Dirichlet integrand lies between
0.97 and 1.03 times the auxiliary one up through \(I=4L\).
This follows from the 0.6 I estimate and
\(0.995\le A/(2I)\le1/0.995\). In the auxiliary metric an angular
coefficient b of order m in absolute value costs \(m|b|^2\) inside,
up to the common angular normalization. In the adjacent annulus
\(L<I<4L\) its cost is at least
\(m\tanh(m\log2)|b|^2\). In log radius the minimizer with free outer
endpoint is proportional to \(\cosh(m(\log 2-t))\) for
\(0<t<\log 2\). This proves the bound since \(\tanh(\log2)=3/5\),
and order zero costs nothing inside.

Take 16's bounded operator W but set every multiplier to zero on C.
Any adverse collar intersecting O has \(K_n>K(L)\), and
\[
 K(L)-K_0=K_0(1/\Omega(L)-1)\ge K_0 L\cdot0.995/4>0.00003 .
\]
Thus in 16's M bound keep only \(K_n>K(L)\) in the finite maximum.
For fixed cutoff parameters this is now uniformly bounded in frequency.
The radial collar estimate uses only E, since on a collar truncated on
the left by \(K(L)\) one can still integrate from the resonant endpoint.
The tail estimate uses z in the nonzero orders and costs three times
the original tail error, by the extension bound. Write \(A_0\) for one
minus the collar loss and three times the tail loss, using 16's corrected
prefactor \(D_J\) when required. Then
\[
 E_\omega(f)\ge A_0 E-\langle Wz,z\rangle .
\]
For a simple finite test one may use 16's matrix inequality with
\(A=A_0/3>0\) since \(E\ge\|\nabla z\|_2^2/3\).

A version retaining more energy of the low modes is as follows.
Let \(u=P_Nz\), \(v=z-u\). In the finite scalar Fourier subspace
\(0<|k|\le N\) let Q be the Gram matrix of the gradients of the
normalized exponentials \(e^{ik\cdot x}/|k|\) integrated only over C.
For any \(d>0\) put \(B=(1+d)(1-Q)+2(1+1/d)Q\). Then
\[
 E\ge\langle B^{-1}(-\Delta)^{1/2}u,(-\Delta)^{1/2}u\rangle .
\]
Indeed, pairing \(\nabla z\) with the gradient of a finite test in
this basis costs at most \(\sqrt E\) times the sum of the exterior
gradient norm and \(\sqrt2\) times the interior gradient norm. Squaring
bounds this by the form of B times E. Taking the dual proves the claim.
For \(0<\alpha<A_0\) with \(\alpha N^2/3>M\), retain \(A_0-\alpha\)
times this bound, and use \(\alpha E\ge(\alpha N^2/3)\|v\|^2\)
for the rest. Completing the square gives the sufficient test
\[
 P_N\left(W+\frac{W^2}{\alpha N^2/3-M}\right)P_N
 \le (A_0-\alpha)(-\Delta)^{1/2}B^{-1}(-\Delta)^{1/2}
\]
on the finite subspace. This addresses uniform boundedness of the
operators across integer frequencies only. It does not establish
their positivity comparison throughout a compact band.

## Sharper alternative using simultaneous deletion

After the extension argument, 16 added the single-pole deletion
construction (4) to [the resolvent note](../attempts/16-resolvent.md).
It gives a better comparison. Here are constants that also permit
**all** poles close to the center to be deleted simultaneously.

Fix \(0<\delta\le0.01\). For each positive n with a resonance at
\(0<I_n\le\delta\), delete order n only on \(0<I<I_n\), in both cells.
At fixed frequency only finitely many are deleted and the resonant
coefficients vanish on the joining circles. Denote the retained
output by \(\widetilde h\). The mean does not change. At each radius
below \(\delta\), define \(D_1\) as before only if order one is
currently deleted, otherwise set it to zero. Include **every** other
term in \(D_\perp\), including order one when retained. Young's
inequality on the mixed term gives, with \(p_1=1-0.024 I^2/\delta\),
\[
 \overline{|\nabla h|^2}\ge p_1D_1+(1-0.6 I-15\delta) D_\perp
 \ge p_1D_1+0.8\sum_{\substack{n\ge2\\\text{deleted here}}} D_n
 +(1-17\delta)\overline{|\nabla\widetilde h|^2}.
\]
Indeed the retained form is at most \((1+0.6 I)\) times its diagonal
model. The previous supersolution for order one still works, because
the loss from \(p_1\) and its derivative is bounded by
\[
 0.024(I^2/\delta)(1.0006+2\cdot2.011\cdot0.34)
 <0.06 I .
\]
Integrate each deleted order to its own resonant endpoint.
Thus the estimate (4) holds for simultaneous deletion with \(C=17\).
This avoids harmonic extension and preserves most of the gradient
norm. Only positive poles with \(K_n-K_0>0.995K_0\delta/4\) need
the costly collar treatment. The subsequent matrix comparison itself
remains unverified.
