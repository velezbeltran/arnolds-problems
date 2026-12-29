# [1970-6](../../../catalog/1970/1970-6.json) · The six rows at frequency .048

29 December 2026. **Candidate finite reduction** following [18-six](18-six.md), [16-adverse](16-adverse.md), [16-local](16-local.md) and [17-cross](17-cross.md). We give precise constants for a separate sign check on the parameter box
\[
   .75\le h\le .824,\qquad 0\le k\le .19,\qquad \omega=.048 .
\]
Use the same \(Z,g,p,Y_0,G,\mathcal B,D\) and area normalization as 18-six. The trigonometric polynomial \(f\) has mean zero, physical radius at most 20 and \(\|f\|_2\le300\). Take \(|a|\le6,\ |b|,|r|\le 5\). All six moments and all energy projections are on the mean-zero physical Fourier disk of radius \(N\in[21,80]\).

As in 18-six put \(R=(A_+^e,A_-^e,b_{\rm row},c_{\rm row},m,n)^t\). For the first four rows use the projections in (5) of 16-local. Use \(\mathcal W\) of 17-cross in row five and zero in row six. Subtract these from \(R\) to get \(B\). With \(E\) the secondary series of 17-cross, let
\[
 W=\frac{B G B^*}{1.002}+
 \operatorname{diag}\left(E_+-.56,E_--9,D_b-2.2,D_c-10,E-30,
                  \frac {500}{1.002\omega}\right).
\]

A sufficient test for a negative variation, and hence bounded gaps by the index argument of the paper, is
\[
 W>0,\qquad \mathcal B+(RY_0)^* W^{-1} RY_0+
                         .00002\,\|Y_0\|_D^2+10^{-6}<0 .          \tag{1}
\]
Unit phase factors applied to whole rows, in both \(R\) and \(B\), are immaterial.

### Assembly

Assume as before there is no regular annulus with a local period maximum. The collar proof in 16-collars then applies. Use in the first five rows the actual first resonant traces \(T\) of 16-local and 17-cross, in the sixth the critical half-sum \(n\). Write \(R'\) for this operator on polynomials. Write \(U\lambda=\sum_{j\le5}\lambda_j U_j\) for the four primary and one secondary local functions. Their disks are disjoint, and the small resonant orbits of one family miss the disks of the other family by the energy gap \(>.17\) and the Hessian bound 3. For coefficients \(\lambda\in\mathbb C^6\) put
\[
 \xi=GB^*\lambda/1.002,\quad K=500/\omega,\quad y=K\lambda_6/1.002,
 \quad x=\|\xi\|_D,\quad z=\|Y_0\|_D,\quad t=|y|/\sqrt K,
\quad P=|\lambda_1|+|\lambda_2|,\quad S=|\lambda_3|+|\lambda_4|,
 \quad H=|\lambda_5|.
\]

We solve
\[
          \mathcal C\lambda=R'\xi+(TU\lambda,y)^t=R'Y_0.        \tag{2}
\]
The following coercivity bound will absorb the later errors:
\[
\begin{split}
 2\Re\lambda^*\mathcal C\lambda-\lambda^*W\lambda
 \ \ge\ &\|\xi+U\lambda\|_D^2+1.001\,t^2+.001x^2\\
 &+.05P^2+.025S^2+15H^2 .                                      \tag{3}
\end{split}
\]
Indeed expansion before charging the projection errors gives a surplus \(.002(x^2+t^2)\) and the five diagonal deductions defining \(W\). The errors in the local blocks cost at most
\[
 .321P^2+.836PS+.016S^2+14.03H^2
\]
by (3)–(4) of 16-local and (1) of 17-cross. The errors in the mixed block cost at most
\[
 2x(.00043P+.00035S+.003H)
 \le .001 x^2+.001(P^2+S^2)+.027 H^2 .
\]
To check (3) it remains to absorb \(.372P^2+.836PS+.042S^2\) by the first four diagonal deductions. Apply \(2u_i u_j\le u_i^2 w_j/w_i+u_j^2 w_i/w_j\) to the four absolute entries with \(w=(1,.07,.23,.05)\). This needs less than \((.516,7.36,2.01,9.19)\), componentwise. Thus (3) holds and (2) is invertible under \(W>0\).

For the solution, \(Y=Y_0-\xi-U\lambda\) has all five first zeros. The sixth row gives \(n(Y_0-\xi)=y\); there is no sixth condition on \(U\lambda\). Correct the higher resonances by 16-local and 17-cross, calling the resulting mean-adjusted output \(Y'\). Write \(d'=\|Y'-Y_0\|_D\). Then
\[
\begin{split}
 (d')^2\le\ &\|\xi+U\lambda\|_D^2+.012P^2+.0003S^2+10^{-8}(x+z)^2\\
            &+j^2+2\cdot10^{-6}xj,\qquad
             j=2H+.0001(x+z)+.8t .
\end{split}
\]
For the mixed term the secondary correction is gradient orthogonal to its local function; its support has radius below \(2\cdot10^{-8}\). Hence it pairs against \(\xi\) by at most \(10^{-6}xj\) using \(\|\nabla\xi\|_\infty\le154x\) and Cauchy. Now \(2\cdot10^{-6}xj\le10^{-6}(x^2+j^2)\) and
\[
 j^2\le t^2+(2H+.0001(x+z))^2/.36
       \le t^2+12.3H^2+7\cdot10^{-7}(x^2+z^2).
\]


Apply the dual bound of 16-adverse to \(g\), multiplying it by the constant phase needed for \(p=Lg\). The upper bound is
\[
 \mathcal B+(d')^2+6.8\cdot10^{-7}(z^2+(d')^2)
              +\tfrac12\omega^2\|\mathbf1_{\{P_{\rm orbit}>2\pi/\omega\}}g\|_2^2.
\]
For the last term, \(|g|\le 51+.048\cdot41\cdot300+12|\log|\cos s||\) by counting frequencies through radius 20 using the same cell bound as in 16-local. Hence the .050 row in 16-adverse gives less than \(10^{-6}\). For the preceding terms use (3), and
\[
 2\Re\lambda^*(R'-R)Y_0
 \le 2z(.00008P+.0015H)
 \le .01P^2+H^2+3\cdot10^{-6}z^2.
\]
All losses fit (3) and the \(z^2\) allowance in (1). Indeed
\(\|U\lambda\|_D^2\le4000(P^2+S^2+H^2)\)
by bounding the displayed energy series by absolute values using \(\sum_{j>0\ {\rm odd}}j^{-2}=\pi^2/8\); use \(\|\xi+U\lambda\|_D^2\le2x^2+2\|U\lambda\|_D^2\) only in the term with factor \(6.8\cdot10^{-7}\).

Substituting (2) now leaves at most the expression in (1), by maximizing \(2\Re\lambda^*RY_0-\lambda^*W\lambda\). The resonant density argument invoked in 18-six gives a smooth negative test. This finishes the reduction.


### Parameters for the finite test

It suffices to certify (1) when \(h\ge .78\) or \(k\ge .06\). Indeed for \(.75\le h\le.78,\ 0\le k\le.06\), in the notation of [17-critical](17-critical.md), the center equation gives \(0\le z<.0241\) by evaluating \(\sin z+.75\sin2z\) at .0241 and using monotonicity on the interval through \(\pi/4\). Thus \(C>.9997,\ h\le T\le.783,\ 1.081<\ell<1.1\). Therefore
\[
 \tan^2 z<.000582<
 \frac{3(.081)^3(4.081)}{1.21(9-6\cdot1.21+5\cdot1.21^2)}
 \le\frac{3(\ell-1)^3(\ell+3)}{\ell^2(9-6\ell^2+5\ell^4)}.
\]
This gives \(0<\beta<1/4\), which is sufficient by [18-hex](18-hex.md), (8). It requires no equality-case argument.

The intended coordinates for the remaining test are
\[
 h=.787+.037 x,\quad t_*=.195(1+y),\qquad
 k=t_* (2h-\sqrt{1+t_*^2})/(1-t_*^2),\qquad -1\le x,y\le1 .
\]
They cover the box, since \(t_*\le .38\) in 17-cross. Outside the stated box, polynomial quantities occurring while interpolating may still be evaluated. No sign conclusion is inferred there.

