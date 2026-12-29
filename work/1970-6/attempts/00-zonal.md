# [1970-6](../../../catalog/1970/1970-6.json) · An energy formula and arbitrary quadratic weight without a common period

29 December 2026 UTC. **Candidate corollary** of [the smooth counting law](00-count.md). On the unit round sphere let $s$ be height, $\theta$ longitude, $R=1-s^2$ and orient by $ds\,d\theta$. Consider any zonal field
$$
              X=-\Omega(s)\partial_\theta,\qquad \Omega\in C^\infty[-1,1].
$$
Normalize its energy to that of unit rigid rotation, equivalently $\int_{-1}^1 R\Omega^2\,ds=4/3$. Then the quadratic weight for the count with multiplicity is
$$
 \mathcal C=\lim_{T\to\infty}\frac{N(T)}{T^2}
       =\frac1{24}\int_{\{\Omega'=0\}}R\Omega^2\,ds
       =\frac1{18}\cdot
         \frac{\int_{\{\Omega'=0\}}|X|^2\,d\mu}{\int |X|^2\,d\mu}.
 \tag{1}
$$
In the quotient the set in the numerator denotes the corresponding latitudes. Equality to $1/18$ occurs precisely at the rigid rotations. **Every** value in $[0,1/18)$ occurs even for strictly increasing positive $\Omega$ and strictly increasing vorticity, with no open region of common period. For each target one can take the field in any prescribed $C^\infty$ neighborhood of unit rigid rotation.

## Derivation

The vorticity $\zeta=2s\Omega-R\Omega'$ gives a steady solution since $\iota_X(\zeta\,ds\wedge d\theta)=\zeta\Omega\,ds$ is exact. Where $\zeta'\ne0$, the frequency in a regular vorticity coordinate has zero derivative just when $\Omega'=0$. Exceptional critical values can be ignored there by local submersion coordinates.

At every nonisolated zero of $\Omega'$ one has $\Omega''=0$ and hence $\zeta'=2\Omega$. Isolated zeros form a null set. Thus wherever the integrand in (1) matters, $\zeta'\ne0$ almost everywhere, and $|d\zeta|^2=4R\Omega^2$ there. The derivative of the flow is isometric at such points since the sole shear entry $-t\Omega'$ vanishes. Substitution in 00-count and angular integration prove (1). If $\Omega$ is nonconstant there is an interval with both $\Omega'$ and $\Omega$ nonzero, so the upper endpoint is impossible.

## Constructing every other weight

For $0\le\lambda\le2$ make repeated symmetric removals on $[-1,1]$. At stage $j\ge1$ remove from each surviving closed interval its open middle gap of length
$$
                       (2-\lambda)2^{1-2j}.
$$
The remaining compact set $K_\lambda$ has length $\lambda$, since the total removed at stage $j$ is $(2-\lambda)2^{-j}$. After $j$ stages the $2^j$ intervals have common length $2^{-j}(\lambda+(2-\lambda)2^{-j})$. Thus all gaps fit, the remaining lengths tend to zero and for $\lambda<2$ the complement is dense. At $\lambda=2$ one can formally bisect the intervals without removing any points.

Put $p(t)=\exp(-1/t)$ for $t>0$ and $p(t)=0$ otherwise. On a removed gap $(a,b)$ set $f_\lambda(s)=p(s-a)p(b-s)$ and on $K_\lambda$ set it to zero. For each fixed derivative order the terms at stage $j$ have derivatives bounded by $C_N 2^{-Nj}$ for any $N$, by flatness and the common gap bound. Each stage varies continuously with $\lambda$ in all derivative norms, using the same formula across zero-length gaps. Hence $f_\lambda$ is smooth and continuous in the parameter in the smooth topology.

Define
$$
       \Omega_\lambda(s)=a_\lambda
                \left(1+\epsilon\int_{-1}^{s} f_\lambda(u)\,du\right)
$$
where $a_\lambda>0$ is the unique constant enforcing the energy normalization. For small fixed $\epsilon>0$ each vorticity profile satisfies $\zeta'_\lambda>0$, by uniform convergence to the rigid profile in $C^2$ as $\epsilon\downarrow0$. The entire family converges uniformly to that profile in every fixed smooth seminorm, so can be taken in the given neighborhood. For $\lambda<2$ the frequency is strictly increasing because every open interval meets a gap. A common positive return time on an open set would make the continuous frequency constant on some interval, which is impossible.

The indicators of $K_\lambda$ vary continuously in $L^1$ since the finite stages do and the remaining removed length is bounded uniformly by $2^{1-j}$. Their weighted integrals in (1) therefore vary continuously. At $\lambda=0$ the coefficient is zero and at $\lambda=2$ it is $1/18$. The intermediate value theorem yields every requested coefficient.
