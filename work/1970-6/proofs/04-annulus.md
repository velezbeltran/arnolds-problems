# [1970-6](../../../catalog/1970/1970-6.json) · Independent annulus check

29 December 2026. **Pass for the stated partial result.** I checked
[17-annulus](../attempts/17-annulus.md) at SHA-256 prefix d7c590a8 and
[its verifier](../experiments/17-annulus.cpp) at 02b22447. A clean local
C++20 build with Clang, `-O3 -fsanitize=undefined -fno-sanitize-recover=all`,
reproduced all three output lines, including 1473 accepted boxes,
3019 calls and maximum 68027475017. I found no blocking defect.

* The negative critical equation at negative abscissae has the single minimum
  $2h_*=(1+2k^{2/3})\sqrt{1-k^{2/3}}$. Squaring gives exactly the cubic
  comparison in (1). At $k=0$ the separate equation gives three simple
  points. The upper endpoint for $a$ is at most $\sqrt{.8}$. The maximum
  in the lower endpoint check occurs at $R=2.35/4.05$ and is below .597.
  The derivative and $q>1-Ru$ inequalities keep the parametrized open path
  on the regular component. In particular a new component cannot appear
  during the path because the other two quartic roots stay nonreal.
  At merger the argument only identifies the turning orbit before the
  critical endpoint.
* I substituted $w+h=z+Y$, $w=RY$ in the cubic of
  [18-turn](../attempts/18-turn.md). Its root and the two coefficients after
  translation agree, including $R=1$. Logarithmic differentiation gives
  $U=K/K_m$ and $M_m=3-U^2K_{mm}/K$, agreeing with the implemented curvature.
  The sign reduction to $F$ drops a positive factor on the tested interval.
  The AGM bracket uses a convex combination of logarithmic derivatives at
  each finite step and requires no convergence estimate.
* On the increasing branch, direct differentiation gives
  $dv/d\chi=\ell\sin\chi/\zeta^2$. The argument derivative of
  $-J+i\sqrt Q$ has denominator $4\mathcal L$, giving the displayed
  physical factor $1/\sqrt{12}$. At branch endpoints one factors out
  $\sin\chi$ before differentiating in energy. Since $P'=0$, the
  time correction can start at either reflection point. Averaging in
  physical time and dividing by $P''/P$ gives precisely the ratio in
  [17-turning (3)](../attempts/17-turning.md).
* I checked the affine remainder estimates, including the integer floor
  of a square root (constant residual at most $2u_c+1$ in product units),
  the four linear residuals, the positive quotient bound, the Machin
  enclosure, panel orientation and mixed parameter terms in the partial
  primitive. The square-root rounding allowance $11u_c$ suffices.
  In `sine`, the Taylor inputs have no variable coefficients, so using
  only the central derivative and its error is valid. The angular variable
  disappears by averaging before moving to the next panel. Each successful
  strict comparison uses the enclosing endpoint and no oversized box is
  silently discarded.
* At a negative center the displayed identity for $r$ makes
  $x^2\le .1$ impossible because $1+2x^2-2h/C_0\le0$. Both transformed
  coefficient lists check. The positive-center equality case fits the
  ellipticity range of [17-critical](../attempts/17-critical.md).
  The negative-test alternatives and analyticity exclude additional
  stationary points conditionally as claimed. The local checks do not
  decide the remaining global temporal sign.
