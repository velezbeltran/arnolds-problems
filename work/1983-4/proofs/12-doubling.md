# [1983-4](../../../catalog/1983/1983-4.json) · Doubling audit · 29 December 2026

**Candidate proof review.** For distinct real affine lines and $n=2m+2$,
$m=2^j$ ($j\ge1$) or $14\cdot2^j$ ($j\ge0$), I find the construction
attains $\lfloor n(2n+1)/12\rfloor-1$ given the upper bound of §1.
I checked the family argument in paper.tex SHA-256
7f3c5bdd62b5f16f0698234befaf9095c523245ad70191a6c4fdfb239749b2f3
and the separate attempts/02-alignment.md SHA-256
b2d87d59c5d5bd61eeb0b3ff6df35e2dfeb20a9fb87d15da3ddf530574fa011e.
I ran the included seed check and verified it independently below. An earlier draft (89072b73) incorrectly
gave zero for the index-two signed excess. The revised seed formula
$(-1)^{m/2}((m+2)(m+1)/6-1)$ gives $-1$ and $-39$ at indices 2 and 14.
The first remaining general issue is attaining or improving the ceiling
outside these families, especially when $3\mid m$. This audit does not
establish a full extremal formula.

## Attempts to falsify the count

* Parameter order matters. Fix a target and choose $h$ small enough for
  every grid used. At each step choose $\lambda$ first, then $\delta$,
  depending on the already fixed old coefficients. A simultaneous limit
  with arbitrary relative rates would not justify separation of the
  escaping crossings. The paper uses the valid iterated choice.
* At finite nonzero limiting abscissas the first nonzero correction
  for equal sine signs in the aligned formula is quadratic, with sign
  of $x_*$ because $\cos v>0$. For opposite signs it is linear with
  the opposite sign to $x_*$. Dividing by $2\sin v\cos u$ restores
  the stated shift, including $\cos u<0$. For $\cos u=0$ the equal
  unperturbed slopes separate with positive difference in index order
  and the crossing height tends to negative infinity. Its homogeneous
  direction may be reversed, harmless since $m-2$ is even. At $x_*=0$
  there is no old line through zero. The coefficient circle excludes
  any triple of new lines even projectively. Old crossings away from
  the axis go to infinite height at fixed abscissa, so none is lost.
* For a fixed old line the factor $-\delta b_a$ in the vertical
  derivative has constant sign. Along this line the other $m+1$
  relevant factors have positive derivative in its height parameter.
  The contributions therefore alternate with the old axis contribution
  at both ends. The new intersections with the axis see $i$ or $i+1$
  preceding old intercepts according to the side of zero. Substitution
  in the sweep formula gives $\omega$ per axis crossing and per new
  pair, hence increment $\omega m(m+1)/2$. The product of signs of
  the new normalizations is $\omega$. The two sign changes yield the
  corrected recurrence since the doubled index has positive sign.
* On the new infinity line the antipodal factors have opposite signs
  off their common zero. Distinct limiting pair positions move inward
  by order $\lambda$ except a possible central pair, already separated
  by $\pm h$. Old hits move by $O(\delta)$ at fixed $\lambda$, and
  the axis hit $\lambda^{-3}$ and old infinity hit are separate.
  The adjacent interval signs are $\omega$ since the axis and old
  product are both negative there. A projective face has a convex
  polygon section as in §1, so each interval contributes one additional
  region. Finally $n(n-1)/6$ is integral as $3\nmid m$, and $n/4$
  has fractional part $1/2$. This verifies the floor.

## Exact checks

Run **python3 work/1983-4/experiments/12-doubling.py** with assertions
enabled. The function seed14 uses the slopes of
[Bartholdi–Blanc–Loisel, proof of Theorem 1.3, p. 9](https://arxiv.org/pdf/0706.0723#page=9).
The even polynomial $\operatorname{Im}(1+ix)^{14}/x$ has six positive
roots $\tan(k\pi/14)$ in increasing order. It changes sign in each
interval of width $e=10^{-8}$ starting at $e$ times

    22824347  48157461  79747338  125396033  207652139  438128626

Replace the central intercepts by zero and use these endpoints and their
negatives for the others. For $0<h<e$, the error in the crossing height
$y=(a_i-a_j)/(b_j-b_i)$ is at most $2e/|b_j-b_i|$. The residual
$a_i-a_k+(b_i-b_k)y$ has error at most $2e$ plus $|b_i-b_k|$ times
that height error. Every sign is strict by these rational tests except
the central crossing height, positive directly. The horizontal sweep
gives 26 positive and 65 negative contributions.

The same script separately constructs rational examples, replacing
trigonometric coefficients by approximations while preserving each
antipodal pairing algebraically. In the chart $Y+z-\lambda^3x=1$ it
checks the exact line equations by integer arithmetic, rejects finite
triple intersections, counts parallel pairs, and lists the four incident
sign patterns at every finite vertex. Every chamber has a vertex since
there are nonparallel directions. A sign pattern defines a convex set.
The absolute differences for $n=6,10,18,30,34,58,66,114$ were
$5,16,54,151,194,564,730,2174$, respectively. These examples check
the construction independently of the signed recurrence.

## Antecedents

[BBL, Proposition 3.1 and Remark 3.2](https://arxiv.org/pdf/0706.0723#page=4)
supply the regular doubling with specified parameters. The paper's
sweep proof permits its own smaller choices. The elliptic wrapping in
[Belev–Parpalak–Utkin, §6.5, pp. 27–29](https://parpalak.com/download/arnold.pdf)
gives a different power-of-two series. The authors describe it as
suboptimal from 16 onward. Their §8.2 discusses finite even cases.
[Parpalak–Utkin, p. 2](https://arxiv.org/pdf/2607.29236#page=2)
exclude the even Arnold problem. Their
[even doubling construction](https://arxiv.org/pdf/2611.03096#page=1)
targets the number of triangles with two triple crossings. I found no
identical aligned-infinity argument in these sources. Priority remains
unverified.
