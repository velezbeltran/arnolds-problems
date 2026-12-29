# [1970-6](../../../catalog/1970/1970-6.json) · Speed charts in complex strips

29 December 2026. **Candidate auxiliary bounds.** In the basic equilateral case use [20-rapid](20-rapid.md), including its notation for each triangle. The real parametrization there works on the enlarged rectangle
\[
              0<\Omega\le .42,\qquad |\phi|\le .22 .
\]
I also get a holomorphic chart in \(v=\log\Omega,\phi\), including
\[
    e^{\Re v}\le .42,\qquad |\Re\phi|\le.22,\qquad
    |\Im v|/.04+|\Im\phi|/.08\le1.                              \tag{1}
\]
For the two-component physical position \(P(\theta)\) and every real angle in this chart,
\[
        |\Im P|\le4(|\Im v|+|\Im\phi|) .                        \tag{2}
\]
Take the Euclidean norm. On the real rectangle with \(\Omega\ge.03\), [20-rap.h](../experiments/20-rap.h) supplies a dyadic evaluation. These statements concern the position and its parametrization only.

## Jacobian estimates

Use \(\eta=\log T\), \(\delta=2\pi T/m\), \(h=\gamma\) of 20-rapid. Continue \(g\) and its Schwarz reflection \(g^\#\) by (1) there, with \(p=e^{-\delta}\) and replacing \(i\) by \(-i\) for the latter. Put \(R=(g+g^\#)/2,\ S=(g-g^\#)/(2i)\). The forward map and its differential are
\[
 v=\log d+\log\cos\chi+R-\eta,\qquad
 \phi=h\chi+3S,\qquad
 J=\begin{pmatrix}R_\eta-1&R_\chi-\tan\chi\\
                3S_\eta&h+3S_\chi\end{pmatrix}.
\]


Set \(\delta=X(1+iY)\). Throughout the following two domains take \(|Y|\le.08,\ |\Im\chi|\le.11\), with
\[
\begin{array}{c|cc|cc}
 &X\ge&|\Re\chi|\le&\delta_{\rm real}\ge&|\chi_{\rm real}|\le\\\hline
 H&2.25&.32&2.40&.22\\
 T&3.65&.36&4&.25
\end{array}
\]
Here H denotes the hexagon, T either triangle, and the last two columns indicate the smaller real starting domains. I use the following componentwise absolute bounds, also obtaining \(h\Re J_{22}>0\),
\[
      |J^{-1}|\ \le\
      \begin{cases}
        \begin{pmatrix}1.10&.50\\.49&1.10\end{pmatrix}&H,\\
        \begin{pmatrix}1.40&.62\\.40&1.33\end{pmatrix}&T.
      \end{cases}                                                \tag{3}
\]
The finite checks below verify (3) and two real boundary comparisons. On the real starting domains at the \(\chi\) endpoints, \(|\phi|>.22\). On the lower \(\delta\) boundary wherever \(|\phi|\le.22\), the speed exceeds .42. The sign of \(J_{22}\) therefore gives unique inversion at fixed real \(T\) for the indicated real phases. At fixed real phase \(v\) decreases in \(\eta\) because the derivative is \(\det J/J_{22}\), nonvanishing and limiting to \(-1\). This gives the real solution uniquely. At the symmetric small speeds the parameters agree with the physical ones by 20-rapid. Continuing first in speed and then phase as there, the strict boundary comparisons prevent any exit by the physical parameters. The smallest center speed on this phase range exceeds .63.


To reach (1) continue from the real part along the straight imaginary segment by the complex inverse function theorem. The total changes of \(\eta,\chi\) are bounded by \(.044,.088\) on H and by \(.056,.1064\) on T. These bounds are strict within the larger domains. For example \(4e^{-.056}\cos(.056)>3.65\) and \(\tan(.056)<.08\). Thus continuation closes by compactness along each finite segment. The resulting function is locally holomorphic, since each nearby endpoint is reached by a path close to the original, covered by its finite chain of inverse neighborhoods with the same initial real branch.

## Physical position

The partial derivatives satisfy
\[
               |P_\eta|<1.85,\qquad |P_\chi|<1.95               \tag{4}
\]
on the two larger domains, using the Hermitian length in two coordinates. From (3) the derivative lengths in \(v,\phi\) are each below four, giving (2). For the negative triangle use \(-P_+(\theta;T,-\chi)\), with any fixed lattice translation and with the angle shift by \(\pi\) if starting at the maximum.

Here are formulas for the check. Put \(\nu=2\pi/m\). Reduce the angular point to \(0\le\theta\le\nu/2\). For triangles use rotations and reflections. On H one may in addition use simultaneous negation of position and phase with angle shift by \(\pi\). This negates \(\chi\) at fixed \(T\). The symmetries follow either by the real flows followed by analytic continuation, or directly from the profiles. Identify a real unit vector \(v_j\) by its complex representative \(ih e^{-ihj\nu}\). Use \(x_j=T|\theta-j\nu|\), \(w_j=e^{-x_j}\), \(\sigma_j=\operatorname{sign}(\theta-j\nu)\) positive at zero, and \(s_j=t_j\) of 20-rapid.


By differentiating the step and primitive formula in that note,
\[
\begin{split}
 P_\eta&=-\sum_j \frac{\sigma_j v_j}d
     \frac{2w_j x_j\cos\chi}{1+w_j^2-2s_j w_j\sin\chi},\\
 P_\chi&=\left(-2h/3,-h/d\right)+
     \sum_j \frac{\sigma_j v_j}d
     \frac{2w_j(s_j w_j-\sin\chi)}{1+w_j^2-2s_jw_j\sin\chi}.
\end{split}                                                     \tag{5}
\]
Indeed the step vertex on this sector has derivative \(4h e_3/3\), obtained by cyclically shifting through two steps on H with clockwise rotation, or one step on T with counterclockwise rotation. The derivative of the lift mean disappears from \((2/3)\sum e_j u_j\). The pulse at zero uses the difference of the second and third covectors and the subsequent pulses rotate accordingly. The tails converge normally and the denominators do not vanish by \(|\cosh x_j|\ge1>|\sin\chi|\), since \(|\Im x_j|\le.08\Re x_j\).

## Finite strip certificate

Run [20-hol.cpp](../experiments/20-hol.cpp), for example

    clang++ -O3 -std=c++20 -Wall -Wextra -Werror \
      -fsanitize=undefined -fno-sanitize-recover=all \
      work/1970-6/experiments/20-hol.cpp -o /tmp/hol20
    /tmp/hol20

Use enabled assertions, usual 32-bit int, 64-bit long long and signed 128-bit extension. On Apple Clang 16 the counts were 2559, 9561 for the position tests on T,H and 343252, 59799 for (3), with code SHA-256 prefix 48d3acec6ee8.


All tests use rectangular intervals with endpoints in units \(2^{-38}\), widening integer divisions by one unit on both sides and rounding products by signed shift after multiplication in 128 bits. The endpoint guard \(10^6\) in ordinary units leaves room for the two-term additions and for all scaled products before their final shift. The squares use the nonnegative lower bound on absolute value. The small integer and bisection operations are on indices below \(10^5\) or stored endpoints, whose differences times six remain in signed range on these boxes. The constants for \(d,\pi\) enclose their values by squaring or the alternating arctangent series at \(1/5,1/239\) in Machin's formula. Branch choices of the subdivisions only affect the mesh.

The routine exp0 uses the degree-16 exponential polynomial through radius \(\sqrt{.8}\) with one unit for the tail, since \(3(.9)^{17}/17!<2^{-38}\). For the factor \(e^{-x}\), pulse uses the same rule after dividing the real component by 32 and squaring back. For \(\Re x\ge24\) use \(e^{-24}<12\cdot2^{-38}\). The oscillatory part uses division by four and squaring or simply the unit bound in modulus. For real boundary tests the log routine takes 24 terms on radius \(\sqrt{1/6}\), with eight units for the tail by the geometric sum past degree 24.

The two real boundary tests use the terms \(1\le r\le11\) of (1) in 20-rapid with 20 units for the remainder, sufficient by
\(4e^{-12X}/((1-e^{-12X})(1-e^{-X}))\) at \(X\ge2.38\). The small-speed end \(X\ge12\) at the phase limits follows directly. For the strict H endpoint in the finite range the 42 variant below also checks the lower bound strictly. On H the leading imaginary term is \(p\sin(.44)\) with error below \(10p^2\) by the geometric sums, and on T the full correction to phase is smaller than \(13p\).


For (3), jac differentiates the log factors analytically. If \(b=t_r p^r,\ r_1=b e^{2ihs\chi}\), the log quotient in (1) of 20-rapid contributes before its integer prefactor
\[
  -r\delta(b/(1-b)+r_1/(1+r_1)),\qquad
  2ihs\,r_1/(1+r_1)
\]
in the two directions. The reflected derivatives negate the \(i\) in the coefficients and exponent. Retain 12 terms. The errors in either derivative cost less than 1200 units by
\[
   \sum_{r\ge13} 5 (rX+2)e^{-rX}<1200\cdot2^{-38}
\]
at \(X\ge2.25\), since \(|e^{\pm 2ihs\chi}|\le e^{.22}\). It suffices to test nonnegative real parts of \(\chi\) by even and odd symmetry. For \(X\ge24\) the same geometric sums starting at one give errors below \(10^{-8}\) on replacing \(J\) by the upper triangular matrix with diagonal \(-1,h\) and off-diagonal \(-\tan\chi\). This immediately implies (3) since \(|\tan\chi|\le\sinh(.38)/\cos(.38)<.42\).

For (4) the function field uses \(t=\Re T\,\theta\in[0,X/2]\) and checks (5) for \(-5\le j\le5\), optionally omitting terms with \(\Re x_j\ge12\). Conjugation permits \(\Im\chi\ge0\) while using either sign of \(Y\). For each omitted tail the distances begin at least at 12, even for \(j=6\) since \(5.5\cdot2.25>12\). Each derivative term has length below \(4.1 r e^{-r}\) with \(r=\Re x_j\).

The two tails with spacings at least 2.25 therefore cost less than .001 by geometric summation. For \(X\ge24\) the nearest pulse with \(t\le12\) can be compared to the tested point at \(X=24\) with identical \(Y,t,\chi\). All other terms on either side cost less than .001 in total on each such orbit. For \(t>12\) there is only the vertex derivative and tails. This justifies using 1.84 and 1.94 as the finite thresholds.

## Real evaluation and its error

Use signed 128-bit extension and 64-bit long long in C++20 with assertions enabled. The call is

    rap20::compute(c,omega,phi,T,chi,dt,dc);

All arguments except \(c=0,1,-1\) are scaled by \(2^{58}\). For the two triangles use the same chart (negative one by the reflection described above). On successful return at exact dyadic inputs \(.03\le\Omega\le.42\), \(|\phi|\le.22\) the outputs give \(T,\chi,\partial\eta/\partial(-v),\partial\chi/\partial(-v)\) in that order, each to absolute error below \(10^{-12}\). The derivatives hold phase fixed.

For clarity about uniqueness slightly outside the real starting domains, the global sign of the real determinant and \(J_{22}\) proves injectivity on the smaller rectangle. The residual argument below also uses a small neighborhood of each real solution. I spell out a check against spurious solutions on the enlarged rectangle. For \(\delta\ge2.39\) on H, \(\delta\ge3.99\) on T, the magnitudes \(\chi=.221,.251\) respectively suffice to exceed phase .22. Indeed the real boundary counts include the lower boundaries from 2.38 and 3.98 onward. Use strict monotonicity in \(\chi\).


The routine proposes dyadic values of \(T,\chi\) by Newton steps. It tests residuals with
\[
 W=d\cos\chi\,e^R,\qquad T\Omega-W,\quad \phi-h\chi-3S.
\]
The four computed matrix entries approximate \((WJ_{11},WJ_{12};J_{21},J_{22})\) with first row scaled by \(W\). Multiply the negative first column of the inverse by \(W\) to obtain the two requested derivatives. The finite search itself needs no accuracy assumption.

Each log term numbered \(j\) is computed through powers \(n\) with \(jn\le26\). Before the prefactor \(-t_jc_{1+sj}\), the summands are
\[
  \left(1-(-e^{2ihs\chi})^n\right)t_j^n e^{-jn\delta}/n.
\]
Their derivatives in \(\eta,\chi\) give the four corresponding sums in the program. At acceptance \(\delta\ge2.389\). In the actual analytic series the value and each derivative omitted are bounded by
\[
          \sum_{l\ge27} 4l(2+l\delta)e^{-l\delta}<10^{-23}
\]
by the crude divisor count and geometric summation.

Use units \(1/Q\), \(Q=2^{104}\), as in [20-pairphase](20-pairphase.md). The same multiply error below two units applies. The reciprocal subroutine uses eleven steps on magnitude in \([.25,4]\), with residual starting at most \(15/16\), squaring at each step with additive error at most \(48/Q\). Thus reciprocal error is below \(300/Q\). Integer products in mul remain safe as in that note including for magnitudes up to 1000, since the largest split product has magnitude at most \(1001^2\cdot 2^{104}\).


Here are more detailed size and precision bounds. Scaling \(p\) in the logarithmic series means computing \(e^{-\delta/64}\) then squaring six times. This \(p\) always lies below .14 by the checked \(\delta>2\). The computed \(C,S\) in the header are cosine and sine, respectively. All sines and cosines here have input of magnitude below \(1/3\). In the scalar series the internal truncation errors are below three units, by \(1/29!\) and the smaller trigonometric tails. Each coefficient rounding costs at most four units per stage with downstream amplification sum at most \(e\) in the exponential and 2 in the trigonometric recursions. Including the argument errors from \(\pi\) and division by 64 (the \(\delta\) error is below 40 units), the exponential used before squarings has error below 50 units. The entire six squarings cost less than 4000 units. Trigonometric errors are below 100 units. The constants can be checked as in the preceding interval computation with sufficiently many terms (for instance 32 arctangent terms).

The complex multiplier \(-e^{2ih\chi}\) has error below 1000 units. Its powers through 26 then have error below 30000 units by the triangle inequality and unit exact modulus. Since the real base \(p\) is below .14, its positive powers and the further powers of those have errors below 6000 units in the repeated products. With \(|c_{1+j}\pm c_{1-j}|\le2\), a bound per summand component before factors \(j,\delta\) is \(10^5\) units, also when skipping a computed zero power. Indeed the power errors are multiplied by at most four and twice the multiplier-power error by at most .14. For \(\chi\) differentiation a factor two can be taken outside this estimate.


Consequently \(R,S\) in the mathematical notation have errors below \(10^7/Q\) from arithmetic, using fewer than 100 summands. Even allowing the factor \(26\cdot64\), the first derivatives have arithmetic errors below \(2\cdot10^{10}/Q\). These estimates apply independently of acceptance to the finite sums. For range control, the pre-derivative terms are bounded by \(5(.14)^{jn}\), so every sum before multiplying by \(\delta\) has magnitude less than 20 by the geometric sums, in fact less than 5 even allowing \(2j\). Subsequent factors have the explicit size guards. In the Newton update \(W<3\), each matrix entry has magnitude below 10, the two right sides below 17 and 4, and the reciprocal determinant below 5. This stays inside the stated multiplication range. The output range checks cover conversions to signed long long.

On acceptance, each physical residual therefore has magnitude below \(3\cdot10^{-20}\). The computed inverse-column outputs at the proposed parameters have errors below \(10^{-14}\), by the above derivative errors, matrix entry bounds and determinant lower bound \(1/3\). In detail entry errors are below \(10^{-20}\), hence determinant error below \(5\cdot10^{-19}\), giving reciprocal error below \(10^{-17}\). Since \(W>1/2\), the change to reach the desired \(v,\phi\) is below \(10^{-19}\) per component. Continue the inverse along this short real segment. By (3) this changes \(\eta,\chi\) each by less than \(3\cdot10^{-19}\), strictly inside the larger domain, and injectivity identifies the branch. On the surrounding bidisk of radii .001 in \(\eta,\chi\), (3) gives the derivative bound 1400 on each inverse-matrix entry by Cauchy. Thus the resulting additional derivative error is below \(10^{-15}\), and truncating all outputs to the indicated scale preserves the claimed accuracy.


## Wider strips at fixed real phase

Keep \(|\phi|\le.22\) real. In addition to (1) I get two rectangles with these bounds.
\[
\begin{array}{c|c|c}
 e^{\Re v}\le &|\Im v|\le & |P_v|\le\\\hline
 .42&.12&4\\
 .20&.20&2.8
\end{array}
\]
Run [20-hol-wide.py](../experiments/20-hol-wide.py) with argument 42 and then 20. Each prints a variant of 20-hol.cpp to compile and run as above. The four counts on the sanitized runs were respectively \(7891,116795,55481,7322\) and \(3561,6498,74,3059\).

Here are the substitutions, giving directly the domains of the checks and the new bounds. For 42 the real starts are unchanged, while 20 takes lower \(\delta\) equal to \(4.30,8.60\) and \(|\chi|\le.22,.23\). Both repeat the real boundary tests. The new tests of (3) use the first column only, bounding the squared norm of each numerator by the square of the desired bound times \(|\det J|^2\).
\[
\begin{array}{cc|cccc|cc}
 &&X\ge& |Y|\le& |\Re\chi|\le&|\Im\chi|\le&
 |\eta_v|\le &|\chi_v|\le\\\hline
42&H&2.05&.195&.30&.08&1.20&.58\\
42&T&3.25&.195&.32&.08&1.55&.56\\
20&H&3.20&.25 &.30&.08&1.11&.38\\
20&T&6.30&.25 &.26&.08&1.15&.13
\end{array}
\]


For 42, use 2000 units for the log-derivative tail and include the pulses from \(-6\) through 6, so the omitted distances begin above 12. The same derivative tail formula applies since \(|\delta|\le1.031X\) and \(|e^{\pm2ihs\chi}|<1.174\) for these tests. For (5) the position variation bounds are unchanged. In the exponential evaluation the imaginary argument cut at 3 remains valid. In either variant the continuation along the imaginary segment stays in the larger domain. Indeed if \(r\) is the bound on \(|\eta_v|\) times the half-width, check \(X\ge \delta_{\rm real} e^{-r}\cos r\) and \(|Y|\le\tan r\). For the other coordinate the product of the half-width and the last column fits both margins. Now apply (4) as before.

