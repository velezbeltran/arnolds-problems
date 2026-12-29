# [1970-6](../../../catalog/1970/1970-6.json) · Six moment rows for two tied leaders

29 December 2026. **Candidate reduction.** Assume
\[
 .75\le h\le .867,\quad k\ge0,\qquad 125h^2+293k^2\le100,\quad
 \omega=.033 .
\]
The sufficient sign test below uses only critical graph integrals of trigonometric polynomials, ordinary finite sums and a six by six matrix. Inputs are [16-collars](16-collars.md), [17-secondary](17-secondary.md), [18-local](18-local.md) and [18-tied](18-tied.md). A uniform negative certificate on a parameter region remains to be supplied.

Use area mean, \(D\) for gradient pairing, \(L\) for flow differentiation, \(G\) the inverse positive Laplacian on mean-zero scalars. Take
\[
 Z=2a s+2i b t+(2r/d)\log|\cos s|,\quad g=Z-\omega f,\quad p=Lg,\quad Y_0=Gp,
\]
with \(a,b,r\) real of modulus at most 10 and the same lifts of \(s,t\) as in 18-tied. Take \(f\) a mean-zero complex trigonometric polynomial of physical radius at most 39 with \(\|f\|_2\le10^4\). Use the full mean-zero physical radius 40 Fourier space for rows. Define
\[
 R=(A_+^e,A_-^e,b_{\rm row},c_{\rm row},m,n)^t,\qquad
 B=R-(D(U_j,\cdot)_{\rm formula})_{j=1}^6.
\]

Here \(m,n\) are the secondary half-difference and half-sum moments. For the first four projections use the infinite series in 18-local after (7), and for the last two use zero. Set \(E_+,E_-\) to the right sides of (1) in that note, with \(D_b,D_c\) from its radial estimate. Define
\[
 K=\operatorname{diag}(43,3000)/\omega,\qquad
 W=\frac{BGB^*+(0_4\oplus K)}{1.002}+
 \operatorname{diag}(E_+-.54,E_--10.8,D_b-1.85,D_c-11,0,0).
\]
The test is
\[
 W>0,\qquad \mathcal B+(RY_0)^* W^{-1} RY_0+
            2\cdot10^{-7}D(Y_0,Y_0)+10^{-8}<0,                        \tag{1}
\]
where
\[
 \mathcal B=\Re\langle p,p+i\omega g\rangle-\langle p,Gp\rangle
 =-\omega(4dh ab+4kbr)+\omega^2
 \left[\langle Lf,(1-G)Lf\rangle-2\Re\langle LZ,i f\rangle+
                  \omega\Re\langle Lf,i f\rangle\right].
\]
The identity uses \(G LZ=LZ\) and skewness on each closed orbit. The constants of the lifts do not enter. In particular no division by orbit frequencies occurs in the finite-dimensional formula.

### Proof of the sufficient test

As in 16-collars assume there is no positive local maximum of period on a regular annulus, since otherwise there is already a negative test. Then all regular resonances occur in the two indicated graph collars. We may work with \(H^1\) outputs having zero resonant coefficients, by [18-resonance](18-resonance.md), with the same argument in the presence of the intermediate period minimum, which lies below resonance.

Let \(T\) be the actual four primary rows from 18-local, and \(R'\) be \(R\) with these in its first four entries. For \(\lambda\in\mathbb C^6\), write
\[
 \xi=GB^*\lambda/1.002,\quad
 U\lambda=\sum_{j=1}^4 U_j\lambda_j,\quad y=K\lambda_{5:6}/1.002,\quad
 x=\|\xi\|_D,\quad t=\|K^{-1/2}y\|,\quad z=\|Y_0\|_D .
\]
Take \(P=|\lambda_1|+|\lambda_2|,\ S=|\lambda_3|+|\lambda_4|\). Solve
\[
       \mathcal C\lambda=R'Y_0,\qquad
       \mathcal C\lambda:=R'\xi+(T U\lambda, y)^t .                 \tag{2}
\]
To see invertibility expand the quadratic expression
\[
 2\Re\lambda^*\mathcal C\lambda-
 \{1.0015(x^2+t^2)+2\Re D(U\lambda,\xi)+D(U\lambda,U\lambda)
                +.002P^2+.00002 S^2\}.
\]
It is bounded below by
\[
 \frac{\lambda^*(BGB^*+(0_4\oplus K))\lambda}{1.002}
 +\sum_{j=1}^4 (E_+,E_-,D_b,D_c)_j |\lambda_j|^2
 -(.405P^2+.731PS+.013 S^2).
\]
Indeed use (4), (6), (7) and the projection errors in 18-local. The mixed polynomial errors cost at most \(2(.000225P+.0002 S)x\), absorbed by \(.0005x^2+.000102(P+S)^2\). In bounding the angular part, use \(2(.123+.24k)\le .3996\) and energy accuracy .0005.

Even after subtracting another \(.005P^2\), this lower bound dominates \(\lambda^*W\lambda\). To check, distribute each mixed product by \(2u_i u_j\le (w_j/w_i)u_i^2+(w_i/w_j)u_j^2\) with \(w=(1,.05,.22,.036)\). For invertibility of (2), the braces are nonnegative, being the energy of \(\xi+U\lambda\) with additional squares.

For the solution put \(Y=Y_0-\xi-U\lambda\). Its primary rows vanish. The last two rows of the polynomial part equal \(y\). Correct all higher primary resonances by (8) of 18-local and all secondary resonances by 17-secondary, obtaining \(Y'\). The two disks of radius .16 and the secondary disk of radius .02 are disjoint. The secondary levels miss the former, and the primary levels miss the latter, by the physical Hessian bound 3, the saddle energy separation \(u_*>.17\) from 16-collars, and (1) there. Subtract a spatial constant as necessary. With \(X=x+z\),
\[
 \|Y'-Y_0\|_D^2 \le \|\xi+U\lambda\|_D^2+.002P^2+.00002 S^2+
       10^{-10}X^2+(t+10^{-6}X)^2+2x(.001t+10^{-7}X).
\]
The mixed term uses the Fourier projection bound of 17-secondary and disjoint supports. By Young's inequality the right side is at most the braces above with \(1.0015\) replaced by \(1.0013\), plus \(2\cdot10^{-8} z^2\).

The dual bound of 16-collars gives the index at \(Y'\) at most
\[
 \mathcal B+\|Y'-Y_0\|_D^2+2(3.1\cdot10^{-10})D(Y',Y')
          +\tfrac12\omega^2\|\mathbf1_{P_{\rm orbit}>2\pi/\omega}g\|_2^2 .
\]
This follows as well by completing squares on each orbit at the multiplier \(n\Omega/(n\Omega-\omega)\). The last summand is below \(10^{-8}\), by the final table there and
\(|g|\le 41000+24|\log|\cos s||\)
using \(\|f\|_\infty\le123\|f\|_2\). The energy loss is at most \(1.24\cdot10^{-9}(\|Y'-Y_0\|_D^2+z^2)\). It fits the previous slack in \(x^2+t^2,P^2,S^2\), with another \(10^{-8}z^2\), using \(D(U\lambda,U\lambda)\le1000(P^2+S^2)\) directly from (1) and (6) in 18-local. In detail the raw deductions used for \(.405P^2+.731PS+.013S^2\) were at most \(.4023P^2+.7303PS+.0122S^2\).

Finally
\(2\Re\lambda^*R'Y_0\le 2\Re\lambda^*RY_0+.005P^2+1.25\cdot10^{-7}z^2\)
by (7) there. Substitution of (2) leaves \(2\Re\lambda^*RY_0-\lambda^*W\lambda\), at most \((RY_0)^*W^{-1}RY_0\). This proves sufficiency of (1).

