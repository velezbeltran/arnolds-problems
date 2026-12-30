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
echo "Discriminant theorems passed the standard axiom checks."

# Export only these theorems and their transitive dependencies. Replaying
# this file checks the proof terms again, starting from an empty kernel.
tmp=$(mktemp -d)
trap 'rm -f "$tmp/squares.ndjson" "$tmp/nanoda.json"; rmdir "$tmp"' EXIT
dump="$tmp/squares.ndjson"
lake env leanexport Answer -- \
  Arnold1988_24.arnold_answer Arnold1988_24.discriminant_counts \
  Arnold1988_24.same_lengths Arnold1988_24.independent_coordinates \
  Arnold1988_24.coordinate_lower Arnold1988_24.polynomial_lower \
  Arnold1988_24.formal_lower Arnold1988_24.two_lower \
  Arnold1988_24.two_real_upper Arnold1988_24.two_complex_upper \
  Arnold1988_24.two_quaternion_upper Arnold1988_24.eigenDisc_iff \
  Arnold1988_24.eigenDisc_smul Arnold1988_24.eigenDisc_zero_iff \
  Arnold1988_24.quaternion_form_iff Arnold1988_24.spectral_exists \
  Arnold1988_24.tr_powers Arnold1988_24.gram_eq \
  Arnold1988_24.gram_disc Arnold1988_24.fullArrow_spectral \
  Arnold1988_24.disc_arrowValues Arnold1988_24.arrow_bound \
  Arnold1988_24.cubic_bound Arnold1988_24.odd_even_obstruction \
  Arnold1988_24.fine_hemispheres Arnold1988_24.no_labels > "$dump"
lake env leanchecker --from-export "$dump"
if [ -n "${EXPORT_DIR:-}" ]; then
    cp "$dump" "$EXPORT_DIR/Arnold-1988-24.ndjson"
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
