# [2002-8](../../../catalog/2002/2002-8.json) · Five reversed blocks · 29 December 2026

**Candidate proof audit and extension.** I checked [15-primes](15-primes.md),
SHA-256 472034629ce56df0a43ab1cd6e997af651031d90ade4755f1f037146adccbdc4.
I find its paired formula and continuum of prime limits supported under
the stated inputs. Below I use the additional [fixed-residue law](../attempts/13-fourier.md)
and [pointwise transfer](../attempts/11-incidence.md), as reviewed
[here](12-cover-audit.md), to give an alternative derivation and
classify the limiting diagram laws for the five-block reversal.
The classification is conditional on these inputs. The corresponding
classification for arbitrary irreducible orders remains unsettled here.

Write $K_\rho$ for the limiting law of the normalized diagram and
cycle count along positive totals tending to infinity and to
$\rho\in\widehat{\mathbb Z}$ in every fixed modulus. Then for five
reversed blocks with uniform positive compositions,
$$
 K_\rho=K_{\rho'}\quad\Longleftrightarrow\quad
 \rho'=\rho\ \text{or}\ \rho'=-\rho .
$$
The same statement holds for the normalized diagram alone, even in
the coordinatewise topology. The cluster laws on prime totals are
parametrized by $\widehat{\mathbb Z}^{\,\times}/\{\pm1\}$.

## Negating all periods

For a bounded Lipschitz observable of the cycle count and normalized
rows, let $f_Q(v)$ be its full-dimensional conditional expectation
given lengths congruent to $v$ modulo $Q$. Then
$$
 f_Q(-v)=f_Q(v).
$$
Indeed use the surface transfer in [13-fourier, Fixed rational frequencies](../attempts/13-fourier.md).
The five-block reversal has genus two and two simple zeros, with
no regular marks. The period basis is the complete polygonal edge
basis. Rotation by $\pi$ preserves the connected component of the
finite frame cover, by the path of rotations starting from the identity.
It takes a surface together with a transported relative homology frame
to one with negated real period residues in that frame. It preserves
the area cutoff, lattice, and vertical cylinders with their widths and
circumferences, reversing their orientations. Thus the global lifted
counts for the unoriented statistic are identical for $v$ and $-v$.
The local limits used in the transfer equal those global proportions,
and the normalized travel times may be replaced by normalized site
counts. This proves the symmetry. Substituting $v\mapsto -v$ in the
periodic predictors of [11-incidence, §4](../attempts/11-incidence.md)
gives $K_\rho=K_{-\rho}$.

## Distinguishing a pair of residue classes

Choose any modulus $m\ge3$ and integer $1\le a<m$ with $m\nmid2a$.
Set a target list in descending order with $m-a$ copies of $24$,
$a$ copies of $14$ and $a$ copies of $10$, divided by $24m$.
Write $h=m+a$. Let $F$ be the positive part of one minus the
maximum discrepancy among the first $h$ rows divided by a tolerance
$0<\eta\le1/(100m^2)$. This test is bounded Lipschitz and continuous
in the coordinatewise topology. Its full-dimensional mean $\mu$ is
positive. Start with lengths $(1,1,1,1,3)$. The cycles in zero-based
notation are $(0,6,2,4),(1,5),(3)$. Blow up every site in these
cycles, preserving order within sites, to $m-a,a,a$ copies respectively.
The new block lengths are $(m-a,a,m-a,a,2m-a)$. The same suspension
as in 15-primes has roofs $(4,10,12,10,4)$, independent of lengths
because the suspension vector sums to zero. This gives precisely
the target after dividing by area. The three groups of parallel
cycles give cylinders of the specified widths, with distinct
circumferences. In particular this is a positive-length point of
a realized diagram with those widths. Small changes of lengths and
twists in the diagram preserve strict positivity of the test.
If the chosen twist lies at a seam, perturb it into the interior.
The fixed-width volume argument of
[DGZZ, proof of Theorem 1.3, pp. 13–14](https://arxiv.org/pdf/1612.08374#page=13)
and the [full cone transfer](../attempts/13-positive-law.md) give
$\mu>0$.

For sufficiently large total $N$ with $F>0$, there must be exactly
three bands. Indeed the rank-four isotropic bound gives at most three,
and the three intervals are disjoint. A further row of any of these
sizes exceeds the remaining mass, bounded by $h\eta<1/(50m)$.
Thus their widths in increasing length order are $a,a,m-a$.

The visit columns $b_1,b_2,b_3$ have a three-dimensional isotropic
span containing the radical $\mathbb R t$, $t=(1,-1,1,-1,1)^t$.
In the nonseam potential formulation of [the paper, §7](../paper.tex),
every tail has a nonseam exit since all cycle lengths exceed one.
Identifying the heads of edges from each tail leaves two potential
classes. Indeed the solution space in the band coefficients has
dimension one, and the map from potentials has only the constant
kernel by connected traversal with the seam omitted. Choosing
potentials zero and one yields a nonzero relation with coefficients
in $\{-1,0,1\}$ whose combination of visit columns is an integer
multiple of $t$. Independence modulo every prime forces the multiple
to be $\pm1$. Taking coordinate sums, the corresponding signed sum
of the three normalized row lengths is $\pm1/N$. The only possible
relation among the targets is $10+14=24$, since every other nonzero
signed combination has size at least $2/(24m)>3\eta$.
Thus for the input column $x$,
$$
 b_1+b_2-b_3=\sigma t,\qquad x=\sigma a t+m b_3,\qquad
 N=\sigma a+m|b_3|_1,\quad \sigma\in\{1,-1\}.
$$

## Residue mass and exact totals

Take a sufficiently large factorial modulus $Q$ divisible by $2m$,
and write $L=Q/m$. For each sign, the potential supporting residues
of $x$ lie in
$$
 \sigma a t+m S_L\pmod Q,
$$
where $S_L$ is the transitive residue orbit of [11-residues](../attempts/11-residues.md).
Indeed $b_3$ compresses to a transitive reversal. Omitted zero blocks
do not matter. Its displacement gcd is one, excluding the radical
at every odd prime. The involution argument gives weight one or two
modulo two. These conditions are precisely membership in $S_L$ by
the prime-power orbit computation. The two sets are disjoint since
$m\nmid2a$. Multiplication by $m$ embeds the residue space modulo $L$
in that modulo $Q$. The shears fix $t$ exactly, so each displayed
set is one orbit, even when $a$ and $m$ have a common factor.

The residue means are constant within each orbit by loop invariance.
Negation exchanges the two sets and preserves their masses by the
first section. The unconditioned test mass on each is therefore
$\mu/2$. Within $S_L$ the sum is uniform at odd prime powers because
translation by $t$ preserves nonradical status and changes the sum
by one. At two the ten weight-two and five weight-one vectors have
unrestricted lifts, so each even sum has probability $(4/3)/2^e$
and each odd sum $(2/3)/2^e$ modulo $2^e$. Chinese remaindering
multiplies these factors. Thus conditioning on total $N$ modulo $Q$
gives exactly
$$
 P_Q(N)=
 \begin{cases}
 \displaystyle\frac{m\mu}{2}
 \left(1+\frac{(-1)^{(N-\sigma a)/m}}{3}\right),
       & N\equiv\sigma a\pmod m,\\
 0,&\text{otherwise}.
 \end{cases}
$$
The factor $m$ is $Q/L$. This expression is independent of the
sufficiently large factorial. The pointwise transfer gives
$\mathbb E_N F=P_Q(N)+o(1)$. For $m=p$ an odd prime and $a=1$
this gives $(2p/3)\mu$ separately at either odd class $\pm1\bmod p$.
The specific tolerance $1/1000$ used for $p=5$ also works, since
$6/1000$ is below the smallest permitted size and $3/1000<2/120$.

If $\rho'\ne\pm\rho$, interchange the two if needed so that
$\rho\ne0$. There is a common modulus $m$ on which $2\rho$ and
$\rho\pm\rho'$ are all nonzero. Indeed multiplication by two is
injective on the profinite integers, and one takes a common multiple
of three witnessing moduli. The test with $a=\rho\bmod m$ has strictly
positive limiting mean at $\rho$ and zero at $\rho'$. This proves
the converse. On prime totals every profinite accumulation point
is a unit, and every unit occurs by successive reduced progressions
modulo factorials using [the prime number theorem for arithmetic progressions](https://personal.science.psu.edu/rcv4/568s20/568chapter11.pdf#page=1).
The same theorem suffices for the fixed-modulus dyadic intervals
in the original paired proof.

## Separate check of the weaker-input argument

The original radial comparison need not assume the finite-cover
symmetry. In the comparison of $A^{jp}$ and $A^{jq}$ for $Q\mid j$,
the two radial endpoints differ by a ratio tending to one after
the factor $q/p$ because the unscaled lengths have the form
$|Dx|_1+jp\,|De_5|_1(1-x_5)$ and similarly for $q$. Bounded
column ratio gives uniformity in $D$ at each interior $x$. One
takes the recurrent subsequence with $j$ fixed before sending $j$
to infinity. Equality of all rational radial averages then yields
independence of radius by differentiation. The comparison need only
identify the total masses on the two finite orbits. Their sum is
fixed even when their individual masses have not been shown to agree.
For comparable odd totals the chosen common $M$ satisfies both
incidence scale conditions because $1/4<\theta<1/3$. This verifies
the order of limits in the paired argument independently of the
stronger single-class prediction above.

## Subsequent audit of the simpler argument for every odd reversal

After the five-block calculation I checked §14.2 of paper.tex,
SHA-256 3145132d8ff8e3c8160bd2d842bbfa8516e8b74e06a787eb139fa6911c7d0e31.
The layer argument there establishes the same classification for
every odd reversal on at least five blocks. It supersedes the need
for a separate classification proof with many distinct cylinders.
The five-block test above still gives a continuous distinguishing
observable and its explicit conditional mean.

The restriction to $1/d\in L(X)$ is justified by the countable
discrete-state lift in §7.1. Conditional on the restriction at finite
total, the residue layers of $a=db+ze$ with $e=(1,-1,\ldots,1)$
are counted by the alternating prefix residues. At $z>0$ the only
obstacles to simultaneous positivity of $b,b+e$ are odd-indexed
entries $b_i=0$ or even-indexed entries $b_i=1$. These are
$O_{k,d}(q^{k-2})$ boundary cases. At $z=0$ only $b$ is used.
The indicators of transitivity of the two layers can be retained
jointly without assuming independence. A nontransitive layer with a
row tending to $1/d$ forces a vanishing shorter row, excluded almost
surely by the uniform shortest-row bound. The two complementary
supports cannot both have size at most two. Thus each present type
contributes its full multiplicity with positive probability, and
no other positive multiplicity occurs, including when $2z=d$.
Together with the negation symmetry this verifies the argument.
