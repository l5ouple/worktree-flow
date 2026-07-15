#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
failures=0

check() {
  local label="$1"
  shift
  if "$@"; then
    printf 'ok %s\n' "$label"
  else
    printf 'not ok %s\n' "$label" >&2
    failures=$((failures + 1))
  fi
}

check_help_new() {
  "$root/bin/wt-new" --help >/dev/null
}

check_help_rm() {
  "$root/bin/wt-rm" --help >/dev/null
}

# shellcheck source=../lib/wt-common.sh
source "$root/lib/wt-common.sh"

check "help wt-new" check_help_new
check "help wt-rm" check_help_rm
check "slug normalizes" test "$(wt_slug ' SQLite Backup! ')" = "sqlite-backup"
check "slug rejects punctuation" test -z "$(wt_slug '!!!')"

if (( failures > 0 )); then
  printf '%s checks failed\n' "$failures" >&2
  exit 1
fi

printf 'all checks passed\n'
