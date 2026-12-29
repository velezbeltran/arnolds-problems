[1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 UTC · Operator constant audit

I checked [16-ballistic](../attempts/16-ballistic.md) at SHA-256 `a37dedb152b0b5515e70dcadd10917f28ddddb9164eefedd2b41c06cebfae961`, using [16-shear-jacobi](../attempts/16-shear-jacobi.md), [16-fixed](../attempts/16-fixed.md) and the low-regularity interpolation in Appendix M of `paper.tex` at `ceb7f40c2cec15e1`. **No material defect found.** The Eulerian claim requires the mean condition. Vertical mean variation gives an Eulerian shear growing linearly while its weighted displacement integral cancels that growth and leaves $Tv$.

### Uniform exceptional block

For the normalized area and $k=1$ the squared Sobolev cost per vorticity coefficient is $(2+j^2)^s/(1+j^2)$, including $j=0$. On the complementary block the trace estimate cancels its $|k|$ through the change of variables. The remaining derivative is exactly paid by divergence after removal, because the exceptional mode is itself divergence free. Time Plancherel gives a squared cost bounded by a constant times $T^3(1+T)^{2(1-s)_+}$, lower order also at $s=3/2$.

At the separated indices the inverse phase derivatives are monotone on each half and bounded by a constant times $1/j$. The lower endpoint $j^{-1/2}$ in the far integral thus gives the claimed uniform $O(j^{-1/2})$. The inner replacement error has the same size. For even $j$ the cosine subtraction produces
$$
 i\cos(j\pi/2)\big[1-\tfrac12(1+\operatorname{sign}(j-Tr))\big]/D_j.
$$
The odd contribution is $\sin(j\pi/2)\mathbf1_{j<Tr}/D_j$. Multiplication by $-iD_j$ yields the stated phase on both half-lines. The mixed-density error contributes $O_A(\lambda_0)$ after normalization. The spectral complement restricted to $j\le AT$ costs $O_{A,\lambda_0}(T^{(1-s)_+}/R_s(T))=o(1)$ even at the logarithmic threshold.

The clipped second-moment commutator has coefficients bounded by $Cj$ on each incident site. Integrating the known first moment gives the squared high-tail bound $C(AT)^{-2-2s}(1+T)^5$. After division by $R_s^2$ the endpoint even gains $1/\log T$. The deleted strip costs $O_r(\delta+1/T)$ in squared normalized norm and fixed indices are negligible. For passage to the time integral one can use the uniform upper bound on $[0,T]$, so constants depending on the fixed positive $r$ need no uniformity at zero.

### Volterra and material constants

Discard the initial $j=0$ term at normalized cost $O(1/R_s(T))$ in the first two regimes. On the two half-lines the adjoint step identification averages each cell with the conjugate phase, giving exactly the stated kernel. When $s>1$, the decreasing weight $y^{1-s}$ dominates its right-endpoint sample even on the first cell. For $s\le1$ a constant suffices. The squared majorant is integrable precisely below the threshold. As a direct check, the squared Hilbert–Schmidt norm of a single limiting block is $\int_0^1 y^{2-2s}(1-y)^3\,dy/3$. The operator norm of the sum on two independent copies is $\sqrt2$ times the one-copy norm by equal inputs.

At $s=3/2$ the squared weights are $1/j+O(j^{-3})$. Replacing the moving endpoint by $T$ costs $o(1)$ in integrated squared dual norm by domination by the total normalized sum. Both copies give squared mass two, and the output profile contributes $\int_0^1(1-r)^2dr=1/3$. Its range is a fixed line, so compactness is unaffected by the drifting input functional.

Changing variables $z=T\cos y$ on the two monotone halves gives the factor $1/\pi$ and one power of $|\sin y|$. Time Plancherel then contributes two to the squared norm. Compactness of the limiting images together with operator-norm convergence to them permits taking suprema. Thus the first two displacement constants are $2\|\mathcal V_s\|$ and $2/\sqrt3$. The Eulerian constants follow directly from the sums at $r=1$.

For the last regime, square integrability in time and bounded derivative on each fixed horizontal mode imply decay of the subtracted remainder. Uniform truncation follows from the conserved complementary seminorm. The normalized norm functions are equicontinuous on $H^{s'}$ for $3/2<s'<s$. Smooth density and finite nets on the compact closure of the $H^s$ ball there give uniform convergence. Real conjugation doubles both squared costs, so the fixed-data displacement coefficient $2|c(v)|/\sqrt3$ gives $\sqrt{2/3}\|\lambda\|_2$ as an operator constant. The horizontal mean block of the zero-mean velocity has norm at most the $j=0$ entry. This verifies the last pair as well.
