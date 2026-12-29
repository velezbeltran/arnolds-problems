#!/bin/sh
# Run from any directory after fetching the pinned mathlib dependencies.
set -eu
cd "$(dirname "$0")"
case "${1-}" in
    ""|--all) ;;
    *) echo "Usage: $0 [--all]" >&2; exit 2 ;;
esac

lake build
lake env lean -DwarningAsError=true Checks.lean
echo "Numerical semigroup theorems passed the standard axiom checks."

# Export only these theorems and their transitive dependencies. Replaying
# this file checks the proof terms again, starting from an empty kernel.
tmp=$(mktemp -d)
trap 'rm -f "$tmp/semigroup.ndjson" "$tmp/nanoda.json"; rmdir "$tmp"' EXIT
dump="$tmp/semigroup.ndjson"
lake env leanexport Answer -- \
  Arnold1999_9.arnold_refutation Arnold1999_9.jordan_refutation \
  Arnold1999_9.no_concentration Arnold1999_9.deterministic_gap \
  Arnold1999_9.uniform_gap Arnold1999_9.finite_gap \
  Arnold1999_9.fraction_upper Arnold1999_9.pair_fraction \
  Arnold1999_9.triple_extrema Arnold1999_9.comparable_triples \
  Arnold1999_9.triple_probability Arnold1999_9.triple_finite \
  Arnold1999_9.Triple.family_limit Arnold1999_9.Triple.family_estimate \
  Arnold1999_9.Triple.upper_fraction Arnold1999_9.Triple.count_formula \
  Arnold1999_9.Triple.K_formula Arnold1999_9.tupleConductor_iff_isLeast \
  Arnold1999_9.conductor_eq_zero_iff Arnold1999_9.valid_conductor \
  Arnold1999_9.sample_nonempty Arnold1999_9.sample_growth \
  Arnold1999_9.mem_sample Arnold1999_9.grid_density \
  Arnold1999_9.fiber_identity Arnold1999_9.Cell.hole \
  Arnold1999_9.conductor_data > "$dump"
lake env leanchecker --from-export "$dump"
if [ -n "${EXPORT_DIR:-}" ]; then
    cp "$dump" "$EXPORT_DIR/Arnold-1999-9.ndjson"
fi

if [ "${1-}" = --all ]; then
    # Same five extra checkers as Lake's paranoid mode. Calling them directly
    # also works on macOS, where Linux's bubblewrap sandbox is unavailable.
    python3 - "$dump" > "$tmp/nanoda.json" <<'PY'
from pathlib import Path
import json
import sys

json.dump({
    "export_file_path": str(Path(sys.argv[1]).resolve()),
    "use_stdin": False,
    "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
    "unpermitted_axiom_hard_error": True,
    "num_threads": 2,
    "nat_extension": True,
    "string_extension": True,
}, sys.stdout)
PY
    lake env nanoda_bin "$tmp/nanoda.json"
    lake env con-ron "$dump"
    lake env con-leche "$dump"
    lake env lean4lean --import "$dump"
    lake env leanchecker-paranoid --from-export "$dump"
    echo "All five additional checkers accepted the export."
fi
