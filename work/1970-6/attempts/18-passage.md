# [1970-6](../../../catalog/1970/1970-6.json) · Quantitative principal passages for two tied leaders

29 December 2026. **Candidate geometric lemma** for finite positive frequency trials. This gives an error bound on first and subsequent turns. A negative trial still requires the index estimate. Use [16-collars](16-collars.md), including the principal period expansion, and the ordered edges, sections at critical time zero and constants of [18-tied](18-tied.md). The hypotheses here are
\[
 h\ge .75,\quad k\ge0,\quad 125h^2+293k^2\le 100,\quad
 \omega=.033,\quad P=2\pi n/\omega,\quad n=1,2,\ldots
\]
on either side of the principal graph in its small collar. Positions and distances are physical. Write \(x=|H+h|,\ A=\sqrt{4+h^2/\kappa^2},\ q^2=Ax/(2\kappa)\),
\[
 Q= C\exp(-n\kappa\pi/(4\omega)).
\]
By (1), (3) of 16-collars,
\[
 .819<\kappa,\quad 2.17<A<2.28,\quad C<4.86,\quad
 Q<2\cdot10^{-8n},\qquad |\log(q/Q)|\le 110n Q^2.
\]
For the exponential bound one can first use \(4.86e^{-19.49 n}\). For the last bound use \(x\le18e^{-P/4.90}\) for a first substitution, then \(x\le .81Q^2\) and \(Q\ge e^{-21 n}\). Use dimensionless elapsed time \(\kappa\tau\).

### Local comparison

For each saddle use the translate \(s=\pi/2,\ t=\pm\arccos k\). In signed coordinates
\[
 X=A\cos s,\qquad Y=(\cos t+h\cos s-k\sin s)/\kappa,\qquad
 a=X/A,\quad b=\kappa Y,\quad c=k\sqrt{1-a^2}-ha+b
\]
one has \(|XY|=q^2\). The position relative to the vertex is
\[
 z(X,Y)=(-2\arcsin a,\ \pm(\arccos c-\arccos k)/d).
\]
Its linear terms are unit vectors. Taking log absolute coordinates in the direction of increasing \(|X|\), the dimensionless time density is
\[
 F(X,Y)=\frac{l}{\sqrt{1-a^2}\sqrt{1-c^2}},
 \qquad d(\text{elapsed time})=F\,d\log|X|,
\]
since \(\dot X=-d X\sin s\sin t\). Reverse time for the other orientation.

Define \(\chi_X(X)=X e^{f_X(X)}\) with
\(f_X(X)=\int_0^X(F(v,0)-1)\,dv/v\), and define \(\chi_Y,f_Y\) by interchange. On each axis \(\chi\) is the signed critical exponential radius. In particular \(|\chi|=C_j e^{-\kappa|\tau|}\) on the adjacent critical half-edge by its leading physical distance. Write \(Z_X(v)=z(\chi_X^{-1}(v),0)\), \(Z_Y(v)=z(0,\chi_Y^{-1}(v))\). Each \(Z\) has a unit tangent at zero.

On \(|X|,|Y|\le .25,\ |XY|\le10^{-14}\), including rectangles from zero to such points, direct differentiation gives
\[
 .94<F<1.24,\quad |\partial_X F|,|\partial_Y F|<1,\quad
 |\partial_X\partial_Y F|<4,\qquad
 |\partial_X z|,|\partial_Y z|<1.3,\quad|\partial_X\partial_Y z|<1.
\]
Indeed \(|c|\le .538,\ |c_X|<.44,\ c_Y\le .867\). The inverse \(\chi\)'s exist for \(|v|\le .19\), with derivative below \(1.4\), since \(\chi'=F e^f\). Along the passage put
\[
 w=\log(|X|/q)+f_X(X)-f_Y(Y).
\]
Its derivative in \(\log|X|\) differs from \(F\) by at most \(4q^2\), by the mixed derivative bound. Whenever \(|w|\le\log(.19/q)\) within the chart,
\[
 \left|z(X,Y)-Z_X(\operatorname{sgn}(X)q e^w)
              -Z_Y(\operatorname{sgn}(Y)q e^{-w})\right|<10q^2.       \tag{1}
\]
Indeed the discrepancy between \(\chi_X(X)\) and \(\operatorname{sgn}(X)q e^w\) is at most \(e^{.5}q^2\), and similarly on the other axis. Combine the derivative bounds with the mixed difference of \(z\). Both endpoints \(|X|=.25\) and \(|Y|=.25\) have the respective exponential radii above .19, so the comparison covers the entire indicated time range.

### Synchronizing the sections

On the curved half-edges take the section at the same \(s\) as on the critical edge. Up to the cut \(|X|=.25\), use \(s\) as parameter, so \(\cos s\ge .25/2.28\), and
\(\cos t=k\sin s-h\cos s+(H+h)/(2\cos s)\).
The critical \(|\sin t|\) is at least \(D_0\ge\sqrt{.2}\). Hence the physical error is at most \(20q^2\), and the change in the dimensionless time integral, with density \(l/(\cos s|\sin t|)\), is below \(2000q^2\). Indeed the derivative of \(1/\sqrt{1-c^2}\) has modulus below 12 on this range and \(\int\sec^2s\,ds\) over the interval is less than 20. On the vertical halves use \(t\), taking the same cut in \(t\) as at \(|Y|=.25\) on the axis. Here \(|\cos t-k|\ge.25\kappa>.20\). Solving
\[
 a(\cos t+ha-k\sqrt{1-a^2})=(H+h)/2
\]
on the branch near zero gives \(|a|<3q^2\) by monotonicity. The change in \(\dot t=-d(\sin s\cos t+h\sin 2s+k\cos2s)\) is below \(7q^2\) and its absolute value exceeds .17. Thus the position error is below \(10q^2\), and the dimensionless time error below \(2000q^2\) since each length in \(t\) is less than 3. At the vertical cut the actual \(|Y|\) may differ from .25 by \(4q^2\). Moving the cut back to .25 on the actual orbit costs at most \(100q^2\) in position and time, by these same speed bounds.

At either cut compare \(w\) with the signed log of the critical exponential radius divided by \(q\). The discrepancy is below \(6q^2\) because the other coordinate is \(4q^2\) in absolute value. Integrating the preceding derivative estimate across the chart adds at most \(180n q^2\). Replacing \(q\) by \(Q\) now shows that the time between successive sections differs from \(\log(C_v C_c/Q^2)=n\kappa\pi/(2\omega)\) by less than \(6000n Q^2\). The pieces belong to one orbit by continuation across every active quadrant, preserving the edge orders of 18-tied. Thus in a full period the time origins can be taken at the critical sections with accumulated dimensionless error \(<25000nQ^2\).

In particular, using each section's own actual time origin and the radius \(\rho=C_j e^{-\kappa|\tau|}\), on the inner passage \(\rho,Q^2/\rho\le .18\) the physical position relative to the vertex differs from
\[
                 Z_j(\pm\rho)+Z_{j'}(\pm Q^2/\rho)                    \tag{2}
\]
by at most \(4000nQ^2\). Here the two signs are the actual coordinate signs and \(Z_j,Z_{j'}\) are the two different axis maps. This follows from (1), since each radius has log error \(<3000nQ^2\) and each \(Z\) has derivative below 2. For \(\rho\ge .18\) up to the section the error relative to the corresponding critical position alone is below \(20000nQ^2\), by the same axis comparison at the cut and the regular estimates above, using physical speed divided by \(\kappa\) below 4. One may use (1) slightly past \(.19\) on a single axis at the cut by comparing \(\chi(X)\) directly with the critical coordinate there, allowing an extension by \(10^{-8}\) in \(|X|\) or \(|Y|\). All preceding derivative bounds remain strict under that extension. These assertions are for each half up to its turn, with (2) allowing continuation onto the other half as long as both radii obey the given bound.

