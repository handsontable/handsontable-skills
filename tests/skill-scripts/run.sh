#!/usr/bin/env bash
# Runs the helper scripts in skills/handsontable/scripts/ against fixtures and
# a real installed handsontable package. The scripts read internals of the
# installed package (option schema, hook constants, license classifier), so a
# Handsontable release that moves those files shows up here first.
#
# Usage: tests/skill-scripts/run.sh [handsontable-version]   (default: latest)

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SCRIPTS="$ROOT/skills/handsontable/scripts"
FIXTURES="$ROOT/tests/skill-scripts/fixtures"
VERSION="${1:-latest}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

echo "Installing handsontable@$VERSION..."
npm install --prefix "$WORK/ht" --no-audit --no-fund --silent "handsontable@$VERSION" >/dev/null
HT_DIR="$WORK/ht/node_modules/handsontable"
echo "Installed $(node -p "require('$HT_DIR/package.json').version")"
HT_MAJOR="$(node -p "parseInt(require('$HT_DIR/package.json').version, 10)")"

FAIL=0

# The Agent Skills specification caps the frontmatter description at 1024 characters, and a platform
# that enforces it rejects or cuts a longer one. Counted after folding the `>` block.
for SKILL_FILE in "$ROOT"/skills/*/SKILL.md; do
  LENGTH="$(node -e '
    const text = require("fs").readFileSync(process.argv[1], "utf8");
    const block = text.match(/^description:\s*>?-?\s*\n((?:[ \t]+.*\n)+)/m) || text.match(/^description:\s*(.+)\n/m);
    if (!block) { console.log(-1); process.exit(); }
    console.log(block[1].split("\n").map(line => line.trim()).filter(Boolean).join(" ").length);
  ' "$SKILL_FILE")"
  NAME="$(basename "$(dirname "$SKILL_FILE")")"
  if [ "$LENGTH" -ge 1 ] && [ "$LENGTH" -le 1024 ]; then echo "ok    $NAME: description is $LENGTH characters"
  else echo "FAIL  $NAME: description is $LENGTH characters (1 to 1024 allowed)"; FAIL=1; fi
done
check() { # check <name> <expected-exit> <command...>
  local name="$1" expected="$2"; shift 2
  local out code=0
  out="$("$@" 2>&1)" || code=$?
  if [ "$code" != "$expected" ]; then
    echo "FAIL  $name: exit $code, expected $expected"; echo "$out" | sed 's/^/      /'; FAIL=1
  else
    echo "ok    $name"
  fi
  LAST="$out"
}
expect() { # expect <name> <grep-pattern>
  if grep -qE -- "$2" <<<"$LAST"; then echo "ok    $1"; else echo "FAIL  $1: missing /$2/"; FAIL=1; fi
}

# validate-settings
check "validate: bad settings fail" 1 node "$SCRIPTS/validate-settings.mjs" "$FIXTURES/settings-bad.mjs" --ht-dir "$HT_DIR"
expect "validate: plural plugin typo" 'Did you mean "notification"'
expect "validate: removed option" 'persistentState" was removed in 17.0.0'
expect "validate: removed hook" 'persistentStateSave" hook was removed'
expect "validate: hook typo" 'Did you mean "afterChange"'
expect "validate: hook in column" 'columns\[2\]\.afterChange'
expect "validate: casing typo" 'Did you mean "readOnly"'
expect "validate: Numbro format" 'columns\[0\]\.numericFormat'
expect "validate: string dateFormat" 'columns\[1\]\.dateFormat'
expect "validate: correctFormat" 'correctFormat" was removed in 18.0.0'
expect "validate: missing licenseKey" 'settings\.licenseKey'
check "validate: good settings pass" 0 node "$SCRIPTS/validate-settings.mjs" "$FIXTURES/settings-good.json" --ht-dir "$HT_DIR"
check "validate: stdin + json" 0 sh -c "node '$SCRIPTS/validate-settings.mjs' --stdin --json --ht-dir '$HT_DIR' < '$FIXTURES/settings-good.json'"
check "validate: no handsontable is a usage error" 2 node "$SCRIPTS/validate-settings.mjs" "$FIXTURES/settings-good.json" --project "$WORK"

# license-doctor
# 19.0.0 removed the non-commercial key: 18.x reads it as `non_commercial`, 19.0+ as `invalid`.
if [ "$HT_MAJOR" -ge 19 ]; then FREE_EXIT=1; FREE_STATE='invalid'; FREE_BLOCKS='true'; FREE_NOTE='free key that Handsontable 19\.0 removed'
else FREE_EXIT=0; FREE_STATE='non_commercial'; FREE_BLOCKS='false'; FREE_NOTE='Before you upgrade'; fi
check "license: non-commercial runs" "$FREE_EXIT" node "$SCRIPTS/license-doctor.mjs" --key non-commercial-and-evaluation --ht-dir "$HT_DIR"
expect "license: non-commercial state" "State: +$FREE_STATE"
expect "license: non-commercial removal note" "$FREE_NOTE"
check "license: second form of the non-commercial key" "$FREE_EXIT" node "$SCRIPTS/license-doctor.mjs" --key ht68e-1f2b7-47158-70b05-0842f --ht-dir "$HT_DIR"
expect "license: second form state" "State: +$FREE_STATE"
check "license: missing blocks" 1 env -u HANDSONTABLE_LICENSE_KEY node "$SCRIPTS/license-doctor.mjs" --ht-dir "$HT_DIR"
expect "license: missing state" 'State: +missing'
check "license: garbage blocks" 1 node "$SCRIPTS/license-doctor.mjs" --key 'not-a-key' --ht-dir "$HT_DIR"
expect "license: invalid state" 'State: +invalid'
check "license: HyperFormula key flagged" 1 node "$SCRIPTS/license-doctor.mjs" --key gpl-v3 --ht-dir "$HT_DIR"
expect "license: HyperFormula hint" 'HyperFormula license key'
check "license: whitespace trimmed" "$FREE_EXIT" node "$SCRIPTS/license-doctor.mjs" --key ' non-commercial-and-evaluation ' --ht-dir "$HT_DIR"
expect "license: whitespace noted" 'leading/trailing whitespace'
check "license: key from env, json" "$FREE_EXIT" env HANDSONTABLE_LICENSE_KEY=non-commercial-and-evaluation node "$SCRIPTS/license-doctor.mjs" --json --ht-dir "$HT_DIR"
expect "license: json blocks" "\"blocks\": $FREE_BLOCKS"

if [ "$FAIL" = 0 ]; then echo; echo "All skill script checks passed."; else echo; echo "Some checks failed."; exit 1; fi
