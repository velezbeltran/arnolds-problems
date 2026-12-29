# [1970-6](../../../catalog/1970/1970-6.json) · Uniform lower phase at the low-frequency end

29 December 2026. **Candidate quantitative transfer.** In the equal triangular triple on its basic torus I obtain strict positivity of the harmonic output form on nonzero mean-zero admissible outputs for
\[
         0\le\phi\le10^{-22},\qquad 0<\omega\le .005\cos\phi .
\]
This concerns the low-frequency end only. It uses the two quantitative trace inequalities of [18-hex-small](18-hex-small.md) at phase zero. Throughout, notation for the phase, first shell and polygon charts is as in [18-critical](18-critical.md) and [20-band-kernel](20-band-kernel.md). In particular \(l=\cos\phi,\ k=\sin\phi,\ d=\sqrt3/2,\ \kappa=dl\). Use area averages, \(D(h)=\|\nabla h\|^2,\ Q(h)=D(h)-\|h\|^2\), \(B=iL^{-1}\) extended by zero on orbit means and \(\Pi\) the orbit-mean projection.

## Period bounds

Put \(\varphi=1/\Omega,\ x=|H+l|\). At a given \(x\) in the common range on each polygon,
\[
               \varphi_\phi(x)\le (1+10^{-40})\varphi_0(x).
\]
For the hexagon at \(E=x-l\le0\), use (3) of [18-hex-period](18-hex-period.md). Both terms are positive averages of powers \((27x/4-tE^3)^{-a}\), times \(-E\) in the second, with \(0\le t\le1\). For \(x\le1/2\), \(|E|\ge(1-2\phi^2)(1-x)\). For \(x\ge1/2\) the first denominator term is at least 3 and the second changes by at most \(3\phi^2\). This proves the comparison. Above \(E=0\) the period decreases with \(E\) at fixed \(x\) by (2) there, giving the same comparison also across zero. On triangles \(|E|=x+l\ge l(x+1)\), so (2) gives the factor \(1/l\). The hexagonal \(x\) endpoint is at most 4. The triangles can extend beyond \(1/2\) by at most \(2\phi\) by the center values, where \(\varphi\le2\). Since area density is \(\varphi/B_0\) per cell, the moment bounds \(\|\varphi\|_2^2<8,\ \|\varphi\|_4^4<160\) in 18-hex-small hold from the margins there. Also
\[
 \varphi\le3.51+1.11\log(4/x)\cdot(1+10^{-40}) .
\]

We can therefore use (1) in 18-hex-small unchanged,
\[
 \mathcal F(h)\ge Q(h)+\|\Pi h\|^2+\omega\langle h,Bh\rangle
            -2\omega^2\|Bh\|^2-.005\omega D(h).                 \tag{1}
\]
Here are details for the tail \(\varphi>1/(2\omega)\). In period \(P=2\pi\varphi\) this starts above \(p=\pi/\omega\ge628\), with
\(x\le100e^{-P/7},\ 3/x<|dP/dE|<9/x,\ m(P)\le P x/(3V)\)
by the bound above and the logarithmic series calculation of [20-band](20-band.md). Indeed \(x<10^{-35}\) here and the series uses \(|z|\le15x\). As in that note, use (3) of [20-brackets](20-brackets.md) on unit pole collars with \(A\le3x,\ B_{\rm der}\le 10^4(1+P)^2\), and density ratio at most 6. The minimum speed bound there applies since \(6\arcsin(.3)<\pi-2\phi\). The collars lie in \(P\ge2p-1\), giving total charge at most
\[
 36\sup_{P\ge2p-1}(1+P)x\,D(h)+
 12\cdot10^4\|(1+P)^3{\bf1}_{P\ge2p-1}\|_2\cdot4 D(h).
\]
Off collars and for the ordinary terms \(1+\omega\varphi\) this costs at most \(12\|(1+P){\bf1}_{P\ge p}\|_2 D(h)\) in addition. Together these are below \(.005\omega D(h)\). For example use \(\int_s^\infty(1+P)^j e^{-P/7}dP\le 8(1+s)^j e^{-s/7}\) at \(j\le7,\ s\ge628\), and maximize after division by \(\omega=\pi/p\) at \(p=628\).

## Moving two hexagonal traces

Fix \(j=1,2\) and compare the normalized order-\(j\) traces on the hexagon at frequencies \(\omega\) for phase \(\phi\), \(\omega_0=\omega/l\) for phase zero. These are denoted by \(T^\phi,T^0\). Use corresponding midpoint sections on the same labeled edge to fix the time origins. We will use
\[
 |T^\phi(v)-T^0(v\circ\Psi)|\le10^{-4}\sqrt\omega\,\sqrt{D(v)}
                   \qquad (\text{mean-zero }v\in H^1) .          \tag{2}
\]
Here \(\Psi\) is the translation by \(z_i^\phi-z_i^0\) in the disk of radius .1 at each saddle \(z_i^0\), with translation tapered linearly to zero between .1 and .2 and identity elsewhere. The displacement is at most \(4\phi\) by the phase coordinates since two independent phase normals form angle \(2\pi/3\). The derivative differs from identity by at most \(40\phi\). These bounds give a bi-Lipschitz homeomorphism, by inversion of identity plus a contraction on the plane.

In dimensionless time the common half-length is
\[
 L_*=\pi j\kappa/(6\omega)\ge90.68,\qquad q_0=(2l/d)e^{-L_*}<1.2\cdot10^{-39}.
\]
Each actual length differs from this by below \(10^{-34}\), including at phase zero with \(l\) replaced in \(q_0\) by 1. This follows from the matching argument of [20-wide](20-wide.md), beginning with the chart in 20-band-kernel. All constants there for the geometric charts hold also in the present range. Indeed \(l>.999,\ |k|<10^{-20}\), so the derivatives of \(f\) in the chart follow from the same unit wave bounds. The outer critical speed exceeds \(10^{-5}\) down to half the cut radius by the same formula. The critical radius is
\[
 r_s(x)=\frac2d\arctan\left(\frac{l e^{-x}}{1-sk e^{-x}}\right)
\]
with sign \(s\) as in 20-band-kernel. Its value and derivative change by at most \(10\phi e^{-x}\) from phase zero. The same \(100q^2/r+10^{18}q^2\) time bound down to chart coordinate \(r\ge q\) applies, with \(q\) the exact saddle scale at the resonance. Thus \(q/q_0\) differs from one by at most \(400q_0\). This comparison uses only times, prior to any Green estimates.

Parametrize each half by \(0\le x\le L_*\) from the section at constant rate to its actual turn in the \(X,Y\) chart. Write \(a(x)\) for the physical phase-zero curve after \(\Psi\), \(b(x)\) for the physical phase-\(\phi\) curve. Use continuous local lifts and set \(r=(2/d)e^{-x}\). On every such pair the following estimates hold, with \(p'\) the projection perpendicular to the paired turn direction and oriented so the main displacement projects increasingly with time,
\[
 |a-b|\le10^{-15}r,\qquad
 |a'|,|b'|\le 4r,\qquad p'a',p'b'\ge.25r .                       \tag{3}
\]
For clarity, in the fixed chart, both positions relative to their vertices equal
\(u r_s(x)+u' q_0^2/(l r)\)
up to error \(10^{-17}r\), where \(u,u'\) are the incident unit directions and the phase-zero expression uses \(l=1\) and its corresponding \(q_0\). This follows by the coordinate comparison of 20-wide, since \(C e^{-x}=l r\), the \(10^{18}q^2\) time error is relative in position, the transverse error is \(\le2000q^2+10^{19}q^3\), and the change from constant-rate reparametrization is at most \(10^{-34}\) in dimensionless time. Derivatives in the chart follow directly from \(XY=q^2\), since the main coordinate has speed within .01 relatively of \(r\) and the opposite coordinate has speed at most \(1.01r\). The linear map error in derivative is below .04 there. On the remainder the graph and time errors are bounded by \(10^{19}q^2\) in absolute distance and the speed and direction differ from the straight ones by less than \(10^{-10}\) relatively by the outer graph bounds. Use \(r/2.01\le|r_s'|\le1.01r\), \(|p'u|=d\), and the fact that \(\Psi\) is a translation except where \(r>.05\), to conclude (3).

Here is a direct trace comparison. Write \(\delta=10^{-15}\). On a subinterval of length at most one, let \(r_m\) be its maximum scale \(r\). Insert the auxiliary curve \(a+50\delta r_m N\), with \(N\) the unit normal to the projection coordinate. Interpolate linearly to it from either \(a\) or \(b\) in a parameter \(t\in[0,1]\). Each resulting strip has positive absolute Jacobian at least \(6\delta r_m r\), by (3), since the transverse speed is at least \(49\delta r_m\) and the longitudinal speed at most \(\delta r_m\). It has multiplicity one in the plane. Indeed all intermediate curves are graphs over the projection coordinate and move strictly in the normal direction at fixed projection, and the set of interpolation times for which a given projection is attained is an interval by affine endpoint motion. Hence
\[
 \int_{\rm piece}|v(a)-v(b)|^2 dx
 \le 3000\delta\int_{\rm two\ strips} |\nabla v|^2\,dA ,
\]
with multiplicity on the right. This follows by Cauchy along the segments of length at most \(51\delta r_m\). First use smooth functions, then density. Divide each half at integer \(x\). The strips on one half have total multiplicity at most 24 on the torus. Indeed their distances to their vertex lie between \(.3r\) and \(3r\), so for one lift at most five consecutive integer pieces can occur. For the lifts themselves the radii are at most \(1.9\) in physical units, by the arctangent bound outside the chart and the chart bounds inside, less than half the shortest lattice period. Thus integrating in area average against twelve halves gives a squared difference bound for the normalized trace of
\(3000\delta\cdot24V/L_*\cdot D(v)\)
by Cauchy, below \(8\cdot10^{-9}\omega D(v)\).

The actual half weights differ from the common unit phases and normalized length density \(1/(12 L_*)\) relatively by at most \(10^{-30}\) from the length and phase errors. This is negligible even though \(L_*\) is unbounded. Indeed the preceding \(10^{-34}\) length tolerance can be taken as \(10^5e^{-L_*}\) from the matching estimate. On each unit piece the integral of \(|v|\) along the graph is at most \(10^4 r_m^{-1/2}\sqrt{D(v)}\). To see this average first over perpendicular segments of length \(r_m\), using (3) for the graph projection, Hölder with \(\|v\|_4\le2\sqrt{D(v)}\), and Cauchy for the normal derivative. The strip has area at most \(4r_m^2\) with bounded multiplicity (at most nine lifts by the shortest period). This proves (2), using \(10^8 e^{-L_*}\) for the relative weight tolerance before multiplication by the graph bound.

## First harmonics and sign

Split by rotation through \(2\pi/3\). On the two nontrivial characters use
\[
 h=u p+a q+v,\qquad
 (p,q)=(P,R)\ \text{or}\ (\bar R,\bar P)
\]
respectively, with first harmonics \(P,R\) as in 18-critical and \(v\) orthogonal to the first shell. Use \(j=1,2\) respectively. Write \(c=\sqrt{Q(v)}\), so \(D(v)\le1.5c^2,\ \|v\|_2\le c/\sqrt2\). With subscript zero indicating the comparison phase,
\[
 |T^0(p_0)|>3.46\omega_0\ (j=1),\qquad
 |T^0(p_0)|>1.63\ (j=2),\qquad T^0(q_0)=0,
\]
by 18-hex-small and sixfold symmetry. In this paragraph \(q_0\) means the comparison harmonic. Both first-harmonic trace changes have modulus at most \(10^{-8}\omega_0\) for \(j=1\) and \(10^{-8}\) for \(j=2\). For the second this follows from (3) and the phase change of the waves. For the first subtract the difference of the two vertex values on every half. The contribution of these constants cancels for the ideal weights, since the two passages at one vertex are separated by half a period. After subtraction the pointwise difference is at most \(10^{-12} r\) by the derivative and Hessian bounds 3 and (3), with the extra displacement of \(\Psi\) relative to the vertex translation at most \(40\phi\) times the radius. Integrate in \(x\) and divide by \(L_*\). The exponentially small weight errors are covered by these bounds.

The first-shell projection of \(v\circ\Psi\) has \(L^2\) norm at most \(100\phi c\), by Cauchy along the displacement segments and the derivative bound on \(\Psi\). The composition has mean zero by rotation equivariance. Its remainder after first-shell projection has \(Q\le(1+10^{-18})c^2\) by change of variables. Only the same sixfold character as \(p_0\) contributes to \(T^0\). Thus by (3) of 18-hex-small and (2) here,
\[
 |T^\phi(v)|\le |T^0(p_0)|\left(100\phi c+
       \sqrt{.426(1+10^{-18})/\omega_0}\,c\right)
           +10^{-4}\sqrt{1.5\omega}\,c .
\]
The zero condition \(T^\phi(h)=0\) therefore implies, with \(z=\sqrt\omega |u|,\ y=\sqrt\omega |a|\),
\[
                    z\le.654c+10^{-6} y .                         \tag{4}
\]

The first-shell skew form is bounded below by \(-2|u|^2+2l|a|^2-4k|ua|\) by the primitive formulas of 18-critical. Indeed the sine and cosine primitive series in the shifted phases have first-shell amplitudes \(4/3\). Pairing against \(P,R\) gives diagonal \((-2l,2l)\) and a purely imaginary off-diagonal of modulus \(2k\), with opposite signs after conjugation. The two primitive norms are below 2.1, and the dual norms against \(v\) below .54 times \(c\) by the same series as in 18-hex-small. The period moments give \(|\langle v,Bv\rangle|\le7c^2,\ \|Bv\|\le6c\) there. Consequently (1) is at least \(c^2+2l y^2\) minus
\[
 2z^2+4kzy+1.08\sqrt\omega(z+y)c+7\omega c^2+
 2\omega(2.1(z+y)+6\sqrt\omega c)^2+.0075(z^2+y^2+\omega c^2).
\]
Substituting (4) and \(\omega\le.005\) bounds this loss by \(.978c^2+.16cy+.053y^2\). Since \(.16cy\le .008c^2+.8y^2\), the form is strictly positive unless \(c=y=z=0\).

In the trivial character use \(h=uH+aS+v\), \(S=\sum\sin u_j\) with physical phases \(u_j=e_j\cdot x-\phi/3\). Here \(BH=0,\ \langle S,BS\rangle=0\) since \(S\) is real, \(\|BS\|_2\le3\sqrt8\) and \(\|\Pi S\|_2>.9\). For the last bound use the triangle averages of 18-hex-small. In two independent phase coordinates \(\alpha_1,\alpha_2\) modulo \(2\pi\), the lines \(\alpha_1=\pi,\alpha_2=\pi,\alpha_1+\alpha_2=\pi+2\phi\bmod 2\pi\) change the triangles by area fraction at most \(10\phi\), and the integrand changes by at most \(5\phi\). This preserves the strict bound from \(3/\pi\). The averages pair orthogonally with \(H\), since \(\Pi H=H\). Thus
\[
 \|\Pi h\|^2\ge1.5 |u|^2+(.9|a|-c/\sqrt2)_+^2 .
\]
All adverse terms in (1) besides \(Q(h)\) and this mean credit cost at most
\[
 .005(12|a|c+7c^2)+.00005(3\sqrt8|a|+6c)^2+
 .0000375(|u|^2+|a|^2+c^2).
\]
For \(|a|\le2c\) this is below \(.2c^2+.001|u|^2\) on nonzero tests. Otherwise the mean credit is at least \(1.5|u|^2+.29|a|^2\), again sufficient. This proves the stated low-frequency result.

