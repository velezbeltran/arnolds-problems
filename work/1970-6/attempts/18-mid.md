# [1970-6](../../../catalog/1970/1970-6.json) · The comparison outside a first triangular cap

29 December 2026. **Candidate comparison** for the equal-amplitude triangular triple on the basic torus at \(0\le\phi\le.56714,\ \omega\ge1.30\). I use the coordinates, frame, end bounds and interval conventions of [18-high](18-high.md). This note covers all orders except one character on a single disk. With nonnegativity on that disk from [17-anchor](17-anchor.md), the two comparisons would give nonnegativity for the full frequency range. Conjugation covers negative frequencies of the same magnitudes.

## Characters and allocation

Split rotation by \(120^\circ\) into its three characters. Since this symmetry preserves the flow, the form splits as well. The polygons retain the same characters, but the order of traversal of reflection sectors is opposite on the triangles and the hexagon. Indeed rotation shifts the time angle by one third of a period with sign determined at the center, by continuity and the discrete shift. Thus the class of angular orders \(n\bmod3\) on one triangle or the other is the negative of the class on the hexagon. We use the same \(e^{-in\theta}\) convention as in 18-high. Let \(\mathcal B=\{\Omega>\omega\}\) in the principal hexagon, possibly empty. First order on the triangles is always favorable, since the central speed \(1.5/\sqrt{1+c^2}\) is below one on their ranges.

For the hexagonal classes 0 and 2, on the full mean-zero torus pay the fraction \(1-1/\gamma\) of the squared norm with the same fraction of the Dirichlet integral by Poincaré, with \(\gamma=1.21\). The rescaled potential is \(V_n^\gamma=1+\gamma(V_n-1)\). For hexagonal class 1 use \(\gamma=1\), without Poincaré, and leave the interior of \(\mathcal B\) out of the proof. Its exterior is restricted only if the disk is nonempty. For this last character the hexagonal orders greater than one begin at 4, and negative orders begin at \(-2\) in decreasing order. In the triangles the positive orders begin at 2 and the negative orders at \(-1\).

The positive first order on the exterior and the zeroth order, where applicable, therefore need no payment in these tests. In particular the comparison below allows unrestricted traces at the interface except for the usual zero of the first coefficient at a regular pole.

## Scalar tests

The code [18-mid.cpp](../experiments/18-mid.cpp) includes the 18-high frame implementation. Its first five rows use the parameter intervals there in the same order. Rows numbered 5 and 6 starting from zero repeat the two hexagonal intervals. For all these rows use \(X\in[0,10]\) and notation (1)–(3) there.

* In rows 0 and 1 use \(\gamma=1.21\) on all positive orders at least 2 and all negative orders. In rows 5 and 6 use \(\gamma=1\), positive orders at least 4 and negative orders at most \(-2\). These last two rows have an additional check for the boundary of \(\mathcal B\).
* In the triangle rows 2, 3 and 4 use \(\gamma=1.21\) for all positive orders at least 2 on their adverse sides, and \(\gamma=1\) for all negative orders. These choices also cover the other value of \(\gamma\) by the respective signs of \(V_n-1\).

For positive orders the array pos gives the Chebyshev coefficients of \(C,\beta\) in units \(10^{-5}\). The test (3) of 18-high is unchanged except that \(1.30\) in \(G\) becomes \(\gamma\) and the maximum is
\[
          \max\left(n_0^2\Omega^2,\ (1.30)^2(1+X/z)^2\right)
\]
for the smallest tested positive order \(n_0\). Indeed \(n\Omega=\omega(1+X/z)\) as before. On the end use the very same positive flux in \(Y\), since its proof dropped the angular payment and used \(1.30\) as the larger coefficient of \(t\). The endpoint sums of the coefficients at \(X=10\) still meet the last two columns of the junction table there.

For negative orders take the flux \(A(X)\) whose twelve coefficients in neg, including trailing zeros, use the same units and Chebyshev convention. This letter denotes a flux, distinct from the squared speed of 18-high. Use \(y=|n|\Omega\), and let \(j\) be the smallest tested absolute negative order. The transformed potential is at most \(1-\gamma(1.30)/(y+1.30)\). As in (3) of 18-high we require
\[
 D_0+K y^2+M/(y+1.30)>0,\qquad y\ge j\Omega,\qquad
 D_0=X((1-w)A-A'-1)-\rho A^2,\quad K=X/B,\quad M=1.30\gamma X.
\]
Use the lower endpoint of \(M\), clamped below at zero by nonnegativity of the exact quantity, replace the fraction by any tangent at \(t>0\), and write \(y=u+s\) with \(u\) a positive lower bound on \(j\Omega\). With \(p=M/(t+1.30)^2\) using the lowered \(M\), the constant and linear coefficients are
\[
 D_0+K u^2+M/(t+1.30)+(t-u)p,\qquad 2Ku-p .
\]
The program checks positivity for all \(s\ge0\) by the same discriminant criterion as before. The Newton steps only propose a tangent, using positive quantities. On the end take the constant flux \(1.30\). Dropping angular gradient energy and bounding the potential by one leaves at least
\[
       (1-1.02/Y)1.30-1-(1.30)^2/(.4Y^2)>0,\qquad Y\ge9.45 .
\]
The interior values \(A(10)\) all exceed \(1.30\) by the row sums.

For the additional exterior check in rows 5 and 6 the code requires \(A,C\le0\) wherever \(\Omega\ge1.30\) and also checks \(\beta>0\). This gives nonpositive flux for both tests at the left endpoint if the disk is nonempty. The lower boundary term therefore causes no charge. There is no such endpoint in the \(Y\) end, by monotonicity and the speed bound from 17-end. At a center, an interior pole or the junction at \(X=10\), use the same endpoint argument as in 18-high.

Consequently the stated exterior comparison holds. The triangular cells and the hexagonal exterior have strict surplus for every nonzero nonconstant angular coefficient. In the whole-torus comparisons the zeroth order has strictly negative transformed potential. In the class with the cap removed the zeroth order does not occur.

## Verification

Use the interval rules of 18-high including its analytic estimates on the period series. The changes in the number of angular subdivisions do not alter those bounds. The added degree-eleven evaluator uses the same translated polynomial recurrence as the degree-seven one. The code prints the five parameter bands in order, ten unit \(X\)-intervals in each, including the tests for rows 5 and 6 whenever processing 0 and 1. Run in the experiments directory.

    clang++ -std=c++20 -O3 -ffp-contract=off -Wall -Wextra -Werror \
       -fsanitize=undefined -fno-sanitize-recover=all 18-mid.cpp -o /tmp/mid18
    /tmp/mid18

My run gave 50 successful lines with 21082, 25992, 37527, 31934 and 37732 accepted rectangles, respectively.

