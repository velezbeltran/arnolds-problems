[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate exact doubling for parallel pairs

## Doubling strips about a common point

Take $t\ge2$ strips in the affine plane on equally spaced normal directions modulo $\pi$. Each strip strictly contains the origin. Its two boundary lines count as two inputs, and no three boundary lines concur. Let $d(t)$ be the signed excess with the product of the strip factors positive outside all strips. Each factor is negative inside its own strip. The value depends on the seed.

There exists a doubled arrangement of the same kind, with
$$
 d(2t)=2t^2+(-1)^t d(t).
$$
This also preserves central symmetry when present. For $n=2^k$, $k\ge2$, take two centered strips with perpendicular normals and $d(2)=1$. Iteration gives $n$ lines in $n/2$ parallel pairs with excess $\lfloor n^2/6\rfloor-1$. This is optimal subject to the parallel-pair condition by the affine bound in the [team paper](../paper.tex), since the number of parallel pairs is $n/2$. The first unresolved step in using this for other sizes is obtaining a strong signed initial seed at odd $t$, where the old contribution reverses. No unrestricted optimality is claimed.

This was prompted by the [shared-axis construction](04-shared-axis.md). An affine sweep makes the contribution of an arbitrary centered or off-center seed explicit.

### Proof

Write $u_i$ for the unit linear form of normal angle $i\pi/t$, $0\le i<t$. Take $t$ new wide strips $|u_i|<1$. Rotate the initial strips so their normals are midway between consecutive new normals, and shrink them about the origin by the same sufficiently small positive factor. Take the vertical direction slightly tilted from angle $\pi/2$ toward zero, so that all listed normals, including midpoints, have positive vertical projection.

The initial signed sum in a vertical sweep is one, since signs alternate and the outermost sign is positive. At a crossing the contribution is the negative product of all other linear factors when the two crossing factors have positive vertical coefficients. This follows by counting the newly opened sector between the two lines, also for parallel families. Narrow pair crossings tend to the origin, hence supply $(-1)^t(d(t)-1)$ in total.

Consider a wide vertex $u_i=\sigma,u_j=\tau$, $i<j$, $\sigma,\tau=\pm1$, $b=j-i$. For equal signs its direction modulo $\pi$ is the midpoint of the two normals. For opposite signs it is perpendicular to that midpoint. No third wide boundary contains it, since any level $|u_k(v)|=1$ at a fixed point $v$ admits at most two normal directions modulo $\pi$. Apart from the two incident strips the remaining wide product has sign
$$
 C=\begin{cases}
 (-1)^{t-b-1}&\sigma=\tau,\\
 (-1)^{b-1}&\sigma=-\tau .
 \end{cases}
$$
Indeed in the first case exactly the intermediate normals have absolute projection above one, and in the second case exactly the intermediate normals have it below one.

A narrow strip contains that vertex for small scale precisely when the strip's center direction through the origin contains the vertex. There is exactly one such strip if $i+j+t$ is odd for equal signs, or if $i+j$ is odd for opposite signs. Otherwise there is none. All comparisons are strict for the actual boundaries, including in the case of a strip containing the vertex. These observations and separation of narrow vertices from the wide boundaries prove simplicity at finite crossings. The sweep term at the wide vertex is $-\sigma\tau C$ times the sign of the narrow product. Substitution gives $+1$ for equal signs and $-1$ for opposite signs. Thus all wide pair terms sum to zero.

It remains to count mixed crossings. If a narrow midpoint direction through the origin meets a wide boundary away from wide vertices, its two crossings there cancel. Indeed only the other factor of that strip changes sign between the two sweep terms. At a wide vertex contained in a narrow strip, set $a=u_i-\sigma$, $b'=u_j-\tau$. Write the narrow normal as $w=A u_i+B u_j=Aa+Bb'$, so $A\sigma+B\tau=0$. Locally the product has the sign of
$$
 \sigma\tau C\,a b'(w-\epsilon_+)(w+\epsilon_-)
$$
where both widths are positive and small. Thus on $a=0$ the two mixed terms sum to $-2\sigma\tau C\,\operatorname{sgn} B$, by substituting $b'=w/B$ at each boundary. On $b'=0$ the same formula uses $A$. For equal signs $A,B$ have opposite signs and the sum vanishes. For opposite signs they are equal and positive by the vertical projections. Here $b$ is odd, so $C=1$ and the sum is four.

Each opposite-parity index pair supplies two such vertices. There are $\lfloor t^2/4\rfloor$ such pairs. Adding all terms gives
$$
 1+(-1)^t(d(t)-1)+8\lfloor t^2/4\rfloor=2t^2+(-1)^t d(t),
$$
as claimed.
