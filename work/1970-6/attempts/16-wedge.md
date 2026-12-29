# Integer enclosure of the second character at low frequency

This is a replacement for the numerical part of [18-wedge](18-wedge.md), beginning at “Reproduction and enclosure details”. Keep the analytical reduction through (7) in that note. Its formulas for the dual vectors, probability measure and resonance subtraction are used below. The replacement [16-wedge.cpp](../experiments/16-wedge.cpp) requires no transcendental library, floating-point operations, external code or data. It is a candidate computer-assisted proof, subject to independent verification.

## Reproduction

Run in a writable scratch directory using an absolute path to the source. Use a compiler with signed 128-bit integers, standard C++20 signed right shift, assertions enabled and signed overflow checking. For example, from the repository root,

~~~sh
clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
  work/1970-6/experiments/16-wedge.cpp -o /tmp/1970-6-wedge
/tmp/1970-6-wedge
~~~

The run with the above flags on Apple silicon took about 112 seconds on one core. For source SHA-256
`28ad3e9fb9c75c4eabca3ed78a2a1a2ed63690ce7957ab7ca18a7aedece38bab`,
the three subdivisions gave the following floors of the *upper bounds* for the square of (4), times a million.

| R range | Number of profiles | N | D |
|---|---:|---:|---:|
| 7.85–10 | 886 | 444232 | 459093 |
| 10–16 | 957 | 408169 | 421789 |
| 16–80 | 769 | 354922 | 372914 |

All are strictly below 490000. Thus (4) is less than .70, which suffices with the original .71 budget. The program also requires all the inequalities detailed below before printing `all wedge checks passed`.

## Arithmetic

The grid unit is \(U=2^{-44}\), following the dyadic conventions of [20-grid](20-grid.md). A scalar D denotes an exact grid point, with multiplication rounded down and division truncated toward zero. An interval I uses four endpoint products and adds one unit on the upper side. Division by positive intervals adds an outward unit on both sides. Square root uses the floor of the integer square root by Newton iteration and one extra unit for the upper end. From an upper start the integer iteration decreases down to the floor because the arithmetic-geometric mean bounds the real root from above and any integer strictly above the root decreases. The routine `sq` allows dependency loss at an interval containing zero, flooring its lower end at zero. All decimal mesh points are interpreted as exact dyadic subdivisions, via truncation or as indicated by an upward unit. The code checks inequalities at safe endpoints. Signed intermediates use 128 bits except explicitly bounded scalar indices and the 17-bit fraction storage described below. In particular the high-volume dot products and Hilbert–Schmidt sums use 128-bit accumulators throughout.

Write \(B=\pi/2\). The interval formed by shifting 1768559438007110 right six places and adding one unit on the upper side contains \(B\) in these units. This follows, for example, by taking twenty terms and the first neglected term of each alternating arctangent series in \(B=8\arctan(1/5)-2\arctan(1/239)\). For the exponential on \([-16,0]\) divide the argument by 32, use the Taylor polynomial of degree 19 with one unit of absolute error, then square five times. For larger negative arguments down to \(-82\), first scale by another factor eight and restore by three additional squarings. Sine and sinc use the odd polynomial through degree 25 and that polynomial divided by the argument. For arguments of modulus at most 2 the alternating tail is below one unit. For \(\arcsin v/v\), put
\[
 d=2+2\sqrt{1-v^2},\qquad y=v^2/d,
 \qquad \frac{\arcsin v}v=\frac2{\sqrt d}\frac{\arcsin\sqrt y}{\sqrt y}.
\]
The latter quotient uses the series in \(y\) through power 46, with consecutive coefficient ratio \((2j-1)^2/[2j(2j+1)]\). The remaining positive tail is at most \(.51^{47}/.49<U\). All series operations themselves are interval operations.

## Period and mesh

Use \(\ell=-\log a\), \(g=\mathrm{AGM}(1,a)=B/K\), \(E=dK/d\ell\). At any AGM iteration with pair \(x,y\), retain also the two negative logarithmic derivatives \(p,q\) with respect to \(\ell\). These start at 0 and 1 and update to \((xp+yq)/(x+y),(p+q)/2\). Homogeneity and monotonicity of the limiting mean place \(E/K\) between these derivatives. The value itself is bounded by the two iterates. Equivalently
\[
 E=\int_0^{B}\frac{\cos^2 t}{\sqrt{\cos^2t+a^2\sin^2t}}\,dt,
 \qquad \pi/4\le E\le1,\quad E\ge1-a.
\]
The integral follows by differentiating the complete integral and integrating by parts. For the last inequality the difference between \(\cos t\) and the integrand is at most \(a\sin t\), since \(1-1/\sqrt{1+x^2}\le x\) on the nonnegative half-line.

Invert by bisection for \(K<12\), starting on \([0,11]\). If an interval comparison is inconclusive, use the derivative enclosure \([.78,1]\) to enclose the inverse immediately. At \(K\ge12\), write \(K_{10}=K(\ell=10)\) and integrate the derivative bound to obtain
\[
 10+K-K_{10}\le\ell\le10+K-K_{10}+e^{-10}.
\]
Together with monotonicity of \(E\), this also gives an upper bound on the mass density \(m=Ka/(B^2 E)\). The complementary mean is computed directly to enclose the increasing \(t_K=4g/\sinh(2gK')\). The code checks \(t_{7.85}>1.19\) at a slightly smaller argument and \(a>.998\) at the lower mesh endpoint, the grid point immediately below 1.572. Thus the central interval handled analytically in [18-wedge](18-wedge.md) reaches that endpoint.

## Profiles and integrals

Each run uses a common sorted mesh for both arguments and the pole. The endpoint \(R\) ranges are rounded outwards. Profile rectangles use \(x=\log(B/z)\) with dyadic step just below .003, .006 or .012 in the respective runs. To handle arbitrarily small \(a,\sin^2 z\) without dividing two tiny intervals, form
\[
 S=\operatorname{sinc} z,\quad d=\frac{e^{2x-\ell}}{B^2 S^2}
 =\frac{a}{\sin^2 z},\quad v^2=a\min(1,d).
\]
The support is \(d\le1\). Extend the factors beyond the support by
\[
 L=\frac{1}{S\sqrt{1-v^2}},\qquad
 \rho=\min\left(1,d S\frac{\arcsin v}{v}\right).
\]
At \(d\ge1\) the second factor is saturated because \(z\le\arcsin\sqrt a\) and \(d S\arcsin(\sqrt a)/\sqrt a=\sqrt d\,\arcsin(\sqrt a)/z\). Thus \(2x-\ell\ge1\) can be replaced by 1, which already gives \(d>1\). This also explains the exactly saturated branch in `eval`. The truncations at 10 are harmless since \(S\ge1/B\) and the clipped exponential is at most \(e\). At grid corners with negative exponent the exponential is reconstructed as \(e^{2x-\ell-1}/e^{-1}\).

The quantities \(d,\rho,v^2\) increase in \(x,a\), whereas \(1/S\) decreases in \(x\). The profile therefore bounds \(L\) by taking separate extrema of its two factors. Sum lower and upper rectangles to enclose the time since \(t=0\), using left and right partial sums to bound any point within a rectangle. Active phase \(\pi\tau/K\) lies in \([0,B]\). On rectangles where the support can end, use zero lower bounds for \(F,W,V\) and allow phase up to \(B\). Stop only when even the longest orbit interval is certainly outside its support. Grid and row size assertions enforce coverage.

For actual arguments \(K\le J\), integrate the products of (2) first in the wedge variable \(y\). Since \(\rho_K\ge\rho_J\), the two resulting integrands in \(dx\) are
\[
 (4F_K/3+P_K)F_J+F_KP_J+
 (1/3-\rho_K+\rho_K^2/2)W_KW_J+W_K W_J\rho_J^2/2,
 \qquad (1-\rho_K)V_KV_J,
\]
where \(P=(1/6-\rho^2/2)W\). The coefficient \(1/3-\rho+\rho^2/2\) is decreasing. Sorting the actual arguments also works within the diagonal mesh box. Each factor in the eight stored columns is rounded outward onto the grid of unit \(2^{-17}\), with checked magnitude at most 128. If a factor is negative, pair it with the opposite endpoint of the other, nonnegative factor. Multiply the resulting sums by the step and round the two ends outward. The exact rectangle enclosures apply even when one profile extends farther than the other, since the shorter profile vanishes beyond its row.

For the resonance interval \([r,s]\), include every mesh interval starting below \(\min(40,s-.025)\), use its entire width and take \(K/(R-K)\le k/\max(.025,r-k)\) where \(k\) is its right end. The denominator lower bound rounds down. Apply the subtraction in (4) in both variables, using \(\pi t_K(1/K-1/R)\ge0\) for the transformed rank-one factor. This applies also to a final interval overlapping the pole interval because only actual points with \(K<R\) contribute. Each mass is rounded up to a multiple of \(2^{-27}\); each absolute transformed kernel bound rounds up to a multiple of \(2^{-21}\). The sum of products of two masses and a squared kernel thus has denominator \(2^{96}\). Off-diagonal summands count twice. Taking the integer floor after multiplication by a million gives the table above.

## Auxiliary sums

For (5) and (7), use an independent mesh ending at 40 in steps of approximately .002, starting at the lower endpoint for \(B\). On its first interval use \(m\le8/\pi^2<.82\); subsequently use the preceding endpoint bound. Evaluate the increasing weight at the right endpoint with denominators rounded down and switch to the larger branch already at 22.549. Bound \(|p_{2j}|\) by replacing \(K'\) with \(B\) and using the smallest \(g\) in the decreasing function \(4g/\sinh(\pi jg)\); bound the additional \(2jg\) in \(|q_{2j}|\) separately from above. A hyperbolic cosecant at argument at least 40 is bounded by one grid unit. At odd \(j\ge103\) the squared terms decay by a ratio at most \((105/103)^2 e^{-8B^2/40}<.65\) even including the extra factor \(j^2\). Hence use three times the last term including that term.

The five upper sums checked before adding tails are less than
\(.0579^2,198,.00135,.0039,17.4\)
for the squared norm of \((W_*-.19)_+\), the fourth moment of \(K\), the two weighted high-order sums, and \(\|Kp\|_2^2\), respectively. For each add at most \(10\int_{40}^\infty K^5e^{-K}\,dK<6\cdot10^{-9}\) by \(m\le2.5Ke^{-K}\), \(W_*\le K^2\), Parseval and \(|p|,|q|\le2\). Finally sum the inverse squared spectral gaps on the physical frequency square of radius 64, adding \(5/4096\) as in (5). These checks leave the original analytic budget unchanged.
