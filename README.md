<div align="center">
  <br><br>
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/handsontable/handsontable/develop/resources/handsontable-logo-black.svg"/>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/handsontable/handsontable/develop/resources/handsontable-logo-white.svg"/>
    <img width="360" alt="Logo of Handsontable DataGrid" src="https://raw.githubusercontent.com/handsontable/handsontable/develop/resources/handsontable-logo-black.svg"/>
  </picture>
  <br><br>
  <h3>Agent skills for Handsontable DataGrid and HyperFormula, for Claude Code, Codex, and other coding agents.</h3>

  <a href="https://handsontable.com">Website</a> &nbsp;&nbsp;—&nbsp;&nbsp; <a href="https://handsontable.com/docs">Documentation</a> &nbsp;&nbsp;—&nbsp;&nbsp; <a href="https://hyperformula.handsontable.com/docs/">HyperFormula docs</a> &nbsp;&nbsp;—&nbsp;&nbsp; <a href="https://forum.handsontable.com/">Community</a>
</div>

# Handsontable Agent Skills

Agent skills for [Handsontable DataGrid](https://handsontable.com) (data grid component) and [HyperFormula](https://hyperformula.handsontable.com) (headless spreadsheet calculation engine) to use in Claude Code, Codex, and other coding agents. These skills give your agent deep knowledge of both products so it can help you build, configure, and debug faster.

## Skills included

| Skill | What it covers |
|-------|---------------|
| **handsontable** | The data grid component — React/Angular/Vue/vanilla JS setup, configuration, theming, cell types, sorting, filtering, formulas (via HyperFormula), hooks, performance, version upgrades, and migration from AG Grid. |
| **hyperformula** | The headless calculation engine — instance creation, CRUD, custom functions, named expressions, error handling, batch operations, and Node.js usage. |

**When to use which:** If you're building a visible grid in a web app, use `handsontable`. If you're evaluating formulas programmatically without a UI (server-side calculations, pricing engines, what-if analysis), use `hyperformula`. Both skills cross-reference each other.

## Installation

### Claude Code — plugin marketplace (recommended)

The plugin installs both skills together. Claude Code loads `handsontable` and `hyperformula` automatically based on what you ask.

**Project scope (recommended for teams).** From your project's root, run these in a terminal:

```bash
claude plugin marketplace add handsontable/handsontable-skills --scope project
claude plugin install handsontable-skills@handsontable-skills --scope project
```

Both commands write to `.claude/settings.json`. Commit that file, so the plugin is declared in your repository, next to your code, for everyone who works on the project.

**User scope.** To make the skills available in every project on your machine, run these as prompts in Claude Code, not as terminal commands:

```
/plugin marketplace add handsontable/handsontable-skills
/plugin install handsontable-skills@handsontable-skills
```

Then restart Claude Code or prompt with `/reload-plugins` slash command.

### Cowork / Claude.ai web — zip upload

Download `handsontable.zip` and/or `hyperformula.zip` from the [latest GitHub release](https://github.com/handsontable/handsontable-skills/releases), then drag the zip into the Cowork chat or upload it via Settings → Features → Skills on Claude.ai.

### Claude Code — manual install from source

Clone the repo somewhere convenient:

```bash
git clone https://github.com/handsontable/handsontable-skills.git
```

Then copy the two skill folders into your Claude Code skills directory. Pick the scope that fits — both assume Claude Code is already set up so `.claude/skills/` exists.

**User-scope** — skills available in every project:

```bash
cp -r handsontable-skills/skills/handsontable ~/.claude/skills/
cp -r handsontable-skills/skills/hyperformula ~/.claude/skills/
```

**Project-scope** — skills available only in one project, and committed with it. From inside that project's root:

```bash
cp -r /path/to/handsontable-skills/skills/handsontable .claude/skills/
cp -r /path/to/handsontable-skills/skills/hyperformula .claude/skills/
```

Keep the cloned repo around to `git pull` updates and re-copy when this skill ships a new release.

### Claude API — programmatic upload

Upload `skills/handsontable/` and `skills/hyperformula/` to the Skills API. Each folder contains the `SKILL.md` and `references/` that the API expects.

### npm — hyperformula skill

The `hyperformula` skill is also published to npm as [`@handsontable/hyperformula-skill`](https://www.npmjs.com/package/@handsontable/hyperformula-skill) for use in any agent toolchain:

```bash
npm install @handsontable/hyperformula-skill
```
See the [package README](skills/hyperformula/README.md) for how to wire it into Claude Code, the Claude API, or any other agent.

### Other coding agents — npx skills installer

The community `skills` CLI can install this repo into agents that support Agent Skills, including Codex. By default it installs into the current project, so you can commit the skills with your code.

Install both skills for Codex and Claude Code, from your project's root:

```bash
npx skills add handsontable/handsontable-skills \
  --agent codex claude-code \
  --skill '*' \
  --copy \
  --yes
```

This writes the skills to `.agents/skills/` (Codex) and `.claude/skills/` (Claude Code), and records the installed commit in `skills-lock.json`. Commit the skill folders and `skills-lock.json`. To find out whether a newer release is out, run `npx skills check`. To install it, run `npx skills update -p`.

Install only the HyperFormula skill:

```bash
npx skills add handsontable/handsontable-skills \
  --agent codex \
  --skill hyperformula \
  --copy \
  --yes
```

Replace `codex` and `claude-code` with other supported agent ids from the skills CLI [agent list](https://github.com/vercel-labs/skills#supported-agents). Add `--global` to install the skills for your user instead of one project.

### Agents without skill support: AGENTS.md snippet

Some agents do not load skills. They read an instruction file from the project instead. Most read `AGENTS.md` (see the [list of agents](https://agents.md/)), and GitHub Copilot also reads `.github/copilot-instructions.md`. To make such an agent ask for a license key instead of inventing one, add this to the `AGENTS.md` at the root of your project:

<!-- Keep this snippet in sync with the "License key: ask first" section in skills/handsontable/SKILL.md. -->

```markdown
## Handsontable license key

Every Handsontable setup needs a license key. Do not invent one and do not copy one from old code.
Leave `licenseKey` as a commented-out placeholder and ask the user for their key. If they have none:

- Free trial for evaluation: https://handsontable.com/evaluation/
- Free sponsored license for a non-commercial project (education, research, study, personal use): https://handsontable.com/sponsorship/
- Commercial license: https://handsontable.com/get-a-quote

The key `non-commercial-and-evaluation` works on Handsontable 18.x and earlier and is not valid from 19.0.
Read the installed version from `package.json`. On 19.0 or later, never suggest this key. On 18.x, ask
whether the project is non-commercial before you add it to a new project.
```

The snippet repeats the rule from the `handsontable` skill. If the skill is installed, you do not need it.

## Troubleshooting and support

### Claude does not seem to use the skills

- **Plugin install:** restart Claude Code or run `/reload-plugins` after installing. Then open `/plugin` and check that `handsontable-skills` is installed.
- **Manual install:** each skill folder must sit directly inside your skills directory, so that `SKILL.md` is at `~/.claude/skills/handsontable/SKILL.md` (user scope) or `.claude/skills/handsontable/SKILL.md` (project scope). The same applies to `hyperformula`.
- **Name the product:** Claude picks a skill based on what you ask, so mention Handsontable or HyperFormula in your prompt.

### Answers look outdated

Each skill is a snapshot of one product release. The version it targets is the `Latest version` line near the top of `skills/handsontable/SKILL.md`, and the `Aligned with HyperFormula` line at the end of `skills/hyperformula/SKILL.md`. If that version is older than the one you use, update the plugin, run `npx skills update -p` for a project install with the `skills` CLI, or `git pull` and copy the skill folders again for a manual install.

For releases newer than the skill, you can add the optional Docs MCP server yourself. See the [Docs MCP server guide](https://handsontable.com/docs/javascript-data-grid/docs-mcp-server/).

### A generated example fails

- Check that your installed Handsontable or HyperFormula version matches the version the skill targets.
- A grid covered by a modal that cannot be closed (Handsontable 18.1 and later) usually means the `licenseKey` is missing or invalid. See "Common Pitfalls" in `skills/handsontable/SKILL.md`.

### Get help

- **Problem with a skill** (wrong example, broken link, skill not loading): [open an issue](https://github.com/handsontable/handsontable-skills/issues) in this repository.
- **Question about the products:** ask on the [community forum](https://forum.handsontable.com/).
- **Anything else:** [support@handsontable.com](mailto:support@handsontable.com).

## Distribution formats

We ship the skills in several forms because different agents and surfaces accept different inputs. Use whichever matches the platform you're installing into.

| Format | Where it lives | Use case |
|---|---|---|
| **Raw skill folder** | `skills/<name>/` (this repo) | Source of truth. Used directly by Claude Code (`.claude/skills/`), the Claude API (folder upload), and as the input to every other format. Edit here when contributing. |
| **`.zip` archive** | [GitHub Releases](https://github.com/handsontable/handsontable-skills/releases) (built from source on tag push) | Drag-and-drop install for Cowork and Claude.ai web. Both platforms require zip and reject other archive formats. |
| **`-rag.md` flat doc** | `dist/` (this repo) | Single concatenated markdown of `SKILL.md` + every reference file. For loading the skill into a RAG / vector store / chatbot context window where directory trees aren't supported. |
| **npm package** | [`@handsontable/hyperformula-skill`](https://www.npmjs.com/package/@handsontable/hyperformula-skill) (published on tag push) | `npm install` the skill into a JS/TS toolchain and copy it into your agent's skills directory. Currently the `hyperformula` skill only; the package version tracks the HyperFormula product version. |

> Earlier versions also shipped a `.skill` (gzipped tar) artifact. That format isn't accepted by Cowork or Claude.ai web and isn't part of Anthropic's documented spec, so it was removed.

## Repository structure

```
.
├── README.md
├── LICENSE.txt
├── .claude-plugin/
│   └── marketplace.json          ← enables /plugin marketplace add
├── skills/                       ← source of truth
│   ├── handsontable/
│   │   ├── SKILL.md
│   │   ├── references/
│   │   └── scripts/              ← helper scripts the agent runs (see below)
│   └── hyperformula/
│       ├── SKILL.md
│       ├── references/
│       ├── package.json          ← npm distribution metadata
│       └── README.md             ← npm package page
├── dist/                         ← generated artifacts (some tracked, some gitignored)
│   ├── handsontable-rag.md       ← tracked
│   ├── hyperformula-rag.md       ← tracked
│   ├── handsontable.zip          ← gitignored, built on demand / by CI
│   └── hyperformula.zip          ← gitignored, built on demand / by CI
├── scripts/
│   ├── build.sh                  ← regenerates dist/*.zip and dist/*-rag.md
│   ├── check-links.sh            ← verifies all skill URLs return 200
│   ├── check-plugin.sh           ← installs the plugin with Claude Code, fails if it won't load
│   ├── plugin-version.sh         ← bumps / checks the plugin version (used by CI)
│   ├── release-if-bumped.sh      ← tags + releases a skill whose version marker moved
│   └── run-evals.sh              ← runs a skill's eval cases with and without the plugin
├── tests/skill-scripts/          ← fixtures, run.sh for the helper scripts, codemod-contract.sh for the upgrade workflow
├── evals/                        ← eval cases for `claude plugin eval` (see "Evals")
└── .github/workflows/
    ├── dist-sync.yml             ← PRs: rebuild dist/*-rag.md + bump the plugin version, commit to the PR branch
    ├── evals.yml                 ← release tags, by hand: eval gate, with-skill vs no-skill scores
    ├── release-on-merge.yml      ← main: tag + release skills whose version marker moved
    ├── ht-skill-release.yml      ← handsontable: build zip on a tag, attach to Release
    ├── hf-skill-release.yml      ← hyperformula: build zip + publish to npm on a tag
    ├── link-check.yml            ← weekly link check
    ├── plugin-check.yml          ← PRs, main, weekly: plugin loads in Claude Code; main: version moved with content
    └── skill-scripts.yml         ← PRs, weekly: helper scripts work against handsontable@latest and 18.1.0; the codemod matches the skill
```

### Helper scripts in the handsontable skill

`skills/handsontable/scripts/` holds two zero-dependency Node.js scripts. They ship inside the skill, and
`SKILL.md` tells the agent to run them rather than reason through the same checks in prose. Each one reads
what it checks against (option names, hooks, cell types, license states) from the `handsontable` package
installed in the user's project, so the answers match that exact version.

| Script | What it does |
| --- | --- |
| `validate-settings.mjs` | Checks a settings object (JSON or an ES module) for unknown options with did-you-mean suggestions, removed options and hooks, misplaced hooks, unknown cell types, and 18.x format changes. |
| `license-doctor.mjs` | Classifies a license key with the installed version's own classifier (18.1+) and says whether it blocks the grid. |

Because the scripts read package internals (`dataMap/metaManager/metaSchema.js`, `core/hooks/constants.js`,
`helpers/mixed.js`), `skill-scripts.yml` runs `tests/skill-scripts/run.sh` weekly against `handsontable@latest`
and opens an issue if a release moves them. Run it locally with `./tests/skill-scripts/run.sh [version]`.

When a release changes license behavior, also update the per-state explanations (`STATE_INFO`) in
`license-doctor.mjs`. Whether a state blocks is read live from the package, but that wording is copied from
the 18.1.2 source and nothing checks it automatically.

### The upgrade workflow and the codemod

The skill holds no migration rules of its own. For an upgrade it tells the agent to run
`@handsontable/codemod` from the [Handsontable repository](https://github.com/handsontable/handsontable/tree/develop/codemod),
and `skills/handsontable/references/upgrade-workflow.md` teaches the agent how to treat the report: audit
the rewrites, finish the manual steps, decide the spots to review, and check the changes no rule covers.

It migrates projects from Handsontable or Handsontable Pro 6.x to the newest release. The package is not on
npm yet, so the skill runs it from the `develop` branch. That branch moves, so
`tests/skill-scripts/codemod-contract.sh` runs the codemod on the fixtures and fails when the JSON fields,
the flags, or a rule id the skill names no longer exist. It runs on PRs and weekly, and a failed weekly run
opens an issue. When the package is published to npm, replace the GitHub command in `upgrade-workflow.md`
and in that script with the npm one, pinned to a version.

## Building artifacts

After editing files in `skills/`, regenerate the dist artifacts:

```bash
./scripts/build.sh
```

This checks all documentation links for 404s, then writes `dist/handsontable.zip`, `dist/hyperformula.zip`, `dist/handsontable-rag.md`, and `dist/hyperformula-rag.md`.

To skip the link check (e.g., offline, or in CI):

```bash
./scripts/build.sh --skip-links
```

To check links independently, or auto-fix redirects:

```bash
./scripts/check-links.sh
./scripts/check-links.sh --fix-redirects
```

After touching `.claude-plugin/` (or adding/removing a skill), confirm Claude Code still loads the plugin. `claude plugin validate` misses some loader errors, so this installs it for real in a throwaway home directory (needs the `claude` CLI and Node.js on PATH; no login required):

```bash
./scripts/check-plugin.sh
```

## Evals

`evals/` holds one case per common support question: React setup, the license key, the license step of a
first setup, the 17 → 18 and 18.1 → 19.0 migrations, a custom cell editor, formulas, the formula bar, server-side data, theming, the
Angular license setup, the 19.0 "Powered by" bar, Next.js, the Filters API, and moving from AG Grid.
`claude plugin eval` runs each case twice, once with this plugin loaded and once with no plugin at all,
and reports both scores and the difference (Δ). Δ shows what the skill adds over the bare model; the
with-skill score is the regression net when you trim or rewrite `SKILL.md`. Some cases pass only with
details that `SKILL.md` leaves to `references/`: the formula bar keys, the DataProvider key names and
`fetchRows` result, why the "Powered by" bar shows, and that 19.0 removes a hook set to `null`. A
broken or unread reference file then fails the gate too.

The `migrate-codemod-report` case tests the upgrade workflow without running anything: its prompt holds a
project after a codemod run and the real `--json` report of that run, and the answer has to replace a
rewrite that is wrong for the project, decide the spots to review, and find the change no rule covers.
The report's line numbers are those of the files before the run. To refresh the case after the codemod
changes, run the codemod on the two files again and paste its output.

Each case is `evals/<case>/prompt.md` (the question, its limits, `tags: [<skill>]`) plus
`graders/*.md`. Graders are `regex` checks on the answer, one short `llm` rubric, and a
`tool_used: Skill` check that only reports whether the skill fired (it is not scored). Check every
literal a grader asserts against the product source or docs, as for skill content. The judge answers
PASS or FAIL in one word, with no reasoning, so it misreads long rubrics: put each item a regex can
check into a regex grader (anchored to code, so prose does not match it), keep the rubric to two or
three items, and say that extra advice is not graded.

Every model call goes through the Handsontable LiteLLM proxy (`https://litellm.handsontable.com`), never
straight to Anthropic. Run them locally with your LiteLLM key in `LITELLM_API_KEY` (needs the `claude` CLI
and Node.js; no claude.ai login needed):

```bash
./scripts/run-evals.sh handsontable                     # every case tagged handsontable
./scripts/run-evals.sh handsontable --case react-setup  # one case
HT_EVAL_ABLATION=none ./scripts/run-evals.sh handsontable  # with-skill arm only, half the cost
```

The script pins the model under test and the judge model, and fails when a case's with-skill score is
below 0.8. `HT_EVAL_*` variables override the defaults (see the script header). A full handsontable run
is 17 cases × 3 runs × 2 arms, about 102 agent runs. Results and an HTML report go to `evals/results/`
(gitignored).

Both release workflows call `evals.yml` before they publish, so a tag whose skill falls below the
threshold on any case gets no GitHub Release (and, for hyperformula, no npm publish).
`release-if-bumped.sh` does not dispatch such a tag again on later merges, nor a tag whose release run
never started (`startup_failure`) or is still running. A release run that failed in a step after the
gate passed is dispatched again on the next merge, and that run pays for the whole suite again. To
recover from a gate failure:

- **A flake** (the job summary and the report show a judge or grader misreading a correct answer):
  re-run the release workflow by hand on the tag. If the grader is at fault, fix the case on main too.
- **An infrastructure failure** (missing secret, API error, the cost ceiling): fix the cause, then re-run
  the release workflow by hand on the tag.
- **A real regression:** fix the skill on main, delete the tag (`git push origin --delete <skill>/v<version>`),
  and run `release-on-merge.yml` by hand (or merge the next PR): it tags main again and releases the fix.

The gate needs the `LITELLM_API_KEY` repository secret. You can also run `evals.yml` by hand on any
branch to check a change before merging.

## How to publish a new version of the skills

Each skill is versioned and released independently. The flow is the same for both skills; only `hyperformula` additionally publishes to npm.

### The Claude Code plugin version

The marketplace plugin has its own version, in `.claude-plugin/plugin.json`, separate from the skill tags. Claude Code only gives users a new copy of the plugin when that version changes, so it has to move with every change to `skills/` or `.claude-plugin/`. Dist sync takes care of the patch bump: on each such PR it raises the patch when the PR's version isn't already higher than `main`'s. Bump minor or major yourself if you want to; the workflow leaves a higher version alone. Never lower it.

When two PRs are open at once, each one bumps from the same `main`, so after one merges the other usually conflicts on the `"version"` line. To resolve it, merge `main` into the branch (or use GitHub's conflict editor) and keep `main`'s value; that push makes Dist sync raise it past `main`'s again. For an automated skill-update PR, re-running the update does the same, since it rebuilds the branch from `main`. If two PRs instead land the same version without a conflict, Plugin Check fails on `main` and opens an issue; fix it with a PR that bumps the version.

### How a skill update comes together

A skill is updated once per product release, after the release is fully published: the GitHub release notes, the docs for the new version (including the migration guide, when there is one), and the release blog post. Those are the sources an update is written from, so a draft started before they all exist has to be redone once they land.

The first draft comes from an automated pipeline that reads those sources together with the Handsontable DataGrid docs knowledge base and opens a draft pull request here. A maintainer then reviews every claim against the published docs, cross-checks hook, option, and method names against the API of the exact version being targeted, fixes what the draft got wrong, and merges. Merging is the release: CI keeps `dist/` in step on the PR and tags the merge commit (see below). A tag such as `handsontable/v18.1.0` therefore describes 18.1.0 and nothing newer.

### Versioning convention

A skill's version matches the underlying product version, so the tag `hyperformula/v3.3.0` is the skill that targets HyperFormula 3.3.0 and `handsontable/v17.0.0` targets Handsontable DataGrid 17.0.0. Both skills live in one repo (rather than two) because they cross-reference each other constantly — a change in one almost always wants a paired check in the other, and a monorepo keeps that atomic.

Tag formats:

```bash
# Skill matches a Handsontable DataGrid / HyperFormula product release
handsontable/v17.0.0
hyperformula/v3.3.0

# Skill-only fix (typo, broken link, no product change) — same product version + suffix
handsontable/v17.0.0+skill.1
hyperformula/v3.3.0+skill.1
```

### Release steps (both skills)

1. **Edit the skill** under `skills/<name>/` in a PR, including its version marker: `- **Latest version:** X.Y.Z` in `skills/handsontable/SKILL.md`, or `Aligned with HyperFormula X.Y.Z` at the end of `skills/hyperformula/SKILL.md`. For `hyperformula` you do **not** bump `skills/hyperformula/package.json` by hand — CI sets the npm version from the tag (keep the committed value at the current product version as a sane default).
2. **`dist/` takes care of itself.** [`dist-sync.yml`](.github/workflows/dist-sync.yml) rebuilds `dist/*-rag.md` on every PR that touches a skill and commits it to the PR branch when it changed (the `.zip` files are gitignored and built by the release). On a PR from a fork it cannot push, so the check fails and asks you to run `./scripts/build.sh --skip-links` and commit `dist/*-rag.md` yourself. The docs assistant's knowledge base ingests the committed `dist/*-rag.md` from `main`, so a stale file means stale answers.
3. **Merge.** [`release-on-merge.yml`](.github/workflows/release-on-merge.yml) runs [`scripts/release-if-bumped.sh`](scripts/release-if-bumped.sh): when a skill's version marker is newer than its newest `<name>/vX.Y.Z` tag, it tags the merge commit and dispatches that skill's release workflow on the tag. A merge that does not move a marker releases nothing. If a dispatch or a release run fails, re-run the workflow: a tag that has no GitHub Release yet is dispatched again. Preview what it would do with `./scripts/release-if-bumped.sh --dry-run`.
4. **Skill-only fixes are tagged by hand** (typo, broken link, no product change — the marker does not move):

   ```bash
   git tag hyperformula/v3.3.0+skill.1 && git push origin hyperformula/v3.3.0+skill.1
   ```

   A product-version tag can still be pushed by hand too (`git tag handsontable/v17.0.0 && git push origin handsontable/v17.0.0`); the tag push starts the release exactly as before, and the merge workflow then sees the tag exists and does nothing.

### What happens automatically on each tag

Each skill has its own workflow, so the two release fully independently — tagging one never touches the other. A workflow runs on a tag push, or when `release-on-merge.yml` dispatches it on a tag (a tag pushed with the workflow token does not trigger the push event); run by hand on anything but a `<name>/v*` tag, it refuses. A manual run on a tag only works for tags created after the dispatch trigger was added (October 2026), because a dispatch uses the workflow file as it is at the tag; re-push an older tag to re-release it.

- **`handsontable/v*`** → [`.github/workflows/ht-skill-release.yml`](.github/workflows/ht-skill-release.yml):
  1. Runs the eval gate ([Evals](#evals)); a case below the threshold stops the release here.
  2. Runs `./scripts/build.sh --skip-links` to build `dist/handsontable.zip` and `dist/handsontable-rag.md`.
  3. Creates a GitHub Release named after the tag (with auto-generated notes) and attaches both files.

- **`hyperformula/v*`** → [`.github/workflows/hf-skill-release.yml`](.github/workflows/hf-skill-release.yml):
  1. Runs the eval gate, same as above (no hyperformula cases yet, so it passes with a note).
  2. Builds `dist/hyperformula.zip` and `dist/hyperformula-rag.md` and attaches them to a GitHub Release, same as above.
  3. **Additionally publishes [`@handsontable/hyperformula-skill`](https://www.npmjs.com/package/@handsontable/hyperformula-skill) to npm** with provenance, authenticated via trusted publishing (OIDC — no stored token). The npm version is derived from the tag (`hyperformula/v3.3.0` → `3.3.0`). A skill-only re-tag (`hyperformula/v3.3.0+skill.1`) publishes a prerelease (`3.3.0-skill.1`) under the `skill-fix` dist-tag instead, because npm strips semver build metadata and would otherwise collide with the already-published `3.3.0`; these never overwrite `latest`. Install them explicitly with `npm install @handsontable/hyperformula-skill@skill-fix`.

`handsontable` is not published to npm — only the `hyperformula` folder carries a `package.json`.

### One-time npm setup (hyperformula)

The npm publish uses [trusted publishing](https://docs.npmjs.com/trusted-publishers/) (OIDC) — there is no `NPM_TOKEN` secret and nothing to rotate. npm exchanges the workflow's GitHub Actions OIDC token for a short-lived publish token at publish time.

This is configured once, on npm rather than in this repo. On the [package access page](https://www.npmjs.com/package/@handsontable/hyperformula-skill/access), a package admin or `@handsontable` org owner adds a GitHub Actions trusted publisher with:

| Field | Value |
|---|---|
| Organization or user | `handsontable` |
| Repository | `handsontable-skills` |
| Workflow filename | `hf-skill-release.yml` |
| Environment | *(leave blank)* |

The workflow filename is case-sensitive and must include the extension. Renaming `hf-skill-release.yml` breaks publishing until the trusted publisher is updated to match.

Two requirements the workflow satisfies on purpose, worth knowing before editing it:

- Trusted publishing needs npm >= 11.5.1, so the workflow upgrades npm — the Node 22 image still bundles npm 10.x.
- `actions/setup-node` writes an `_authToken` line into `~/.npmrc` whenever `registry-url` is set. Under OIDC that line is empty, which makes npm skip the token exchange and fail with a misleading `ENEEDAUTH`/`E404`, so the workflow deletes it before publishing ([setup-node#1551](https://github.com/actions/setup-node/issues/1551)).

## Resources

- [Handsontable docs](https://handsontable.com/docs/)
- [HyperFormula docs](https://hyperformula.handsontable.com/)
- [Handsontable DataGrid GitHub](https://github.com/handsontable/handsontable)
- [HyperFormula GitHub](https://github.com/handsontable/hyperformula)
- [Community forum](https://forum.handsontable.com/)

## License

These skills are provided under the MIT License. See [LICENSE.txt](LICENSE.txt) for details.

Handsontable and HyperFormula themselves are separately licensed products. A commercial Handsontable license includes HyperFormula when used inside the grid. HyperFormula can also be purchased separately for standalone/headless use.

| | Handsontable | HyperFormula |
|---|---|---|
| **Non-commercial** | Free license for qualifying projects, applied for through sales (v18.x also accepts `licenseKey: 'non-commercial-and-evaluation'`, v19.0 does not) | No free license from 4.0.0 (3.x and earlier: GPLv3, `licenseKey: 'gpl-v3'`) |
| **Commercial** | Paid, per developer/year *includes HyperFormula* | Paid, per user/year |
| **Pricing** | [handsontable.com/pricing](https://handsontable.com/pricing) | [sales@handsontable.com](mailto:sales@handsontable.com) |
| **License details** | [License key docs](https://handsontable.com/docs/react-data-grid/license-key/) | [Licensing guide](https://handsontable.com/docs/hyperformula/guide/licensing.html) |

## Contributing

We welcome contributions to improve these skills. A few things to know about how they're designed:

**Design philosophy.** These skills are intentionally conceptual rather than exhaustive. They teach Claude how to think about each product — when to use what, common patterns, pitfalls to avoid — rather than trying to replicate the full documentation. The goal is for the skills to remain useful across product versions with minimal updates.

**Progressive disclosure via `references/`.** Each skill keeps `SKILL.md` short (under ~550 lines) as the always-loaded entry point, and pushes detail into `references/*.md` files that Claude reads on demand. The `handsontable` skill has nine topic references (version-history, licensing, installation, formulas, custom-cells, data-workflows, interaction-plugins, migrate-from-ag-grid, type-definitions) plus the `docs-map.md` link directory; the `hyperformula` skill is split into seven topic-specific reference files (api-quickref, configuration, custom-functions, error-handling, general-pitfalls, getting-started, vue3) plus the docs map. Both patterns are valid — split when one file grows past readability.

**Why this works.** Claude reads `SKILL.md` on every invocation, so it always has the conceptual foundation. For specifics, it follows links from the docs-map (or the topic-specific references) to the live docs. This approach means a new product version typically only requires updating version numbers and adding new entries — not rewriting the skill.

**Standards we followed when creating these skills:**

- Keep SKILL.md under ~550 lines; use reference files for overflow.
- Lead with working code examples that can be copy-pasted.
- Include a "Common Pitfalls" section based on real issues users hit.
- Include a "What this skill does NOT cover" section to help Claude route to the right skill.
- Add "Last verified" dates to docs-map files so staleness is visible.
- Make skill descriptions slightly "pushy" — Claude tends to under-trigger skills, so descriptions should be generous with trigger phrases.
- Cross-reference related skills by name so Claude can point users to the right one.

If you're adding a new skill or updating an existing one, follow these patterns and submit a PR.
