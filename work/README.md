# Research notes and proof attempts

**[Read the manuscripts](../README.md#research-manuscripts) · [Review findings and limitations](RESEARCH.md)**

Use one directory per catalog ID when there is work to save. Create only the files you need.

| Path under `work/ID/` | Purpose |
| --- | --- |
| `paper.pdf` | Readable draft linked from the repository README |
| `paper.tex` | Standalone LaTeX source for the draft. [Build instructions](RESEARCH.md#reproducing-the-work) |
| `lean/` | Formal statements, proof modules and replay instructions |
| `literature.md` | Queries, dates, relevant passages, terminology and excluded near-matches |
| `attempts/` | Dated arguments, counterexamples, failed approaches and remaining gaps |
| `experiments/` | Reproducible code, dependencies, seeds, commands and small outputs |
| `proofs/` | Complete candidate arguments and independent verification notes |

For [1983-4](1983-4/lean/README.md), the [all-size formula](1983-4/exact.pdf) has [separate source](1983-4/exact.tex). The original numerical manuscript remains in `paper.tex`.

Start each attempt with a link to its catalog record, the exact claim and the assumptions. Mark it as a draft, a partial result, a failed approach or a candidate proof. Identify the first unresolved step. For a failed argument, preserve a concrete failure case when possible.

Before proposing a change to the catalog, check the result independently against every part of the problem. State who or what verified it, what was checked and what remains uncertain. Keep numerical observations separate from proof. Cite existing work and record any use of automation.
