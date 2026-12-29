# [1970-6](../../../catalog/1970/1970-6.json) · Paired triangle Green trace at nonzero phase

29 December 2026. **Candidate auxiliary certificate.** I use the normalized torus, kernel and dyadic arithmetic of [05-green](05-green.md) and [05-green-integer](05-green-integer.md) with the two-parameter profiles of [20-rapid](20-rapid.md). The bivariate Taylor test was developed jointly with reviewer 05. This estimate supplies a raw trace bound and has no spectral sign implication by itself.

For the basic equal triangular triple write \(\nu=2\pi/3,\ \zeta=e^{i\nu},\ d=\sqrt3/2,\ B=2\pi/d,\ V=2\pi B\). Let the positive and negative triangles have lifted phase sum \(2\pi-\phi\) and \(-2\pi-\phi\), respectively. Use
\[
         |\phi|\le.20,\qquad .04\le\Omega\le.33
\]
and the orbit at angular speed \(\Omega\) on each triangle. On the positive triangle start the angle at maximum of \(u_1\), **on the negative one at minimum**. Both angles increase in flow time. For their physical positions \(P_s(\theta)\), \(s=\pm1\), put
\[
 W=\sup_{\int h=0,\ h\ne0}
  \frac{\left|\sum_s\int_0^{2\pi} h(P_s(\theta))e^{i\theta}
                      \,d\theta/(2\pi)\right|^2}{V^{-1}\int|\nabla h|^2}.
\]
Take complex \(H^1\) functions. The combination is a sum, with no factor of a half. Replacing \(d\theta/(2\pi)\) by \(dt_{\rm flow}/3\) multiplies the bound by \((2\pi/(3\Omega))^2\).


Use [20-triangle.cpp](../experiments/20-triangle.cpp) with C++20, 32-bit int, 64-bit signed and unsigned words, signed 128-bit extension and assertions enabled. For instance

    clang++ -std=c++20 -Wall -Wextra -Werror -O3 \
      work/1970-6/experiments/20-triangle.cpp -o /tmp/traces20
    /tmp/traces20 > /tmp/triangles20.txt

The optional argument a or b restricts to panels whose lower endpoint is respectively below 16 or at least 16. Concatenate a then b. Argument c runs just the center Taylor tests. Here and below all claims about tables require successful completion of the corresponding checks.

Each line begins with \(2^{40}L,\ 2^{40}U,\ n_t=20,\ n_x=24\). Divide each remaining entry by \(2^{40}\) and interpolate at the nodes
\[
  T_i=\tfrac12(L+U)+\tfrac12(U-L)\cos\frac{(2i+1)\pi}{2n_t},
  \qquad \chi_j=.22\cos\frac{(2j+1)\pi}{4n_x}.
\]
Index from zero with \(j\) varying fastest. Use \(n_t n_x\) stored nodes and reflect evenly to the other \(n_x\) values of \(\chi\). The claim for the tensor interpolant of separate degrees at most \(19,47\) is **absolute error below \(4\cdot10^{-6}\)** including closed panel endpoints. In particular the error is less than .011 in the flow normalization. A consumer must enclose its own interpolation and inversion errors.

## Exact coordinates

Use \(T,\chi\) of 20-rapid on the positive triangle. The negative triangle uses \(T,-\chi\) before negating its phases, since (1) there conjugates under reversal of \(\chi\). Indeed \(2.4\le T\le22\). At the upper endpoint \(|g|\le4e^{-22\nu}/(1-e^{-22\nu})^3\) gives speed below .04.


The levels of the two orbits coincide. For energies between the higher minimum and the saddle, project the two three-phase orbits onto \(u_1\) as in [20-signed](20-signed.md). At given \(u_1\) the unordered remaining phases are determined, so the two projected intervals are disjoint. The four endpoints are simple roots of the same quartic \(Q\) there. On the positive intervals \([a,b],[c,e]\) the integrals of \(dx/\sqrt Q\) are equal. For instance integrate \(1/\sqrt Q\) around both slits, using the branch at infinity of order \(x^{-2}\). The rim jumps are opposite in sign since the branch changes by a factor \(i\) or \(-i\) across each consecutive endpoint from above. Thus both oscillation periods are identical, and by monotonicity and center speeds exceeding .33 this covers the two specified orbits.

Write \(p_s=P_s/B\) in the lattice \(\Lambda=\mathbb Z i+\mathbb Z(d+i/2)\), \(V_r=\zeta^r(-d/2+i/4)\) and \(b_r=\zeta^r(d/3+i/2)\), with \(r\) taken modulo three. On \(r\nu\le\theta<(r+1)\nu\) put \(x_j=T|\theta-j\nu|,\ h=\min_j x_j\). Then modulo the lattice
\[
 p_s=V_r+b_r\chi/\pi
 -\frac{is}{2\pi}\sum_{j\in\mathbb Z}
 \zeta^j\operatorname{sign}(\theta-j\nu)R_s(x_j),              \tag{1}
\]
with sign positive at zero and \(R_s\) as in 20-rapid. Here \(V_1\) can equally be written \(-i/2\).


Indeed both orbits rotate counterclockwise, by continuation from the minima, so \(u_2,u_3\) are shifted by \(\mp\nu\) in the arguments of \(u_1\). The positive center at normalized position \(-1/\sqrt3\) comes from subtracting \(2\pi\) on the first phase. In sector zero the step values of 20-rapid are \(M,M,M-\pi-2\chi\), so the step position is \(-1/\sqrt3-2\zeta^2(\pi+2\chi)/(3B)\), as asserted. The derivatives of the three lifts at event zero contribute with weights \(0,1,-1\). This gives (1) by rotation and summation of the primitive tails. For the negative triangle negate at \(-\chi\). This preserves the indicated step position modulo the lattice since \(2V_r\in\Lambda\).

## Angular integration

Use the Green formula of 05-green on the four ordered pairs with factor \(4\pi/\sqrt3\) and weight \(\cos(\theta-\varphi)\). On the two self pairs add the logarithmic sine correction and restore \(1/2\) per pair after averaging. The diagonal entry is \(-\log|p_s'|\). The cross pairs require no correction since the two orbits are disjoint. Their integrals agree by transposition. All four trapezoid sums use a common number \(N\) of angles, divisible by six, with \(114U\le N\le3312\). Simultaneous rotation by \(\nu\) and reflection about the real axis permit the first angle to run over \(0\le i\le N/6\) with half weights at both ends. Evenness in \(\chi\) follows from swapping the two orbits and negating positions. These finite identities hold directly from (1), without restricting the real nodes to physical parameters.


For the true parameters \(\Omega T\ge d\cos(.22)e^{-.027}>.822\). The speed satisfies \(v\ge.25e^{-\pi T/3}\). In fact the nearest pulse in the derivative of (1) is at least \(.79e^{-h}\) in the \(f_s\) units of 20-rapid. The other adjacent pulse costs at most half its projection since \(f_s\) decreases and the directions are 120 degrees apart. The remaining pulses cost at most
\(2\cdot2.6 e^{-h}p/(1-p)\) with \(p=e^{-\nu T}\), by the geometric tails on both sides. Multiply by \(T\Omega/d\).

The one-angle strip argument in 05-green applies to all four pairs since the two levels coincide. Use the following larger strip constants. The complex ball of radius .75 gives Hessian norm at most \(1.5\cosh(.75)<1.95\). Up to imaginary time \(|\sigma|\le.265\), the displacement has norm bounded by \(2(e^{1.95|\sigma|}-1)/1.95<.70\). The projected error after the linear term is bounded by \(.44|\sigma|v\), by
\(\sqrt2(e^{1.95|\sigma|}-1-1.95|\sigma|)/(1.95|\sigma|)\).
The real Hamiltonian difference of either projected point from the orbit is at least
\[
        (.56-.75\cdot.265\cdot1.44^2)|\sigma|v^2>.14|\sigma|v^2.
\]
Distance to any point of either real orbit is at least \(.08|\sigma|v\) since
\(.08(1+1.5\cdot.265\cdot1.52)<.14\).


A chord rounded at its real base angle to length at most \(\sqrt7/4\) has either complex coordinate of modulus at most \(\sqrt7/4+1.44\cdot.265\cdot2/B<.77\). At strip edge \(\rho=.265\Omega\), divide by the complex sine factor in the self case, whose modulus is between \(\rho\) and \(2.1\). The absolute log of the modulus is below 33 by the distance and speed bounds. Thus the real part of the kernel after any correction but before cosine and normalization has magnitude below 36, using the coefficients \(|c_j|\le1.2/j\) in 05-green. The total quadrature error for all four terms is bounded by
\[
 \frac{4\cdot8(4\pi/\sqrt3)36\cosh\rho}{e^{N\rho}-1}
 <1.5\cdot10^{-7}.
\]
Here and below the angular estimate is needed at the target parameters only. Interpolation applies to the **finite** rule.

## Holomorphy of the finite rule

Write \(T=t(1+z)\) where \(t\) is the midpoint of the panel. Test the polydisk \(|z|\le.04,\ |\chi|\le.25\). At each angular node compute the profile (1) and its angular derivative divided by \(t\) through weighted degree 10 with weights 2 and 1 in \(z,\chi\). For any chord between two nodes choose a lattice translate at \(z=\chi=0\) reducing it to length below .664. If its translated vertices coincide put \(h_0\) equal to the smaller of the center distances \(h\), measured at \(t\). Otherwise put \(h_0=0\). In the self diagonal case use the derivative divided by \(t\) in place of the chord and take \(h_0=h\). The tests use both the ordinary expansion and the expansion after multiplication by \(e^{h_0z}\).


Here is a tail estimate for either expansion. Replace \((z,\chi)\) by \((\lambda^2z,\lambda\chi)\) with \(|\lambda|\le3.25\). For real \(x\ge0\), write \(X=x(1+\lambda^2z)\). Then \(\Re X\ge .577x,\ |\Im X|\le.423x\). Consequently
\[
 |\cosh X|^2=1+\sinh^2\Re X-\sin^2\Im X\ge1,\qquad
 e^{\Re X}/|\cosh X|\le 1+\sqrt2 .
\]
Use also \(|\sin(\lambda\chi)|\le\sinh(.8125)<.906\) and \(|\cos(\lambda\chi)|\le\cosh(.8125)\). Thus \(f_s(X)\) and \(R_s(X)\) are bounded in modulus by \(36e^{-\Re X}\), using the integral of \(f_s\) to the right for the primitive. With or without scaling by \(e^{h_0\lambda^2z}\), the nonconstant tail series of one position is bounded by
\[
       \frac{36}{2\pi}\frac{2e^{-h_0}}{1-\exp(-.577t\nu)}
          <13e^{-h_0}
\]
whenever \(h_0\le h\). The derivative divided by \(t\) has the additional factor at most 1.423. A scaled common-vertex chord has no vertex term. For \(h_0=0\) any vertex term is affine in \(\chi\). Therefore the degree truncation costs less than
\(26\cdot3.25^{-11}(1-1/3.25)^{-1}e^{-h_0}<.0001 e^{-h_0}\)
in each of the two complex coordinates.


The routine called certify checks the following on representatives of all ordered pairs up to the stated symmetries. The center vector has length at least \(\sqrt{10^{-5}}e^{-h_0}\). The sum of componentwise absolute variations through degree 10 on the scaled chord, plus \(.00035e^{-h_0}\), is below \(\sqrt{.94}\) times the center length. The corresponding unscaled polynomial change on genuine chords is below .31. With the errors bounded below in the arithmetic section, the scaled variation in either complex coordinate is less than .971 times its center modulus. Thus neither coordinate vanishes. On genuine chords both unscaled complex coordinates have modulus less than .975 and on them the quadratic and lattice series are analytic. The absolute logarithm of the modulus of any chord is below 36 using \(h_0\le22\pi/3\). This also holds for the restored diagonal derivative, by the same lower test and \(2.375\le t\le22\), with its upper bound given by the pulse sum. The fixed logarithmic sine terms have magnitude at most 7 since \(N\le3312\). It follows that the real part of the full normalized finite rule has magnitude below 1500. Indeed the harmonic series in the kernel costs at most
\(-1.2\log(1-.975^6)\), the quadratic costs less than 2, and the restoration costs 1 before multiplication by \(4\pi/\sqrt3\).

In the reference coordinates of interpolation take Bernstein parameters 3.8 and 1.675 respectively, since
\[
 \tfrac12(3.8+1/3.8)\cdot.04/2.04<.04,\qquad
 \tfrac12(1.675+1/1.675)\cdot.22<.25.
\]


An analytic function real on the interval with real part bounded in magnitude by \(M\) on the ellipse has Chebyshev coefficients at positive index \(k\) of size at most \(4M\rho^{-k}\). Take the cosine coefficients of the real part after the Joukowski substitution on \(|w|=\rho\), which multiplies by \(\cosh(k\log\rho)\). Each higher Chebyshev polynomial aliases at the nodes to zero or to a signed lower one, so the error with \(n\) nodes is at most \(8M\rho^{1-n}/(\rho-1)\). The interpolation norm is at most \(\sqrt{2n}\) by the discrete orthonormal cosine basis and Cauchy. In the tensor error use first the \(\chi\) error and then the interpolated \(T\) error. The result is below
\[
 8\cdot1500\left(1.675^{-47}/.675+
                \sqrt{96}\cdot3.8^{-19}/2.8\right)<10^{-6}.
\]

## Integer arithmetic

Use the relative dyadic arithmetic bound \(4/2^{60}<3.5\cdot10^{-18}\) and range proof of 05-green-integer. Its helpers for elementary functions and fixed point are used with longer logarithm and harmonic polynomials and a smaller maximum \(N\). I detail the precision changes and the new Taylor checks. Throughout an arithmetic error estimate concerns exact values at the specified mathematical nodes, independently of which translate or range reduction is selected.


The pulse formulas in the series and the scalar functions are the ones in [05-shift](05-shift.md), with the following changes of constants. The bounds there for cosines, nodes, exponential and arctangent apply unchanged. In particular \(|\Delta x|<7\cdot10^{-15}\) through \(x=77\), the relative exponential error is below \(1.2\cdot10^{-14}\), and \(\sin\chi,\cos\chi\) have absolute errors below \(2\cdot10^{-15}\). In the arctangent the upper input \(1/.78\) still reduces below .421. For \(A=e^{-x}\) the denominators \(1-sA\sin\chi\) and \(1+A^2-2sA\sin\chi\) are at least .78 and .952. Their absolute errors are below \(5\cdot10^{-15}A\) and \(3.6\cdot10^{-14}A\), respectively. Dividing the numerators as in 05-shift gives error below \(2\cdot10^{-13}A\) in each scalar profile.

Here \(\sum A\le2.02e^{-h}\) and \(h\le22\pi/3\). Any discarded terms in the node series have \(x-h>30.9\) including the indices outside \([-10,11]\), since \(11\cdot2.375\nu>54\). Their exponential sum is at most \(8\cdot10^{-14}e^{-h}\). Both profiles are bounded by \(2.6A\). Including the factor \(1/(2\pi)\), unit directions and accumulation gives absolute Euclidean error below \(2\cdot10^{-13}e^{-h}\) in both the relative-to-vertex position and the derivative divided by \(T\). The offset has additional error below \(10^{-15}\).


In packing positions take the maximum of zero and one less than the scaling exponent of 05-green-integer, ensuring \(0\le s_{\rm pack}\le34\), \(2^{s_{\rm pack}}e^{-h}<1.001\). Scaled components are checked to be below one in magnitude. Unscaled components have magnitude below one also after the vertex offset, by \(2.6\cdot2.02/(2\pi)+.22/(\pi\sqrt3)<1\). The labels have the same bounds as before. A translated label difference of zero implies equal sector indices modulo three because the three \(V_r\) represent distinct half-lattice classes. Thus the offsets cancel even between different triangles. The error in either kind of chord is below \(10^{-12}\) in the units used for its squared norm.

The inner loop now uses the logarithms through power 15 and ten lattice coefficients of 05-shift. The numbers in the array ca are obtained by the integer shell sum in that note. The identical calculations apply, since the checks still impose regular squared norm below .44 and singular squared norm above \(10^{-6}\). They give a singular error below \(1.1\cdot10^{-9}\), regular error below \(3\cdot10^{-10}\), sine log error below \(4\cdot10^{-10}\) and diagonal error below \(10^{-10}\). Before multiplication by cosine a term has magnitude below 50 by these norm checks, the scaling exponent bound and the sine grid. A row has magnitude below \(3312\cdot51\cdot2^{56}\) in the accumulated integer units, including partial sums. Shifts by 16 and 15 restore scale \(2^{-40}\) for one row or twice one row respectively. Even the doubled rows fit by this bound before the looser check against \(2^{80}\).


Using fewer than 1700 dyadic additions of weighted rows, the error contribution from cosine multiplication, final row truncations, sums, normalizing and printing is below \(10^{-10}\) per normalized output. Indeed absolute sums before the final factor \(4\pi/\sqrt3\), after division by \(N^2/6\), are below \(4\cdot51\). The row shifts lose at most \(2^{-40}\) per row. This gives node error below \(5.3\cdot10^{-8}\). In propagating node errors to the whole panel, the even interpolation in \(\chi\) has norm at most \(\sqrt{48}\), by regarding it as ordinary interpolation in \(2(\chi/.22)^2-1\) with 24 nodes. Thus the propagated error is below \(5.3\cdot10^{-8}\sqrt{40\cdot48}<2.33\cdot10^{-6}\). The angular and interpolation errors above give the stated total.

For the analytic checks use the formal arithmetic of 05-shift. In fact the pulse routine germ is identical. Its arrays represent the expansion at \(z=\chi=0\) with the radii included in each coefficient. The denominator is \(1+A^2-2A\sin\chi\) at \(A=\exp(-x(1+z))\). The two quotients are the pulse and the derivative of the primitive with respect to \(\chi\), the latter with numerator \(2A^2-2A\sin\chi\). Integrate in \(\chi\) and use \(-xf_s\) as the \(z\)-derivative at \(\chi=0\). The multiplier \(1+z\) in the angular derivative accounts for division by the fixed midpoint \(t\). Negating the odd columns handles \(s=-1\).


The coefficient one-norm error per pulse array or primitive array is below \(2\cdot10^{-10}e^{-.96x}\), by the formal division estimate in 05-shift. Now
\[
       \sum_j e^{-.96 x_j}\le
       2e^{-.96 h}/(1-e^{-.96 t\nu})<5.2 e^{-h}.
\]
The omitted terms have \(x>76.99\), so even the majorant \(10(1+x)e^{-.96x}\) for their primitive arrays sums to less than \(10^{-16}e^{-h}\). The error after directional summation, apart from the linear offset, is below \(10^{-8}e^{-h}\). To account for summing into the offset, separate its identical stored value on equal vertex classes. It has absolute error below \(10^{-17}\) in norm, and component sum below .07. Up to 58 additions per component incur an additional absolute one-norm error from this offset of at most \(60\cdot.07\cdot4\cdot10^{-18}<2\cdot10^{-17}\). Both errors together are below \(4\cdot10^{-7}e^{-h}\) since \(h\le22\pi/3\).

Finally the scaling exponential has coefficient norm at most \(\exp(.04\cdot22\pi/3)<2.52\) and coefficient errors below \(10^{-12}\) in norm. As in 05-shift at most 36 coefficients with at most six products apiece are used. Combining the preceding errors at both endpoints, including the absolute component sums, costs less than \(10^{-5}e^{-h_0}\) in the scaled test and \(10^{-5}\) in the unscaled test. The same estimate applies to the constant term and its length by the Euclidean triangle inequality. This justifies the slack in the scaled test and the unscaled change, including the tail above. The slight rounding slack on the lower bound for the center length is immaterial since the argument only requires \(.003e^{-h_0}\).


## Reproduction

The complete 57-panel run with Apple Clang 16 took 23 minutes 16 seconds. SHA-256 of the program was
`1d6dafd72d27976be97fdc135671bf81dee4a0896a0944aff7e14716688768a4`
and of the output
`0b5e3f64a20bebc8a3865994e8654855a9b7e3d7df8df36da74f755a2471f416`.
