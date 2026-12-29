# [1970-6](../../../catalog/1970/1970-6.json) · Independent audit of the fixed-input limit

**29 December 2026.** I checked [16-fixed.md](../attempts/16-fixed.md), SHA-256 d6bc62e45821e736987ec152e1354467b8030c716f026f4992f39cc8324bdad6, using the conventions and local resolvent estimate in the [previously audited](13-jacobi.md) shear note. No substantive defect found. This concerns the square torus shear in the printed problem, fixed real divergence-free data in $H^2$, and the specified positive-time material limit. It gives no general classification of steady solutions.

## Check directly from the material equation

For smooth data let $\pi$ be the first pressure variation. The Newton equation differentiated along the volume-preserving family at this constant-pressure flow gives $J_{tt}=-\nabla\pi\circ\eta$. Differentiated volume preservation gives $\operatorname{div}(J\circ\eta^{-1})=0$, hence $\langle J,J_{tt}\rangle=0$ by change of variables. Thus
$$
 \frac{d^2}{dt^2}\|J\|_2
 =\frac{\|J_t\|_2^2\|J\|_2^2-\langle J,J_t\rangle^2}{\|J\|_2^3}\ge0
$$
whenever $J\ne0$. Nonzero data give initial right slope $\|v\|_2$, so no subsequent zero is possible. This proves the lower bound without invoking sectional geometry. The finite-time evolution from the velocity formula is continuous from $H^2$ to $L^2$, by the companion estimates or the spectral bounds below. Thus the uniform-in-data inequality passes at each time to the stated extension, without requiring a differentiable family in the geometric group at that endpoint. In the kernel of $c$ it forces $\|J_\infty\|_2\ge\|v\|_2$. The horizontal mean always contributes $Tv_{\rm mean}$ by the exact cancellation in the companion.

## Spectral estimate

For positive $\lambda$ the forbidden sites indeed form one central interval, meeting the initial site in the half-line case if nonempty. Outside it, $V_j^M\le2\kappa^2$ for $\lambda>1/2$. There are $O(1/\kappa)$ small indices and the remaining inverse-square tail sums to $O(\kappa)$, uniformly also at large $k$. The free basis at each site has norm bounded independently of the site and determinant modulus $2\kappa$. The perturbed transfer therefore multiplies the bound by at most $1+CV_j^M/\kappa$ per allowed site. One-sided inward iteration on each end and the maximum principle from the strict forbidden inequality give the claimed uniform bound. The zero half-line boundary is essential for the latter.

With the outgoing root $e^{-i\arccos\lambda}$ the imaginary boundary term from summing against $\bar g$ is $-\kappa|a|^2/2$ per end and the source gives $-\operatorname{Im}g_j$. The homogeneous calculation excludes nontrivial outgoing null vectors. In finite dimension this implies local continuity and invertibility up to the open interval. The imaginary part of the inhomogeneous boundary solution has no source, so the transfer estimate applies even when the source index is forbidden. It gives $\operatorname{Im}g_j\le C\sqrt{2\operatorname{Im}g_j/\kappa}$ and hence the required bound. The two inverse $D^M$ factors cost at most two on the diagonal. Poisson inversion on compact interior intervals, alternating-sign symmetry, then norm convergence and absence of endpoint eigenvectors for the untruncated operator suffice. No uniform edge continuity of the boundary resolvent is required.

For arbitrary $z$, spectral projections on null sets vanish on a complete basis and hence identically. Matrix positivity gives the mixed density bound. Both form bounds $1\pm B\ge DVD$ are correct, as is inversion with a positive scalar regulator. Because $1/\sqrt{1-\lambda^2}\le(1-\lambda^2)^{-1}$, the summed inverse bounds control the squared mixed density. Time Plancherel costs $2\pi/k$. Multiplying by $k^2/(k^2+j^2)$ and summing over the output indices costs $O(k)$, canceled by this time scaling. The input weight $(k^2+n^2)|D_n\sigma_n|^2$ is at most $(k^2+n^2)^2|v_{k,n}|^2$. This proves exactly the claimed $H^2$ bound without a logarithmic loss.

## Coefficient and material limit

The exceptional mixed density is linear in $D_j\sigma_j$ with the real coordinate density from the companion. The factors $D_j$ cancel. Absolute summability follows by Cauchy–Schwarz with $\sum j^{-2}$. The resulting sine series is $H^1$ in angle, the central chart is nonsingular, and the two-sided Hardy inequality applies after subtracting its trace. The uniform $O(|\lambda|)$ remainder gives a bounded quotient there. Elsewhere the mixed density is in $L^2$ by the preceding bound. Consequently the integrated transform minus its constant is in $L^2$ on positive time, with the constant-density term handled by the sine integral. In the Abel identification the scalar factor is $-i/(\epsilon+i\lambda)=-1/(\lambda-i\epsilon)$. Transposition uses the real coordinate vector $b$ and gives the phase $(-i)^{|j|}$ without conjugation. Summability of the initial vector suffices for the limit.

After subtracting that vertical harmonic, the bounded trace operator applies to the remainder's vertical component on positive time since the weighted $H_y^1$ bound is integrated in time. The factor $(1-t/T)_+$ converges strongly as a multiplier on each fixed input. The removed vertical harmonic itself has vanishing vertical time average in $L^2$ by bounded convergence. For its horizontal contribution, averaging the real pair in $x$ gives $2|c|^2$. With normalized $dy/(2\pi)$ both monotonic arcs give the factor $1/\pi$ and leave $\sqrt{1-(z/T)^2}$ after substitution. Thus the limiting squared coefficient equals
$$
 (2|c|^2/\pi)\,2\pi\int_0^1 (1-s)^2\,ds=4|c|^2/3.
$$
This confirms $2|c|/\sqrt3$ as the norm coefficient and leaves order exactly $T$ for nonzero kernel data.
