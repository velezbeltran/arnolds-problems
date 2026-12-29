# [1970-6](../../../catalog/1970/1970-6.json) · Independent audit, 29 December 2026 UTC

**Candidate proof audit and a complementary lower bound.** I checked the initial [team draft](../paper.tex) for the flat square torus of period \(2\pi\). Target: for independent integral covectors \(p,q\) of equal squared length \(\lambda\), congruent modulo 2, and \(AB\ne0\), the steady stream function
\[
 \psi=A\cos u+B\cos v,\quad u=p\cdot z+\alpha,\quad v=q\cdot z+\beta
\]
has two negative spatial test directions and bounded gaps in positive times conjugate to zero. I found no obstruction under these hypotheses. The first outstanding quantitative step is an effective upper bound for the gap from the nonconstructive density proof. General stationary solutions do not have the required level symmetries.

## Source and scope checks

The [printed question](../../../book/arnolds-problems.pdf#page=24) on p. 9 asks for a study of variational equations, with conjugate points as an example. Lukatskii's comment on pp. 235–236 includes the constant-pressure criterion. The product printed on p. 235 has \(x\) in both cosines. Taken literally this is a shear. The actual two-coordinate example is given in [Drivas, Misiołek, Shi and Yoneda, introduction, p. 3](https://arxiv.org/pdf/2105.11869) and [Preston, introduction, p. 2](https://arxiv.org/pdf/2206.09537).

[Le Brigant and Preston, §2.3, (6), Theorems 2–4 and §6, p. 16](https://arxiv.org/pdf/2304.05674v3) treat equal amplitudes and propose the unequal-amplitude family. Searches for skew cells, two-mode Laplace eigenfunctions, Misiołek index and conjugate points along Kolmogorov flows found these antecedents and the rectangular-torus results of Drivas et al. I did not verify priority of the stronger claim. A shear at \(AB=0\) has constant pressure, outside the existence argument.

## Attempts to break density

I first considered the physical covering for \(p=(m,n),q=(m,-n)\). The two deck steps \((\pi/m,\pm\pi/n)\) each change the sign of \(\sin(mx)\) and \(\sin(ny)\). Central inversion about each elliptic center also negates them. These transformations give zero time integral on winding circles and ovals respectively. The draft's auxiliary \(4\pi\)-torus avoids assuming that individual coordinate reflections descend. Its two parity projections commute with each other and exchange with transport as stated. At a minimum each coordinate reflection changes parity relative to reflection at zero, so one odd reflection remains. At equal amplitudes the entire middle regular band vanishes. On a compact regular band the circle-time primitive depends smoothly on the level and is zero on fibers where the test vanishes identically. Thus even transverse derivatives of invariant orbit measures are annihilated.

A possible counterexample would be a signed combination of flow-time distributions on separatrices. In flow coordinates \((s,t)\) with \(s=H-h_*\), chopping a fixed test vanishing on the arc down to width \(\epsilon\) costs \(O(\sqrt\epsilon)\) in \(H^1\), including the cutoff derivative. Hence a supported \(H^{-1}\) distribution has no transverse derivative contribution. On each open arc invariance forces a constant coefficient times \(dt\). Cancellation at a saddle cannot work. Restrict probes to a cone meeting only one incident ray and to disjoint annuli of radii \(4^{-j}\). A unit plateau traversing radii \(5r/4\) to \(7r/4\) has time integral at least \(\log(7/5)/C\), since the field is bounded by \(C\) times distance to the saddle. The sum of \(N\) probes costs \(O(\sqrt N)\) in \(H^1\) by two-dimensional scaling and disjointness. Thus the coefficient is zero even if the ray returns to the same saddle. Logarithmic radial cutoffs of squared energy \(O(1/|\log\epsilon|)\) finish the finite residual support. An \(L^2\) orbit-average argument by itself would not verify the needed density.

The pullback introduces the factor \(A\det(p,q)\) after ordering and normalizing the waves. A sign reversal of this factor has no effect on the quadratic form. The two targets \(\sin((u\pm v)/2)\) descend precisely by the parity assumption. They are orthogonal in the quadratic form, with diagonal entries \(-|p\mp q|^2/8\) for normalized area. The proof uses smooth generators approximated in \(H^2\), never a singular primitive as a variation field. No harmonic component is required since these Hamiltonian fields already give test directions in the full tangent space.

## Attempts to break the endpoint argument

**Admissibility and sign.** Write \(X_f=(-f_y,f_x)\), \(\{f,h\}=X_fh\). With \(\eta\) the steady flow, a smooth variation realizing \(Y=a(t)X_f\circ\eta\) is \(\Phi_f^{\epsilon a(t)}\circ\eta(t)\), where \(\Phi_f\) is the flow of \(X_f\). Compact time support fixes the endpoints. With \(g=af\), \(h=a'f+a\{\psi,f\}\), the gradient cross term vanishes by integrating \(aa'\) in time. On the torus \(\int\psi\{f,\{\psi,f\}\}=\int\{\psi,f\}^2\). Thus (6) gives
\[
 I(Y,Y)=K\int (a')^2+B_f\int a^2,\quad K=\int|\nabla f|^2,\quad
 B_f=\int(|\nabla\{\psi,f\}|^2-\lambda\{\psi,f\}^2).
\]
The formula uses the positive kinetic norm and \(\Delta\psi=-\lambda\psi\). For \(B_f<0\) the negative test fits strictly inside any interval longer than \(\pi\sqrt{K/(-B_f)}\). Only strict negativity is used. A vector of zero quadratic value need not be in the nullspace of an indefinite form.

**Fixed initial endpoint.** Translating a conjugate pair in time would move both endpoints. Instead take \(F(t)\) with \(F(0)=0,F'(0)=1\) in a parallel frame. [Ebin, Misiołek and Preston, Theorem 1, p. 2 and §2, pp. 4–5, (2.3)–(2.5)](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Singularities.pdf) give index-zero Fredholmness on a closed surface, the smooth connection and curvature, and \(F(t)w=d\exp(tX_\psi)(tw)\) with endpoint identification. See also [Misiołek, Lemma 1](https://doi.org/10.1007/s40598-015-0019-1). The frame comes from a linear ODE with smooth bounded coefficients in Sobolev charts. Differentiating right translation as an operator-valued function on \(H^k\) could lose a derivative and is unnecessary.

If no conjugate time occurs on the interval, \(F\) is an isomorphism on \(H^k\), \(k\ge3\), regardless of earlier singular times. By the Jacobi equation and curvature symmetry the skew Wronskian vanishes, first at zero and then everywhere. Substituting \(Y=FZ\) in the index integrand leaves \(\|FZ'\|_{L^2}^2\) plus the derivative of \(\langle F'Z,FZ\rangle_{L^2}\). The support of \(Z\) is compact inside the interval and both boundary terms vanish. This rules out the negative test. In particular no inverse on the \(L^2\) completion, global Riccati solution through a singular time, or bound on multiplicities is needed.

**Smoothness.** The draft's nested closed sets and kernels work. A separate check at any fixed positive \(t\) gives equality of the kernels in all Sobolev degrees. The inclusion of \(H^{k+1}\) targets into \(H^k\) targets is dense, by right translation at the fixed smooth endpoint and Fourier approximation of divergence-free fields. The differentials commute with these inclusions by differentiating compatible geodesic families. Hence the induced map of cokernels has dense image and is onto by finite dimensionality. Index zero implies \(\dim\ker F_{k+1}\ge\dim\ker F_k\). The opposite inclusion holds, so the kernels agree. A kernel vector gives a Jacobi field smooth in time into every \(H^k\).

## Complementary pressure bound, including equality

The Hessian estimate is related to Brenier's short-time optimality criterion, recalled in [Bernot, Figalli and Santambrogio, (1.6)](https://cvgmt.sns.it/media/doc/paper/902/solEuler.pdf). Here a direct second-variation argument avoids deducing nonconjugacy merely from minimality.

Let \(d=p\cdot q\) and \(D=|\det(p,q)|\). In the convention \(\ddot\eta=-\nabla P\circ\eta\) the pressure, up to an additive constant, is
\[
 P=-\tfrac12 AB\big[(\lambda+d)\cos(u-v)+(\lambda-d)\cos(u+v)\big].
\]
This follows by expanding \(-(|\nabla\psi|^2+\lambda\psi^2)/2\). The orthogonal eigenvectors \(p\pm q\) of the Hessian have eigenvalues \(AB D^2\cos(u\pm v)\) because \(\lambda^2-d^2=D^2\). The functional \(\int(\frac12|\dot\eta|^2-P(\eta))\,d\mu\,dt\) differs from kinetic action by a constant on area-preserving paths and is stationary at this trajectory even under unrestricted fixed-endpoint variations. Its ordinary flat Hessian on a Lagrangian field \(Y\) is therefore the intrinsic index
\[
 \int\bigl(|\partial_tY|^2-\operatorname{Hess}P(\eta)[Y,Y]\bigr)\,d\mu\,dt .
\]
Dirichlet's inequality gives strict positivity on every nonzero field whenever \(T\le\pi/(D\sqrt{|AB|})\). At equality the largest pressure eigenvalue reaches the upper bound only on a finite union of lines of area zero at each time, even after pullback by \(\eta\). No nonzero Jacobi field with fixed endpoints is possible through that time. This lower bound needs no parity condition. In particular the upper gap length from a negative test cannot stay bounded when one amplitude tends to zero with the other fixed.

**Verification record.** Independent calculation of the saddle obstruction and pressure eigenvalues, comparison with the draft's density proof and endpoint proof, and direct source inspection. No computational search or numerical sign assumptions enter this audit. No claim of a complete solution of the printed program.

## First eigenvalue with distinct absolute amplitudes

I also checked the [later low-frequency argument](../attempts/16-low-frequency.md) for
\(0<c<1\). All regular-level annuli support the proposed decomposition
into a flow-time average and a derivative, and the preceding arc probes
and point cutoffs handle the critical complement. The exact primitive
glues at \(x=0\) and at the seam by the two distinct saddle energies.
For \(g=af-a'z\), \(Lf=\sin y\), \(w=f-Lz\), the mixed coefficient of
\(aa''\) is \(-\langle z,\sin y\rangle\), so the full coefficient of
\(\int(a')^2\) is
\[
 \|\nabla w\|^2+\langle w,Lz\rangle-\langle f,Lz\rangle
 =\|\nabla w\|^2-\|Lz\|^2.
\]
The lower bound for \(\|f\|\) is independent of the approximation error,
so this can be made negative. The higher derivative cost need only be
finite after fixing the generators. This proves negativity on all
sufficiently long intervals by time dilation. At equality of amplitudes
the primitive does not glue and the conclusion does not follow.
