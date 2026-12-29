# Lean certificate for Arnold’s problem 2002-8

**Both numerical questions for three reversed blocks are verified in Lean.**
The probability of a single cycle approaches $6/\pi^2$. The probability of
equal cycle lengths has **no limit**. It approaches $6/\pi^2$ along primes
and $1$ along factorials.

[Printed question, p. 144](../../../book/arnolds-problems.pdf#page=159) · [Arnold’s comment, p. 626](../../../book/arnolds-problems.pdf#page=640) · [Manuscript](../paper.pdf) · [Statement audit](../proofs/lean-audit.md)

## The probability model

Choose uniformly from the $\binom{n-1}{2}$ ordered triples of positive
lengths $a+b+c=n$ for $n\ge 3$. Move three adjacent blocks from $ABC$
to $CBA$, preserving the order inside each block. The two events use the
same denominator.

* **Transitive** means the permutation has one cycle.
* **Cyclic** means it is conjugate to addition of a constant modulo $n$.
  Lean proves this is equivalent to all cycles having equal size.
  Fixed points count as cycles of length one.

| Total | Number of triples | Transitive | Cyclic |
| ---: | ---: | ---: | ---: |
| 11 | 45 | 22 | 22 |
| 12 | 55 | 38 | 48 |

The first row reproduces the example on p. 626. The second separates the
events. For instance, lengths $(2,2,8)$ give two cycles of six positions.

## What Lean proves

The main result is [`Arnold2002_8.three_block_answer`](Certificate.lean).
Write $T_n$ for the transitive probability and $C_n$ for the cyclic one.
The proof includes the asymptotics through **all** totals

$$
T_n\longrightarrow\frac{6}{\pi^2},\qquad
C_n-\frac{6}{\pi^2}\sum_{h\mid n}\frac1{h^2}\longrightarrow 0.
$$

The arithmetic comes from the actual cycles. Two positions are in
the same cycle exactly when they have the same residue modulo
$H=\gcd(b+c,a+b)$. There are $H$ cycles. If $n=qH+r$ with $0\le r<H$,
the first $r$ residue classes have $q+1$ positions and the rest have $q$.
Thus a single cycle requires $H=1$, and equal sizes require $H\mid n$.

For every positive integer $h$ the probability of $H=h$ tends to
$6/(\pi^2 h^2)$. Lean proves convergence in total variation, which lets
the divisibility test change with $n$. At a prime total, $H<n$ leaves
only $H=1$ as a divisor. Along factorials, every fixed positive $h$
eventually divides the total. These facts give the two limits and the
proof of nonconvergence.

The certificate covers the three-block proportions and cycle counts.
The manuscript’s explicit error rates and the general question about
arbitrary block orders and Young diagrams are outside its scope. See
[the manuscript’s first section](../paper.tex) for attribution to earlier work.
Formal verification establishes correctness of the stated theorems and
does not settle priority.

## Read the proof

| Files | Role |
| --- | --- |
| [Statement](Statement.lean) · [Rotation](Rotation.lean) | Define the sample, probabilities and labeled permutation. Prove that the cycles are residue classes by extending the permutation to a larger circle. |
| [Orbits](Orbits.lean) · [Conjugacy](Conjugacy.lean) | Compute every orbit size and prove the equivalence with rotation after relabeling. |
| [Samples](Samples.lean) · [Bridge](Bridge.lean) | Prove that the coordinates $(b+c,a+b)$ give a bijection to integer pairs $(u,v)$ with $u,v<n$ and $u+v>n$. Transfer the counts and each event. |
| [Counts](Counts.lean) · [Divisibility](Divisibility.lean) | Count the pairs with both coordinates divisible by $d$. Derive the limit $1/d^2$ and a summable uniform bound. |
| [Distribution](Distribution.lean) · [Limits](Limits.lean) | Prove normalization, exact Möbius inversion, and the limiting mass for each cycle count. |
| [Asymptotics](Asymptotics.lean) · [Certificate](Certificate.lean) | Sum the errors, obtain the divisor formula, and prove both subsequential limits and nonconvergence. |
| [Checks](Checks.lean) | Guard the axiom dependencies. Check the displacement formula, fixed points, recovery of the cuts, and exact probabilities at 11 and 12. |

## Reproduce the certificate

[Lean](lean-toolchain) and [mathlib](lake-manifest.json) are pinned to
version 4.37.1. On macOS install Elan once with `brew install --formula elan`.
From the repository root, run the following with internet access for the
initial dependency download.

```sh
cd work/2002-8/lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake exe cache get Certificate.lean
./verify.sh
```

Later runs need only `./verify.sh`. It builds the project, runs the examples
and checks that the main results depend only on `propext`, `Classical.choice`
and `Quot.sound`. It then exports theorems and their transitive dependencies
to a temporary file and asks Lean’s kernel to replay them in an empty
environment. The final message is `Lean default kernel accepts the solution`.

For all six checks, run `./verify.sh --all`. This also uses Python 3 and
the bundled programs `nanoda_bin`, `con-ron`, `con-leche`, `lean4lean` and
`leanchecker-paranoid`. The script invokes the checkers directly on the local
export. It does not sandbox untrusted projects.

To keep the uncompressed export and replay it separately, run these
commands from the Lean project directory.

```sh
out=$(mktemp -d)
EXPORT_DIR="$out" ./verify.sh
lake env leanchecker --from-export "$out/Arnold-2002-8.ndjson"
```
