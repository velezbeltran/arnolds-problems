# [1970-6](../../../catalog/1970/1970-6.json) · Logarithms in the rotational case

29 December 2026 UTC. Candidate computation using [19-log-count](19-log-count.md). This also covers the finite-order rotational profiles of [19-rotational-count](19-rotational-count.md) with zeros.

Take data of 19-rotational-count without strict intermediate powers. Every possible \(T\log T\) row has \(\Omega_0\ne0\). Indeed if \(\Omega_0=0\), the coefficient \(c=-(R'\Omega)'/2\) has order at least \(p-1\), so no such entry can occur. At a listed row other than an interior quadratic turn use \(h=\operatorname{ord}\zeta'=\operatorname{ord} c\), since \(p-2+\tau>h\). At an interior quadratic turn use \(h=0\) only if \(\zeta'_0\ne0\). If \(\zeta'_0=0\) the row already contributes at most linearly by the rotational exception.

Thus the chart analysis in 19-log-count applies to every contributing neighborhood. At a row with negative angular speed reverse both coordinates \(s,\theta\) for that local calculation. Elsewhere use just the fixed radial partition and scalar upper estimates of 19-rotational-count, including the mean term there. In detail, for the upper bound localize the nonzero angular orders by a fixed partition of squares with one compact collar for each contributing neighborhood. The gradient cost is negligible as \(m\to\infty\). One can pay for this with an arbitrarily small fixed relative change in the angular mass alone, preserving the exact radial coefficient and the interior quadratic exception on the remaining pieces. This uses the derivative-cost estimate in 19-rotational-count, and that exception requires only half the angular mass. The finitely many bounded angular orders cost \(O(T)\). Accordingly no assumptions on stagnation circles or the twist outside the contributing neighborhoods are needed. For the upper and lower frequency integrals all choices of orientation on disjoint charts are independent, because both signs of frequency are counted and local fields are disjoint. Thus formula (1) of 19-log-count holds with these conventions.

## Evaluation at a separated root

Let \(h+\tau>0\), with notation \(q,D,a_0,b\) as in 19-log-count. The contribution of this row to \(\lim N(T)/(T\log T)\) is
\[
                (2-\tau)\,\frac{\pi D a_0^2}{24 q p^2 |b|}.
\]
Indeed \(G_*=\operatorname{diag}(r_0,1/r_0)\) where \(R\sim r_0|x|^\tau\). Thus only the mean matters. Rescale \(t\) by \(r_0\), and reflect it if necessary. Of the two Dirichlet half-lines at each root only the attractive one contributes, with form on \(H_0^1(0,\infty)\)
\[
               \int |v'|^2+|v|^2-\frac{\lambda}{t}|v|^2\,dt ,
       \qquad \lambda=\frac{|a_0|}{p\sqrt{|b|\,|z|}} .
\]
For the gradient-plus-mass Hilbert norm, the operator \(C:v\mapsto v/\sqrt t\) to ordinary \(L^2\) is compact by Hardy at zero and small weight at infinity. Write \(\mu_j\) for the positive eigenvalues of \(CC^*\). Integrating the count of \(\lambda\mu_j>1\) over the half-axis of \(z\) with sign matching \(b\) gives \(a_0^2\sum_j\mu_j^2/(p^2|b|)\). The kernel of \(CC^*\) is
\[
      \frac{\sinh(\min(s,t))e^{-\max(s,t)}}{\sqrt{st}},
\]
by the elementary Dirichlet Green function of \(-\partial_t^2+1\), first on compactly supported data. Thus using the squared kernel norm and \(s=tx\),
\[
 \sum_j\mu_j^2=2\int_0^1\frac{dx}x\int_0^\infty e^{-2t}\sinh^2(tx)\,\frac{dt}t
     =-\tfrac12\int_0^1\log(1-x^2)\frac{dx}x
     =\frac{\pi^2}{24},
\]
by exponential differences and the power series. Multiply by the number of available sides and \(D/(\pi q)\).

## Interior quadratic point

For \(h=\tau=0\), \(R_0=R(s_0)\), write \(A_\sigma\) for the one-dimensional Dirichlet operator of the form
\[
       \int_\mathbb R R_0 |v'|^2-\frac{a_0/b}{t^2-\sigma}|v|^2\,dt ,
       \qquad \sigma=\pm1 ,
\]
with Dirichlet traces at the real poles. The contribution equals
\[
          \frac{|b| R_0}{\pi}\sum_{\sigma=\pm1}
                    \operatorname{tr}(A_\sigma)_- ,
\]
where the negative part uses the absolute magnitudes. Indeed restrict again to the mean, rescale by \(\sqrt{|z/b|}\), and use \(D=q=1\). The index is the number of eigenvalues of \(A_{\operatorname{sign}(z/b)}\) below \(-|z|/(|b|R_0)\), so integrating yields the assertion. The forms are closed and semibounded by Hardy and Cauchy near simple roots and boundedness elsewhere. The count below each strictly negative threshold is finite by the same compactness as in 19-log-count, and its integrable majorant there proves finiteness of the traces.
