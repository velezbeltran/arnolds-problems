# 1970-6 · Independent audit of the time-dependent test · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · English scan pp. 9, 235 · Candidate proof review.
Files checked by SHA-256, with line references to these versions:

- [17-dynamic.md](../attempts/17-dynamic.md) 1d3f1d496161914fc988021370d27ee5afab3e9fa015e548809e5aec232a8c58
- [paper.tex](../paper.tex) 793b079bd04c73e82e6bc559f0ac219066b437030742b72718095930db302dbf

**Verdict.** I find the claimed upper bound valid for fixed positive integers
\(m,n\), unit leading amplitude and \(c\downarrow0\). In particular the sign
survives the dependence of the test order on \(c\). The proof gives a test
of duration \(O(c^{-1/2}(1+|\log c|)^2/(2mn))\) with negative index.
The paper's smooth Jacobi field argument applies after the time approximation
below. I checked the application of that argument, taking its cited smooth
connection and Fredholm theorems as inputs. Sharpness of the logarithmic
factor remains unresolved by this argument. No classification of stationary
flows or priority claim follows.

## Sign, cutoff and topology (lines 14–117)

With the paper's \(X_\psi\), the determinant of \((u,v)\) is \(-b\).
Hence the plus sign in \(h=g_t+b\sqrt c A g\) is correct. By cyclic
integration \(\int\psi\{g,h\}=\int h\{\psi,g\}\), so the normalized
index is \(Q_\lambda(h)\) averaged over time plus
\(\lambda\langle hg_t\rangle\). This agrees with
[Le Brigant and Preston, v3, §2.3, Proposition 1, (6), pp. 5–6](https://arxiv.org/pdf/2304.05674v3).
Only strict negativity is used. The neighboring zero-index assertion is unnecessary.

The physical torus has the same normalized quadratic averages as a
\(4\pi\)-square in the angles. Indeed the products descend to \(2\pi\)
periods in each angle, and the full-rank torus homomorphism pushes
Haar probability to Haar probability. The signed functions themselves
descend because each physical period shifts both angles by multiples of
\(2\pi\) of equal parity. The two orthogonal sine modes give
\(\|F\|_2^2=1/4,\ \|\nabla F\|_2^2=\lambda/8\), so
\(Q_\lambda(F)=-\lambda/8\). On the cutoff annulus in \((X,y_*)\),
radius \(w\in[\epsilon,\sqrt\epsilon]\), the derivative is at most
\(C/(w|\log\epsilon|)\) in angular variables. Its squared integral
is \(O(1/|\log\epsilon|)\), with all other errors tending to zero by
shrinking support. Fix \(\epsilon\) before varying \(c,k\).
Also \(cd=X^2-cy_*^2\) has bounded angular derivatives.

Directly \(Ar=Fy_*,\ Ay_*=Fr\). On a sign sector,
\(AY=\operatorname{sgn}(r y_*)FR\), \(Ad=0\).
Acting on even inputs leaves \(F R\partial_Y H_j\), and acting on odd
inputs gives \(\operatorname{sgn}(r y_*)PR\partial_Y H_j\), with \(d\)
fixed. This checks both signs of the transport identity and explains why
only odd primitives need a saddle subtraction. Even inputs vanish on the
axes, odd inputs vanish at \(Y=1\), and \(cR^2\le 1/3+1/16<1\) on
the chain's layer. The global even \(G_0\) has no sign jump at \(cR^2=1\).

## Uniform induction (lines 119–235)

I tested both signs of \(d\) and the endpoint \(d=0\). Write
\(w=e^\zeta,\ x=|d|\). For \(\sqrt x\le w\le1/2\),
\(R_\zeta=Y,\ Y_\zeta=R,\ R_d=-Y_d=1/(2w)\).
Consequently \(P\) stays positive with
\(|1-P|+|P_\zeta|\le Cw^2,\ |P_d|\le C\).
The base integrand vanishes for \(w<\epsilon\), including at the
moving endpoint for \(x<\epsilon^2\). Thus even its endpoint derivative
cost is bounded independently of \(c\). At \(w=1/2\) both \(R,Y\)
are at least \(3/16\). The outer interface angle
\(\arcsin(1/4-d)\) and its derivative are bounded. In the outer chart
the coefficient and reciprocal and their first derivatives are bounded,
including at \(\theta=\pi/2\).

For the induction, let \(M=M_{j-1}\), \(\alpha=\alpha_{j-1}\).
The inner integrand \(U_{j-1}/P\) is bounded by
\(CM(w^2+x^{1-\alpha})\), and its fixed-\(\zeta\) derivative in \(d\)
by \(CMx^{-\alpha}\). For the even primitive the endpoint derivative
has absolute value at most \(CM(x+x^{1-\alpha})/(2x)\). The integral
adds at most \(CMx^{-\alpha}(1+|\log x|)\) to this derivative and
its value is at most \(CM(w^2+x^{1-\alpha}(1+|\log x|))\).
The omitted tail below any fixed \(w_0\) has limsup at most \(CMw_0^2\)
as \(x\to0\), giving the required trace. Continuing outward adds bounded
length with bounded interface derivatives.

For the odd primitive the outer integral comes first. At \(d=0\) the
inner integral converges since the integrand is \(O(Mw^2)\). Thus
\(|\kappa_j|\le CM\) and \(|H_j(0,\zeta)-\kappa_j|\le CMw^2\).
At finite \(\zeta\) continuity through \(d=0\) follows by bounded
integration. Its \(d\)-derivative off zero has the preceding logarithmic
bound without the moving endpoint. The segment from zero to \(d\) stays
in the chart since \(x\le w^2\). Integrating the derivative after using
\((1+|\log x|)x^{1/(4k)}\le Ck\) costs at most
\(CkMx^{1-\alpha_j}/(1-\alpha_j)\), where \(1-\alpha_j>3/4\).
Subtracting \(\kappa_jP\) adds only the \(O(Mw^2)\) error at zero
and bounded derivative costs. Both parities give the \(\zeta\)-derivative
directly from the integrand. One multiplier \(C_1k\) per step suffices,
including the outer chart, with no further power of \(k\).

The \(1/w\) coordinate derivative is harmless since
\(x^{1-\alpha_j}/w\le w^{1-2\alpha_j}\). The remaining squared
singularity is at most a constant times
\(|R-Y|^{-1/2}(R+Y)^{-1/2}\), integrable in the two linear coordinates.
In the outer chart \(dr\,dv\) has density \(1/R\) in \(d,\theta\)
on each branch, with both coordinate changes bounded in first derivative.

At the center use Cartesian coordinates \(R,\sqrt{1-Y^2}\).
Their polar radius is \(a\) in lines 193–203. Angle integration divides
by \(Y\sqrt{1-cR^2}\ge\sqrt{1-c}/4\). The integrands are \(O(Ma)\)
with \(O(M)\) radial derivatives, including the subtraction since
\(P=a\cos\theta\sqrt{1-cR^2}\). This absorbs the polar derivative
\(1/a\). The Cartesian coordinates have bounded derivatives in \(r,v\).
At the opposite extreme \(D/\sqrt{17}\le R\le D\). The derivative
of the reciprocal coefficient costs \(O(D^{-3}+c/D)=O(D^{-3})\)
on the layer. The global base integrand has the same derivative cost
even at \(X^2=1\), since \(cD^2\le1+c\) and the square root of
\(1-cR^2\) has canceled. One may extend that base formula locally
past the boundary to differentiate. The higher integrands and their
\(d\)-derivatives are \(O(M/D)\) and \(O(M/D^3)\), respectively,
including the correction. Thus \(\partial_r\) costs \(O(M_j/D^2)\)
and \(\partial_v\) costs \(O(M_j/D)\). On \(cd\ge1/8\) even
\(c^{-1/2}D^{-2}=O(\sqrt c)\).

These bounds plus the matching values give weak derivatives by gluing
on regular arcs and removing disks of radius tending to zero around
intersections. Boundary integrals on the circles vanish by boundedness.
The layer measure contributes \(\sqrt c\) to the squared norms in
\(r,v\), with a further \(c^{-1}\) for a squared \(u\)-derivative.
The tail integrates against \(O((1+r^2)^{-1})\). This verifies (1),
including the derivative of the cutoff and the global remainder.

## Time, regularization and conjugate point (lines 237–289)

In the expansion of \(a\) the frequencies differ by multiples of
\(2\pi\), giving the stated derivative bounds even for odd \(k\).
The \(j\)-th transport term cancels the preceding time derivative on
the layer, leaving the correction with sign \((-1)^{j+1}\).
The unpaired terms are exactly those in lines 252 and 255. With
\(q=C'/L<e^{-1}\) enlarged in the numerator to cover all induction
constants before choosing \(L\), the three errors in \(L^2_sH^1\)
are bounded respectively by
\[
 C\sqrt c\,k/\rho,\qquad Ck^{-1}\sum_{j\ge1}q^j,\qquad
 C c^{-1/4}q^k .
\]
The last is \(O(c^{3/4})\). Likewise \(\|g_t\|_2\le
C c^{1/4}(k/\rho)/(1-q)\), including the global \(j=0\) term.
Although \(a\) changes with \(c\), its normalized norm is one.
Cauchy–Schwarz gives the strictly negative limit \(Q_\lambda(h_0)\).

At fixed \(c\), \(A\) and each differentiated coefficient field are
smooth and divergence free. The commutator kernel bound follows from
\(\int|z||\nabla K_\delta(z)|\,dz=O(1)\). Differentiating gives
\([A,J_\delta]\partial_i+[\partial_i b_0\cdot\nabla,J_\delta]\).
Density then yields strong convergence on \(H^1\), and the chain shows
each transported coefficient belongs to \(H^1\). No uniform mollifier
scale as \(c\to0\) is required.

For direct use of paper.tex lines 312–388, after smoothing in space
approximate the finitely many time coefficients in \(H^1_0(0,T)\)
by compactly supported smooth functions. This preserves strict negativity
by continuity of \(h\) in \(L^2_tH^1\) and \(g_t\) in \(L^2\).
Choose a compact interval inside \((0,T)\) containing the resulting
support in its interior. The Wronskian argument forces a conjugate time
there at each Sobolev order, and the paper's nested compact sets and
finite-dimensional kernels give a common smooth Jacobi field. The same
works after translating the test in time because the velocity is steady.

## Optional extension within the paper's hypotheses

Absorb signs into phases, choose the sign of the second wave vector
and its phase together so the determinant is negative, and replace \(b\)
in the transport and time formulas by \(|A_{\rm amp}\det(p,q)|\).
Parity gives the same descent. The two sine frequencies are
\((p\pm q)/2\), distinct up to sign by independence. Their squared
lengths sum to \(\lambda\), giving the same \(Q_\lambda(F)=-\lambda/8\).
Angular gradient estimates transfer with operator norm at most
\(\sqrt{2\lambda}\). Dividing the index by \(\lambda\) therefore allows
absolute choices of cutoff and \(L\), even for nearly parallel waves.
This extends the duration bound to the paper's parity-compatible
two-wave family with that replacement of \(b\).
