# [1970-6](../../../catalog/1970/1970-6.json) · Independent audit of Jacobi growth on the square shear

**29 December 2026.** I checked [16-shear-jacobi.md](../attempts/16-shear-jacobi.md), SHA-256 e96f1377ba0c30d99904cda2f2c090e981959cb230b53a61f3f0543faa73eac8. I found no substantive issue with either sharp estimate. Both are operator norms from initial velocity in $H^s$, $s\ge1$, to $L^2$ at a fixed time on the specified square torus. The Eulerian estimate uses mean-zero data. The material one works in both spaces. This checks the stated shear from p. 9 only. The broader variational question and priority are outside this audit.

## Equations and invariant subspaces

For $X=(\cos y,0)$ with standard signed curl, $\partial_y\operatorname{curl}X=U$. Biot–Savart gives the negative imaginary multiplier $-ik/(k^2+n^2)$ for vertical velocity. Thus linearized vorticity evolves by $-ikUA_k$. Spatial transport to material labels introduces the opposite phase, and integrating the triangular matrix $DX$ gives the factor $(T-t)U'$ in the horizontal Jacobi component. At $k=0$, the unrestricted constant vertical mode gives the stated Eulerian growth, and the two terms involving $U'$ cancel in material coordinates. The flat constant-pressure index argument excludes a nontrivial twice-vanishing field.

For $k=1$, $A_1$ kills the zero vertical Fourier index, so that index cannot feed back into either half-line. Each half-line evolves unitarily after conjugation by $D$, with $1/\sqrt2\le D_j<1$. The removed scalar is driven by the sum of the two first coordinates with coefficient $-iD_1/2$. The transpose and bilinear pairing used in recovering it are correct since the matrix of the exponential is symmetric. On all other nonzero horizontal modes, conservation of $\|A_k^{1/2}\sigma\|_2$ directly controls $H^1$ velocity.

## Resolvent and upper bounds

Subtracting the reflected free kernel gives zero boundary value and diagonal jump one, with first column $-2\rho^j$. Factoring
$$
 B-z=D(W-z-zV)D,\qquad V_j=j^{-2}
$$
gives the indicated resolvent on $b$. The free resolvent itself need not be bounded on $\ell^\infty$ up to the spectrum. Its product on the right with $V$ has uniformly bounded absolute row sums by the kernel near zero. The actual $\ell^2$ solution for positive imaginary part belongs to $\ell^\infty$ and solves the fixed-point equation. Uniform convergence of the Neumann series and summable weights yield continuous limits coordinate by coordinate. Uniform boundary convergence in $j$ of $\rho^j$ is unnecessary. For each mixed measure, reality follows from conjugation and variation is at most $\|b\|$. Poisson inversion against compactly supported tests excludes singular mass in the small interval and gives (3), including the sign and $D_j$ factor. The error is uniform because the tail after the zeroth Neumann term is $O(|z|)$ in the supremum norm. The measure of $b$ is $D_1/2$ times the first mixed measure.

Use the smaller of $\lambda_0$ and $j^{-1/3}$ for the central oscillatory integral. The phase replacement error is bounded by a constant times $j\int_0^{j^{-1/3}}\lambda^2 d\lambda$. Symmetric principal values of the separated terms are bounded by the sine integral. On each remaining dyadic piece the monotone first derivative changes at speed at least $jd$ in absolute value, giving $O(j^{-1/2}d^{-3/2})$ after the amplitude denominator, summable from $j^{-1/3}$. Outside the small interval a variation bound suffices. Together with the norm estimate this gives the squared dual bound
$$
 C\left(\sum_{j\le T}j^{2-2s}+T^{2-2s}(1+T)\right).
$$
The weights match initial velocity since on this half-line its squared $H^s$ norm is equivalent to $\sum j^{2s-2}|z_j|^2$.

## Sharp lower bounds and critical layer

The parity involution fixing odd indices flips the sign of $B$. Hence the imaginary multiplier integrates to zero on symmetric intervals for odd $j$. After scaling by $T$, the principal real integral on the core tends to $\pi$ as the scaled radius tends to infinity, also after averaging with density $2(1-t/T)dt/T$ by bounded convergence. The numerator error there costs $O(\eta R+R/T)$ uniformly for $j\le\eta T$. On the tail the phase slopes have magnitude at least $T/2$ for small $\eta$. Direct integration of the averaged sine kernel gives $2(T\lambda-\sin(T\lambda))/(T^2\lambda^3)$, whose absolute integral beyond $R/T$ is $O(1/R)$ for $R\ge1$. The stated order of constants leaves a uniform positive lower bound. The distant spectral part can cancel individual coordinates but its weighted norm is bounded since the weights do not exceed one. The odd partial sums still grow logarithmically at $s=3/2$. Finite-support maximizing dual data on this truncation are smooth. Adding the conjugate mode changes the norm by a fixed factor. Different data are allowed for the two operator norms.

In the material upper estimate, substitution on a monotone arc removes exactly one factor of $|U'|$, leaving $|U'|/|k|\le1/|k|$. The one-dimensional $H^1$ point-evaluation bound and time Plancherel give an integrated squared bound of order $T^3$ for the nonexceptional weighted term. The unweighted terms cost order $T$ in norm there. For the lower estimate the strip $|U|\le\delta/T$ lies near simple zeroes, has measure comparable to $\delta/T$, and satisfies $|U'|\ge1/2$ for large $T$. Freezing the phase costs at most the Eulerian upper estimate times $\delta T^2$. The order $T^{3/2}$ remainder can be discarded only when $R_s(T)$ diverges. The pure exceptional mode used at $s>3/2$ removes this issue entirely. There is no inference about one datum attaining the divergent operator factors at all times.
