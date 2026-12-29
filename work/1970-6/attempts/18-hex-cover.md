# [1970-6](../../../catalog/1970/1970-6.json) · Equal triangular waves on every proper phase cover

29 December 2026. **Candidate proof.** Let \(p_1+p_2+p_3=0\) be nonzero equal-length covectors with \(|p_j|^2=\lambda\) on a flat torus with reciprocal lattice \(\Lambda^*\). Suppose
\[
 N=[\Lambda^*:\mathbb Z p_1+\mathbb Z p_2]>1 .
\]
Then for every choice of phases the geodesic of the steady stream
\[
                    A\sum_{j=1}^3\cos(p_j\cdot x+\phi_j),\quad A\ne0,
\]
has conjugate times with gaps at most \(C/(|A|\lambda)\) for an absolute \(C\). The same gap bound, changing \(C\) if needed, holds with independent relative amplitude perturbations smaller than a positive absolute constant. The argument uses the relaxed criterion of [18-cover](18-cover.md). It is independent of the proposed stability result on the basic torus.

Normalize the reciprocal length to one, \(A=1\), and translate phases to a common \(-\phi/3\). Inversion and reversing all amplitudes reduce to \(0\le\phi\le\pi/2\). Write the unit covectors as \(e_j=\exp(2\pi i(j-1)/3)\), and put \(\alpha_j=e_j\cdot x+2\phi/3\), taken in \((-\pi,\pi)\) off the critical lines. The sum is \(2\phi+2\pi k\), with \(k=0,\pm1\) and any empty component omitted. These planes cut out a hexagon and two triangles per phase torus, with the hexagon becoming a triangle at the limiting phase.

In each polygon the stream \(H\) satisfies
\[
 H+\cos\phi=4(-1)^k\prod_j \cos(\alpha_j/2).
\]
The logarithm of the absolute value of the right side is strictly concave, with maximum at the polygon center where the three representatives agree. Thus regular orbits in that polygon are connected strictly convex ovals preserved by rotation through \(2\pi/3\) about its center. Rotation preserves the time measure. These facts hold also at \(\phi=\pi/2\), where the level graph has an isolated degenerate vertex on the basic torus. Indeed the only critical points on the graph are intersections of the straight lines.

## A test using any short wave

Let \(r\) be distance to the center in each polygon. Area averages over a phase torus satisfy
\[
                     \langle r^2\rangle=4\pi^2/9,\qquad
                     \langle r^4\rangle=128\pi^4/405 .              \tag{1}
\]
Here is one calculation including the phase cancellation. Take \(a=\pi\pm2\phi\) in turn. There are three hexagon sides and three sides of one triangle of length \(L=2a/\sqrt3\), with distances from the respective centers \(d=(4\pi-a)/3\) and \(d=a/3\). The side and its center span area \(dL/2\). The two averages on that sector are
\[
 \tfrac12(d^2+L^2/12),\qquad \tfrac13(d^4+d^2L^2/6+L^4/80)
\]
by linear radial scaling from the midpoint coordinate on the side. Summing with area weights for the two signs and dividing by \(8\pi^2/\sqrt3\) gives (1), valid at degeneracy by continuity.

Take \(h(x)=\exp(i\xi\cdot x)\) with \(0<|\xi|\le1/\sqrt3\). More generally than a periodic test we may work on the plane with the rule that translation by a phase period \(\gamma\) multiplies the function by \(e^{i\xi\cdot\gamma}\). All squared norms are taken in area mean per phase torus. Write \(\Pi\) for time averaging and \(P_3\) for averaging over the three rotations just described, polygon by polygon. They are orthogonal projections in \(L^2\) and \(\Pi P_3=\Pi\). Write \(U\) for the positive third-turn matrix and \(y\) for position relative to the polygon center. Then
\[
 \begin{aligned}
 \|(1-\Pi)h\|^2&\ge\|(1-P_3)h\|^2
 =\tfrac23\langle1-\cos(\xi\cdot(U-1)y)\rangle\\
 &\ge \tfrac12|\xi|^2\langle r^2\rangle
       -\tfrac3{32}|\xi|^4\langle r^4\rangle \\
 &\ge (2\pi^2/9-4\pi^4/405)|\xi|^2>1.23\|\nabla h\|^2 .
 \end{aligned}                                                     \tag{2}
\]
The second line uses \(1-\cos v\ge v^2/2-v^4/24\). The directional averages of squared and fourth powers of the cosine over three equally spaced angles are \(1/2\) and \(3/8\), and \(U-1\) multiplies lengths by \(\sqrt3\).

## Choosing the character and time uniformly

Each of the \(N-1\) nontrivial classes of the reciprocal lattice modulo the phase lattice admits such a representative by the triangular lattice covering radius \(1/\sqrt3\) (divide the plane into equilateral unit triangles). At least one has length at least \(1/3\) in a shortest representative. Otherwise start with a nonzero representative shorter than \(1/3\) and take the first positive multiple of length at least \(1/3\). This has length less than \(2/3\), so every other representative has length greater than \(1/3\).

For clarity, the density proof in 18-cover works for every real \(\xi\) with the translation rule above. Indeed smooth functions of the form \(Lf+b\) with \(Lb=0\), \(L=J\nabla H\cdot\nabla\), are dense in this \(H^1\) space. A dual annihilator vanishes on regular annuli by time average and primitive, since each oval lifts to a closed curve in one polygon. On a regular edge segment use a single lift and extend tests by the translation rule. The functional depends only on the edge trace by a transverse cutoff, and annihilation of \(L\) makes it a constant multiple of time measure. A sequence of disjoint annular bumps approaching a vertex along this edge has bounded individual gradient norms and positive time integrals bounded below since the speed is at most proportional to distance. The sum of \(m\) bumps costs \(O(\sqrt m)\) in \(H^1\), forcing the coefficient to vanish. This is valid also at the degenerate vertex, using a fixed narrow sector. Finitely many points are removable by logarithmic cutoff.

Apply density to (2). Since \(\Pi(Lf+b)=b\), the index of the stream \(a(t)b+a'(t)f\) for a real compactly supported bump \(a\) equals, with phase-area averages,
\[
 \left(\|\nabla(b+Lf)\|^2-\|Lf\|^2\right)\int (a')^2+
                 \|\nabla f\|^2\int(a'')^2
\]
as in 18-cover, using the Hermitian form. This expression is an integral on a fundamental region for any real \(\xi\). It is used as an actual index only for phases compatible with the physical periods. Choose the approximation and then a finite dilation of \(a\) making the expression strictly negative.

Now take the compact set \(1/6\le|\xi|\le1/\sqrt3,\ 0\le\phi\le\pi/2\). For each such pair fix the preceding temporal test. Multiplying it by \(e^{i(\xi'-\xi)\cdot x}\) adjusts the translation rule. The original index integral with the perturbed stream remains negative near that pair by continuity on a compact time interval and fundamental domain, since all perturbed waves still have eigenvalue one. It is unnecessary for the old \(b\) to remain invariant after perturbation. A finite subcover gives one length bound and a common positive tolerance for amplitude changes. For a physical character, the Hermitian index on the cover in area mean agrees with the integral per fundamental region. Either the real or imaginary part has negative index. Conversion to conjugate times uses [18-index](../proofs/18-index.md) and the Wronskian argument of the team paper. Scaling physical wave numbers by \(\sqrt\lambda\) and amplitude by \(A\) scales time by \(1/(|A|\lambda)\).

In fact at least \(N/2\) classes have shortest length at least \(1/6\), since translating the shorter classes by one of length at least \(1/3\) puts them into a disjoint set by the quotient triangle inequality. The index on any interval longer than the common length thus admits a negative subspace of real dimension at least \(\lceil N/2\rceil\). Distinct characters are orthogonal for the Hermitian index by deck invariance. Take conjugate tests on paired nonreal characters and a negative real part after phase choice on each self-conjugate character. The real invariant subspace then has the claimed dimension. For each fixed cover the same argument with a length depending on the cover gives dimension at least \(N-1\) at the equal amplitudes. These dimension statements concern the index and do not assert multiplicity of a single conjugate time.

The proof uses no numerical certificates. Independent checks should include the moment weights, the translation rule on the density space, and uniformity with varying cover. It leaves the basic phase torus untouched.


## Extension to every amplitude ratio on proper covers

The following additional argument gives conjugate times on **every proper cover for all non-shear triangular triples**. It suffices to handle tied leading amplitudes. A unique leader gives an essential regular circle by [18-hex](18-hex.md) and [17-essential](17-essential.md). In the normalization there, with common leading amplitude one, write
\[
 H=2\cos s\cos t+c\cos(2s+\phi),\qquad s=(u+v)/2,\quad t=(u-v)/2,\qquad 0\le c\le1.
\]
When \(c\le.6\), the basic torus results [17-hex](17-hex.md) including the complementary local and radial criteria give the assertion by lifting a negative test. We prove the remaining interval \( .6\le c\le1 \) here, independently of those results.

The phase periods in \((s,t)\) are generated by \((\pi,\pm\pi)\). Physical squared frequency of a wave \(e^{i(\beta s+\alpha t)}\) is \((\beta^2+3\alpha^2)/4\). Off the straight level \(s=\pi/2\bmod\pi\) use the strip \(-\pi/2<s<\pi/2\). On each line \(s=\text{constant}\) set
\[
 T(s)=\arccos(-c\cos(s+\phi))=\pi/2+d(s),\quad d(s)=\arcsin(c\cos(s+\phi)).
\]
Then \(H+c\cos\phi=2\cos s(\cos t-\cos T)\). Reflect each positive-side interval in \(t\) about \(2\pi m\) and each negative-side interval about \(\pi+2\pi m\), where \(m\in\mathbb Z\). Extend by the phase lattice and denote the map by \(S\), ignoring boundary lines.

Every regular orbit off this level is a contractible oval preserved by \(S\). Indeed at a fixed energy solve for \(\cos t\) as a function of \(s\). Each open interval in \(s\) giving two distinct solutions has compact closure inside the strip by the nonzero level offset. The two solutions join at the two ends on the same reflection axis, since \(\cos t>\cos T\) excludes \(\cos t=-1\) and \(\cos t<\cos T\) excludes \(\cos t=1\). This argument allows secondary ovals. The finite exceptional levels have area zero. There are only finitely many critical points, since inside the strip the two possible axes give nonconstant trigonometric polynomials in \(s\), and on the straight edges the critical point condition is a single nonconstant cosine equation. The density argument above still works, using [17-essential](17-essential.md) for degenerate critical levels. Explicitly, in any annulus of regular circles the primitive and average extend by the translation rule. A regular open edge of a critical level has a constant time-measure coefficient for any dual annihilator. At an endpoint, in a ball about a regular point with radius a small fixed fraction of its speed, the level is a single graph by the Hessian bound. The speed is comparable throughout that ball, so an inner bump of rescaled fixed size sees a time interval bounded below. Infinitely many such disjoint balls approach the critical point, forcing zero coefficient as before.

Since \(S\) preserves time measure on each oval,
\[
       \|(1-\Pi)h\|^2\ge\frac12\operatorname{Re}
                   \langle\bar h(h-h\circ S)\rangle.                \tag{3}
\]
The right hand side is the squared norm of the odd projection. Classes of the reciprocal lattice in \((\beta,\alpha)\) coordinates are taken modulo integer pairs of the same parity. Consider the homomorphism from the finite character group to \(\mathbb R/\mathbb Z\) given by \(\alpha\).

If this homomorphism vanishes, select a nontrivial class with representative \((\beta,0)\), \(0<\beta<2\). Use \(h=e^{i(\beta-1)s}\sin t\). Both constituent waves belong to the class. The function is odd for \(S\) and its eigenvalue is \((3+(\beta-1)^2)/4<1\). This proves the relaxed criterion.

Otherwise take any class with \(1/3\le\alpha\le2/3\), choosing \(-1\le\beta\le1\), and put \(b=|\beta|\), \(\sigma=\operatorname{sign}\beta\) with either sign at zero. Test in the span of two orthonormal waves with frequencies
\[
                 (\beta,\alpha),\quad (\beta-\sigma,\alpha-1).
\]
Let \(M\) be the matrix of the right side of (3) minus the gradient energy. Its diagonal entries, in order with \((a,b')=(\alpha,b),(1-\alpha,1-b)\), are
\[
 \frac12-\frac{\sin(\pi a)}{2\pi a}
   \langle\cos(2a d(s))\rangle_s-\frac{3a^2+(b')^2}4 .
\]
Its off-diagonal modulus, writing \(\nu=2\alpha-1\), is
\[
  \frac{\sin(\pi\alpha)}{\pi}
 \left|\left\langle e^{-i\sigma s}\frac{\sin(\nu d(s))}{\nu}
                  \right\rangle_s\right|
 \ \ge\ \frac{c\sin(\pi\alpha)}{2\pi}.
\]
Use the continuous quotient at \(\nu=0\). Indeed integration in \(t\) over \((-\pi,\pi)\) in the reflection pairing gives
\((\sin(vT)+\sin(2\pi\alpha-vT))/(\pi v)\)
for the sum \(v\) of the two \(t\)-frequencies in that entry.

After shifting \(s\) by \(\phi\), the required averages are independent of phase up to a constant factor of modulus one, since the integrands are \(\pi\)-periodic. The off-diagonal bound follows from concavity of sine, giving \(\sin(\nu d)/\nu\) the sign of \(d\) and magnitude at least \(|\sin d|=c|\cos(s+\phi)|\). Likewise \(\langle\cos(2ad)\rangle_s\le1-c^2a^2\).

Each diagonal is therefore at least \(-.009-(b')^2/4\). Indeed, as a function of \(x=a^2\) the expression
\[
 \tfrac12-\tfrac12(1-.36 x)\frac{\sin(\pi\sqrt x)}{\pi\sqrt x}
       -3x/4
\]
is concave on \([1/9,4/9]\) and greater than \(-.009\) at both ends by substitution. The sinc factor is positive, decreasing and convex there by integrating \(\cos(\pi t\sqrt x)\) over \(0<t<1\), since \(\sin v-v\cos v\ge0\) on \([0,\pi]\). Its product with the positive decreasing affine factor is convex. If neither diagonal is positive their product is at most
\[
 .009^2+.009/4+1/256 < ( .6\sqrt3/(4\pi))^2 \le |M_{12}|^2 .
\]
Thus a positive direction exists, proving the criterion for the selected class.

If the image has order \(m\ge2\), at least \(m/4\) among \(0,1/m,\ldots,(m-1)/m\) lie in \([1/3,2/3]\), by the three residues of \(m\) modulo 3. The selected classes thus number at least \(N/4\). For trivial image use \(\beta/2\in[1/3,2/3]\) by the same count. Compactness of these parameter ranges, \(c\in[.6,1]\) and the phase circle now yields the same uniform time and perturbation argument as above, with dimension at least \(\lceil N/4\rceil\). The argument uses a character and its conjugate together, since the selected sets are closed under inversion.

Finally normalize the largest amplitude to one and bound the second largest below by any fixed \(\delta>0\). For every proper cover there is a gap bound \(C_\delta/(|A|\lambda)\), where \(A\) is the original largest amplitude. Indeed the remaining compact parameters outside a fixed neighborhood of the preceding tied family admit negative tests already on the basic torus by the unique leader argument or 17-hex, and continuity on that torus gives a finite subcover. This statement does not claim a uniform lower bound proportional to \(N\) on the dimension in this last compact region.

