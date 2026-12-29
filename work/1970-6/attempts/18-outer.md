# [1970-6](../../../catalog/1970/1970-6.json) · Projecting the negative second order

29 December 2026. **Candidate comparison** extending [18-mid](18-mid.md) to \(1.22\le\omega\le1.30\), \(0\le\phi\le.56714\), using [17-anchor22](17-anchor22.md) on the first cap. I use the characters, angular frame, notation, period and end estimates of [18-high](18-high.md) and 18-mid. The changes are an extra projection estimate, new fluxes and a short initial segment treated directly for one family of positive orders.

## The angular projection

Pay a fraction \(1-1/1.22\) of the squared norm by Poincaré in the hexagonal classes 0 and 2 as in 18-mid. The potential in the remaining comparison is \(1+1.22(V_n-1)\). In hexagonal class 1 the multiplier stays \(V_n\). Leave its cap \(\Omega>\omega\) in the principal hexagon to 17-anchor22. On its hexagonal exterior, reserve \(1/5\) of the Dirichlet energy for \(n=-2\). With \(\langle\cdot\rangle\) angular average and \(\bar A=\langle|\nabla H|^2\rangle\),
\[
 \langle|\nabla h|^2\rangle\ge
 \frac{|h'_{-2}|^2}{\langle|Z_X|^2\rangle}
       +\frac{4\Omega^2 |h_{-2}|^2}{\bar A}.
\]
Indeed use Bessel on the angular vector fields \(e^{2i\theta}Z_X,e^{2i\theta}Z_\theta\), orthogonal by reflection. The first coefficient is at least \(R\) by (2) of 18-high. Applying the ordinary frame on the other \(4/5\) thus gives the full \(R\) for this order, and an angular coefficient corresponding to
\[
                  K=X/B+(X/\bar A-X/B)/5.
\]
All other orders in this exterior use \(4/5\) of their ordinary frame. The first order there needs no payment.

Here \(x=H+l,\ x_c=4/Q\) on the hexagon. By the divergence theorem and \(\Delta H=-H\),
\[
          \bar A=\Omega(X)\int_x^{x_c}(s-l)\,\frac{ds}{\Omega(\log(x_c/s))}.
\]
Let \(z=\max(x,l)\). Drop the nonpositive part. Since \(\log(x_c/l)\le1.51\) and the interval tests give \(w\ge .5,\ \Omega\ge .6\) through \(X=1.51\), the speed ratio on \(s\ge z\) is at most
\(\sqrt{z/s}\min(1,\Omega(X)/.6)\), by splitting the ratio at \(z\). Thus
\[
 \bar A\le m_0=2\sqrt z(\sqrt{x_c}-\sqrt z)
 \left((x_c+\sqrt{x_c z}+z)/3-l\right)\min(1,\Omega(X)/.6).
\]
The code uses this improvement only in rectangles entirely above \(X=.05\) and only if stronger than the ordinary bound.

## Scalar comparisons

For [18-outer.cpp](../experiments/18-outer.cpp), write \(b_0,\gamma\) for the coefficients of the potential upper bound \(b_0+\gamma(V_n-1)\), after dividing out any common energy factor. Index the five parameter intervals of 18-high by \(j=0,\ldots,4\). For positive orders in the adverse region use (3) there with \(1\) subtracted in \(D\) replaced by \(b_0\), \(1.30\) in \(G\) replaced by \(\gamma\), and maximum
\[
        \max(n_0^2\Omega^2,(1.22)^2(1+X/z)^2),\qquad z=Xt .
\]
Here \(n_0\) is a lower bound on the order. In the array fluxes, rows \(2i,2i+1\) give \(C,\beta\) respectively in the Chebyshev basis of 18-mid through degree 15, with units \(10^{-5}\).

* For \(i=j\) use \(n_0=2,b_0=1,\gamma=1.22\) except that \(j=2\) uses \(\gamma=1\). Index 5 supplements \(j=2\) with \(n_0=3,b_0=1,\gamma=1.22\). Indeed on triangles the classes requiring the larger multiplier are 0 and 1, and any first order on them is favorable.
* For \(j=0,1\) use \(i=j+6\) on the hexagonal exterior of class 1, with \(n_0=4,b_0=\gamma=1.25\). Begin at \(X_*=.3203125\). The code checks \(\Omega<1.22\) from there, and \(\Omega>1.15\) up to there. Before this cut, use zero flux since \(n^2\Omega^2/B\ge4(1.15)^2>1.25\cdot4.6/(4.6-1.30)\), using \(B\le4\). At the cut \(C<0,\beta>0\), allowing the transition without loss.

For negative orders use row \(16+i\) as flux \(A\) in the notation of 18-mid. Check
\[
 X((1-w)A-A'-b_0)-\rho A^2+K y^2+\frac{1.22\gamma X}{1.22+y}>0,\qquad y=|n|\Omega.
\]
Use \(K=X/B\) unless improved above. As in 18-mid use the tangent check after clamping the lower numerator at zero, except for the isolated order where direct interval evaluation suffices.

* At \(i=j\) use \(|n|\ge1,b_0=1\), with \(\gamma=1.22\) on the hexagon and \(\gamma=1\) on the triangles.
* For \(j=0,1\) use \(i=j+5\) for \(n=-2,b_0=\gamma=1\) in the hexagonal exterior of class 1, and \(i=j+7\) there for \(n\le-5,b_0=\gamma=1.25\). At every possible cap edge both fluxes are nonpositive by the check when \(\Omega\ge1.22\).

The end comparison uses the same energy fractions, dropping the angular improvement. For positive orders the discriminant in 18-high is still negative after subtracting another .25 from the constant term of the quadratic in \(t\), since \(b_0\le1.25,\gamma\le1.30\). For negative orders with \(b_0=1\) take constant flux 1.30 as in 18-mid, and with \(b_0=1.25\) take 1.65 since
\(1.65(1-1.02/Y)-1.65^2/(.4Y^2)-1.25>0\) for \(Y\ge9.45\).
At \(X=10\) the positive rows meet the last two columns of the same junction table in 18-high, and negative row sums give at least the stated constant flux in each case. Thus the same boundary argument and passage to \(H^1\) apply. This exterior estimate needs no trace charge from the cap.

## Replay

Run in the experiments directory using the interval conventions of 18-high and the translated polynomial recurrence of 18-mid.

    clang++ -O3 -std=c++20 -ffp-contract=off -Wall -Wextra -Werror \
        -fsanitize=undefined -fno-sanitize-recover=all 18-outer.cpp -o /tmp/outer18
    /tmp/outer18

My run gave 50 successful lines and 21828, 47146, 29364, 22678 and 33139 accepted boxes by parameter band.
