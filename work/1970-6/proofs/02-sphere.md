# [1970-6](../../../catalog/1970/1970-6.json) · Spherical harmonics and angular momentum

**Independent review, 29 December 2026 UTC.** [19-sphere](../attempts/19-sphere.md) 4fc0d792f89fd61c and the zonal specialization of [19-curvature](../attempts/19-curvature.md) 2cc75b7c2431c115 pass my check. Prefixes are SHA-256. The two conclusions concern smooth flows on the unit round sphere, first with fixed nonzero momentum and second from a nonconstant real eigenfunction. I found no extension in this argument to arbitrary zero-momentum flows.

## Momentum and rigidity

Pairing Euler with $b\times x$ kills the pressure by divergence freedom and the transport term by Killing skewness. The spherical second moment is $(4\pi/3)\mathbf 1$, giving $I=8\pi/3$. Multiplying out the exponential and its inverse gives the order-two term $(B'{}^\wedge B^\wedge-B^\wedge B'{}^\wedge)/2$ in the body velocity. Hence the kinetic Hessian has cross term $-M\cdot(B\times B')$. In the half-angle frame the prescribed sine test has sign given by $\pi^2/T^2-|\Omega|^2/4$.

[Ebin, Misiołek and Preston, Theorem 1](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Singularities.pdf#page=2) applies to this closed surface, and the solution-operator Wronskian in [the paper](../paper.tex) uses no stationarity. For an open interval with no smooth conjugate time, a compactly supported negative test would give a conjugate time at every Sobolev order on a common compact subinterval containing its support in its interior. Nested compact sets and the finite-dimensional initial kernel at the common time give a smooth witness. Thus the full index must be nonnegative for compact tests. The endpoint-zero sine tests also have nonnegative index by cutoff approximation, since the field vanishes linearly and the cutoff derivative loss in squared norm is $O(\delta)$ in collars of width $\delta$. At exact threshold these tests are null and polarization against compact tests is valid.

Conjugating the particle acceleration by the perturbed rotation cancels its undifferentiated action. Tangential projection leaves $K_{B''}+2\nabla_XK_{B'}$ at first order. The first variation paired with arbitrary divergence-free interior tests therefore implies its curl vanishes. With $JX=x\times X$ this gives $B''\cdot x+B'\cdot X=0$. At threshold $B''=\Omega\times B'$ and $B'$ ranges over $\Omega^\perp$ at every time, so $X-\Omega\times x$ is parallel to $\Omega$. Tangency and continuity suffice even on the equator. Uniqueness extends equality beyond the interval, also backwards by velocity and time reversal. [Preston, Example 1, pp. 8–9](https://arxiv.org/pdf/2206.09537#page=8) gives the sine factor $\sin(kt/[n(n+1)])$ for unit rotation. This yields all integer multiples after velocity scaling, with minimum $2\pi/|\Omega|$. The sine formula supplies the multiples even where the printed sentence displays only the first roots.

The auxiliary local Killing test has the same bracket sign because the spatial vector-field bracket reverses the skew-matrix commutator. A small parameter flow of the test velocity stays in the Killing neighborhood on the moving compact support. On its complement the original velocity vanishes, so metric deformation contributes no term of order two beyond the squared first derivative. In the polar formulas $(\phi'/\phi)'+(\phi'/\phi)^2=\phi''/\phi=-K$, yielding the stated bracket.

## Critical set

The eigenfunction identification can be made directly using the Euclidean polar Laplacian and the density of polynomial restrictions on the sphere. Every homogeneous polynomial is a sum of powers of $q$ times harmonic homogeneous polynomials, by induction using $\Delta(q^jP_l)=2j(2l+2j+1)q^{j-1}P_l$ for harmonic degree $l$. Orthogonality then identifies the entire eigenspace of degree $n$, including arbitrary real linear combinations.

The homogeneous angular derivatives vanish at critical directions. If there are infinitely many such real directions, some irreducible factor of a nonzero component contains infinitely many, so divides every component. Projective lines omitted by a single affine chart cause no loss since the finite intersection argument uses a chart meeting that factor densely. The null conic cannot be this factor. Its quadratic parametrization gives a nonconstant-degree nonzero homogeneous binary form by restriction, hence an intersection even if the only root in the initial parametrization is at infinity. Real rotation of the orthogonal equal-length real and imaginary parts indeed gives the stated normal form.

With $s=x+iy$, $r=x-iy$, $u=z/s$, $v=r/s+u^2$, write $P=s^n F$. The two parts of the Laplacian after division by $s^{n-2}$ are
\[
 4[(n-1)F_v-uF_{uv}-(v+u^2)F_{vv}],\quad
 F_{uu}+4uF_{uv}+2F_v+4u^2F_{vv}.
\]
Thus the recurrence divisor $j(4n+2-4j)$ is always nonzero for integer $j\ge1$. This excludes an identically vanishing conic restriction. The equations $F_u=0$, $2vF_v=nF$ on the critical factor follow by differentiating $q$ and applying Euler homogeneity even at the conic. Conjugation exchanges the chosen conic point with its distinct point at infinity. Their equal multiplicities bound the order $m$ at zero by $n$.

The recurrence preserves weighted degree when replacing $u^2$ by $v$, so scaling $(u,v)=(wx,w^2)$ gives the asserted lowest profile. Substitution yields
\[
 (1-x^2)G''-2(n-m+1)xG'+m(2n+1-m)G=0.
\]
Repeated roots away from $\pm1$ contradict the lowest nonzero order of $G''$. At those endpoints a root of order $j$ would require $j(j+n-m)=0$, impossible also when $m=n$. The critical factor restricted to $v=0$ has an isolated root at zero. On arbitrarily small circles about it the boundary modulus is bounded below and small changes of $v$ preserve the root count. Thus one can approach with $v\ne0$. Escape to $|u|/\sqrt{|v|}\to\infty$ would leave only the nonzero leading constant in $F_u/u^{m-1}$. Along a bounded subsequence the two lowest equations are $G'=0$ and $(m-n)G-xG'=0$. Simplicity forces $m=n$. The two conjugate roots exhaust the degree and the recurrence reconstructs precisely a combination of $z^{n-2j}q^j$. This also covers degree one, for which $G'$ cannot vanish and the infinite-critical-set hypothesis is impossible.

## Conjugacy in both cases

For a finite critical set, the local argument in [02-general](02-general.md) uses only smooth flow boxes, Hessian control in coordinate disks and zero point capacity. On compact sphere charts these estimates are unchanged up to constants. A linear coordinate gives an infinitesimal rotation, so some $u=Lf_*$ is a nonzero eigenfunction with the original eigenvalue. For all invariant corrections $b$, $\langle f_*+b,Lu\rangle=-\|u\|^2$. Hence $Lu\ne0$ and the norm of $Lz$ stays bounded away from zero for sufficiently accurate approximants. Substitution in [Preston, Corollary 9, (41)](https://arxiv.org/pdf/2206.09537#page=12) cancels the $a^2$ term. The $aa''$ contribution is $-\lambda\langle u,z\rangle aa''$, giving exactly $-\lambda\|Lz\|^2$ after combination with the remaining potential term and temporal integration. Dilation makes the index negative.

For a zonal stream take $\phi=\sin r$, $H_r=-\phi\Omega$. Then $\Delta H=-2\phi'\Omega-\phi\Omega'$. With angular order one and $w=\phi(\Omega-\omega)$, the radial potential after one integration by parts is
\[
 w[-(\phi w')'+w/\phi-\phi(\Delta H)']=-2\omega\phi^3(\Omega-\omega).
\]
The coefficient of $|\chi'|^2$ is $\phi w^2$. On a component where $\Omega>\omega>0$ the potential has negative integral. A width-$\delta$ interior cutoff costs $O(\delta)$ at a regular-radius endpoint and $O(\delta^2)$ at a pole. Flat resonances require only Lipschitz control. The compact negative test after temporal localization and the fixed-origin argument apply to all degrees. [Suri, Remark 3.6 and §4](https://arxiv.org/pdf/2402.10578#page=21) makes the stated distinction between the separated order-one exception and the limitation of the zonal Misiołek test.
