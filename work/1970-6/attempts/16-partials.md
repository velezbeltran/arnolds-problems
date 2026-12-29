# [1970-6](../../../catalog/1970/1970-6.json) · A criterion on every finite-enstrophy input

29 December 2026. **Candidate proof.** Use the sign \(U(y)=\cos y\),
normalized square torus and coefficient conventions in
[16-fixed](16-fixed.md) and [16-shear-jacobi](16-shear-jacobi.md).
For any fixed real divergence-free velocity perturbation
\(v\in H^1\) write
\[
 P(w)=\sum_{j\in\mathbb Z}(-i)^{|j|}\sigma_j w^{|j|},\quad
 A_n=\sum_{|j|\le n}(-i)^{|j|}\sigma_j,\quad
 S(t)=\begin{cases} A_{\lfloor t\rfloor}&t\ge0,\\ 0&t<0.\end{cases}
\]
Here \(\sigma_j\) is initial vorticity at \((1,j)\).
For material Jacobi displacement I claim
\[
 \left|\frac{\|J(T)\|_2}{T}-
  2\left(\int_0^T(1-t/T)^2 |S(t)|^2\,dt\right)^{1/2}\right|
 \le C\|v\|_{H^1},\qquad T\ge2 .                                \tag{1}
\]
For nonzero data the growth is linear with positive limiting slope
exactly when \(\sum|A_n|^2<\infty\), equivalently
\(P(w)/(1-w)\in H^2(\mathbb D)\) in Hardy-space notation.
In this case \(J(T)/T\) converges strongly. Otherwise (1)
gives an asymptotic equivalent, allowing intermediate rates.
The corresponding evolution on \(H^1\) uses continuous extension
from smooth initial data. The main new checks are the endpoint
barrier, uniform resolvent error and time-weight commutator.

## A sharper bound at both spectral endpoints

Use \(B=DWD\), \(V_n=1/(k^2+n^2-1)\), \(\kappa=\sqrt{1-\lambda^2}\)
on complementary modes as in [16-fixed](16-fixed.md). The
generalized solutions in (3) there satisfy, for \(d_n=\sqrt{k^2+n^2}\),
\[
 |u_n|\le C A\min(1,\kappa d_n)
\]
when the truncation contains all indices with \(\kappa d_n<1/4\).
Here \(A\) bounds the amplitudes of the free tails. It suffices
to treat \(0\le\lambda<1\) by alternating signs.
Use the already proved \(CA\) estimate outside that short index
range. Inside, \(\lambda>\sqrt{15/16}\) and
\[
 d_{n+1}+d_{n-1}-2d_n\le1/d_n
 <2(\lambda(1+V_n)-1)d_n.
\]
The first inequality follows from concavity of square root and
the second from \(V_n\ge d_n^{-2}\), \(1-\lambda\le\kappa^2\).
Comparing \(|u_n|/d_n\) at a possible interior maximum proves
the claim also inside. The zero half-line boundary costs nothing.

In the outgoing argument (4) there, the imaginary part now
gives
\[
 \tfrac\kappa2\sum |a_\pm|^2\le C\max|a_\pm|\min(1,\kappa d_j),
\]
so the diagonal density obeys
\[
 \rho_j(\lambda)\le C\kappa^{-1}\min(1,\kappa^2d_j^2).
\]
Take the finite truncations to infinity on each compact interior
interval, where the needed range is uniformly finite, and then
exhaust the spectrum, excluding endpoint eigenvalues as before.

In particular \(\rho_1\le C\) on the \(k=1\) half-line and
\(\sum_j \rho_j(\lambda)/d_j^2\le C\) uniformly, by splitting at
\(|j|=\kappa^{-1}\). Hence for all complementary initial vectors \(z\)
\[
 \int_\mathbb R\sum_j |(e^{-iktB}z)_j|^2 d_j^{-2}\,dt
     \lesssim k^{-1}\|z\|_2^2,\qquad k\ge1,
\]
by the mixed density inequality and Plancherel. Thus
\(\|\xi^\perp\|_{L^2_{t,x,y}}\lesssim\|v\|_{H^1}\).
Also \(\|\dot\sigma_0\|_{L^2_t}\lesssim\|v\|_{H^1}\)
using \(\rho_1\le C\) in the mixed integral for the exceptional
derivative. These estimates hold on the entire time axis.

## Reduction to one causal scalar function

Write \(f(t)=\sigma_0(t)\) for \(t\ge0\), zero otherwise. Normalize
\(\|v\|_{H^1}=1\). We have
\(|f(t)|\lesssim1+\sqrt t\) on positive time. Write
\(w_T(t)=(1-|t|/T)_+\). Then
\[
 \frac{\|J(T)\|_2}T=2\|w_T f\|_{L^2_t}+O(1).                     \tag{2}
\]
Indeed the zero horizontal frequency gives linear displacement.
The complementary part divided by \(T\) even converges in norm
in the sense of strong convergence of the field, by the preceding
\(L^2_t\) bound and the scaled trace from [16-ballistic](16-ballistic.md).
Namely the trace at \(\lambda=kU(y)\) after including \(U'\)
costs the integral of \(\|F_k\|_2^2+k^{-2}\|\partial_y F_k\|_2^2\)
in \(d\lambda\). The derivative is paid by incompressibility of the
whole complementary velocity, preserved by a temporal scalar.
Apply this to \(w_T\xi^\perp\) on positive time.

Use temporal Fourier transform \(\widehat f(\lambda)=\int f(t)e^{it\lambda}dt\).
The exceptional horizontal displacement divided by \(T\) has squared norm
\[
 \frac2\pi\int_{-1}^1 \sqrt{1-\lambda^2}
                            |\widehat{w_T f}(\lambda)|^2\,d\lambda .
\]
Replacing the integral by the full unweighted integral costs \(O(1)\),
since \(1-\sqrt{1-\lambda^2}\le\lambda^2\) there and the distributional
derivative of \(w_T f\) is a bounded-mass atom at zero plus a uniformly
bounded \(L^2\) function. On \(|\lambda|>1\) divide the derivative
transform by \(\lambda\). Plancherel gives \(4\|w_T f\|_2^2+O(1)\).
The vertical exceptional part divided by \(T\) is bounded by
\(T^{-1}\int_0^T |f|\le O(\sqrt T)\) crudely, but is actually
\(O(1)\) in spatial norm. For \(|U|\le1/2\) change variables and
apply Plancherel using \(\|f\|_{L^2(0,T)}=O(T)\). Elsewhere integrate
by parts against \(e^{itU}\), using \(\|\dot\sigma_0\|_2\le C\),
to obtain \(O(T^{-1/2})\). This proves (2).

## Local change in frequency

Choose a smooth increasing diffeomorphism
\(\phi(\lambda)=\lambda+\chi(\lambda)(\arcsin\lambda-\lambda)\)
equal to arcsine near zero and identity outside a small fixed
interval about zero, with a scaled smooth cutoff. Its derivative
can be made uniformly close to one by choosing the interval small.
Write \(U_\phi\) for the unitary transform in time defined in
frequency by \(G(\lambda)\mapsto\sqrt{\phi'(\lambda)}G(\phi(\lambda))\).
It acts by duality on tempered distributions. Then
\[
                    f=U_\phi S+e,\qquad\|e\|_2\le C.             \tag{3}
\]

First suppose the input is a trigonometric polynomial. Then the
difference belongs to \(L^2\) with a data-dependent bound.
Indeed [16-fixed](16-fixed.md) shows that \(f\) equals \(P(1)\)
on the positive half-line up to an \(L^2\) error. The same is true
of \(S\). Pullback of the Fourier transform of the positive half-line
indicator differs by an \(L^2\) function since the atom is unchanged
and \(\sqrt{\phi'}/\phi-1/\lambda=O(\lambda)\) near zero, with
principal values preserved by the odd local substitution.

To bound this difference uniformly, away from zero use the
positive-time derivative estimate for \(f\), plus its jump,
as above, and the formula
\(\widehat S(z)=iP(e^{iz})/z\) for \({\rm Im}\,z>0\),
taking boundary values. The latter has bounded \(L^2\) norm away
from zero since \(P\) has bounded circle \(L^2\) norm and the
squared factor \(|\lambda|^{-2}\) is summable across distant periods.

Near zero the resolvent formula for each half-line gives
\[
 \widehat f(z)=\frac{i}{z}
 \left(\sigma_0-\sum_{\pm,j\ge1}[(B-z)^{-1}b]_j D_j\sigma_{\pm j}\right).
\]
Put \(R=(W-z)^{-1}\), \(q=(W-z-zV)^{-1}e_1\).
Then \((B-z)^{-1}b=D^{-1}(Re_1+zRVq)/2\).
The first term gives exactly the main contribution
\(iP(e^{i\arcsin\lambda})/\lambda\) at nonzero real boundary
arguments using \(\rho=-i e^{i\arcsin\lambda}\).
The difference between that expression and \(\widehat{U_\phi S}\)
has uniform \(L^2\) norm by the same \(O(\lambda)\) scalar
difference and change of variables.

The remaining error has no factor \(1/\lambda\) after cancellation.
Here \(q_n\) is uniformly bounded by the Neumann argument.
For any finite sequence \(x\) we have, uniformly in \(n\),
\[
 \left\|\sum_j R_{jn}(\lambda+i0)x_j\right\|_{L^2(|\lambda|<\delta)}
    \le C\|x\|_2 .
\]
Indeed use the free kernel in Appendix M. The denominator stays
away from zero and the powers \(\rho^{|j-n|},\rho^{j+n}\)
give ordinary Fourier series in \(\arccos\lambda\) after splitting
at \(n\). Sum the resulting bounds against \(V_n\in\ell^1\).
This proves (3) for finite data with a uniform bound. Density
now proves (3) for all data, using tempered convergence from the
\(O(1+\sqrt t)\) bounds on \(f,S\) and weak compactness in \(L^2\)
for the remainder.

## The triangular weight

I now show
\[
                |\|w_T U_\phi S\|_2-\|w_T S\|_2|\le C.          \tag{4}
\]
Take \(\phi_a=\mathrm{id}+a(\phi-\mathrm{id})\), \(0\le a\le1\).
Use a smooth compact frequency cutoff \(\psi=1\) on a neighborhood
of the full perturbation support, and put
\(h_a=\mathcal F^{-1}[\psi\widehat{U_{\phi_a}S}]\).
Discarding the complement costs \(O(1)\) uniformly by the
bound on \(\widehat S\) away from zero. We have
\[
 \|\partial_t h_a\|_2\le C,\quad |h_a(t)|\le C(1+\sqrt{|t|}).
\]
For the first use the transform of \(S\) multiplied by frequency,
with \(\lambda\) comparable to \(\phi_a(\lambda)\).
For the second, \(h_a(0)\) is a pairing of \(S\) with a uniformly
Schwartz kernel by change of variables, and one integrates the
first bound. All \(h_a\) are smooth in time and parameter, by
compact frequency support and distributional differentiation.

In frequency their \(a\)-derivative is
\((b_a\partial_\lambda+b_a'/2)\widehat h_a\) with
\(b_a=(\phi-\mathrm{id})/\phi_a'\). This smooth compact symbol
vanishes to third order at zero. The generator in time is
\[
 L_a h(t)= i\int K_a(u)(t-u/2)h(t-u)\,du,\qquad
 K_a=\mathcal F^{-1}b_a .
\]
It is skew on Schwartz functions by integration by parts in
frequency. The kernels have all Schwartz seminorms bounded
uniformly, and moments of orders zero through two vanish.

Round the corners of \(w_T\) by convolution with an even smooth
probability bump of radius \(\delta=T^{1/3}\), obtaining \(W\).
Then \(W=w_T\) except within \(\delta\) of the three corners.
The change costs at most
\(C(\delta/T)\sqrt{T\delta}=O(1)\) in \(\|(W-w_T)h_a\|_2\).
We have
\[
 \|W'\|_\infty\lesssim T^{-1},\qquad
 \|W''\|_\infty\lesssim(T\delta)^{-1},\quad
 \|W'''\|_\infty\lesssim(T\delta^2)^{-1}.
\]
The key estimate is \(\|[W,L_a]h_a\|_2\le C\).
Indeed in the commutator integral the factor is
\(i K_a(u)(t-u/2)(W(t)-W(t-u))h_a(t-u)\).
Replacing \(h_a(t-u)\) by \(h_a(t)\) costs \(O(1)\) in \(L^2\)
by the derivative bound on \(h_a\), since the scalar factor
without \(K_a\) is bounded by \(C(1+|u|)|u|\) and translation
costs \(C|u|\).

Expand
\[
 (t-u/2)(W(t)-W(t-u))
    = t u W'(t)-u^2(t W''(t)+W'(t))/2+R(t,u).
\]
The displayed polynomial integrates to zero against \(K_a\).
The remainder vanishes unless \(t\) lies within \(\delta+|u|\)
of a corner, and is bounded by
\[
 C |u|^3\left((T\delta)^{-1}+(T+|u|)/(T\delta^2)\right).
\]
On that support \(h_a\) has \(L^2\) norm at most
\(C\sqrt{(T+|u|)(\delta+|u|)}\). The product is polynomially
bounded in \(|u|\) independently of \(T\) since
\(\sqrt T/\delta^{3/2}=1\). Integration against \(|K_a|\)
proves the commutator estimate.

By skewness on the smooth compact product \(Wh_a\), differentiation
of \(\|Wh_a\|_2\) costs at most \(\|[W,L_a]h_a\|_2\),
using a regularized norm at zero. Integrate in \(a\) and undo
the two cutoffs to obtain (4). Together with (2) and (3) this
proves (1). In fact on fixed inputs the errors in the two weight
comparisons are bounded even when the leading norm diverges.

## Consequences

If \(A\in\ell^2\) then \(S\in L^2\), hence \(f\in L^2\)
by (3). The full nonzero horizontal part of the velocity is
square integrable in time, and the trace argument proving (2)
gives strong convergence of \(J(T)/T\). The lower bound
\(\|J(T)\|\ge T\|v\|\) passes by approximation from smooth data.
Otherwise the leading norm in (1) diverges by monotone convergence.

For instance prescribe \(A_n=(1+n)^p\), \(-1/2<p<1/2\),
using only the positive half-line and the zeroth coefficient at
\(k=1\), together with conjugates at \(k=-1\) for a real field.
Thus \(\sigma_0=1,\ \sigma_j=i^j(A_j-A_{j-1})\) for \(j>0\).
The differences are \(O(j^{p-1})\), so the initial velocity is
in every \(H^s\) with \(s<3/2-p\), and
\[
 \|J(T)\|_2\sim
 2T^{3/2+p}\left(\int_0^1(1-r)^2r^{2p}\,dr\right)^{1/2}.
\]
At \(p=-1/2\) one instead has \(2T\sqrt{\log T}\). In particular
these examples realize every exponent strictly between one and
two on fixed finite-enstrophy inputs. They also show why extending
the fixed \(H^2\) dichotomy unchanged to any smaller Sobolev
exponent fails.
