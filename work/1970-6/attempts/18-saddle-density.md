# [1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 · Candidate proof for a two-wave family

**Target.** For positive integers $m,n$ and real $c\ne 0$, exhibit a smooth periodic test with strictly negative Misiołek form for
$$
 \psi=\cos(mx+ny)+c\cos(mx-ny)
$$
on the square $2\pi$-torus. The method also works on any flat two-torus for two nonparallel equal-length wave covectors $k,l$ satisfying $(k\pm l)/2$ in the dual lattice (normalized to phases modulo (2\pi)). The same argument gives a two-dimensional strictly negative subspace.

**Scope and first gap.** This addresses the family posed in [Le Brigant–Preston, §6, p. 16](https://arxiv.org/pdf/2304.05674v3#page=16) and one aspect of Arnold's broader p. 9 question. No gap known in the argument below for this family, pending independent scrutiny. It gives no uniform spectral cutoff or conjugate time. For general pairs, the first missing step is to find a low-energy target that descends when the half-waves are not integral. No claim of priority or of resolving the full variational program.

## Reduction

Take $u=k\cdot x,v=l\cdot x$, allowing a constant phase shift in each. By translation, exchange and amplitude rescaling assume $0<c\le 1$. Write $H=\cos u+c\cos v$, $X=-\sin u\,\partial_v+c\sin v\,\partial_u$. The physical bracket with $\psi$ becomes $\det(k,l)X$, up to overall sign. Take an auxiliary square torus $Q=(\mathbb R/4\pi\mathbb Z)^2$. Functions invariant under $D:(u,v)\mapsto(u+2\pi,v+2\pi)$ descend to the quotient $Q/D$, which is covered by the physical torus since $k,l$ agree modulo twice the dual lattice. Nonparallelism gives a finite cover. Pullback on this cover is bounded in $H^1$ by change of variables and the fixed derivative matrix.

Let $E$ consist of smooth functions on $Q$ antiperiodic under each separate $2\pi$ shift and odd in $u$, even in $v$. Let $F$ have the same shift behavior, even in $u$ and odd in $v$. Then $X:F\to E$, $X:E\to F$. Both spaces descend. We show
$$
 E\subset\overline{XF}^{H^1(Q)},\qquad F\subset\overline{XE}^{H^1(Q)}.
$$
This is stronger than approximating the single target needed below.

## The regular levels

For $E$, suppose that a continuous real functional on $H^1$ kills $XF$. Precompose it with the orthogonal parity projection onto the $E$-symmetries (average the sixteen products of the shifts and reflections weighted by the character of $E$). The resulting functional $T$ agrees with the original on $E$. Since reflections anticommute with $X$ and shifts commute, $T(Xf)=0$ for every smooth $f$. In particular, $T$ is invariant in flow time. We prove $T=0$.

Put $a=1-c,b=1+c$. At each regular level $h$, every connected component is a periodic trajectory with a symmetry preserving it and negating $E$-functions.

* For $a<h<b$, each component is an oval in a rectangle centered at $(2\pi i,2\pi j)$ with side lengths $2\pi$. Indeed the walls $u=(2i\pm1)\pi$ or $v=(2j\pm1)\pi$ have value at most $a$, and in each quadrant away from the center both cosines decrease moving outwards. Reflection of $u$ in $2\pi i$ preserves that oval and negates the function.
* For $-b<h<-a$, negate the Hamiltonian by shifting both phases by $\pi$. These ovals center on $((2i+1)\pi,(2j+1)\pi)$. Reflection in the center's $v$-coordinate negates the function by evenness followed by the antiperiodic shift.
* For $|h|<a$, the level consists of disjoint graphs $u=\pm\arccos(h-c\cos v)+2\pi i$, each over the full $4\pi$ circle. The $2\pi$ shift in $v$ preserves each graph.

Each symmetry preserves unsigned time measure ($X$ is mapped to itself or its negative). Thus any $E$-function has zero time average on each such orbit. For $F$ simply exchange which coordinate is reflected on both types of ovals. The middle argument is unchanged.

Consequently $T$ vanishes off the critical levels. Here are details avoiding an inference from pointwise averages to distributions. Project a smooth test supported off the critical levels to the indicated symmetries, obtaining $q$. It still has support off those levels. The period $P$ varies smoothly locally on the regular bands. For instance, transport a compact level circle by the local flow of $\nabla H/|\nabla H|^2$ and integrate $ds/|X|$ on the transported circle. With $\phi_t$ the flow, set
$$
 f(z)=P(z)^{-1}\int_0^{P(z)} t q(\phi_t z)\,dt.
$$
Then $Xf=q$ by integration by parts, and $f$ extends by zero because $q$ vanishes on bands about the critical values. Thus $T(q)=0$.

## No invariant functional supported over singular levels

The isolated extrema and saddles are the only zeros of $X$. At $h=a>0$ the graphs above meet only where $v=\pi\bmod 2\pi, u=0\bmod 2\pi$. Every resulting open arc ends at saddles. The level $-a$ is obtained by shifting both phases by $\pi$. For $a=0$, the zero level consists of the crossing diagonals $u\pm v=\pi\bmod 2\pi$, again with saddle endpoints. The crossings are transverse, also seen for $a>0$ from $\sin^2(u/2)=c\cos^2(v/2)$ on $h=a$.

In a small regular flow box along one of these arcs use coordinates $(t,s)$ with $X=\partial_t$, $s=H-h$. The functional is supported on $s=0$ there and depends only on the trace of compactly supported smooth tests. Indeed, a test vanishing on $s=0$ is $O(s)$. Multiplying it by a smooth cutoff equal to one near zero and supported in $|s|<\epsilon$, with derivative $O(1/\epsilon)$, leaves its value under $T$ unchanged but gives an $H^1$ norm $O(\sqrt\epsilon)$. This trace functional kills $t$-derivatives by invariance (extend a trace with a fixed transverse cutoff). Any compactly supported smooth trace of integral zero has a compactly supported primitive. Hence on each box $T$ acts by $C\int q(t,0)\,dt$, with the same constant on overlapping boxes along the arc since time origins differ by translations. Finite partitions of unity give this expression on any compact subarc.

No such $C\ne0$ is possible. Choose a narrow angular sector at one endpoint containing just that ray of the level. In local Euclidean coordinates centered at the saddle let $\eta\ge0$ be smooth supported in that sector at radii between 1 and 2, equal to one near the limiting ray at radii from $5/4$ to $7/4$. Put $q_j(z)=\eta(4^j z)$. For all large $j$ each bump sees just that arc, and $\int q_j\,dt\ge c_0>0$ since the arc crosses the indicated radial interval and the speed is at most a constant times the radius. The supports are disjoint, and each $H^1$ norm is bounded by scale invariance of the two-dimensional Dirichlet integral. The sum of $N$ such bumps has norm $O(\sqrt N)$ while the absolute pairing would be at least $|C|Nc_0$. This contradicts continuity. The sector choice prevents cancellations between branches.

Only finitely many point supports remain. Near each use a smooth cutoff equal to one at radii below $\epsilon^2$, zero above $\epsilon$, obtained by composing a fixed smooth step with $\log(r/\epsilon^2)/\log(1/\epsilon)$. Its squared gradient integral is $O(1/|\log\epsilon|)$, and its squared mass tends to zero. Multiplication by a fixed smooth test still gives norm tending to zero. Hence these point supports contribute nothing either. This completes the annihilator argument, and Hahn–Banach gives both closure statements.

## Strict sign

On $Q$ use $g_1=\sin(u/2)\cos(v/2)\in E$, $g_2=\cos(u/2)\sin(v/2)\in F$. Their sums and differences are the sines of the two half-waves. After descent and pullback the physical bracket therefore approximates each of these sines in $H^1$ by brackets with smooth periodic streams. Their squared frequencies are $(|k|^2\pm k\cdot l)/2$, both strictly below $\lambda=|k|^2=|l|^2$. Orthogonality gives strict negative definiteness of
$$
 B(g)=\int(|\nabla g|^2-\lambda g^2)
$$
on their span. By continuity of its two-by-two matrix the same holds on sufficiently accurate bracket approximants. In particular at least one smooth stream passes the sufficient criterion of [Le Brigant–Preston, §2, pp. 5–7](https://arxiv.org/pdf/2304.05674v3#page=6) for conjugate points. For the stated family the half-waves give exactly $\sin(mx)$ and $\sin(ny)$. There is no corresponding proof for $c=0$, where the whole stagnation lines, rather than isolated saddles, can support invariant trace functionals.

**Verification record.** Hand argument by reviewer 18, no numerical inputs. Checked statement p. 9 and Lukatskii comment pp. 235–236 in the English edition, and the cited preprint's sign convention and §6. Independent mathematical verification pending.
