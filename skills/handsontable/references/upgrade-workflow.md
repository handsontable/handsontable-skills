# Upgrade Workflow: Run the Codemod, Then Judge Its Report

An upgrade has two layers. `@handsontable/codemod` is the deterministic one: it rewrites what is certain
and reports everything else. You are the second one. The codemod reads one file at a time, has no type
information, and never guesses, so its output is a starting point that you check against the whole
project, finish, and correct where the project shows that a change is wrong.

The per-version change lists for 17.0 to 19.0 are in `references/version-history.md`. For an older step,
the guide at an entry's `guideUrl` is the source.

## 1. Run it

The package is not on npm yet, so run it from the `develop` branch of the Handsontable repository, in the
project root. It needs network access, Node.js 20+, and a project on `handsontable` or `handsontable-pro`
6.x or later.

```bash
CODEMOD='github:handsontable/handsontable#develop&path:/codemod'
REPORT="${TMPDIR:-/tmp}/handsontable-migration.md"   # outside the repository
npx -y pnpm@10 dlx "$CODEMOD" migrate --dry-run --json                 # preview, writes nothing
npx -y pnpm@10 dlx "$CODEMOD" migrate --json --report "$REPORT"        # apply
```

**Before the first run, tell the user what it does.** `npx` fetches pnpm, and pnpm fetches the `codemod/`
directory of `github.com/handsontable/handsontable` with its dependencies and runs it locally (npm cannot
install the package from the repository). The tool itself makes no network request, starts no program but
`git`, reads the project files as text without running them, and writes only the files it migrates and the
report.

**If it cannot be fetched or run** (offline, a blocked registry or GitHub, Node.js below 20), say so, and
migrate by hand from `references/version-history.md` and the migration guide of each step. Never skip it silently, and do
not present a hand migration as the codemod's result.

1. **Start from a clean git tree.** The tool refuses to write when `git status` shows changes (untracked
   files count), so the migration is one diff the user can review and revert. Commit first, and commit
   the first run before a second one (`--aggressive`, `--only`). Use `--allow-dirty` only when the user
   asks for it. Outside a git repository the tool only warns before it writes, so there is no diff to
   review or revert: tell the user.
2. **Dry run** (first command). Nothing is written. Tell the user the `counts` and the
   `from` and `to` versions before you apply anything.
3. **Apply** (second command). Keep the `--report` file outside the git repository, or the next run
   finds a dirty tree; tell the user where it is. It is a Markdown checklist
   of the same entries, and its last section, "Changes with no rule", lists the `notAutomated` changes.
4. **Then:** install packages (the tool edits `package.json` and installs nothing), run the project's
   formatter (the tool does not format, and a rewritten object can print on more lines), then the type
   check and the tests. The JSON document goes to standard output and the tool's notes to standard
   error. If one of them cannot run or does not exist here (no install, no network, no formatter, no test
   script), say
   which, and report the upgrade as not verified by it. Never write "it compiles" or "tests pass" for a
   check you did not run.

| Flag | Use |
| --- | --- |
| `--from <version>` | The version the project is on. Detected from `node_modules/handsontable`, then from `package.json`. Pass it when the tool asks, and on every re-run: the first run raised the range in `package.json`. |
| `--to <version>` | Target version. Defaults to the newest released migration. |
| `--only <ruleId>` | Run one rule; repeatable; a trailing `*` matches a prefix. The console and the report then leave out the changes with no rule; `--json` still lists them. |
| `--list` | List the rules in the range and exit (`--list --json` for a document). |
| `--aggressive` | Also rewrite settings objects found with medium confidence. Use it only after you have read the report of a normal run. |
| `--no-todo` | Leave no `TODO(handsontable-codemod ...)` comments. The report is then the only record. |
| `--include-draft` | Include a migration that is still a draft (the next major). Its rules can change before the release. |
| `--allow-uncovered` | Run on a project older than 6.x. The report then starts with a note that says so. |

Covered migrations: every step from 6.x to 19.0 (6.x to 7.0, 7.x to 8.0, and so on to 18.1 to 19.0),
chained in one run. The version is detected from `handsontable` or `handsontable-pro`. A project older than
6.x stops with exit code 2: no migration guide covers it, so it is upgraded to 6.x by hand first.

Exit codes: `0` done (also when manual steps are left), `1` a file could not be read, parsed or written
(the other files are migrated), `2` a usage error or a refusal. On `1` or `2`, read the `error` field.

## 2. Read the JSON document

| Field | Meaning |
| --- | --- |
| `counts` | `changed`, `manual`, `review`, `warning`, `notes`, `filesChanged`; `marked` counts the `manual` entries that have a marker in the code and `markedReview` the `review` ones. |
| `entries[]` | One per finding: `ruleId`, `severity`, `file`, `line`, `lines` (every line, when one entry stands for several matches), `lineAfter` and `linesAfter` (the same spots in the file the run wrote), `message`, `guideUrl`, `marker`, and sometimes `example` (`{ before, after }`, `before` can be missing) or `suggestions` (`[{ line, code }]`). An entry with `scope: "run"` is a note for the whole run, not a spot: `file` is `null`, `files` lists where it applies, and `counts.notes` counts it, and `counts.review` does not, whatever its `severity`. Read it once, and list it in your summary as a note, not as a spot to review. |
| `notAutomated[]` | Sections of the migration guides in the range that no rule covers: `version`, `guide` (the anchor), `heading` (or `title` when `heading` is `null`), `guideUrl`, `kind`, `reason`, and `partial` (`true` when a rule covers part of the section and this entry is the rest). |
| `skipped[]` | Files the run did not analyze: `file` and `reason`. |
| `changes[]` | Dry run only: `{ file, diff }` for each file. |
| `notes`, `error` | Notes about the run; the refusal or error message, or `null`. |

`line` and `lines` are lines of the file before the run, also in the console and the `--report` file. A
real run adds marker lines and reprints code, so afterwards use `lineAfter`, and check that the code
there is the spot. It is `null` for a note, for an entry with no line, and for a file the run changed too
much to compare. It maps lines, not entries: entries on one line that the run split share the written
line with the most words in common, and a deleted last property maps past its object. So it can point a
few lines off (the next property, the line left behind). In those cases find the spot by its marker or by the code.

## 3. Judge every entry

**`changed`: audit it, do not trust it blindly.** Read the diff of each one and search the project for
what the tool could not see: it does not follow a settings object across files, and it follows a name
one hop inside a file. Keep the change, adjust it, or replace it, and record why. Cases to check:

- `19.0.0/col-widths-null` turns `colWidths: null` into `colWidths: 50`. A `modifyColWidth` callback or a
  `getColWidth()` read in another file got `null` in 18.1 and gets `50` now, so a `width === null`
  branch there stops running. If the project has one for the same grid, the rewrite is wrong for it:
  drop the `50` and test `width == null` in the callback (19.0 passes `undefined`). Where the tool
  could not rewrite, the same rule is a `review` entry: set `50` to keep the 18.1 width, unless such a
  callback or the project shows that the column should size itself.
- A call on `this` in a hook or a menu function (`this.undo()`, `this.alter(...)`) is rewritten like the
  same call on `hot` when the file shows that a grid gets the function, and only reported when it does not.
  Not seen at all: a hook assigned later (`settings.afterChange = function () {...}`), a class method
  passed as a hook (`this.onChange`), `rows.forEach(function () {...}, this)`, a menu exported on its own,
  and `this` in a menu item's `checked` and in `isEmptyRow`, `isEmptyCol`, `getValue`, `valueGetter` and
  `valueSetter`. Search the project for these shapes.
- `18.0.0/correct-format-removed` deletes `correctFormat` (and a sibling rule deletes `datePickerConfig`)
  because the built-in cell types ignore them. A custom validator, editor or renderer in another file
  that reads the option is not seen. If one exists, restore the option or change that code with it.
  To keep correcting what the user types, use `valueParser(value, cellProperties)` (17.0+, converts the
  editor's value to the source value) or `valueSetter(value, row, column, cellMeta)` (16.1+, changes a
  value before it is saved). Write one only when the project shows the correction it relied on;
  otherwise tell the user what changed. A deletion prints the whole object again, so every line comment that trails
  a property of it moves to the line above, also with `--no-todo`. Put an `eslint-disable-line` or other
  same-line comment back on its line.
- `numericFormat.culture` moved to `locale` can leave `numericFormat: {}`. In 18.x an empty object
  formats with the `Intl.NumberFormat` defaults (digit grouping on, three decimals), where 17.1 showed
  every decimal and no grouping. Add `useGrouping: false` and `maximumFractionDigits: 20` to keep the
  17.1 output; the tool names them in a `manual` entry after the move (when the column has no `pattern`)
  and does not write them. A column whose `locale` differs from its `culture` is left for you: keep the
  locale that printed the digits in 17.1, which was the `culture`, unless the user says otherwise.
- A rewrite can make code run that threw before (a message that says the call threw on 17.x, such as
  `18.0.0/core-undo-methods`). The code after that call in the same function never ran: list what it
  does as a thing for the user to test.
- `19.0.0/loading-without-dialog` adds `registerPlugin(Dialog)` before a `registerPlugin(Loading)`
  statement unless it is certain that the same file registers `Dialog` in time. It can add one where
  `Dialog` is registered in another function, further down behind other code, or in another file. That is harmless (a plugin registered
  twice is ignored), so keep it or remove the duplicate. Its `manual` entries are for registrations it
  could not rewrite: search the project, and skip the step only when another file that loads before
  this grid is created registers `Dialog`, calls `registerAllPlugins()` or `registerAllModules()`, or
  imports the full `handsontable` package. When you cannot tell, do the step.
- A type rename to a type of another shape is applied, with one note for the whole run that says what
  changed in the shape. Check the code that builds or reads that type.
- A default import can become unused after a rewrite; the tool keeps it in case it has side effects.
  Remove the imports and constants that your own edits leave unused.
- A grid that another file creates and this file imports (`import { hot } from './grid'`) is not
  followed, so a rule that must know a call is on a grid can stay silent there. Its guide section is
  then missing from `notAutomated` too, because a rule covers it. Check the grid calls of such files
  against the guides of the steps in the range; `--list` names the rules (`8.0.0/move-methods`).
- `16.1.0/dependencies` raises an old wrapper (`@handsontable/react`, `@handsontable/angular`,
  `@handsontable/vue`) to `^16.1.0`, the last line of that package, which 17.0 removed. The React and Vue
  ones accept `handsontable` 19 as a peer; `@handsontable/angular` 16.x peer-requires `^16.0.0`, so npm
  refuses it next to 19. When you port, replace the entry with the successor at the core's range; when
  the port waits for the user, say that the project does not install or run as intended until then.

**`manual`: the code stops working, throws, is removed or is deprecated. Change it.** `example` is
taken from the migration guide: it shows the shape to aim for, never the user's code. `suggestions`
are computed from the value at that spot (rules `18.0.0/numbro-pattern`, `18.0.0/moment-date-format`,
`18.0.0/moment-time-format`, and the wrapper border width rules). They are never written to the file.
Before you paste one, check the `locale` and currency it assumes against the app, and remember that
18.0 date and time cells read ISO 8601 source data, so the data may need converting too, and app code
that parses or formats those values in the old format with its own library is not changed: name it for
the user. A comment
line in a suggestion (`// Set locale: 'de-DE' on the column or the grid.`) is a step for you, not code
to keep. In a number format, `roundingMode: 'halfCeil'` and `signDisplay: 'negative'` are there to
print the digits Numbro printed (a negative tie rounds toward zero, and a value that rounds to zero
shows no minus sign), and `useGrouping` is always set because locales differ on grouping a four-digit
number. Keep the three unless the user wants the `Intl.NumberFormat` defaults. A spot
without a suggestion still needs the manual step. Open `guideUrl` when the message is not enough, and
before you write a replacement type that a message names: check that it fits the value in the code.

**`review`: the behavior changed and the code may already be right.** Decide from the project (a
comment, a test, how the value is used), then either change the code or leave it. Leaving it is a
valid result. Say which one you chose and why.

**`warning`: the tool left something undone.** Three kinds, each named in the `message`:

- A file or block it did not analyze, also listed in `skipped[]` with the `reason`: for example Less,
  Stylus, Sass and PostCSS files, Vue `<style>` blocks in those languages, Svelte, Astro and MDX files,
  HTML pages with inline scripts that use Handsontable, files that are too large or not UTF-8, symbolic
  links. Apply the rules there by hand.
- A file it failed on and left unchanged (`parse-error`, `transform-error`, `read-error`, `write-error`;
  the run exits with 1). Fix the cause and run again, or migrate that file by hand.
- A `package.json` whose `handsontable` range is below `--from`: it was not raised, and the message
  names the `--from` to run on that package.

Templates (the `<template>` of a Vue file, Angular and HTML templates) are read but never rewritten:
their findings are ordinary `manual` and `review` entries without a marker. A Vue `<script>` and a CSS or
SCSS `<style>` block are rewritten and marked like any other file. Not seen at all: `angular.json` style entries and a `cells` function
imported from another file.

**A project several majors behind.** One run chains every step, so the report mixes versions: the
`ruleId` prefix and the `notAutomated` `version` name the step, and `notAutomated` grows long (over 70
entries from 6.2 to 19.0 on a small project). Judge them all as below, and also:

- **Handsontable Pro 6.** `7.0.0/package-rename` renames `handsontable-pro` and `@handsontable-pro/*` to
  `handsontable` and `@handsontable/*` in imports, `require()` and stylesheet imports, and
  `7.0.0/dependencies` does it in `package.json`. It does not read `angular.json`, `tsconfig.json` or a private registry configuration:
  search them for `handsontable-pro`. From 7.0 every grid needs a license key: `7.0.0/license-key-missing`
  is a `manual` entry for section 5.
- **Old wrapper imports** are reported, never rewritten, because their successors have another API:
  `@handsontable/react` (replaced by `@handsontable/react-wrapper` in 15.0), `@handsontable/angular`
  (replaced by `@handsontable/angular-wrapper` for Angular 16+ in 16.0), and the Vue 2 wrapper
  `@handsontable/vue` (deprecated in 16.1, removed in 17.0; `@handsontable/vue3` needs Vue 3, a decision for
  the user). Port each component from its guide, not by renaming the import. `@handsontable/react-wrapper`
  needs React 18 or later and `@handsontable/angular-wrapper` Angular 16 to 22 (their peer ranges). On
  an older framework the port waits for a framework upgrade, which is the user's decision, as Vue 3 is.
- **One migration covers a whole line** (8.x, 15.x, 16.x), so a project already inside it skips that
  step's rules. On 8.0 to 8.2 the old deep import paths still worked (8.3 removed them), so run
  `--from 7.4 --only "8.0.0/deep-import-paths" --dry-run`; with
  `@handsontable/react` on 15.x, `--from 14.6 --only "15.0.0/react-*" --dry-run`; with
  `@handsontable/angular` on 16.x, `--from 15.3 --only "16.0.0/angular-*" --dry-run`.
- **Formulas.** From 9.0 the `formulas` plugin needs a HyperFormula engine: `formulas: true` is a
  `manual` entry. A formula string in the code that HyperFormula writes another way is reported; one
  stored in a server or a database is not seen, so tell the user to check those. The version table of
  the formulas guide gives `hyperformula` `^3.0.0` for Handsontable 15.1 and later.
- **Stylesheets.** 17.0 removed `dist/handsontable.css` and `dist/handsontable.full.css` (and their `.min`
  files). `16.1.0/legacy-stylesheet` reports an import or link of them that it reads. Both fixes its
  message names work: the Classic theme object (`import { classicTheme } from 'handsontable/themes'`,
  then `theme: classicTheme`), or `handsontable/styles/handsontable.min.css` with
  `ht-theme-classic.min.css` and `themeName: 'ht-theme-classic'`. The old stylesheet styled every grid
  of the page, so give each grid the theme, also in files without the import. When no file loads
  Handsontable CSS, it comes from a place the tool does not read (an HTML page outside the project,
  `angular.json` `styles`, a bundler entry): find it, or ask the user.
- **Messages of an early step** name the API of that step. Before you write what one tells you to use,
  check it against the later steps of the range.
- `7.0.0/select-cell-by-prop` writes `selectCell(row, 'prop')`. It runs, but the 19.0 typings declare
  a numeric column, so in TypeScript the type check reports it; tell the user.

## 4. Work through `notAutomated`

These are changes of the guides that leave no pattern the codemod can find. It cannot tell whether they
matter here. You can: mark each entry "applies" or "does not apply", using its `kind`:

- `behavior`: search the project for what the `reason` names (a custom editor, a kept `tr` or `td`
  reference, a React or Angular wrapper, date cells in formulas). One that names a condition and no
  feature (every grid, the theme, the text in a column) applies as a thing for the user to test, not a
  code change.
- `default`: a default changed. It applies when the project uses the feature and does not set the option.
- `compiler`: the type check reports it. When the type check did not run, search for it yourself.
- `deprecation`: it still works in this version. Tell the user; change it when the step is small.
- `not-breaking`: a bug fix or a new option. No search.

`partial: true` means a rule reported part of the section and this entry is the rest, so it can apply
even when the rule found nothing. In 19.0: `19.0.0/undo-false` reports only `undo: false`, while undo
works differently for every grid with the plugin on; `19.0.0/browserslist-targets` reads only a
Browserslist configuration, while the minimum browsers rose for every project. And
`19.0.0/cell-change-listener` reports an `afterChange` or `beforeChangeRender` listener whose own
parameters name `CellChange` (an `addHook()` listener annotated so still compiles in 19.0, and its row can
be `null`). A listener typed through another name, typed in another file, written in plain JavaScript or
bound in a template is not reported: search for those yourself, and import the type with
`import type { AppliedCellChange } from 'handsontable';`.

For the ones that apply, read the guide section at `guideUrl` (when you cannot open it, use
`references/version-history.md`) and make the change or tell the user what to test. Do not paste the whole list
to the user.

## 5. Leave these decisions to the user

The codemod never does them, and neither do you without asking:

- **License key.** It never inserts or changes one. Do not invent a key, and do not leave the removed
  `non-commercial-and-evaluation` key in the code you hand back: 19.0 blocks the grid with it. There, and
  in a grid with no key (`7.0.0/license-key-missing`, `18.1.0/license-key-missing`), put the placeholder
  line `// licenseKey: 'your-license-key',` among the options, say that the grid stays blocked until the
  user sets a key, and explain the options in `references/licensing.md`. Among JSX props the
  placeholder is `/* licenseKey="your-license-key" */`; `{/* ... */}` is a syntax error there. In a Vue
  or Angular template, name the grid in your summary instead. The check is silent for a grid whose
  options the tool cannot read (a spread, a prop, a settings object bound by name in a template), so
  search every grid for `licenseKey` yourself. Leave any other value as it is and name it in your
  summary. Keep a marker the tool wrote for the key.
- **Sanitizer.** It reports grids that pass HTML to a surface that 18.0 stopped sanitizing. The user
  picks the sanitizer.
- **Browser targets.** It reports Browserslist queries below the 19.0 minimums and never edits them.
- **`peerDependencies`, `overrides`, `resolutions`, pnpm catalog entries, CDN URLs.** Reported, not
  edited. Change one yourself only when its `manual` entry names the replacement (a renamed package such
  as `handsontable-pro`, a file a later version removed); ask before you pick a range or a version. When
  a `manual` entry asks for a new package, add it in the range style the project uses and say so.

## 6. Clear the markers

`git grep -n "TODO(handsontable-codemod"` lists what is left. Delete a marker when its step is done or
its review is decided. A rule that deletes an option (`18.0.0/correct-format-removed`,
`18.0.0/date-picker-config-removed`) leaves a marker too: its `changed` entry has `marker: true`, and
neither `counts.marked` nor `counts.markedReview` counts it. So the code can hold more markers than the
two counts add up to. A marker for a spot to review reads like one for
a manual step: the report says which it is. No marker exists for a step in an HTML page, a template or
`package.json`, for notes on the whole run, or for the rules `7.0.0/license-key-missing`, `18.1.0/license-key-missing`,
`18.1.0/synthetic-header-mousedown` and `18.1.0/column-move-hooks`. Those are in the report only, so
work from the `entries` list, not from the markers alone.

## 7. Report to the user

Close with a short summary in this order: what the codemod rewrote and you kept; rewrites you changed
or replaced, each with its reason; manual steps you completed; spots to review and your decision for
each; `notAutomated` changes that apply; what waits for the user's decision (section 5) or for a test
in the browser. Do not call the upgrade done while a `manual` entry is open, with one exception: an entry
that waits for the user's decision (section 5) is reported as pending, and the upgrade as complete except
for it. Keep the marker of a pending entry in the code.
