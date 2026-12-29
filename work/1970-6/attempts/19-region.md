# [1970-6](../../../catalog/1970/1970-6.json) · Quadrupole tests on a moving region of the round sphere

29 December 2026. Candidate results. Take a smooth stationary Euler field \(X=J\nabla H\) on the round unit sphere. Let \(U\) be any **nonempty union of connected components of \(\{X\ne0\}\)**, \(V=\mathbf1_U X\), \(\zeta=\Delta H\). The boundary can be irregular and the number of components infinite. These conditions each imply that positive times conjugate to zero have bounded gaps, regardless of the exterior flow.

* At least \(1-10^{-10}\) of the kinetic energy of \(V\) is in spherical harmonics of degrees one and two.
* \(\int_U\zeta^2\le(6+6\cdot10^{-10})\int_U |X|^2\).
* For some real \(c\), \(0\le -\zeta/(H-c)\le 6+6\cdot10^{-10}\) throughout \(U\) where the ratio is defined. No bound on the vorticity **derivative** is needed.

Here degrees refer to velocities of the form \(J\nabla H_j\) with \(H_j\) a spherical harmonic of degree \(j\). The full-field energy comparison in [19-sphere-variance](19-sphere-variance.md) gives no estimate on a single region in an arbitrarily large background. In this note the tested form is local in the velocity despite the pressure in the index.

## A local necessary inequality

Use normalized area and write \(\mathbb E\) for its integral, \(p\) for the position vector. Fix any smooth real function \(f\), let \(Y=J\nabla f\), and define
\[
 \begin{split}
 \mathcal B_f(V)={}&\mathbb E\left[
   |\nabla_V Y|^2-|V\wedge Y|^2+
                \langle V,\nabla_V(\nabla_Y Y)\rangle\right]\\
                  &-6|\mathbb E[p\,df(V)]|^2 .                      \tag{1}
 \end{split}
\]
This is a continuous quadratic form on \(L^2\) velocities. **Failure of bounded gaps implies \(\mathcal B_f(V)\ge0\) for every \(f\)**. The same inequality holds with the moment term replaced by the sum of such terms for individually specified disjoint moving regions if one tests each region separately and adds.

In fact use [19-local-spin](19-local-spin.md), (1), with its cutoff \(\chi_\epsilon\) of \(U\) from (2), applying the inequality to \(\chi_\epsilon f\). Put \(L=X\cdot\nabla,\ M=J\nabla\zeta\cdot\nabla\). On the transition region \(L(\chi_\epsilon f)=O(\epsilon)\), \(\nabla L(\chi_\epsilon f)=O(1)\), \(M(\chi_\epsilon f)=O(1/\epsilon)\). Therefore the same vanishing collar estimate as there gives
\[
   \mathbb E\big[\mathbf1_U(|dLf|^2+(Mf)Lf)\big]
                               \ge 6|\mathbb E[p\,df(V)]|^2 .        \tag{2}
\]
Indeed on the stagnant set the integrand on the left for the cut tests vanishes almost everywhere by density points, and the rest of the shrinking collar has area tending to zero.

Write \(w=[X,Y]=J\nabla Lf\). By integrating \(\zeta Y(Lf)\) over \(U\) by parts, the left side in (2) equals
\[
        \mathbb E\big[\mathbf1_U(|w|^2+dX^\flat(Y,w))\big].
\]
There is no boundary term: \(Lf=O(\epsilon)\) in the collar, and \(Lf=0\) on the stagnant set. The mechanical expansion of [19-storage](19-storage.md) with time-independent \(Y\) changes this to
\[
 \mathbb E\big[\mathbf1_U(
 |\nabla_X Y|^2-|X\wedge Y|^2-\nabla^2 P(Y,Y))\big]
\]
where \(P\) denotes the Euler pressure. Only integration by parts along \(X\) occurs here, valid on the invariant region. Finally
\[
 -\int_U \nabla^2 P(Y,Y)
     =\int_U\langle\nabla P,\nabla_Y Y\rangle
     =\int_U\langle X,\nabla_X(\nabla_Y Y)\rangle .
\]
The first equality uses divergence freedom of \(Y\) and the same vanishing collar estimate with \(\nabla P=-\nabla_X X\) zero on the stagnant set and \(O(\epsilon)\) in its collar. The second integrates by parts along \(X\). This gives (1) with the asserted sign.

The field \(V\) is Lipschitz with weak derivative \(\mathbf1_U\nabla X\). Use the vanishing values on the boundary and geodesic segments to see the Lipschitz bound, then density points for the derivative. In particular \(V\) is divergence free, with curl \(\mathbf1_U\zeta\). It has a global stream, for example by the ordinary spherical Hodge decomposition. If bounded gaps fail, \(V\) has zero dipole by [19-local-spin](19-local-spin.md). Equivalently take \(f\) linear in (2): the left side vanishes since \(\Delta Lf=Mf\) and \(Lf=0\) on the boundary. Thus \(\mathbb E[p\otimes V]=0\), giving orthogonality to rotations.

## A common polynomial test up to rotation

Normalize \(\mathbb E|V|^2=1\), by homogeneity. For any pure degree-two velocity \(W\) we can choose a right-handed orthonormal coordinate system \((x,y,z)\) and a constant \(d\) so the stream after an additive constant is
\[
                 d[z^2+a(x^2-y^2)],\qquad 0\le a\le1/3 .
\]
Indeed choose the isolated extreme eigenvalue with the larger adjacent gap for the \(z\)-axis and order the other two accordingly, allowing either sign of \(d\). This includes the zero field. Then
\[
     \mathbb E |W|^2=6d^2(4/45+4a^2/15)\le d^2 .
\]
Use
\[
     b(z)=z-z^3/2,\qquad f=y b(z).
\]
With \(Jv=p\times v\) one obtains
\[
 u=df(W)=-2d(1-a)(u_0+t u_1),\quad
 u_0=xzb(z),\quad u_1=xy^2 b'(z),\quad t=2a/(1-a)\in[0,1] .
\]
Reversing orientation does not affect the test. Since \(W\) is itself a steady field with vorticity derivative \(-6\), the same calculation of the left side in (2), here applied on the whole sphere, gives
\[
         \mathcal B_f(W)=\mathbb E[|du|^2-6u^2]-6|\mathbb E[p u]|^2 .
\]
For clarity the matrix of this last form on \(u_0,u_1\) is
\[
              \frac1{80850}
                 \begin{pmatrix}-281&-6161\\-6161&3219\end{pmatrix}.
\]
These entries follow by taking ordinary ambient gradients of monomials and subtracting the product of their radial derivatives. Odd moments vanish and for even exponents
\(\mathbb E[x^i y^j z^k]=(i-1)!!(j-1)!!(k-1)!!/(i+j+k+1)!!\) with \((-1)!!=1\). The value on \((1,t)\) is at most \(-281/80850\) since \(0\le t\le1\). In particular
\[
                   \mathcal B_f(W)\le-0.006\,\mathbb E|W|^2 .       \tag{3}
\]

The symmetric bilinear form of (1) has operator norm at most \(200\) for this test in any rotated coordinates. Indeed \(|Y|\le2,\ |\nabla Y|\le7,\ |\nabla^2Y|\le30\) in multilinear operator norms. Coordinates have derivatives up through third order bounded by one as \(\nabla^2 z=-zg\), and \(b\) has ordinary bounds \(1,1,3,3\) through order three. The product and chain rules give the displayed bounds since \(J\) is parallel. The four terms of (1) therefore have bounds \(49,4,60+49,24\), respectively.

If bounded gaps fail, \(V\) has no degree-one component. Take \(W\) the orthogonal degree-two projection of \(V\). Under the first hypothesis \(\|V-W\|_2\le10^{-5}\). Hence
\[
   \mathcal B_f(V)\le-0.006(1-10^{-10})+400\cdot10^{-5}<0 ,
\]
a contradiction. The second hypothesis implies the first under zero dipole because all remaining degrees above two have eigenvalue at least 12, and \(\|\mathbf1_U\zeta\|_2^2=\sum_j j(j+1)\|V_j\|_2^2\). For the third one has
\[
    \int_U\zeta^2\le -(6+6\cdot10^{-10})\int_U \zeta(H-c)
                       =(6+6\cdot10^{-10})\int_U |X|^2
\]
by integration against the weak curl of \(V\). The omitted level has measure zero in \(U\) by regularity.

## Zonal comparison on the region

For every \(C<\infty\) there is \(\delta(C)>0\) such that the same bounded-gap conclusion holds if \(\int_U\zeta^2\le C\int_U |X|^2\) and the normalized \(V\) has \(L^2\) distance less than \(\delta(C)\) from the set of zonal fields, allowing any axis. One may also use sufficiently high rotational symmetry of the **restriction extended by zero** alone, depending on \(C\). Indeed invariance under a rotation of order \(m\) gives a squared tail outside the zonal part at most \(C/[m(m+1)]\) by spherical harmonic expansion.

Suppose the first assertion failed. A sequence of such \(V\) approaching zonality has a strongly convergent subsequence by the enstrophy bound and the spectral tail estimate. After choosing coordinates with comparison axes aligned, the limit has unit norm and is a zonal \(H^1\) velocity \(W=\Omega(z)\partial_\theta\) with \(\Omega\) continuous and \(H^1\) on compact subintervals of \((-1,1)\). It must have \(\mathcal B_f(W)\ge0\) for every smooth \(f\) by continuity of (1). For \(f=y b(z)\) this says
\[
 \tfrac14\int_{-1}^1 \Omega^2(1-z^2)^2 |b'|^2\,dz
            \ \ge\ 6\left|\tfrac14\int_{-1}^1\Omega(1-z^2)b\,dz\right|^2 .
\]
Indeed for smooth zonal velocities \(Ly=\Omega x\), \(My=\Delta Ly\), and \(Lb=Mb=0\). Integrating by parts leaves just \(\mathbb E[(Ly)^2 |db|^2]\) before the moment subtraction. Approximation by smooth zonal fields in \(L^2\) gives the identity for the limit. On any interval component of \(\Omega\ne0\), take \(b\) approaching its indicator, cutting inside the interval near each endpoint on width \(\eta\), with derivatives \(O(1/\eta)\). At a pole use \((1-z^2)^2/\eta^2\lesssim1\) in that collar and \(\int\Omega^2 dz<\infty\) there by the angular covariant derivative of the \(H^1\) field (\(|\nabla_{\partial_\theta/|\partial_\theta|}W|^2=z^2\Omega^2\)). At interior ends use \(\Omega^2\le 2\eta\int_{\rm collar}|\Omega'|^2\). Thus the left side tends to zero while the right has strictly positive limit. This proves the assertion.

## Prescribing the two example laws on the round metric

On the round unit sphere the polynomial example in [19-rational-sphere](19-rational-sphere.md) cannot be realized by any nonconstant stream obeying its law in the given range. In fact for \(t=s^2\) its secant
\[
              -\zeta/H=(0.9+2t-2.7t^2)/(1-0.3t)
\]
is positive and strictly below two for \(0\le t\le1\), by concavity of the numerator and positivity of \(1.1-2.6t+2.7t^2\). Thus enstrophy would be strictly less than twice kinetic norm squared, impossible already at degree one.

For the law in [19-positive](19-positive.md), take its stream with \(H(0)=0\). On its prescribed range,
\[
  0<-\zeta/H=
  \frac{(4+2s^2-4s^4)|s|e^{-4s^2}}
             {\int_0^{|s|}e^{-4u^2}du}\le4 ,
\]
using \(e^{4(s^2-u^2)}\ge1+4(s^2-u^2)\), and continuation at zero. Hence on **every** moving region the dipole energy fraction after extension by zero must be at least \(1/2\), by the spectral gap from two to six. In fact only zonal realizations are possible here. The derivative of the law equals \(-4+26s^2+36s^4-32s^6\ge-4\). If \(b\) points along the dipole, \(u=b\cdot X\) is a rotational derivative of \(H\) orthogonal to degrees zero and one. Its Laplacian is the law derivative times \(u\) by commutation with rotations. The degree-two gap gives \(6\int u^2\le\int|du|^2\le4\int u^2\), proving zonality. These comparisons keep the vorticity laws fixed as functions of the stream and do not assert existence on the round sphere. Nor do they exclude a different prescribed law with larger secants.

