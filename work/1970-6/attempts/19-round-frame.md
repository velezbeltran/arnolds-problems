# [1970-6](../../../catalog/1970/1970-6.json) · A round-sphere rigidity identity in area and time

29 December 2026. Candidate theorem for smooth stationary Euler streams \(H\) with **two nondegenerate critical points and no others** on the round unit sphere. Normalize area \(s\) so that the sublevel disk up through each regular orbit has area \(2\pi(1+s)\). Put \(\Omega(s)=2\pi/\text{period}\), \(v=|X|\). The following assumptions force that the stream is zonal:
\[
 \boxed{\qquad s\Omega'(s)\le0,\qquad
                v^2\le\tfrac32(1-s^2)\Omega(s)^2 .\qquad}           \tag{1}
\]
The first assumption means that frequency does not increase toward either pole from the median-area circle. The second compares the maximum speed to the speed on a round circle of the same enclosed area and period. It can be replaced by \(v^2\le(4/3)\Omega^2\) independently of \(s\). No lower speed bound, slope sign, or symmetry requirement occurs in this test. In particular bounded gaps follow under either of these hypotheses with the monotonicity condition, by the zonal argument of [19-sphere](19-sphere.md). The angles, curvature condition and speed comparison are intrinsic to the round metric. The proof uses an integrated curvature identity and a Fourier estimate on the quaternion lift of each moving frame.

## Coordinates and curvature identity

Each regular level is connected, since a level circle separates the two extrema and two such circles of the same height would force a critical point in the enclosed annulus. Choose angle \(\theta\) of period \(2\pi\) increasing uniformly in flow time, so \(X=\Omega\partial_\theta,\ dA=ds\,d\theta,\ H_s=\Omega>0\). These area coordinates can be taken in smooth polar form at the ends by the construction in [19-center](19-center.md), choosing the angular origins accordingly. Thus \(\Omega\) is smooth strictly positive up to the ends.

Write \(A=|x_\theta|^2=p^2\), \(B=x_s\cdot x_\theta\) for the physical position \(x(s,\theta)\), and
\[
 R=\langle A\rangle,\quad D=A-R,\quad R_0=1-s^2,\quad F=R-R_0,
 \quad u=\Omega'/\Omega .
\]
Angle brackets denote mean over \(\theta\). Use the orthonormal frame
\(n=p(\partial_s-B\partial_\theta/A),\ T=\partial_\theta/p\)
and let \(\omega,\eta\) be the components of the connection form \(\langle\nabla n,T\rangle\) in \(\theta,s\) respectively. As in [19-positive](19-positive.md), (3), or by differentiating the metric and using area one in these coordinates,
\[
  \omega=A_s/2-B_\theta+B A_\theta/(2A),\qquad
  \eta=A_\theta/(2A^2)+B\omega/A,\qquad
  1=\eta_\theta-\omega_s .                                         \tag{2}
\]
Gauss–Bonnet gives \(\langle\omega\rangle=-s\), since the positively oriented boundary of the sublevel disk goes in the direction \(T\) with outward normal \(n\). Steadiness gives the further equation
\[
                       B_\theta=D_s+uD                            \tag{3}
\]
by angular averaging of \(\zeta=(\Omega A)_s-\Omega B_\theta\). Define
\[
 \mathcal E(s)=\left\langle (\omega+s)^2+
                                |(\log p)_\theta|^2\right\rangle .
\]
Then the exact identity is
\[
 \boxed{\qquad \int_{-1}^1\Omega^2\mathcal E\,ds
                  =\int_{-1}^1\Omega^2(\tfrac12+s u)F\,ds .\qquad}  \tag{4}
\]
In detail multiply twice the curvature equation (2) by \(\Omega^2 D\). Integrate in both coordinates on an interior band with angular measure normalized to mass one. The left side vanishes after averaging. The right side gives the boundary term
\(-[2\Omega^2\langle D\omega\rangle]\) and the integral with weight \(\Omega^2\) of
\[
 \left\langle 2(D_s+2uD-B A_\theta/A)\omega
                                    -(A_\theta/A)^2\right\rangle .
\]
By (2) and (3), \(D_s+2uD-B A_\theta/A=R'-2\omega\).
Thus the last mean is \(-2s F'-4\mathcal E\). The endpoint term tends to zero: in smooth polar coordinates at area distance \(t=1-|s|\), \(A\asymp t,\ A_\theta=O(t),\ A_s,B,B_\theta=O(1)\). These estimates follow by writing the polar radius as \(\sqrt{2t}\) and using the smooth Cartesian metric. In particular \(F=O(t)\) and \(\omega,\mathcal E\) stay bounded. A final integration by parts gives (4).

## Spectral estimate on one orbit

Put \(M=\max_\theta A\) on that orbit. We claim
\[
        F\ge0,\qquad
         (2-F/4)F\ \le\ (M+M^2)\mathcal E .                        \tag{5}
\]
Rotate the last two columns of the oriented moving frame \((x,n,T)\) by a smooth periodic angle \(\varphi\) with \(\varphi_\theta=-s-\omega\). Its intrinsic connection along the orbit becomes the constant \(-s\), and the angular velocity vector \(W\) of the frame in its own rotating basis satisfies
\[
             |W|^2=s^2+p^2,\qquad
             |W_\theta|^2=p_\theta^2+p^2(\omega+s)^2 .
\]
Indeed the tangential components of the rotation vector that move the first column have length \(p\) and in the new basis turn by the negative of the added angle. Lift the oriented frame to a unit quaternion \(z\). The lift is antiperiodic over \(2\pi\) by the embedded disk turning argument of [19-frame](19-frame.md); the extra angle has zero winding. Identifying \(W\) with an imaginary quaternion, \(z'=zW/2\) in the angular variable. Hence
\[
 4\langle|z'|^2\rangle=1+F,\qquad
 \langle|z''+z/4|^2\rangle
    =\tfrac14\langle|W_\theta|^2\rangle+
                \tfrac1{16}\langle(A-R_0)^2\rangle .
\]
The first equality gives \(F\ge0\) by the lowest absolute frequency \(1/2\). The second left side is at least
\(2(\langle|z'|^2\rangle-1/4)=F/2\) since every higher absolute frequency is at least \(3/2\). Finally \(\langle|W_\theta|^2\rangle\le M\mathcal E\), and
\[
          \langle(A-R_0)^2\rangle
            \le F^2+\langle |A_\theta|^2\rangle
            \le F^2+4M^2\mathcal E
\]
by circle Poincaré. This proves (5).

## Conclusion

Under (1), \(F\le(1-s^2)/2,\ M\le3(1-s^2)/2\), so \((2-F/4)/(M+M^2)\ge1/2\) strictly except possibly at \(s=0\). The alternative \(M\le4/3\) gives the lower bound \(15/28\), even using just \(F\le M\). Either way (4) implies \(F=0\) everywhere and \(\mathcal E=0\). Then \(A=R_0,\ B_\theta=0\) by (3). The \(s\)-dependent shear of angle removing \(B\) puts the metric in exact round latitude form, with \(H=H(s)\). This is a single fixed axis: the meridians are unit speed geodesics after setting \(s=-\cos r\) and all approach the same first pole as \(r\to0\). Thus \(s\) is minus the cosine of distance to that pole.

More generally it suffices in (4) that
\((2-F/4)/(M+M^2)>\tfrac12+s\,\Omega'/\Omega\)
almost everywhere. This can allow growth of the frequency toward an end. The identity does not force that comparison for arbitrary steady profiles, particularly near extreme distortion.
