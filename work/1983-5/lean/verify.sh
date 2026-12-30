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
echo "Polynomial maxima declarations passed the standard axiom checks."

# Export only these declarations and their transitive dependencies. Replaying
# this file checks the proof terms again, starting from an empty kernel.
tmp=$(mktemp -d)
trap 'rm -f "$tmp/maxima.ndjson" "$tmp/nanoda.json"; rmdir "$tmp"' EXIT
dump="$tmp/maxima.ndjson"
lake env leanexport PlaneAnswer -- Arnold1983_5.one_variable \
  Arnold1983_5.two_or_three \
  Arnold1983_5.one_degree \
  Arnold1983_5.lower \
  Arnold1983_5.compare_answers \
  Arnold1983_5.low_example \
  Arnold1983_5.low_bound \
  Arnold1983_5.grid_lower \
  Arnold1983_5.one_bound \
  Arnold1983_5.unrestricted \
  Arnold1983_5.full_simple \
  Arnold1983_5.direct_greatest \
  Arnold1983_5.constants \
  Arnold1983_5.direct_eq \
  Arnold1983_5.witness_iff \
  Arnold1983_5.full_of_list \
  Arnold1983_5.exhaust_complex \
  Arnold1983_5.simple_exhaust \
  Arnold1983_5.Deform.many \
  Arnold1983_5.regularize \
  Arnold1983_5.maximum_iff \
  Arnold1983_5.strict_of_pos \
  Arnold1983_5.witnessEquation_iff \
  Arnold1983_5.witnessEquation_nonneg \
  Arnold1983_5.Direct.solve_iff \
  Arnold1983_5.Direct.positive_iff \
  Arnold1983_5.Direct.passes_iff \
  Arnold1983_5.Direct.eventual_signature \
  Arnold1983_5.multiMatrix_positive \
  Arnold1983_5.multiMatrix_eq \
  Arnold1983_5.arnold_1983_5 \
  Arnold1983_5.upper_bound \
  Arnold1983_5.attained \
  Arnold1983_5.plane_all_real \
  Arnold1983_5.maxima_finite \
  Arnold1983_5.test_iff \
  Arnold1983_5.count_bound \
  Arnold1983_5.check_iff \
  Arnold1983_5.Sentence.check_iff \
  Arnold1983_5.Sentence.compile_eq \
  Arnold1983_5.Panel.eval_project \
  Arnold1983_5.Panel.eval_query \
  Arnold1983_5.Panel.eval_table \
  Arnold1983_5.Sampling.sample_exists \
  Arnold1983_5.queryMatrix_eq \
  Arnold1983_5.symMatrix_map_query \
  Arnold1983_5.variationFromSigns_eq \
  Arnold1983_5.signCount_pos_iff \
  Arnold1983_5.encode_iff \
  Arnold1983_5.encodeSimple_iff \
  Arnold1983_5.encodeComplex_iff \
  Arnold1983_5.strict_max_bound_sharp \
  Arnold1983_5.Grid.full_grid \
  Arnold1983_5.Grid.simple_grid \
  Arnold1983_5.Grid.no_nonreal \
  Arnold1983_5.Plane.strict_bound \
  Arnold1983_5.Plane.upper \
  Arnold1983_5.Plane.four_witness \
  Arnold1983_5.Plane.five_witness \
  Arnold1983_5.Plane.greatest_through_five \
  Arnold1983_5.Plane.tri_witness \
  Arnold1983_5.Plane.good_angular \
  Arnold1983_5.Plane.good_angular3 \
  Arnold1983_5.Plane.patch_witness \
  Arnold1983_5.Plane.even_witness \
  Arnold1983_5.Plane.greatest_even \
  Arnold1983_5.Plane.one_mod_four_witness \
  Arnold1983_5.Plane.three_mod_four_witness \
  Arnold1983_5.Plane.odd_witness \
  Arnold1983_5.Plane.sharp \
  Arnold1983_5.Plane.closed_form \
  Arnold1983_5.Plane.simultaneous \
  Arnold1983_5.Plane.bound > "$dump"
lake env leanchecker --from-export "$dump"
if [ -n "${EXPORT_DIR:-}" ]; then
    cp "$dump" "$EXPORT_DIR/Arnold-1983-5.ndjson"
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
