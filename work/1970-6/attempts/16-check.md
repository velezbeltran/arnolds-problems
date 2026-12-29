# [1970-6](../../../catalog/1970/1970-6.json) · Closing the two frequency boxes

29 December 2026. Candidate terminal interpolation certificate for [18-six](18-six.md) and [16-six](16-six.md). It requires the upstream analytic and arithmetic estimates for [18-six.cpp](../experiments/18-six.cpp). This note treats the sign from the computed grids and the joining of the parameter domains. It does not prove the moment formulas, the node arithmetic, or the complex interpolation bounds.

### Inputs and units

For each of the two frequencies consider the corresponding six-row test in the cited notes. Write \(W\) for the real form after phase factors (multiply the last three rows by \(-i\)). Let \(W_c\le W\) be the decreased matrix below. Write
\[
 u=RY_0/\omega,\quad
 S=\omega^{-2}(\mathcal B+\text{allowances})+2\lambda^* u-\lambda^*W_c\lambda,
 \qquad d=u-W_c\lambda.
\]
Here all terms are real, the allowances are those in (1) of the corresponding note with \(2\cdot10^{-7}\) replaced by \(2\cdot10^{-6}\) in 18-six, and \(\lambda\) is the vector in the last six rows of the polynomial table. The diagonal lower bounds for \(W_c\) are
\[
 L^{33}=(100,100,40,20,1200,90000),\qquad
 L^{48}=(80,80,20,8,200,10000)
\]
respectively. In particular
\[
 \omega^{-2}(\mathcal B+\text{allowances})+u^*W^{-1}u
 \ \le\ S+\sum_{j=1}^6 d_j^2/L_j.                             \tag{1}
\]
This follows by completing the finite square, with no closeness assumption on the proposed coefficients.

To obtain \(W_c\), replace the angular entries \(E_\pm\) by the series with its \(m^{-2}\) leading terms summed exactly and remaining terms through odd order 63, then deduct .004. In the high-frequency case also replace the secondary angular entry \(E\) by \(E-.001\). These are the analytic functions to be interpolated, including any use of a truncated secondary series at the nodes as a numerical approximation to the latter entry. For the primary angular remainder the absolute tail before multiplying by \(B_0/\kappa^2<11\) is bounded by
\[
 \sum_{m>63,\ m\ {\rm odd}}\left(4m^{-3}+.21m^{-4}\right),
\]
by \(L_0<18,\ \epsilon<.0565\); bound each decreasing sum by half the integral from 63. The total loss is below .003 before the conservative deduction. Thus the change is downward and no larger than .008.

Here are details for the diagonal claims on the actual parameter domains. Discard the nonnegative Gram term. In the angular series the two sums of \(1/(m^2+\epsilon^2)\) and \(\cos(m\alpha)/(m^2+\epsilon^2)\) over odd positive \(m\) have respectively lower bound 1.22 and absolute upper bound .38 (primary) or .66 (secondary). Indeed use \(\pi^2/8\) and \(\pi(\pi/2-\alpha)/4\) at \(\epsilon=0\), with error \(\epsilon^2\pi^4/96\), using the angle bounds of 18-local, 16-local and 17-cross. The remaining absolute cost inside the series is below \(4\sum_{m>0,\ m\ {\rm odd}} m^{-3}<4.3\). Therefore the primary entries before deductions exceed

\[
 9.6(2\cdot1.22 L_0-.38/\epsilon-4.3),
\]
with \(L_0>15.89,\epsilon>.038\) or \(L_0>10.58,\epsilon>.055\). For the secondary entry use \(29(2\cdot1.22\cdot12.4-.66/.068-4.3)\). For the radial entries use \(M>28.3,17.4\), respectively, and
\[
 0\le\frac{\sin(14\epsilon)-\sin(2\epsilon\log(C/R))}{4\epsilon}\le 2
\]
since \(3\le\log(C/R)<4\). Subtracting the indicated allowances in each case proves the claims, the purely scalar entries being immediate.

### Interpolation and effect of rounding

Use \(n=240\), \(x_i=\cos(i\pi/n)\) and the tensor square of these nodes including endpoints. Read the seven columns in units \(2^{-40}\), first coordinate index outer. The required upstream hypotheses are as follows.

1. The samples differ from the corresponding analytic \(S,d\) at each node by at most .0002 per component.
2. Each analytic component differs from its degree-\((n,n)\) interpolant based on exact nodal values by at most .001 throughout the box being certified.

A one-dimensional interpolation operator has norm below 6.21. Indeed use even \(2\pi\)-periodic data at the \(2n\) equally spaced angles, with the top cosine kept once. The respective weights are
\(\sin(nu)\cot(u/2)/(2n)\),
where \(u\) is angular distance with sign to each node. This follows by the geometric sum and agrees with polynomial interpolation by evenness. The nearest costs at most one, and all others together cost at most
\[
 \frac2\pi\sum_{j=1}^n(j-1/2)^{-1}
 \le\frac2\pi(2+\log(2n-1)).
\]
Thus the error after tensor interpolation of the stored values is below \(.001+6.21^2\cdot .0002<.01\).

The terminal [16-check.cpp](../experiments/16-check.cpp) uses signed integer arithmetic. For \(B=2^{56}\), the cosine routine has error below \(200/B\). Indeed \(\lfloor2^{60}\pi\rfloor=\mathtt{0x3243f6a8885a308d}\) by the alternating arctangent expansion of \(16\arctan(1/5)-4\arctan(1/239)\) through degree 35 with first omitted terms as errors. Reduce to \([0,\pi/2]\) and truncate the angle within \(2/B\). Each of the eighteen Taylor recurrences costs less than \(4/B\) new error. Error propagation from step two onwards has ratio at most \(1/4\), and the final Taylor remainder is below \(1/B\).

In each coordinate the cosine coefficient transformation uses
\[
 a_i=\frac2n e_i\sum_{j=0}^n e_j f_j\cos(ij\pi/n),\qquad
 e_j=\begin{cases}1/2&j=0,n\\1&\text{otherwise}.\end{cases}
\]
Each one-dimensional transform has absolute row sum at most 2. Its error on stored entries bounded by \(M\) is below \(400 M/B+1/T\) for \(T=2^{40}\), including truncation to the last \(1/T\) unit. The stored inputs are tested below 512, the first transformed intermediates are therefore below 1025, and the twice transformed coefficients differ from the exact coefficients of the polynomial interpolating the stored values by less than \(128/T\). Products and sums fit the signed 128-bit accumulators since each row uses at most \(2n(B+200)3000T\) in absolute sum. Assertions and the fixed grid sizes give the remaining bounds directly.

Within one angular grid rectangle of sides \(\pi/n\) the interpolating polynomial deviates from the bilinear interpolation of its four corner values by at most
\[
 \frac{10}{8n^2 T}\sum_{i,j=0}^n(i^2+j^2)(|c_{ij}|+128),
\]
where \(c_{ij}\) are the computed integer coefficients. Apply the usual linear-interpolation remainder successively, using that linear interpolation has norm one, and differentiate the finite cosine series twice. The program adds .01 with a possible loss of less than one unit at scale \(T\) from the two integer quotients and one added unit. This is absorbed by the interpolation slack \(.001+6.21^2\cdot .0002<.009\). Thus the largest of the four corner values plus the allowance bounds \(S\) pointwise, and the same with absolute values bounds each \(|d_j|\). The test of (1) uses these upper bounds, rounding each positive quotient up at scale \(T\).

### Parameter coverage

Write \(u=(1+y)/2\) and
\[
 k(h,t)=\frac{t(2h-\sqrt{1+t^2})}{1-t^2}.
\]
It increases in both variables on the stated boxes. For the derivative in \(t\) the numerator after multiplying by \((1-t^2)^2\) is \(2h(1+t^2)-(1+3t^2)/\sqrt{1+t^2}\). Use \((1+3t^2)/(1+t^2)^{3/2}\) increasing through \(t=.62\), where it is below 1.5.

* At .033 take \(h=.8085+.0585x,\ t=(.62-3.4(h-.75))u\). The test region is \(125h^2+293k^2\le100\) and either \(h\ge.823\) or \(k\ge.19\).
* At .048 take \(h=.787+.037x,\ t=.39u\). The test region is \(k\le.19\) and either \(h\ge.78\) or \(k\ge.06\).

The function \(\mathtt{cover}\) checks coverage at \(u=1\). On successive \(h\) intervals of length \(10^{-5}\), the low-frequency ceiling at the left endpoint is beaten by the lower bound taking the left endpoint for \(h\) and the right endpoint in the expression for \(t\). The high-frequency ceiling follows at \(h=.75\). The origin \(u=0\) gives \(k=0\). In each cell \(\mathtt{needed}\) uses outward bounds in millionths on \(h,u,t,k\) by monotonicity and integer square roots. Bounds on the first two variables use a two-unit allowance for truncation and the cosine error. A cell is skipped only when those bounds exclude the test region.

Consequently, subject to both full negative signs, the union and the small corner handled at the end of 16-six cover all
\[
 .75\le h\le \sqrt3/2,\qquad k\ge0,\qquad 125h^2+293k^2\le100.
\]
The earlier reductions for \(h<.75\) and outside the ellipse are separate mathematical inputs.


### Reproduction interface

Compile the final grid checker with assertions enabled in the repository root, for example

    clang++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined \
        -fno-sanitize-recover=all work/1970-6/experiments/16-check.cpp \
        -o /tmp/check16

Feed the low and high outputs from 18-six.cpp, respectively, to

    /tmp/check16 33 < sample33
    /tmp/check16 48 < sample48

The first line reports the seven total angular-cell error allowances in units of \(2^{-40}\). The final line gives the count of cells checked and the upper bound multiplied by \(2^{40}\), followed by the zero-based cell indices where the upper bound is attained. A negative bound is required.


Initial low-frequency replay using 18-six.cpp and the low table, SHA-256 of the generated nodal file \(\mathtt{059502b5845f4c4b17c36ce80d5a317bcb189dd9e628b5910a5968c9f73f2433}\):

    13214931583 11070336269 11066346959 11005253875 11005187778 12519627791 15954913720
    28512 -573054247506 100 239

Thus the low-frequency terminal test passes subject to the input estimates.

High-frequency replay using 18-six.cpp compiled with `-DHIGH18` and the high table, SHA-256 of the generated nodal file \(\mathtt{558a3dc26cc418a5b720c9be09659a31d301c210ba7f2d850180d7021f37a8c5}\):

    14935973199 11016959618 11018443885 11008217748 11003527586 11372418907 12528387799
    34221 -193856406056 239 150

Thus both terminal tests pass, subject to the cited inputs. This covers the two prescribed parameter sets, with no inference about equal triples. For a second algorithm operating on the same nodal values see [00-nodal](../proofs/00-nodal.md).

