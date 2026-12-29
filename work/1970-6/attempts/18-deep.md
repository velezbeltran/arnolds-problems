# [1970-6](../../../catalog/1970/1970-6.json) · First resonance in a triangular cell

29 December 2026. **Candidate auxiliary comparison.** Use the equal triangular triple, parameters, lifted phase \(c\), angular coordinate, \(X\) and frame (2) of [18-high](18-high.md). Consider a triangular polygon in \(1.15\le c\le1.334\), \(0<X\le1/4\). Let \(.90\le\omega\le1\), and suppose \(\Omega\) at \(X=1/4\) is between .76 and .90. In the class of orders \(n\equiv 1\pmod3\) use potentials
\[
                    1+\gamma(V_n-1),\qquad 1\le\gamma\le1.26 .
\]
Then on this inner region the Dirichlet integral strictly dominates the total potential for each nonzero \(H^1\) output whose first order has zero trace at an interior resonance. There is no charge at the outer boundary. Consequently this part of the first resonance can be compared independently of all the higher poles on this cell.

## Projection on the first order

Use one fifth of the energy with the usual frame \((R,\Omega^2/B)\) and the other four fifths for the Bessel estimate of [18-outer](18-outer.md) on the first order. Retain **both** averaged improvements. Write
\[
 T=X\Omega^2/B,\qquad U=X\langle|Z_X|^2\rangle,\qquad
 W=X\Omega^2/\langle|\nabla H|^2\rangle .
\]
Then the first-order radial and angular coefficients after multiplication by \(X\) are \(X^2/\rho\) and \((T+4W)/5\), where
\[
        \rho=5/(R/X+4/U).
\]
These identities for the chosen lower bound use the symmetry \(\langle Z_X\cdot Z_\theta\rangle=0\) as in 18-outer. For negative orders the multiplier is at most one. For positive orders \(n\ge4\) it is at most two since throughout this region \(\Omega>.76\) by the speed bound at \(X=.25\) and monotonicity. The code verifies \(4T/5>X\) and \(16T/5>2X\), so these comparisons are strict.

Use the flux of (3) of 18-high on the first order with
\[
 C=.78-X/5,\qquad \beta=.64+X/5,\qquad z=X\omega/(\Omega-\omega).
\]
Where \(\Omega>\omega\) the upper multiplier is \(1+1.26z/X\). The quadratic coefficients to test are
\[
 D=X((1-w)C-.8)-\rho C^2+(T+4W)/5,\quad
 E=((2w-1)X+1)\beta+X/5+2\rho C\beta-1.26,\quad
 F=\beta(w-\rho\beta).
\]
The routine checks \(D,F>0\) and either \(E\ge0\) or \(4DF>E^2\). No endpoint cost occurs by the same center and pole argument as in 18-high. Beyond the pole, or for the entire first order if \(\Omega_c\le\omega\), the multiplier is nonpositive.

## Averaged coefficients and replay

Use [18-deep.cpp](../experiments/18-deep.cpp). In the centered chart of 18-high the routine geom returns the three quantities
\(s=|\nabla H|^2/v^2,\ N=v^2 q^2/|\nabla H|^2\) and the integrand of \(h=v\eta\) in the middle-phase variable. Thus
\[
 U=(X/v^2)\langle N+v^2 s h^2\rangle,\qquad
 W=(X/v^2)\Omega^2/\langle s\rangle .
\]
In each of the two halves of the integration in that chart, integrate from the reflection endpoint \(y\) of the middle-phase variable to zero in 112 equal panels. Use positive angular length element
\(\Omega Q\,|dz|/(d\sqrt g)\)
and the same successive hulls as for (11) of 18-high. Use \(3/\pi\) times the resulting sixth integrals as angular means. In bounding \(U\) above and \(W\) below the code uses \(\pi>3.14159\). The ordinary frame uses 160 panels on each side. All remaining interval conventions are as in 18-high.

    clang++ -O3 -std=c++20 -ffp-contract=off -Wall -Wextra -Werror \
       -fsanitize=undefined -fno-sanitize-recover=all 18-deep.cpp -o /tmp/deep18
    /tmp/deep18

My run from the experiments directory gave 43577 accepted rectangles.
