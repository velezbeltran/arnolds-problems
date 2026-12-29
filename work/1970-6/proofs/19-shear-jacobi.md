# 1970-6 · Shear Jacobi proof check and extension

29 December 2026. Independent check of [16-shear-jacobi](../attempts/16-shear-jacobi.md), SHA-256 e96f1377ba0c30d99904cda2f2c090e981959cb230b53a61f3f0543faa73eac8. **Pass** for the stated \(s\ge1\) range. The following references use that version's notation.

* The \(k=0\) vertical constant evolves into \(-tU'd\) in the horizontal component, which cancels in (1) to give \(J=Tv\). The Eulerian mean restriction matters. With \(\sigma=\partial_x\xi_2-\partial_y\xi_1\), the base vorticity gradient is \((0,U)\), giving exactly the sign and nullspace in \(A_k\). The lost mean coefficient receives both half-line forcings, and sends none back. Transposing the real symmetric propagator gives the bilinear sum with \(w_j\), without complex conjugation.
* At the boundary \(i=1\) the free kernel reduces to \(-2\rho^j\). The factor \(D^{-1}/2\) gives the stated mixed resolvent. Each iterate of the correction operator on bounded vectors costs a uniform constant times \(|z|\sum j^{-2}\), independent of the output index. Thus taking continuous boundary values coordinatewise and recovering each mixed measure by the Poisson formula is justified, with a common error envelope in (3). Real symmetry is needed for the imaginary part there. No assertion of a bounded operator on \(\ell^2\) at the boundary is necessary.
* The principal-value sine estimate near zero and second-derivative estimate on the rest match at \(j^{-1/3}\), after clipping to the density interval. The averaged real multiplier equals \(2(T\lambda-\sin T\lambda)/(T^2\lambda^3)\), controlling the absolute tail by \(O(1/R)\). For either multiplier, odd \(j\) give even mixed measures and a coherent main contribution of magnitude tending to \(1/D_j\) up to the stated uniform truncation errors. The omitted spectrum is bounded in vector norm. Thus it cannot cancel a diverging weighted norm on the odd block, even at the logarithmic threshold. The fixed mode covers the bounded case.
* For \(F_k\) the Jacobian from each monotone branch is \(1/(|k||U'|)\), leaving \(|U'|\le1\) after the prefactor is squared. Uniform pointwise evaluation by the \(H^1_y\) norm and time Plancherel give the claimed \(T^{3/2}\) bound after summation. The lower band has length comparable to \(T^{-1}\) and no small \(|U'|\). Choosing \(\delta\) after the averaged dual estimate makes the exponential replacement error smaller than half the main term. Smooth finite dual data and the addition of the conjugate block preserve the lower estimates in real fields.

## Extension to all Sobolev orders

For the same smooth data and norm ratios the two exponents continue to hold for \(0\le s<1\), with \(R_s(T)=T^{3/2-s}\). For \(s<0\) both suprema at each \(T>0\) are infinite by the zero-mean shears \(v=(\cos ny,0)\). On unrestricted data the Eulerian norm for \(s\ge0\) has order \(\max(T,R_s(T))\), by the mean calculation.

Write \(N\) for multiplication by the vertical index. On every nonzero horizontal block after deletion of the exceptional modes, in variables \(z=A_k^{1/2}\sigma\), the generator is \(-ik B_k\) with \(B_k\) real symmetric tridiagonal and \(\|[N,B_k]\|\le1\) by the row and column bounds. The two diagonal changes between \(z\) and \(\sigma\) are uniformly bounded in all weighted spaces there. Commutation and Duhamel give
\[
 \|N e^{-ikt B_k}z\|\le\|Nz\|+|kt|\|z\|.
\]
One can first use clipped indices, then pass by monotone convergence. In the norm with squared weight \(k^2+n^2\) this costs \(O(1+|t|)\) uniformly. Dualizing gives the same bound with reciprocal weight. As velocity \(L^2\) corresponds exactly to that reciprocal vorticity weight, interpolation with the conserved unweighted estimate gives
\(\|\xi^\perp(t)\|_2\le C_s(1+|t|)^{1-s}\|v\|_{H^s}\).
In (1) its contribution is at most \(O_s(T^{3-s})\) by direct time integration and preservation of area.

For the exceptional coefficients use \(w'=b-iB w\) and the same commutator. From (2),
\[
 \|Nw(t)\|\le t\|Nb\|+\int_0^t\|w(\tau)\|d\tau
 \lesssim (1+t)^{3/2}.
\]
Interpolating the two vector bounds gives \(\|N^{1-s}w(t)\|\lesssim(1+t)^{3/2-s}\), exactly the weighted dual norm for the exceptional Eulerian estimate up to constants. The exceptional contribution to \(J\) is bounded by \(C T^{3/2}R_s(T)\) by the original band change of variables, since the exceptional coefficients have zero vertical frequency. This proves the two upper bounds.

On the odd block \(j\le\eta T\) the high-spectral error in the lower proof now has weighted norm \(O(T^{1-s})\), still negligible against the coherent \(T^{3/2-s}\). The finite dual data there normalized in \(H^s\) have \(H^1\) norm \(O(T^{1-s})\). Hence the original \(H^1\) trace proof bounds their nonexceptional material remainder by \(O(T^{5/2-s})\), strictly smaller than \(T^{3-s}\). This preserves the band lower bound. No endpoint estimates on the infinite-dimensional space of rough initial data are needed for this operator norm calculation over smooth data.

## Integrated version

Appendix M of the proof manuscript SHA-256 11bb4dc38b6188fb35ba037c2e7aa168896f2b36c4f779460c97b9a0df372bea, lines 6507–6727, passes with the extension for \(0\le s<1\). The clipped commutator estimates, three-lines interpolation on finite sequences, mean correction \(T+R_s(T)\), and the separate high-spectral and material remainders agree with the bounds above. [Lin and Xu, pp. 7–9](https://arxiv.org/pdf/1707.00278#page=7) indeed discuss the exceptional square-torus modes and the complement projection, with translation of the base shear. The growth rates here are separately derived.
