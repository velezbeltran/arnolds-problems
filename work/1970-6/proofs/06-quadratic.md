# Independent audit of universal quadratic growth

29 December 2026. **Pass** on [19-quadratic](../attempts/19-quadratic.md) at 3af2209ece71. A numerical improvement is given below.

* On the harmonic mesh, \(H'=\Pi_{\rm harm}DY\). Subtracting \([X,H]\) from the complementary projection gives \(w\). Integration by parts with the transported skew pairing turns the second off-diagonal integral into the first, so both errors are bounded by a constant times \(h(1+Ch)\|DY\|^2\). The number of interior nodes is strictly below \(T/h\), also for durations shorter than \(h\).
* The mean-zero restriction is invariant for both unitary groups by area preservation. The steady flow preserves the Hamiltonian vector field of \(\zeta\), hence commutes with the complete flow generating \(M\). The spectral polar factors commute with \(U_t\) on their domains. Smooth approximation in spatial \(H^1\) implies graph convergence for the generator by bounded coefficients and closedness, hence for its half modulus. This justifies the integrated half-power identity even if fractional powers do not preserve the smooth core. The Hodge stream formula has the stated sign by cyclic integration by parts. The min-max bound on \(s_j(C)^2\) proves compactness by approximating \(C\) on finite Laplace spans. No boundedness of advection on fixed positive Sobolev spaces uniformly for all times is needed.
* \(B_I B_I^*\) has the stated norm integral by strong continuity on compact images, so is compact and controls the squared singular sums by the variational principle. Orthogonal input and output supports justify the block union, and geometric summation gives \((1+1/\sqrt2)d\). Truncating before taking the uniform large-rank limit leaves finitely many constants of size \(O(T)\), negligible on division by \(T\sqrt k\). On a negative subspace the map to \(u\) is injective even after discarding the terminal constraint.
* For the majorant extend \(M\) by zero on constants. The square-root form order is legitimate via the resolvent formula. The elliptic majorant has the stated order and symbol, with no use of elliptic calculus for \(M\) alone. I checked [Ponge, Theorem A (1.1)](https://arxiv.org/pdf/2612.02054#page=2). Integrating the squared unit directional derivative gives \(\pi|d\zeta|^2\). The coefficient obtained after summation and squaring is the one in (1).

## A factor of four

At each level \(q\), \(R_q\) maps inputs on the first halves to outputs on the second halves, annihilating the latter input space. Its symmetric part has block diagonal zero and two adjoint off-diagonal blocks. Thus its negative eigenvalues are exactly \(-s_j(R_q)/2\) for the positive singular values. For any orthonormal \(k\)-tuple,
\[
 -\sum_{i=1}^k\langle R u_i,u_i\rangle\le
             \tfrac12\sum_q \sigma_k(R_q).
\]
The right side was already estimated by the dyadic summation, now with the extra factor one half. This divides the asserted quadratic coefficients, both finite and asymptotic, by four. The linear term is unchanged.
