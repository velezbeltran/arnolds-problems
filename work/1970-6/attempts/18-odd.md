# [1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 · Candidate extension to odd degree covers

**Claim and scope.** On the square torus of side \(2\pi\), let \(k,l\) be nonparallel integral wave vectors of the same squared length \(\lambda>1\), with distinct reductions modulo 2. For every nonzero ratio of amplitudes, a smooth periodic stream gives strictly negative Misiołek form along the corresponding two-wave flow. Together with [the even case](18-saddle-density.md) this would cover every such pair for \(\lambda>1\). This is a proposed subresult of [the printed question, p. 9](../../../catalog/1970/1970-6.json), going beyond [Le Brigant and Preston, §6](https://arxiv.org/pdf/2304.05674v3#page=16). I know no remaining gap in this subresult, pending independent review. The first obstruction at \(\lambda=1\) is that the form is nonnegative by the mean-zero Poincaré inequality. Conjugacy there would require a different argument.

## Geometry and a sufficient symmetry condition

Translate, normalize and exchange the waves to take \(0<c\le1\) in
\[
 H=\cos u+c\cos v,\qquad u=k\cdot z,\quad v=l\cdot z,\qquad
 r=(u+v)/2,\quad s=(u-v)/2 .
\]
Write \(X=H_r\partial_s-H_s\partial_r\). Physical Poisson brackets are a nonzero constant times \(X\). Set
\[
 \alpha=\frac{|k+l|^2}{4\lambda},\qquad
 \beta=\frac{|k-l|^2}{4\lambda}=1-\alpha.
\]
Orthogonality gives the normalized energy per tile \(D=(-\pi/2,\pi/2)^2\),
\[
 B(g)=\int_D \big(\alpha|g_r|^2+\beta|g_s|^2-|g|^2\big)\,dr\,ds.
\]
Use a continuous complex test \(g\), Lipschitz and smooth on each closed tile initially, extended by characters
\[
 g(r+\pi,s)=e^{i\rho}g(r,s),\qquad g(r,s+\pi)=e^{i\sigma}g(r,s).
\]
Assume these phases are rational multiples of \(\pi\), distinct modulo \(2\pi\), and that \(g\) is periodic under the physical lattice. Its energy density is tile periodic. The physical quadratic form is therefore a positive multiple of \(B\). At the center of **each** tile use local coordinates and impose
\[
 4 Rg(r,s):=g(r,s)+g(s,r)+g(-r,-s)+g(-s,-r)=0. \tag{1}
\]
These four operations form a group. They are the independent reflections in the local \(u,v\) coordinates. The Hamiltonian on each tile is the same up to sign.

**Density lemma.** Every such \(g\) belongs, after physical pullback, to the \(H^1\)-closure of the physical Poisson brackets with smooth streams. We prove this first on a finite torus with period \(2M\pi\) in \(r,s\), choosing \(M\) divisible by \(|\det(k,l)|\) and the character orders. Its period lattice is contained in the physical period lattice in the \(r,s\) plane. Indeed that lattice is \(\pi C\mathbb Z^2\) for the integer matrix \(C\) with rows \(k+l,k-l\), of determinant \(-2\det(k,l)\). Averaging the approximating streams over this finite covering's deck translations preserves bracket convergence since \(H,g\) are invariant there. The fixed nonsingular linear change of coordinates preserves equivalence of the \(H^1\) norms.

Let \(T\) be a continuous complex linear functional on \(H^1\) annihilating \(X C^\infty\). Precompose with the projection onto the character of \(g\), i.e. the average of the pullbacks by the tile translations with inverse character weights. The new \(T\) still annihilates the range because \(X\) anticommutes with either one-tile translation. Its value at \(g\) is unchanged.

Set \(a_0=1-c\). For \(c<1\), \(T\) vanishes in the middle band \(|H|<a_0\). Each level component there is a graph \(u=\pm\arccos(h-c\cos v)+2j\pi\) continued periodically in \(v\). The shift \(v\mapsto v+2\pi\) preserves the component, preserves flow time and multiplies projected tests by \(e^{i(\rho-\sigma)}\ne1\). A projected test compactly supported in this band has zero orbit averages. It is a smooth \(X\)-derivative by the period-integral formula in [the earlier note](18-saddle-density.md), so \(T\) kills the original test.

In the open interior of each tile, consider \(S(f)=T((I-R)f)\) for compactly supported smooth \(f\), extended by zero. This functional is bounded by a constant times the global \(H^1\) norm of the zero extension. It kills \(Xf\) since conjugation by each reflection changes \(X\) only by sign. For \(|h|>a_0\) each regular oval lies within one tile. In the positive case \(\cos u>1-c-c\cos v\ge-\cos v\), so in coordinates centered on a maximum, \(|u|+|v|<\pi\). The negative case follows by translating. Each oval is invariant under the four reflections preserving unsigned time measure. Hence \((I-R)f\) has zero mean on each regular oval, giving \(S=0\) on these bands. For \(c<1\) it also vanishes in the middle band as just shown.

Thus \(S\) is supported on critical levels. Isolated extrema are removable by the logarithmic cutoff in [the earlier note](18-saddle-density.md). For \(c<1\), the remaining arcs end at tile corners and lie in tile interiors except at endpoints, since \(|H|=a_0|\cos u|\) on the seams. In local phases near the saddle \((u,v)=(0,\pi)\) the level is \(\sin^2(u/2)=c\cos^2(v/2)\), hence its rays have slopes \(du/dv=\pm\sqrt c\), different from the seam slopes \(\pm1\). The other saddles follow by translations. The open-tile estimate on \(S\) suffices for the dyadic-sector argument of [the earlier note](18-saddle-density.md), using bumps entirely inside that tile. In detail, on an open regular arc with transverse variable \(H-h\), a compactly supported smooth test vanishing on the arc can be restricted by a cutoff to an \(\epsilon\)-strip with \(H^1\) cost \(O(\sqrt\epsilon)\). Thus \(S\) depends only on the trace. That functional annihilates time derivatives, so is a constant times time integration. In disjoint annuli of radii comparable to \(4^{-j}\) in a single sector one obtains unit bumps with uniformly bounded norm and uniformly positive time integral since speed is at most proportional to radius. The sum over \(N\) annuli contradicts continuity unless the constant vanishes. For \(c=1\) the entire saddle level consists of seams, so in both cases \(S=0\) in every tile.

Consequently \(T\) kills any \(H^1\) function compactly supported in tile interiors satisfying (1), by smooth approximation and the bounded projection \(I-R\). It also kills such functions of zero trace on all edges, by approximation within \(H^1_0(D)\) separately in each tile and the same projection. For piecewise Lipschitz functions vanishing on all edges, the cutoff-to-strip estimate above gives the approximation directly.

When \(c<1\) cut out the corners by identical radial logarithmic cutoffs at every vertex, preserving (1) and converging in \(H^1\) by boundedness of \(g\) and its first derivatives on each closed tile. For the resulting test the part of the seams meeting its support is compact inside the middle band. A smooth even function of \(H\), supported in the middle band and one near that part of the seams, splits this test into one supported in the middle band and another compactly supported inside tiles. Both are killed by \(T\). Passing to the limit proves the lemma in this case.

### Matching the edges when \(c=1\)

Here \(H=\pm2\cos r\cos s\) in local tile coordinates. First cut off near the vertices as above and denote the result by \(q\). On each edge \(e\) let \(t\) be the centered increasing Cartesian coordinate of the edge. Then \(X\) restricts to \(\pm 2\cos t\,\partial_t\). Put
\[
 I_e=\int_{-\pi/2}^{\pi/2} q_e(t)\frac{dt}{\cos t}.
\]
Values are single-valued on shared edges. On each tile the sum of the four \(I_e\) is zero by (1) on any one edge, since the four operations take that edge once to each edge and preserve the weight.

There are smooth even edge bumps \(b_N\) of weighted integral one with extensions \(b_{e,N}\) to the two neighboring tiles, of \(H^1\) norm \(O(N^{-1/2})\), zero on every other edge. To see this, use a fixed nonnegative smooth bump in a sector about the inward ray of the edge at one endpoint, symmetric across the ray and supported between radii 1 and 2, positive on a subinterval of the ray. Dilate to scales \(4^{-j}\), \(j=2,\ldots,N+1\), and repeat at the opposite endpoint by reflection. The squared norms add and are \(O(N)\) by scale invariance of the Dirichlet integral. Each scale contributes at least a fixed positive amount to the weighted edge integral since \(\cos t\) is comparable to distance from the endpoint. Divide by the total integral. Use the identical pattern on every edge with sectors narrow enough not to meet any other edge. The copies transform equivariantly under the square symmetries and translations.

Now \(q'=q-\sum_e I_e b_{e,N}\) satisfies (1), since at each point in a tile the four transforms of any one edge bump sum to the same function, independently of the chosen edge. The weighted integral vanishes on each edge, and \(q'\to q\) in \(H^1\). Fix \(N\). The edge equation \(Xf_e=q'_e\) has a smooth solution compactly supported away from its endpoints, by taking the primitive from one endpoint. The zero weighted integral gives zero at the other. Extend these primitives smoothly across each seam by multiplying by a common even normal cutoff equal to one near zero. Choose the width small enough that all collars on the supports are disjoint and avoid the corners. Let \(f\) be the sum of these extensions. It is smooth globally because the vector field along a seam, hence the primitive there, is independent of the tile chosen.

On a tile let \(R_{\det}\) denote the same average as \(R\), weighted by the determinants of the four orthogonal maps. Since \(H\) is invariant under these maps within the tile, \(RXf=X R_{\det} f\). The right hand side is zero on every edge by (1) for \(q'\), and the edge vector field never vanishes in the open edge. Hence the trace of \(R_{\det} f\) is constant on each edge and zero near both endpoints. The common even normal extension implies \(R_{\det} f=0\) throughout the tile, since this extension commutes with every symmetry of the square. Therefore \(q'-Xf\) has zero trace and satisfies (1). It is annihilated by \(T\), as is \(Xf\). Sending \(N\to\infty\) and removing the vertex cutoffs yields \(T(g)=0\). Hahn–Banach proves density.

## Physical periods for the two-wave problem

Distinct parity classes of equal squared norm require both vectors to have exactly one odd component, in different positions. Thus
\[
 k+l=A(a,b),\qquad k-l=\varepsilon B(-b,a),
\]
where \(A,B,a,b\) are odd positive integers, \(a,b\) coprime, \(\varepsilon=\pm1\). Here we choose \(A\le B\) by changing the sign of the weaker wave vector \(l\), and \(a\ge b>0\) by physical coordinate symmetries. The ordering of the amplitudes is unchanged. Physical descent means
\[
 \rho(k+l)+\sigma(k-l)\in2\pi\mathbb Z^2 .
\]
If \(B>1\), take \(\rho=\pi,\ \sigma=\pi/B\). Both entries divided by \(\pi\) are even. Otherwise \(A=B=1\), and \(N=a^2+b^2=2\lambda\). The excluded case \(a=b=1\) is the first eigenvalue. For \(a>b\) take
\[
 \rho/\pi=1-(a-b)/N,\qquad \sigma/\pi=\varepsilon(a+b)/N.
\]
The entries divided by \(\pi\) are exactly \(a-1,b+1\). In either case \(|\sigma|<\rho\le\pi\), as required by the middle-band argument.

## Elementary finite-mode witnesses on one tile

Write \(x=\cot(\rho/2), y=\tan(\sigma/2), w=1+x^2y^2\), and set
\[
\begin{aligned}
 F&=\sin r\cos s-xy\sin s\cos r-i x(\cos s-\cos r),\\
 G_m&=\sin(mr)-xy\sin(ms)+i y(\sin(mr)\sin s-\sin r\sin(ms)),\quad m=2,4,\\
 D_0&=\sin(2r)\cos s-xy\cos r\sin(2s),\\
 E_0&=i(\cos r\cos(3s)-\cos(3r)\cos s).
\end{aligned}
\]
The real parts are odd under central inversion and the imaginary parts skew under exchange, so (1) holds. The last two functions vanish on all edges. On \(r=\pm\pi/2\) the first two traces are \((\pm1-i x)\cos s\) and \((-xy\mp i y)\sin(ms)\). On \(s=\pm\pi/2\) they are \((\mp xy+i x)\cos r\) and \((1\pm i y)\sin(mr)\). Positive traces equal negative traces times the required character, including when a pair vanishes. All traces vanish at the vertices.

**Case \(B>1\)** (here \(B\) denotes the integer factor of \(k-l\)). Then \(x=0\) and \(F=\sin r\cos s\). Its energy is zero since \(\alpha+\beta=1\), and the real bilinear pairing of \(F\) with \(G_2\) in the energy is \(-8\beta/3\) by integration by parts. Indeed on each horizontal edge the outward normal derivative of \(F\) is \(-\sin r\), on the vertical edges it vanishes, and \(\int_{-\pi/2}^{\pi/2}\sin r\sin(2r)\,dr=4/3\). Thus \(F+dG_2\) has strictly negative energy for all sufficiently small \(d>0\).

**Case \(A=B=1\)**. Now \(\alpha=\beta=1/2\). In the order \(F,G_2,G_4,D_0,E_0\) the real symmetric energy matrix has diagonal
\[
 x^2(8-\pi^2/2),\quad
 \pi^2(w/2+3y^2/4),\quad
 \pi^2(7w/2+15y^2/4),\quad
 3\pi^2 w/8,\quad 2\pi^2 .
\]
Its only nonzero entries above the diagonal are
\[
 B_{12}=-4w/3,\quad B_{13}=8w/15,\quad
 B_{15}=\pi x/3,\quad B_{24}=\pi w .
\]
These follow by products of one-dimensional integrals. For reproducibility, encode \(\cos jt\) by \(j\ge0\), \(\sin jt\) by \(-j\) for \(j>0\). For indices \(i,j\) of the same parity under reflection (both sine or both cosine), set \(P(t)=\sin(\pi t/2)/t\), \(P(0)=\pi/2\). The mass is \(P(i-j)\pm P(i+j)\), using plus for cosines. The derivative pairing is \(ij[P(i-j)\mp P(i+j)]\). Mixed terms vanish. Apply the derivative pairing to one factor and the mass to the other, sum over the two choices with weights \(1/2\), then subtract the product of the two masses. The real and imaginary parts contribute independently.

If \(a\ge5\), then
\[
 0<(a-b)/N\le 2/13,\qquad (a+b)/N\le(1+\sqrt2)/(2a)<1/4.
\]
For the first bound use \((a-1)/(a^2+1)\), decreasing for \(a\ge5\). For the second maximize \((1+t)/(1+t^2)\) on \(0\le t\le1\). Therefore \(x\le1/4\) and \(|y|\le1/2\), using \(\tan(\pi/13)\le(\pi/13)/(1-(\pi/13)^2/2)<1/4\). Take \(F+(3/20)G_2\). Its energy is at most
\[
 \frac{8-9/2}{16}-\frac25+
 \frac9{400}\,10\left(\frac{65}{128}+\frac3{16}\right)<0 .
\]

The last case is \(a=3,b=1\), so \(\lambda=5\). Here \(x^2=1-2/\sqrt5\) and \(y^2=5-2\sqrt5\) by the elementary fifth-root identities. Take the real coefficient vector
\[
 v=(1,\ 223/1000,\ -10/1000,\ -189/1000,\ -17/1000).
\]
Then \(v^\top Bv<-2/1000\). For example, substitute the rational bounds
\(3.14159<\pi<3.14160,\ 0.32491<x<0.32493,\ |y|<0.72655,\ 1.05570<w<1.05575\).
The lower bounds on \(w,\pi,x\) apply to all four off-diagonal contributions, which are negative. For \(B_{11}\) use the upper bound on \(x\) and lower bound on \(\pi\). Use upper bounds in the remaining diagonal terms. The resulting rational upper estimate is below \(-0.0022\).

By the density lemma, approximation in \(H^1\) yields a strictly negative energy bracket. One of its real and imaginary parts is strictly negative. A smooth stream may also be approximated in \(H^2\) by finite Fourier sums to preserve the strict sign. The geometric inference uses the sufficient criterion in [Le Brigant–Preston, §2](https://arxiv.org/pdf/2304.05674v3#page=6).

**Verification record.** The small trial basis arose from hand matching and a numerical Gram matrix search using NumPy. The finite formulas and rational bounds above are the proposed certificate, independent of that search. The coordinator's [boundary calculation](00-five.md) gives an alternative energy witness with the same gluing requirements. It uses my \(r,s\) as \(s,t\), with \(\varepsilon=1\). The printed statement and comments were checked as recorded in [the earlier attempt](18-saddle-density.md).
