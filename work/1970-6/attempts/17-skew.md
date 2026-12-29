# 1970-6 · Finite Fourier certificates for skew cells · 2026-12-29

[Catalog](../../../catalog/1970/1970-6.json) · **Candidate proof of a partial result.**
On the flat square torus of periods \(2\pi\), take
\[
 \psi=\cos u+c\cos v,\qquad u=mx+ny,\quad v=mx-ny,
 \qquad m,n\in\mathbb Z_{>0},\quad 0<c\le1 .
\]
Claim: there exists a real finite trigonometric polynomial \(f\) with strictly
negative Misiołek index. The time estimates below use the indicated amplitude
normalization. Translation changes the sign of \(c\) and reflection with
rescaling handles \(|c|>1\). The first unresolved step toward the full printed
problem (p. 9, comment p. 235) is to address general stationary flows beyond
this two-wave family, including cases invisible to this sufficient test.

## Conventions

[Le Brigant and Preston, v3](https://arxiv.org/pdf/2304.05674v3),
§2, p. 6, formula preceding (7) and (8), give the index test, and §6,
p. 16, suggests the skew family. Write \(\langle\cdot\rangle\) for torus
mean, \(\lambda=m^2+n^2\), \(\phi=\{\psi,f\}=2mn Bf\) up to sign, where
\(B=\sin u\,\partial_v-c\sin v\,\partial_u\). Let
\(E=\langle|\nabla f|^2\rangle\) and
\(M=\langle|\nabla\phi|^2-\lambda\phi^2\rangle\).
For the time profile \(\sin(\pi t/T)\), negativity means
\(\pi^2 E+T^2 M<0\). The published geometric implication yields a
conjugate point strictly before \(T\).

Use only products \(\cos(au/2)\sin(bv/2)\) with \(a,b\) positive odd
integers. Their images under \(B\) are sums of \(\sin(au/2)\cos(bv/2)\)
with positive odd indices. These products descend because both arguments
shift by multiples of \(\pi\) with the same parity on either torus generator.
Products in quadratic averages have integer frequencies in \(u,v\), so their
means equal independent uniform \(u,v\) averages by the nonsingular integral
torus covering. Mixed derivatives have zero average product by oddness.
Consequently in either space the average squared physical gradient is
\(\lambda\) times the average squared \((u,v)\)-gradient. Each basis
function has squared mean norm \(1/4\).

## A small certificate

For \(f=\sum r_{ij}\cos((2i+1)u/2)\sin((2j+1)v/2)\) put
\(D=16E/\lambda,\ H=64M/(\lambda m^2n^2)\).
The source coefficient \(r\) at odd indices \((a,b)\) adds to \(4Bf\)
the following four coefficients at the indicated output indices:
\[
 (a+2,b):br,\quad (2-a,b):br,\quad
 (a, b-2):car,\quad(a,b+2):-car .
\]
Reflecting the first index through zero negates a coefficient, reflecting
the second preserves it. Sum coincident contributions to \(s_{ab}\) first.
Then \(D=\sum(a^2+b^2)r_{ij}^2\) and
\(H=\sum(a^2+b^2-4)s_{ab}^2\).

For increasing \(i\) along rows and increasing \(j\) along columns choose
\[
 V=\begin{pmatrix}100&0&-1\\-15&-7&0\\-1&2&1\end{pmatrix},\qquad
 W=\begin{pmatrix}100&-2&0\\-25&-4&1\\2&3&1\end{pmatrix}.
\]
For \(V\), \(D=23370,\ H=63376-187504c+118868c^2\), and for \(W\),
\(D=27072,\ H=56568-226112c+202876c^2\).
Already \(V\) has \(H(1/2)=-659,\ H(1)=-5260\), hence \(H<0\)
throughout by convexity. To obtain a time bound, \(25H+4D\) is convex
and has endpoint values \((-35937,-43308)\) on \([1/2,3/5]\) for \(W\),
and \((-64868,-38020)\) on \([3/5,1]\) for \(V\).
Thus \(T=5\pi/(mn)\) works throughout \([1/2,1]\).
The algorithm used numerical minimization of \(H/D\) only to select
coefficients. [The exact verifier](../experiments/17-skew.py) uses Python 3
standard-library integer and fraction arithmetic. Run
`python3 work/1970-6/experiments/17-skew.py` from the repository root.

## A finite polynomial construction for every positive amplitude

Set \(X=\cos(u/2),\ Y=\sin(v/2),\ F=\sin(u/2)\cos(v/2)\).
Then \(Bf=F Lf\) for \(L=X\partial_Y+cY\partial_X\) acting
on a polynomial in \(X,Y\). The desired output \(F\) alone has negative
index, but \(L\) vanishes at the origin. We approximate \(F\) with a radial
factor. Set
\[
 t=\frac{X^2+cY^2}{1+c},\qquad z=\frac{X^2-cY^2}{1+c},\qquad
 w=\frac{2\sqrt c XY}{1+c}.
\]
Then \(w^2+z^2=t^2,\ Lz=0,\ Lw=2\sqrt c\,t\).
For any odd polynomial \(h(t)=tP(t^2)\), take
\[
 f=(2\sqrt c)^{-1}\int_0^w P(z^2+s^2)\,ds .
\]
This is a polynomial odd separately in \(X\) and \(Y\), so it belongs to
the source space above, and \(Bf=F h(t)\). Its coefficients are rational
if \(P\) and \(c\) are rational, by changing variables \(s=w r\).

For \(j=2,\ldots,J+1\), let \(N_j=(9^j-1)/2\),
\(I_N=\int_0^1(1-s^2)^N ds\), and
\[
 h_j(t)=I_{N_j}^{-1}\int_0^t(1-s^2)^{N_j}\,ds,\qquad
 h=J^{-1}\sum_j h_j,\qquad
 J=\left\lceil5(1+c)/\sqrt c\right\rceil .
\]
This has rational coefficients. Integration by parts gives
\(I_N/I_{N-1}=2N/(2N+1)\), hence \(I_N\ge1/\sqrt{2N+1}\) by induction.
Therefore
\[
 \int_0^1 (1-h_j)\,dt=\frac{1}{(2N_j+2) I_{N_j}}\le3^{-j},\qquad
 \int_0^1 t h'_j h'_k\,dt
 =\frac{1}{2(N_j+N_k+1)I_{N_j}I_{N_k}}
 \le\frac{3^{j+k}}{9^j+9^k}.
\]
The latter bound is \(1/2\) for equal indices and at most \(3^{-|j-k|}\)
otherwise. Thus
\(\int_0^1(1-h)\,dt\le1/(6J)\) and
\(\int_0^1 t(h')^2\,dt\le3/(2J)\).

Write \(\partial\) for the \((u,v)\)-gradient. Integration by parts
using \(-\Delta_{u,v} F=F/2\) gives
\[
 Q:=\frac{M}{4\lambda m^2n^2}
 =\left\langle F^2|\partial h|^2-\tfrac12 F^2 h^2\right\rangle .
\]
Boundary terms cancel by antiperiodicity. In the variables \(X,Y\) the
measure weighted by \(F^2\) is
\(\sqrt{(1-X^2)(1-Y^2)}\,dX\,dY/\pi^2\) on the square, by averaging
over \(4\pi\) periods in both angles. Since
\(|\partial t|^2\le(X^2+c^2Y^2)/(1+c)^2\), we can bound both errors
by dropping the square-root weight and enlarging the square to \(t\le1\).
In polar coordinates for \((X,\sqrt c Y)\), the area element in the original
variables is \((1+c)\,dt\,d\theta/(2\sqrt c)\) and the angular mean
of \(X^2+c^2Y^2\) is \((1+c)^2 t/2\). Consequently
\[
 Q\le-\frac18+\frac{1+c}{\pi\sqrt c}
 \left(\int_0^1 (1-h)\,dt+\tfrac12\int_0^1 t(h')^2\,dt\right)
 \le-\frac18+\frac{11(1+c)}{12\pi\sqrt c\,J}<-\frac1{16},
\]
using \(\langle F^2\rangle=1/4\) and \(1-h^2\le2(1-h)\).
This proves strict negativity by a finite construction.

## Time bound for the polynomial construction

The estimate is deliberately coarse. Put
\(K=J^{-1}\sum_j3^j<9\cdot3^J/(2J)\).
On \([0,1]\), \(P(t^2)=h(t)/t\) is decreasing by concavity, bounded
above by \(h'(0)\le K\), and \(0\le-2t^2P'(t^2)\le P(t^2)\)
by monotonicity of \(h\). The integral defining \(2\sqrt c f\)
has derivative in \(w\) bounded by \(K\). Its derivative in \(z\) is
bounded in modulus by \(K\int_0^{|w|}|z|/(z^2+s^2)\,ds\le\pi K/2\)
for \(z\ne0\) and vanishes at \(z=0\).
Both \(|\partial z|\) and \(|\partial w|\) are at most \(1/2\), by
\(|X|\sqrt{1-X^2}\le1/2\) and
\(X^2(1-Y^2)+Y^2(1-X^2)\le1\).
Hence \(|\partial f|\le(1+\pi/2)K/(4\sqrt c)<3\cdot3^J/(J\sqrt c)\).
Combining \(E=\lambda\langle|\partial f|^2\rangle\) with \(Q<-1/16\)
permits \(T=6\pi\cdot3^J/(mnJ\sqrt c)\).

This derivation is separate from the smooth regularization considered by
the lead after discussion of the hyperbolic substitution. The estimates
are analytic. Only the small matrices were numerically selected and
then checked by exact arithmetic. No claim of optimal time or priority
is made.
