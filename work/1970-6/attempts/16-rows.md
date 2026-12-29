# [1970-6](../../../catalog/1970/1970-6.json) · Three-row shells

29 December 2026. **Candidate theorem.** On any flat two-torus suppose the active signed wave vectors of a real Laplace stream consist of exactly
\[
 \pm(1,0),\qquad \pm(t,b),\qquad \pm(-t,b),\quad b^2=1-t^2,\quad 0<t<1,
\]
after uniform scaling and choice of orthogonal coordinates. If \(t\ne1/2\) the corresponding stationary Euler flow has bounded gaps between positive times conjugate to zero. In particular every shell on a flat torus with three or more active directions whose projections onto some axis take only three values is covered, except for the regular hexagon. This leaves that shell for separate analysis. It uses [17-square](17-square.md) for its modulated-derivative test, [00-dual](00-dual.md) for its dual criterion and the essential-streamline criterion of [the main article](../paper.tex).

Indeed a three-valued projection must be \(0,\pm b\); the unit circle has only one unoriented pair with zero projection and at most two others. In these coordinates \(2t\) is rational since \((1,0),(2t,0)\) belong to the same discrete lattice. Write \(2t=m/N\) in lowest terms, so \((\rho,0)\) with \(\rho=1/N\) is reciprocal. For \(m>N\), [17-square, (1)](17-square.md) with horizontal \(e\) requires \(4t^2\le1+\rho^2\) if no negative test exists. Indeed both derivative norms there come from the two oblique pairs and \(v/s=t^2\). But \(m^2\ge(N+1)^2>N^2+1\).

Suppose \(1\le m<N\), and write
\[
 H=A\cos x+B\cos p+C\cos q,\qquad
 p=tx+by+\phi,\quad q=-tx+by+\psi
\]
with positive amplitudes after a translation and phase choices. Normalize \(B^2+C^2=1\), and put \(\mu=A^2,\ \nu=2BC,\ c=\cos(\pi/N)\).
If \(\mu>1-c\nu\), there is an essential regular circle. Indeed on the lines \(x=2\pi j\), \(0\le j<N\), the squared amplitude of the combined oblique terms is \(1+\nu\cos(2\pi mj/N+\phi-\psi)\), which is \(\le1-c\nu\) at least once. Likewise on \(x=\pi+2\pi j\). Consequently \(H\) has strict opposite signs on two complete parallel closed geodesics. They are closed because \((\rho,0)\) is reciprocal, and necessarily disjoint. A regular value near zero separates the circles, so one component in the intervening annulus is essential: finitely many disjoint contractible interior circles cannot separate its two boundaries. The essential-streamline theorem applies.

Assume henceforth \(\mu\le1-c\nu\). Set \(X=J\nabla H,\ L=X\cdot\nabla,\ u=X_x,\ g=e^{i\rho x}\) and
\[
 w=b^{-2}L(gu)=b^{-2}g(Lu+i\rho u^2).
\]
This is mean zero and orthogonal to orbit invariants. By the dual test it is enough to prove
\[
 \mathcal D=4\sum_{h\ne0}(1-|h|^{-2})|\widehat w_h|^2<0.
\]
The exact expansions are
\[
 b^{-2}Lu=-A\sin x(B\cos p+C\cos q)-t\nu\sin(p-q),\qquad
 b^{-2}u^2=(B\sin p+C\sin q)^2 .
\]

For \(N\ge3\), separate the vertical rows:
* At heights \(\pm b\) only the \(A\) term contributes, with \(4\)-times squared norm \(\mu\) by pairwise distinct modes. The squared frequencies are \(\le(1+t+\rho)^2+b^2\le 4\) since \(t\le(1-\rho)/2,\ \rho\le1/3\). Thus these rows cost at most \(3\mu/4\).
* In row zero the central mode \(h=(\rho,0)\) contributes \(\rho^2-1\). At offsets \(\pm 2t\) the total \(4\)-times squared norm is \(\nu^2(2t^2+\rho^2/2)\), by orthogonality in real and imaginary parts before modulation. A possible zero frequency has coefficient zero. In fact both final frequencies have modulus \(\le1\) because \(m<N\), so this entire pair can be dropped.
* At heights \(\pm 2b\) the squared norm before multiplication by \(i\rho g\) is \(1/8+\nu^2/16\): square the harmonic of order one in the vertical variable and average its doubled harmonic over \(x\). Equivalently use the coefficients \(-B^2/2,-C^2/2,-BC\) of \(\cos(2p),\cos(2q),\cos(p+q)\). Thus these rows cost at most \(\rho^2(1/2+\nu^2/4)\).

In all, \(\mathcal D\le3/4-1+7/36<0\). For \(N=2\), \(t=1/4,\rho=1/2\), the last two bounds still hold. In the first bound the four equally weighted squared lengths for each oblique wave are \(1,3/2,5/2,4\). Thus the contribution is
\[
 \mu\left(1-\tfrac14(1+2/3+2/5+1/4)\right)<\mu/2.
\]
Now \(\mathcal D<1/2-1+7/16<0\), as required.

## Addendum including the triangular row case

The estimate for rows \(\pm b\) simplifies for all \(0<t<1,\ \rho\le1/2\): the mean squared length in each four-term set is \(2+\rho^2\), so by Jensen their contribution is \(\le \mu(1-1/(2+\rho^2))\le5\mu/9\). For \(t<1/2\) this already gives \(\mathcal D\le5/9-1+7/16<0\).

Suppose now \(t=1/2\) and there is a horizontal reciprocal vector \((\rho,0)\), \(0<\rho\le1/2\), independently of the reduced fraction for \(2t\). For a unique largest amplitude there is an essential circle by [18-hex](18-hex.md): write \(a\cos u+b_1\cos v+c_1\cos(u+v+\phi)\), \(a>b_1\ge c_1\), after reordering and translating. The ranges for fixed \(v\) have centers \(b_1\cos v\) and radii \(R(v)=|a e^{iv}+c_1e^{-i\phi}|\). Their open interiors intersect, since \(b_1|\cos v-\cos w|<R(v)+R(w)\) by the triangle inequality applied to the difference and by \(a>c_1\) at coincidence. Compactness gives a common interior level. It gives two regular winding graphs in the phase variables, lifting to essential circles.

Otherwise \(A\le\max(B,C)\), so \(\mu\le(1+\sqrt{1-\nu^2})/2\le1-\nu^2/4\). In row zero the side frequencies \(\rho\pm1\) now have coefficients \(i\nu(\rho\pm1)/4\) up to phase, and their combined exact contribution is \(\nu^2\rho^2/2\).
The rows \(\pm b,\pm2b\) are bounded as before. Hence
\[
 \mathcal D\le -1+\rho^2(3/2+3\nu^2/4)+(5/9)(1-\nu^2/4)
 \le -1+9/16+5/12<0.
\]
In the reduced-basis situation with rows \(0,\pm1\) and no others active, the actual horizontal spacing is \(1/N'\) since \((1,0)\) is reciprocal. Thus at \(t=1/2\) either \(N'\ge2\) and this addendum applies, or \(N'=1\), in which case the active vectors generate the entire primitive triangular lattice.
