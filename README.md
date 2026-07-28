# worktree-flow

Small Bash helpers for isolated git worktrees, one per experiment. Each worktree gets a branch and a directory under `.worktrees/`, so backup experiments can share a repo without sharing a working tree.

## Quick start

```sh
git clone https://github.com/l5ouple/worktree-flow.git
cd worktree-flow
./bin/wt-new sqlite-backup-check
cd .worktrees/sqlite-backup-check
# run the experiment
../../bin/wt-rm sqlite-backup-check
```

## Commands

`bin/wt-new NAME` creates a branch and worktree.
`bin/wt-rm NAME` removes the worktree when it is clean.

### wt-new flags

| Flag | Default | Purpose |
| --- | --- | --- |
| `--base REF` | `HEAD` | Commit or branch to start from. |
| `--branch NAME` | `experiment/<slug>` | Override the new branch name. |
| `-h`, `--help` | | Print usage. |

### wt-rm flags

| Flag | Default | Purpose |
| --- | --- | --- |
| `--force` | off | Remove even with modified files. |
| `-h`, `--help` | | Print usage. |

## Environment

| Variable | Default | Purpose |
| --- | --- | --- |
| `WTFLOW_BASE` | `<repo>/.worktrees` | Directory that holds worktrees. |

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | Success. |
| `1` | Not in a git repository, or the worktree does not exist. |
| `2` | Invalid arguments or worktree name. |
| `3` | Dirty worktree; pass `--force` to remove. |

## Example

```text
$ bin/wt-new "SQLite backup check"
created .worktrees/sqlite-backup-check on experiment/sqlite-backup-check
$ bin/wt-rm sqlite-backup-check
removed .worktrees/sqlite-backup-check
```

## Tests

```sh
./tests/run-tests.sh
```
