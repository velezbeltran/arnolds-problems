# [1970-6](../../../catalog/1970/1970-6.json) · Second order at the boundary with two tied leaders

29 December 2026. **Candidate proof with a finite integer check.** Take the triangular torus and the notation of [18-hex](18-hex.md) and [17-radial](17-radial.md). Set
\[
 H=2\cos s\cos t+h\cos2s-k\sin2s,\quad h\ge3/5,\quad k\ge0,\quad
 h^2+k^2<1,\quad d=\sqrt3/2,\quad l=\sqrt{1-k^2},\quad\kappa=dl,\quad
 V=4\pi^2/d .
\]
The physical coordinates are \(2s,t/d\). We use area **mean** in all pairings, conjugate linear in the first entry, and \(L=-H_y\partial_x+H_x\partial_y\). Put \(u=h/l,\ \delta=\arctan(u/\sqrt3)\),
\[
 S_\mp=\pi^2/8\mp\delta/2,\quad
 M=4\kappa\pi^2(1/S_-+1/S_+),\quad
 N=4\kappa\pi^2(1/S_- - 1/S_+)-8\pi^2 h,\quad
 K=-16\pi^2 k/\sqrt3,\quad R_0=64l^2/\kappa .
\]
**Claim.** If
\[
                       N^2/M^2+K^2/(MR_0)=1,                     \tag{1}
\]
there are negative smooth harmonic tests at every sufficiently small positive frequency. Thus the strict upper side of (6) in [18-hex-low](18-hex-low.md) extends across equality by openness at fixed frequency. This is not a classification on the lower side of (1), where negativity may still occur at finite frequencies. The argument permits a secondary degenerate level. Main points requiring review are the second-order row constants, the treatment of the other levels, and the tail loss in the finite check.

## Set-up

Use \(a=-N/M,\ r=-K/R_0,\ Z=2as+2it+(2r/d)\log|\cos s|\) with \(t\) centered in the positive and negative disks as in 17-radial. Thus \(p=LZ\) is in the first shell and
\[
 B=\Re\langle p,iZ\rangle=(-16\pi^2 h a+2Kr)/V .
\]
All primitives of \(p\) differing by orbit constants give the same pairing. Take
\[
 g_+=VS_-/(4\kappa),\quad g_-=VS_+/(4\kappa),\quad g_b=V\kappa/16,
 \qquad d_0=(\pi(a+1),\pi(a-1),2lr)^t,\quad
 \lambda=\operatorname{diag}(g_+,g_-,g_b)^{-1} d_0 .
\]
Then \(B+\lambda^*d_0=0\) by (1). Below \(G\) denotes the inverse of the positive Laplacian on all nonconstant modes, zero on constants.

The principal critical graph bounds the two disks and has four directed edges \(j=1,2,3,4\) as in 18-hex. In order they are the right vertical, lower curved, left vertical and upper curved arcs. In each open edge use the time parameter \(\tau\) with its two asymptotic physical distances to the vertices given by \(C_j e^{-\kappa|\tau|}(1+O(e^{-\kappa|\tau|}))\). Write \(D=\sqrt{l^2-h^2}\). The constants alternate between
\[
 C_v=2l/d,\qquad C_c=2l^2\sqrt{4+h^2/\kappa^2}/D,\qquad
 C=\sqrt{C_v C_c}.
\]
Indeed on the two vertical arcs, using \(s=\pi/2\) for both, \(w=\sqrt{(1-k)/(1+k)}\),
\[
 t_1=-2\arctan(w\tanh(\kappa\tau/2)),\qquad
 t_3=\pi+2\arctan(w^{-1}\tanh(\kappa\tau/2)).
\]
On edge 4, \(t=\theta(s)=\arccos(-h\cos s+k\sin s)\) and
\(\tan s=(D\sinh(\kappa\tau)-hk)/l^2\). Edge 2 uses its reflection and reversed time. Direct differentiation gives these formulas and the physical distance constants. The radial mode \(-2\sin s\sin t\) has initial value \(2l\sigma_j\), \(\sigma_j=(-1)^j\), on each edge and opposite final value.

Set \(T_0=\pi/4,\ T=\pi/2\). Let \(I_j\) integrate along edge \(j\) between times \(\pm T/\omega\) with weight \(e^{i\omega\tau}\). Our three rows \({\cal T}=(A_+,A_-,b)^t\) are
\[
 A_\pm^c=\tfrac14\sum_j(\pm i)^j I_j,\qquad
 b=i\omega\sum_j\sigma_j I_j/8 .
\]
Here the superscript \(c\) is a critical-edge surrogate. Use for \(A_\pm\) the **actual** full weighted integral on the first resonance of period \(2\pi/\omega\) on the positive and negative sides respectively, with zero time at edge 4's section, divided by four. Indeed the edge lists are \(4,1,2,3\) and \(4,3,2,1\). The first-weight phases there are \((\pm i)^j\) up to exponentially small errors.

For clarity, at an orbit of order \(n\) the linearized hyperbola scale is
\[
 q_n=C\exp(-\kappa nT_0/\omega)(1+O(\exp(-\kappa nT_0/(2\omega)))) .
\]
In local product coordinates with unit physical tangent rays, \(q_n\) is the square root of the absolute coordinate product. The time between sections of consecutive edges is \(\kappa^{-1}\log(C_v C_c/q_n^2)+O(\sqrt{q_n})\) by cutting the passages at \(\sqrt{q_n}\) as in (6) of [18-critical](18-critical.md). All corners have the same absolute energy-to-product factor, since the two saddles are related by reflection and the four quadrants have a common factor at each. The derivative of the period in log energy tends to \(-4/\kappa\) by the Morse-chart calculation (1) of 18-hex-low, so these orbits exist uniquely on either side near the graph. In contrast to the sections, the central turns can have order-one time offsets. They are the **same** on the two sides for a given incoming edge up to exponentially small errors, since the half delay uses that edge's own \(C_j\).

On fixed smooth tests \(A_\pm-A_\pm^c\) are exponentially small, by opposite constant cancellation at each vertex, as in 18-critical (3). We obtain
\[
 {\cal T}p=d_0+\omega d_1+O(\omega^2),\qquad
 d_1=\left(\frac\pi\kappa\left(\operatorname{atanh}u+\frac r d\arcsin k\right),
 \frac\pi\kappa\left(\operatorname{atanh}u-\frac r d\arcsin k\right),
 2\arcsin k\right)^t .                                            \tag{2}
\]
Here are details. In \(b\) the endpoint steps give \(2lr\) exactly and the unweighted integrals of the radial remainder are zero, by the primitives in 17-radial and equal end delays. The sign-weighted translation displacements give \(2\arcsin k\) after multiplication by \(i/8\). For \(A_\pm^c\), translations give \(\pi(a\pm1)\) by the opposing displacement differences. Radial steps cancel. At first order, time moments of \(L(2as)\) agree on both curved arcs by reflection and reversal, as do those of the radial mode. The vertical translations in \(t\) give no first moment because the derivatives are even. On the vertical pair the radial-mode difference is
\[
 -\tfrac2d\partial_\tau\log\left(
 \frac{\cosh(\kappa\tau)-k}{\cosh(\kappa\tau)+k}\right),
\]
so its first moment is \(-4\pi\arcsin k/(d\kappa)\) by integration by parts, then differentiating the log integral in \(k\) at fixed \(\kappa\). Finally
\(\int_4 \tau\,dt=-\pi\operatorname{atanh}(u)/\kappa\).
Indeed with \(x=\kappa\tau,\ y=h/D\), \(\cot t=(k\sinh x-y)/(l\cosh x)\). The derivative in \(y\) of \(\int x\,dt\) is minus the integral of \(l\cosh x/(l^2\cosh^2 x+(k\sinh x-y)^2)\), equal to \(-\pi/\sqrt{1+y^2}\). The integral vanishes at \(y=0\). All moments of the differences after step cancellation converge exponentially.

## Row energies

Let \(q={\cal T}^*\lambda,\ q_0\) its distributional limit, \(B_0=V/(2\pi)\). Define
\[
 P=\frac{\pi(\lambda_+-\lambda_-)}{2\kappa},\quad
 Q=\frac{\pi(\lambda_++\lambda_-)}{2\kappa},\quad R=\lambda_b,\quad
 H_a=B_0(P^2+Q^2)/2,\quad H_b=B_0 R^2/2.
\]
I claim
\[
 \begin{split}
 {\cal T}Gq&=d_0/\omega+O(1),\\
 \langle q,Gq\rangle&=\lambda^* d_0/\omega+\mathcal C+o(1),\\
 \mathcal C&=\lim_{\sigma\downarrow0}\left[
  \sum_{\xi\ne0}\frac{e^{-\sigma^2|\xi|^2/2}|\widehat q_0(\xi)|^2}{|\xi|^2}
     -(H_a+H_b)\log(C/\sigma)\right]-H_a\bar c-H_b c_b .            \tag{3}
 \end{split}
\]
The constants are as in [20-potential](20-potential.md), with \(c_b=(\gamma-\log2)/2\) and \(\bar c\) the average of \(c_m\) with weights \(1/m^2\) on positive odd integers. Both are negative. For \(\bar c\) the sum through \(m=127\) is already negative, using \(c_1=(\gamma+3\log2)/2-1,\ c_{m+2}=c_m-1/m-1/(m+2)\). The estimates \(0.57<\gamma<0.58\) follow for instance from the hundredth harmonic sum and integral comparison with trapezoidal error.

To see (3), use the local kernel comparison of 20-potential, including its one-dimensional Gaussian integral. We specify the changes needed for the new geometry. Each vertex has two antipodal turns for each of \(A_\pm\), the linearized turns on the two sides of a common incoming ray being
\[
 q_1(\mathbf a e^{-x}+\mathbf b e^x),\qquad
 q_1(\mathbf a e^{-x}-\mathbf b e^x),\quad
 |\mathbf a|=|\mathbf b|=1,\quad \mathbf a\cdot\mathbf b=\cos(\pi/2+\delta)
\]
and their negatives. Set \(\epsilon=\omega/\kappa\). Apart from unit phases the weights are \(e^{i\epsilon x}dx/(4\kappa)\) and their negatives. The mixed model logarithms between the two angular orders cancel upon summing over the two vertices. Indeed at an incoming edge of index \(j\) the product of the conjugated first and second phases is \((-1)^j\), including the common phase shift up to exponentially small errors. Indices at the other vertex have the other parity, and the configurations agree up to a plane isometry. The same cancellation applies to the limiting straight-ray models with Gaussian smoothing. The radial model is even under central inversion, thus has zero mixed pairing with each angular model separately.

For either angular order the two log kernels of 20-potential have integrals \(\pi^2/2\) and \(\mp\pi\delta\), using the odd cosine series at angle \(\pi/2\pm\delta\). The \(1/\omega\) coefficient at both vertices together is therefore
\[
 \frac{4B_0}{16\kappa}\left(2T_0\pi^2/2\mp\pi\delta\sin(2T_0)\right)=g_\pm .
\]
The angular masses in orders \(m,-m\) on the limiting rays have squared sum \(16/(16\kappa^2)\) per vertex at odd \(m\), since \(\cos(2T_0)=0\). Consequently the same finite-part comparison gives subtraction \(H_a(\log(C/\sigma)+\bar c)\) for the combined angular charge. For the radial model each vertex has total limiting mass \(\pm1/2\), with log-density up to sign \(\epsilon\cos(\epsilon x)dx/2\), where \(x=T/\epsilon-\kappa|\tau|\) runs from zero outward. In log radius the two pairs of rays have shifts \(\log(C_j/C)=\pm\frac12\log(C_v/C_c)\). These shifts make no constant change in the comparison. Indeed for the circular mean at \(y=\log(r/(C e^{-T/\epsilon}))\) the real part of the accumulated mass from zero radius is, up to sign, the average of \(\frac12\sin(\epsilon(y-\log(C_j/C)))\) with argument truncated below at zero. Except for a bounded inner interval this equals the unshifted value times \(1+O(\epsilon^2)\), and on that interval all masses are \(O(\epsilon)\). The imaginary part is uniformly \(O(\epsilon)\) since on the common interval the incoming and outgoing densities have conjugate unshifted phases and shifting them changes either by \(O(\epsilon^2)\), integrated over length \(O(1/\epsilon)\). The unmatched inner lengths are bounded. Thus its squared contribution to the integrated energy vanishes. Integration of squared mass against \(dy\) gives the \(1/\omega\) coefficient \(B_0\kappa(\pi/4)/2=g_b\) and the subtraction in (3). The other part of the local logarithm costs \(O(\epsilon)\) by its integrable difference kernel.

The estimates justifying the replacements in 20-potential apply also to these curves. In each local chart regular ray positions after exponential parametrization differ from the tangent-plane ones by \(O(r^2)\) in physical radius \(r\), with rescaled derivative error \(O(r)\). The ray densities have the same relative errors and the paired time errors at the turns are exponentially small. Thus on each dyadic annulus the paired mass error of an angular row is \(O(r+\omega\sqrt{q_1})\), and the radial densities are \(O(\omega)\) with opposite-ray discrepancy \(O(\omega r)\). The finitely many angles stay separated. The near and far log estimates of that note use precisely these bounds and a uniform arc-length bound after scaling. This proves (3), including the first line by polarization. All charge rows annihilate constants by full-period integration or the alternating sum.

## Realizing the variational bound

Let \(f\) be any fixed smooth trigonometric polynomial and let \(b_f=Lf\). I claim it suffices to have
\[
 \mathcal C-2\Re\lambda^*d_1+
 2\Re\langle b_f,Gq_0+iZ\rangle
       +\langle b_f,Gb_f\rangle-\|b_f\|_2^2>0 .                 \tag{4}
\]
The use of \(b_f\) permits a lower estimate without computing any orbit averages of Green potentials.

Put \(U=G(q+b_f)\) and start with the output \(p-\omega U\). First we make corrections of \(H^1\) norm \(o(\omega)\) to satisfy all resonances in a fixed small principal collar. Here are the details paralleling 18-critical (9)–(11). By (2)–(3) all three row values on this output are \(O(\omega)\). The local Green bounds of 18-critical apply to each angular row and the radial row with \(q_1,q_2\) replacing the two length scales. Namely the angular potentials are bounded with bounded scaled annular Hölder seminorms, and their variation at \(r'\ll q_1\) from their vertex values is \(O(r'/q_1)\), also in scaled seminorm. The radial potential has the same bounded seminorms, bounded odd parts \(O((r')^\gamma)\) for some \(0<\gamma<1/2\), grows at most logarithmically, and its difference from the vertex value is at most \(O(\omega(1+|\log(r'/q_2)|)^2)\) above \(q_2\). Below any fixed multiple of \(q_2\) its variation and gradient norm in \(L^2\) are \(O(\omega)\). These are the same dyadic bounds because paired masses, scaled densities and relative position errors have the estimates above. The radial vertex values are opposite up to \(O(1)\) by the two equal absolute leading masses. The potentials are bounded in \(L^4\) and converge in \(H^1\) on regions a fixed distance from the principal graph by smooth kernel evaluation there.

Make the output \(y\) constant at its vertex values inside \(M_0 q_2\), with cutoff to \(2M_0 q_2\), for sufficiently large fixed \(M_0\). This costs \(O(\omega^2)\) in gradient norm. The critical surrogate values \(A_\pm^c y=O(\omega)\) follow exactly as in 18-critical (9), by subtracting the same reference value at radius \(q_1\) on opposite passages and summing scaled Hölder differences. Below that radius use the inner angular bound and the radial odd-part estimate at paired radii. Here the opposite edges have the same \(C_j\), as required for that cancellation.

Define the four regularized edge moments
\[
 D_j(y)=I_j(y)+
 (e^{-iT} y_{\rm start}-e^{iT} y_{\rm end})/(i\omega).
\]
The additional term is independent of the edge since \(T=\pi/2\). Thus both angular projections remain \(O(\omega)\), and the alternating and common projections are \(O(1)\). For the common projection, the vertex sum is \(O(\omega)\), controlling the additional term. In the raw integrals only the radial potential and the endpoint values of \(p\) could give larger growth. The opposite vertex leading radial profiles cancel when summed. More explicitly the circular logarithmic means in the two disks from the radial model are negatives of one another, with bounded errors by the regular part of the kernel and the \(O(\omega r')\) density errors. Their angular oscillations are bounded by the scaled seminorms. At equal time on the corresponding half-edges the radii differ by bounded ratios, hence these estimates still hold by the bounded variation per dyadic scale. The endpoint steps of \(p\) also have opposite signs. This proves the common bound.

Set all six moments \(A_\pm y,D_j(y)\) to zero. Use two radial bumps of amplitude \(\omega\) supported in the variable \((\omega/\kappa)\log(C/r')\) strictly between \(T_0,T\), independently at the two vertices. Their limits on the common and alternating projections of \(D\) are independent by the nonzero sine and cosine integrals of a common nonnegative shape. They have exponentially small effect on either angular projection by pairing. In addition use outgoing-ray bumps of amplitude \(\omega^2\) with the two patterns \((\mp i)^j\) and each of two support intervals, one strictly in \((0,T_0)\) and one strictly in \((T_0,T)\). The corresponding angular projections divided by \(\omega\) see both intervals in \(D\), and just the first on the actual first resonances, with nonzero limiting factors \(\int e^{-ix}\chi(x)\,dx\). Thus the limiting matrix, after dividing the four angular equations by \(\omega\), is invertible. These changes with bounded coefficients cost \(O(\omega^{3/2})\) in \(H^1\).

For every remaining principal resonance, the step contribution is exactly the sum with section phases of \((y_{\rm start}-y_{\rm end})/(i\omega)\) by telescoping, which is the step contribution in \(D_j\). The rest of each moment differs from the corresponding critical contribution by \(O(\omega^2(q_n/q_2)^\gamma)\) by the comparison in 18-critical (11). Namely the output is constant on the turns, the relative displacement and relative density errors are \(O((q_n/r')^2)\), and the step-subtracted scaled Hölder norm up to \(q_2 e^{c_0/\omega}\) is \(O(\omega^2(1+\log(r'/q_2))^2)\) for small fixed \(c_0>0\). Beyond there the norm is bounded. The geometric sum yields the stated estimate including the bounded offsets of the critical endpoint radii. Correct each residual on a single scaled turn by a bump of bounded gradient norm and time mass bounded below as there, without any character projection. The supports meet no other resonance or edge. The total extra cost in \(H^1\) norm is \(O(\omega^2)\).

### Away from the principal graph

We now have \(y=p-\omega F\), with \(F-U=o_{H^1}(1)\), and all required zeros near the principal graph. Inside a slightly smaller principal collar the nonzero-frequency density lemma of [18-resonance](18-resonance.md) applies locally. Its proof uses only the Morse ends and regular annuli there. Formally multiply by a smooth invariant cutoff supported there before applying the annihilator argument. The distribution multiplied by that cutoff still annihilates the transport operator and the proof is unchanged. The multiplier form is continuous on admissible outputs there by the two-sided absolute pole estimate of 18-hex-low (2). With \(\Pi\) the orbit-average projection, its second-order expansion on that collar is the integral of
\[
 |\nabla y|^2-|y|^2+\omega\Re(\bar p\,iZ)
   -\omega^2\left(2\Re(\bar F\, iZ)+|Z|^2-|\Pi(F+iZ)|^2\right)
                                                               \tag{5}
\]
up to \(o(\omega^2)\), by 18-critical (2) retaining the constant mode and using the zero-average primitive \(Z-\Pi Z\). The uniform \(L^4\) bound on \(F\) suffices. We may integrate over a union of whole orbits bounded by fixed regular sections in energy.

For the rest, including any secondary singularities, approximate \(U+iZ\) to arbitrary fixed accuracy in \(H^1\) away from the principal graph by a smooth invariant plus a smooth \(L\)-derivative. It suffices to approximate the limiting function since \(U\) converges there, first extending after multiplication by a cutoff depending on \(H\). The density argument of 18-hex applies: the annihilator vanishes in every regular annulus by averaging and the invariant tests, on every incident edge by the scale argument there, and on points by zero capacity. At a secondary double critical point the equation is locally \(x^2=\pm y^3\) by the nonzero second \(t\)-derivative and the double stationary root in \(s\) described in 18-hex. Thus the same thin-band edge test applies.

Choose the approximate exterior output as
\[
              y_{\rm ext}=(L+i\omega)(Z+j+\omega v)
\]
with \(Lj=0\) and \(v\) smooth, using this density to approximate \(U+iZ\) by \(-ij-Lv\). Blend outputs on a fixed regular overlap by invariant cutoffs. This changes \(F\) by arbitrarily small fixed \(H^1\) error supported away from the principal graph. On the overlap use the same expansion as inside. There are no other resonances there for small \(\omega\). On the exterior the index has (5) directly by expanding the displayed smooth input, using \(LZ=p\) and integrating by parts on whole orbits. In fact \(F=-iZ-ij-Lv+O(\omega)\) there, giving \(\Pi(F+iZ)=-ij+O(\omega)\). Smooth input approximation on the inner collar followed by the same blending suffices for a negative test, since the error tends to zero in \(H^1\) for fixed \(\omega\) and the form there is continuous. No conclusion about spectral poles in the secondary region is needed.

After combining the regions, the index is therefore
\[
 \omega B+\omega^2\left(\|\nabla F\|^2-
        \|(1-\Pi)(F+iZ)\|^2\right)+o(\omega^2).
\]
Bound the squared norm from below by \(2\Re\langle b_f,F+iZ\rangle-\|b_f\|^2\), valid since \(b_f=Lf\). The exact angular and regularized edge constraints give \(\langle q,F\rangle=\lambda^*(d_0/\omega+d_1)+O(\omega)\), since the alternating row is unchanged by regularization. Completing the gradient square about \(U\) leaves only \(\|\nabla(F-U)\|^2\), arbitrarily small in limsup, and the term
\[
 2\Re\lambda^*(d_0/\omega+d_1)
 -\langle q+b_f,G(q+b_f)\rangle-2\Re\langle b_f,iZ\rangle+\|b_f\|^2 .
\]
The leading coefficient cancels by (1). This proves sufficiency of (4).

## Fourier bounds for the finite check

Write the frequencies as \((m,n)\) acting by \(e^{i(ms+nt)}\), \(m+n\) even, with \(v_{mn}=(m^2+3n^2)/4\). In this section \(x=s-\pi/2\), \(\theta(x)=\arccos(k\cos x+h\sin x)\), and \(\theta_*=\arccos k\). For \(n>0\), define
\[
 s_n=\sin(n\theta_*),\qquad
 g_{nm}=\frac1\pi\operatorname{PV}\int_{-\pi/2}^{\pi/2}
      e^{imx}\frac{l\sin(n\theta(x))}{\sin x\sin\theta(x)}\,dx .
\]
Then
\[
 \overline{\widehat q_0(m,\pm n)}
       =i^{m+1}\left(P s_n\mp(Q g_{nm}+R s_n)\right),\qquad
 \widehat q_0(m,0)=0 .                                           \tag{6}
\]
Indeed the vertical difference of integrals is \(i^m d^{-1}\operatorname{PV}\int_{-\pi}^\pi e^{int}dt/(\cos t-k)=2\pi i^m s_n/\kappa\) by the cosine recurrence and zero constant principal value. The curved difference uses \(\dot s=d\cos s\sin t\) and the two opposite branches. On continuing past \(\pi/2\) use the identified coordinates \((s-\pi,t-\pi)\), so \(\cos s=-\sin x\) accounts for the sign. The radial limit is half the difference of the two vertex evaluations. Equal-radius principal values apply since opposite edges have matching delays. If \(U_{n-1}\) is the Chebyshev polynomial of the second kind and
\[
 U_{n-1}(k\cos x+h\sin x)=\sum_j u_j e^{ijx},
\]
then \(g_{nm}=i l\sum_j\operatorname{sgn}(m+j)u_j\) by the odd-frequency sine integral. In particular \(g_{nm}=i\operatorname{sgn}(m)s_n\) for \(|m|\ge n\).

Put \(S=P^2+Q^2+R^2,\ M_0=128\) in the remaining formulas. For each \(1\le n\le M_0\) the limiting contribution from both signs to the Gaussian sum is at least
\[
 \sum_{\substack{|m|< n\\m+n\ {\rm even}}}
 \frac{8(P^2s_n^2+|Qg_{nm}+R s_n|^2)}{m^2+3n^2}
       +2 S s_n^2\left(\frac{2\pi}{3dn}+\frac1{n^2}\right).       \tag{7}
\]
The last term is the trapezoid bound on both tails with step 2, since \(4/(m^2+3n^2)\) is convex on \(m\ge n\).

### Tail loss

The following explicit bound uses \(h^2+k^2\le .87^2,\ k\le.45\), as checked below. For each \(n>M_0\), take an integer \(j\) of parity opposite to \(n\), within 1 of \(un\). Replace the numerator of the principal-value integral by \(\sin(n\theta_*-jx)\). Its new coefficients \(\widetilde g\) are \(i\operatorname{sgn}(m)s_n\) on \(|m|>j\) and \(-\cos(n\theta_*)\) inside. Write \(W_m=4e^{-\sigma^2(m^2+3n^2)/8}/(m^2+3n^2)\).

For the cost of this replacement use the tangent bound on the square at \(Q\widetilde g+R s_n\). The Fourier sum \(\sum_m W_m\widetilde g_{nm}e^{imx}\) has modulus at most
\[
             \min(3.71/n,\ 8/(3n^2|\sin x|)).
\]
Indeed sum the absolute weights by monotonicity and the integral on the line, or sum by parts with phase step \(2x\). The total variation is at most \(4W_0\) from the monotone weights and the two unit jumps. The same estimates hold for the constant sequence \(s_n\). The difference of the principal-value numerators is bounded by
\[
                     2.8|x|+\min(.9 n x^2,2).
\]
Indeed \(|\theta'|\le .87\), \(|\theta''|\le .87/\sqrt{1-.87^2}<1.8\) by differentiation, and \(|l/\sin\theta-1|\le1.8|x|\). Also \(\theta'(0)=-u\). Consequently the total loss is at most
\[
 E_1=\frac8\pi(Q^2+QR)
 \left[\frac{2.8(3.71+\frac83(2.01+4.9))}{M_0}
           +\frac{8\cdot5.5}{3\sqrt{M_0}}\right].                \tag{8}
\]
Here \(Q,R\ge0\). To verify constants integrate only over \(0<x<\pi/2\) and restore both directions and signs. For the term linear in \(x\), below \(1/n\) use \(x/\sin x\le 1+1/n^2\), above it use \(\int_{1/n}^{\pi/2}x/\sin^2 x\,dx\le 1.001+\log n\). For the other term split at \(a=\sqrt{2/(.9n)}\), use \(x^2/\sin^2 x\le1.01\) below and \(\cot a\le1/a\) above. The resulting integral against \(\sin^{-2}x\) is at most \(2.75\sqrt n\). Sum by integrals using \(\log M_0<4.9\).

For the resulting model the sum for each \(n\) is
\[
  S(1-\cos(2n\theta_*))\sum_m W_m+
    2(Q^2\cos(2n\theta_*)-QR\sin(2n\theta_*))\sum_{|m|<j} W_m .
\]
Replace the sums by integrals on \([0,\infty)\) and \([0,un]\) respectively. The first error is at most \(W_0\), the second at most \(2W_0\). For the first use monotonicity, counting both signs with spacing two. For the second the intervals of length two centered at the chosen lattice points cover \((-j,j)\), giving error \(W_0\) by half the total variation, then shift the endpoint by at most one. Both integrals decrease with \(n\), by rescaling, and are at most \(\pi/(dn)\). Geometric summation followed by Abel summation bounds all oscillatory sums. The combined loss is at most
\[
 E_2=\frac{8S/3+16(Q^2+QR)/3+
                \pi(S+2(Q^2+QR))/(dl)}{M_0}.                     \tag{9}
\]
Finally the nonoscillatory integral sum equals
\[
 \frac{\pi S}{d}\sum_{n>M_0}\operatorname{erfc}(\sqrt{3/8}\,\sigma n)/n
 =\frac{\pi S}d\left(\log(1/\sigma)+\gamma/2
       -\tfrac12\log(3/2)-\sum_{n=1}^{M_0}1/n\right)+o(1).
\]
For the first identity differentiate the integral in \(\sigma\) and use its limit zero at infinity. For the second write erfc as an integral of the half Gaussian and use the harmonic series asymptotic inside. The log moment of density \(2e^{-x^2}/\sqrt\pi\) on the positive line is \(-\gamma/2-\log 2\) by differentiating the gamma integral. The contribution below the first positive summation interval tends to zero by integrability of the logarithm. Since \(\pi S/d=H_a+H_b\), (7) summed over \(n\le M_0\), minus \(E_1+E_2\), plus
\[
   \frac{\pi S}d\left(.57/2
       -\tfrac12\log(3/2)-\sum_{n=1}^{M_0}1/n-\log C\right)
\]
is a lower bound on \(\mathcal C\), by (3).

## Certificate for (4)

The check is [18-tied.cpp](../experiments/18-tied.cpp). Compile as indicated in the file with assertions enabled. The test uses no external data, numerical integration or floating-point evaluations of the formulas. The input witnesses were initially found by floating-point least squares and then rounded, with only their listed integer coefficients used here. The output of my run is 2149 final intervals including those discarded for \(h<.6\). The smallest positive margin in the fixed-point lower bound including discards is \(4056176/10^{10}\). This is a sign check only, not an estimate of the minimum.

Here are details for checking coverage and reproducing the arithmetic.

1. Set \(s_0=\pi^2/8,\ b=\delta/2,\ j=(s_0^2-b^2)/(2s_0)\). Then (1) reads
\[
 (2uj/d-b/s_0)^2+\pi^2 j k^2/(3l^2)=1,\qquad
 a=2uj/d-b/s_0,\qquad r=\pi^2 k/(8l).
\]
Since \(u\ge.6\) and \(u<1\), one has \(j>.58\), \(a>.58\) and hence \(k<.52\) on (1). Indeed \(b\le\pi/12,\ |j'|<.062\), so \(a'>.93\) there. The left side is strictly increasing in \(u\) for \(k\le .52\) and in \(k\) for \(k>0\). Substitution at \((u,k)=(.6,.45)\) and \((.864,0)\) gives values greater than one, so \(k<.45\), \(u<.864\). These comparisons can also be made by the series in the checker. The checker encloses the root between endpoints by bisection and verifies the two bracket signs directly on each interval. A larger trial interval where the \(.87\) bound on the amplitude is uncertain is subdivided.
2. In the checker each complex Fourier coefficient \(y_{mn}\) of a witness is a pair of listed integers divided by \(10^4\). The actual \(f\) in (4) has coefficients \(-y_{mn}\). Then \(b_f\) is computed by summing \(d(jn-qm)H_{jq} y_{mn}/2\) at \((m+j,n+q)\). The only factors \(H_{jq}\) are \(1/2\) at \((\pm1,\pm1)\) and \((h\pm ik)/2\) at \((\pm2,0)\). The pairing with \(iZ\) uses \(\langle b_f,iZ\rangle=\langle y,ip\rangle\) by integration on the disks. Formula (6) supplies the other pairing. Witness radii are at most eight, so the convolution needs only radii at most nine.
3. Intervals use unit \(10^{-10}\), products promoted to signed 128-bit integers, with outward padding for integer divisions. The pi enclosure follows for instance from Machin's identity. The atan and atanh series on the half argument through degree 99 have tail below one unit since its absolute value is at most .59. Square roots use integer bisection. The inner Chebyshev computation instead rounds each coefficient of the two-step recurrence at the midpoint. At each step the residual on the unit circle has magnitude at most \(2(n+1)10^{-10}\) by rounding the two real components. Since the recurrence propagates an additive error by \(U_j\) of absolute value at most \(1/\sqrt{1-.87^2}\), the total sup error at order \(n-1\) is bounded by \(10 n^2\,10^{-10}\). Midpoint variation adds at most \((5n+8)\) times the sum of parameter deviations in \(h,k\), by differentiating the sine formula for \(U_{n-1}\). To evaluate \(s_n\) use this uniform bound at \(x=0\), and for a signed coefficient sum use \(\sqrt n\) times the uniform bound by Parseval. The remaining operations are ordinary interval evaluations of the displayed formulas.

The first unresolved issue for classification after this test is the strict lower side of (1), including possible negative tests away from zero frequency.

