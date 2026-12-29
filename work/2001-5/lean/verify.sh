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
echo "Trigonometric discriminant declarations passed the standard axiom checks."

# Export only these declarations and their transitive dependencies. Replaying
# this file checks the proof terms again, starting from an empty kernel.
tmp=$(mktemp -d)
trap 'rm -f "$tmp/trig.ndjson" "$tmp/nanoda.json"; rmdir "$tmp"' EXIT
dump="$tmp/trig.ndjson"
lake env leanexport Answer -- \
  Arnold2001_5.two_topology Arnold2001_5.two_closure_edge \
  Arnold2001_5.two_region Arnold2001_5.two_closure \
  Arnold2001_5.two_boundary Arnold2001_5.domain_counts \
  Arnold2001_5.domain_open Arnold2001_5.off_discriminant \
  Arnold2001_5.domain_frontier_subset Arnold2001_5.infinite_loops \
  Arnold2001_5.not_simply_connected Arnold2001_5.not_contractible \
  Arnold2001_5.marked_discriminant Arnold2001_5.discriminant_projection \
  Arnold2001_5.discriminant_range Arnold2001_5.discriminant_pathConnected \
  Arnold2001_5.discriminant_closed Arnold2001_5.family_astroid_iff \
  Arnold2001_5.family_frontiers Arnold2001_5.family_degree_two \
  Arnold2001_5.family_astroid_counts Arnold2001_5.family_four_plane \
  Arnold2001_5.family_two_cylinder Arnold2001_5.family_closed_disk \
  Arnold2001_5.family_boundary_circle Arnold2001_5.astroid_cusp \
  Arnold2001_5.astroid_velocity_zero Arnold2001_5.triple_count \
  Arnold2001_5.no_fourfold Arnold2001_5.astroid_derivatives \
  Arnold2001_5.deriv_family Arnold2001_5.deriv_deriv_family \
  Arnold2001_5.critical_set Arnold2001_5.mem_domain_iff \
  Arnold2001_5.D_zero_bound Arnold2001_5.morse_even \
  Arnold2001_5.draw_range Arnold2001_5.embedding_draw \
  Arnold2001_5.param_iff Arnold2001_5.factor_unique \
  Arnold2001_5.continuous_rootProduct Arnold2001_5.spin_joined \
  Arnold2001_5.cyclic_loop Arnold2001_5.all_frontiers_meet \
  Arnold2001_5.common_frontier Arnold2001_5.common_collision \
  Arnold2001_5.collision_derivative Arnold2001_5.collision_limit_order \
  Arnold2001_5.antipode_simple Arnold2001_5.comb_chamber > "$dump"
lake env leanchecker --from-export "$dump"
if [ -n "${EXPORT_DIR:-}" ]; then
    cp "$dump" "$EXPORT_DIR/Arnold-2001-5.ndjson"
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
