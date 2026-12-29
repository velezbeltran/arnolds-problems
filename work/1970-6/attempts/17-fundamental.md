# Harmonic tests for the first eigenspace · 2026-12-29

**Target.** For the square $2\pi$ torus and $\psi=\cos x+c\cos y$,
test for negative fixed-endpoint index, especially at $c=1$.
This is a finite calculation. It detects negativity near $1/2$.
The equal-amplitude case remains undecided by this test.

Use $L=c\sin y\,\partial_x-\sin x\,\partial_y$ and normalized spatial integrals.
For the index in [Le Brigant and Preston, §2, (6), p. 6](https://arxiv.org/pdf/2304.05674v3),
add the values for the real and imaginary parts of
$g=\sin(\pi t/T)e^{i\omega t} f$. With $h=(\partial_t+L)g$ the integrand is
$\|\nabla h\|^2-\Re\langle h,Lg\rangle$. Since the sine times its
derivative integrates to zero, the sum divided by $T/2$ is
$I_\omega(f)+(\pi/T)^2\|\nabla f\|^2$. A strict negative sign gives a
real test, also after approximating the temporal factors in $H^1_0$ by
smooth compactly supported functions.

Set $\widehat f_{pq}=i^{p+q}x_{pq}$, taking real $x$ since the resulting
matrix is real symmetric. In $\widehat{Lf}_{pq}=i^{p+q+1}(Sx)_{pq}$,
$S$ sends each $(p,q)$ to $(p\pm1,q)$ with weight $q/2$ and to
$(p,q\pm1)$ with weight $-cp/2$. Write $D_{pq}=p^2+q^2$. Parseval gives

$$I_\omega=\sum_{pq} D_{pq} (\omega x+Sx)_{pq}^2-
   (\omega x+Sx)_{pq}(Sx)_{pq}.$$

This is convex in $c$ for fixed $x,\omega$, as $D-1$ is nonnegative
away from the mean and $S$ never produces a mean.

[17-harmonic.py](../experiments/17-harmonic.py) searches by shells
$|p|+|q|=r$ with $1\le r\le N$. The two commuting reflections give
$x_{-p,q}=e_x(-1)^q x_{p,q}$, $x_{p,-q}=e_y(-1)^p x_{p,q}$ with
$e_x,e_y=\pm1$. Use normalized orbit sums, so an axial to interior
entry of $S$ acquires a factor $\sqrt 2$. The matrix
$S(D-1)S+\omega(DS+SD-S)+(\omega^2+\mathrm{shift})D$
has block bandwidth two. Include output shell $N+1$ in the quadratic
form. On detecting a nonpositive Schur pivot, back substitute a least
eigenvector, undo normalization and round to integers. Only the final
full-lattice integer convolution checks the sign, independently of all
floating-point and symmetry steps.

Running with NumPy and no arguments, the sector $(-1,1)$, $c=1/2$,
$\omega=6/25$, shift $1/75^2$ gave shell 183. Reusing this one integer
vector, the script checked $80^2 I_\omega+x^\top D x<0$ exactly at
$c=2499/5000$ and $2501/5000$. Approximate ratios
$I_\omega/(x^\top D x)$ were $-0.00015700408$ and $-0.00015773693$.
Thus the computational witness at $T=80\pi$ covers the closed interval
between these points by convexity. Rounding may vary by platform.
The script regenerates the vector and rejects a failed sign check.

With the optional flag `--grid`, scan $c=1$ up to shell 128.
The mixed sectors there are equivalent by exchange of axes and
multiplication by $(-1)^{p+q}$. No negative pivot was found on this
grid. Neither frequency discretization nor shell cutoff is controlled
for exclusion. The unresolved step is to get a negative witness or a
uniform positivity argument at equal amplitudes.
