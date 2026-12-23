#!/usr/bin/env bash
# For every rescue: break it, confirm it is broken, apply the fix, confirm it is fixed.
set -uo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_EDITOR=true
one() {
  local n="$1" d="$2"
  export GIT_RESCUE_DIR="$tmp/$n"
  "$root/practice" "$n" >/dev/null || { echo "FAIL $n: could not set up"; return 1; }
  "$root/practice" check >/dev/null && { echo "FAIL $n: passes before the fix"; return 1; }
  (cd "$GIT_RESCUE_DIR" && bash -euo pipefail "$d/solution.sh") >/dev/null || { echo "FAIL $n: fix gave an error"; return 1; }
  "$root/practice" check >/dev/null || { echo "FAIL $n: still broken after the fix"; return 1; }
  echo "ok   $n $(basename "$d")"
}
pids=(); bad=0
for d in "$root"/rescues/*/; do
  d="${d%/}"; b="$(basename "$d")"; one "$((10#${b%%-*}))" "$d" & pids+=("$!")
done
for p in "${pids[@]}"; do wait "$p" || bad=1; done
exit "$bad"
