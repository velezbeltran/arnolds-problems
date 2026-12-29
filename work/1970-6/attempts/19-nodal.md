# [1970-6](../../../catalog/1970/1970-6.json) · Strict nodal tests from slow variations

Candidate necessary conditions on **each moving component** of an arbitrary smooth stationary Euler field \(X=J\nabla H\) on the unit round sphere. Write \(Z=\{X=0\},\ L=X\cdot\nabla,\ v=|X|,\ \zeta=\Delta H,\ d\zeta=q\,dH\) off \(Z\), and put \(q=0\) on \(Z\). Write \(\Pi g\) for the flow-time average on each regular orbit circle, extended by zero on \(Z\). This defines an operator up to null sets by Sard and coarea. Norms below use ordinary spherical area. Failure of any necessary condition gives bounded gaps between positive times conjugate to the initial point.

## The projected form

Let \(\mathcal V\) be the closure of smooth tests supported off \(Z\) in the norm with square
\(\int |dg|^2+(1+|q|)|g|^2\). Every Lipschitz function vanishing on \(Z\) of finite such norm belongs to \(\mathcal V\). Indeed use cutoffs removing an \(\epsilon\)-neighborhood, with gradient \(O(\epsilon^{-1})\). The cutoff derivative cost tends to zero by the first-order bound in the shrinking collar, and the original derivative vanishes almost everywhere on \(Z\) by density points. Smooth off the removed neighborhood. Every \(Ly\) for \(y\) smooth is an example since \(|q|v\le|\nabla\zeta|\).

Unless bounded gaps hold one must have, for real \(g\in\mathcal V\),
\[
        B(g)=\int |dg|^2+q|(1-\Pi)g|^2\ge0 .                      \tag{1}
\]
Indeed every smooth \(g\) compactly supported off \(Z\) can be approximated in the stated norm by \(f-Ly\), with \(f\) a smooth first integral of finite weighted norm and \(y\) smooth, by [19-density](19-density.md) with \(w=1+|q|\). The slow test \(a f-a'y\) of [19-local-spin](19-local-spin.md) gives \(B(f-Ly)\ge0\) since \((1-\Pi)(f-Ly)=-Ly\) off \(Z\). Here \(J\nabla\zeta\cdot\nabla f=0\) by collinearity and continuity, including stagnant interiors. The average is orthogonal projection off \(Z\) in the \(L^2\) norms with each of the weights \(1,q_+,q_-\) by coarea because the weights are constant on each orbit. Thus the passage to (1) requires no upper or lower integrability assumption on \(q\) by itself.

If \(B(g)=0\), polarization with smooth tests supported off \(Z\) implies
\[
                      \Delta g=q(g-\Pi g)\qquad\text{off } Z.       \tag{2}
\]
This is a local distribution identity, including on regular **arcs of critical levels**. Its right side is locally square integrable by the projection bound and smoothness of \(q\) off \(Z\). Thus \(g\in H^2_{\rm loc}\) off \(Z\) by local elliptic regularity. The same conclusion for compact smooth tests in one ordinary regular annulus needs only splitting off their orbit averages and taking time primitives, as in [19-capacity](19-capacity.md).

## A nodal matrix

Fix a moving component \(U\) and any constant \(b\in\mathbb R^3\) with \(u=b\cdot X\) nonzero somewhere there. On the connected nodal domains \(D_i\) of \(\{u\ne0\}\cap U\), set \(u_i=\mathbf1_{D_i}u\) extended by zero. For every bounded real sequence \(a_i\), not all identical, one necessarily has the **strict** condition
\[
              \boxed{\displaystyle
                 \int_U q\left|\sum_i a_i\Pi u_i\right|^2<0 .}    \tag{3}
\]
There is no sign hypothesis on \(q\). Equivalently the Gram form of the projected nodal pieces for the signed measure \(-q\,dA\) is positive definite modulo the constant coefficients. In particular there can be no linear dependence among the orbit integrals other than the sum relation, even if the coefficients are merely bounded.

Indeed \(g=\sum_i a_i u_i\) is Lipschitz: on a short minimizing geodesic between points in different domains, compare the values to zero at the first and last exits. Its weak gradient is \(a_i\,du\) on \(D_i\) and zero almost everywhere on the remaining zero set. It has finite weighted norm and belongs to \(\mathcal V\). Since \(\Delta u=qu\) off \(Z\) by rotation invariance, testing the smooth global Laplacian of \(u\) against \(\sum_i a_i^2 u_i\) gives
\(\int |dg|^2+qg^2=0\). Thus \(B(g)\) equals minus the integral in (3), by orthogonality. Equality gives (2). But \(\Delta g=qg\) already on the nodal domains and hence almost everywhere in \(U\): on the remaining zero set both first and second weak derivatives vanish almost everywhere by \(H^2_{\rm loc}\) and the Sobolev level-set property applied twice. Consequently \(\Delta g=qg\) weakly throughout \(U\). It follows by local elliptic regularity and unique continuation, as proved using logarithmic coordinates in [19-mirror](19-mirror.md), that \(g=a_i u\) throughout \(U\) on choosing any one domain. This forces all coefficients equal. Conversely equal coefficients give \(\Pi g=0\) since \(u=L(b\cdot x)\).

For instance, taking \(a_i\) to be the sign on \(D_i\), the necessarily strictly negative integral in (3) becomes
\[
       \sum_{\text{bands in }U}\int
           \frac{q(h)}{P(h)}
                \left(\oint_{\gamma_h}|d(b\cdot x)|\right)^2 dh .  \tag{4}
\]
Here \(P\) is the period, the sum uses maximal regular annuli, and \(h=H\). Both signs occur by zero time mean and the existence of regular orbit circles through an open region where \(u\ne0\). The formula follows from \(u\,dt=d(b\cdot x)\). In general each \(\oint u_i\,dt\) is the sum of the signed changes of \(b\cdot x\) over the arcs in \(D_i\). All integrals are absolutely convergent before summing over bands since \(|g|\lesssim v\) and projection contracts in the weighted norm.

## A symmetry consequence

Suppose a preserving rotation \(R\) with axis \(b\) maps \(U\) to itself and moves a nodal domain \(D\) of the axial component to a different one. Then there are bounded gaps if every orbit circle in \(U\) meeting \(D\) is preserved by \(R\). Indeed \(u\) is invariant and the projected pieces of \(D\) and \(RD\) agree on all circles, contradicting (3). More generally it suffices that all circles meeting \(D\) **and having \(q<0\)** be preserved, since equality of the two pieces on just those circles gives a nonnegative integral in (3). For this last assertion a negative-\(q\) circle meeting \(RD\) also meets \(D\), by applying the assumption to its inverse image. No requirement is imposed on the other circles or on zeros outside \(U\).

This obstruction uses a different sign from the position-variance test of [19-sphere-variance](19-sphere-variance.md). For finite critical sets and \(q_+\in L^p,\ p>1\), failure of bounded gaps would require positive signed position variance in every nontrivial rotation direction, while the total-variation squares in (4) require negative signed integrals. Their weights need not be proportional. No universal contradiction between those two demands is claimed.

## A quantitative sign-separation test

In [19-sphere-variance](19-sphere-variance.md) the positive-slope integrability restriction for the position test can be weakened to \(q_+\in L^1\), with \(Z\) of zero \(H^1\) capacity. Indeed apply 19-density with \(w=1+q_+\) to approximate \(b\cdot x\) by the sum of smooth first integrals and outputs. The target belongs to the weighted closure of smooth tests off \(Z\): use uniformly bounded capacity cutoffs of vanishing \(H^1\) norm identically one near \(Z\), extracting an almost everywhere convergent subsequence and using dominated convergence. Truncation and smoothing give such cutoffs. Projecting by \(1-\Pi\) gives convergence of outputs in \(L^2(q_+dA)\); the negative term passes by Fatou just as in 19-sphere-variance. Thus (1) of that note holds with these hypotheses.

Write \(\ell\) for circle length and define
\[
     V=\oint |x-\Pi x|^2dt,\qquad W=\ell^2/P,\qquad
     K=\int_{X\ne0} v^2|d(X/v)|^2 ,
\]
using ambient derivatives. Under these last capacity and integrability hypotheses, failure of bounded gaps implies the following for **every** \(\lambda\ge0\):
\[
 \boxed{\qquad
    \sum_{\rm bands}\int q(h)\,[V(h)-\lambda W(h)]\,dh
       \ \ge\ E^2/D+\lambda K .
       \qquad}                                                       \tag{5}
\]
Here \(E=\int\zeta^2>0,\ D=\int |d(LX)|^2+q|LX|^2>0\) as in 19-sphere-variance. Indeed apply (1) of the present note to \(g=v\). Its unprojected form is exactly \(-K\) by summing the three component equations of \(X\) against their components, and its time average is \(\ell/P\). Thus \(-\int qW\,dh\ge K\). Adding the position test proves (5). The speed part alone holds on each moving component even without any capacity or integrability hypotheses, using its zero extension. This extension is Lipschitz by comparison at the first exits and has finite weighted norm.

In particular there are bounded gaps if the effective squared time \(V/W\) on circles of positive slope \(q\) is everywhere no greater than on circles of negative slope, up to null sets. Indeed choose \(\lambda\) separating the two ranges. More quantitatively, if the negative-slope circles have \(V/W\ge\lambda\), a necessary condition for failure is
\[
       \sum_{\rm bands}\int q_+(V-\lambda W)_+\,dh
                       \ge E^2/D+\lambda K .
\]
For comparison with physical quantities, \(V/W\ge\operatorname{Lip}_{\gamma}(X)^{-2}\) by pairwise differences on the orbit and \(W\le\oint v^2dt\); the Lipschitz constant uses ambient chord distances. Also \(V/W\le P^2/16\), by applying the real variance bound \((\max-\min)^2/4\) to each coordinate of \(x\), bounding the range by half its total variation, then using \(\sum_i(\oint |dx_i|)^2\le\ell^2\). The coefficient \(K\) in (5) is strictly positive since \(|d(X/v)|^2\ge1\) on the sphere.

*29 December 2026.*
