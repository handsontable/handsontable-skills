#!/usr/bin/env bash
# Runs the eval cases in evals/ for one skill with `claude plugin eval`, in two
# arms: with this plugin loaded, and a no-plugin baseline. Prints a per-case
# table (with-arm score, baseline score, delta) and appends it to
# $GITHUB_STEP_SUMMARY when that is set.
#
# Exits non-zero when a case's with-arm score is below the threshold, a run
# fails, or the cost ceiling stops the run. The delta never sets the exit code:
# it is the evidence that the skill beats the bare model, not a gate.
#
# Usage: scripts/run-evals.sh <skill> [extra `claude plugin eval` options]
#   <skill>  handsontable | hyperformula: runs the cases tagged with it.
#            No case with that tag: prints a note and exits 0.
#
# Environment (all optional):
#   LITELLM_API_KEY          Required. Every model call (the runs and the judge) goes
#                            through the Handsontable LiteLLM proxy with this key.
#   LITELLM_BASE_URL         The proxy (default: https://litellm.handsontable.com)
#   HT_EVAL_MODEL            Model under test   (default: claude-sonnet-5-5)
#   HT_EVAL_JUDGE_MODEL      Model for llm graders (default: claude-haiku-5-5)
#   HT_EVAL_THRESHOLD        Minimum with-arm score per case, 0..1 (default: 0.8)
#   HT_EVAL_MAX_COST_USD     Cost ceiling for the whole run (default: 20)
#   HT_EVAL_CONCURRENCY      Agent runs at once, 1-8 (default: 4)
#   HT_EVAL_ABLATION         with-without, or none for the with-skill arm only
#                            (half the cost, no delta; default: with-without)
#   HT_EVAL_OUTPUT           Where to write the JSON result
#                            (default: evals/results/<skill>-<timestamp>.json)
#
# Requires the `claude` CLI and Node.js on PATH.

set -euo pipefail

SKILL="${1:-}"
if [[ -z "$SKILL" ]]; then
    echo "usage: $0 <skill> [extra claude plugin eval options]" >&2
    exit 1
fi
shift

cd "$(dirname "$0")/.."

if [[ ! -f "skills/$SKILL/SKILL.md" ]]; then
    echo "unknown skill: $SKILL (no skills/$SKILL/SKILL.md)" >&2
    exit 1
fi

# A case carries its skill in the `tags` list of its prompt.md frontmatter,
# inline (`tags: [handsontable]`) or as a block list (`- handsontable`).
# (A function, not a heredoc inside $(...): macOS /bin/bash 3.2 misparses that.)
count_cases() {
    node - "$SKILL" <<'NODE'
const fs = require('fs');
const path = require('path');
const skill = process.argv[2];
let count = 0;
for (const dir of fs.existsSync('evals') ? fs.readdirSync('evals') : []) {
  const file = path.join('evals', dir, 'prompt.md');
  if (!fs.existsSync(file)) continue;
  const front = (fs.readFileSync(file, 'utf8').match(/^---\n([\s\S]*?)\n---/) || [])[1] || '';
  const inline = front.match(/^tags:\s*\[([^\]]*)\]/m);
  const block = front.match(/^tags:\s*\n((?:\s+-\s*.+\n?)+)/m);
  const tags = inline ? inline[1].split(',') : block ? block[1].split('\n').map((l) => l.replace(/^\s*-\s*/, '')) : [];
  if (tags.map((t) => t.trim().replace(/^['"]|['"]$/g, '')).includes(skill)) count++;
}
console.log(count);
NODE
}
CASES="$(count_cases)"
if [[ "$CASES" == "0" ]]; then
    echo "No eval cases tagged '$SKILL' in evals/ — nothing to run."
    exit 0
fi

if [[ -z "${LITELLM_API_KEY:-}" ]]; then
    echo "::error::LITELLM_API_KEY is not set. The evals reach Claude only through the LiteLLM proxy: export it locally, or add it as a repository Actions secret." >&2
    exit 1
fi

# Point Claude Code at the proxy. The token takes precedence over a local
# claude.ai login, and no direct Anthropic key is passed on.
BASE_URL="${LITELLM_BASE_URL:-https://litellm.handsontable.com}"
export ANTHROPIC_BASE_URL="${BASE_URL%/}"
export ANTHROPIC_AUTH_TOKEN="$LITELLM_API_KEY"
unset ANTHROPIC_API_KEY

CLAUDE_BIN="$(command -v claude || true)"
if [[ -z "$CLAUDE_BIN" ]]; then
    echo "claude CLI not found on PATH" >&2
    exit 1
fi

MODEL="${HT_EVAL_MODEL:-claude-sonnet-5-5}"
JUDGE_MODEL="${HT_EVAL_JUDGE_MODEL:-claude-haiku-5-5}"
THRESHOLD="${HT_EVAL_THRESHOLD:-0.8}"
MAX_COST="${HT_EVAL_MAX_COST_USD:-20}"
CONCURRENCY="${HT_EVAL_CONCURRENCY:-4}"
ABLATION="${HT_EVAL_ABLATION:-with-without}"
OUTPUT="${HT_EVAL_OUTPUT:-evals/results/$SKILL-$(date -u +%Y%m%dT%H%M%SZ).json}"
mkdir -p "$(dirname "$OUTPUT")"

echo "Claude Code $("$CLAUDE_BIN" --version) · $CASES case(s) tagged '$SKILL' · model $MODEL · judge $JUDGE_MODEL · threshold $THRESHOLD"

set +e
"$CLAUDE_BIN" plugin eval . \
    --tag "$SKILL" \
    --ablation "$ABLATION" \
    --trust-plugin \
    --no-publish \
    --model "$MODEL" \
    --judge-model "$JUDGE_MODEL" \
    --threshold "$THRESHOLD" \
    --max-cost-usd "$MAX_COST" \
    --concurrency "$CONCURRENCY" \
    --json "$OUTPUT" \
    "$@"
STATUS=$?
set -e

if [[ -f "$OUTPUT" ]]; then
    # The table is a report only: a rendering error must not change the exit code.
    node - "$OUTPUT" "$SKILL" "$THRESHOLD" <<'NODE' || echo "::warning::could not render the eval summary from $OUTPUT"
const fs = require('fs');
const [file, skill, threshold] = process.argv.slice(2);
const r = JSON.parse(fs.readFileSync(file, 'utf8'));
const pct = (v) => (typeof v === 'number' ? `${Math.round(v * 100)}%` : '–');
const delta = (v) => (typeof v === 'number' ? `${v >= 0 ? '+' : ''}${Math.round(v * 100)}` : '–');
const lines = [
  `### Evals: ${skill}`,
  '',
  '| Case | With skill | Without | Δ (points) |',
  '| :- | -: | -: | -: |',
  ...r.cases.map((c) => `| ${c.name} | ${pct(c.aggregates.score)} | ${pct(c.aggregates.scoreWithout)} | ${delta(c.aggregates.delta)} |`),
  '',
  `Cases at or above ${pct(Number(threshold))}: ${r.aggregates.casesPassed}/${r.aggregates.casesTotal} · ` +
    `mean Δ ${delta(r.aggregates.meanDelta)} points · cost $${(r.costUsd ?? 0).toFixed(2)}` +
    (r.partial ? ` · **partial run (${r.partialReason})**` : ''),
];
const out = lines.join('\n') + '\n';
process.stdout.write('\n' + out);
if (process.env.GITHUB_STEP_SUMMARY) fs.appendFileSync(process.env.GITHUB_STEP_SUMMARY, out);
NODE
fi

# Don't take a zero exit on trust: the gate passes only on a complete result
# in which every case reached the threshold.
if [[ "$STATUS" == "0" ]]; then
    if [[ ! -f "$OUTPUT" ]]; then
        echo "::error::claude plugin eval exited 0 but wrote no result to $OUTPUT" >&2
        exit 1
    fi
    if ! node -e '
        const r = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
        const a = r.aggregates || {};
        process.exit(!r.partial && a.casesTotal > 0 && a.casesPassed === a.casesTotal ? 0 : 1);
    ' "$OUTPUT"; then
        echo "::error::the eval result in $OUTPUT is partial or has cases below the threshold" >&2
        exit 1
    fi
fi

exit "$STATUS"
