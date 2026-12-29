# [2001-5](../../../catalog/2001/2001-5.json) · Degree three and topology of the frontiers

**29 December 2026 UTC. Candidate proof.** Use the [angular model](15-isotopy.md) for $d=n+1$, with the normalized leading derivative and degeneracy-only discriminant. The model uses angular turns. All gap lengths below are in the transformed coordinates. [Arnold, Theorem 1, 1997, p. 102](https://djvu.online/file/u83fFOgzJP5Hi) gives the maximal product of simplices. Here we track the attachments of lower domains, without assuming them to be individually compact.

## Closure criterion

Let $2a$ be the number of distinct real clusters of odd multiplicity and $2b$ the total real multiplicity. Then a point belongs to the closure of $G_{2m}$ exactly for $a\le m\le b$. The necessity follows from persistence of at least one real root near each odd cluster and the total local root counts. Conversely designate $b-m$ coincident pairs among the real roots, possible since the total pair capacity is $b-a$. Regard these as radius-one marks and the remaining $2m$ slots as the real configuration. This preserves the alternating gap balance because deleting a repeated pair merely merges intervals of like sign. Shrink the new marked radii and perturb the remaining gaps to the interior of their product of simplices. Use fixed absolute marks and the exact real lift sum for this perturbation. This proves sufficiency.

Push all marked radii $x_j$ to $x_j+s(1-x_j)$, $0\le s\le1$, in the angular model. This respects every promotion and is continuous on the quotient. At the endpoint $b=d$ and $a$ is unchanged, as promotion adds two copies. For $m<d$ the push strongly deformation retracts **both** the closure and the frontier of $G_{2m}$ onto the maximal real subcomplex
$$
 K_m=\{b=d,\ a\le m\}\subset\partial P_d,
 \qquad P_d=\Delta^{d-1}\times\Delta^{d-1}.
$$
Indeed, before the final instant, all real multiplicities stay fixed, and at the endpoint the total exceeds $2m$. More generally every intersection of two or more distinct chamber closures retracts onto $K_m$ for its smallest index $m$. The union of all closures up to $m$ does likewise, and the entire discriminant retracts onto $\partial P_d=K_{d-1}$.

## Degree three

In degree three $P_3$ is a product of two closed triangles. Its faces are indexed by nonempty subsets of the three odd and the three even gaps, specifying which lengths are positive. The real multiplicities are the successive cyclic differences of the supported indices. In the table words are cyclic, counted with their distinct **labeled** supports, without reflection. The last column counts preimages from the radius-one end of the square bundle described below.

| Dimension | Word | Number | Incident chambers | Preimages |
|---:|---|---:|---|---:|
|4|111111|1|6|0|
|3|21111|6|4,6|1|
|2|3111|6|4,6|1|
|2|2211|6|2,4,6|2|
|2|2121|3|2,4,6|2|
|1|411|6|2,4,6|1|
|1|321|6|2,4,6|2|
|1|312|6|2,4,6|2|
|0|51|6|2,4,6|1|
|0|33|3|2,4,6|2|

Within the product, inclusion of supporting sets gives all face closures. For instance supports of size four are classified by deleting two slots at cyclic distance one, two or three, giving respectively the three two-dimensional rows. At size three the excluded equal-parity triples give word 222, impossible for a nonconstant function of zero derivative mean. Counts by dimension are $9,18,15,6,1$.

For four real slots and one marked pair of radius $0<x<1$, choose a lift $p$ of its angle. The four real lifts sum to $1/2-2p$. Their odd and even gap pairs each sum to $1/2$, giving a square. Increasing $p$ by one shifts the window by two slots and induces central inversion of that square. Hence the open chamber $G_4$ is the interior-square mapping torus times $(0,1)$, homeomorphic to $S^1\times\mathbb R^3$. The edge interiors give two connected strata of word 211, and the vertices two of word 31, all incident to $G_2$ and $G_4$. Each edge orbit touches both vertex orbits. The two edge strata are each $S^1\times\mathbb R^2$, the two vertex strata each $S^1\times\mathbb R$. Their closures at $x=1$ have the following exact rule. Insert $p,p$ at the marked angle and sort all six lifts with sum $1/2$. In the opposite direction select any distinct multiple cluster of the resulting six slots, delete two copies at its angle $p$ and sort the four remaining real lifts with sum $1/2-2p$. Changing the lift simply applies the mapping-torus identification. Different choices within a single multiple cluster give the same answer. Thus the attaching map onto $\partial P_3$ has exactly the preimage counts in the table. For edge or vertex closure incidences, test whether the remaining four-slot face belongs to the closure of a face in the indicated orbit. This also deals with wraparound and simultaneous collisions. The closure of $G_4$ is the mapping cylinder of this attaching map with its $x=0$ end omitted.

For two real slots the two gaps must each be $1/2$. There is exactly one unordered antipodal pair with the required sum modulo one. Thus $G_2$ is the symmetric square of the open annulus $(0,1)\times S^1$, homeomorphic to $S^1\times\mathbb R^3$ as in the angular model. Its closure is the symmetric square of $(0,1]\times S^1$. In fact the two odd real clusters uniquely recover the residual antipodal pair, with all other real multiplicities divided into pairs uniquely. These maps and their inverses are continuous, e.g. by first including zero radii retaining directions to obtain a compact continuous bijection to a Hausdorff space. The triple intersection $K_1$ is therefore $\operatorname{Sym}^2(S^1)$, a Möbius band. Indeed write a pair as $e^{i(\theta\pm u)}$ with $0\le u\le\pi$. Its product has argument $2\theta$ and advancing $\theta$ by $\pi$ reverses the interval coordinate $u\mapsto\pi-u$. In the table this band has $9$ vertices, $18$ edges and $9$ two-faces. The other subcomplex $K_2$ is the entire three-sphere boundary. These examples show why a disjoint enumeration of products alone loses attachment information.

## All dimensions by Fourier projection

Write $w_j=(-1)^j$ times the $j$th maximal real gap for $j=0,\ldots,2d-1$. The product $P_d$ is the unit $\ell^1$ sphere of $\sum w_j=0$ intersected with this closed orthant. The number $2a$ is exactly the cyclic sign variation ignoring zero entries. **The orthant restriction is important.** A direct heat flow on $w$ would leave this orthant, so an argument deforming $K_m$ in that sphere by heat alone would fail. Instead use the following projection argument independently checked against the lead's proof.

Let $L$ be the $2m$-dimensional span of first through $m$th sine and cosine vectors on the $2d$ regular sites. Let $Z$ be its perpendicular in the sum-zero space. A face with support of variation at most $2m$ misses $Z$: put one zero strictly between consecutive supported sites at each sign change, then take the product of the corresponding half-angle sine factors with suitable overall sign. This is a degree at most $m$ trigonometric polynomial of the strict prescribed signs there. Its constant component pairs trivially with $w$. Conversely a support with more changes contains an alternating sequence of $2m+2$ sites including any chosen supported site, by selecting representatives from consecutive runs. The evaluations on those sites of $1,\cos,\sin,\ldots,\cos m,\sin m$ have an alternating dependence. Indeed all ordered maximal minors are nonzero by the root bound and have the same sign by continuity on the connected space of strictly ordered arguments in one turn. Alternating cofactors give the dependence. Normalize it to norm one, make the signs agree with the support, then average over the choices of designated site. This puts a point of $Z$ in the relative interior of every meeting face, including $P_d$ itself.

Subdivide by coning successively from these chosen points in meeting faces, and from arbitrary relative interior points in avoiding faces. For each flag simplex, its intersection with $Z$ consists precisely of combinations of meeting vertices alone. Indeed the normalized sum of any nonzero contribution from avoiding vertices lies in the largest avoiding face and cannot be in $Z$. On $P_d\setminus Z$ renormalize the avoiding weights and set the others to zero, interpolating linearly. This gives a strong deformation retraction to $K_m$. Finally the codimension of $Z$ in the affine span of $P_d$ is $2m$, since the extra affine equation there fixes the alternating sum and its normal is the Nyquist mode perpendicular to $L$ for $m<d$. From a relative interior point of $P_d\cap Z$, projection onto $L$ and radial normalization to a small sphere in that affine translate of $L$ give another deformation retraction by straight segments. Consequently $K_m\simeq S^{2m-1}$.

**Nested version.** Let $Z_j$ annihilate the first $j$ nonconstant Fourier modes, with $Z_0$ the whole ambient sum-zero space and $K_0=\varnothing$. Choose each face center in the deepest $Z_j$ meeting the face, using the interior-point result. For $0\le m<l\le d-1$,
$$
 K_l\setminus K_m\simeq K_l\cap Z_m\simeq (P_d\cap Z_m)\setminus Z_l\simeq S^{2(l-m)-1}.
$$
For the first equivalence retain and normalize flag weights for the faces meeting $Z_m$. For the second equivalence retract the right-hand space by retaining those that avoid $Z_l$. These operations are defined everywhere indicated by the flag test above. The last equivalence uses the same radial argument, now in the affine span of $P_d\cap Z_m$. For example, the union of all strata with exactly $2l$ odd real clusters, $l<d$, retracts by radial push onto $K_l\setminus K_{l-1}$, so has the homotopy type of a circle.

This is a homotopy statement. In fact $K_m$ is not a manifold for $2\le m\le d-2$. A face with $2m-2$ singletons and $d-m+1$ doubles has support size $d+m-1$, one less than maximum. It belongs to exactly $d-m+1\ge3$ top faces, obtained by splitting any one double. Its interior has the local branching of that many half-spaces along their common boundary. The first case is $d=4$, $m=2$, word 22211.

## Closed face counts and finite tests

For $2m$ real slots, support size $q$ and $2a$ odd clusters, the number of labeled supports is
$$
 C(m,q,a)=\frac{2m}q\binom{q}{2a}\binom{m+a-1}{q-1},
 \qquad 2\le2a\le q\le m+a,
$$
and zero outside the range. Indeed distinguish one of the $q$ supported slots, choose its index, then choose which of the $q$ following cyclic differences are odd. Minimal odd and even lengths are one and two respectively. Distribute the remaining $m+a-q$ pairs freely. For $m<d$, the number of connected pieces after allowing arbitrary nonreal collisions and ignoring equal-value subdivisions is the orbit count
$$
 \frac1m\sum_{b\mid\gcd(m,q,a)}\varphi(b)C(m/b,q/b,a/b).
$$
A two-step rotation of order $b$ fixes exactly the $b$-fold repetitions giving the displayed summand, by the cyclic group orbit-count formula. Here $\varphi$ is Euler's totient. In particular the total number of pieces at this fixed $m$ is $m^{-1}\sum_{b\mid m}\varphi(b)(2^{m/b}-1)^2$.

The independent [integer enumeration](../experiments/15-faces.py) checks both formulas by enumerating supports for $1\le m\le8$, reproduces the degree-three table, and checks Euler characteristic zero for each proper nonempty $K_l$. The orbit totals are $1,5,17,59,193,673,2305,8159$. This is a finite combinatorial consistency check, independent of the analytic identification.

## The compact angular model is a ball, and its infinity face is a sphere

Here the compact model is the lead's space retaining angular data at depth one, where depth is any strictly increasing continuous parametrization $[0,\infty)\to[0,1)$ of imaginary height onto the unit interval without its upper endpoint. Multiplying **all** depths by the depth of height one maps the compact model homeomorphically onto the subset of the finite model with largest imaginary height at most one. Its inverse divides by the same number. The infinity face maps precisely to the level of height one. It therefore suffices to identify this sublevel pair in original coefficient space.

Use $D=f'$ and the maximum $H$ of the imaginary parts of its $2d$ complex root angles modulo $2\pi$. The angles are in radians here. Conjugation symmetry gives $H\ge0$ and continuity follows from unordered polynomial root continuity. Consider the normalized backward heat evolution $D_s$ multiplying the $k$th harmonic by $e^{-(d^2-k^2)s}$. This keeps the prescribed top term and mean, with
$$
 \partial_s D_s=-D_s''-d^2D_s .
$$
The strip argument is related to [N. G. de Bruijn, *The roots of trigonometric integrals*, Duke Math. J. 17 (1950), p. 205, Theorem 13](https://pure.tue.nl/ws/portalfiles/portal/1769368/597490.pdf#page=10). His stated transform theorem has an integrable input. Here is a direct argument for finite Fourier sums.

Except at finitely many times all roots are simple. Indeed the ordinary discriminant of the Laurent polynomial multiplied by $z^d$ is polynomial in $e^{-s}$ and is nonzero at zero, corresponding to the pure top harmonic. On a simple-root interval let $x$ be a highest root at a time with $H>0$. Differentiation of the equation and factorization as a constant times the product of the half-angle sines give
$$
 \dot x=\frac{D_s''(x)}{D_s'(x)}
 =\sum_{y\ne x}\cot\frac{x-y}{2}.
$$
Each term has nonpositive imaginary part, by $\operatorname{Im}\cot((a+ib)/2)=-\sinh b/(\cosh b-\cos a)$. The conjugate contributes exactly $-\coth H$. Consequently $H'\le-\coth H$ almost everywhere where $H>0$ on a simple-root interval, since a finite maximum of smooth branches is locally Lipschitz and every active branch satisfies this bound. Integrate on compact subintervals and pass to endpoints by continuity, joining across the finitely many exceptional times. Thus $H$ is strictly decreasing on each positive component and cannot rise from zero.

Write $M=2d-2$ and choose a unit coefficient vector $v\in S^{M-1}$. Use the weighted ray with $k$th coordinate pair $r^{d^2-k^2}v_k$, $r\ge0$. Every nonzero vector lies on a unique such ray, with continuous inverse, by solving the strictly decreasing equation $\sum_k |w_k|^2 r^{-2(d^2-k^2)}=1$. Along each ray $H$ is strictly increasing wherever positive by the preceding argument with $s=-\log r$. It begins at zero and tends to infinity because bounded root heights bound coefficients with leading term fixed. Thus $H=1$ is met at a unique $r=R(v)>0$, continuously in $v$ by strict crossing and continuity. The cone on the sphere parametrized by $r=tR(v)$, $0\le t\le1$, gives a continuous bijection from the closed ball to the sublevel, hence a homeomorphism by compactness. This proves the claimed pair homeomorphism with $(B^{2d-2},S^{2d-3})$. It does not identify the angular directions at depth one with ordinary radial coefficient directions.

## A separate description of the discriminant by ordered radial graphs

In fact the same weighted rays describe the discriminant by $d-1$ globally defined, possibly touching graph sheets. This concerns real multiplicities only.

At time $s_0$ let $x_0$ be a real root of multiplicity $b$ of $D_{s_0}$, with leading term $C(x-x_0)^b$. For $\varepsilon\downarrow0$ one has locally uniformly in complex $u$
$$
 \varepsilon^{-b/2}D_{s_0\pm\varepsilon}(x_0+\sqrt\varepsilon u)
 \longrightarrow C\exp(\mp\partial_u^2)u^b.
$$
The limiting exponentials are finite sums. Indeed a mixed Taylor term of spatial order $i$ and temporal order $j$ vanishes if $i+2j<b$, by the evolution equation. At equality only the highest spatial derivative in each time differentiation contributes. Taylor expansion through ordinary order $b$ suffices on every bounded $u$ set.

The monic polynomials $P_b=e^{-\partial^2}u^b$ have simple real roots. Direct expansion gives $P_0=1,P_1=u$ and $P_{b+1}=uP_b-2bP_{b-1}$. At consecutive roots of $P_b$, the values of the next polynomial alternate by interlacing with $P_{b-1}$, and its signs at the two ends give the two outside roots. This proves strict interlacing inductively. The opposite profile is $i^{-b}P_b(iu)$, having only imaginary roots, with a real one just at zero when $b$ is odd. By uniform convergence around small disjoint circles enclosing these simple roots, each gives exactly one perturbed zero, real by conjugation when the center is real. They exhaust the cluster by continuity of ordinary polynomial roots in the original variable $z$. Thus increasing $s$ through $s_0$ changes the local real count from $b\bmod2$ to $b$. Reversing time, the radial count drops exactly from total real multiplicity to the number of odd real clusters at every real discriminant point.

For fixed direction $v$ the count starts at $2d$. As $r\to\infty$ the lowest present frequency $k$ dominates all other terms with their derivatives after scaling by $r^{-(d^2-k^2)}$, so eventually the count is exactly $2k$ by simple-root persistence and compactness of the real circle. For $2\le j\le d$ denote by $R_j(v)$ the radius at which the count drops from at least $2j$ to less than $2j$, or $+\infty$ if it never does. All crossings occur at isolated radii as proved above. Put $R_1=+\infty$ and $R_{d+1}=0$. Then
$$
 0=R_{d+1}<R_d\le\cdots\le R_2\le R_1=+\infty.
$$
Each extended-real threshold is continuous. Bracket a finite threshold by regular radii arbitrarily close on both sides. Their counts persist for nearby directions, so monotonicity traps all nearby thresholds in the same bracket. At infinity take arbitrarily large regular lower brackets. The finite domain of $R_j$ is exactly $\{v:\text{some frequency below }j\text{ is present}\}$. Its graph is a properly embedded, locally flat topological hypersurface
$$
 \Gamma_j\cong S^{2j-3}\times\mathbb R^{2(d-j)}
$$
by splitting the direction into its normalized nonzero low-frequency part and its high-frequency part in the open unit ball. Local flatness follows in weighted polar coordinates by subtracting the continuous graph height locally. Analytic smoothness is not asserted.

The full discriminant is $\bigcup_{j=2}^d\Gamma_j$. At a point with $2a$ odd clusters and total $2b$ real multiplicity the sheets present are exactly $a<j\le b$. For positive finite $r$ membership in $G_{2m}$ is equivalent to $R_{m+1}<r<R_m$. Membership in its closure is the corresponding weak condition, by the closure criterion, **even when the radial interval collapses**. The origin belongs just to $G_{2d}$. Thus the maximal closure is a weighted radial ball. Every other closure retracts along the intervals to $\Gamma_{m+1}$, giving a second proof of its sphere homotopy type. The frontier is $\Gamma_{m+1}\cup\Gamma_m$ with the endpoint sheets at $0$ and $+\infty$ omitted. This argument uses no mirror model for the graph theorem itself.
