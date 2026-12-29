# [1970-6](../../../catalog/1970/1970-6.json) · A local test and obstruction at a steady center

29 December 2026. Candidate proof. Let a smooth stationary Euler flow on a closed oriented Riemannian surface have a nondegenerate elliptic stagnation point. Use a local stream \(H\) with a maximum there, reversing the sign of the flow if needed, and write \(X=J\nabla H\). The index sign is unchanged by flow reversal and time reversal of test fields. Set \(I=\text{enclosed area}/(2\pi)\), \(\Omega=2\pi/\text{period}\), \(\zeta=\Delta H\), \(k=-d\zeta/dH\). Rescale time so \(\Omega(0)=1\). Suppose
\[
 \Omega=1-B r^{2p}+O(r^{2p+2}),\qquad
 k=C r^{2p-2}+O(r^{2p}),\qquad r=\sqrt{2I},
\]
where \(B\ne0\) and \(p\ge1\) is an integer. Put \(c=C/B\).

* If \(c>4p(p+1)\) or \(c<-1\), every neighborhood supports a negative-index smooth variation on all sufficiently long time intervals. In particular times conjugate to zero have bounded gaps.
* If \(-1\le c<4p(p+1)\), some fixed neighborhood supports no negative-index test for any duration, even allowing all angular modes and time dependence. This does not exclude global conjugacy.
* If instead \(k\) starts at any finite power \(r^{2q}\) and \(\Omega-1=o(r^{2q+2})\), the first conclusion holds.

In particular when \(\beta=-\Omega_I(0)\ne0\), the interval of local obstruction includes \(-1/2\le k(0)/\beta<4\). There is no eccentricity correction to these constants. This extends the local test of [18-angle](18-angle.md) by allowing every nonresonant angular component, including components crossing the resonant circle. The thresholds concern variations supported throughout time in a fixed spatial disk in Eulerian coordinates. The upper equality needs further analysis. The lower equality is treated in the last section.

## Coordinates and index

Use oriented smooth Morse coordinates with \(H=H_0-|z|^2/2\) and area density \(b(z)>0\). Its rotational mean \(b_0\) is smooth in \(|z|^2\) through the origin, as follows by Taylor expansion of the smooth even radial restriction to an axis to every order. Replace angle by \(\theta+v(z)\), where \(\partial_\theta v=b/b_0-1\). A smooth primitive exists by averaging \((t-\pi)(b(e^{it}z)/b_0-1)\) over \(0\le t\le2\pi\). Replace radius by \(r\) with \(r^2/2=\int_0^{|z|}s b_0(s)\,ds\). Both maps are smooth local diffeomorphisms at zero. Then area is \(dx\,dy=r\,dr\,d\theta\), \(H_I=-\Omega\), \(X=-\Omega\partial_\theta\). Steadiness implies \(X\zeta=0\), so \(\zeta,k\) are smooth functions of \(r^2\). Write \(M\) for the inverse metric in \((x,y)\), \(\det M=1\), and \(D_M\) for the integrated gradient form.

Use [Preston, Corollary 9, (41)](https://arxiv.org/pdf/2206.09537#page=12), integrating the vorticity bracket by parts. The identity is local since the stream variation is compactly supported and the vorticity term only uses \(dX^\flat\). The time Fourier form for a stream \(f\) at frequency \(\omega\), with \(h=(i\omega+X)f\), is
\[
 D_M(h)-\int k\operatorname{Re}(h\overline{Xf})\,dx\,dy
 =D_M(h)-2\pi\sum_{n\ne0}\int k\frac{\Omega}{\Omega-\omega/n}|h_n|^2r\,dr. \tag{1}
\]
Here subscripts denote coefficients in \(e^{in\theta}\). At a resonance use the product on the left. A negative form gives a negative real test by multiplying \(e^{i\omega t}f\) by a dilated real temporal bump and summing indices of real and imaginary parts. The extra term is \(D_M(f)\int|a'|^2\) for envelope \(a\). See [the endpoint argument](../proofs/19-transport-index-audit.md) for conjugacy. Conversely every smooth divergence-free field supported inside the disk has a smooth stream there, chosen zero outside by integrating its closed contraction with area. For fixed endpoints extend by zero in time and apply Plancherel to the left side of (1).

## Exact cost of one angular projection

Write \(M_0=M(0)\), and \(P_n\) for angular projection including the factor \(e^{in\theta}\). On the whole plane,
\[
 \inf_{P_n h=g}D_{M_0}(h)=D_{\mathrm{Id}}(g),\qquad P_n g=g,
 \tag{2}
\]
for smooth compactly supported \(g\), taking smooth compactly supported competitors. Indeed the spatial Fourier transform commutes with rotations. On each circle of Fourier directions \(e\), weighted Cauchy gives the lower bound since the mean of \(1/(e^t M_0 e)\) is \(1/\sqrt{\det M_0}=1\) by diagonalization and tangent substitution. Equality in the completed space is realized by \(\widehat h=\widehat g/(e^t M_0 e)\), which belongs to spatial \(H^1\). Approximate by smooth compact fields and restore the projection by replacing each approximant \(u\) with \(g+(1-P_n)u\), using boundedness of \(P_n\) on Euclidean \(H^1\). Competitor supports can be large before scaling.

## Two sharp one-dimensional estimates

Omit the common \(2\pi\). Write \(m=|n|\ge1\), \(D_m(v)=\int(|v'|^2+m^2r^{-2}|v|^2)r\,dr\), and \(a\) for a real number. For a resonant root \(R=a^{1/(2p)}>0\) assume \(v(R)=0\). On the interior \(r^{2p}<a\),
\[
 4p(m+p)\int \frac{r^{2p-2}|v|^2}{a-r^{2p}}r\,dr\le D_m(v)
 \tag{3}
\]
using only interior energy. Indeed \(r^m(a-r^{2p})\) solves the equality Euler equation and is positive there. Substitution of the quotient by this function and integration by parts leaves just its squared weight times the squared derivative of the quotient. Boundary terms vanish for smooth angular data. The constant is sharp by cutting that solution off near the root and zero, as its linear vanishing at the root and order \(m\) at zero pay the cutoff derivatives.

On the exterior \(r^{2p}>a\),
\[
 \int \frac{r^{2p-2}|v|^2}{r^{2p}-a}r\,dr\le D_m(v)
 \tag{4}
\]
using only exterior energy. For \(a\le0\) use \(r^{-2}\). Otherwise use \(t=\log(r/R)>0\), \(u(t)=v(r)\). The left is \(\int(1+(e^{2pt}-1)^{-1})|u|^2dt\), bounded by \(\int (|u|^2+|u'|^2)dt\) since \(e^{2pt}-1\ge4t^2\) and completing the square in \(u'-u/(2t)\) gives Hardy's inequality. For large \(m\) the factor on the right can be reduced to \(m^{-2}+m^{-1}\), using \((e^{2pt}-1)^{-1}\le1/(2t)\), Cauchy and Hardy. At \(a=0,m=1\) long dilations of a bump in log radius approach equality.

## Obstruction

On a disk of radius \(\rho\) make the radial change \(s^{2p}=(1-\Omega)/B\), \(s/r=1+O(r^2)\), \(ds/dr=1+O(r^2)\). In these new plane coordinates the energy differs from \(D_{M_0}\) by a relative \(O(\rho)\). The potential in (1) for order \(n\ne0\) becomes
\[
 \int (c+O(\rho^2))\frac{s^{2p-2}}{a_n-s^{2p}}|h_n|^2s\,ds,
 \qquad a_n=(1-\omega/n)/B .
\]
The uniform error holds also if \(C=0\). Extend by zero outside the disk. The required root condition holds since \(h_n=i(\omega-n\Omega)f_n\). Equations (3) and (4) bound each term from above by \((1-\gamma)D_m(h_n)\) for some fixed \(\gamma>0\) when \(\rho\) is small, using disjoint interior and exterior energies. For \(m>N\) the total absolute bound including \(2\pi\) is \(O(1/N)D_{\mathrm{Id}}(h)\), hence at most \(\gamma D_{M_0}(h)/4\) by taking \(N\) sufficiently large. Among the remaining orders at most one satisfies \(|1-\omega/n|<1/(3N)\), since distinct integers differ by at least one. All other finite orders together cost \(O_N(\rho^{2p})D_{\mathrm{Id}}(h)\) by their angular energy. Apply (2) to the possible exceptional order, then decrease \(\rho\). This gives uniform positivity relative to the gradient energy, proving the obstruction.

## Construction

In a rescaled plane of coordinates \((x,y)/\epsilon\), denote radius by \(s\). For \(c>4p(p+1)\) take \(a=1\) and by (3) choose angular order one compact smooth \(g\) supported away from zero and the root, inside the unit circle. For \(c<-1\) take \(a=0\) and use (4) with a long logarithmic annulus. In either case (2) permits a compact smooth \(h\) with \(P_1 h=g\) and
\[
 D_{M_0}(h)<\int c\frac{s^{2p-2}}{a-s^{2p}}|g|^2\,dx_{\rm scaled}\,dy_{\rm scaled}.
\]
By smooth angular truncation we may retain finitely many harmonics. Use this fixed output shrunk by \(\epsilon\), \(\omega=1-B\epsilon^{2p}a\), and solve \(f_n=h_n/[i(\omega-n\Omega)]\) on its support, extending zero across the gap of order one at a possible resonance. All other divisors stay bounded away from zero. Energy converges to the displayed left side by scale invariance, and the integrated potential tends to its right side by direct substitution. Hence (1) is negative for small \(\epsilon\).

Finally if \(k\sim C_0r^{2q}\) and \(\Omega-1=o(r^{2q+2})\), take a fixed nonzero order-one output in \(1<s<2\), and \(\omega=1-d\epsilon^{2q+2}\). The limiting potential is \((C_0/d)\int s^{2q}|h|^2\) in scaled area. Take \(d\) of the sign of \(C_0\) and sufficiently small magnitude.

## Checks and scope

For an equal oblique pair as in [18-angle](18-angle.md), the physical action is \(I=\epsilon^2/(2|\det(p,q)|)+O(\epsilon^4)\) at the circle of scaled radius one. Its normalized angular speed has mean period corresponding to \(1-\epsilon^2/8+O(\epsilon^4)\). Hence \(k/\beta=4|p|^2/|\det(p,q)|>4\), with equality for perpendicular waves. For a surface of revolution with metric \(d\ell^2+\phi(\ell)^2d\theta^2\) around a smooth pole, \(\zeta=-2\phi'\Omega-\phi\Omega'\), so \(k(0)=2K(0)-4\Omega''(0)\), where \(K\) is Gaussian curvature and derivatives are geodesic radial. With \(\beta=-\Omega''(0)\ne0\), the two existence conditions are \(K/\Omega''>9/4\) and \(K/\Omega''<0\). The first reproduces [Preston, Corollary 5, (15)](https://arxiv.org/pdf/2206.09537#page=5). His Theorem 6 uses a restricted radial criterion. No priority claim is made here. Hand calculations only. Neither the upper endpoint nor a global classification of steady flows follow from this argument.

## Lower endpoint and localization at a point

The lower endpoint \(c=-1\) can in fact be included in the obstruction. Here are details to absorb the geometric errors even when the Hardy inequality approaches equality.

For \(m\ge2\), (4) has constant at most \(m^{-2}+m^{-1}\le3/4\). Thus the only exceptional frequency requiring a new argument is \(n=1\) up to conjugation, \(|\omega-1|<1/(3N)\). Use the changed radial coordinate \(s\) from the obstruction proof and write \(t=\log s\), \(T=\log s(\rho)\), \(v(t)=h_1(s)\). Absorb the common \(2\pi\) in the measure by averaging over angle. Write \(D_0=D_{M_0}\) in that normalization and
\[
 Q(h)=D_0(h)-\int_{\mathbb R}(|v'|^2+|v|^2)dt\ge0
\]
by (2). The zeroth mode of \(h\) may tend to a constant as \(t\to-\infty\), but its derivatives have finite energy.

If \(a_1>0\), the exterior term in (4) is at most
\(\int (|v|^2+\eta |v'|^2)dt\)
with an absolute \(\eta<1\). Indeed \(4u^2/(e^{2u}-1)<1\) for \(u>0\), tending to zero at both ends, so its supremum is strictly below one. Here \(u\) denotes log distance from the resonant radius, and Hardy uses the zero at that radius. If \(a_1\le0\) the same estimate holds with \(\eta=0\). The interior has favorable sign for a sufficiently small disk.

For the geometric errors use
\[
 \int_{-\infty}^T e^t\big\langle |h_t|^2+|h_\theta|^2\big\rangle dt
 \le C e^T\left(Q(h)+\int |v'|^2dt\right). \tag{5}
\]
Here brackets mean angular average. To prove (5), let \(C_0(\theta)=e_\theta^t M_0 e_\theta\) for the unit tangent to the circle. Choose the mean-zero periodic primitive \(g' = i e^{i\theta}/C_0\). This exists by antipodal cancellation, and \(g_1=1\) by the same mean reciprocal identity as in (2). Put \(h_*=v g\). Then \(Q(h_*)\le C\int|v'|^2dt\). In fact the angular term equals \(\int|v|^2dt\) since \(\langle C_0|g'|^2\rangle=1\). The integrated cross term is zero. Otherwise some smooth compact radial profile \(v\) would give a nonzero cross term, whose sign can be reversed by reflecting \(t\); then dilation would preserve that negative cross term but send the derivative-squared term to zero, contradicting (2). Approximation in \(H^1(\mathbb R)\) extends this computation to the current \(v\). By positivity and polarization,
\[
 D_0(h-h_*)=Q(h-h_*)\le2Q(h)+2Q(h_*).
\]
The use of (2) is justified for these fields by the same approximation of \(v\). Finally \(v(T)=0\) gives \(\int e^t|v|^2dt\le e^T\int |v'|^2dt\) by Cauchy from \(T\). This proves (5).

The perturbed gradient differs from \(D_0\) by at most the left side of (5) times a constant. All other nonzero harmonics have uniformly bounded potential coefficients in the original area measure, since \(\omega\) is close to one. Thus their combined cost is bounded by a constant times \(\int e^{2t}\langle |h_\theta|^2\rangle dt\). The exceptional coefficient has relative error \(O(e^{2t})\); in the exterior write its positive kernel in log coordinates as at most one plus the Hardy remainder above. The error on the one costs \(O(e^{2T})\int|v'|^2\) by (5), and on the remainder costs the same by Hardy. Hence the unperturbed margin \(Q(h)+(1-\eta)\int|v'|^2dt\) covers every error for small \(\rho\).

At every regular point of any smooth steady Euler flow there is also an obstruction to tests localized in a sufficiently small neighborhood. Use a flow box of traversal time at most \(\delta\). Along each material trajectory an Eulerian field supported inside the box gives a field vanishing at each end of each visit. The material index is the integral of the ordinary mechanical index along the trajectories, with potential \(\operatorname{Hess}P+\langle R(\cdot,X)X,\cdot\rangle\) for pressure \(P\). Indeed subtracting the spatial integral of pressure changes the kinetic action by a constant on area-preserving paths and gives unrestricted stationarity by Euler's equation, so the ordinary second variation applies. In parallel frames temporal Poincaré dominates the bounded potential for small \(\delta\). At a hyperbolic stagnation point, \(\nabla^2P=-(\nabla X)^2=(\det\nabla X)\operatorname{Id}\) as an endomorphism by the steady equation and zero divergence. This is negative definite, while the curvature term vanishes there. Thus a whole neighborhood has nonpositive potential and no negative localized test. Together these arguments classify arbitrarily localized negativity at points of Morse flows with finite twist and away from the remaining upper threshold, under the stated vorticity hypotheses. They say nothing adverse about tests spanning several regions.

## Flat isotropic centers including the upper endpoint

Here is a full local classification at a nondegenerate center in a flat neighborhood with scalar Hessian. In physical Euclidean coordinates \(z\), let \(l\ge3\) be the first degree of a nonradial homogeneous Taylor term of \(H\). If there is none, the stream is radial near the center and there are no negative localized tests. Otherwise put \(j=l-2\). Let \(p\) be the order of the first nonconstant term of \(\Omega\) in \(r^2\) with the normalization at the start of this note, allowing \(p=\infty\). Then arbitrarily localized negative tests exist precisely as follows.

1. If \(j<p\), they exist.
2. If \(j=p\), apply the threshold test above including the lower endpoint. The upper equality cannot occur here.
3. If \(j>p\), then \(c=4p(p+1)\) exactly. There are arbitrarily localized negative tests **if and only if** \(B<0\).

In particular a nonradial scalar-Hessian center of a positive-eigenvalue Laplace eigenfunction with zero cubic has a local obstruction. This covers the equal first perpendicular pair without any interval calculation. A global argument is still needed for unrestricted support.

### Geometry of the first nonradial term

Normalize physical coordinates by a rigid motion, so \(H=H_0-|z|^2/2+\cdots\). Since \(\Delta H\) is a smooth function of \(H\), the nonradial part of the first such term is harmonic. Indeed the term of degree \(l-2\) on the right is radial. The Laplacian commutes with circular averaging. Thus write that part as \(\operatorname{Re}(a z^l)\), \(a\ne0\).

In physical polar coordinates \((\sigma,\phi)\), first parametrize levels by enclosed area radius \(r\), keeping \(\phi\). One has
\[
 \sigma=r+r^{l-1}P(\phi)+O(r^l),\qquad P(\phi)=\operatorname{Re}(ae^{il\phi}).
\]
Indeed solve first with radius parameter \(u\) defined by setting \(H\) equal to its circular mean at \(u\). Substitution of \(\sigma=u w\) and division of the equation by \(u^2\) gives a smooth implicit equation with derivative \(-1\) in \(w\) at \((u,w)=(0,1)\). Taylor expansion yields the displayed formula with \(u\). Since \(r^2=\langle\sigma^2\rangle_\phi\), the zero mean of \(P\) implies \(r=u+O(u^l)\). All expansions are smooth in the polar variables through zero and can be differentiated with the corresponding Taylor remainders.

To make area \(r\,dr\,d\theta\), choose \(\theta-\phi\) with mean zero and \(\theta_\phi=\sigma\sigma_r/r=1+l r^jP+O(r^{j+1})\). Then
\[
 z=r e^{i\theta}+r^{j+1}\bar a e^{-i(l-1)\theta}+O(r^{j+2}).
\]
Indeed the primitive of \(lP\) is \(\operatorname{Im}(ae^{il\phi})\). The area identity ensures \(X=-\Omega\partial_\theta\). The chart suffices on the punctured disk, is uniformly comparable to orthonormal polar coordinates and extends continuously to the center. Only integrations of smooth physical fields and tests supported away from zero will be needed.

Write the inverse metric in the derivative frame \((\partial_r,r^{-1}\partial_\theta)\), with determinant one. It is \(\operatorname{Id}+O(r^j)\), with angularly averaged diagonal entries \(A=\langle|z_\theta|^2\rangle/r^2\), \(G=\langle|z_r|^2\rangle\). The signed area of the curve gives \(\sum_n n|z_n|^2=r^2\). Consequently
\[
 A-1=r^{-2}\sum_n n(n-1)|z_n|^2
     =\alpha r^{2j}+O(r^{2j+1}),\qquad
 \alpha=l(l-1)|a|^2>0.
\]
The constant and first angular coefficients drop out. The remainder estimate follows in angular \(H^1\) from the smooth Taylor expansion. The determinant gives \(G=1+O(r^{2j})\) and the averaged off-diagonal term is \(O(r^j)\). From the averaged Laplacian, using that \(\zeta\) is constant on each circle,
\[
 \zeta=-2A\Omega-r(A\Omega)',\qquad k=\zeta'/(r\Omega).
\]
Thus when \(j<p\), \(k\sim-4j(j+1)\alpha r^{2j-2}\) and the twistless construction applies. When \(j=p\), \(c=4p(p+1)(1-\alpha/B)\), and when \(j>p\), \(c=4p(p+1)\). This proves the first two claims.

### Sign at the upper equality

Suppose \(j>p\). Only the exceptional order \(n=1\) near \(\omega=1\) needs attention, up to conjugation. For an exceptional order \(m\ge2\) inequality (3) has a strictly better constant, the exterior has favorable sign, and the earlier uniform obstruction proof applies. For \(\omega\) near one, every nonzero order other than one has bounded multiplier. On each circle their angular energy absorbs the potential on a small disk. Write \(v=h_1\). Orthogonality of distinct harmonics for the identity metric and the \(O(r^j)\) metric error show, by Young's inequality against the energy in the other modes, that the full energy less potential is bounded below, in angular average, by
\[
 \int\left[(A-Lr^{2j})|(|v|)'|^2+
  (G-Lr^{2j})|v|^2/r^2-
  k\frac{\Omega}{\Omega-\omega}|v|^2\right] r\,dr.\tag{6}
\]
Here \(L\) is a fixed sufficiently large constant. For clarity, the self cross term for a single mode with \(v=|v|e^{i\gamma}\) only involves \(|v|^2\gamma'/r\), so completing a square with \(A|v|^2\gamma'^2\) costs \(O(r^{2j})|v|^2/r^2\). The polar decomposition holds almost everywhere away from zeros, and the estimate holds at zeros by the absolute-value derivative bound. For a pure order-one output with real profile the exact form is (6) with \(L=0\).

The exterior, where \((\Omega-\omega)B<0\), is favorable since \(k/B>0\) away from zero. On the interior put \(w=r(\Omega-\omega)\), of constant sign. For \(L=0\) the differential expression in (6) on \(w\) is exactly
\[
 -r^{-1}(rAw')'+G w/r^2-k\Omega r
 = (G-A-rA')\frac{\Omega-\omega}{r}
 +\Omega(3A'+rA'')+rA'\Omega'.
\]
The two changes by \(-Lr^{2j}\) cost at most
\(C_L r^{2j-1}(|1-\omega|+r^{2p})\). Hence the residual for either choice is
\[
 r^{2j-1}\left(4j(j+1)\alpha+O_L(r+|1-\omega|)\right)>0
\]
in a sufficiently small disk and sufficiently narrow fixed frequency window. Outside this window the order-one potential is bounded and the other exceptional orders have already been handled.

If \(B>0\), the interior \(w\) is positive. The ground state identity with supersolution \(w\) proves (6) nonnegative there. At the origin \(v=O(r)\), at any simple resonant radius \(v=0\) with linear or faster vanishing, and at the support edge the data vanish. Thus the boundary term \(r(A-Lr^{2j})w'|v|^2/w\) vanishes at each relevant endpoint. If \(B<0\), choose \(\omega=\Omega(R)\) with \(R\) arbitrarily small. Use the negative interior profile \(w\) itself on \((0,R)\), zero elsewhere. Its exact form with \(L=0\) is strictly negative by integration of the positive residual against \(w\). At fixed \(R\) cut off smoothly near both endpoints. The zeros of \(w\) pay the derivative costs and the potential is integrable. This gives smooth physical inputs by division on the remaining annulus. The third assertion follows.

### Infinite radial agreement

If no first nonradial Taylor term occurs, the physical angular derivative \(u=\partial_\phi H\) is flat at zero and solves \(\Delta u=-k u\) there with bounded coefficient. To see directly that it vanishes nearby, use \(t=\log\sigma\). For compactly supported smooth \(v\) on the cylinder and a positive half-odd integer \(a\),
\[
 \|e^{-at}(\partial_t^2+\partial_\phi^2)v\|_2\ge (a/2)\|e^{-at}v\|_2.
\]
After conjugating by the exponential the Fourier symbol factors as \((a+i\xi-n)(a+i\xi+n)\), of modulus at least \(a/2\). Apply this to \(u\) times a cutoff equal to one below \(T\) and zero above \(T+1\) in a sufficiently small disk. First truncate near \(-\infty\) and remove that truncation at fixed \(a\) by flatness. The term \(e^{2t}k\) is bounded and absorbed for large \(a\), leaving a right side \(O(e^{-aT})\) from the cutoff. Letting \(a\to\infty\) forces vanishing for \(t<T\).

For an exactly radial flat stream \(A=G=1\), the residual identity vanishes identically for \(w=r(\Omega-\omega/n)\) at every nonzero order. In the original left product form (1) write \(h_n=w F\) with \(F=-in f_n/r\). Expansion and integration by parts leave precisely
\[
 \int w^2\left(|F'|^2+(n^2-1)|F|^2/r^2\right)r\,dr.
\]
There is no division by a frequency difference, so multiple zeros, flat intervals and nonmonotone angular speeds cause no issue. The order zero contributes just gradient energy. This finishes the scalar-Hessian classification.
