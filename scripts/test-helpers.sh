#!/usr/bin/env bash
# Exercise the helper scripts in a temporary git repository.
#
# Original helper for https://github.com/zysen1/agent-orchestration-guide
# License: MIT, Copyright (c) 2026 zysen1

set -eu
set -o pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
NEW="${ROOT}/scripts/new-worktrees.sh"
DIFF="${ROOT}/scripts/diff-worktrees.sh"
SAFE="${ROOT}/scripts/safety-checklist.sh"

fail() {
  echo "test-helpers: $*" >&2
  exit 1
}

need() {
  printf '%s\n' "$2" | grep -q "$1" || fail "expected to find: $1"
}

for script in "$NEW" "$DIFF" "$SAFE"; do
  help_out=$("$script" --help)
  need "Usage:" "$help_out"
done

safe_out=$("$SAFE")
need "Yolo" "$safe_out"
need "配对码" "$safe_out"
need "share link" "$safe_out"

en_out=$("$SAFE" --lang en)
need "request-approval" "$en_out"
printf '%s\n' "$en_out" | grep -q "配对码" && fail "english checklist included Chinese body"

if "$NEW" --count 0 >/dev/null 2>&1; then
  fail "count 0 should fail"
fi
if "$DIFF" --max-lines 0 >/dev/null 2>&1; then
  fail "max-lines 0 should fail"
fi
if "$SAFE" --lang fr >/dev/null 2>&1; then
  fail "unknown language should fail"
fi

tmpdir=$(mktemp -d)
cleanup() {
  rm -rf "$tmpdir"
}
trap cleanup EXIT

repo="${tmpdir}/repo"
git init -b main "$repo" >/dev/null
git -C "$repo" config user.email "test@example.com"
git -C "$repo" config user.name "test"
printf 'buy milk\n' > "${repo}/checklist.md"
printf 'scratch notes\n' > "${repo}/notes.md"
printf 'SECRET=do-not-copy\n' > "${repo}/.env"
mkdir -p "${repo}/node_modules"
printf 'pkg\n' > "${repo}/node_modules/left-behind.txt"
printf '.env\nnode_modules\n' > "${repo}/.worktreeinclude"
git -C "$repo" add checklist.md notes.md .worktreeinclude
git -C "$repo" commit -m "init practice files" >/dev/null
printf '.env\nnode_modules/\n' > "${repo}/.gitignore"
git -C "$repo" add .gitignore
git -C "$repo" commit -m "ignore local secrets and dependencies" >/dev/null

dry=$(cd "$repo" && "$NEW" --dry-run --count 2 --prefix other --dest "${tmpdir}/dry")
need "git worktree add -b other-1" "$dry"
need "dry-run: created nothing" "$dry"
[ ! -d "${tmpdir}/dry" ] || fail "dry-run created a destination"

if (cd "$repo" && "$NEW" --count 1 --prefix inside --dest "${repo}/nested") >/dev/null 2>&1; then
  fail "destination inside the repository should be refused"
fi

(
  cd "$repo"
  "$NEW" --count 2 --prefix demo --dest "${tmpdir}/wt"
) >/dev/null

[ -f "${tmpdir}/wt/demo-1/checklist.md" ] || fail "tracked file was not checked out"
[ -f "${tmpdir}/wt/demo-1/.worktreeinclude" ] || fail "tracked .worktreeinclude was not checked out"
[ ! -f "${tmpdir}/wt/demo-1/.env" ] || fail ".env was copied"
[ ! -d "${tmpdir}/wt/demo-1/node_modules" ] || fail "node_modules was copied"
[ ! -f "${tmpdir}/wt/demo-2/.env" ] || fail ".env was copied into the second worktree"

note_out=$(
  cd "$repo"
  "$NEW" --dry-run --count 1 --prefix note --dest "${tmpdir}/note-dry"
)
need ".worktreeinclude exists" "$note_out"
need "node_modules stay in the original checkout" "$note_out"

printf 'one more item\n' >> "${tmpdir}/wt/demo-1/checklist.md"
printf 'revised notes\n' >> "${tmpdir}/wt/demo-2/notes.md"
git -C "${tmpdir}/wt/demo-2" add notes.md
git -C "${tmpdir}/wt/demo-2" commit -m "revise notes" >/dev/null

base_sha=$(git -C "$repo" rev-parse HEAD)
summary=$(
  cd "$repo"
  "$DIFF" --base "$base_sha" "${tmpdir}/wt/demo-1" "${tmpdir}/wt/demo-2"
)
need "checklist.md" "$summary"
need "notes.md" "$summary"
need "revise notes" "$summary"
need "nothing is merged or deleted" "$summary"

discovered=$(
  cd "$repo"
  "$DIFF" --base HEAD
)
need "demo-1" "$discovered"
need "demo-2" "$discovered"

patch_out=$(
  cd "$repo"
  "$DIFF" --patch --max-lines 20 --base HEAD "${tmpdir}/wt/demo-1"
)
need "one more item" "$patch_out"

echo "test-helpers: ok"
