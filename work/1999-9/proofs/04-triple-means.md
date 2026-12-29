# [1999-9](../../../catalog/1999/1999-9.json) · Two different averages for triples

**Candidate calculation, 2026-12-29 UTC.** Assume the planar tetrahedral density and the uniform integrability argument in [the team draft](../paper.tex) for uniform primitive triples in a fixed expanding positive Jordan domain of positive volume. Denote by \(H\) the limit of the represented fraction. The ordinary and conductor-weighted limiting means then satisfy
\[
 \mathbb E H=\frac12-\frac{8\log 2-7C/3}{2Z}<0.489,
 \qquad \frac{\mathbb E[\rho H]}{\mathbb E\rho}=1-\frac8{5\pi}>0.490 ,
 \quad C=-\int_0^1\frac{\log(t(1-t))}{1-t(1-t)}\,dt .
\]
These are consequences of the proposed joint density. Their first outstanding dependency is independent confirmation of that density. The weighting by \(\rho\) is for pooling all intervals from the same tuple ensemble. Shrinking windows or sampling uniform semigroups require separate treatment.

Use \(u,v,w>0,\ s=u+v+w<1\), \(J=uv+uw+vw+(1-s^2)/4\), \(P=uvw/J\), \(H=(1-P)/2\), \(\rho=J^{-1/2}\), and density \(J^{-2}/Z\), \(Z=\pi^2/3\). Unspecified volume integrals below are on this tetrahedron.

## Tuple mean

The identities \(w=(\partial_u+\partial_v)J\) and \(u=(\partial_v+\partial_w)J\) allow two integrations by parts. Face integrals use the projection onto two free coordinates, so the outward flux on \(s=1\) of each coordinate vector is one. On that face symmetry gives \(\int uv J^{-2}=C/3\) where \(C=\int_{s=1}J^{-1}\). Thus
\[
 \int P J^{-2}
 =-\tfrac12\int uv(\partial_u+\partial_v)J^{-2}
 =\int uJ^{-2}-C/3
 =2\int_{v=0}J^{-1}-7C/3.
\]
Excision of a corner of radius \(\delta\) at each singular vertex costs \(O(\delta)\) in the fluxes, since \(J\) is comparable to distance there and \(uv=O(\delta)\). On \(v=0\), \(J=(1-(u-w)^2)/4\), giving \(4\log 2\) by integrating first along fixed differences. On \(s=1\) use \(u=rt,\ v=r(1-t)\) and integrate \(0<r<1\) to get the stated \(C\).

For a rational comparison expand \(1/(1-t+t^2)=(1+t)/(1+t^3)\) in blocks using \(1/(1+t^3)=(1-t^3)/(1-t^6)\). Symmetry and integration of \(-t^k\log t\) give
\[
 C=2\sum_{k\ge0}\big[(6k+1)^{-2}+(6k+2)^{-2}-(6k+4)^{-2}-(6k+5)^{-2}\big].
\]
The first six blocks sum to less than \(2.3424\). The remaining sum is at most \(24\sum_{k\ge6}(6k)^{-3}\le1/450\) by the mean value bound and integration. Therefore \(C<2.345\). Use \(3.14<\pi<22/7\) and \(\log 2>0.6931\) from the first four terms of \(2\operatorname{arctanh}(1/3)\) to get the displayed separation.

## Pooled mean

Put \(D_0=2+x+y+z\) and \((u,v,w)=(x,y,z)/D_0\) for \(x,y,z>0\). The Jacobian is \(2/D_0^4\) and \(Q=J D_0^2=1+x+y+z+xy+yz+zx\). Thus
\[
 Z\mathbb E\rho=\int_{\mathbb R_+^3}2D_0 Q^{-5/2},\qquad
 Z\mathbb E[\rho P]=2\int_{\mathbb R_+^3}xyz Q^{-7/2}.
\]
In the first integral \(2D_0=1+\partial_xQ+\partial_yQ+\partial_zQ\). Integrating the three derivative terms gives \(3(2/3)\cdot4=8\) by \(Q(0,y,z)=(1+y)(1+z)\). For the remaining term and the second integral use \(Q=(1+x)(1+y)+(1+x+y)z\) and integrate out \(z\). Then put \(p=(1+x)^{-1/2},\,q=(1+y)^{-1/2}\) and \(D=p^2+q^2-p^2q^2\). This yields
\[
 Z\mathbb E\rho=8+(8/3)I_1,\qquad
 Z\mathbb E[\rho P]=(32/15)(I_2-I_1),\qquad
 I_j=\int_{[0,1]^2}p^2q^2 D^{-j}\,dp\,dq .
\]
Split at \(q=p\), double and use \(q=pt\). Integrating in \(p\) gives
\[
 I_1=\int_0^1\left[\frac{1+t^2}{t^2}\log(1+t^2)-1\right]dt=\pi-3,
 \qquad I_2=\int_0^1\frac{t^2}{1+t^2}\,dt=1-\pi/4 .
\]
This recovers \(\mathbb E\rho=8/\pi\), consistent with [Ustinov, Sbornik Mathematics 200 (2009), p. 597](https://www.mathnet.ru/links/6e6f2c1e2f0ed838a9dbea86d20111c9/sm6547_eng.pdf), and gives the pooled mean above.

## Upper tail under pooling

Near \(u=1\) write \(b=v+w+(1-s)/2,\ v=b\alpha,\ w=b\beta\). Then \(\alpha,\beta>0,\ \alpha+\beta<1\). For \(b<\delta\) small, \(J=b(1+O(\delta))\), \(P=b\alpha\beta(1+O(\delta))\), and the volume element is \(2b^2\,db\,d\alpha\,d\beta\). Integrating \(2b^{-1/2}\) up to \(\min(\delta,z/(\alpha\beta))\), dividing by \(\sqrt z\) and taking \(z\downarrow0\) gives \(4\int(\alpha\beta)^{-1/2}d\alpha\,d\beta=4\pi\) by dominated convergence. Sandwich the true integrand and threshold using the uniform errors, then let \(\delta\downarrow0\). Away from the three singular corners, \(J\) is bounded below and \(P<z\) forces \(uvw=O(z)\), of volume \(O(z\log^2(1/z))\) by direct integration on the unit cube. Taking \(z=2\epsilon\) and normalizing gives
\[
 \frac{\mathbb E[\rho\,\mathbf1_{H>1/2-\epsilon}]}{\mathbb E\rho}
 \sim \frac92\sqrt{2\epsilon}.
\]
For the unweighted tail the origin also contributes at leading order. Its \(J\sim1/4\) gives \(16(z/4)\log^2(1/z)/2\), in addition to \(z\log^2(1/z)\) from each singular vertex, before division by \(Z\).

**Verification.** I checked arithmetic with Python standard-library rational sums for six blocks and a \(550^2\) midpoint grid for \(I_1,I_2-I_1\). The latter gave approximately \(0.14159254,0.07300959\). The formulas follow by integration independently of these exploratory checks.
