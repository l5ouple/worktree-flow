#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

repo="$tmp/repo"
mkdir -p "$repo"
git -C "$repo" init -q

# shellcheck source=../lib/wt-common.sh
source "$root/lib/wt-common.sh"

cd "$repo"
actual_root="$(wt_repo_root)"
expected_root="$(pwd -P)"
if [[ "$actual_root" != "$expected_root" ]]; then
  printf 'repo root mismatch: %s != %s\n' "$actual_root" "$expected_root" >&2
  exit 1
fi

base="$(WTFLOW_BASE="$tmp/custom" wt_base_dir)"
if [[ "$base" != "$tmp/custom" ]]; then
  printf 'base dir mismatch: %s\n' "$base" >&2
  exit 1
fi

printf 'common helper checks passed\n'
