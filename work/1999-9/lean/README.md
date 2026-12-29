# Lean certificate for Arnold’s problem 1999-9

**For every fixed $n\ge 3$, the probability of getting close enough to $1/n$ tends to zero.** The book leaves the sampling rule implicit. The certificate uses uniform sampling of primitive ordered tuples in expanding regions, as in the manuscript.

[Question, p. 129](../../../book/arnolds-problems.pdf#page=144) · [Comments, p. 616](../../../book/arnolds-problems.pdf#page=630) · [Manuscript](../paper.pdf) · [Statement audit](../proofs/lean-audit.md)

Let $S$ consist of all nonnegative integer combinations of the generators. The conductor $K$ is the smallest nonnegative integer from which every integer belongs to $S$. For $K>0$ define

$$
F=\frac{\#(S\cap[0,K))}{K}.
$$

For example, $(5,8,9)$ has conductor $13$. Its represented values below the conductor are $0,5,8,9,10$, so $F=5/13$. Each value counts once, regardless of how many ways it can be formed.

## What Lean proves

| Result | Scope |
| --- | --- |
| [Deterministic gap](Answer.lean) | There are constants $\delta_n>0$ and $M_n$ such that $1/n+\delta_n\le F\le1/2$ whenever all $n\ge3$ generators are at least $M_n$ and their joint gcd is one. No bound on their ratios is needed. |
| [Refutation in probability](Answer.lean) | For some $\varepsilon_n>0$, the probability that $\lvert F-1/n\rvert\le\varepsilon_n$ tends to zero. The same radius works for every allowed region. |
| [Three generators](Domains.lean) | For every $\varepsilon>0$, the probability that $F$ lies outside $[4/9-\varepsilon,1/2]$ tends to zero. |
| [Sharp limits for comparable triples](Answer.lean) | Along sequences where the minimum tends to infinity and the largest entry is at most a fixed multiple of the smallest, the least possible limit is $4/9$ and the greatest is $1/2$. |
| [Two generators](Pair.lean) | For every positive coprime pair with $K>0$, the fraction is exactly $1/2$. |

The $4/9$ endpoint is asymptotic. The [explicit family](Family.lean) with $q=3m^2+2m$ and generators $(q,q+3m,q+3m+1)$ approaches it **from below**. The upper endpoint occurs exactly for $(m,m+1,m)$ with $m\ge2$. The book allows repeated and redundant generators.

The manuscript proposes a limiting distribution, its absolute continuity, its support and endpoint asymptotics. Those stronger claims remain outside this certificate. In particular, a sequence attaining an endpoint need not itself carry positive limiting probability.

## How the proof works

Choose the smallest generator $q$. For each residue modulo $q$, take the cheapest combination of the other generators in that residue. Their costs determine both the conductor and the number of gaps. Reflecting along each coordinate gives an identity for the sum of these costs. The key step is to show that many coordinate lines stop well short of the maximum cost. This yields a fixed positive improvement over $1/n$, even for very unequal generators.

For the probability statement, fix a bounded region $D$ in the positive orthant with nonempty interior. Sample uniformly from the positive integer tuples in $T D$ with joint gcd one and $K>0$. A grid in the interior gives at least $c_D T^n$ eligible tuples for large $T$. Tuples with a coordinate below $M_n$ contribute at most a constant times $T^{n-1}$. Their probability therefore tends to zero. This proof uses finite counting and requires no lattice equidistribution theorem.

## What to read

| Files | Role |
| --- | --- |
| [Answer](Answer.lean) · [Checks](Checks.lean) | Main statements, axiom guards and examples. |
| [Tuples](Tuples.lean) · [Model](Model.lean) · [Canonical](Canonical.lean) | Input, representation, conductor and represented fraction. |
| [Apery](Apery.lean) · [Conductor](Conductor.lean) · [Pair](Pair.lean) | Least representatives, gap count, upper bound and equality for pairs. |
| [Fiber](Fiber.lean) · [Small](Small.lean) · [Hole](Hole.lean) · [Prefix](Prefix.lean) · [Balance](Balance.lean) · [Gap](Gap.lean) | Coordinate reflections, a missing point or a large step, and the uniform gap. |
| [Density](Density.lean) · [Interior](Interior.lean) · [Sampling](Sampling.lean) · [Domains](Domains.lean) | Primitive grid counts, control of small coordinates and the passage to probabilities. |
| [Shape](Shape.lean) · [TripleRect](TripleRect.lean) · [TripleMoment](TripleMoment.lean) · [Triple](Triple.lean) · [TripleLarge](TripleLarge.lean) | Geometry of the planar representatives and a finite bound with a boundary error. |
| [EndpointCell](EndpointCell.lean) · [EndpointCount](EndpointCount.lean) · [Endpoint](Endpoint.lean) · [Family](Family.lean) | Exact counts and convergence for the endpoint families. |

## Reproduce the certificate

[Lean](lean-toolchain) and [mathlib](lake-manifest.json) are pinned to version 4.37.1. On macOS, Elan can be installed with `brew install --formula elan`. From the repository root run these commands with network access for the first dependency download.

```sh
cd work/1999-9/lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake exe cache get Answer.lean
./verify.sh
```

The [verification script](verify.sh) builds with warnings treated as errors, runs the examples and checks that all 27 exported theorems depend on exactly `propext`, `Classical.choice` and `Quot.sound`. It exports the named theorems together with their transitive dependencies and asks Lean’s default kernel to replay them in an empty environment.

Use `./verify.sh --all` to add `nanoda_bin`, `con-ron`, `con-leche`, `lean4lean` and `leanchecker-paranoid`. This requires Python 3 and runs the bundled programs directly without sandboxing. To retain the export and replay it separately, run these commands from this directory.

```sh
out=$(mktemp -d)
EXPORT_DIR="$out" ./verify.sh
lake env leanchecker --from-export "$out/Arnold-1999-9.ndjson"
```
