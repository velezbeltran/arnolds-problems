# [1970-6](../../../catalog/1970/1970-6.json) · The periodic pendulum trace

29 December 2026. **Candidate extension of [18-cauchy](18-cauchy.md).** For the pendulum transport \(X=r\partial_w-\sin w\,\partial_r\) on \(\mathbb R\times(\mathbb R/2\pi\mathbb Z)\), consider smooth solutions \((\partial_t+X)G=H(t,w)\) with the weighted double exponential decay (1) in that note. The traces \(\widehat H(\omega_0,w)\) approximate any given complex mean-zero \(H^{1/2}\) function at all sufficiently small nonzero real carrier frequencies \(\omega_0\), with the pair allowed to depend on the frequency. The same carrier works for finitely many targets. This supplies the periodic input for the shear-limit transfer of [17-bloch](17-bloch.md), including mixtures of both parities. The first separate check is the physical patching of the constant angular mode of \(G\).

## Two families

Use the notation \(e,\alpha,s,\ell_e,b_e,\sigma\) of 18-cauchy, with \(\ell_e=s(\alpha)\). In its general-character construction replace the prescribed \(q_e\) by either function in the following array on \(0\le w\le\pi\), times an arbitrary density \(a\in C_c^\infty(-1,1)\). Extend the first row by oddness and periodicity and the second by evenness and periodicity.
\[
\begin{array}{c|cc}
 & w\le\alpha & w\ge\alpha\\ \hline
 - & \dfrac{\sin(\omega s)}{\omega}\dfrac{\sinh(\omega b_e)}{\omega b_e}
 &\dfrac{\sin(\omega\ell_e)}{\omega}
        \dfrac{\sinh(\omega(b_e-\sigma))}{\omega b_e}\\[4pt]
 + & \cos(\omega s)\cosh(\omega b_e)
 &\cos(\omega\ell_e)\cosh(\omega(b_e-\sigma))
\end{array}
\]
Both solve \((A_e+\omega^2)q_e=0\) distributionally, where \(A_e=2(e+\cos w)\partial_w^2-\sin w\,\partial_w\). Indeed the arc solutions agree at the turn and the weighted first derivative vanishes there. The functions are smooth through zero and \(\pi\) by reflection. Each is entire in frequency. Use the same \(W=\omega\sin(\omega\ell_e)\cos(\omega\ell_e)/\ell_e\), principal value and two-derivative correction \(d_\pm\) as at the end of 18-cauchy. That correction uses only the two outward slopes and the periodicity at neighboring arcs. There is no division by a character difference after prescribing \(q_e\). Thus all the smoothness, large-\(r\) and Fourier inversion estimates apply unchanged, including \(G=O((1+|r|)^{-1})\) and the stronger derivative estimates. In particular \(H\) has mean zero as a second derivative.

For the odd row write \(Q_e^-\) for its value at zero frequency without the density. For the even row write \(Q_e^+\) for the coefficient of \(\omega^2\) without density, its constant term being 1. Explicitly
\[
 Q_e^-=\begin{cases}s,&w\le\alpha,\\ \ell_e(1-\sigma/b_e),&w\ge\alpha,\end{cases}
\qquad
 Q_e^+=\tfrac12\begin{cases}b_e^2-s^2,&w\le\alpha,\\
                    (b_e-\sigma)^2-\ell_e^2,&w\ge\alpha .\end{cases}
\]
Since \(W/\omega^2\to1\) and the localization factor equals one at zero, the limits of \(\widehat H/\omega^2\) in the odd case and \(\widehat H/\omega^4\) in the even case are respectively
\[
 \partial_w^2\int_{-1}^1 a(e)Q_e^\pm(w)\,de . \tag{1}
\]
The limits hold in smooth spatial norms by the same local convolution in \(e+\cos w\) as in 18-cauchy. Taking the indicated scalar multiples at \(\omega_0\) is permitted. It remains to prove density of (1).

## Common recurrence and its spectral measure

Write \(q_n(e)\), \(n\ge1\), for sine coefficients of \(Q_e^-\) or cosine coefficients of \(Q_e^+\), using ordinary amplitudes. The first is strictly positive at \(n=1\) by positivity on \(0<w<\pi\). The second is also strictly positive at \(n=1\), by integrating by parts since \(Q_e^+\) strictly decreases there. Both first coefficients are smooth in interior \(e\), as seen by square-root substitution at the turn. Now \(A_e Q_e^-=0,\ A_e Q_e^+=-1\). On either trigonometric basis \(A_e\) has diagonal \(-2en^2\) and outgoing coefficients \(-n(n\pm1/2)\) to \(n\pm1\). The constant has zero image. Thus in both cases
\[
 n^{3/2} q_n(e)=q_1(e)\,p_n(-e),
 \qquad x p_n(x)=a_{n-1}p_{n-1}(x)+a_n p_{n+1}(x),
 \qquad a_n=\frac{n+1/2}{2\sqrt{n(n+1)}} ,
\]
where \(p_1=1,\ a_0=0\). These are polynomials of degree \(n-1\).

Let \(J\) be the half-line symmetric tridiagonal operator on \(\ell^2(n\ge1)\) with these off-diagonals and zero diagonal. It has norm at most one. Indeed \(J(\sqrt n)\le\sqrt n\) pointwise, so weighted Cauchy–Schwarz gives the bound first on finite sequences. By the spectral theorem with cyclic vector \(\delta_1\), \(p_n\) are orthonormal for the resulting probability measure \(\mu\) on \([-1,1]\), since \(p_n(J)\delta_1=\delta_n\).

We need only that \(\mu\) has smooth density in the open interval. For \(\operatorname{Im} z>0\), solve \(A_z q=\sin w\) by the smooth periodic odd function with derivative
\[
 q'(w)=-1+\frac{(z+\cos w)^{-1/2}}{\langle (z+\cos w)^{-1/2}\rangle}
\]
using principal roots and circle mean. The denominator has positive real part. Substitution checks the equation. The same recurrence gives \((z+J)(n^{3/2}q_n)=-\delta_1/2\). Conjugating \(J\) by alternate signs changes its sign, so
\[
 \int\frac{d\mu(x)}{z-x}=-2q_1
  =4\left(z-\frac{\langle\sqrt{z+\cos w}\rangle}
                    {\langle (z+\cos w)^{-1/2}\rangle}\right).
\]
Both means have continuous upper boundary values smooth in real \(z\in(-1,1)\). To verify this locally split the arcsine integral in \(t=\cos w\) near \(t=-\operatorname{Re} z\), then translate the variable so derivatives fall on a smooth compact density. The remaining integral stays away from the branch point. The boundary denominator has positive real part. Taking the negative imaginary part divided by \(\pi\) yields the asserted local density by the Poisson approximate identity.

## Density including the endpoints

Absorbing the nonvanishing \(q_1\), signs and reflection of \(e\) into the free smooth density, the amplitudes in (1) are
\[
 b_n=\sqrt n\int p_n(x)F(x)\,dx,\quad F\in C_c^\infty(-1,1).
\]
We prove density for the norm \(\sum n|b_n|^2\). If an annihilator has coefficients \(t_n\) with \(\sum |t_n|^2/n<\infty\), put \(v_n=\sqrt n\,t_n\). Then
\[
 T(\phi)=\sum_{n\ge1}v_n\int p_n\phi\,d\mu
\]
is a finite-order distribution supported on \([-1,1]\). Indeed subtract a polynomial of degree \(n-2\) for \(n\ge2\) from \(\phi\) using the Fourier cosine series of \(\phi(\cos\theta)\). Its uniform tail is \(O(n^{-4}\|\phi\|_{C^5})\) by integration by parts. This gives convergence since \(\sum |v_n|^2/n^2<\infty\). Smoothness of the interior spectral density and the annihilator property imply \(T=0\) there. Thus \(T\) is a finite combination of endpoint deltas and derivatives. By orthogonality \(T(p_n)=v_n\), evaluating with an implicit cutoff equal to one near the interval.

If \(T\ne0\), multiply by \((1-x^2)^k\) for its highest derivative order \(k\). The result is a nonzero combination of endpoint deltas. Its coefficient sequence still has finite \(\sum |v_n|^2/n^2\), since multiplication by \(x\) acts by the bounded three-term recurrence on this weighted space. Yet \(p_n(-1)=(-1)^{n-1}p_n(1)\) and
\[
 p_n(1)=\sqrt n\sum_{j=0}^{n-1}(2j+1)^{-1}
\]
by direct substitution. Any nonzero combination violates the weight condition on at least one parity. Hence \(T=0\), all \(t_n=0\), and the claimed density follows. The proof is analytic and uses no finite truncation criterion.
