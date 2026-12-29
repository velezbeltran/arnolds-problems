# [1970-6](../../../catalog/1970/1970-6.json) · Mirror and rotation tests with arbitrary profiles

Candidate results on the round unit sphere. Let \(H\) be a nonconstant smooth stationary Euler stream, \(X=J\nabla H\), with no spectral truncation. The following conditions each imply **bounded gaps** between positive times conjugate to zero.

* \(H\) is invariant under reflection in a plane through the origin, with finitely many critical points, all on the mirror. No nondegeneracy or vorticity derivative bound is needed.
* \(H\) has exactly two critical points, at least one nondegenerate, and is invariant under some nonidentity rotation.

In particular every simple Morse steady stream with a nonidentity isometry preserving the stream has the conclusion. Here simple means distinct critical values. A preserving isometry fixes all critical points individually. A nonidentity isometry of the unit sphere fixing at least two points is either a reflection or a rotation, and a rotation fixes just the two poles. This includes profiles of unbounded azimuthal order. The general case of trivial symmetry is not decided here.

## Weighted approximation

Use \(L,M,\zeta\) from [19-local-spin](19-local-spin.md) and \(q\) defined by \(d\zeta=q\,dH\) on the regular set. Thus \(q\) is real smooth there, constant on each connected orbit, and \(|q||X|\le C\). We set \(q=0\) at the finite critical set \(Z\). If bounded gaps fail, then
\[
 \mathcal E(h)=\int |\nabla h|^2+q|h|^2\,dA\ge0 \tag{1}
\]
for every real \(h\) in the closure of \(LC^\infty\) in the norm
\(\|h\|_*^2=\int|\nabla h|^2+(1+|q|)|h|^2\,dA\).
This follows first on \(Ly\) from the stationary index form, then by continuity. All these outputs have finite norm, even without local integrability of \(|q|\) at critical points.

Let \(R\) be an isometry preserving \(H\) and **each regular orbit circle as a set**. All real functions \(h\) of finite norm supported compactly off \(Z\) of the form \(h=g-g\circ R\), with \(g\) of finite norm compactly supported off \(Z\), belong to that closure. Indeed let \(T\) be continuous in the weighted norm and annihilate \(LC^\infty\). On every compact regular band it sees only the orbit average in flow time, by the smooth primitive for the mean-zero part and extension by zero from the band. The isometry preserves this time measure, even when it reverses the direction. Thus \(T-T\circ R^*\), where \(R^*g=g\circ R\), vanishes on such bands and annihilates \(LC^\infty\), since \(L R^*=\pm R^* L\). It is continuous in the same norm because \(q\) is invariant.

The remaining support off \(Z\) is in the finitely many critical levels. On an open regular arc of such a level, a local annihilator is a constant multiple of time measure, by transverse cutoff and the flow-box equation as in [17-essential, §2](17-essential.md). This is local ordinary \(H^1\) duality because \(|q|\) is bounded on compact regular sets. Regular closed components are covered by bands. On a nonclosed arc approaching \(Z\), take the disjoint balls of radius \(\delta |X(x_j)|\) from that argument, so the speed is comparable to its central value and the bumps have positive time integrals bounded below. The extra weighted squared cost per bump is \(O(|X(x_j)|)\), by area times the upper bound \(C/|X(x_j)|\). Thus the sum of \(m\) such bumps has norm \(O(\sqrt m)\), forcing zero coefficient. This proves vanishing of the difference functional off \(Z\), hence on compactly supported \(g\) there by ordinary local smooth approximation. Duality proves the assertion. No density at \(Z\) itself is needed.

The same argument applies to differences without the compact support if \(g\) is Lipschitz and vanishes on \(Z\). Multiply by invariant cutoffs removing disks of radii \(\epsilon\) about those points, with gradient \(O(1/\epsilon)\). The cutoff error tends to zero in the weighted norm by first-order vanishing for the gradient term and dominated convergence for the weighted term.

## Reflection

Choose the mirror \(x_3=0\). Each regular orbit is invariant under the reflection \(R\). If it meets the mirror this follows by uniqueness of the orbit. Otherwise it would be a closed curve inside an open hemisphere containing no critical points. The disk it bounds there would have an interior critical point by extremality. The latter argument applies also to regular circles at critical values.

The components \(u_1=X_1,\ u_2=X_2\) are odd under reflection since \(X(Rx)=-R X(x)\). They solve \(\Delta u_i=M x_i=q u_i\) off \(Z\), and satisfy \(\mathcal E(u_i)=0\) by integration by parts. Put
\[
       h=\operatorname{sgn}(x_3)\sqrt{u_1^2+u_2^2}.
\]
This odd function is Lipschitz since both components vanish on the mirror. It vanishes on \(Z\), and \(|q|h^2\le C|X|\). Taking \(g=h/2\) proves (1) for it. Since \(h^2=u_1^2+u_2^2\), the entire potential cancels on comparison. The gradient inequality for the Euclidean norm gives \(\mathcal E(h)\le0\). Equality requires that the direction \((u_1,u_2)/\sqrt{u_1^2+u_2^2}\) be constant on the open northern hemisphere. Indeed there the pair cannot vanish, as a vertical tangent vector away from the equator is zero and there are no critical points. The lost gradient energy is the squared amplitude times the squared derivative of that direction.

Consequently \(b\cdot X=0\) for some nonzero horizontal vector \(b\) on the northern hemisphere, hence by reflection everywhere. Thus \(H\) is zonal about \(b\), and has bounded gaps by the direct zonal argument of [19-sphere](19-sphere.md). This contradiction proves the first claim. Outside the zonal case the argument gives a strictly negative stationary test.

## Rotation

The maximum and minimum are fixed by the rotation, hence are its poles. Each intermediate level is a single regular circle. For example, each connected component has to separate the two extrema by the disk extremum argument. Two different circles at the same height would enclose an annulus with constant boundary values and no critical point, which is impossible. Thus every orbit is preserved. An infinite-order rotation makes \(H\) zonal by continuity. Otherwise take the generator \(R\) through angle \(2\pi/m\), \(m\ge2\), about the \(x_3\) axis. Let \(u=X_3\), which is invariant and solves \(\Delta u=q u\). We may assume it is nonzero as a function since otherwise the zonal result applies.

At a nondegenerate pole \(q\) is bounded. Indeed \(\nabla\zeta=0\) there by differentiating \(L\zeta=0\) and inverting \(DX\), while \(|X|\) dominates distance. Consequently \(u\) has a nonzero leading homogeneous **harmonic** polynomial in a conformal disk centered at that pole. To justify finite order, if \(u\) were flat there, write \(t=\log r\) in the disk. The equation becomes \((\partial_t^2+\partial_\theta^2)u=O(e^{2t})u\) in absolute value. For positive half-odd-integers \(a\), the Fourier symbol estimate
\[
 \|e^{-at}(\partial_t^2+\partial_\theta^2)w\|_2\ge(a/2)\|e^{-at}w\|_2
\]
holds for compact tests on the cylinder since \(|(a+i\xi)^2-n^2|\ge a/2\). Apply to \(u\) cut off to \(t<T+1\), unchanged below \(T\). One can first remove the end \(t\to-\infty\) and restore it at each fixed \(a\) by flatness. Absorb the bounded potential for large \(a\), leaving \(O(e^{-aT})\) from the cutoff. Letting \(a\to\infty\) shows local vanishing. This also proves unique continuation from any open set in the connected regular annulus by applying the same argument at every boundary point of the open vanishing set, where smoothness implies flatness. Thus flatness at the pole is impossible. The leading term is harmonic by comparison of orders in the equation, and divisible in degree by \(m\) by rotational invariance. Use a rotation-equivariant stereographic chart here.

Some connected nodal domain \(D\) of \(u\) is moved to a different one by \(R\). Otherwise take a positive ray and the next negative ray of the leading harmonic near the pole, with angular gap less than \(2\pi/m\). Their two images under \(R\) give four rays in alternating order. Each original ray can be joined to its rotated ray by a path inside the corresponding sign domain. Fix the paths first between sufficiently small nonzero points and then shrink the central disk further so both paths avoid it. Extend by the ray segments to the new circle. The two opposite-sign paths are disjoint and connect alternating boundary points in the complementary closed disk, contradicting planar separation.

Set \(g=\mathbf1_D u\). This function is Lipschitz since \(u\) vanishes on the boundary, and its weak gradient agrees almost everywhere with \(\mathbf1_D\nabla u\). It has finite weighted norm since \(|q|u^2\le C|X|\). Testing \(\Delta u=q u\) against \(g\) gives \(\mathcal E(g)=0\). Its rotated copy has the same property and disjoint nonzero set. Thus \(h=g-g\circ R\) belongs to the closure in (1) and has zero form. By polarization it pairs to zero against every \(\eta-\eta\circ R\) with \(\eta\) smooth and compactly supported on the regular annulus. Therefore \((-\Delta+q)h\) there is invariant under \(R\). But the cyclic sum of \(h\) vanishes, and the operator commutes with \(R\), so \((-\Delta+q)h=0\) there. Local elliptic regularity makes \(h\) smooth. It vanishes on the nonempty open set of the opposite sign of \(u\), contradicting the unique continuation just proved. This proves the second claim.

For both criteria the use of a stationary or slow test to infer actual conjugacy is through temporal localization and the fixed-start index argument of the team paper. The reflection condition is invariance of the scalar stream, irrespective of how an orientation-reversing isometry acts on velocities. Neither condition is a classification of all zero angular momentum profiles.

## Dropping nondegeneracy at a pole

The second assertion still holds if at least one pole is of **finite order** for the stream, meaning \(H-H(p)\) is not flat there. Use the same argument with the following replacement of the Taylor step.

If the leading homogeneous polynomial at that pole is nonradial, its angular derivative is nonzero, takes both signs, and has period \(2\pi/m\). Thus there are rays of both signs in one period, which is all the alternating-ray argument needs. Harmonicity of the polynomial is unnecessary. If the leading term is radial of degree \(j\ge2\), then \(v\gtrsim r^{j-1}\) and \(|\nabla\zeta|\lesssim r^{j-3}\), so \(|q|\lesssim r^{-2}\). The coefficient on the logarithmic cylinder is bounded, still sufficient for the large-parameter absorption argument. Thus a nonzero \(u\) cannot be flat, and its first nonzero term is again an angular derivative giving both signs in each period. Finite norm for the nodal pieces follows exactly as before from \(|q|u^2\lesssim |X|\). In applying the weighted difference approximation to a Lipschitz function vanishing on the critical set we retain the finite weighted norm hypothesis.

For the mirror case the finiteness restriction can be dropped entirely by [19-infinite](19-infinite.md). For rotation alone this argument still leaves the case of flatness of \(H-H(p)\) at **both** poles.

*29 December 2026.*
