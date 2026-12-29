# [1983-5](../../../catalog/1983/1983-5.json) · Sharp planar input in the odd ternary construction

29 December 2026. Candidate corollary of the overlapping layers and the complementary-arc observation in [15-three](15-three.md). For $d=2m+1\ge5$ the ternary all-real lower bound is
$$
 2m^3+m\binom m2+2\binom m3.
$$
This improves the printed working theorem in [the paper](../paper.tex) with $J_d=\binom{d-1}2$ by $m^2$ and supersedes the odd-degree numerical bounds of [13-odd-quadrics](13-odd-quadrics.md) and [13-odd-mixed](13-odd-mixed.md). It gives 18, 65 and 160 in degrees five, seven and nine respectively. The argument below for the planar input was independently checked by reviewer 11.

## A property of the terminal odd form

Use the one-real-direction construction in the paper, i.e. no optional terminal split. The plane polynomial $P$ may be chosen with $(d-1)^2$ real Morse points including $2m^2$ maxima and such that $B(t)=P_d(t,1)$ has degree $d$ and all $d-1$ stationary points simple real with positive values.

Indeed, in the initial cubic of the first layer, the two simple stationary points have strictly positive values by the lower bound on the local minimum. Positive vertical and horizontal dilations preserve this property. If $B$ of odd degree $r$ has it, with leading coefficient normalized to $-1$, consider
$$
 \ell^r B(t/\ell)\big((1+t)^2+\rho t^2\big),\qquad 0<\rho\ll1,\quad 0<\ell\ll_\rho1 .
$$
At $t=\ell u$ after division by $\ell^r$ we retain all $r-1$ simple stationary points with positive values. Off zero the limit is $-t^r((1+t)^2+\rho t^2)$. For $\rho=0$ this has simple stationary points at $-1$ and $-r/(r+2)$, with nonzero second derivatives. They persist at negative arguments and positive values for every sufficiently small positive $\rho$. Thus all $r+1$ points have the stated property. Each additional smallness choice is consistent with the first-layer construction.

In the joined terminal layer, in the $X,Y$ frame of the paper with $v=X/Y$, the last coefficient is
$$
 \frac{a^2}{1+\nu}\mu^r B_1(v/\mu) P_\nu(v/a)P_\sigma(v),\qquad P_\rho(v)=(1+v)^2+\rho v^2.
$$
Apply the preceding argument twice with inner contraction $\mu/a$ then outer contraction $a$. Equivalently the points on the $\mu$ scale come from $B_1$, those on the $a$ scale from $-v^rP_\nu(v)$ in that rescaled coordinate, and those at fixed scale from $-v^{r+2}P_\sigma(v)$. Take small positive $\nu,\sigma$, then $a$, then $\mu$, exactly as in the joined step. When stopping here only the first-layer construction for $B_1$ is needed. All terminal forms are covered by these two cases. The eventual change of axes can be undone, and the simple positive values persist after the arbitrarily small generic perturbation of the layered witnesses.

## Transfer

Now apply the last section of [15-three](15-three.md). In particular $c^{-d}P(ct,c)$ tends smoothly to $B(t)$ as $c\to+\infty$, yielding the $d-1$ stationary points on the line, with $m$ maxima. For the first escaping scale, with the paper's plane parameter $t$ and $\epsilon=0$,
$$
 t^{-m}q(x,1,tz)=\prod_i(z-\lambda_i-t\lambda_i^2x).
$$
Thus near the stationary points of $B(x)$ the polar values divided by $t^m$ converge smoothly to nonzero constants on every sheet, so the normalized angular function tends to a negative constant times $B^{1-d}$. We get $d-1$ simple stationary points per sheet first for small $t$ then small $\epsilon$. This supplies the whole complementary-arc count while the comparisons in the small arc around $[1:0]$ and the last escaping scale remain unchanged. All $(d-1)^3$ points are therefore real Morse, and each of the $m$ regular sheets contributes $2m^2$ maxima instead of $2m^2-m$.
