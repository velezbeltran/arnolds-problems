# [1970-6](../../../catalog/1970/1970-6.json) · A dual test on a disk of regular trajectories

29 December 2026. Candidate sufficient condition for a finite-frequency test, with one rigorous integer certificate subject to review. This treats an interior example in the tied-leader triangular case with a secondary saddle. It does not classify the entire family. See [18-turn](18-turn.md) for the regular-circle argument and [18-index](../proofs/18-index.md) for the geometric implication.

## A finite polynomial inequality

Let \(H\) be real on a flat torus with \(-\Delta H=H\).
Put \(W=-iJ\nabla H\cdot\nabla/\gamma\) where \(\gamma>0\).
At physical frequency \(\gamma\nu\), the temporal index divided by \(\gamma^2\) for an input \(q\) is
\[
 \|\nabla Q\|^2-\Re\langle Q,Wq\rangle,\qquad Q=(W+\nu)q.
\]
Use area averages. A negative value gives a negative compact time test by smooth time cutoff, taking real or imaginary part. By the fixed-initial-point argument of the paper this suffices for bounded gaps of conjugate times.

Suppose \(D=\{H>H_*\}\) is a disk with just one critical point, an elliptic center, and regular boundary. Suppose its scaled flow has angular frequency greater than \(\nu>0\) at the boundary and in the limit at the center. For smooth complex polynomials \(q,P,A\), set \(F=(H-H_*)_+P\). The following suffices:
\[
 \mathcal T=\|\nabla(Q+F)\|^2-\Re\langle Q+2F,Wq\rangle
 +\Re\langle WA,(W+\nu)A-2F\rangle_D<0.                     \tag{1}
\]
Here the subscript restricts integration to the disk, keeping the same normalization.

Indeed if the angular frequency reaches or goes below \(\nu\), there is an interior positive local minimum \(\Omega_0\). In smooth action-angle coordinates near that circle, fix an output with smooth cutoff equal to one there and angular harmonic on which \(W=-\Omega\). For frequencies \(\nu'<\Omega_0\), solve by division. Its negative term involves \(-\Omega/(\Omega-\nu')\) and goes to minus infinity as \(\nu'\uparrow\Omega_0\), since \(\Omega-\Omega_0=O(|I-I_0|^2)\) in action \(I\).

Otherwise \(V=W/(W+\nu)\) on \(D\) is bounded nonnegative on \(L^2\) by angular Fourier decomposition, since all nonzero orbit frequencies in absolute value exceed \(\nu\) uniformly. Every \(C^\infty\) output supported on a compact regular subannulus is exactly attainable by division on angular modes, smoothly with the same radial support. Approximate \(F\) by these outputs in \(H^1\). This uses its zero trace at the boundary and logarithmic cutoff of the center. Adding the corresponding inputs to \(q\), their index tends to
\[
 \|\nabla(Q+F)\|^2-\Re\langle Q+2F,Wq\rangle-\langle F,VF\rangle_D.
\]
Apply positivity of \(V\) to \(F-(W+\nu)A\) inside \(D\), yielding the upper bound (1). The large loss of derivative in approximately inverting the transport close to resonance never enters this inequality. The same argument permits several disjoint disks, with either sign of \(H-H_*\) provided the boundary value is subtracted on each disk.

## Example and integer encoding

Take physical coordinates \(x=2s,y=2t/\sqrt3\), torus generated in \(s,t\) by \((\pi,\pm\pi)\). Let
\[
 H=2\cos s\cos t+h\cos2s-k\sin2s,\quad
 h=.77,\qquad k=.15.
\]

Use \(H_*=1/5-h,\ \gamma=\sqrt3/2,\ \nu=.40612159\).
In \(-\pi/2<s<\pi/2\) the only possible critical point of \(D\) is on \(t=0\), because \(H+h\le0\) at \(t=\pi\) by \(h^2+k^2<1\). Here
\[
 \sin s(1+2h\cos s)+k\cos2s=0
\]
forces \(|\sin s|\le k\), where the left side strictly increases. It has one zero there. This gives the required center, with limiting squared frequency
\(\cos s(\cos s+2h\cos2s-2k\sin2s)>1\).
At the vertical seams \(H+h=0\). In \(z=\tan s\) notation the disk is \(a<z<b,\ |t|<t_0\) with
\[
 \cos t_0=(10z^2+15z-67)/(100\sqrt{1+z^2}),
 \quad R_4(z)=4(1+z^2)-(10z^2+15z-67)^2/2500
 =\tfrac1{25}(z-a)(b-z)((z-u)^2+v).
\]
Indeed \(a,b\) are roots in \((-13,-11),(8,10)\), hence \(u=-(3+a+b)/2,\ v=(10000-67^2)/(-100ab)-u^2\).
Bisection gives \(|u|<.2,\ .45<v<.55\). The real roots are simple with \(t_0=0\) there.

Run from the repository root

    python3 work/1970-6/experiments/16-kink.py

The [script](../experiments/16-kink.py) reads [integer coefficients](../experiments/16-kink.txt) in rows \(m,n,q,P,A\), the last three in units \(10^{-8}\) multiplying
\(e^{int}\cos(ms)\) for \(m\ge0\), and \(e^{int}\sin(|m|s)\) otherwise.

With \(d=10^8\) the resulting exponential coefficients have denominator \(2d\). In these variables
\[
 W=-i\left(\cos s\sin t\,\partial_s
 -(\sin s\cos t+h\sin2s+k\cos2s)\,\partial_t\right).
\]
The routine mul applies either \(dW\) or \(d(H-H_*)\). Write \(Z=-4\Delta\), diagonal \(m^2+3n^2\). Integration by parts using the boundary trace of \(F\) gives (1) as one fourth the sum of the full-torus real integral of \(\bar Q(ZQ-4Wq)\) and the disk real integral of
\[
 \bar F(ZF+2ZQ-8Wq-8WA)+4\overline{WA}(W+\nu)A
\]
where \(ZF\) is evaluated solely on the interior. The integer denominator for this entire sum including its factor \(1/4\) is \(S=4(2d^2)^2\). The script folds the sign of \(n\) by reflection in \(t\), and the sign of \(m\) by conjugation under a real part. It checks the folded numerator coefficients \(C_{mn}\) have \(m\le60,n\le31,\sum(|\Re C|+|\Im C|)<100001S\).

## Boundary frequency and disk moments

Put \(z=(a+b)/2+(b-a)\cos\theta/2,\ w=(b-a)\sin\theta/2,\ A_0=1+z^2,\ R=\sqrt{(z-u)^2+v}\). On \(0<\theta<\pi\), \(\sin t_0=wR/(10\sqrt{A_0})\). The scaled flow satisfies \(\dot z^2=R_4(z)/4\). By symmetry the angular frequency is
\[
 \frac1{2\operatorname{avg}_\theta(5/R)}.
\]

The normalized disk integral of \(e^{ims+int}\) is
\[
 \frac1\pi\operatorname{avg}_\theta
 \left(\frac{w}{A_0}e^{ims}
   \begin{cases}\sin(nt_0)/n&n>0,\\ t_0&n=0.\end{cases}\right)
\]
Indeed the normalized area in \(s,t\) is \(ds\,dt/(2\pi^2)\). Both averages use a full period after odd continuation of \(t_0\), hence one may double the interior nodes in \((0,\pi)\) and count endpoints once.

Both integrands extend holomorphically to \(|\Im\theta|\le1/25\). Here are explicit bounds. Even up to \(.045\), \(|\Im z|<.52,\ |z|<13.1,\ |w|<12\), so \(|A_0|\ge .72,\ |R|>.14\), taking the square roots positive on the real line. The analytic functions \(e^{\pm is}=(1\pm iz)/\sqrt{A_0}\) have modulus \(<1.8\) by taking the ratio of the linear factors. Also \(|\cos t_0|<2.5\) by its rational formula using \(|z|^2\le1+|A_0|\). Hence \(e^{\pm it_0}=\cos t_0\pm i wR/(10\sqrt{A_0})\) are mutually inverse, of modulus \(<6\). Take the analytic logarithm extending the real angle, which returns to zero and is periodic. On the smaller strip Cauchy's bound gives \(|t_0'|\le6^2/.005\) and hence \(|t_0|<400\) by vertical integration. Both displayed integrands are thus bounded by \(10^{44}\) there (\(17\cdot1.8^{60}6^{31}<10^{44}\)).

By shifting contours for the Fourier coefficients and summing the nonconstant multiples of \(N=4096\), the equally spaced average errors are at most \(2\cdot10^{44}/(\exp(N/25)-1)<10^{-26}\).

All real-node arithmetic uses integers with scale \(B=2^{180}\). For reproducibility the following loose absolute errors are in units \(1/B\).

* Bisection endpoints are within one, \(u\) within two, and \(v\) (stored at scale \(B^2\)) within 100 such units by the displayed formula. This also verifies the strict bounds above, with slack exceeding \(10^{-4}\).
* The ten cosine half steps from zero cost at most 20 total by derivative bounded by one on this range. The sine square root then costs less than \(10^5\), since the sine exceeds .001. Repeated complex multiplication adds at most two rounding units per step besides the initial perturbation of a unit multiplier, so all grid nodes cost less than \(10^9\).
* Thus \(z,w\) cost less than \(10^{11}\), \(A_0,\sqrt{A_0},R\) less than \(10^{14}\) by \(A_0\ge1,R>.66\), and each of \(5/R,e^{is},\cos t_0,\sin t_0,w/A_0\) less than \(10^{18}\). Integer powers through order 60 of the two unit complex phases cost less than \(10^{21}\) in absolute error, by telescoping. For \(t_0=2\arctan(\sin t_0/(1+\cos t_0))\) the denominator is at least .25. The initial quotient costs less than \(10^{21}\). Each of the five half-angle steps for arctangent is Lipschitz with constant at most one and rounds within ten units. At absolute value at most \(1/8\) the 36-term alternating series remainder before rescaling is less than one unit. The floor recurrence for powers costs at most two per step since its ratio in modulus is at most \(1/64\).

* The angle and Machin formula \(\pi=16\arctan(1/5)-4\arctan(1/239)\) therefore cost less than \(10^{24}\) each. The per-moment integrand errors are less than \(10^{27}/B\) in ordinary units, since real-node \(w/A_0\) is bounded by 12 and the absolute angles by \(\pi\). The integer sum over coefficients is done before the final floor in each node. This floor loses less than \(1/(SB)\) after normalization. Even including the coefficient sum, division by \(\pi\), taking the frequency reciprocal (\(5/R>1/4\) on real nodes), and trapezoidal errors, both errors before final decimal flooring are below \(10^{-16}\).

The output integers, at scale \(10^{10}\), are \(4061215922\) for the frequency and \(-1295944\) for (1). They prove both strict inequalities. Smooth dependence of a fixed negative compactly supported test also gives an open neighborhood in the two shape parameters. The verifier only needs the displayed integer input. It was found by minimizing (1) numerically with a small regularizing quadratic penalty on the Fourier coefficients.
