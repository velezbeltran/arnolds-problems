# Compressed output experiments · 1970-6 · 2026-12-29

**Exploratory only.** Test the remaining equal first modes with the
[frequency reduction](16-resolvent.md). The unresolved step is a
positive full matrix bound or a negative admissible variation.
[17-resolvent.py](../experiments/17-resolvent.py) evaluates small
spatial compressions using NumPy and ordinary floating quadrature.
There is no error certification. In particular the numbers below omit
both the high-mode Schur loss and the analytic collar and tail losses
of that note. They are diagnostics for choosing penalties.

## Normalization

For the quarter turn $J(x,y)=(y,-x)$ take basis functions
$$
 b_{pq}=\tfrac12\sum_{\ell=0}^3 i^{m\ell}
       \exp(i(p,q)\cdot J^\ell(x,y)),\qquad
 p>0,\quad q\ge0,\quad D=p^2+q^2\le N^2 .
$$
They are orthonormal for area divided by $4\pi^2$. Use the
Dirichlet-normalized columns $b_{pq}/\sqrt D$.
Along the positive cell only angular orders $n\equiv m\bmod4$
occur in the expansion in $e^{-in\theta}$. Use the negative cell
by changing $n$ to $-n$ and multiplying each column by $(-1)^{p+q}$.
The script averages over the first quarter $-\pi/4\le\theta<\pi/4$
by FFT after multiplying by $e^{im\theta}$. It uses the descending
arithmetic-geometric mean algorithm for the elliptic amplitude:
$\Omega=\operatorname{AGM}(1,a)$, $K=\pi/(2\Omega)$,
$\sin t=\sqrt{1-a^2}\sin\phi$ with elliptic argument $\theta/\Omega$,
$\cos s=a/\cos t$, $(x,y)=(s+t,s-t)$. Differentiate the arithmetic
and geometric iterations to compute the one-cell radial density
$2K|da/dK|/\pi^2=\Omega/[(\pi/2)\pi\,\partial_a\Omega]$.
The spectral integral uses the identity as its baseline and integrates
$W-1$ only on the retained radial interval and angular orders.
Subdivide radial intervals geometrically around the poles. Splitting
only at the pole and collar ends gave materially different results.

## Sign and size estimates

For the trace version of the test, replace the high Gram matrix by
its heuristic diagonal $C_j/N$ where
$C_j=2\operatorname{mean}_\theta|\partial_\theta P_j|^{-1}$.
This is motivated by replacing the high lattice sum by a local plane
integral. The tangential frequency integral would localize at equal
angles, and the normal tail would give $\int_{|\xi|>N}\xi^{-2}d\xi=2/N$.
No bound is asserted. The function checkG compares with direct summation
over $N<|k|\le256$ plus $C_j/256$ for the omitted part.
For the positive cell first resonance at $\omega=.75$ this gives
$NG_{jj}$ approximately $1.418,1.3981,1.3728,1.3729,1.3732$
for $N=8,16,32,64,128$, versus $C_j\approx1.3733$.
Agreement deteriorates for nearly singular orbits.

The script sets $N=16$, $|n|\le24$, $256$ angular samples, $6$
Gauss points per radial subinterval, $J_{\rm cut}=13.5$, $B=1500$,
$\epsilon=.002$ and collar cap $1/2$.
With zero collar penalty use only orders $m,m-4$ if resonant inside
the cutoff, and add the positive term $d T^*G^{-1}T$ in the energy.
For $m=1$ the smallest eigenvalues of the resulting unshifted
Dirichlet-normalized compression were

| $\omega$ | $d=0$ | $d=.25$ | $d=.50$ | $d=.75$ | $d=1$ |
|---|---:|---:|---:|---:|---:|
| .50 | −.754 | .019 | .081 | .102 | .113 |
| .75 | −1.034 | −.139 | −.016 | .027 | .049 |
| .90 | −1.542 | −.388 | −.119 | −.025 | .022 |

The $d=1$ column exceeds the admissible range for a full test.
Using instead a collar penalty $\rho=20$ without trace terms gave
$.073,.045,.077$. Large penalties can show positivity at small
cutoff while making the discarded losses prohibitive.

For the actual sufficient test one can keep $(D_*-W)$ as a multiplier
in the high block, $D_*=(A-d)N^2>\operatorname{ess\,sup}W$, and
replace the mixed term $W$ by $W-1$ by orthogonality. Completing the
square gives precisely the correction $(W-1)^2/(D_*-W)$ in (5) of the
linked note. In particular the threshold needs only an upper bound on
$W$. None of the sampled signs verifies (5).
