# [1970-6](../../../catalog/1970/1970-6.json) · Testing the critical triangular phase

29 December 2026. **Candidate second-order proof, requiring review.** Use the basic equal triangular triple of [18-hex-low](18-hex-low.md). I obtain negative temporal tests at the endpoint
\[
 \tan\phi=C_*=\tfrac12\sqrt{(3/(2D)-2)(2+6/(\pi J))},
 \quad D=\pi^2/12-\pi\sqrt3/24,\qquad J=4\pi/9+\sqrt3/6 .
\]
By continuity this includes an interval strictly **below** that endpoint. Thus a strictly positive small-frequency coefficient need not imply absence of conjugate points. The argument uses the regular-resonance density lemma [18-resonance](18-resonance.md). Independent numerical indications by reviewer 20 at positive frequencies motivated checking the full second-order sign. None of those numerical indications is an input to the proof.

The main points to audit are the subtraction of the logarithmic angular energy, the conversion to a Gaussian Fourier sum, and simultaneous cancellation of every remaining resonant trace. The only finite arithmetic check needed is [18-critical.py](../experiments/18-critical.py).

## Notation and variational reduction

Write \(e_j=e^{2\pi i(j-1)/3}\) with indices modulo three, \(u_j=e_j\cdot x-\phi/3,\ \alpha_j=u_j+\phi\) taken modulo \(2\pi\). Set
\[
 d=\sqrt3/2,\quad l=\cos\phi,\quad k=\sin\phi,\quad
 \kappa=dl,\quad C=2l/d,\quad V=4\pi^2/d,\quad B_0=V/(2\pi).
\]
The stream is \(H=\sum\cos u_j\), \(L=J_{\rm rot}\nabla H\cdot\nabla\), with \(J_{\rm rot}\) positive quarter-turn. Angular and temporal signs are as in 18-hex-low. Inner products are in area mean, conjugating the first slot.

Work in the character multiplying a function by \(\zeta=e^{2\pi i/3}\) under rotation of its argument through \(2\pi/3\). Thus the orbit means vanish. Use the first spatial harmonic
\[
 p=P-i A R,\quad P=-i\sum e_j\sin u_j,\quad R=\sum e_j\cos u_j,\quad
 A=\frac{2\tan\phi}{2+6/(\pi J)} .
\]
Then \(L^{-1}p=Z\) with zero means, where by [18-hex](18-hex.md) and centering on each polygon
\[
 Z=\tfrac23\sum_j e_j\left(\alpha_j-2A\log|\cos(\alpha_j/2)|\right),
       \qquad -\pi<\alpha_j<\pi.
\]
In particular
\[
 \|Z\|^2=4\pi^2(1+A^2)/9,\qquad
 B=\langle p,iZ\rangle=-2l+2lA^2-4kA .
\]
The norm follows by the ordinary sawtooth and logarithm Fourier series with pairwise independent phases.

For \(Q(h)=\|\nabla h\|^2-\|h\|^2\), denote by \(S\) the inverse of \(-\Delta-1\) on the spatial harmonics of squared frequency greater than one, zero on the other harmonics. Its kernel \(G\) for area mean has the local expansion
\[
               G(x)=-B_0\log |x|+G_0+O(|x|) .                    \tag{1}
\]
Indeed subtract the inverse Laplacian kernel, which has this logarithm by the fundamental solution and smooth local remainder. The remaining Fourier series has coefficients \(O(|\xi|^{-4})\) and is \(C^{1,\gamma}\) for any \(\gamma<1\).

We seek admissible outputs \(h=p-\omega F\) as \(\omega\downarrow0\), with
\[
 \|F\|_{H^1}=O(\omega^{-1/2}),\qquad \|F\|_4=O(1).
\]
Here admissibility means zero coefficient of \(e^{-in\theta}\) at every regular resonance \(\omega P_{\rm orb}=2\pi n\). Their form in 18-phase satisfies
\[
 \mathcal F(h)=\omega B+
 \omega^2\big[Q(F)-2\Re\langle iZ,F\rangle-\|Z\|^2\big]+o(\omega^2). \tag{2}
\]
Indeed expand each nonconstant multiplier through second order on \(P_{\rm orb}\le\pi/\omega\), using self-adjointness of \(iL^{-1}\) there. The remainder is bounded by \(O(\omega^3)\) times the integral of \(P_{\rm orb}^3|h|^2\), and \(L^{-1}F\) is bounded in \(L^2\) by the \(L^4\) estimate and logarithmic period. The tail estimate following (2) of 18-hex-low applies on both sides of each omitted pole by the same one-dimensional trace estimate and gives an exponentially small error. Cross terms from \(Q\) vanish since \(p\) lies in its kernel.

### Two rows

Use the following complex-linear rows \(a_\omega,b_\omega\). Represent rows by distributions using the inner product convention above, so \(\langle a_\omega^*,F\rangle=a_\omega(F)\). Let \(z_j\) be the vertex with \(\alpha_j=2\phi,\ \alpha_{j\pm1}=\pi\). The circle \(\alpha_j=\pi\) has two directed edges from \(z_{j+1}\) to \(z_{j-1}\). In \(v=\alpha_{j+1}-\pi\) they go from \(\pi+2\phi\) or \(-\pi+2\phi\) to zero, denoted by signs \(+\) or \(-\).

Write \(\gamma_{j,\pm}(t)\) for these arcs in time
\[
 \dot v=-d(k+\sin(v-\phi)),\qquad
 t=-\kappa^{-1}\log\left|\frac{\sin(v/2)}
                              {\sin((\pi+2\phi-v)/2)}\right|.
\]
The distance to the corresponding endpoint is \(C e^{-\kappa|t|}(1+O(e^{-\kappa|t|}))\). Put \(T_0=\pi/6,\ T=2\pi/3\).
Define
\[
 I_{j,\pm}(h)=\int_{-T/\omega}^{T/\omega} e^{i\omega t} h(\gamma_{j,\pm}(t))\,dt,
 \quad b_\omega(h)=\frac{\omega}{6\sqrt3}
        \sum_j\bar e_j(I_{j,+}+I_{j,-})(h),
 \quad a^c_\omega(h)=\frac i6\sum_j\bar e_j(I_{j,+}-I_{j,-})(h).
\]
The actual \(a_\omega\) acts on the **first hexagonal resonance** by integrating \(e^{i\omega t}h\) over the full orbit, times \(i/6\), with time zero on a fixed transverse section through \(\gamma_{1,+}(0)\). This orbit shadows the edges in cyclic label order \(j\mapsto j+1\), alternating signs. The section phases are \(\pm\bar e_j\) up to exponentially small errors by the equal logarithmic delays and 18-hex-low, (1) and its derivation. Both rows see only the stipulated character. In particular \(a_\omega(h)=0\) precisely enforces the first hexagonal trace.

On fixed smooth tests \(b_\omega\to b_0=\sum\bar e_j\delta_{z_j}/3\), while \(a_\omega\) tends to the principal value
\[
             a_0(h)=\frac i{6d}\sum_j\bar e_j\,\operatorname{PV}
                     \int_0^{2\pi}\frac{h(v)\,dv}{k+\sin(v-\phi)} .
\]
For \(a_0\) the \(v\) parametrization in each integral is that of its own circle. Opposite constant endpoint contributions cancel, leaving absolutely integrable remainders. In more detail, for fixed smooth tests the difference between \(a_\omega\) and \(a^c_\omega\) is exponentially small. Cut the arcs at radius \(E^{1/4}\) for \(E\) the first resonant energy distance. Above the cut the time and position errors are \(O(\sqrt E)\) by the ray estimates of 18-hex-low. Inside, replace by endpoint constants and use opposite pairing with passage-time errors \(O(E^{1/4})\). The remaining critical rays in \(a^c_\omega\) cancel to the same accuracy. Length factors of \(O(1/\omega)\) preserve exponential smallness.

With \(L_0=\pi/d\), the needed expansions are
\[
 \binom{a_\omega(p)}{b_\omega(p)}
 =d_0+\omega d_1+O(\omega^2),\qquad
 d_0=\binom{L_0}{-2ilA},\qquad d_1=\binom{2\pi A\phi/\kappa}{-4i\phi/3}.    \tag{3}
\]
Indeed on these circles
\(P=-i e_j(k+\sin(v-\phi)),\ R=e_j(-l-i\sqrt3\cos(v-\phi))\).
 The first trigonometric factor is even in time and its two integrals are \((\pi+2\phi)/d\) and \(-(\pi-2\phi)/d\). The cosine is odd. Replacing \(R\) by its two endpoint constants on the corresponding half-intervals in \(b_\omega\) costs \(O(\omega^2)\) by oddness and exponential approach. The constant calculation uses
\(\zeta\int_{-T}^0 e^{is}ds+\bar\zeta\int_0^T e^{is}ds=\sqrt3\).
Finally the cosine difference on the two arcs is
\[
 -d^{-1}\partial_t\log\frac{\cosh(\kappa t)+k}{\cosh(\kappa t)-k},
\]
using \(k+\sin(v-\phi)=\pm l^2/(\cosh(\kappa t)\mp k)\). The displayed logarithm integrates to \(2\pi\phi/\kappa\) by differentiating in \(k\) with \(\kappa\) fixed. Integration by parts gives (3).

### Target estimates

Set
\[
 g_a=L_0^2\frac{2D}{3l},\quad g_b=\frac{2\pi l J}3,\quad
 \lambda_a=L_0/g_a,\quad\lambda_b=-2ilA/g_b,\qquad
 q_\omega=iZ+\lambda_a a_\omega^*+\lambda_b b_\omega^*,\qquad U_\omega=S q_\omega .
\]
Write \(\lambda=(\lambda_a,\lambda_b)^t\). At the critical phase
\(B=-\lambda^*d_0\). The following estimates will suffice:
\[
 \begin{aligned}
 (a_\omega(U_\omega),b_\omega(U_\omega))^t&=d_0/\omega+O(1),\\
 \langle q_\omega,Sq_\omega\rangle
      &=\lambda^*d_0/\omega+\mathcal C+o(1),\qquad \mathcal C>-2.21,\\
 F&=U_\omega+o_{H^1}(1),\qquad
 a_\omega(p-\omega F)=b_\omega(p-\omega F)=0.                         \tag{4}
 \end{aligned}
\]
In the last line \(p-\omega F\) will also have all other regular resonant zeros. The required norms in (2) follow from (4) and the local bounds below. Completing the square gives
\[
 Q(F)-2\Re\langle iZ,F\rangle
 =-\langle q_\omega,Sq_\omega\rangle+
        2\Re\big[\lambda^*(d_0/\omega+d_1)\big]+o(1).
\]
Here all terms are in the character, and any added first harmonics contribute only \(o(1)\) against \(q_\omega\) by (3) and boundedness of its other low coefficients. Thus (2) is negative for sufficiently small \(\omega\) since
\[
            2\Re(\lambda^*d_1)-\|Z\|^2<-2.44                         \tag{5}
\]
as verified at the end.

## Potentials and their finite parts

Put \(\rho_0=C e^{-\kappa T_0/\omega},\ \rho_T=C e^{-\kappa T/\omega}\). The critical graph measure \(a_0\) pairs opposite rays of equal radius, with principal densities constant times \(dr/r\). At a given vertex, label the outgoing positive ray by its circle \(j\). The outgoing negative ray is opposite. There is an incoming negative ray making angle \(-2\pi/3\) relative to the outgoing positive ray, since its direction pointing out of the vertex is \(-i e_{j-1}\) while the outgoing positive direction is \(-i e_j\). Its opposite is the incoming positive ray. The signed angular weights for \(a_0\), after factoring \(i\bar e_j/(6\kappa)\), are \(1,-1,-\zeta,\zeta\), in this order. The regular density errors are \(O(dr)\).

We detail the estimates on the logarithmic kernel used below. Write \(U_a=Sa_\omega^*,\ U_b=Sb_\omega^*\), and \(u_a=Sa_0^*,\ u_b=Sb_0^*\), the latter two by integration of the kernel in (1) off the vertices. At a vertex define \(u_a(z_j)\) by the same paired integral there. The following assertions use any fixed small disjoint coordinate disks centered at the vertices. A scaled annular Hölder bound means the seminorm after dilation to \(1/2\le|x|\le2\), with any one exponent \(0<\gamma<1/2\), decreasing it if necessary. Here \(r\) is physical distance from the vertex.

* \(U_a\) is bounded with bounded scaled annular Hölder seminorm. At \(r\ll\rho_0\) the variation from its vertex value is \(O(r/\rho_0)\), also in scaled seminorm. Its vertex values converge to the paired values of \(u_a\). Its even part under central reflection, less the vertex value, is \(O(r^\gamma)\), uniformly in \(\omega\).
* \(U_b\) is \(O(1+|\log r|)\), with bounded scaled seminorm. Its odd part is \(O(r^\gamma)\). For \(r\lesssim \rho_T\) the variation from the vertex value is \(O(\omega)\), with \(H^1\) gradient norm there \(O(\omega)\) as well. For \(r\ge\rho_T\) the variation and scaled seminorm after subtracting the vertex value are at most
\[
                 C_1\omega(1+\log(r/\rho_T))^2 .
\]
* Both potentials converge locally uniformly away from the vertices to \(u_a,u_b\), including across open edges. The same boundedness and even-part statement for \(u_a\) holds with the paired vertex values. The additional potential \(S(iZ)\) is continuously differentiable with bounded first derivatives by (1), Hölder and \(Z\in L^4\).

Here is a justification. On a saddle chart take Morse coordinates \(X,Y\), vanishing on the two edge lines, with \(H+l\) a constant times \(XY\). These can be obtained by multiplying one linear coordinate by a smooth nonvanishing factor, since the zero set is the two lines. Choose the linear normalization with both coordinate vectors of unit physical length. The flow is \(\dot X=-\kappa X(1+O(r)),\ \dot Y=\kappa Y(1+O(r))\), since the factor at zero is the linear rate. On the two hexagon turns the linearized positions are
\[
 \pm q(\mathbf a e^{-\kappa s}+\mathbf b e^{\kappa s}),\qquad
 \mathbf a\cdot\mathbf b=-1/2,\quad q=\sqrt{|XY|},
                                                               \tag{6}
\]
with actual position a common smooth map of these vectors tangent to the identity. The parameter is oriented in time. The passage between the two critical midpoint sections takes
\(2\kappa^{-1}\log(C/q)+O(\sqrt q)\)
by splitting at chart radius \(\sqrt q\). Outside this radius the difference of time densities relative to \(dr/r\) from the critical one is \(O(q^2/r^2)\), and inside it the integral of the rate error is \(O(\sqrt q)\). The linear normalization at the cut introduces an \(O(\sqrt q)\) error as well. Thus \(q=\rho_0(1+O(\sqrt{\rho_0}))\) on the first hexagonal resonance. The actual times of the two \(s=0\) turns have phases opposite up to \(O(\omega\sqrt q)\). Each phase along (6) differs from its value at zero times \(e^{i\omega s}\) by \(O(\omega r)\), and \(dt/ds=1+O(r)\). All the errors just stated remain valid for complete dyadic annuli up to changing constants.

In particular the two arcs contributing to \(a_\omega\) in an annulus of radius \(R\gtrsim q\) pair under the common chart, with opposite weights up to \(O(R+\omega\sqrt q)\). Use a partition by the linearized radius, identical on the pair. For \(b_\omega\) the rays are straight and the weights at equal radius on opposite rays agree up to \(O(\omega R)\) in density relative to \(dr/r\), with a possible cutoff discrepancy of relative width \(O(\rho_T)\). On each rescaled annulus both types are bounded densities on a uniformly bounded number of arcs with length in every ball of radius \(s\le1\) bounded by \(C_1s\). For \(b_\omega\) the density bound has the extra factor \(\omega\).

For comparable radii the rescaled logarithmic convolution after removing the constant \(-B_0\log R\) is uniformly Hölder. Indeed for displacement \(\delta\) split at \(2\delta\) and sum the logarithmic difference on successive doubled balls, costing \(O(\delta(1+|\log\delta|))\) by the length bound. The same estimate applies to a uniformly displaced source using the length bound on both arcs. For source radius \(R\gg r\), variation from the vertex is \(O(r/R)\) times the mass bound. For \(R\ll r\) subtract also the kernel at the source center, leaving \(O(R/r)\) for the value at the evaluation point. These estimates apply also to scaled seminorms there by the first derivatives of the logarithm.

For \(a_\omega\), a paired annulus has net mass \(O(R+\omega\sqrt q)\), and the leading opposite pair has exactly odd logarithmic potential in linear coordinates. Summing the constant and vertex terms against the mass errors costs at most \(\sum_{R\gtrsim q} O((R+\omega\sqrt q)(1+|\log R|))\), bounded with uniformly small inner tails. Errors from moving the sources by \(O(R^2)\) obey the same bound with an extra logarithm allowed by the displacement estimate. This proves boundedness and the vertex convergence. For the even part subtract its vertex value. At \(R\lesssim r\) the same summation costs \(O(r^\gamma)\) because \(q\lesssim r\) whenever such an arc is present. At \(R\gg r\) reflection cancellation leaves \(O((R+\omega\sqrt q)r/R)\) by differentiation of the log difference. The regular kernel remainder is Lipschitz against each fixed annular mass, and its paired sum has the same needed modulus by its \(C^{1,\gamma}\) bound. For \(r\ll q\) there is no source within \(c q\), giving the stronger variation estimate there.

For \(b_\omega\) use the same estimates for the odd part with equal opposite principal weights. The full mass is bounded, and no annulus \(R\ll\rho_T\) occurs. At \(R\lesssim r\) the difference from the vertex now costs \(O(\omega(1+|\log(r/R)|))\), yielding the squared logarithm stated above. For the gradient claim on fixed multiples of \(\rho_T\) use the comparable annuli and rescale. The logarithmic gradient of a bounded arc density has bounded \(L^2\) on the rescaled disk since away from the arc it is bounded by a constant times one plus the absolute log of distance, and each \(\delta\)-tube has area \(O(\delta)\). The more distant annuli give a geometric sum. Finally convergence on compact sets follows by arc convergence on regular parts and the paired estimates for the inner tails, using the limiting vertex masses for \(b_\omega\). This proves the assertions.

### Terms involving the radial row

The pairing \(b_\omega(U_a)\) tends to \(b_0(u_a)\) with the paired vertex values. Indeed on opposite rays use the even-part estimate and integrate \(O(r^\gamma)\) against \(\omega\,dr/r\). The slight mismatch in time weights costs \(O(\omega)\). Also \(a_\omega(SiZ)\to a_0(SiZ)\) and \(b_\omega(SiZ)\to b_0(SiZ)\). These follow by the smooth-test argument with bounded first derivatives.

Let \(g_{\rm v}=G(z_1-z_2)\), common to the off-diagonal pairs by rotation and reality. Then
\[
 b_\omega(U_b)=g_b/\omega+
          (G_0-g_{\rm v}-B_0\log C)/3+o(1).                      \tag{7}
\]
In detail, split all edges at \(t=0\) and use \(s=\omega|t|\) on the incident half-edges. Their total density at vertex \(j\) is
\[
 \frac{\bar e_j}3\frac{\cos(T-s)}{\sin T}\,ds,\qquad 0<s<T .
\]
For two half-edges at that vertex replace \(\log|x-y|\) by
\(\log C-(\kappa/\omega)\min(s,s')\).
The integrated error tends to zero. For radii differing by at least a factor two use the exponentially decreasing ratio error plus \(O(e^{-\kappa\min(s,s')/\omega})\). For comparable radii each logarithmic scale has normalized mass \(O(\omega)\), hence costs \(O(\omega^2)\) for the remainder after scaling, even on the same ray by logarithmic integrability. Compact portions away from the vertices, including contacts of two half-edges at their common section, give vanishing error too. The regular kernel and distinct vertex terms therefore give their point values, while the \(\min(s,s')\) term contributes \(B_0\kappa J/(3\omega)=g_b/\omega\) by integrating the squared tail mass.

### Angular row and a one-sided truncation

Let \(a_{0,\delta}\) integrate the critical principal-value density only outside physical disks of radius \(\delta\). Then
\[
 a_\omega(U_a)=g_a/\omega+
 \lim_{\delta\downarrow0}
  \left[a_{0,\delta}(u_a)-C_a\log(C/\delta)\right]+o(1),\qquad
 C_a=\frac{B_0}{3\kappa^2}\frac{5\pi^2}{12}.                      \tag{8}
\]
Importantly only the **outer** integration variable is truncated in \(a_{0,\delta}(u_a)\).

Here is the computation. For fixed \(\delta\) the first variable outside the disks gives \(a_{0,\delta}(u_a)+o(1)\) by local uniform convergence, including integrability at coincident points. For its inner contribution, keep that variable on both turns of (6) up to linearized radius \(\delta\), and use the paired logarithm extended to the entire real line for the second parameter. The cost of these replacements tends to zero as \(\delta\downarrow0\) after \(\omega\downarrow0\).
 More explicitly, the change in first-variable cutoff costs \(O(\delta)\) in the limit by boundedness of \(U_a\). The regular part of the kernel and the sources outside a fixed local disk contribute a bounded, uniformly Hölder potential there by the paired estimates. It can be integrated after subtracting its vertex value since the first-variable signed mass is \(O(\delta+\sqrt q)\). For the log term on the local disk, replace the common chart by its linear part. At comparable radii \(R\), distortion of log distances is \(O(R)\) by the derivative of the common chart, and a density error costs \(O((R+\omega\sqrt q)(1+|\log R|))\) for that pair of annuli. At separated radii \(R_1\ll R_2\), the error after summing the opposite pairs is bounded by
\[
 C_1\left[(R_1+\omega\sqrt q)(R_2+\omega\sqrt q)(1+|\log R_2|)
         +(R_2+\omega\sqrt q)R_1/R_2\right].
\]
Indeed the kernel independent of the smaller point uses both mass errors, and variation in that point costs \(O(R_1/R_2)\) with additional relative error \(O(R_2)\) under the chart by the derivative of the log difference. These bounds sum to \(o(1)\) in the indicated limits when the first evaluation radius is below \(\delta\). The extra infinite linear tails give \(O(\delta)\) by the ratio estimate. This proves the replacement claim.

Set \(M=T_0/\omega-\kappa^{-1}\log(C/\delta)\). The first interval is \([-M,M]\) up to \(o(1)\) by the value of \(q\). On the opposite pair the log difference, with \(X\) the positive linearized turn, is
\[
 \log\left|\frac{X(s)+X(t)}{X(s)-X(t)}\right|
 =K_1(\kappa(s-t))+K_2(\kappa(s+t)),\quad
 K_1(v)=\log|\coth(v/2)|,\quad
 K_2(v)=\tfrac12\log\frac{\cosh v-1/2}{\cosh v+1/2}.
\]
This follows by factoring the sum and difference of the two exponentials. These even kernels have integrals \(A_1=\pi^2/2,\ A_2=-\pi^2/6\), by the odd power series in \(e^{-|v|}\) for the first and differentiation in \(1/2\) for the second. Their Fourier integrals at \(\omega/\kappa\) differ from these values by \(O(\omega^2)\). Multiplying by \(e^{i\omega(s-t)}\), integrating \(t\) on the whole line and then \(s\) on the truncated interval gives, including the factor \(3\cdot2 B_0/36\),
\[
 \frac{B_0}{6\kappa}
       \left[2M A_1+\frac{\sin(2\omega M)}{\omega} A_2\right]+o(1)
   =g_a/\omega-C_a\log(C/\delta)+o(1).
\]
Thus no first absolute moment of either kernel is needed. The errors above imply (8) by the Cauchy criterion, also giving existence of the displayed finite part.

## Enforcing the zeros

Equations (7)–(8) and the mixed limits give the first line of (4), and the expansion in the second with a finite constant still to be estimated. They give \(\|U_\omega\|_{H^1}=O(\omega^{-1/2})\) by the spatial spectral gap above one. The local bounds give a uniform \(L^4\) bound. We next prove the last line and the remaining resonance conditions.

Begin with \(h_0=p-\omega U_\omega\). Replace it near each vertex by its vertex value on \(r\le M_0\rho_T\), with a smooth radial cutoff up to \(2M_0\rho_T\), for a sufficiently large fixed \(M_0\). By the local estimates this change has gradient norm \(O(\omega^2)\) and sup norm \(O(\omega^2)\), and makes no change on the first hexagonal resonance. In the rest of this section \(h_0\) denotes this modified output. It satisfies
\[
       a_\omega(h_0)=O(\omega),\quad b_\omega(h_0)=O(\omega),
       \quad a^c_\omega(h_0)-a_\omega(h_0)=O(\omega).               \tag{9}
\]
The first two follow by (3)–(4). To see the third, the difference on \(p\) is exponentially small. On \(U_\omega\), compare on radii \(r\gtrsim\rho_0\) by summing the scaled Hölder bounds. Displacements relative to radius cost \(O(\rho_0^2/r^2)\), so the sum of their \(\gamma\) powers is bounded. Time density errors of size \(O(\rho_0^2/r^2)\) can multiply values as large as \(O(1/\omega)\). To handle them subtract the value of \(U_\omega\) at one reference point at radius \(\rho_0\) at each vertex, using the same subtraction on both passages there.
 The subtracted constants cancel up to exponentially small errors, by opposite pairing with the same critical cutoffs as in (3). The remaining values are \(O(1+|\log(r/\rho_0)|)\) on these rays by telescoping the bounded scaled seminorms, so the weighted sum is bounded. The turn arcs cost \(O(1)\) after the same subtraction. On critical rays below this scale the \(U_a\) variation is summable by the stronger inner estimate. For \(U_b\) use cancellation of opposite values at equal radius by its odd-part estimate. The opposing weight mismatch \(O(r)\) times \(O(1/\omega)\) is harmless here. These estimates prove (9).

We can impose
\[
          a_\omega(h)=0,\qquad I_{j,+}(h)=I_{j,-}(h)=0
               \quad\text{for every } j                            \tag{10}
\]
by further changes of \(H^1\) norm \(o(\omega)\), still constant near the vertices. In this paragraph use \(s=(\omega/\kappa)\log(C/r)\) and bumps in fixed compact subintervals of the indicated \(s\) intervals. Rotation equivariance leaves just the two edge rows \(a^c_\omega,b_\omega\). First add radial bumps near the vertices of the form \(\omega e_j \chi(s)\), with bounded common complex coefficient, supported in \((T_0,T)\). Their squared gradient cost is \(O(\omega^3)\). They do not meet the first resonance. Their \(b_\omega\) response divided by \(\omega\) tends to \(\int \chi(s)\cos(T-s)\,ds/\sin T\). Choose this nonzero and cancel \(b_\omega\) exactly. Their \(a^c_\omega\) response is exponentially small by opposite pairing.

Next use angularly localized bumps of amplitude \(\omega^2\) on the outgoing rays, values \(+e_j\chi(s)\) or \(-e_j\chi(s)\) times that amplitude on the two rays starting edges \(j,+\) or \(j,-\). Use smooth angular cutoffs equal to one near the ray and vanishing near all other rays. Use one such test in \((0,T_0)\) and one in \((T_0,T)\). Again the squared gradient costs are \(O(\omega^3)\). Each gives \(a^c_\omega/\omega\) tending to \(i\int e^{-is}\chi(s)\,ds\), chosen nonzero, and \(b_\omega/\omega\to0\). On the first resonance the first bump gives the same limiting response in \(a_\omega/\omega\) by the ray estimates, and the second gives zero. Thus all three equations divided by \(\omega\) have a uniformly invertible matrix for these three tests. This proves (10) with bounded coefficients. From now on denote the resulting output by \(h\).

Consider any other positive resonance allowed in this character. The hexagonal orders are \(1\bmod3\) and the triangular ones \(2\bmod3\). For each remaining resonance let \(q_n\) be its saddle scale as in (6), using the corresponding polygon. The time estimate for (6) also applies through the triangular turns, with the same \(C\), since the limiting directions are on the same rays. Thus
\[
 q_n=C\exp(-\kappa\pi n/(m\omega))(1+O(\sqrt{q_n})),
 \qquad m=6\ \text{or}\ 3
\]
respectively. In particular \(q_n\lesssim\rho_T\) and these scales decrease geometrically within each polygon. The full resonant integral, without time normalization, is
\[
          O\big(\omega^2 (q_n/\rho_T)^\gamma\big).                 \tag{11}
\]

To verify (11), subtract the endpoint constants on each half-edge, changing the step value at the chosen midpoint section. The integral of the steps on the resonant orbit is exactly the sum over sections of the section phase times
\((h_{\rm start}-h_{\rm end})/(i\omega)\)
by telescoping. This is exactly the step contribution in \(I_{j,\pm}\) before multiplying by the section phase, since
\(e^{-iT} h_{\rm start}=e^{iT}h_{\rm end}\)
by character symmetry. In the step-subtracted parts we can ignore all turns and the tails of the critical arcs, because of the constant cutoff, taking \(M_0\) large. Compare the remaining rays on the actual level with the critical ones. In a dyadic annulus at \(r\gtrsim M_0\rho_T\) the relative displacement, the change in time density relative to \(dr/r\) and the time difference from the midpoint are \(O((q_n/r)^2)\). This follows in the Morse chart by differentiating the graph \(Y=\pm q_n^2/X\) and integrating the rate change, also after switching to physical radius, since the limiting rays are transverse. On ordinary segments the errors are \(O(q_n^2)\).

For \(M_0\rho_T\le r\le \rho_T e^{c/\omega}\) with sufficiently small fixed \(c>0\), the scaled Hölder norm including the sup norm of the step-subtracted data is bounded by \(C_1\omega^2(1+\log(r/\rho_T))^2\) by the estimates on \(U_b\), smoothness of \(p,S(iZ)\), and the inner estimate on \(U_a\). Take \(c\) small enough that none of the three correcting profiles meets this range. Farther out the norm is bounded. Multiplication by \(O((q_n/r)^{2\gamma})\) and summation prove (11), using (10).

Now use a bump in the interior of a single saddle quadrant centered at a turn and rescaled by \(q_n\), in a ball of sufficiently small fixed scaled radius. It has bounded gradient norm and its time integral with the resonant phase has absolute value bounded below since the rescaled speed is comparable to one and the phase varies by \(O(\omega)\) there. Its support meets no other resonant orbit or critical edge. Indeed distinct polygons use disjoint quadrants, and in the same polygon the energy offsets are geometrically separated. Project to the character, preserving that integral by the time shift on the resonant orbit. These bumps correct all the errors in (11) with total \(H^1\) cost \(O(\omega^2)\) by summability, preserving (10). The series converges in \(H^1\), hence also on every fixed regular trace. We obtain the last line of (4) and full admissibility, without constructing any inverse across the graph.

## Gaussian evaluation of the finite part

Put \(q_*=iZ+\lambda_a a_0^*+\lambda_b b_0^*\), and let \(P_\sigma\) denote convolution by a planar centered isotropic Gaussian of component variance \(\sigma^2\), periodized. We claim
\[
\begin{split}
 \mathcal C
 &=\lim_{\sigma\downarrow0}\left[
   \sum_{|\xi|^2>1}\frac{e^{-\sigma^2|\xi|^2/2}
                    |\widehat q_*(\xi)|^2}{|\xi|^2-1}
      -B_*\log(C/\sigma)\right]
       -\lambda_a^2 C_a\bar c-|\lambda_b|^2 C_b c_b,                 \tag{12}\\
 C_b&=B_0/3,\qquad
 B_*=\lambda_a^2 C_a+|\lambda_b|^2 C_b,\qquad
 c_b=(\gamma_E-\log2)/2,\qquad \bar c<-.176,
\end{split}
\]
where \(\gamma_E\) is Euler's constant. The sum is \(\langle q_*,P_\sigma S q_*\rangle\). Mixed terms give the same limiting pairings as above. In particular the Gaussian at a vertex sees the paired value of the angular potential by its even-part estimate. Equation (1) applied at a vertex gives the radial conversion by the mean negative logarithm of the norm of a standard two-dimensional Gaussian, which is \(c_b\). These observations account for (7) and the mixed limits.

For the angular term use the homogeneous ray part of \(a_0\) near each vertex identified above. Write \(\sum c_j\delta_{\theta_j}\) for the four angular point masses including the common factor. They sum to zero and are odd under inversion. The local potential is the sum of a Hölder function and the degree-zero homogeneous solution \(W(\theta)\) with mean zero of
\[
             -W''=V\sum_j \bar c_j\delta_{\theta_j}.
\]
Indeed \(-\Delta u_a\) has this principal source in polar coordinates, with radial measure \(dr/r\). The remaining right side consists of bounded arc densities, a bounded function and smooth low modes. Integration of the angular equation against tests in a punctured disk creates no point source on letting the inner radius tend to zero, since \(W\) is bounded with zero radial derivative. The local Hölder assertion follows from the logarithmic potential estimate used above. Thus a radial cutoff equal to one near each vertex can be used to separate \(W\). All remainder pairings converge in both regularizations by the Hölder estimate and opposite pairing. When smoothing a cutoff \(W\) near its vertex we may use the full homogeneous function there, since the removed tail produces exponentially small smooth errors.

The angular Fourier mode \(m\ne0\) contributes per logarithmic unit the weight
\[
              \frac{B_0}{m^2}\left|\sum_j c_j e^{im\theta_j}\right|^2 .
\]
These are zero for even \(m\). For odd positive \(m\), summing over both signs and all vertices gives weights proportional to
\((1+\mathbf 1_{3\mid m})/m^2\)
by the four ray weights. Their sum is \(C_a\), using \(\sum_{m>0,\ m\text{ odd}} (1+\mathbf1_{3\mid m})/m^2=5\pi^2/36\).

The standard Gaussian convolution of \(e^{im\theta}\) on the plane multiplies this angular mode at radius \(r\) by
\[
 h_m(r)=\mathbb E(1-2X/r^2)_+^{a},\qquad
 a=|m|/2,\quad X\text{ of density } e^{-x}x^{a-1}/\Gamma(a).
\]
To verify it, put \(y=r^2/2\). In the polar integral of the translated Gaussian expand the two exponentials of \(rR e^{\pm i\theta}/2\), where \(R\) is the integration radius. Matching angular orders and integrating gives
\[
 e^{-y}y^a\sum_{j\ge0}
     \frac{y^j\Gamma(j+a+1)}{j!\Gamma(j+2a+1)} .
\]
The same series follows by writing \(e^{-x}=e^{-y}e^{y-x}\) in the expectation and using the beta integral.

Consequently
\[
 \lim_{R\to\infty}\left[\int_0^R h_m(r)\frac{dr}{r}-\log R\right]
 =c_m=-\tfrac12\big(\log2+\psi(a)+\psi(a+1)+\gamma_E\big),
 \qquad\psi=(\log\Gamma)' .
\]
Indeed at fixed \(X\) the substitution \(s=2X/r^2\) gives the term \(-\tfrac12\log(2X)\) and half the integral of \(((1-s)^a-1)/s\) from zero to one, which is \(-\psi(a+1)-\gamma_E\) before halving by the beta derivative. Taking the expectation uses the finite absolute log moment. For \(R\ge1\) the centered expression on the left is decreasing in \(R\), bounded below by \(c_m\) and above by its value at one for \(m=1\), since the gamma law at any larger shape is the convolution with an additional positive gamma variable.

By the gamma recurrence and duplication identity,
\[
 c_1=(\gamma_E+3\log2)/2-1,\quad
 c_{m+2}=c_m-1/m-1/(m+2)
\]
for odd positive indices. The weighted average \(\bar c\) of \(c_m\) thus converges absolutely, and the preceding bounds justify passage to the limit in the weighted series. Equivalently the Gaussian replaces the one-sided sharp cutoff at \(\delta=\sigma\) by the added constant \(C_a\bar c\), proving (12). See also the independent calculation of [20-potential](20-potential.md).

## Fourier sum and explicit lower bound

Use Fourier waves \(E_m=\exp(i\sum m_j\alpha_j)\), taking \(m_3=0\) to give one representative. Adding a common integer to all three indices changes only the phase. The squared wave number is \(\Lambda=m_1^2-m_1m_2+m_2^2\). Write \(v_j=E_m(z_j)\) and \(s_j=\operatorname{sign}(m_{j+1}-m_{j-1})\). Then
\[
 \widehat q_*(m)=
 \widehat{iZ}(m)-
 \frac{\lambda_a\pi}{6\kappa}\sum_j e_j s_j(\bar v_{j-1}-\bar v_{j+1})
 +\frac{\lambda_b}3\sum_j e_j\bar v_j .                              \tag{13}
\]
Indeed in the principal value use
\[
 (k+\sin(v-\phi))^{-1}=
 (\cot(v/2)-\cot((v-\pi-2\phi)/2))/(2l)
\]
and integrate the cotangent against a single exponential, giving \(2\pi i\) times its order's sign at the first pole before division by \(2l\). This follows by subtracting the value at the pole and summing a finite geometric series.
 For distinct indices \(m_j\), the \(iZ\) coefficient is zero. On an axis take the representative \((n,0,0)\), \(n\ne0\), or its cyclic permutation with exceptional index \(j\). Its coefficient is
\[
       \tfrac23 e_j(-1)^n(-1/n+i A/|n|).
\]
For the other terms, up to the common factor \((-1)^{\sum m_j}\), use
\(\bar v_j=\exp(i(\pi-2\phi)m_j)\).

Take the partial sum at \(\sigma=0\) up to span \(N=\max m_j-\min m_j=256\), excluding \(\Lambda\le1\). The result is greater than \(36.45\). We give details on the tail because logarithmic divergence has to be subtracted before assessing the sign.

Sort distinct indices into a permutation of \(0,i,i+j\) with \(i,j>0\). For each of the six permutations, write the last two terms of (13) as \(\sum c_h\bar v_h\), with constant coefficients in that chamber. The average over the six permutations of \(\sum_h|c_h|^2\) is
\[
             C_*'=\frac{5\lambda_a^2\pi^2}{36\kappa^2}
                    +|\lambda_b|^2/3=B_*/B_0<.9.
\]
Indeed the angular squared weights are proportional to \(1,3,1\) in sorted order, using sums or differences of two third roots of unity. Reversing the order cancels the cross term with the radial weights. The sum of the absolute oscillatory coefficients for the squared modulus is bounded by twice its diagonal part. Their phases have exponents \(i,j\) or \(i+j\) up to sign, times \(\pi-2\phi\).

For each oscillatory term sum first in an index with nonzero phase. The absolute geometric partial sums are bounded by \(1/l\), and
\(\exp(-\sigma^2\Lambda/2)/(\Lambda-1)\) decreases with this index since \(\Lambda=i^2+ij+j^2\). With \(i+j>N\) the sum over the remaining index of the first weights is at most \(2.35/N\). Indeed for that index at most \(N\) use \(1/(3(N+1)^2/4-1)\), and above \(N\) use the reciprocal square. Thus subtract at most \(12 C_*'\cdot 2.35/(lN)\). Omit all axis terms beyond the cutoff, which are nonnegative.

For the diagonal tail replace \(1/(\Lambda-1)\) by \(1/\Lambda\) from below. In span \(n=i+j>N\) set \(f(t)=1-t+t^2\). The sum in \(i=1,\ldots,n-1\) is at least
\[
 \frac1n\int_0^1\frac{e^{-\sigma^2 n^2 f(t)/2}}{f(t)}\,dt
       -\frac3{n^2}
\]
by total variation at most \(8/3\) for the integrand extended by zero at both ends, applying a Riemann sum with zero left endpoint value. The integrals decrease with \(n\) after including \(1/n\), so integrate in \(n\) starting at \(N+1\). For fixed \(t\), the integral in \(dn/n\) of the exponential is
\[
 \log(1/\sigma)-\log(N+1)+(\log2-\gamma_E-\log f(t))/2+o(1),
\]
uniformly since \(3/4\le f\le1\). This follows by substituting the exponent and integrating by parts with the logarithm, using \(\Gamma'(1)=-\gamma_E\).

Now \(6\int_0^1dt/f(t)=B_0\), and the \(1/f\)-weighted mean of \(-\log f\) is at least \(1/6\) since \(-\log f\ge1-f\), and \(1-f\) and \(1/f\) are positively correlated. With bounds listed below this proves
\[
\begin{split}
 \mathcal C
 &>36.45-6.517(6.216-.0565-1/12)+6.388\cdot .176\\
 &\hspace{2em}-18\cdot.9/256-12\cdot.9\cdot 2.35/(.84\cdot256)>-2.21 .
\end{split}
\]

Run **python3 work/1970-6/experiments/18-critical.py** without optimization. It uses the outward integer interval class of 16-diagonal in units \(10^{-36}\). The input \(\pi\) interval follows by 30 terms in Machin's arctangent identity. Use \(.69314<\log2<.694\) by the positive atanh series at \(1/3\) through degree 15 and a geometric tail. Then \(\gamma_E<.58\) by \(H_{256}-8\log2\) with harmonic number \(H_{256}\). Summing the weighted upper bounds on \(c_m\) through 599, dropping the remaining negative terms, gives \(\bar c<-.176\). In (12) discard the helpful \(c_b<0\) term. Further checks are
\[
 B_*<6.517,\quad \lambda_a^2 C_a>6.388,\quad
 C_*'<.9,\quad l>.84,\quad \log(257C)<6.216 .
\]
For the last use a positive partial sum of the exponential. The bound (5) uses the arctangent series through degree 65 from above.

In the partial sum use the two axis choices \(n,-n\) and the two interior choices \((n,j,0),(j,n,0)\) for \(1\le j<n\), multiplying by three for cyclic permutations. The common sign in (13) may be dropped throughout provided the factor \((-1)^n\) on the axis term is dropped too. The phase generator is \((\tan^2\phi-1+2i\tan\phi)l^2\). The integer lower sum is \(36454281513802112995431596686529755674\) in grid units. This finishes (4).

By (2), (4), (5), and 18-resonance the endpoint admits a smooth negative harmonic test at every sufficiently small positive frequency. A single such smooth test gives negativity also at neighboring phases by continuity of the input form. By [18-index](../proofs/18-index.md) and the compact temporal cutoff this implies conjugate times with bounded gaps. Subject to the strict symmetric hypothesis in 18-phase, the first transition must occur at a strictly smaller phase, with a constrained null vector at positive frequency. None of this determines the first transition value.

