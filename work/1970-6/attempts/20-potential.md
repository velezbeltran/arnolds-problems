# [1970-6](../../../catalog/1970/1970-6.json) · Local Green comparison at the critical triangular phase

29 December 2026. **Candidate supporting argument.** I compare the two rows of [18-critical](18-critical.md) with their Gaussian regularizations. This calculation gives the constant terms independently of the Fourier lattice evaluation and the construction imposing all other traces. Use its notation including \(a_\omega,b_\omega,a_0,b_0,S,D,J,V,B_0,C,d,\kappa,T_0,T\). In particular \(b_\omega\) uses truncated **straight edges**, \(a_\omega\) an actual rounded turn. Let \(M_\omega\) be the \(2\times 2\) matrix of row pairings through \(S\), for example \((M_\omega)_{12}=a_\omega S b_\omega^*\). Let \(N_s\) be the corresponding matrix on \(a_0,b_0\), multiplying the summand for spatial frequency \(\xi\) by \(e^{-s^2|\xi|^2/2}\) once in the pairing. Then
\[
 M_\omega=\frac1\omega\operatorname{diag}(g_a,g_b)
 +\lim_{s\downarrow0}\left[N_s-
 \operatorname{diag}\big(H_a(\log(C/s)+\bar c),H_b(\log(C/s)+c_b)\big)\right]+o(1),
\]
where
\[
 H_a=\frac{B_0}{3\kappa^2}\frac{5\pi^2}{12},\quad H_b=B_0/3,\quad
 c_b=(\gamma-\log2)/2,\quad
 c_m=-\frac{\gamma+\log2}{2}-\psi(m/2)-\frac1m .
\]
Here \(\gamma\) denotes Euler's constant, \(\psi\) the digamma function, and \(\bar c\) averages \(c_m\) with weights \((1+\mathbf1_{3\mid m})/m^2\) on positive odd integers. Thus \(c_1=(\gamma+3\log2)/2-1,\ c_{m+2}=c_m-1/m-1/(m+2)\). All the same comparisons hold with the inverse Laplacian on mean-zero functions. Smooth or \(L^2\) bulk charges added to either source have ordinary limiting pairings, with no change to these subtractions.

## Local models

Write \(\epsilon=\omega/\kappa\). Fix a small physical radius \(h\) independent of \(\epsilon\). Each of the three saddle disks has the following leading models for its two charges, in coordinates centered at the saddle. Unit phases multiplying each charge within each disk will be suppressed. Their values do not enter because the local mixed pairing vanishes. The logarithmic kernel below is \(-\log|z-z'|\), with the global factor \(B_0\) restored at the end.

* The hexagonal contribution is
\[
 \frac1{6\kappa}\int_{-L}^{L}e^{i\epsilon x}
                  (\delta_{z(x)}-\delta_{-z(x)})\,dx,\qquad
 z(x)=\rho(\lambda e^x+\bar\lambda e^{-x}),\quad
 \lambda=e^{i\pi/3},\quad
 \log\rho=\log C-T_0/\epsilon+o(1),\quad L=\log(h/\rho).
\]
A rotation or reflection is understood. Its limiting charge consists of four rays with measure \(dr/r\) on \(0<r<h\), weights \(e^{\pm iT_0}/(6\kappa)\) on \(\lambda,\bar\lambda\) respectively, and negative weights on their antipodes. Sum the contributions at equal radii before integrating.
* The straight-edge charge has four rays in opposite pairs on the same two lines. Put \(r=C e^{-T/\epsilon+x}\), \(0<x<L_b=T/\epsilon+\log(h/C)\). Its density on each ray is \(\epsilon e^{\pm i\epsilon x}\,dx/(12\sin T)\), with one sign per pair. Indeed at vertex \(j\) the incoming and outgoing limiting phases after factoring out \(\bar e_j\) are \(\bar\zeta e^{iT}=\zeta e^{-iT}=1\). Its radial projection is \(\epsilon\cos(\epsilon x)\,dx/(3\sin T)\). Its limiting charge is one third of a unit atom.
* The mixed pairing is zero by central inversion, including for the limiting charges with isotropic Gaussian regularization.

Here are details on errors in the models. In a saddle chart choose smooth Morse coordinates \(X,Y\) with coordinate tangents the two unit rays of a hexagonal passage, so the physical map is its invertible linear part plus \(O((|X|+|Y|)^2)\). The energy displacement equals a positive constant times \(XY\), and the time element is \((1+O(|X|+|Y|))\,dx/\kappa\) on \(X=\pm\rho e^x,\ Y=\pm\rho e^{-x}\). This follows by the area Jacobian, or by linearizing at the saddle with rates \(\pm\kappa\). Signs and labeling can be chosen so time increases with \(x\). Up to the radius \(h\) the time error measured from \(x=0\) is \(O(\rho e^{|x|})\). To match to a section, cut at physical radius \(E^{1/4}\), where \(E\) is the resonant level displacement in absolute value and \(\rho\asymp\sqrt E\). The chart gives elapsed dimensionless time \(\log(E^{1/4}/\rho)+O(E^{1/4})\) to this cut. The remaining time is \(\log(C/E^{1/4})+O(E^{1/4})\) by the edge primitive in [18-critical](18-critical.md) and the \(O(E/r^2)\) time-density comparison in [18-hex-low](18-hex-low.md). Summing the twelve half-visits gives the asserted \(\log\rho\) with error \(O(E^{1/4})\), and opposite turn phases agree up to sign with error \(O(\epsilon E^{1/4})\). Endpoint displacements in \(x\) at radius \(h\) are \(O(h)+o(1)\). For the straight-edge row use \(x=T/\epsilon-\kappa|t|\) directly. The true radii differ relatively by \(O(r)\) from those in the model, by a smooth change tangent to identity along each ray. This change extends smoothly on the disk by changing the two independent ray coordinates separately, using the signed exponential parameter at each endpoint from the analytic primitive.


For precision, the replacement in each local logarithmic integral costs \(o_{\epsilon\to0}(1)+O(h(1+|\log h|))\) for fixed small \(h\). The following estimates justify that assertion even though the angular row has growing total variation.

1. Partition into pieces of unit logarithmic length inward from the outer endpoints, splitting either side of the turn. At depth \(j\) the radius is comparable to \(r_j=h e^{-j}\), the angular total variation per piece is bounded, and its paired mass is \(O(r_j+\epsilon E^{1/4})\), including endpoint truncations of length \(O(h)+o(1)\) at \(j=0\). The straight-edge total variation per piece is \(O(\epsilon)\), bounded in sum. After rescaling to unit size each piece is a uniformly regular arc with uniformly bounded density per unit arclength. For the turned arc this follows from the two independent directions and the nonvanishing derivative of the rescaled hyperbola, including the innermost interval. Any exponentially small phase discrepancy times a polynomial in \(1/\epsilon\) tends to zero.
2. For comparable sizes, the common change in the same-row logarithm is \(O(r_j)\) by the derivative bound of a map tangent to identity. For the mixed logarithm the two maps may differ. In rescaled coordinates their displacements are \(O(r_j)\). On either rescaled arc the parameter length inside a ball of radius \(u\le1\) is \(O(u)\) by the preceding regularity and monotone projections on a bounded number of pieces. Hence the change integrated against the other arc is \(O(r_j(1+|\log r_j|))\), by integrating the logs at distance \(O(r_j)\) and bounding the change by \(O(r_j/u)\) farther out. The same bound covers density errors, since the unscaled constant is \(O(1+|\log r_j|)\). Summation gives the stated cost.
3. For \(r_j\) much larger than \(r_k\), separate the logarithm of the larger point's radius and a remainder \(O(r_k/r_j)\). The radius term uses the smaller piece's paired mass if angular. Thus its error summed over \(j<k\) is bounded by a constant times \(\sum_k(1+k)(1+|\log r_k|)r_k\) plus exponentially small errors if the smaller piece is angular. If the smaller piece is straight, use its bounded summed variation and the larger point's \(O(r_j)\) density and relative position errors. The change in the remainder under the two maps is \(O(r_k)\), by differentiating the logarithm of the ratio, and density changes give the same bound. The sums converge with the stated cost. Endpoint changes at \(j=0\) use the same estimates with their length in place of the density error.

The limiting ray replacement for \(N_s\) follows by the same bounds. Indeed on each straight limiting line the true limiting angular density differs by \(O(dr)\), with no remaining location error. The Gaussian-smoothed logarithm has size \(O(1+|\log(|z|+s)|)\) and derivative \(O(1/(|z|+s))\) locally by radial integration. An atom paired with an \(O(dr)\) error also costs \(O(h(1+|\log h|))\).

All contributions outside the same-disk logarithmic comparisons have matching limits. On fixed smooth tests this follows by pairing opposite angular pieces, with tails bounded by \(O_\alpha(h^\alpha)\) for a unit Hölder test of exponent \(0<\alpha<1\), up to exponentially small errors. This gives uniform Fourier growth \(O_\alpha((1+|\xi|)^\alpha)\), so the \(O(|\xi|^{-4})\) correction to the inverse Laplacian and pairings with \(L^2\) bulk charges converge by summation or Cauchy–Schwarz. For the inverse Laplacian subtract localized logarithms leaving a smooth kernel. Away from the saddles the arcs have bounded densities, converge on compact subarcs and have uniformly integrable logs by the ball bound in step 2. This also handles points straddling a disk boundary for fixed \(h\). Points well inside a disk paired with separated points are covered by the smooth-test argument applied in each variable. Thus it suffices to compute the two model differences and then send \(h\) to zero.

## Turned and straight logarithmic energies

For the angular row, pairing both antipodes gives twice
\[
 \log\left|\frac{z(x)+z(y)}{z(x)-z(y)}\right|
   = U(x-y)+W(x+y),\quad U(v)=\log|\coth(v/2)|,\quad
 W(v)=\log\left|\frac{1+\zeta e^{-|v|}}{1-\zeta e^{-|v|}}\right|.
\]
This is exact by factoring the exponentials. Both kernels are even and integrable with all nonnegative moments. Integrating the right side against \(e^{i\epsilon(x-y)}\) on \([-L,L]^2\) gives
\[
 \int_{\mathbb R}\left[(2L-|v|)\cos(\epsilon v)U(v)
        +\frac{\sin(\epsilon(2L-|v|))}{\epsilon}W(v)\right]dv+o(1)
\]
by exponential decay. The corresponding exponential series are \(2\sum_{m>0\ {\rm odd}} e^{-m|v|}/m\) with extra factor \(\cos(2\pi m/3)\) for \(W\). Thus \(\int U=\pi^2/2,\ \int W=-\pi^2/6\). Multiplying by \(1/(18\kappa^2)\), the result per vertex is
\[
 \frac{2T_0\pi^2/2-\sin(2T_0)\pi^2/6}{18\kappa^2\epsilon}
 +\sum_{m>0\ {\rm odd}}\frac{b_m}{m^2}
       \left(\log(h/C)-\frac1{2m}\right)+o(1),\quad
 b_m=\frac4{9\kappa^2}(1+\cos(2T_0)\cos(2\pi m/3)).
\]
In particular the first term times \(3B_0\) is \(g_a/\omega\), and \(3B_0\sum b_m/m^2=H_a\).

For the straight-edge row replace the logarithm by \(-\log\max(r,r')\). The leftover is bounded in absolute value by \(-\log(1-e^{-|x-y|})\), integrable in the difference, so costs \(O(\epsilon^2 L_b)=o(1)\). The resulting energy is
\[
 \frac19\left[-\log h\left(\frac{\sin(\epsilon L_b)}{\sin T}\right)^2
       +\int_0^{L_b}\frac{\sin^2(\epsilon x)}{\sin^2 T}\,dx\right]
 =\frac19(J/\epsilon-\log C)+o(1).
\]
Here \(\int_0^T\sin^2x\,dx/\sin^2 T=J\). The first term times \(3B_0\) is \(g_b/\omega\). The Gaussian-smoothed atom energy per vertex is \((\log(1/s)+c_b)/9\), since squared radius divided by \(2s^2\) has exponential law of mean one.


## Gaussian angular energy

For the limiting angular rays the sum of squared Fourier coefficients of the four angular masses in modes \(m,-m\) is precisely \(b_m\) above for odd \(m>0\), and zero for even \(m\). Use the Fourier transform of the planar fundamental solution \(-\log |z|\), with multiplier \(2\pi/|\xi|^2\) on mean-zero sources in the convention \(e^{-i\xi\cdot z}\). Angular Parseval and the [Jacobi–Anger expansion](https://dlmf.nist.gov/10.12) give the per-vertex smoothed energy as \(\sum b_m I_m\), with
\[
 I_m=\int_0^\infty e^{-s^2 k^2/2}
     \left|\int_0^h J_m(kr)\,\frac{dr}{r}\right|^2\frac{dk}k .
\]
One can first truncate the radii away from zero and then pass to the limit at fixed \(s\) since angular cancellation bounds the Fourier transform by a constant times \(kh\). The heat regularization on the torus agrees locally up to vanishing errors for localized planar logarithms, by periodization of the Gaussian.

Put \(g(t)=J_m(e^t)\), \(F(t)=\int_{-\infty}^t g(u)\,du\). For fixed \(m\), \(g\) has exponential tails by the small and large argument Bessel estimates. The [Bessel Mellin transform](https://dlmf.nist.gov/10.22.E43) yields
\[
 G(z)=\int e^{zt}g(t)\,dt
 =2^{z-1}\frac{\Gamma((m+z)/2)}{\Gamma(1+(m-z)/2)},\quad
 A=G(0)=1/m,\quad G'(0)=A(\log2+\psi(m/2)+1/m).
\]
On the imaginary axis \(|G(iu)|^2=1/(m^2+u^2)\), so the autocorrelation is \(e^{-m|v|}/(2m)\). Consequently
\[
 2\int t g(t)F(t)\,dt
  = A G'(0)+\frac12\iint |t-v|g(t)g(v)\,dt\,dv
  = A G'(0)+\frac{1}{2m^3}.
\]
Set \(t=\log(kh)\) in \(I_m\). Subtract \(A^2\mathbf1_{t>0}\) from \(F^2\). The subtracted step integrated against the cutoff is \(A^2(\log(h/s)+(\log2-\gamma)/2)+o(1)\) by the exponential integral at zero. The remaining integral tends by parts to \(-2\int t gF\). Combining gives
\[
 I_m=m^{-2}(\log(h/s)+c_m-1/(2m))+o(1).
\]

To pass through the sum, write \(E_m=F-A\mathbf1_{t>0}\). Its Fourier transform is \((G(-iu)-A)/(iu)\). Both this transform and its first derivative have \(L^2\) norms \(O((1+\log^2(2+m))/m)\). Indeed the [digamma series](https://dlmf.nist.gov/5.7.E6) split at \(2|z|+2\) gives \(|\psi(z)|=O(\log(2+|z|))\) on \(\Re z\ge1/2\), and its derivative is bounded by absolute summation. Use the resulting second derivative bound for \(G\) on \(|u|\le1\) in Taylor's formula. For \(|u|>1\) use \(|G(-iu)|\le1/m\) and the logarithmic derivative bound \(O(\log(2+m+|u|))\), divided by \(|u|\). Plancherel and weighted Cauchy–Schwarz with weight \(1+t^2\) give the same bound for \(\|E_m\|_1+\|E_m\|_2\). Hence the integrated absolute error after step subtraction is \(O((1+\log^4(2+m))/m^2)\), summable. Comparing the two formulas cancels the \(1/(2m)\) terms as well as the cut radius. The ratios of \(b_m\) give the stated weights for \(\bar c\). This proves the claimed comparison.

