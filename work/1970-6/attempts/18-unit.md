# [1970-6](../../../catalog/1970/1970-6.json) · Exterior comparison through unit frequency

29 December 2026. **Candidate estimate** for the basic triangular equal-amplitude triple on \(0\le\phi\le.56714\), \(1\le\omega\le1.22\). It combines with [17-cap](17-cap.md) on the first hexagonal cap. Use the frame, variables and angular conventions of [18-high](18-high.md), the Poincaré reduction of [18-mid](18-mid.md) and the Bessel projection of [18-outer](18-outer.md). The changes are the payment at the first interface, the restriction to the actual range of the second-order multiplier and new scalar fluxes.

## Allocation

In classes 0 and 2 on the hexagon, corresponding respectively to classes 0 and 1 on the triangles, pay \(1-1/1.29\) times the norm squared by the same fraction of the global Dirichlet energy. The remaining potential after rescaling is \(1+1.29(V_n-1)\). First order on the triangles is favorable throughout by the central speed bound \(1.5/\sqrt{1+1.15^2}<1\).

In class 1 leave the hexagonal disk \(\Omega>\omega\) to 17-cap. Elsewhere use the original \(V_n\). In its hexagonal exterior reserve \(1/7\) of the gradient integral for Bessel projection onto order \(-2\). As in 18-outer this order retains the whole radial frame and can use
\[
           K=X/B+\tfrac17\max(0,X/m_0-X/B)
\]
in the angular test, with the same upper bound \(m_0\) for the average squared speed. All other orders there retain \(6/7\) of their ordinary frame. In this exterior the first order is favorable and at a regular pole has its required zero.

## Scalar checks

In [18-unit.cpp](../experiments/18-unit.cpp) keep the five parameter bands \(j=0,\dots,4\) and the row indexing of 18-outer. The energy fractions just described are constant wherever their fluxes are used. For the positive orders use the same potential upper bound \(b_0+\gamma t\), \(t=\omega/(n\Omega-\omega)>0\), and the same comparison with lower bound \(\max(n_0^2\Omega^2,(1+X/z)^2)\) for \(n^2\Omega^2\), where \(z=Xt\).

* For \(i=j\) use \(n_0=3\) on the hexagon and 2 on triangles. Take \(b_0=1,\gamma=1.29\), except that band 2 uses \(\gamma=1\) with supplemental \(i=5\), \(n_0=3,\gamma=1.29\) as before.
* For \(i=j+6\), \(j=0,1\), use \(n_0=4\), \(b_0=\gamma=7/6\) on the hexagonal exterior of class 1 from \(X_*=.65625\) onward. The code checks \(\Omega<1\) from this cut, \(\Omega>.96\) through it and \(\Omega>1.22\) up to \(X=.25\). Thus the boundary of the cap lies between .25 and \(X_*\). Use zero flux for these positive orders up to the cut since \(4(.96)^2>(7/6)(3.84)/(3.84-1.22)\), and the next flux starts negative as checked at the cut.

For negative orders replace the last fraction in the residual of 18-outer by \(\gamma X/(1+y)\), \(y=|n|\Omega\), and use the corresponding tangent test or direct substitution. Use rows \(16+i\) as previously.

* For \(i=j\) take \(|n|\ge1,\ b_0=1\), \(\gamma=1.29\) on the hexagon, 1 on triangles.
* At \(i=j+5\), \(j=0,1\), use the isolated order \(-2\), \(b_0=\gamma=1\). At \(i=j+7\) use \(n\le-5,\ b_0=\gamma=7/6\). Both tests start only at \(X=.25\). At all possible cap edges the latter flux is nonpositive. For order \(-2\) the flux \(A\) is allowed to be positive if
\[
                  \mu A=4 e^{-X}A/(Q\Omega)<.90 .
\]
The resulting lower boundary loss is at most \(.90|h_{-2}|^2\) in area units \(dA/(2\pi)\), exactly as required by (1) of 17-cap.

## The second positive hexagonal order

Use the special pair of rows \(25+2j,26+2j\), \(j=0,1\), in the same units \(10^{-5}\) but with Chebyshev argument \(X-1\). This is why the code uses five times the input and multiplies the returned derivatives by five. For \(X\ge2\) the test checks \(\Omega<.5\) on the compact range and monotonicity extends this. On \(X\le2\) use (3) of 18-high with \(\gamma=1.29\), exact angular contribution \(4K\Omega^2\), and flux \(C-\beta z\). Incorporate the angular contribution into \(D\), giving the quadratic \(F(z)=D+Gz+Jz^2\).

Where adverse, \(2\Omega>\omega\), so on a parameter panel use a lower endpoint \(a\) from \(X_{\min}/(2\Omega_{\max}-1)\). The program tests \(F(a)>0\) and positivity throughout the half-line via the shifted quadratic as in 18-mid. If this fails, require \(2\Omega_{\min}>1.22\) and use an upper endpoint \(b\) from \(X_{\max}/(2\Omega_{\min}/1.22-1)\). These bounds follow from monotonicity in \(\omega\). For \(a\le z\le b\) set \(z=(a+bu)/(1+u)\), \(u\ge0\). The polynomial after clearing the denominator has coefficients
\[
                F(a),\quad 2D+G(a+b)+2Jab,\quad F(b),
\]
so the endpoint and discriminant tests in the code suffice. This flux is only needed up to its pole. Its weighted boundary term tends to zero there by the same zero-trace argument as in 18-high.

## End and replay

At \(X=10\) all applicable positive row sums satisfy the junction table in 18-high. The end calculation there still works after reducing the constant term by \(1/6\), since \(\gamma\le1.30\). For negative orders use constant end flux 1.20 for \(b_0=1\) and 1.50 for \(b_0=7/6\). Each is below the incoming row sum and satisfies \(A(1-1.02/Y)-A^2/(.4Y^2)>b_0\) on \(Y\ge9.45\). At all remaining endpoints apply the arguments in 18-high. Thus the exterior comparisons plus the first cap give nonnegativity, with strictness on nonzero admissible mean-zero outputs.

Use the interval rules of 18-high from the experiments directory.

    clang++ -O3 -std=c++20 -ffp-contract=off -Wall -Wextra -Werror \
       -fsanitize=undefined -fno-sanitize-recover=all 18-unit.cpp -o /tmp/unit18
    /tmp/unit18

My runs by bands gave 29541, 97604, 100712, 45673 and 31721 accepted boxes respectively.
