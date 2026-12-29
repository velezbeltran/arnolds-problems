# [1983-5](../../../catalog/1983/1983-5.json) · A component bound in any dimension

**29 December 2026. Candidate proof.** Write $D=(d-1)^n$, $d\ge2$, $n\ge1$. The number $M$ of isolated local maxima of a degree-$d$ polynomial $f$ on real affine $n$-space is at most $\lceil D/2\rceil$. More precisely, if $H=f_d$ has no gradient zero on the sphere and $U=\{u\in S^{n-1}:H(u)>0\}$, then
$$
 2M\le D+1-b(U),
$$
where $b$ denotes the sum of ordinary Betti numbers over any one field, with $b(\varnothing)=0$. No properness, compact level sets, or assumptions on the affine critical points are required. I do not know a sharp bound for all $n\ge3$.

### Regular leading part

Change sign and write $g=-f$. First take $g$ Morse with distinct critical values. The hypothesis gives $|\nabla g(x)|\ge c|x|^{d-1}$ at infinity for some $c>0$ by compactness of the unit sphere. Thus there are finitely many critical points, and at most $D$ by affine Bézout, since each is nonsingular even after complexification.

The sublevel filtration of $g$ starts, at any sufficiently negative level $-T$, with the homotopy type of $U$. Indeed interpolate $g_s=-H+s(g+H)$ for $0\le s\le1$. The same gradient lower bound holds outside a common ball. Choose $T$ so large that the set $g_s\le -T+1$ avoids this ball for every $s$. On this set use
$$
 V_s=-\frac{(g+H)\nabla g_s}{|\nabla g_s|^2},
$$
cut off smoothly to zero on $g_s\ge -T+1$ and identically as displayed for $g_s\le -T$. This vector field is uniformly bounded since $g+H$ has degree at most $d-1$, and hence its flow for $0\le s\le1$ is defined in both directions. Along the relevant trajectories $g_s$ stays constant, identifying the sublevels. For $-H$ the sublevel consists of the radial half-lines $r\ge (T/H(u))^{1/d}$ for $u\in U$.

Use the local modification in [Milnor, *Morse Theory*, §3, proof of Theorems 3.1–3.2](https://luis.impa.br/aulas/topdif/Milnor_MorseTheory.pdf#page=21). Those theorem statements assume compact strips. Here is why the argument applies to the possibly noncompact strips here. Away from the critical neighborhoods the descending field $-\nabla g/|\nabla g|^2$ is bounded on each closed value strip and lowers $g$ at unit speed. Thus on a strip without critical points it defines the deformation to its lower sublevel. On a strip with one critical point one can do the local Morse modification in a compact coordinate ball, using the same bounded field outside the ball. For detail, in the proof of the single-cell attachment theorem the auxiliary function agrees with $g$ outside that ball, so its critical-free strip has the identical bounded-flow argument. The resulting local deformation and the cell are unchanged. Above the largest critical value the same flow retracts the entire space to a sublevel, using a finite time depending continuously on the initial point.

Each cell attached either adds one homology generator in its own degree or kills one in the preceding degree, by the exact sequence of the pair before and after attachment, using a coefficient field. The initial total dimension is $b(U)$, the final one is one. Each index-zero cell adds one. Thus if $C$ cells are attached and $p$ of them add one, then $1=b(U)+2p-C$, with $M\le p$, $C\le D$. This proves the bound even without rearranging the cells. In particular even-degree equality in the uniform bound requires $U$ empty, and in the Morse case then every critical point is real and has index zero or one for $g$.

### Perturbation and transfer

Choose any finite list of strict maxima and disjoint closed balls on whose boundaries the center values are strictly higher. All small perturbations preserve these gaps. Isolated local maxima are strict since a second point with the same value sufficiently near would itself be a local maximum. When the leading form is regular, perturb the linear part alone. By Sard's theorem a small generic change gives Morse critical points. There are finitely many, and after a further small change their values are distinct because the derivative of each critical value with respect to that linear perturbation equals its critical position. The common growth estimate at infinity and compactness away from the finitely many critical neighborhoods prevent new points in the second change. This yields the asserted bound at fixed $H$. For an arbitrary leading form, first perturb it to be regular, possible since the complex projective discriminant is a proper polynomial condition, avoided for example by $\sum_i x_i^d$. Now simply discard the nonnegative $b(U)$ term and use integrality. If $d$ is odd then $U$ is always nonempty after perturbation.

For the uniform bound one may also avoid homology coefficients entirely. Every attached zero-cell creates a path component and only a one-cell can join two components. At least $M-1$ one-cells are needed. This proves the numerical upper bound. The uniform inequality also transfers to any real closed ordered field by the elementary equivalence of real closed fields. For fixed $n,d,M$ the existence of a polynomial with $M$ distinct strict maxima is an ordered-ring sentence, using a positive radius for each point and a universal quantifier over points of the corresponding punctured ball. The same holds for existence with the full real Morse count. This last observation makes no claim of classical homotopy theory over an arbitrary ordered field.

### Plane check and remaining gap

For simple binary leading forms with $r>0$ real projective zeros the set $U$ is the disjoint union of $r$ arcs, so the bound becomes $2M\le D+1-r$. For negative definite $H$ it is $D+1$, and for positive definite $H$ it is $D-1$. For larger $n$ the [paired construction](15-split.md) gives coefficient $2^{-\lceil n/2\rceil}$, compared with $1/2$ here. The argument concerns ordinary local maxima, independent of the critical values of the other extrema.
