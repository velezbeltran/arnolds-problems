# [1997-3](../../../catalog/1997/1997-3.json) · Disk and Martinet cycles

**29 December 2026 UTC. Independent candidate disproof and source audit.** I checked the entry on printed p. 118, PDF page 133, against the English scan and locations table. There is no attached comment. The condition on $\alpha$ is nonvanishing as a boundary covector and annihilation of the tangent line. Interior zeros are allowed. The disk assertion fails even for analytic forms with a single simple zero of $\alpha$. The related conjecture on a Martinet surface fails under both genericity conditions stated in its source, including on a closed analytic ambient manifold in the coordinator's construction below. No priority claim.

## Primary antecedent and scope

[I. Zelenko and M. Zhitomirskii, *Rigid paths of generic 2-distributions on 3-manifolds*, Duke Math. J. 79 (1995), pp. 281 ff.](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf) explicitly formulate the relevant geometric conjecture. The following page numbers refer to the printed article.

* [p. 284](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=4) specifies contractibility in the entire Martinet surface $S$. The contraction may therefore pass through tangencies.
* [pp. 285–287, §§1.1–1.8](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=5) define regularity by the first jet of $\eta\wedge d\eta$ for a local defining one-form $\eta$. The characteristic vector field is obtained by contracting a surface volume form to the restriction of $\eta$. Its zeros are tangencies. The two eigenvalues sum to zero by Proposition 1.3. Proposition 1.5 identifies elliptic tangencies as weak nondegenerate foci. Proposition 1.6 on p. 288 gives growth $(2,2,2,3)$ there.
* [p. 289, start of §2](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=9) imposes (G1), all singular points regular, and (G2), no parabolic tangencies. [p. 291, Lemma 2.1](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=11) treats infinite length of spirals approaching the focus. Examples 2.2–2.3 on pp. 292–293 distinguish cycles on a torus from a contractible admissible curve passing through two saddles.
* [p. 294, Conjecture and footnotes 5–6](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=14) attributes the question to discussions with A. Agrachev. The conjecture would prohibit contractible characteristic cycles avoiding the tangencies. The simple circles below have no local retracing and no tangencies. Their contracting disks contain tangencies as permitted by p. 284.

I searched the proposers' names including Zhitomirski, Zhitomirskii, Житомирский and Аграчев, the disk equation, contractible cycles, closed abnormal paths and Martinet surfaces. The Russian wording in the 2000 *Задачи Арнольда* [searchable reproduction, item 1997-3](https://ru.djvu.online/file/DkTy8FvoNXxbC) is consistent with the English boundary requirement. I did not verify a prior published refutation. [Belotto da Silva and Rifford, *The Sard conjecture on Martinet surfaces*, Lemma 2.3, Eq. (2.3), PDF pp. 10–11](https://arxiv.org/pdf/1608.04122#page=10) gives a local divergence bound. The example satisfies such a bound exactly as explained below.

## Independent disk calculation

With $s=x^2+y^2$, $\lambda=x\,dy-y\,dx$ and $\omega=dx\wedge dy$, my calculation gave
$$
 \beta=\lambda/2,\qquad
 \alpha=s(1-s)\lambda+(4-6s)\,ds .
$$
Indeed $d\lambda=2\omega$, $ds\wedge\lambda=2s\omega$. Both $d\alpha$ and $\alpha\wedge\beta$ are $2s(2-3s)\omega$, while $d\beta=\omega$. On $s=1$ the form is $-2\,ds$. The only zero of $\alpha$ on the disk or plane is the origin. Its linear part is $8(x\,dx+y\,dy)$, invertible as a derivative into the cotangent fiber.

The lead's [paper](../paper.tex) at SHA-256 `142ee1582489fe3a6f7aeb7952635b8d4e104ec2010f3086d014090419338c0d` doubles $\beta$ and halves the $ds$ coefficient, which leaves the two-form equation unchanged. I checked that polynomial proof and the general collar correction including the inward normal sign. For the lead's convention $\iota_X\omega=\alpha$ gives
$$
 \dot r=r^3(1-r^2),\qquad \dot\theta=-4+6r^2.
$$
Thus the rotation reverses sense at $s=2/3$, where the radial component is strictly positive. The origin is a repelling clockwise weak focus, the boundary an attracting counterclockwise periodic orbit with multiplier $e^{-2\pi}$. For every other trajectory in the disk, $r$ increases strictly from zero to one. The backward approach has infinite Euclidean length since near zero $r|\dot\theta|/\dot r$ is of order $r^{-2}$. Any invariant probability gives zero mass to the open annulus by integrating the strictly positive radial increment of $s$ under the time-one map there. No theorem about complicated singular sets is needed. Even one isolated singularity already defeats an argument requiring positive invariant mass in the interior away from equilibria.

In general $\operatorname{div}_\omega X=-\beta(X)$ follows by differentiating the contraction. This gives the local bound by a constant times $|X|$ but allows the integral of divergence along an infinite-length spiral to be unbounded. Along a positively traversed boundary it gives the usual negative logarithmic multiplier for $d\beta>0$. An interior focus rotating oppositely is compatible with this boundary behavior.

On $\mathbb R^3$ put $\eta=dt+\alpha+t\beta$ with the lead's polynomials. Direct expansion gives $\eta\wedge d\eta=t\,dt\wedge d\beta$. The plane $S=\{t=0\}$ meets (G1) everywhere. The restriction is exactly $\alpha$, with one tangency and eigenvalues $\pm4i$, verifying (G2). Thus the unit circle in that plane is already a counterexample to the 1995 conjecture. More generally put $\beta=\lambda$ and $\alpha=F(s)\lambda+(F'(s)+F(s)/s)\,ds$ for a polynomial $F$ with a simple zero at zero and any finite list of positive simple roots, no other nonnegative roots. Then the same differential identity holds, and the characteristic equations are $\dot r=rF(s)$ and $\dot\theta=-2(F'(s)+F(s)/s)$. This gives arbitrarily many nested contractible hyperbolic cycles with the origin still the only tangency. At a positive simple root $s_0$ the logarithmic multiplier is $2\pi s_0\operatorname{sign}(F'(s_0))$ by radial differentiation and the angular period.

## Compact analytic construction checked independently

The coordinator proposed $S^2\times S^1$ with sphere height $s$, azimuth $\phi$ and circle coordinate $t$. Set $a=1/2$, $c=1/100$,
$$
 B=(1-s^2)(\sin t-c(s-a)^2),\qquad \eta=dt+B\,d\phi.
$$
Here $dt$ is the global angular one-form, and $(1-s^2)d\phi=x\,dy-y\,dx$ in sphere coordinates $(x,y,s)$, so $\eta$ is globally analytic and nowhere zero. Also $ds\wedge d\phi$ extends as a nonvanishing area form, since in either polar chart with $s\ne0$ it equals $-dx\wedge dy/s$. Thus the coefficient of $\eta\wedge d\eta$ against $dt\wedge ds\wedge d\phi$ is everywhere
$$
 F=B_s=-2s\sin t+2c(s-a)(2s^2-as-1).
$$
It equals $2ca$ on the equator. Elsewhere the Martinet equation is $\sin t=h(s)$ with
$$
 h=c(s-a)(2s^2-as-1)/s,\qquad h'=c(4s-3a-a/s^2).
$$
At the poles $h(\pm1)=c(\pm1-a)^2<1$, so $F_t\ne0$ there. A zero of $h'$ requires $s>3a/4$, where $|h|\le c(1+a)(2+a+1)/(3a/4)<1$. Consequently at $\cos t=0$ on the surface we have $F_s\ne0$ and are away from the poles. This proves (G1), including the joins between inverse-sine branches.

For $|s|<1$, $\partial_\phi$ belongs to the surface tangent space. A tangency thus requires $B=0$, and combining this with $F=0$ forces $s=a$ and $\sin t=0$. There $h'(a)=-c(1-a^2)/a\ne0$, so $dt$ is nonzero on the surface and no tangency occurs. To handle the poles, on the surface
$$
 B=-c(1-s^2)^2(s-a)/s,\qquad dt=h'(s)\,ds/\cos t.
$$
Hence $B\,d\phi$ has order three in $x,y$ and $dt$ has linear part $-h'(s_0)(x\,dx+y\,dy)/(s_0\cos t_0)$ at a pole $(s_0,t_0)$. Since $h'(1)=2c$ and $h'(-1)=-6c$, each of the four tangencies has nonzero purely imaginary eigenvalues. This proves (G2). The simple circle $s=a,t=0$ is tangent to the distribution and contracts along the graph $t=\arcsin h(s)$ over $a\le s\le1$. This is a smooth closed disk, including its pole. The branch $t=\pi-\arcsin h(s)$ supplies a second example. Thus neither compactness of the ambient manifold nor analyticity rescues the 1995 conjecture.

## Optional strengthening of the surface construction

On a **compact** orientable surface with prescribed primitive and nonvanishing boundary conormal, the lead's collar solution can be perturbed through solutions to have only simple interior zeros. Write $P$ for the linear differential correction $\gamma\mapsto\gamma-dh-h\beta$ in the paper. At any interior point choose centered coordinates $u,v$. The forms $P(-u^2\iota_{\partial_u}\omega/2)$ and $P(-v^2\iota_{\partial_v}\omega/2)$ take the values $du,dv$ there by the same first-order calculation as in the collar. Cut off the inputs within the chart first, keeping the cutoff identically one near the point. Finitely many such interior-supported solutions span the fibers on a neighborhood of the compact complement of a thin nonvanishing collar. Add arbitrary sufficiently small linear combinations to the original solution, preserving its boundary values and nonvanishing on a smaller closed collar. Over the spanning region the universal zero locus is smooth of dimension equal to the number of parameters, by the implicit function theorem. Regular values of its parameter projection yield transverse zero sections by linear algebra.

For completeness critical values of this equal-dimensional projection have measure zero. On a compact coordinate box cover its critical set by cubes of side $\delta$ meeting that set. The image of each lies in a ball of radius $O(\delta)$ within $o(\delta)$ of a proper affine subspace by uniform differentiability at a critical point in the cube. Its volume is $o(\delta^m)$ for $m$ parameters. Summing $O(\delta^{-m})$ such volumes and taking countably many boxes proves the claim. Compactness now gives finitely many simple zeros. This argument does not presume that a given input solution already has isolated zeros.

**Arbitrary number of cycles.** I checked [00-compact](00-compact.md), SHA-256 `15f4b71cb58397afe45f2781c2139f3cd91e75bc219489d972bd01570ade5751`. Its generalization passes, including the derivative of the return map in increasing azimuth. At a root of $g'$ the derivative of the restricted $B$ is $(1-s^2)\cos t\, t'(s)$, giving the stated exponent. The numerical bound in the quadratic example follows from the polynomial $(-12s^2+6s+3/2)/100$. In fact for sufficiently small $c$ there are exactly $2N$ periodic leaves. The fixed function $h/c$ has a simple pole at zero since $P'(0)\ne0$. It is strictly monotone near zero on both sides and bounded outside that neighborhood. Hence $|h|\le1$ gives one interval on either side, terminating at each respective pole. The two inverse-sine branches over each interval join at its unique turning latitude. Away from the poles the profile in $(s,t)$ is an open arc. A periodic leaf would have an extremum of the profile arc coordinate, where it must point in the azimuthal direction. This forces $B=0$ and makes the entire leaf one of the prescribed circles by uniqueness. The second branch gives another copy of all $N$ circles.
