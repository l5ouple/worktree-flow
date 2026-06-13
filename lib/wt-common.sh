# shellcheck shell=bash
# Shared helpers for the Worktree Flow scripts.

wt_repo_root() {
  git rev-parse --show-toplevel 2>/dev/null || {
    printf 'not inside a git repository\n' >&2
    return 1
  }
}

wt_base_dir() {
  local root
  root="$(wt_repo_root)" || return 1
  printf '%s\n' "${WTFLOW_BASE:-$root/.worktrees}"
}

wt_slug() {
  local value
  value="$1"
  printf '%s' "$value" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9._-]+/-/g; s/^[._-]+//; s/[._-]+$//'
}
