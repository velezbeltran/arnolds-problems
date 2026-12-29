# [1970-6](../../../catalog/1970/1970-6.json) · The rectangular transition of the shear variational equation

29 December 2026. **Candidate proof.** Consider the printed shear with the sign convention \(X=(U,0), U=\cos y\), on the flat rectangle of periods \(2\pi/k,2\pi\), with normalized area. Write \(\xi\) for the linearized Eulerian velocity and \(J\) for the material Jacobi field vanishing initially with prescribed initial velocity derivative. The operator norms below are \(H^s\to L^2\), \(s\ge0\), with mean-zero input imposed only for \(\xi\). Use the conventions of [Appendix M](../paper.tex) and [16-ballistic](16-ballistic.md), including \(R_s(T)=T^{3/2-s},\sqrt{\log T},1\) below, at and above \(s=3/2\).

### Near-square limit

Let \(T\to\infty,\ k\to1\), with
\[
  k(k^{-2}-1)T\longrightarrow\beta\in\mathbb R.
\]
Put \(E_\beta(r)=e^{\beta r}\), \(w(r)=1-r\), \(0<r<1\), and \(\lambda_j=\sqrt{1+j^2}(2+j^2)^{-s/2}\). Below \(s=3/2\) put
\[
 (\mathcal V_{s,\beta}a)(r)=w(r)\int_0^r e^{\beta(r-y)}y^{1-s}a(y)\,dy
\]
on \(L^2(0,1)\).

Then
\[
\lim\left(\frac{\|J(T)\|}{T^{3/2}R_s(T)},\frac{\|\xi(T)\|}{R_s(T)}\right)=
\begin{cases}
(2\|\mathcal V_{s,\beta}\|,\sqrt{2}\|E_\beta(1-y)y^{1-s}\|_{L^2_y})&s<3/2,\\
(2\|w E_\beta\|_2,\sqrt 2 e^\beta)&s=3/2,\\
(\sqrt2\|\lambda\|_{\ell^2}\|w E_\beta\|_2,\max(2^{-s/2},\|\lambda\|_{\ell^2}e^\beta))&s>3/2 .
\end{cases}
\]
In the last line the extra minimum size of the second constant is realized by horizontal means depending on \(y\). For a fixed smooth input specified by its vorticity Fourier coefficients on the common index lattice and mean velocity, the leading displacement is
\[
 -2\operatorname{Re}\left[
 \frac{i}{k}\,e^{ikx} c(v)\, T^2 U'(y)
 \int_0^1 (1-r)e^{\beta r+ikTU(y)r}dr\right]e_x
 +o_{L^2}(T^{3/2}),
\]
with \(c(v)=\sum_j(-i)^{|j|}\sigma_j\) from the initial vorticity at horizontal index one. At all ratios \(k>0\), the second variation is nonnegative by the constant pressure and flat metric, so there is no conjugate time.

**Scalar feedback.** Work in dimensionless time \(t=k t_{\rm physical}\) in the first positive horizontal mode. Write \(A_j=1-1/(k^2+j^2)\), \(D_j=\sqrt{A_j}\) on either half-line \(j=|n|\ge1\), \(B=DWD\) there with neighbor weights \(1/2\) for \(W\), \(b=De_1/2\). Denote the vorticity at vertical index zero by \(f\), and set \(z_\pm=D\sigma_\pm\) for the two remainders. With \(\delta=k^{-2}-1\) one has
\[
 i f'=\sum_\pm b^* z_\pm,\qquad
 i z_\pm'=Bz_\pm-\delta b f.
\]
Duhamel gives exactly
\[
 f=f_{\rm free}+\delta K_k*f,\qquad
 K_k(t)=2\int_0^t b^*e^{-iuB}b\,du,\quad
 f_{\rm free}=f(0)-i\int_0^t\sum_\pm b^*e^{-iuB}z_\pm(0)\,du,
\]
with Volterra convolution. Uniformly for \(k\) near one, \(\sup_{t\ge0}|K_k(t)|\lesssim1\) and \(\|K_k-1\|_{L^2(0,\infty)}\lesssim1\). Indeed the free half-line resolvent proof of Appendix M works verbatim with \(V_j=1/(j^2+k^2-1)\) because its \(\ell^1\) norm is bounded. The mixed density for \(e_j,b\) near zero is
\[
 p_j(\lambda)=\sin(j\arccos\lambda)/(\pi D_j)+O(|\lambda|).
\]
Consequently the density for \(b,b\) there is \(1/(2\pi)+O(|\lambda|)\), and it is even by alternating signs. On the whole interior the density is uniformly bounded: the edge barrier in Appendix M on either half-line uses \(d_j=\sqrt{k^2+j^2}\), \(V_j\ge1/d_j^2\) and \(d_{j+1}^2+d_{j-1}^2=2d_j^2+2\), unchanged. At the endpoint index \(j=1\) the omitted value is zero, smaller than the positive barrier \(d_0\). The transfer and spectral passage there use only a uniform \(V_j\lesssim j^{-2}\) and \(\inf D_j>0\), also unchanged. Thus after subtracting \(1/(2\pi)\) on \([-1,1]\) the quotient by \(\lambda\) is uniformly \(L^2\) and \(L^1\), giving the claim by Plancherel, evenness and the sine integral.

Put \(S=kT\). In the rescaled variable \(r=t/S\) the convolution kernel is \(\delta S K_k(Sr)\), converging to \(\beta\) in \(L^1(0,1)\) and uniformly bounded. On both \(L^\infty\) and \(L^2\), also with values in the dual of the input Hilbert space, the resolvent of this Volterra equation is uniformly bounded by the factorial series. It converges in operator norm to
\[
 F\mapsto F+\beta\int_0^r e^{\beta(r-u)}F(u)\,du.
\]
For the value at \(r=1\) one may use direct convergence of \(F(1)\) and integrated \(L^2\) convergence of bounded data, by substituting into the convolution equation and using the uniform kernel bound.

**Application to free data.** Identify unit input as
\(\sigma_j(0)=\sqrt{k^2+j^2}(1+k^2+j^2)^{-s/2}a_j\), \(\sum|a_j|^2=1\).
For \(s\le3/2\), Appendix M's step estimate applies uniformly:
\[
 \frac{f_{\rm free}(Sr)}{R_s(T)}
 =\sum_{0<|j|<Tr}(-i)^{|j|}\lambda_j a_j/R_s(T)+o(1)
\]
in dual norm at each fixed \(0<r\le1\) and square-integrated dual norm, with a uniform bound. Indeed the only changes in the proof are the half-line coefficients above, which preserve the same coordinate resolvent approximation, bounded off-zero spectral mass and tridiagonal commutator bounds. The exact factors \(D_j\) still cancel. The new input weights differ relatively by \(O(|k-1|)\), and replacing \(Sr\) by \(Tr\) in the cutoff changes only \(O(1)\) terms of size \(O_r(T^{1-s}/R_s(T))=o(1)\).

For \(s>3/2\) replace the right side by \(c(v)=\sum(-i)^{|j|}\lambda_j a_j\). In fact the integrals defining the free response are bounded per coordinate uniformly in time as in Appendix M. Off the central spectral interval the bound follows by Cauchy–Schwarz on the spectral measure; near zero use the density expansion above and the bounded oscillatory integral of the free half-line proof.
For each fixed coordinate compare directly with the square free evolution at the same rescaled time. From \(D-D^{(1)}=O(T^{-1}j^{-4})\) (superscript one denotes the square) the difference of the two free generators on \((f,z_+,z_-)\) has norm on any datum bounded by \(C T^{-1}\sum_\pm\|z_\pm/j\|_2\), ignoring \(f\). On the square solution the time integral of this is \(O(T^{-1/2})\) through time \(S\) by the edge smoothing estimate of Appendix M. Duhamel into the \(z\)-coordinates costs no growth. Into \(f\), to avoid a growing \(\ell^2\) response, use the uniform coordinate bound and the same estimate with the output generator difference measured in \(\ell^1\), still valid by the \(j^{-4}\) coefficient bound. The initial weight differences for the fixed coordinate also tend to zero. Thus \(f_{\rm free}\) has the claimed coordinate limit by the square result and the dual conclusion follows by \(\ell^2\) summability of \(\lambda\).

Applying the limiting Volterra resolvent therefore changes each cutoff \(\mathbf1_{\{|j|<Tr\}}\) into \(e^{\beta(r-|j|/T)}\mathbf1_{\{|j|<Tr\}}\). At critical regularity one may first replace the cutoff by \(0<|j|<T\) as in Appendix M, then simply multiply by \(E_\beta(r)\). Above criticality the limit is \(E_\beta(r)c(v)\).

**Complement and return.** The extra \(z_\pm\) coming from feedback is uniformly \(O(T^{-1/2}R_s(T))\) in \(\ell^2\) at every \(t\le S\): the map \(g\mapsto\int_0^t e^{iuB}b g(u)\,du\) has \(L^2\to\ell^2\) norm bounded by the uniform spectral density of \(b\). Use \(|\delta|=O(1/T)\) and \(\|f\|_\infty\lesssim R_s(T)\). The corresponding velocity contribution has the same bound. Thus even its material contribution is negligible by the \(T\)-weighted trace estimate, which maps the space-time velocity norm to displacement at cost \(O(T)\) for zero horizontal mean, uniformly for all horizontal frequencies bounded below.

For free complementary evolution the velocity operator is \(O(T^{(1-s)_+})\) uniformly through time \(T\), using unitarity at \(s=1\) and the commutator with vertical frequency at \(s=0\), interpolating as in Appendix M. Indeed on horizontal frequencies \(\ell k\) for \(\ell\ge2\) the lower bound on \(D\) is absolute, the commutator growth in physical time is \(O(\ell k T)\) and the horizontal frequency pays \(\ell k\). Thus for \(s\le3/2\) its velocity and material contributions are negligible. For \(s>3/2\), the material bound improves to \(O(T)\) by edge smoothing and the trace estimate. To see that the complementary velocity norm tends to zero, first truncate to finitely many input frequencies by compactness and unitarity. In each fixed horizontal block the rescaled generator comparison with the square just used works in \(\ell^2\) at time \(\ell k T\), since \(\ell\) is fixed and the full-line edge smoothing estimate holds at \(\ell\ge2\). The square velocity tends to zero on each such input.

The remaining \(k\)-mode velocity is vertical with coefficient \(-if/k\). The unweighted material integral is negligible. Its horizontal displacement divided by \(T^2R_s(T)\) has complex coefficient
\[
 \frac{-iU'}k\int_0^1 e^{iSrU} w(r) f(Sr)/R_s(T)\,dr.
\]
The step-function isometries of Appendix M now give the two compact limiting kernels \(\mathcal V_{s,\beta}\) below the threshold, and the critical and upper limits have range in the span of \(w E_\beta\), up to vanishing errors. Changing variables to \(SU\) and using Plancherel therefore gives the displayed norm constants exactly as on the square, with extra squared factor \(T/(Sk^2)\to1\). The only other possible leading Eulerian norm is the horizontal mean on zero-mean input, equal in operator norm to \(2^{-s/2}\). For smooth fixed data use the upper-regularity computation and the same uniform material operator estimate for the errors, yielding the stated profile.

### Fixed parameters on the unstable side

An unstable Eulerian eigenvalue for a Fourier chain with one negative entry is classical. Compare Dullin, Latushkin, Marangell, Vasudevan and Worthington, [Theorem 2.9, pp. 10–11](https://arxiv.org/pdf/1901.01367#page=10), on the integer lattice and with their time normalization. Here the same scalar equation gives a direct argument on the rectangular lattice including material growth and its rate near threshold.

For any fixed horizontal frequency \(0<q<1\) use the chain above with \(k\) replaced by \(q\), and time \(q t_{\rm physical}\). There is a unique \(r_q>0\) solving
\[
 1=2(q^{-2}-1)\langle b,(B^2+r_q^2)^{-1}b\rangle.
\]
Indeed the density of \(b\) near zero is still \(1/(2\pi)+O_q(|\lambda|)\) by the same Neumann series, so the right side strictly decreases from infinity to zero. Uniformity near \(q=1\) gives \(r_q\sim q^{-2}-1\) as \(q\uparrow1\), by substituting the density (the integral of \(1/(\lambda^2+r^2)\) on the line is \(\pi/r\)).

The exact dimensionless growth exponents with nonzero real part are \(\pm r_q\), each simple. For any such exponent \(p\) one can invert \(p+iB\) in the two halves, leaving the scalar Schur complement
\[
 p-2(q^{-2}-1)\langle b,(p+iB)^{-1}b\rangle
 =p[1-2(q^{-2}-1)\langle b,(p^2+B^2)^{-1}b\rangle].
\]
Evenness gives the equality, and the imaginary part forces \(p^2\) real at a zero. The same inversion applies on initial velocity \(L^2\), equivalent to a vorticity norm with weight \(1/\sqrt{q^2+j^2}\). In fact \(e^{-itB}\) grows at most linearly on that space by the tridiagonal commutator and duality, so either signed Laplace integral gives the inverse off the imaginary axis. Simple poles have rank one and eigenvectors have every polynomial weight by the same commutator induction on higher powers and the Laplace integral applied to the finitely supported \(b\).

For \(0<k<1\) the full physical exponent is
\(\gamma=\max_{q\in k\mathbb N,\ q<1}q r_q\).
Write \(\Pi\) for the sum of the growing spectral projections attaining this maximum, including conjugates in negative frequencies, in velocity variables. Then in operator norm \(H^s\to L^2,\ s\ge0\),
\[
 e^{-\gamma T}\xi(T)\to \Pi,\qquad
 e^{-\gamma T}J(T)\circ\eta_T^{-1}\to \mathcal B\Pi.
\]
Here on the maximizing positive blocks
\[
 (\mathcal B u)_2=\frac{u_2}{\gamma+iqU},\qquad
 (\mathcal B u)_1=\frac{u_1}{\gamma+iqU}+
 \frac{U'u_2}{(\gamma+iqU)^2}.
\]
In particular both growth constants are positive and given by the corresponding finite-rank norms. Indeed there are finitely many unstable blocks, with bounded generators. After removing their growing poles the exponential is bounded by \(C_\epsilon e^{\epsilon T}\) for every \(\epsilon>0\), e.g. by the resolvent integral around a rectangle with right edge \(\epsilon\). Any critical block has polynomial bounds from Appendix M and the entire strictly stable sector has polynomial bounds by the same commutator and trace arguments as above, using its fixed minimum positive \(D_j\). The material formula follows by integrating the growing velocities with factor \(e^{-(\gamma+iqU)(T-t)}\), and with an extra \(T-t\) for the shear term. Composition by \(\eta_T^{-1}\) preserves the output norm.

### Fixed strictly stable side

For fixed \(k>1\),
\[
 \|J(T)\|\asymp T^{1+(1-s)_+},\qquad
 \|\xi(T)\|\asymp T^{(1-s)_+}\qquad(T\to\infty).
\]
Constants may depend on \(s,k\). At \(s\ge1\) the lower bounds already hold on horizontal means. At \(s=1\) the velocity is bounded uniformly, and its nonzero horizontal frequencies have bounded integrated squared norm on the line by edge smoothing, giving \(O(T)\) displacement. The velocity bound at \(s=0\) is \(O(T)\) by the commutator above. A weighted refinement makes the material bound sharp.

On a positive horizontal block \(q\in k\mathbb N\), set \(z=D\sigma(0)\), \(d_j^2=q^2+j^2\) on the full line. I claim
\[
 \int_\mathbb R\!\int_{S^1}(|U'|+1/q)|\xi_q(t,y)|^2\,dy\,dt
 \lesssim q^{-2}\|z\|^2. \tag{1}
\]
In the notation of [19-shear-norms](19-shear-norms.md) let \(p=(dE_B(\lambda)z)/d\lambda\) coordinatewise, \(\rho_z=d\langle E_B(\lambda)z,z\rangle/d\lambda\), and \(u=Dp\). Then
\(Wu=\lambda(1+V)u\), \(V_j=(d_j^2-1)^{-1}\).
By the diagonal densities from Appendix M,
\[
 \|d^{-1}u\|^2\lesssim\min(1,1/(q\kappa))\rho_z,\qquad
 \kappa=\sqrt{1-\lambda^2}.
\]
Indeed each summand is bounded by \(C d_j^{-2}\min(1,\kappa^2 d_j^2)\rho_z/\kappa\), and the edge comparison uses only \(q\ge k>1\). The velocity densities, up to constant unit factors, are \(g=M u\) with \(M_j=j/(d_j^2-1)\) or \(q/(d_j^2-1)\). Let \(\epsilon=\operatorname{sign}\lambda\). Since \(|U'|^2\le 2(1-\epsilon U)\),
\[
 \||U'|g\|^2\le2\langle (1-\epsilon W)Mu,Mu\rangle
 \lesssim (\kappa^2+q^{-2})\|d^{-1}u\|^2.
\]
Here and below Fourier sequences in \(y\) are identified with their functions. Indeed replace the last quadratic form before estimation by the real pairing of \((1-\epsilon W)u\) with \(M^2u\). The error is at most \(C\sum_j(M_j-M_{j+1})^2 |u_j u_{j+1}|\) by symmetry, and \(|M_{j+1}-M_j|\lesssim d_j^{-2}\). All sums converge absolutely. The paired expression is at most \((1-|\lambda|)\|Mu\|^2\) by the recurrence. Hence
\[
 \int (|U'|+q^{-1})|g|^2\,dy\lesssim
 (\kappa+q^{-1})\min(1,1/(q\kappa))\rho_z
 \lesssim q^{-1}\rho_z .
\]
Plancherel in time gives (1).

For the \(s=0\) endpoint decompose \(z=Na+q b_*\) where \(N\) multiplies by \(j\), \(a_j=j z_j/d_j^2,\ b_{*,j}=q z_j/d_j^2\). Both norms are at most \(\|\xi_q(0)\|_2\). Commute
\[
 e^{-iqtB}Na=N e^{-iqtB}a+
 \int_0^t e^{-iq(t-r)B}i q[N,B]e^{-iqr B}a\,dr .
\]
For the first term the velocity from inverse curl costs \(O(\sqrt T)\|a\|\) in the square-root norm of (1) on \([0,T]\). For the second term Minkowski and (1) cost \(O(T)\|a\|\), since \([N,B]\) is bounded. The \(q b_*\) term costs \(O(1)\|b_*\|\).

The trace into the horizontal displacement costs \(O(T)\) on this same weighted space-time velocity norm. Indeed write \(F(t,y)=(1-t/T)\mathbf1_{(0,T)}\xi_{q,2}(t,y)\). On either monotone arc, \(qU=\tau\) gives
\[
 \int |U'|^2|\widehat F(qU,y)|^2dy
 \le q^{-1}\int \sup_y|U'||\widehat F(\tau,y)|^2d\tau.
\]
At each \(y\), use an interval of length \(q^{-1}\), the one-dimensional Sobolev trace inequality and \(|U'(y)|\le |U'(z)|+q^{-1}\) on that interval. Plancherel and incompressibility pay \(q^{-1}\partial_y F\) by the horizontal velocity. The unweighted terms cost \(O(T^2)\|\xi_q(0)\|_2\) by the velocity bound. Summing and interpolating proves both upper bounds.

For lower bounds take \(q=k\). On smooth functions \(a(y)\) supported away from \(\{U'=0\}\), define
\[
 M_+ a=\lim_{t\to\infty}e^{-iqtB}e^{iqt W}a.
\]
Indeed the \(t\)-derivative has norm \(O_a((1+t)^{-2})\) since \(B-W\) has three diagonals decaying as \(d_j^{-2}\), and on \(|j|\le c_a t\) the Fourier coefficients of \(e^{iqtU}a\) are \(O_{a,N}((1+t)^{-N})\) by nonstationary phase for sufficiently small \(c_a>0\). Thus
\[
 \|d^{-1} e^{iqtB} M_+a\|\lesssim_a(1+t)^{-1},\qquad t\ge0. \tag{2}
\]
The isometry \(M_+\) extends to a unitary onto the full line sequence space. Here are details avoiding a scattering theorem. The range reduces \(B\), which intertwines with \(W\) by translating time in the limit. On this range one has two copies of multiplication by \(\lambda\) on \(L^2(-1,1;d\lambda)\) by changing variable on the monotone arcs. If the orthogonal complement were nonzero, a nonzero vector there would generate a further copy on a set of positive measure, since the spectral measures have densities. In the direct sum of these three copies on that set the projections of \(e_0,e_1\) cannot be cyclic together: take a measurable unit vector pointwise orthogonal to both by Gram–Schmidt on the standard basis. This contradicts the tridiagonal recurrence with strictly positive neighbor entries.

Choose initial \(z=e^{iqTB} M_+a\) with any such nonzero \(a\). By (2) and interpolation the initial \(H^s\) velocity costs \(O_a(T^{s-1})\) for \(0\le s\le1\), while its final velocity has fixed positive norm. For the material lower bound define the bounded full-time trace on \(\ell^2\) by
\[
 \mathcal R z=U'\int_{\mathbb R}e^{iqtU}\xi_{q,2}(t)\,dt .
\]
Boundedness follows by (1) and the same trace argument. It is nonzero. In fact test \(z=e_0\) and consider the arc near \(y=\pi/2\). There \(\mathcal R z\) equals
\[
 -2\pi i U'(y)\sum_j \frac{p_j(U(y))e^{ijy}}{d_j^2D_j}
\]
by time Fourier inversion of the spectral representation (with the convention \(\widehat F(\tau)=\int e^{i\tau t}F(t)\,dt\)); here \(p_j=(dE_B(\lambda)e_0)_j/d\lambda\). More precisely the time transform is taken in \(L^2_\tau H^1_y\), then restricted to \(\tau=qU(y)\) by the trace bound, which agrees on the arc with composition of the continuous-in-\(y\) representatives for almost every \(\tau\). The series is continuous near \(U=0\) by the full-line counterpart of the Neumann computation: the free resolvent kernel there is \(2\rho^{|j-l|}/(\rho-\rho^{-1})\); its entries are uniformly bounded and the \(\ell^1\) potential is multiplied by the spectral parameter. Thus
\(p_j(0)=\cos(j\pi/2)/(\pi D_jD_0)\).
At \(y=\pi/2\) all even terms add with positive sign and the odd terms vanish.

Choose \(a\) as above with \(\mathcal R M_+a\ne0\) by density. Start instead with \(z=e^{iqTB/2} M_+a\), again costing \(O_a(T^{s-1})\) in initial \(H^s\). Changing time by \(T/2\) in the material integral, the weighted component divided by \(T\), after multiplication by \(e^{-iqTU/2}\), converges in \(L^2\) to \(\mathcal R M_+a/2\). Indeed the time multiplier becomes \((1/2-t/T)\mathbf1_{|t|<T/2}\) on a fixed space-time velocity, and (1) with the trace bound gives convergence. The unweighted components after division by \(T\) vanish by Cauchy–Schwarz and integrated velocity control at this fixed \(q\). This proves the material lower bound and completes all three regimes. The stable-side argument gives orders only, with no claim here of limiting norm constants there or of uniform errors as \(|\beta|\to\infty\).
