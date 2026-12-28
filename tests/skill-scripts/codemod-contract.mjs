// Checks that the output of @handsontable/codemod still has the shape the
// handsontable skill describes. Called by codemod-contract.sh with:
//   <skill dir> <run19.json> <run18.json> <list.json> <help.txt> <newest.json> <refusal.json> <report18.md> <pro6.json>
// The runs and the list are pinned to --to 19.0; newest.json is the rule list with no --to.
import { readFileSync } from 'node:fs';
import { join } from 'node:path';

const [skillDir, run19Path, run18Path, listPath, helpPath, newestPath, refusalPath, reportPath, pro6Path] =
  process.argv.slice(2);
const readJson = path => JSON.parse(readFileSync(path, 'utf8'));
const run19 = readJson(run19Path);
const run18 = readJson(run18Path);
const list = readJson(listPath);
const help = readFileSync(helpPath, 'utf8');
const newest = readJson(newestPath);
const refusal = readJson(refusalPath);
const pro6 = readJson(pro6Path);
const report18 = readFileSync(reportPath, 'utf8');

let failed = false;
const check = (name, ok, detail = '') => {
  console.log(`${ok ? 'ok  ' : 'FAIL'}  ${name}${ok || !detail ? '' : `: ${detail}`}`);
  if (!ok) failed = true;
};
const hasKeys = (object, keys) => keys.filter(key => !(key in object));

const SEVERITIES = ['changed', 'manual', 'review', 'warning'];
const ENTRY_KEYS = ['ruleId', 'severity', 'file', 'line', 'lineAfter', 'linesAfter', 'message', 'guideUrl', 'marker'];
const KINDS = ['behavior', 'compiler', 'default', 'deprecation', 'not-breaking'];

for (const [label, run] of [['18.1 to 19.0', run19], ['17.1 to 19.0', run18]]) {
  check(`${label}: schemaVersion is 1`, run.schemaVersion === 1, String(run.schemaVersion));
  check(`${label}: a dry run with no error`, run.mode === 'run' && run.dryRun === true && run.error === null,
    String(run.error));
  check(`${label}: to is 19.0.0`, run.to === '19.0.0', String(run.to));
  const missingTop = hasKeys(run, ['counts', 'entries', 'notAutomated', 'skipped', 'changes', 'notes', 'from']);
  check(`${label}: top-level fields`, missingTop.length === 0, missingTop.join(', '));
  const missingCounts = hasKeys(run.counts ?? {},
    ['changed', 'manual', 'review', 'warning', 'notes', 'marked', 'markedReview', 'filesChanged']);
  check(`${label}: counts fields`, missingCounts.length === 0, missingCounts.join(', '));
  const badEntry = (run.entries ?? []).find(entry =>
    hasKeys(entry, ENTRY_KEYS).length > 0 || !SEVERITIES.includes(entry.severity));
  check(`${label}: every entry has the documented fields and a known severity`, !badEntry,
    JSON.stringify(badEntry));
  for (const severity of ['changed', 'manual']) {
    check(`${label}: has a "${severity}" entry`, run.entries.some(entry => entry.severity === severity));
  }
  const badGap = (run.notAutomated ?? []).find(gap => typeof gap.guideUrl !== 'string'
    || typeof gap.reason !== 'string' || !KINDS.includes(gap.kind) || !('heading' in gap));
  check(`${label}: notAutomated entries carry guideUrl, heading, a known kind and reason`,
    run.notAutomated?.length > 0 && !badGap, JSON.stringify(badGap));
  const badAfter = (run.entries ?? []).find(entry =>
    !(entry.lineAfter === null || Number.isInteger(entry.lineAfter)) || !Array.isArray(entry.linesAfter));
  check(`${label}: lineAfter is a number or null, linesAfter an array`, !badAfter, JSON.stringify(badAfter));
  const change = run.changes?.[0];
  check(`${label}: a dry run lists { file, diff }`,
    Boolean(change && typeof change.file === 'string' && typeof change.diff === 'string'));
}

check('18.1 to 19.0: has a "review" entry', run19.entries.some(entry => entry.severity === 'review'));
const note = run18.entries.find(entry => entry.scope === 'run');
check('17.1 to 19.0: a whole-run note has scope "run", file null and files[]',
  Boolean(note && note.file === null && Array.isArray(note.files)));
check('18.1 to 19.0: every entry carries lines[]', run19.entries.every(entry => Array.isArray(entry.lines)));
check('a refusal prints a document with exitCode 2 and an error',
  refusal.exitCode === 2 && typeof refusal.error === 'string');
check('6 to 19.0: the list starts at the 7.0 migration',
  list.rules.some(rule => rule.version === '7.0.0'));
check('Handsontable Pro 6: the version is detected from handsontable-pro',
  /^6\./.test(String(pro6.from)) && pro6.exitCode === 0);
check('Handsontable Pro 6: 7.0.0/package-rename renames the import',
  pro6.entries.some(entry => entry.ruleId === '7.0.0/package-rename' && entry.severity === 'changed'));
const deleted = run18.entries.find(entry => entry.ruleId === '18.0.0/correct-format-removed');
check('17.1 to 19.0: the entry of a deleted option is "changed" with marker true',
  deleted?.severity === 'changed' && deleted.marker === true, JSON.stringify(deleted));
for (const guide of ['undo-and-redo-restore-a-recorded-state', 'the-minimum-browser-versions-are-higher',
  'a-change-that-waits-for-its-validator-stays-on-its-record']) {
  check(`18.1 to 19.0: the ${guide} section has a partial notAutomated entry`,
    run19.notAutomated.some(gap => gap.guide === guide && gap.partial === true));
}
check('the --report file closes with "Changes with no rule"', /^#+ Changes with no rule/m.test(report18));
const skippedFile = run19.skipped?.[0];
check('18.1 to 19.0: skipped[] lists { file, reason } for the Less file',
  Boolean(skippedFile && typeof skippedFile.file === 'string' && typeof skippedFile.reason === 'string'));
check('18.1 to 19.0: a skipped file is also a "warning" entry',
  run19.entries.some(entry => entry.severity === 'warning'));
const withExample = run19.entries.find(entry => entry.example);
check('18.1 to 19.0: an entry carries example.after', typeof withExample?.example.after === 'string');
const suggestion = run18.entries.find(entry => entry.suggestions)?.suggestions[0];
check('17.1 to 19.0: an entry carries suggestions[{ line, code }]',
  Boolean(suggestion && 'line' in suggestion && typeof suggestion.code === 'string'));

// Every rule id and every flag the skill names must exist in the tool. A rule
// id is written in backticks (`19.0.0/col-widths-null`), which keeps version
// paths in URLs out of the list.
const workflow = readFileSync(join(skillDir, 'references', 'upgrade-workflow.md'), 'utf8');
const skill = readFileSync(join(skillDir, 'SKILL.md'), 'utf8');
const skillText = `${skill}\n${workflow}`;
// SKILL.md names flags of its own helper scripts and CSS variables elsewhere, so only its upgrade section counts.
const upgradeSection = skill.match(/^## Upgrading a Project Between Versions\n[\s\S]*?(?=^## )/m)?.[0] ?? '';
check('SKILL.md has the upgrade section', upgradeSection.length > 0);
const knownRules = new Set(list.rules.map(rule => rule.id));
const quotedRules = [...new Set([...skillText.matchAll(/`(\d+\.\d+\.\d+\/[a-z][a-z0-9-]*)`/g)].map(match => match[1]))];
check('the skill quotes at least one rule id', quotedRules.length > 0);
for (const id of quotedRules) check(`rule ${id} exists`, knownRules.has(id));

const quotedFlags = [...new Set(`${upgradeSection}\n${workflow}`.match(/(?<![\w-])--[a-z][a-z-]+/g) ?? [])];
check('the workflow names at least one flag', quotedFlags.length > 0);
for (const flag of quotedFlags) check(`flag ${flag} exists`, new RegExp(`(?<![\\w-])${flag}(?![\\w-])`).test(help));

if (failed) {
  console.log('\nThe codemod no longer matches what the skill says. Update skills/handsontable/references/upgrade-workflow.md.');
  process.exit(1);
}
if (newest.to !== '19.0.0') {
  const text = `the codemod now migrates up to ${newest.to}. This check is pinned to 19.0: review the skill's`
    + ' version lists and upgrade-workflow.md for the new migration, then move the pin.';
  if (process.env.CODEMOD_CONTRACT_STRICT === '1') {
    console.log(`\nFAIL  ${text}`);
    process.exit(1);
  }
  console.log(`\nNOTE  ${text}`);
}
console.log('\nThe codemod matches the skill.');
