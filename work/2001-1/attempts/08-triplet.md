# 2026-12-29 · Three prescribed Hessian singularities

[2001-1](../../../catalog/2001/2001-1.json) · Partial construction and unsuccessful search. The target is ten regular compact components for the Hessian determinant of a real quintic. Three ovals can be prescribed simultaneously in the family below. The first missing step on this route is to obtain seven more regular compact components away from their centers.

Fix \(-1<p<u<q<1\) and let
\[
 f=x A(y)+x^3 B(y)+x^4(c_0+c_1 y)+d x^5,\qquad
 A'=(y^2-1)(y-u),\qquad B=-(y-p)(y-q).
\]
There is no restriction on the three real coefficients \(c_0,c_1,d\). For each \(a\in\{-1,u,1\}\), writing \(z=y-a\), the Hessian matrix is
\[
 D^2 f =
 \begin{pmatrix}6B(a)x&A''(a)z\\ A''(a)z&A''(a)x\end{pmatrix}
 +O(x^2+z^2).
\]
In particular its determinant has a strict nondegenerate maximum with value zero, since \(B(a) A''(a)<0\). Add \(t(x^2+y^2)\) to \(f\). For all sufficiently small positive \(t\), at each center the determinant is \(4t^2>0\). On three sufficiently small fixed disjoint closed disks the determinants remain strictly concave by continuity, and negative on each bounding circle. They have one regular zero oval per disk. Indeed every ray from the center has a unique crossing with negative radial derivative. Other compact regular ovals already present away from the centers would persist.

For a numerical search I sampled and mutated the six free parameters subject to the strict ordering. With the [contour estimator](08-general.md) the following run never reported more than six compact curves, so this search failed to find the required extra components.

```sh
c++ -std=c++17 -O3 work/2001-1/experiments/08-triplet.cpp -o /tmp/triplet
/tmp/triplet 19283 300000 .001
```

The third argument fixes \(t\). The allowable perturbation in the proof depends on the coefficients. There is no guarantee at this fixed value, especially near collisions of the prescribed roots.
