# Arnold’s Problems

A research catalog for *Arnold’s Problems*, edited by Vladimir I. Arnold (Springer and PHASIS, 2004). We want to know which questions have been resolved since the book appeared, which remain interesting, and what a new proof would need to establish.

**[Browse the catalog](catalog/README.md)** · [How to assess a problem](CONTRIBUTING.md) · [Research notes and proofs](work/README.md)

## What we track

Each entry follows the problem number printed in the book. It keeps three judgments separate.

| Question | Evidence |
| --- | --- |
| What did the book say? | Statement page, commentary location and original assessment |
| What changed afterward? | Dated review, precise results, primary sources and earliest verified resolution year |
| Why work on it? | Mathematical interest, possible first steps and a separate research priority |

The [catalog](catalog/README.md) is generated from one JSON file per problem. Its counts cover recorded entries only. An unchecked entry says nothing about whether the problem is open. Draft proofs stay in [work/](work/) until reviewed.

## Reference edition

[Book](https://doi.org/10.1007/b138219) · [The Problems, pp. 1–179](https://doi.org/10.1007/3-540-26866-9_1) · [Comments, pp. 181–636](https://doi.org/10.1007/3-540-26866-9_2)

We use the 2004 English edition as the baseline. The year in a problem number dates the question. The [review guide](CONTRIBUTING.md#dating-a-resolution) explains how to handle results near publication and problems with several parts.

## Local checks

Run from the repository root with Python 3.11 or newer. All tools use the standard library and work offline.

```sh
python3 tools/catalog.py check
python3 -m unittest discover -s tests
```

Use `python3 tools/catalog.py --help` for entry creation and indexing. The project stores original summaries, source links and research notes. Keep local copies of books and papers in the ignored `private/` directory.
