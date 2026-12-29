# [1970-6](../../../catalog/1970/1970-6.json) · Checking the six-row interpolation along grid lines

29 December 2026 UTC. Independent arithmetic check of the terminal step in [16-check](../attempts/16-check.md). It takes as inputs the analytic expression in that note, its diagonal inequalities, the accuracy of each entry to .0002 and the analytic interpolation bound .001 of [18-six-check](../attempts/18-six-check.md). It does not verify those upstream facts. Its task is to control the tests throughout the two parameter regions given the files produced by [18-six.cpp](../experiments/18-six.cpp).

The [alternative verifier](../experiments/00-nodal.py) uses integer arithmetic. It computes row and column Fourier sums separately, without using a two-dimensional cosine transform or Taylor evaluation of trigonometric functions. It uses convexity to retain the correlation between the seven quantities at each corner.

## Integer cosine bounds

Put $n=240$, $Q=2^{72}$ and $T=2^{40}$. The table for $Q\cos(\pi/n)$ starts with
$$
 \cos(\pi/15)=\frac{\sqrt{3(10+2\sqrt5)}+\sqrt5-1}{8}
$$
by the difference of angles $\pi/6$ and $\pi/10$. Four positive half-angle steps suffice. All radicals are bounded using integer square roots. The lower result $a$ is within six units of the target. Compute the rest by the Chebyshev recurrence
$$
 c_0=Q,\quad c_1=a,\quad c_j=\lfloor2a c_{j-1}/Q\rfloor-c_{j-2}.
$$
The sensitivity to the starting cosine is at most $j^2$ since $|\sin(jx)|\le j|\sin x|$. A rounding error at step $k$ contributes with factor $U_{j-k}(a/Q)$ of absolute value at most $j-k+1$, by the same sine inequality. Thus $\Delta=8n^2$ units cover every entry through $n$, and reflection supplies the other half-period.

## Two one-dimensional estimates

Let $P$ interpolate the stored numbers of one column as a tensor polynomial and use angular coordinates. The cardinal operator at $n+1$ Chebyshev extrema has norm below seven by the periodic kernel estimate in [16-check](../attempts/16-check.md), using $\pi>3$ and $\log(479)<7$. Consequently the difference between the analytic expression and $P$ costs at most $.001+49\cdot.0002<.011$.

For one line of the stored grid with entries $f_j$ in units $1/T$, the absolute cosine coefficient of order $k>0$ is bounded by
$$
 \frac{\left|\sum_{j=0}^n w_j c_{kj}f_j\right|+2n\cdot512T\Delta}{nQT},
 \qquad w_0=w_n=1,\quad w_j=2\quad(0<j<n).
$$
The index is read modulo $2n$. Apply the discrete cosine expansion at the extrema, dropping the additional factor $1/2$ on the top order in this upper estimate. Each $|f_j|$ is tested below $512T$.

Multiply by $k^2$, sum and then multiply by $10/(8n^2)$ for the linear interpolation error on one angle interval of length $\pi/n$, since $\pi^2<10$. Let $M_x,M_y$ be these bounds maximized separately over the parallel grid lines. Write $B_x,B_y$ for linear interpolation on a fixed cell in each variable. On its $x$ interval the function $(I-B_x)P$ in $y$ is still a cosine polynomial, bounded at all grid nodes by $M_x$, thus everywhere by $7M_x$. Since linear interpolation has norm one, the other part $B_x(I-B_y)P$ costs at most $M_y$. Interchanging coordinates gives the total error relative to the analytic expression
$$
 e=.011+\min(7M_x+M_y,M_x+7M_y).
$$

For the seven stored values $(s,z_1,\ldots,z_6)$ at a corner use
$$
     s+e_0+\sum_{j=1}^6 (|z_j|+e_j)^2/L_j .
$$
This bounds the analytic test (1) of 16-check when evaluated at the bilinearly interpolated vector. The displayed function of the vector is convex and the interpolation is a convex combination of four corners, so the maximum of their four bounds suffices. All seven errors and the six squared terms are rounded upward.

## Coverage and rerun

The variables $h,t,k$ and the two domains are as in 16-check. Use $Q$ as scale with integer square roots for $k$ and the same monotonicity. Each angular rectangle maps inside the axis-parallel box bounded by the two cosine ranges enlarged by $\Delta/Q$. For the low frequency use the right endpoint of the $h$ range for the lower $t$ bound, and the left endpoint for the upper bound. The union of the required rectangles covers the specified region since one only discards by outward inequalities. An independent subdivision of the low upper edge proves coverage in twenty subintervals. Slightly fewer rectangles may survive than when using coordinates rounded to millionths.

Use Python 3.10 or later with the tables from 18-six-check.

~~~sh
python3 work/1970-6/experiments/00-nodal.py 33 sample33
python3 work/1970-6/experiments/00-nodal.py 48 sample48
~~~

The first run for 33 on the table of digest prefix 059502b5845f gave 28,509 retained rectangles and maximum bound $-570207943514/2^{40}$ in cell $(100,239)$ at corner $(101,240)$, with both axes indexed from zero. The first run for 48 on the table of digest prefix 558a3dc26cc4 gave 34,220 retained rectangles and maximum bound $-186974731635/2^{40}$ in cell $(239,150)$ at corner $(240,151)$. Both are strictly negative. With the [other method](../experiments/16-check.cpp) I obtained 28,512 and 34,221 cells, with maxima $-573054247506/2^{40}$ and $-193856406056/2^{40}$ at the same two cells. Thus the difference in outward coverage and error allowances does not affect the sign.

### Independent replay

I rebuilt the table generator with Clang's undefined-behavior sanitizer and regenerated all 58,081 rows in each table. Both tables matched the independently run originals byte for byte. Both terminal checks above passed on those files. This tests reproducibility of the common generator. The independent arithmetic begins at the interpolation step.

The [combined runner](../experiments/00-six.py) builds the C++20 programs, checks the 16 ellipse counts, regenerates both tables with GMP, checks their full digests, and checks both sign methods. From the repository root use the following command, adding `--gmp-prefix /opt/homebrew` if appropriate for the local installation.

~~~sh
python3 work/1970-6/experiments/00-six.py
~~~

With existing files named `sample33` and `sample48`, append `--samples DIRECTORY` to check the digests and repeat the terminal verifications without regenerating the tables.
