# [1970-6](../../../catalog/1970/1970-6.json) · Independent check of the projected shift

29 December 2026. **Conditional pass.** I checked [18-projected](../attempts/18-projected.md) (SHA-256 prefix 0183c5f0) with [18-shift](../attempts/18-shift.md) c41cca75 for the \([.33,.49]\) character \(-1\) extension and its separate scalar estimates. The following findings assume the position and cost estimates from 20, as well as the diagonal frame and reduced positive-order estimates, which I wrote. This is not independent review of those inputs.

* In the normalized derivative basis, expanding \(\det(M-D)\ge0\) gives \(dM_{22}\le1+d-u\). Thus \(\langle d(M_{22}-t)\rangle\le d(1-t)+\delta(1-P)\le1-td-(1-d)P\). The other numerator is \(1-td-\delta(1-P)\). The mixed entry in the inverse changes sign upon reflecting about the angle origin, since the metric itself has this symmetry with the angular direction reversed. The bound is on the inverse **after** angular averaging and inversion as specified there. Adding back \(tD\) yields precisely (1).
* The affine correction uses a constant physical gradient in all three polygons, so the cross term with the periodic gradient integrates to zero even though the correcting affine primitives need not agree at the seams. The normalized charge is \(8\pi/\sqrt3\). The minimized higher-order price \(tp/(t-p)\) results from retaining \(t\), while paying the unshifted potential with \(p\) on the original output. Including the two cap costs and 14.52, my arithmetic gives upper bounds 15.654235, 15.633043, 15.615377 in increasing band order, beneath the indicated gains.

* In the hexagon the difference of the two interface fluxes has the sign \(x_*\mu[-\Delta c|w|^2+2\Delta d\Re(\bar w\beta)]\), attained optimally at \(w=\beta\Delta d/\Delta c\). The interval test really checks \(\Delta c>0\) by the positive denominator requirement and the negative nonzero denominator in \(\beta\) by direct substitution. Using raw diagonal coefficients on some boxes weakens the estimate, since the flux is proposed independently and no derivative of those coefficients occurs. The sign of the internal jump for the order \(-2\) test likewise follows from \(c^-<0=c^+\) and the minus sign in the flux.
* For the triangle write \(Y=1-\omega/\Omega\), so \(Y'=U(1-Y)\). In the square using \(K_0+R_*U/Y\) the terms in \(R_*U^2\) cancel by \(-Y^{-2}+(1-Y)Y^{-2}+Y^{-1}=0\). The remaining coefficient is exactly \(D\) of the note. I get \(r^2b/f=\widehat T+(\widehat R L_1)^{\boldsymbol\cdot}-\widehat R L_1(L_1-r^2U)\), using \(r^2 f'/f=L_1=-A_0\tanh\tau\). Signs of the phase on opposite triangles disappear on squaring. The Chebyshev variable is \(1-2r^2\), with derivative 4 in \(x\). I checked the dot derivatives of \(P,d,U,\widehat R,A_0\), including the factor \(1/2\) in \(\dot P\). With \(Q\le0\), increasing \(Y\) lowers \(D\), as used in the upper sum. If a box may extend outside the cap, clipping the cost at zero from below preserves an upper bound.

**One minor clarification.** The test for the endpoint \(r=.983\) in the reviewed script checked the output of the integrated bound function for zero. That can also occur for a negative clipped integrand, independent of the speed comparison. I verified the speed directly at that point. In the experiments directory, with the same enclosing AGM routine,

    from runpy import run_path
    t=run_path("18-tricap.py")
    I,S,ag=t["I"],t["S"],t["ag"]
    r=I(983)/1000
    z=(3+r)*(3+r)*(3+r)*(1-r)/((3-r)*(3-r)*(3-r)*(1+r))
    o=(3*(3-r)*(3-r)*(3-r)*(1+r)).root()*ag(z)/12
    assert o.b*1000<330*S

The speed is about .329570805, so this has no effect on acceptance. The \(-1\) triangular scalar test uses .32 in the program, stronger than the .33 stated in the note.

I reran the five Python scripts with assertions. The versions checked and outcomes are as follows.

| Script in experiments | SHA-256 prefix | Reproduced |
|---|---|---|
| 18-deltoid.py | 557fda52 | projected checks 27 and 101 |
| 18-negative2.py | d98f2a00 | 8124 and 30503 |
| 18-shift.py | a3b202c4 | gains greater than 15.72, 15.73 and 16.28, with all three exact printed numerators matching |
| 18-tricap.py | 94f4a75d | 49663, 18758, 2374, cost below .156, .069 and 0 respectively |
| 18-triangle.py | f954da9b | 667 boxes, \(n\ge2\) all frequencies by the all-\(\xi\) quadratic test of 17-deltoid |

I found no remaining defect in this range under the stated inputs.

