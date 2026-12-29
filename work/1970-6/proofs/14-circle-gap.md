# [1970-6](../../../catalog/1970/1970-6.json) · Integrable logarithm at the circle threshold

29 December 2026. Candidate lemma for the equality in 19-morse-count. Use the frozen circle matrix $M(\theta)$ of [19-circle](../attempts/19-circle.md), defining $\Gamma(q)$ as its envelope infimum at fixed $q>0$. For every fixed $\gamma>0$ and $Q>0$,
$$
 \int_0^Q q\log_+\frac1{|\Gamma(q)-\gamma|}\,dq<\infty.
$$
In particular this applies at the global infimum. Each compact subinterval of $(0,\infty)$ contains only finitely many zeros of the gap.

## Fourier reduction

Let $v(t)=\langle u(t,\cdot)\rangle$. Use unitary Fourier transform with kernel proportional to $e^{-it\xi}$. Minimize the numerator at fixed $v$ by the reciprocal weight normalized to mean one at each frequency. This gives
$$
 \int a(\xi,q)|\widehat v(\xi)|^2d\xi,\qquad
 a(\xi,q)^{-1}=\left\langle\big((\xi,q)^t M(\theta)(\xi,q)\big)^{-1}\right\rangle.
$$
Uniform ellipticity gives equivalence to squared $H^1$ norm for fixed $q>0$ and the optimum envelope belongs to $L^2_\theta H^1_t$. The closed constraints $v(\pm1)=0$ agree with the smooth infimum by density, correcting traces by two fixed smooth compact bumps of constant angular profile. The denominator $\Phi(v)=\int |v|^2/(1-t^2)$ is compact on this constrained space. Its integral within $\delta$ of either trace costs $O(\delta)\|v'\|_2^2$ by Cauchy; tails are uniformly small and local compact embedding applies elsewhere. Hence its positive maximum on the numerator unit ball is attained. The reciprocal $\Gamma(q)$ is continuous by relative weight comparison locally for $q>0$, and bounded above on $(0,Q]$ by a fixed trial.

At a minimizer with $\lambda=\Gamma(q)$ test the Euler equation with $(1-t^2)\psi$ for an arbitrary smooth compactly supported $\psi$. Thus $(1-t^2)a(D_t,q)v=\lambda v$ in distributions. After Fourier transform $F(s)=a(qs,q)\widehat v(qs)$ is a nontrivial smooth solution of
$$
 F''+(q^2-\lambda V(s))F=0,\qquad V(s)=1/a(s,1).
$$
The potential is positive and integrable, and holomorphic for complex $|s|>R$ with decay $O(|s|^{-2})$ there, by expansion of the reciprocal quadratic uniformly in $\theta$.

For real $q>0$ put
$$
 (F,F'/q)^t=
 \begin{pmatrix}\cos(qs)&\sin(qs)\\-\sin(qs)&\cos(qs)\end{pmatrix}Y.
$$
Then $Y'=(\lambda/q)V(s)(-\sin(qs),\cos(qs))^t (\cos(qs),\sin(qs))Y$. Its limits at both ends exist and the transfer $T(q,\lambda)$ between them is invertible by integrability. In particular $F$ is bounded, so $\widehat v(qs)=q^{-2}V(s)F(s)$ is integrable. The two trace conditions imply $\int e^{\pm iqs}V(s)F(s)\,ds=0$, which by the displayed system is exactly equality of the limits. Consequently
$$
 D(q,\Gamma(q))=0,\qquad D(q,\lambda)=\det(T(q,\lambda)-I).
$$
For fixed $\gamma>0$, the integral equation and Riemann–Lebesgue give
$$
 T(q,\gamma)=I+\frac{\gamma\int V}{2q}
 \begin{pmatrix}0&-1\\1&0\end{pmatrix}+o(1/q)
$$
as $q\to+\infty$ (second and higher iterates cost $O(q^{-2})$). Thus $D(q,\gamma)$ is nonzero for large positive $q$.

## Analytic bounds

$D$ extends holomorphically in $q$ throughout $|\arg q|<\pi/2$, entire in $\lambda$, with at most polynomial growth as $q\to0$ uniformly for $\lambda$ in compact sets. To see this, work with $|q|<Q'$ for any fixed $Q'$. Keep the real middle $[-2R,2R]$, and continue the ODE from either end to $s=\pm L/q$ in the corresponding exterior half-plane $|s|>R$, where $L>2RQ'$ is fixed. Holomorphic dependence follows from ordinary parameter dependence and path independence in those simply connected half-annuli. On the remaining tails use $s=\pm x/q$, $L\le x<\infty$, integrating the system for $Y$ with the trigonometric arguments now real. Its coefficient is bounded by $C |\lambda|x^{-2}$, so the two tail transfers and their inverses are uniformly bounded and holomorphic by compact uniform convergence. These definitions agree with the real transfer on positive $q$.

For the finite continuations take a circular arc of radius $2R$ then a radial path. The system for $(F,sF')$ in differential $ds/s$ has entries $0,1,s^2(\lambda V-q^2),1$, uniformly bounded. The logarithmic path length is $O(1+|\log|q||)$ giving polynomial growth for both transfers by Gronwall. Conversion at $s=\pm L/q$ is uniformly bounded and the central finite interval is bounded in $(F,F')$ coordinates. This proves the claim. By Cauchy the same polynomial bound holds for $\partial_\lambda D$. Hence on the real interval
$$
 |D(q,\gamma)|\le C(1+q^{-N})|\Gamma(q)-\gamma|
$$
for fixed $C,N$, by the uniform upper bound on $\Gamma(q)$.

## The logarithm

Away from zero, ordinary isolated zeros of $D(q,\gamma)$ suffice. Near zero take $q=q_0(1-z)$ on $|z|<1$ with $D(q_0,\gamma)\ne0$. Multiplying $D(q,\gamma)$ by a large enough integer power of $q$ and a small nonzero constant yields a bounded holomorphic $g(z)$ with $|g|\le1$ and $g(0)\ne0$. Then
$$
 \int_0^1(1-r)\log(1/|g(r)|)dr<\infty.
$$
Indeed Jensen gives $\sum_a(1-|a|)<\infty$ over zeros with multiplicities. Divide by their Blaschke product; the quotient is zero-free and bounded by one by successive applications of Schwarz's lemma. Its negative log modulus thus obeys the positive harmonic Harnack bound $O((1-r)^{-1})$. A single Blaschke factor contributes at most the integral for the positive real zero $b=|a|$, since the pseudohyperbolic distance to $r$ is minimized there. Write $x=1-r$, $y=1-b$. This integral is at most
$$
 \int_0^1 x\log\frac{x+y}{|x-y|}\,dx=O(y).
$$
Split at $2y$, using scaling below and $\log((x+y)/(x-y))=O(y/x)$ above. Summing proves the display. Rescaling and absorbing $O(1+|\log q|)$ from the polynomial factors gives the stated integral.

## Stronger power bound by one-turn continuation

In fact there are $c,N>0$ with $|\Gamma(q)-\gamma|\ge c q^N$ for sufficiently small positive $q$. In particular there is no sequence of exact equalities tending to zero. This argument can replace the Blaschke estimate if desired.

Fix $\lambda=\gamma$. Use $s$ on the positive end and replace $s$ by $-s$ on the negative end. On either exterior let $B(s,q)$ be the fundamental matrix for $(F,sF')$, initialized by the identity at $s=2R$. Under one positive turn of the complex variable $s$ around zero, $B$ is multiplied on the right by a monodromy matrix $M(q)$ holomorphic in $q^2$, since the loop is fixed and the equation depends on $q^2$. The eigenvalues of $M(0)$ have modulus one. Indeed the loop can be moved to an arbitrarily large circle, changing the monodromy only by conjugation. On those circles at $q=0$ the coefficient matrix in $ds/s$ tends uniformly to
$$
 \begin{pmatrix}0&1\\ \gamma\lim_{s\to\infty}s^2 V(s)&1\end{pmatrix},
$$
with two real eigenvalues. Hence the characteristic polynomial of the monodromy equals that of its exponential with multiplier $2\pi i$ by continuous dependence.

Take $L(q)=(2\pi i)^{-1}\log M(q)$ by a holomorphic logarithm branch near the spectrum at zero, using local matrix calculus. Then $L$ is holomorphic in $q^2$ near zero, with real eigenvalues at zero. The product $B(s,q)\exp(-L(q)\log s)$ is single-valued on $|s|>R$, locally holomorphic jointly. At $s=L_*/q$ for the fixed large transfer scale $L_*>0$ above, this product is therefore meromorphic in $q$ at zero. Indeed the same polynomial bound holds through one full bounded turn of the argument, including the log-exponential factor since $L(q)$ stays bounded. Its inverse is likewise meromorphic.

The outer tail transfers are themselves holomorphic at $q=0$ since $q^{-2}V(\pm x/q)$ is, with uniform integrable majorant on $x\ge L_*$. Thus, besides meromorphic factors, the only nontrivial factors in $D(q,\gamma)$ on the positive axis are entries of $\exp(\pm L(q)\log q)$. For distinct eigenvalues at zero, diagonalize locally. Each scalar exponential factors into a fixed real power of $q$ times a function analytic in $q$ and $q\log q$ near zero. At a repeated eigenvalue $r$ put $N(q)=L(q)-rI$. Then $N(q)^2=O(q^2)$ by Cayley–Hamilton at zero and even dependence. Separating the exponential series into even and odd terms shows that after extracting $q^{\pm r}$ the entries are analytic in $q,q\log q$ plus $\log q$ times functions analytic in the same variables.

Hence the determinant is a finite sum of real powers of $q$ times polynomials in $\log q$ times analytic functions of $q,q\log q$. Expand the analytic factors in absolutely convergent series. After grouping powers the exponents are in a finite union of integer translates of fixed real numbers bounded below, and each coefficient is polynomial in $\log q$. Some first nonzero coefficient must exist since the determinant is not identically zero. It dominates all later terms as $q\downarrow0$: for instance truncate each Taylor series at a total degree so high that the remainder, estimated using $O(q|\log q|)$ for the arguments, has strictly higher power than the leading one after restoring the fixed powers. This proves a polynomial lower bound for the determinant and hence for the gap by the bound on $\partial_\lambda D$.
