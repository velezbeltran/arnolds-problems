# [1970-6](../../../catalog/1970/1970-6.json) · The band from .90 to 1

**Withdrawn on 29 December 2026.** Reviewer 10 found that the exterior order-four argument reverses the bound on \(z\). The author withdrew the extension pending correction. Do not use this draft or its computation to extend the frequency range.

29 December 2026. **Candidate comparison.** Take the equal triangular triple, \(0\le\phi\le.56714,\ .90\le\omega\le1\), on the basic torus. Use the notation and frame from [18-high](18-high.md), the rotation decomposition and Poincaré bound of [18-mid](18-mid.md), the angular projection from [18-outer](18-outer.md) and the compact positive-order test from [18-unit](18-unit.md). The inputs are [17-disk90](17-disk90.md) and [18-deep](18-deep.md). As in 18-unit consider \(H^1\) mean-zero outputs with the usual interior trace zeros.

## Allocation

Write \(g=1.245,\ p=.89,\ x=|H+\cos\phi|\), \(\mu=x/\Omega\). Refer to the three characters by their hexagonal order modulo 3. The triangular order in each character is its negative modulo 3. Use Poincaré **only in character 2** to pay the fraction \(1-1/g\) of the norm with the same fraction of the Dirichlet energy. After rescaling, the potential is \(1+g(V_n-1)\) in that character, still \(V_n\) in the others.

On the hexagon in character 1 the first disk \(\Omega>\omega\) is covered by (1) of 17-disk90. Reserve \(1-p\) of the Dirichlet energy on its exterior for projection onto order \(-2\). That order retains full radial cost and the improved angular coefficient from 18-outer, using the same \(m_0\) but with \(1-p\) in place of \(1/5\). All other orders of that character admit \(p\) of the ordinary frame. Order 1 is favorable in this exterior.

For the triangular parameter band \(j=2\), \(1.15\le c\le1.375\), and only in character 2, first treat \(0<X\le1/4\) separately. The code checks \(.76<\Omega(1/4)<.9\). Through \(c=1.334\) use 18-deep, and above it the center speed is below .9, so order 1 is favorable. In this latter case all \(n\ge4\) pay by angular energy alone since \(n^2\Omega^2/B\ge 4(.76)^2>1+g/(4(.76)-1)\). For \(n\le-2\) write \(y=|n|\Omega\). Then \(y\ge1.52\) and \(y^2/4>1-g(.90)/(y+.90)\) by substitution at the left endpoint and differentiation. This establishes the needed comparison at the inner end of band 2. On the remaining triangular bands \(j=3,4\), order 1 is favorable by its central speed.

## Scalar estimates and indexing

Use [18-front.cpp](../experiments/18-front.cpp). Write \(b_0+\gamma(V_n-1)\) for the upper bound tested on each adverse interval, including the factor from dividing by \(p\) if applicable. Use row numbers starting from zero in the array fluxes. The parameter bands \(j\) remain numbered as in 18-high.

For positive orders let \(t=\omega/(n\Omega-\omega)>0\), \(z=Xt\). Use the test of 18-outer with lower bound \(\max(n_0^2\Omega^2,.9^2(1+X/z)^2)\). For negative orders set \(y=|n|\Omega\), and use \(.9\gamma X/(y+.9)\) as the last term in the inequality of 18-outer. Use the tangent for a range of orders and direct evaluation for a single order.

The following pairs of consecutive rows give \(C,\beta\) in units \(10^{-5}\) with standard Chebyshev argument \(X/5-1\). The first column gives the first row. The lower order bound is \(n_0\).

| Row | Location | \(n_0\) | \(b_0\) | \(\gamma\) |
|---|---|---:|---:|---:|
| \(2j\) | Hexagon, \(j=0,1\) | 5 | 1 | \(g\) |
| \(36+2j\) | Hexagon | 3 | 1 | 1 |
| \(12+2j\) | Hexagonal exterior from \(X=.8125\) | 7 | \(1/p\) | \(1/p\) |
| 4 | Triangle, \(j=2\) | 2 | 1 | 1 |
| 10 | Triangle, \(j=2\), from \(X=.25\) | 4 | 1 | \(g\) |
| \(2j\) | Triangles, \(j=3,4\) | 2 | 1 | \(g\) |

The negative orders have one row per flux \(A\) with the same argument and units.

| Row | Location | Orders | \(b_0\) | \(\gamma\) |
|---|---|---:|---:|---:|
| \(16+j\) | Hexagon | \(-1\) | 1 | \(g\) |
| \(33+j\) | Hexagon from \(X=.59375\) | \(\le-3\) | 1 | 1 |
| \(21+j\) | Hexagonal exterior | \(-2\) | 1 | 1 |
| \(23+j\) | Hexagonal exterior | \(\le-5\) | \(1/p\) | \(1/p\) |
| \(16+j\) | Triangles | \(\le-1\) | 1 | 1 |
| 35 | Triangle, \(j=2\), from \(X=.25\) | \(\le-2\) | 1 | \(g\) |

Each row is used only for the characters and regions assigned to it. For example, band 2 on triangles uses row 4 and row 18 for characters 0 and 1. Character 2 uses the separate inner estimate and rows 10 and 35. On triangles 3 and 4 the negative bound with \(\gamma=1\) and positive one with \(\gamma=g\) cover all characters by the respective signs of \(V_n-1\).

## Compact tests and interfaces

In the hexagon test orders \(2,4\) individually. Use the same quadratic and finite-interval transform as in 18-unit with the following changes. The flux rows \(25+2j,26+2j\) for \(n=2\) use argument \(2X/L-1\) with \(L=2.25\) and \((b_0,\gamma)=(1,g)\). The rows \(29+2j,30+2j\) for \(n=4\) use \(L=4.25\) and \(b_0=\gamma=1/p\). The code multiplies the evaluator's derivative by \(10/L\). It checks that \(n\Omega<.9\) from the stated limit on. Before it use
\[
              z\ge \frac{X}{n\Omega/.9-1},\qquad
              z\le \frac{X}{n\Omega-1}
\]
where the upper bound applies only for a positive denominator. For \(n=4\) replace the denominator in the upper bound by \(\max(3,4\Omega-1)\), because in the exterior \(\Omega\le\omega\). In the code take the lower bound from the lower endpoint of \(X\) and upper denominator and the upper bound from interval division.

The code verifies that the first hexagonal interface lies between \(X=.59375\) and \(X=.8125\), with \(\Omega>1\) up to the former cut and \(\Omega>.88\) through the latter. At the interface \(z=X/3\) for order 4, and the code checks
\[
             \mu A_{-2}<1,\qquad
             p\mu(C_4-\beta_4 X/3)<.30.
\]
Together these are exactly the two charges allowed simultaneously by (1) of 17-disk90. The negative orders below \(-2\) in that character start with nonpositive flux. For \(n\ge7\) in the exterior up to .8125, the angular term alone dominates since \(n^2\Omega^2/4\ge(7\cdot.88)^2/4>7\cdot.88/(p(7\cdot.88-1))\). Orders \(\le-3\) in characters 0 and 2 up to .59375 pay by the angular term since \(9/4>1\). At all fixed interior cuts the corresponding starting flux is nonpositive by the tests on \(A,C,\beta\).

At \(X=10\) every applicable positive flux pair meets the junction table of 18-high by summing the coefficients. Use that end test with \(b_0\le7/6,\ \gamma\le1.30\). There is one adjustment to the negative flux table. In band \(j=1\), row 17 is continued at \(X=6.5\) by \(A=3(X-10)/175\) through 10. The entering value exceeds \(-.06\) by direct polynomial evaluation, so the jump is downward. The continued flux reaches zero at 10 and stays zero thereafter, since \(\Omega<.20\) there by the code and monotonicity and the transformed order \(-1\) has nonpositive multiplier for \(\Omega\le(g-1)\omega\). Each other negative flux at 10 is at least 1.20 if \(b_0=1\) or 1.50 otherwise. Thus the same constant negative-order end fluxes as in 18-unit work. The \(H^1\) limiting arguments there apply without change. These comparisons are strict on nonzero nonconstant angular orders. If only the zeroth angular orders occur then all potentials vanish and the full Dirichlet integral is strictly positive unless the mean-zero output is zero.

## Replay

Use the interval rules of 18-high and run in the experiments directory.

    clang++ -O3 -std=c++20 -ffp-contract=off -Wall -Wextra -Werror \
       -fsanitize=undefined -fno-sanitize-recover=all 18-front.cpp -o /tmp/front18
    /tmp/front18

My runs in separate bands gave 102827, 147631, 82266, 56534 and 35106 accepted boxes respectively.
