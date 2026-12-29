# [1970-6](../../../catalog/1970/1970-6.json) · A first-order square and an exact boundary comparison

29 December 2026. **Candidate computer-assisted proof.** Use the basic triangular equal triple \(H=\sum_{j=1}^3\cos u_j\) with unit covectors at \(120^\circ\), phase sum \(-\phi\), \(0\le\phi\le .56714\). Write \(L=-H_y\partial_x+H_x\partial_y=\Omega\partial_\theta\) in the principal hexagon, \(N=i\partial_\theta\), and \(V_n=n\Omega/(n\Omega-\omega)\). The frequency decreases from \(\Omega_c=3\cos(\phi/3)/2\) by [18-hex-period](18-hex-period.md). Take
\[
 .35\le\omega<\Omega_c,\qquad \mathcal B=\{\Omega>\omega\}
\]
inside the principal hexagon. Use the character \(n\equiv1\bmod 3\), in the convention \(e^{-in\theta}\). For smooth complex \(g\) in this character, put \(w=-iLg,\ h=w+\omega g\). Denote the energy value on the boundary by \(E_*\). Then
\[
 \int_{\mathcal B}(|\nabla h|^2-\Re(\bar h w))\,\frac{dA}{2\pi}
 \ \ge\
 \sum_{\substack{n\equiv1\bmod3\\ n\ne1}}
 \left[-n+\frac{E_*-2\omega}{\omega}\frac n{n-1}\right]|h_n|^2_{\partial\mathcal B}.
 \tag{1}
\]
The bound is attained by the affine stream \(g=z=x+iy\) measured from the center. Equality requires an affine multiple of \(z\). In particular a nonzero stream supported inside this disk in the indicated character cannot witness negative index. **The trace terms have both signs.** The bound by itself does not settle positivity with free boundary or on the whole torus.

## A square for eigenstreams

Let \(D=\partial_x-i\partial_y,\ \bar D=\partial_x+i\partial_y,\ P=\bar D H,\ v=|P|^2,\ A=H-2\omega\). Off the critical set decompose
\[
 dg=a\,dz+b\,dH,\qquad a=w/P,\quad b=\bar Dg/P,\quad \bar D a=-iLb .
\]
The last equation follows by differentiating the first. The key identity in the disk is
\[
 \int_{\mathcal B}(|\nabla h|^2-\Re(\bar h w))\,\frac{dA}{2\pi}
 =\text{right side of (1)}+
 \int_{\mathcal B}\left(|Dh+A a|^2+2A\Re(\bar a iLa)\right)\frac{dA}{2\pi}. \tag{2}
\]
The bulk identity also holds on the whole flat torus with zero boundary term for any real stream \(H\) with \(\Delta H=-H\) and isolated nondegenerate critical points. It requires no character restriction there.

For verification write \(2J(f)=(|Df|^2-|\bar D f|^2)/2\), twice the real Jacobian of the complex map. For a scalar weight \(T(H)\) integration by parts gives
\[
 \int 2TJ(f)\frac{dA}{2\pi}
 =\int T_H\Re(\bar f i L f)\frac{dA}{2\pi}
    +T(E_*)\sum_n n|f_n|^2_{\partial\mathcal B},
\]
since the flow orientation on the disk boundary is clockwise. Use this first for \(f=h,\ T=1\). Also
\[
 D w=-H a+PDa,\quad PD=\nabla H\cdot\nabla-iL,\quad
 2\Re(\bar a Dg)=2|a|^2+2J(g).
\]
The last equality follows from \(Dg=2a+\bar P b,\ \bar Dg=P b\). Expanding the square in (2), integrate \(A\nabla H\cdot\nabla|a|^2\) by parts and use the Jacobian formula for \(f=g,\ T=\omega A\). The bulk difference from \(|Dh|^2\) is
\(-v|a|^2-\omega\Re(\bar g w)-2A\Re(\bar a iLa)\).
The boundary contributions of these two integrations are
\[
 -\frac{A(E_*)}{\omega}\langle |w|^2\rangle
 +\omega A(E_*)\sum n|g_n|^2 ,
\]
where brackets denote angular mean and the traces are on the outer contour. Here \(ds/d\theta=\sqrt v/\Omega\). Together with the first Jacobian formula this gives (2), since \(h_n=(\omega-n\Omega)g_n\). At a nondegenerate critical point \(a=O(1)\), \(\nabla a=O(1/|z-z_c|)\) for smooth \(g\), so excision and passage to the limit are justified.

## Angular reduction

Take any radial weight \(C(H)>0\) in the open annulus, vanishing at both the center and the boundary and smooth to both endpoints. Put \(B=A+C_H\). By the Jacobian formula for \(a\) the last integral of (2) becomes the integral of
\[
 |Dh+A a|^2-C(|Da|^2-|\bar D a|^2)+2B\Re(\bar a iLa). \tag{3}
\]
The center term vanishes by the order of \(C\). Write \(x_0=2iLa,\ d_0=(\omega-iL)b\). Then
\[
 PDa=\bar P(-iL b)-x_0,\qquad
 Dh+A a=\bar P d_0-x_0,\qquad -iL b=Vd_0 .
\]
Here \(V\) is the angular multiplier with entries \(V_n\). The function \(a\) has orders divisible by three, while \(b\) has orders \(1\bmod3\), by rotation about the center. Put \(y_0=x_0/\bar P\) and \(p=Vy_0\), also of orders \(1\bmod3\).

On taking angular means, the first two terms in (3) give
\[
 \left\langle v|d_0|^2-2\Re(\bar d_0(vy_0-Cp))+(v-C)|y_0|^2\right\rangle
 \ \ge\ C\left(\sum_n(1-\lambda^2/n^2)|p_n|^2
                 - C\left\langle|p|^2/v\right\rangle\right),\qquad
 \lambda=\omega/\Omega.
\]
Indeed \(V\) is self-adjoint on each regular orbit in the open annulus and \(y_0=(1-\lambda/N)p\). The last term of (3) is bounded below in mean by
\(-|B|\langle|x_0|^2\rangle/(6\Omega)\) because all nonzero orders of \(a\) have magnitude at least 3. All computations are orbitwise, so unboundedness of \(V\) near the boundary requires no uniform estimate for \(p\).

Let \(d=\cos(\phi/3),\ s=\sin(\phi/3)\), \(H_c=3d,\ R=H_c-E_*,\ y=H_c-H,\ t=y/R\). Use
\[
 e=\frac{4(\Omega_c-\omega)}R-1,\qquad
 J_0=1+e(1-5t+3t^2),\qquad C=R^2 t(1-t)J_0/2 .
\]
Then \(B=6R e t(1-t)^2\). Find bounds \(0<m\le v/y\le M\), and put
\[
 D_0=\frac{2|e|t(1-t)M}{\Omega J_0},\qquad L_*=\frac{\Omega-\omega}{R(1-t)} .
\]
Sufficient conditions are \(J_0>0\) and
\[
 \begin{split}
 1+\lambda-D_0(1-\lambda)&>\Omega J_0/(2m L_*),\\
 (1+\lambda/2)(1-\lambda/2-D_0(1+\lambda/2))&>R(1-t)J_0/(2m). \tag{4}
 \end{split}
\]
In fact (3) in angular mean divided by \(C\) dominates the sum of \(|p_n|^2\) times
\[
 1-\xi^2-D_0(1-\xi)^2-\frac{R(1-t)J_0}{2m},
 \qquad \xi=\lambda/n .
\]
This concave polynomial is positive at the endpoints \(\lambda,-\lambda/2\) by (4). Equality then forces \(p=0\) and \(d_0=0\), so \(La=0,\ b=0\) and \(dg=a\,dz\) with \(a\) constant. Conversely such \(g\) gives equality, and constants in \(g\) are excluded by the character.

## Speed brackets by polynomial comparison

Use \(q_0=4d^3,\ u=y/q_0,\ \alpha=4d^2/3,\ c=s^2/.036\). Write \(F(u)=\Omega/\Omega_c\), and let
\[
 p_0=1-\alpha u,\quad t_0=\alpha(1-u),\quad b_0=\alpha-1,\quad
 D_1=2t_0+b_0,\quad
 A_1=(1-u)(1-u-p_0^3),\quad
 B_1=(t_0-b_0)(2/9+\alpha(2t_0^2+2b_0t_0-b_0^2)).
\]
The logarithmic derivative \(Y=-F'/F\) solves
\[
 (A_1Y/D_1)' +(A_1/D_1)Y^2=B_1/D_1^2 .                       \tag{5}
\]
Indeed in (2) of 18-hex-period put \(z=(1-u)/p_0^3\). The hypergeometric equation in that note for \(p_0/F\) has self-adjoint coefficients \(z(1-z)/z'\) and \(-2z'/9\) after substitution. Multiply by \(p_0\), collect derivatives of \(1/F\), and use \(z'=D_1/p_0^4\). This gives \(((A_1/D_1)(1/F)')'=(B_1/D_1^2)/F\), continuing across \(p_0=0\) by analyticity. Here \(A_1>0\) for \(0<u<1\), since \(p_0\le1-u\) and \(\alpha>1\).

For \(0\le u\le .94001\) and \(0\le c\le1\) take the four degree-five polynomials \(f,g,h,k\) in \(.95-u\) listed in [17-speed.py](../experiments/17-speed.py), and set
\[
 Q=(1-c)f/g+c h/k,\qquad F_\pm=1-u(Q\mp .0012).
\]
That exact rational script certifies the following facts.

* \(fk-hg>0\), so \(F_\pm\) increase weakly in \(c\). They are positive, decreasing and concave in \(u\).
* Substitution of \(-F_\pm'/F_\pm\) in (5) gives strictly negative residual for \(F_+\), strictly positive for \(F_-\), taking left minus right.
* \(1.5F_+(.94)<.35\) even at \(c=1\).

For details take \(U=u/.94001,\ G=gk,\ H_1=GF_\pm,\ K=G_U H_1-(H_1)_U G,\ R_1=GH_1\). The script checks \(H_1,K,K_U G-2 K G_U>0\). With \(Y_1=A_1 K,\ T_1=D_1 R_1\), the residual times \(T_1^2\) is
\[
 \frac{(Y_1)_U T_1-Y_1(T_1)_U+A_1D_1 K^2}{.94001^2}
                       -B_1 R_1^2 .
\]
All signs use positive Bernstein coefficients on the unit square in \(U,c\). Equivalently substitute \(x/(1+x)\) in each variable and clear with its degree, as done by the binomial sums in the script. The residual polynomials have bidegree \((44,6)\).

By (5) the two approximating logarithmic derivatives bracket \(Y\), since \(A_1(0)=0,\ A_1'(0)=D_1(0)>0\) and at any first crossing the derivative inequality is strict. Integration gives \(F_-\le F\le F_+\). In particular \(r=R/q_0\le .94\). Integrating from \(x=rt\) to \(r\) gives \(F(r)/F(x)\le F_+(r)/F_+(x)\), whence with \(k_0=3/(8d^2)\)
\[
 L_*\ge k_0\left(1-\frac{.0024r}{F_+(r)}\right)
                     \frac{F_+(x)-F_+(r)}{r-x}.
\]
The secant on the right is increasing in both arguments by concavity. It is affine in \(c\). Likewise \(Q\) increases in \(u\), by the secant from zero. Thus \(e\) lies between \(4k_0(Q(r)\pm .0012)-1\). These bounds avoid differencing independently estimated speeds near an endpoint.

## Speed of the physical motion

One may reflect so that the center phases are all \(+\phi/3\) for this scalar estimate. Let \(\ell=\cos\phi,\ q=H+\ell=q_0-y,\ S_1=\sum\sin u_j\). Expanding \(|\sum e_j\sin u_j|^2\) gives
\[
 v=3\ell q-3q^2/4+(S_1+3\sin\phi)^2/4 .
\]
On a regular orbit the extrema of \(S_1\) occur at two equal phases modulo \(2\pi\), since the Jacobian of \((H,S_1)\) vanishes exactly when the three points on the unit circle are collinear. In this cell the two possibilities up to permutation are \((\phi/3+\tau,\phi/3+\tau,\phi/3-2\tau)\), one on either side of zero. Indeed the critical graph is where one phase reaches \(\phi\pm\pi\). On the principal polygon the three lifts remain in this interval with sum \(\phi\), so the diagonal extends to \(\tau=-\phi/3\pm\pi/2\). There \(y=q_0\). The energy is strictly monotone away from zero on each half by differentiation.

Writing \(z=\sin(\tau/2),\ u_0=\sqrt{1-z^2},\ D_2=d(3-2z^2)+2s z u_0\), we have
\[
 y=4z^2 D_2,\qquad
 v/y=(3-4z^2)^2(d u_0+s z)^2/D_2,\qquad
 S_1+3\sin\phi=s(12d^2-y/d)+2y z u_0/(d D_2).
\]
The first expression increases in \(|z|\) separately on both signs through \(.8\), covering the required roots. Besides the endpoint values of \(v/y\) one must include the possible minimum when \(S_1+3\sin\phi=0\). By the negative branch this requires
\[
 s\le y f_0,\quad f_0=\frac{-2 z u_0}{d D_2(12d^2-y/d)}\quad(z<0).
\]
At such a minimum \(v/y=3(q_0-y)(1-12d s^2/y)/4\), with \(s^2/y\le y f_0^2\). This last bound works even on boxes meeting \(y=0\).

## Arithmetic

[17-chiral.cpp](../experiments/17-chiral.cpp) covers \(0\le s\le.188,\ 0\le r\le.94,\ 0\le t\le1\). The phase bound follows for example from the fifth-degree upper Taylor polynomial for sine. It bisects a longest side if the tests for (4) or the intermediate bounds fail. The closed box endpoints are rounded out, within the enlarged speed interval. Speed values at \(x,r\) use the monotonicity bounds above. Function secant uses the lower derivative magnitude at the left point if the two lower endpoints are very close. The two diagonal roots are enclosed by 22 bisections per endpoint using the monotone equation, with independent comparisons for lower and upper bounds.

The program uses signed integers at scale \(2^{40}\), with outward rounding by C++20 signed right shifts and division with one extra unit on each side. Products use signed 128-bit temporaries, with input interval endpoints bounded by \(2^{60}\). Square root uses an estimate followed by exact integer comparisons. A C++20 build with undefined behavior sanitizer gave 61491 accepted boxes including frequency exclusions. These checks address the pointwise comparisons only. No numerical integration of a near-singular Fourier series enters (1).

