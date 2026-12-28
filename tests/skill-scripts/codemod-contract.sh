#!/usr/bin/env bash
# The handsontable skill tells the agent to run @handsontable/codemod from the
# Handsontable repository and describes its JSON report, flags and some rule
# ids. The tool lives in another repository and the skill follows a moving
# branch, so this runs it on the fixtures and fails when it stops matching the
# skill text. Needs network access (GitHub and the npm registry).
#
# Usage: tests/skill-scripts/codemod-contract.sh
#   CODEMOD_CONTRACT_STRICT=1  also fail when the codemod knows a migration newer than the one
#                              the skill covers (the weekly run sets it, so an issue is opened)

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SKILL="$ROOT/skills/handsontable"
FIXTURES="$ROOT/tests/skill-scripts/fixtures"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# The command must be the one the skill gives.
SKILL_CODEMOD='github:handsontable/handsontable#develop&path:/codemod'
# CODEMOD can name another ref, to check the skill against a codemod branch before it reaches develop.
CODEMOD="${CODEMOD:-$SKILL_CODEMOD}"
# pnpm dlx keeps a fetched package for a day; take the current develop every time.
export npm_config_dlx_cache_max_age=0
grep -qF "CODEMOD='$SKILL_CODEMOD'" "$SKILL/references/upgrade-workflow.md" \
  || { echo "FAIL  upgrade-workflow.md no longer holds CODEMOD='$SKILL_CODEMOD'"; exit 1; }
# run <output file> <codemod arguments...>: a fetch error or a refusal is reported as such, with the
# document the tool printed, and not as a mismatch with the skill.
run() {
  local out="$1" code=0; shift
  npx -y pnpm@10 dlx "$CODEMOD" "$@" > "$out" || code=$?
  if [ "$code" != 0 ]; then
    echo "FAIL  the codemod could not be fetched or run (exit $code): $*"; cat "$out"; exit 1
  fi
}

cp -R "$FIXTURES/project19" "$WORK/project19"
cp -R "$FIXTURES/project" "$WORK/project"
cp -R "$FIXTURES/project-pro6" "$WORK/project-pro6"

echo "Running the codemod from $CODEMOD..."
(cd "$WORK/project19" && run "$WORK/run19.json" migrate --from 18.1 --to 19.0 --dry-run --json)
(cd "$WORK/project" && run "$WORK/run18.json" migrate --from 17.1 --to 19.0 --dry-run --json --report "$WORK/report18.md")
# The oldest version the skill names (6.x) must be accepted, and its rules listed.
(cd "$WORK/project" && run "$WORK/list.json" migrate --from 6 --to 19.0 --list --json)
# A Handsontable Pro 6 project: the version is detected from handsontable-pro, and the package is renamed.
(cd "$WORK/project-pro6" && run "$WORK/pro6.json" migrate --dry-run --json)
(cd "$WORK/project" && run "$WORK/newest.json" migrate --from 16.1 --list --json)
(cd "$WORK" && run "$WORK/help.txt" --help)
# A project older than the oldest covered version is a refusal: exit code 2 and a document with `error`.
REFUSAL=0
(cd "$WORK/project" && npx -y pnpm@10 dlx "$CODEMOD" migrate --from 5 --dry-run --json > "$WORK/refusal.json") || REFUSAL=$?
if [ "$REFUSAL" != 2 ]; then
  # Exit 2 with a JSON document is the refusal. Anything else is either a fetch or start failure
  # (no document) or a changed exit code (a document with another exitCode).
  if node -e 'JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"))' "$WORK/refusal.json" 2>/dev/null; then
    echo "FAIL  --from 15 exited $REFUSAL, the skill says 2"
  else
    echo "FAIL  the codemod could not be fetched or run (exit $REFUSAL): migrate --from 15 --dry-run --json"
  fi
  cat "$WORK/refusal.json"; exit 1
fi

diff -r "$FIXTURES/project" "$WORK/project" && diff -r "$FIXTURES/project19" "$WORK/project19" \
  && diff -r "$FIXTURES/project-pro6" "$WORK/project-pro6" \
  || { echo "FAIL  the dry run changed a file"; exit 1; }

node "$ROOT/tests/skill-scripts/codemod-contract.mjs" \
  "$SKILL" "$WORK/run19.json" "$WORK/run18.json" "$WORK/list.json" "$WORK/help.txt" "$WORK/newest.json" "$WORK/refusal.json" "$WORK/report18.md" "$WORK/pro6.json"
