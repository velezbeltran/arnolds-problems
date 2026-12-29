# [1970-6](../../../catalog/1970/1970-6.json) · The moving frame of a two-pole stream

Candidate theorem. Let \(X=J\nabla H\) be a smooth steady Euler field on the unit round sphere with exactly two zeros. If \(H\) is invariant under a nonidentity rotation, the positive times conjugate to zero have bounded gaps. The extrema may both be flat to infinite order. Neither the order of the rotation nor a bound on the slope of the vorticity is required. This improves the rotation result in [19-mirror](19-mirror.md).

## Reduction to a phase

Write \(v=|X|,\ T=X/v\) on the open cylinder \(U\) obtained by deleting both zeros, and let
\[
   A(Y)=\langle\nabla_YT,JT\rangle,\qquad
   \rho=\sqrt{1+|A|^2}.
\]
Here \(\nabla\) is intrinsic. For \(d(\Delta H)=q\,dH\) on \(U\), every ambient scalar component satisfies \(\Delta X_i=qX_i\) by rotation invariance of the Laplacian. Thus
\[
 0=\int \big(|dv|^2+v^2(1+|A|^2)+qv^2\big)dA_{\rm area}.
\]
Indeed the ambient normal part of \(dT(Y)\) is \(-\langle Y,T\rangle x\), so its squared tensor norm adds one to the intrinsic squared norm. All terms are integrable since \(|q|v\le|\nabla\Delta H|\) and \(v|A|\le|\nabla X|\).

It suffices to make a phase \(\Theta\), real on the universal cover of \(U\), such that \(e^{i\Theta}\) descends and transforms under a preserving rotation by a fixed nontrivial character, and
\[
              |d\Theta|\le\rho\quad\text{a.e.},
   \qquad |d\Theta|<\rho\quad\text{on a set of positive area}. \tag{1}
\]
Indeed \(h=v e^{i\Theta}\) has strictly negative form
\[
 \int(|dh|^2+q|h|^2)=\int v^2(|d\Theta|^2-\rho^2)<0.
\]
The function is Lipschitz on the whole sphere, extended by zero at the poles, by the derivative bounds above and the local Lipschitz construction below. It has finite norm with weight \(1+|q|\). Every regular circle is invariant under the rotation, since there is only one circle per intermediate height: each circle separates the extrema, and two at the same height would enclose an annulus containing a critical point. Thus \(h\) is a difference \(g-g\circ R\) with \(g\) a constant multiple of \(h\). The weighted approximation of 19-mirror puts \(h\) in the closure of \(LC^\infty\), since it vanishes at both poles. The stationary test and temporal dilation yield the conclusion.

The extrema are individually fixed by the rotation and are therefore antipodal. Take a symmetry \(R\) of angle \(2\pi/m\) about their axis for \(m\ge2\). In the infinite-order case invariance extends by continuity to all angles. If any regular orbit is round, [19-local-spin](19-local-spin.md) already gives bounded gaps, so exclude this case.

## The length of a frame

On \(U\) consider the oriented orthonormal frame
\[
                         F=(x,T,JT)\in SO(3).
\]
Measure its velocity by angular speed in \(\mathbb R^3\). Along a path of velocity \(Y\) this speed is exactly
\[
                  (|Y|^2+A(Y)^2)^{1/2}\le\rho |Y|.
\]
Indeed the component of angular velocity along \(x\) gives the intrinsic rotation of the other two vectors, and its perpendicular part moves \(x\). Equivalently, lift rotations to the unit quaternions acting by conjugation on imaginary quaternions. The speed upstairs is half the angular speed, by differentiating conjugation at the identity. The two lifts of a rotation differ by sign.

Every simple essential loop of \(U\) has frame path joining opposite points upstairs. To see this it suffices by homotopy to use a regular orbit. It bounds a smooth disk with one pole inside. In a smooth oriented orthonormal tangent trivialization of this disk its unit tangent winds once, up to sign. For instance use a stereographic chart missing a point outside the disk, the planar turning theorem and conformality. The disk frame gives a contractible loop in \(SO(3)\); the extra one turn lifts from \(1\) to \(-1\) by the angle-half formula. This proves the assertion. Consequently each simple essential loop has length at least \(2\pi\) for the length element \(\rho\,ds\), by the spherical distance of antipodes upstairs.

On the quotient annulus \(U/\langle R\rangle\) every simple essential loop therefore has length at least \(2\pi/m\) in this element, since its \(m\)-fold traversal lifts to a simple essential loop in \(U\). There is in fact a strict uniform gap above \(2\pi/m\) for simple essential quotient loops meeting any fixed compact subannulus. Otherwise lift a minimizing sequence by repeating \(m\) times, starting in the compact preimage, and parametrize on the unit time circle at constant \(\rho\,ds\) speed. Orient consistently so the point after one \(m\)th of the time is \(R\) of the original point. The lifted quaternion paths are uniformly Lipschitz, with constants tending to \(\pi\), and have opposite endpoints. Pass to a uniformly converging subsequence. The limiting path has to be a constant-speed minimizing semicircle, since every subarc must realize its distance by the speed bound and endpoint distance. In quaternions this has the form
\[
               (\cos(\pi t)+b\sin(\pi t))\,Q_0,\quad |b|=1
\]
for a unit imaginary quaternion \(b\). Thus the limiting frame rotates uniformly about \(b\) through one full turn. Its first \(1/m\) turn is exactly left multiplication by \(R\) in \(SO(3)\) because \(F(Rx)=RF(x)\). In particular \(b\) lies along the polar axis, also for \(m=2\).

The first column therefore runs along a full latitude, away from the poles by the compact starting condition. On that latitude the second column is the actual vector \(T\) by continuity. It rotates with the same constant angular velocity, so its component normal to the latitude within the sphere is constant. This component vanishes by the zero flux of \(X=vT\) across the latitude and positivity of \(v\) there. The latitude is a regular streamline, contrary to the exclusion. This proves the strict gap. The quotient is important here because in the absence of symmetry a minimizing sequence could reach a pole even if its starting points stay in a compact annulus.

## An equivariant phase

By the gap we can decrease \(\rho\) by a small fixed relative amount on a compact subannulus of the quotient, tapering the change to zero smoothly, and still have length at least \(2\pi/m\) for every simple essential loop. Denote the decreased positive smooth density by \(\rho_*\). Every closed rectifiable curve of winding \(k\) then has length at least \(2\pi |k|/m\). Indeed approximate on a compact neighborhood by generic polygonal curves preserving winding with lengths arbitrarily close, using a smooth planar annulus chart and uniform continuity of the metric there. Cut at the finitely many transverse crossings into simple loops. Winding adds and simple loops have winding \(0,\pm1\).

Use the universal cover of the quotient and denote by \(D\) its positive deck generator, projecting on \(U\) to \(R\). For the path distance \(d_*\) associated to \(\rho_* ds\), fix \(p\) upstairs and define
\[
          \Theta(y)=\inf_{j\in\mathbb Z}
                  \left(2\pi j/m+d_*(y,D^jp)\right).
\]
It is finite by the loop bound and the triangle inequality. It is 1-Lipschitz in that distance, and \(\Theta(Dy)=\Theta(y)+2\pi/m\) by reindexing. Thus \(e^{i\Theta}\) descends to \(U\), transforms by the required character and obeys (1) since \(|d\Theta|\le\rho_*\) almost everywhere. This proves the theorem.

The phase may have nontrivial mean on an orbit if rotation invariance is dropped. The length bound alone does not prove the approximation in that case.

*29 December 2026.*
