# [1970-6](../../../catalog/1970/1970-6.json) · An explicit positive curvature example

29 December 2026 UTC. **Candidate effective estimate.** In [the analytic construction](19-positive.md), every
$$
                        0<|\epsilon|\le10^{-16}
$$
works. This gives a specific analytic metric of strictly positive Gaussian curvature on the sphere and a nonzero stationary incompressible Euler flow without positive conjugate times. Its speed varies along all nonstationary orbits except the equator. I use the notation and identities (1)–(7) of that note, including its pole extensions and endpoint argument. This concerns a nonround sphere.

## Curvature

Put $p=1-s^2$. Substitution of the frame coefficients in (3) gives
$$
 2KA^3=A^3(2B_{s\theta}-A_{ss})
 + A^2(A_s B_\theta-A_\theta B_s-2B_\theta^2-2B B_{\theta\theta})
 + A(4B B_\theta A_\theta+(1+B^2)A_{\theta\theta})
 -2(1+B^2)A_\theta^2.
$$
Indeed before clearing denominators, $2K=2B_{s\theta}-A_{ss}-C_{\theta\theta}+(A_s B_\theta-A_\theta B_s)/A$. Use $C=(1+B^2)/A$.

Divide the polynomial right side by $p^3$ to form $N$. For fixed angle take the sum of absolute coefficients in $s,\epsilon$, weighting $\epsilon$ by $r=10^{-3}$. This norm is submultiplicative and bounds evaluation for $|s|\le1$, $|\epsilon|\le r$. Uniform upper bounds are
$$
\begin{array}{c|rrrrrr}
 &A/p&A_s&A_{ss}& A_\theta/p^2&A_{\theta\theta}/p^2&A_\theta/p\\
 \hline
 &2&20&220&4&4&4\\
 &B/p&B_\theta/p&B_{\theta\theta}/p&B_s&B_{s\theta}&B\\
 \hline
 &12&25&60&200&400&12 .
\end{array}
$$

For the table, $\|F\|\le960,\ \|G\|\le96$ with degrees 15 and 14. Each differentiation in $s$ costs at most the current degree. In particular $\|F''-8(sF)'\|\le960(210+128)$ and the analogous bound for $G$ is $96(182+120)$. For divisions write out the factors before taking norms. For example $F'/p=(1+42s^2)p^5-12s(s+14s^3)p^4$ and $\|p^k\|=2^k$.

Distribute the three powers of $p$ among the displayed factors. The norm of $N$ is less than $50000$, by summing bounds
$$
 8(800+220),\quad
 4(20\cdot25+4\cdot200+2\cdot25^2+2\cdot12\cdot60),\quad
 2(4\cdot12\cdot25\cdot4+145\cdot4),\quad
 2\cdot145\cdot4^2.
$$
In the last summand distribute two powers to one angular derivative and one to the other.

The constant coefficient in $\epsilon$ is $6s^2((1+s^2)/2)^3$. By (4), the linear coefficient vanishes to order at least two at $s=0$, and the quadratic coefficient there equals $1/8$. Therefore on the real interval,
$$
 N\ge (3/4-5\cdot10^7|\epsilon|)s^2
  +\epsilon^2/8-5\cdot10^{10}|s|\epsilon^2-5\cdot10^{13}|\epsilon|^3.
$$
Bound the mixed loss by $s^2/4+25\cdot10^{20}\epsilon^4$. Thus $N\ge .49s^2+.11\epsilon^2$ in the claimed range. This implies strict positivity up to the poles since $N=2K(A/p)^3$ extends there.

## The index

Use angular average and let $U^2=\sum_m E_m$. In (6) one may use $c_0=30/64$ by $|x-y|^2\ge|x|^2/2-|y|^2$ and $|D_0/R|\le3/8$. Here are explicit constants for the integration by parts in (7), also checked with slightly different choices in [the Fourier audit](../proofs/03-positive.md).

* For $J_4$, $e^4<64$ and $|(s^3R^2)'|\le5.5s^2 R$ give $\sqrt{J_4}\le8(5.5+2)\sqrt{E_m}$.
* For $J_2$ and $\alpha\ge1$ use $|w|\ge s^2/2$, giving $\sqrt{J_2}\le4\sqrt{E_m}$ by the integration of $(s^3)'/3$.
* For $\alpha<1$ outside the exception use a linear ramp between $d/8$ and $d/4$ in absolute latitude. Then $|s\eta'|\le2$ almost everywhere and $|(\eta s R^2)'|\le6R$. The middle interval $|s|\le d/4$ costs at most $E_m/(36m^2d^2)\le E_m$. Elsewhere the two terms of the integration by parts cost together at most
$$
     8\sqrt{J_2 E_m}(48\cdot4+2),
$$
using $|s|\ge d/8$ on the support and $1/d\le4|m|$. In particular $\sqrt{J_2}\le1600\sqrt{E_m}$.

Consequently if $h_o$ is the ordinary part and $h_*$ the single possible exceptional order, then
$$
 \|h_\theta\|\le U,\quad \|h_*\|\le U,\quad
 \|\sqrt R\,\partial_s h_o\|\le13000 U,\quad
 \|s\sqrt R\,\partial_s h_*\|\le500 U.
$$
Here the norms include angle average. In the two derivative bounds the terms differentiating $\sqrt R$ and $\chi$ each cost at most one unit in the corresponding mode, and the other terms cost $8\sqrt{J_2}$ or $8\sqrt{J_4}$.

Writing $\eta=|\epsilon|$, direct substitution in (1) yields
$$
 |A-R|\le34\eta |s|R,\quad
 |B|,\ |B_\theta|\le1000\eta R,\quad
 |B_s|\le 200000\eta,\quad |C-1/R|\le200\eta .
$$
Indeed $|F'|\le223 p^5$, $|G'|\le21p^5$ and $R\ge p/2$. Use the coefficient estimate above for $B_s$ and $|A-R|\le 17\eta p^6$ for $C$. In particular $A>0$ off the poles.

Since the diagonal perturbation of the exceptional order vanishes for $A$ and $B$, the $A$ error is at most
$$
  34\eta(13000^2+2\cdot13000\cdot500)U^2.
$$
The full $C$ error costs $200\eta U^2$. The ordinary $s$ derivative paired with any angular derivative costs at most $2\eta\cdot1000\cdot13000 U^2$ in the mixed term. Moving the exceptional $s$ derivative by both integrations by parts as in 19-positive costs at most
$$
 2\eta(200000+2\cdot1000\cdot13000)U^2.
$$
Together these costs are below $10^{10}\eta U^2$ for $U>0$ and vanish when $U=0$. Thus $I_\epsilon\ge .46 U^2$ on the initial test class. The approximation and endpoint arguments of 19-positive give the stated result. No numerical sampling enters these estimates.
