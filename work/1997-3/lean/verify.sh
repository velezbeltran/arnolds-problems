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
echo "Arnold1997_3.not_diskAssertion passed the standard axiom check."

# Export only these theorems and their transitive dependencies. Replaying
# this file checks the proof terms again, starting from an empty kernel.
tmp=$(mktemp -d)
trap 'rm -f "$tmp/disk.ndjson" "$tmp/nanoda.json"; rmdir "$tmp"' EXIT
dump="$tmp/disk.ndjson"
lake env leanexport Certificate -- \
  Arnold1997_3.not_diskAssertion Arnold1997_3.boundary_velocity \
  Arnold1997_3.disk_counterexample Arnold1997_3.disk_refutation > "$dump"
lake env leanchecker --from-export "$dump"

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
