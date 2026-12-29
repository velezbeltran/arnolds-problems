# [1970-6](../../../catalog/1970/1970-6.json) · Operator constants on the shear

29 December 2026. **Candidate refinement.** Use the setup in
[16-shear-jacobi](16-shear-jacobi.md) and [16-fixed](16-fixed.md).
Use normalized area and weight \((1+|m|^2)^{s/2}\) in \(H^s\).
For \(s\ge0\) let \(R_s(T)=T^{3/2-s}\) below \(s=3/2\),
\(\sqrt{\log T}\) at \(3/2\), and one above \(3/2\).
The following limits are for operator norms \(H^s\to L^2\) of
the displacement \(J(T)\) and zero-mean Eulerian linearization
\(\xi(T)\). Write
\[
 \lambda_j=\sqrt{1+j^2}(2+j^2)^{-s/2},\quad j\in\mathbb Z,\qquad
 (\mathcal V_s a)(r)=(1-r)\int_0^r y^{1-s}a(y)\,dy,\quad 0<r<1 .
\]
The last operator is on \(L^2(0,1)\) for \(s<3/2\). I claim
\[
 \lim_{T\to\infty}
 \left(\frac{\|J(T)\|}{T^{3/2}R_s(T)},\frac{\|\xi(T)\|}{R_s(T)}\right)
 =
 \begin{cases}
 (2\|\mathcal V_s\|,\sqrt{2/(3-2s)})&0\le s<3/2,\\
 (2/\sqrt3,\sqrt2)&s=3/2,\\
 (\sqrt{2/3}\|\lambda\|_2,\|\lambda\|_2)&s>3/2 .
 \end{cases}
\]
The first coordinate permits unrestricted mean as well. Key
checks are the even-index phase, high vertical tail, and scaled
material trace. The proof for \(s>3/2\) uses the spectral result
in [16-fixed](16-fixed.md). Lower regularities need only the
local spectral calculation and the estimates from Appendix M.

## A regularity-independent gain

On \(k\ne0\) use \(\|F\|_\infty^2\le
 C(|k|\|F\|_2^2+|k|^{-1}\|F'\|_2^2)\) on the vertical circle by
the fundamental theorem over intervals of length \(1/|k|\).
In the trace argument at \(\lambda=kU(y)\) of Appendix M the
factor \(1/|k|\) from this change of variables cancels the first
factor. The second term after cancellation has \(|k|^{-2}\),
paid by \(\partial_y\xi_{2,k}=-ik\xi_{1,k}\).
Thus for the complementary velocity, operator norm of the
material displacement remainder is
\(O(T^{3/2+(1-s)_+})\), since
\(\|\xi^\perp(t)\|_2\lesssim(1+t)^{(1-s)_+}\|v\|_{H^s}\) by
the interpolation at the end of Appendix M.

Hence for \(0\le s\le3/2\) only the exceptional velocity
matters at leading order for either norm. Its vertical displacement
component costs \(O(T R_s(T))\) so only its horizontal displacement
matters. Use complex \(k=1\), the same ratio as for real data
after adding the conjugate mode. Normalize input by
\(\sigma_j=\lambda_j a_j\) in terms of initial vorticity, so
\(\sum_{j\in\mathbb Z}|a_j|^2=1\).

## A step limit for the exceptional response

I claim for each fixed \(0<r\le1\), in the dual norm on \(a\),
\[
 \frac{\sigma_0(Tr)}{R_s(T)}
   =\frac1{R_s(T)}
         \sum_{0<|j|<Tr}(-i)^{|j|}\lambda_j a_j + o(1).
 \tag{1}
\]
This also holds in the square-integrated dual norm over \(0<r<1\)
by bounded convergence. As before
\(\sigma_0(t)=\sigma_0-i\sum_{\pm,j\ge1}D_j w_j(t)\sigma_{\pm j}\).
For any fixed \(A>1\), first restrict to \(j\le AT\).
The spectral region outside \(|\lambda|\le\lambda_0\) costs
\(O_{\lambda_0,A}(T^{(1-s)_+})\) by the uniform \(\ell^2\)
bound on this contribution to \(w\) from the spectral theorem.
This is \(o(R_s(T))\). The error in the mixed density (3)
of 16-shear-jacobi costs at most \(C\lambda_0\) per unweighted
coordinate, hence \(O_A(\lambda_0 R_s(T))\) in weighted norm.

On \([-\lambda_0,\lambda_0]\) retain the density
\(\sin(j\arccos\lambda)/(\pi D_j)\). For any fixed small
\(\delta>0\) exclude the strip \(|j-Tr|<\delta T\).
Choose \(\lambda_0\) small enough depending on \(\delta,A\).
In the integral for \(w_j(Tr)\) one can replace
\(\arccos\lambda\) by \(\pi/2-\lambda\) with error tending to
zero uniformly when \(j\to\infty\) on these retained indices.
Indeed after expansion the sine-integral phases are
\(j\arcsin\lambda\) and \(j\arcsin\lambda\pm Tr\lambda\).
Their derivatives on either half have constant sign and magnitude
\(\gtrsim_{\delta,A} j\), by separation and choice of \(\lambda_0\).
Outside \(|\lambda|<j^{-1/2}\) integrate by parts for
\(O_{\delta,A}(j^{-1/2})\); inside, the phase error costs
\(O(j\int_0^{j^{-1/2}}\lambda^2d\lambda)\).

Integrating the linearized phases on the entire line adds
\(O_{\lambda_0,\delta,A}(1/j)\) by parts. For odd \(j\) the main
term is the integral of
\(\sin(j\pi/2)\sin(Tr\lambda)\cos(j\lambda)/(\pi D_j\lambda)\).
For even \(j\) it is the integral of
\(i\cos(j\pi/2)(1-\cos(Tr\lambda))\sin(j\lambda)/(\pi D_j\lambda)\).
By the sine integral both equal
\(i(-i)^j\mathbf1_{j<Tr}/D_j\).
Bounded indices have negligible weighted norm after normalization.
On the excluded strip for \(\delta<r/2\), use the uniform
pointwise bound of Appendix M. The squared normalized cost there
is \(O_r(\delta+1/T)\).

Finally \(\|N^2w(t)\|_2\lesssim (1+t)^{5/2}\), \(N_{jj}=j\),
by Duhamel as in Appendix M, since \([N^2,B]\) costs at most
\(C\|Nw\|\) on \(w\), also when truncating the multiplier at
a finite height. Hence the squared contribution of \(j>AT\)
at most \(C(AT)^{2-2s-4} T^5\) costs \(O(A^{-2-2s})\) after
normalization. Fix large \(A\), small \(\delta\), then small
\(\lambda_0\), and let \(T\) grow. This proves (1), including
the case \(s=3/2\). The Eulerian limit follows by summing the
squares at \(r=1\).

## Limiting displacement

For \(s<3/2\) identify the input on each half-line with the step
function \(\sqrt T(-i)^j a_{\pm j}\) on \(((j-1)/T,j/T)\),
an isometry into \(L^2(0,\infty)\). Include all of \(L^2\) by
applying the adjoint isometry to the operators first. Thus their
norms do not change. Equation (1) shows that the map to
\(G_T(r)=(1-r)\sigma_0(Tr)/R_s(T)\) converges in operator norm
to the sum of two copies of \(\mathcal V_s\), extended by ignoring
input beyond one. In fact the two step kernels have values
\[
 (1-r)\frac{\sqrt T\,\lambda_j}{R_s(T)}\mathbf1_{j<Tr}
\]
and converge in \(L^2(dr\,dy)\) by dominated convergence,
using \(C(1+y^{1-s})\) on \((0,1)\). The limiting norm is
\(\sqrt2\|\mathcal V_s\|\).
At \(s=3/2\) replace \(\mathbf1_{j<Tr}\) by
\(\mathbf1_{j<T}\) at negligible cost, since for fixed \(r>0\)
the difference of squared masses divided by \(\log T\) tends
to zero and is bounded. This gives a rank-one map into the
fixed span of \(1-r\), of norm tending to \(\sqrt{2/3}\).

For the complex horizontal mode, the squared normalized material
norm from this component is
\[
 \frac1\pi\int_{-T}^T\sqrt{1-(z/T)^2}\,
       \left|\int_0^1 e^{izr}G_T(r)\,dr\right|^2dz .
\]
For fixed \(G_T=G\) the expression tends to \(2\|G\|^2\) by
Plancherel, uniformly on compact subsets by the uniform norm bound.
Both limiting images of the unit balls above are relatively compact
(the subcritical kernels are Hilbert–Schmidt). Thus the material
limit follows.

Finally for \(s>3/2\), (1) of [16-fixed](16-fixed.md) gives
pointwise convergence of the displacement norms after normalization
on smooth inputs. The Eulerian nonzero horizontal modes converge
in \(L^2\) to just the exceptional velocities: (5) there and
the \(L^2_t\) exceptional remainder give square integrability
after subtraction, while each fixed \(k\) has bounded time
derivative by the complementary vorticity bound and the formula
for \(\dot\sigma_0\). Hence each remainder tends to zero.
Truncation in \(k\) is uniform by the conserved seminorm.
For fixed real data the limiting Eulerian norm squared is
\(2|c(v)|^2+\|v_{\rm horizontal\ mean}\|_2^2\).
The limiting norm maps are continuous on any \(H^{s'}\) with
\(3/2<s'<s\). The bounds of Appendix M give equicontinuity
on this space, hence uniform convergence on the relatively
compact \(H^s\) unit ball by density and finite nets. Taking
suprema gives the remaining constants since the zero-mean shear
block contributes at most \(2^{-s/2}\le\|\lambda\|_2\).
No uniformity over \(s\) is asserted.
