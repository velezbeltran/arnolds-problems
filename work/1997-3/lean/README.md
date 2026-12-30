# Lean certificate for Arnold’s problem 1997-3

**The disk assertion is false under the printed boundary conditions.** The theorem
`Arnold1997_3.not_diskAssertion : ¬ Arnold1997_3.DiskAssertion`
uses mathlib’s exterior derivative on actual smooth one-forms. The main
statement has no unproved mathematical hypotheses.

[Printed question, p. 118](../../../book/arnolds-problems.pdf#page=133) · [Catalog entry](../../../catalog/1997/README.md#problem-1997-3) · [Paper, p. 1](../paper.pdf#page=1) · [Independent AI review](../proofs/lean-audit.md)

## What Lean proves

Take $s=x^2+y^2$ on the plane and restrict the following smooth forms to
the disk $D=\{s\leq 1\}$.

$$
\beta=x\,dy-y\,dx,\qquad
\alpha=s(1-s)\beta+(2-3s)\,ds.
$$

On the circle $s=1$, $\alpha=-ds$ kills every tangent vector but takes
the value $-2$ on the radial vector $(x,y)$. Thus the covector is nonzero
on the boundary. Its zero at the center is allowed. The proof establishes
$d\alpha=\alpha\wedge\beta$ on every ordered pair of vectors. At every
point, $d\beta((1,0),(0,1))=2$, so $d\beta$ cannot vanish anywhere.

The statement uses forms smooth on the entire plane. Their restrictions
already give a counterexample, so there is no need to assume that arbitrary
forms on a disk extend globally. This certificate covers the disk only.
It makes no claim about other surfaces, priority, or the rest of the manuscript.

## Inspect the proof

| File | What to check |
| --- | --- |
| [Statement.lean](Statement.lean) | The proposed implication, defined using only mathlib. The boundary is the topological frontier of the coordinate disk. |
| [Disk.lean](Disk.lean) | Explicit witnesses, smoothness, Fréchet derivatives, the product rule, and boundary evaluations. |
| [Certificate.lean](Certificate.lean) | Identification of the frontier, velocities of curves on it, conversion to alternating maps, and the final proof using `extDeriv`. |
| [Checks.lean](Checks.lean) | An axiom guard and tests of the center, the circle, a point outside the disk, the two derivative signs, and the wedge equation. |

## Reproduce the certificate

This project pins Lean 4.37.1 in [lean-toolchain](lean-toolchain) and mathlib
v4.37.1 with its dependencies in [lake-manifest.json](lake-manifest.json).
On macOS, install Elan once with `brew install --formula elan`. Elan selects
the pinned toolchain when invoked in the project directory.

For a fresh checkout, run these commands from the repository root. The first
run needs internet access for the pinned dependencies and mathlib cache.

```sh
cd work/1997-3/lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake exe cache get Certificate.lean Mathlib.Tactic.NormNum
./verify.sh
```

For later runs, `./verify.sh` suffices. It builds the proof, checks
that the final theorem depends only on `propext`, `Classical.choice`
and `Quot.sound`, then exports the proof and its dependencies to a temporary
file. The Lean kernel replays that export from an empty environment.
A successful run ends with `Lean default kernel accepts the solution`.

For the extended check, run `./verify.sh --all` instead. This requires
Python 3 and runs the five additional checkers bundled with the pinned
toolchain, in sequence. They are `nanoda_bin`, `con-ron`, `con-leche`,
`lean4lean`, and `leanchecker-paranoid`. The script calls these programs
directly on our local export. It does not provide a sandbox for inspecting
untrusted projects.

To save the same export that the checkers use, run the following from the
Lean project directory after building. It includes the main theorem, three
supporting results and their dependencies.

```sh
out=$(mktemp -d)
lake env leanexport Certificate -- \
  Arnold1997_3.not_diskAssertion Arnold1997_3.boundary_velocity \
  Arnold1997_3.disk_counterexample Arnold1997_3.disk_refutation > "$out/arnold-1997-3.ndjson"
lake env leanchecker --from-export "$out/arnold-1997-3.ndjson"
```

The kernel checks the formal implication and its refutation. Comparing the
formal statement with the words on the printed page remains a separate
review task.
