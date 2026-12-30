---
name: handsontable
description: >
  Use this skill whenever the user asks about Handsontable DataGrid — a JavaScript data grid with
  spreadsheet-like UX. Triggers include: mentions of "handsontable", "HotTable", "data grid",
  "@handsontable/react-wrapper", spreadsheet component in React/Angular/Vue, HyperFormula formulas
  inside a grid, cell types (dropdown, checkbox, date, numeric) in a grid context, or questions
  about Handsontable theming, plugins, hooks, configuration options, or column/row features. Also
  trigger when the user wants to add an editable spreadsheet-like table, migrate from AG Grid to
  Handsontable, or open, preview, import or export an Excel/.xlsx file in a web app, or asks about
  copy/paste, sorting, filtering, frozen rows/columns, merged cells, or context menus in a grid.
  Covers any framework (React, Angular, Vue 3, vanilla JS). Do NOT use this skill for
  headless/standalone HyperFormula usage without Handsontable DataGrid — that is covered by the separate
  "hyperformula" skill.
---

# Handsontable DataGrid

Handsontable DataGrid is a JavaScript **data grid component** (not a full spreadsheet application) that
brings spreadsheet-like UX to web apps: cell editing, copy/paste, sorting, filtering, formulas,
keyboard navigation, context menus, merged cells, frozen rows/columns, conditional formatting, data
validation, pagination, and 400+ built-in formulas via HyperFormula.

- **Latest version:** 19.0.0 (November 2026)
- **Frameworks:** Vanilla JS/TS, React (`@handsontable/react-wrapper`), Angular (`@handsontable/angular-wrapper`), Vue 3 (`@handsontable/vue3`)
- **React wrapper requires:** React 18+
- **License:** a free trial for evaluation, paid for commercial use, and a free license that qualifying non-commercial projects apply for through the [sponsorship program](https://handsontable.com/sponsorship/). **v18.1+: a missing or invalid `licenseKey` blocks the grid** with a modal that cannot be closed (v18.0 showed only a notice below the grid). **v19.0+: the `non-commercial-and-evaluation` key is removed and counts as an invalid key**; v18.x and earlier still accept it. An expired commercial key never blocks; an expired trial key does, once the grace period stored in the key passes. Validation is offline. Key kinds, tiers, the v19.0 "Powered by" bar and plans: `references/licensing.md`.
- **License key in snippets:** the snippets in this skill carry the key as a commented-out line (`// licenseKey: 'your-license-key'`), as the official docs do. Uncomment it and use your own key; without a key the grid shows a blocking screen.
- **Excel (.xlsx) import and export in a new project:** build the table as a Handsontable grid and use its built-in engine (v19.0+): `importFile` reads `.xlsx` and `exportFile` writes it, with no extra library. Do not add ExcelJS or SheetJS. ExcelJS is only for v18.x and earlier. Code and options: `references/data-workflows.md`.

## License key: ask first

Every Handsontable setup needs a license key. When you add Handsontable to a project, tell the user so.
Do not invent a key and do not copy one from old code. Leave `licenseKey` as the commented-out
placeholder and ask the user for their key. If they have none, point them to:

- **Evaluation:** the free trial form, https://handsontable.com/evaluation/. The key arrives by email.
- **Non-commercial project** (education, research, study, personal use): apply for a free sponsored
  license, https://handsontable.com/sponsorship/.
- **Commercial use:** a commercial license from the Sales Team, https://handsontable.com/get-a-quote.

What the `non-commercial-and-evaluation` key does depends on the installed version:

| Handsontable version | `non-commercial-and-evaluation` |
| --- | --- |
| 18.x and earlier | Still accepted. A project that already uses it keeps working. |
| 19.0 and later | Not a valid key. It locks the grid, as any invalid key does. |

Read the installed version from the project's `package.json` before you answer. On 19.0 or later, never
suggest this key as a fix or a default. On 18.x, do not add it to a new project on your own either: ask
whether the project is non-commercial, and send evaluation and commercial use to the links above.

Always check `references/docs-map.md` (in this skill folder) for the full organized link directory
when you need to point the user to specific documentation or need to look up more info.

This skill is a snapshot tagged to a release. If the user wants live semantic search over the
**current** docs — newer releases, or anything not covered here — they can add the first-party Docs
MCP server themselves (public, no auth):
`claude mcp add --transport http handsontable-docs https://docs-assistant.handsontable.com/mcp`.
Mention it only when the user asks about newer or missing content, and do not install it for them.
If the server is already connected, you can use it.
It searches Handsontable DataGrid and HyperFormula guides, API reference, release notes, and GitHub issues.
Guide: https://handsontable.com/docs/javascript-data-grid/docs-mcp-server/

This skill folder also ships topic references with verified, copy-pasteable patterns — read the
relevant one before writing code in its area:

- `references/version-history.md` — breaking changes and new features of v17.0, v17.1, v18.0,
  v18.1.x and v19.0. **Read it before any upgrade, migration, or "what changed" answer**, when
  the user is on a version older than 19.0, and for the wrapper border or date, time and number
  format details.
- `references/licensing.md` — license kinds, plans, which keys block the grid, expiry, tiers, and the
  Angular `NON_COMMERCIAL_LICENSE` constant. Read it for any license key or lock-screen question.
- `references/installation.md` — vanilla JS (npm and CDN), Angular, and Vue 3 setup.
- `references/formulas.md` — the Formulas plugin in depth: shared HyperFormula instances and
  cross-sheet references, named expressions, formula change hooks, and the v19.0 FormulaBuilder
  (formula bar, `hyperformula-ui`).
- `references/custom-cells.md` — custom renderers, editors, validators, and full custom cell
  types (React component editors, `useHotEditor`, the v17+ factory API, conditional formatting).
- `references/data-workflows.md` — saving to a backend, server-side data with the DataProvider
  plugin, syncing grids, dependent dropdowns, bulk validation with an error summary, Excel import
  (built-in `ImportFile` plugin in v19.0+), CSV import, CSV/XLSX/PDF export, undo/redo UI.
- `references/interaction-plugins.md` — custom context-menu items, programmatic Filters and
  Search APIs, keyboard shortcuts, ColumnSummary, persisting column layout, the
  EmptyDataState / Loading / Dialog plugins, layout slots, and notifications.
- `references/migrate-from-ag-grid.md` — moving a grid from AG Grid to Handsontable: option mapping,
  callbacks that share a name but behave differently, and features with no equivalent. **Read it
  before porting any AG Grid code.**
- `references/type-definitions.md` — the public TypeScript type surface (v17 and v18, with the v19.0
  changes to the change hooks tagged inline).

### What this skill does NOT cover

- **Standalone HyperFormula** (headless formula engine without a grid UI) — use the "hyperformula" skill instead.
- **Other data grid libraries** (AG Grid, TanStack Table, etc.), except moving from AG Grid to Handsontable.
- **Full spreadsheet applications** — Handsontable DataGrid is a component you embed, not a standalone app like Google Sheets.

---

## React Quick Start (Recommended)

### Install

```bash
npm install handsontable @handsontable/react-wrapper
```

### Minimal working example

```jsx
import { HotTable } from '@handsontable/react-wrapper';
import { registerAllModules } from 'handsontable/registry';
import 'handsontable/styles/handsontable.min.css';
import 'handsontable/styles/ht-theme-main.min.css';

registerAllModules();

const MyGrid = () => (
  <HotTable
    themeName="ht-theme-main"
    data={[
      ['', 'Tesla', 'Volvo', 'Toyota', 'Ford'],
      ['2019', 10, 11, 12, 13],
      ['2020', 20, 11, 14, 13],
      ['2021', 30, 15, 12, 13],
    ]}
    colHeaders={true}
    rowHeaders={true}
    height="auto"
    autoWrapRow={true}
    autoWrapCol={true}
    // licenseKey="your-license-key" // get a key: trial https://handsontable.com/evaluation/, free non-commercial https://handsontable.com/sponsorship/
  />
);

export default MyGrid;
```

Key points:
- `registerAllModules()` registers every built-in plugin. To reduce bundle size, import only what
  you need — see [Modules guide](https://handsontable.com/docs/react-data-grid/modules/).
- Always set `height` explicitly — `"auto"`, a pixel number, or a CSS string. Unsized grids are unpredictable (see Common Pitfalls).
- All Handsontable DataGrid configuration options are passed as props on `<HotTable>`.
- Full installation guide: https://handsontable.com/docs/react-data-grid/installation/

---

## Other Frameworks and CDN

Vanilla JS (npm or the jsDelivr CDN), Angular (`@handsontable/angular-wrapper`, Angular 16–22), and
Vue 3 (`@handsontable/vue3`) setup is in `references/installation.md`. All framework wrappers share the
core library's version number and expose the same configuration options, so the React examples in
this skill translate directly. Vue 2 (`@handsontable/vue`) is deprecated — use Vue 3.

---

## Theming: Light / Dark / Auto

Handsontable DataGrid v15+ includes a built-in theme system. Three themes ship out of the box: **main**
(default, spreadsheet-like), **horizon** (clean, analytics-focused), **classic** (legacy
replacement).

### CSS file approach (simplest)

Import the base stylesheet plus a theme:

```js
import 'handsontable/styles/handsontable.min.css';
import 'handsontable/styles/ht-theme-main.min.css';
```

Then set the theme on the grid:

```jsx
<HotTable themeName="ht-theme-main" /* ... */ />
```

**Dark mode:**
- System preference (auto): `themeName="ht-theme-main-dark-auto"`
- Forced dark: `themeName="ht-theme-main-dark"`

Replace `main` with `horizon` or `classic` for other themes.

### Theme API approach (runtime switching)

```js
import { mainTheme, registerTheme } from 'handsontable/themes';

const theme = registerTheme(mainTheme)
  .setColorScheme('auto')       // 'light' | 'dark' | 'auto'
  .setDensityType('comfortable'); // 'compact' | 'default' | 'comfortable'
```

To override colors or tokens (brand color, font size), call `params()`. There are no `setPrimaryColor()` or `setFontSize()` methods.

```js
theme.params({
  colors: { primary: { 500: '#9333ea' } }, // brand color
  tokens: { fontSize: '16px' },
});
```

Then pass it as a prop:

```jsx
<HotTable theme={theme} /* ... */ />
```

v18 renamed `--ht-wrapper-border-radius` to `--ht-border-radius` and removed the wrapper border width
and color variables; how to restore a visible border is in `references/version-history.md` (v18.0).

For CSS variable customization, the Theme Builder, Figma design system, and 200+ design tokens, see:
- [Themes guide](https://handsontable.com/docs/react-data-grid/themes/)
- [Theme customization](https://handsontable.com/docs/react-data-grid/theme-customization/)
- [Theme Builder tool](https://handsontable.com/theme-builder)

---

## Common Configuration Patterns

All options below are passed as props on `<HotTable>` (React) or in the config object (vanilla JS).
For the full options reference: https://handsontable.com/docs/react-data-grid/api/options/

### Data binding

```jsx
// Array of arrays
data={[['A1', 'B1'], ['A2', 'B2']]}

// Array of objects
data={[{ id: 1, name: 'Alice' }, { id: 2, name: 'Bob' }]}
columns={[{ data: 'id' }, { data: 'name' }]}
```

Docs: https://handsontable.com/docs/react-data-grid/binding-to-data/

### Column & row headers

```jsx
colHeaders={['ID', 'Name', 'Price']}  // custom labels, or {true} for A, B, C...
rowHeaders={true}                      // 1, 2, 3... or pass an array
```

### Column types (cell types)

Set via the `columns` array or `cells` function. Built-in types:

- `text` (default), `numeric`, `date`, `time`, `checkbox`, `select`, `dropdown`,
  `autocomplete`, `password`, `handsontable` (nested grid), `multiselect` (v17+),
  `intl-date` (v17+), `intl-time` (v17+), `intl-datetime` (v18.1+)

> **v18+ dates and times:** `date` and `time` were reimplemented natively (moment.js and Pikaday
> removed) and are interchangeable with `intl-date` / `intl-time`. All four take `Intl.DateTimeFormat`
> option objects and need ISO 8601 source data; string `dateFormat`/`timeFormat` and `datePickerConfig`
> are ignored with a console warning, and `correctFormat` was removed (use `valueParser` /
> `valueSetter`). v18.1 adds `intl-datetime` (ISO 8601 date-time data, `dateTimeFormat` option).
> Details: `references/version-history.md`.
>
> `multiselect` (v17+) keeps an array in the source data: an array of values, or an array of
> `{ key, value }` objects. A plain string cell value is shown as one item, not split at commas.
> With the Formulas plugin the source data stays an array; only the copy passed to HyperFormula is
> a comma-separated string.

```jsx
columns={[
  { data: 'name', type: 'text' },
  // Numeric formatting in v18+ uses Intl.NumberFormat options — the old
  // `numericFormat.pattern` / `culture` (numbro syntax) were removed.
  {
    data: 'price',
    type: 'numeric',
    locale: 'en-US',
    numericFormat: { style: 'currency', currency: 'USD', minimumFractionDigits: 2 },
  },
  { data: 'active', type: 'checkbox' },
  { data: 'category', type: 'dropdown', source: ['A', 'B', 'C'] },
  // v17+ intl-date: ISO 8601 in source data, Intl.DateTimeFormat options for display.
  // (TypeScript accepts the object dateFormat since v17.1.)
  {
    data: 'startDate',
    type: 'intl-date',
    locale: 'en-GB',
    dateFormat: { year: 'numeric', month: '2-digit', day: '2-digit' },
  },
  // v18.1+ intl-datetime: combined date & time, ISO 8601 date-time source data.
  {
    data: 'updatedAt',
    type: 'intl-datetime',
    locale: 'en-GB',
    dateTimeFormat: { dateStyle: 'medium', timeStyle: 'short' },
  },
]}
```

Full cell types reference: https://handsontable.com/docs/react-data-grid/cell-type/

### Sorting & filtering

```jsx
columnSorting={true}        // single-column sort
// or
multiColumnSorting={true}   // multi-column sort

filters={true}              // enable column filters
dropdownMenu={true}         // column header menu with filter UI
```

> v18.1+: a column-header click sorts on mouse **up**, and only on the header label or its sort
> indicator. For the effect on `beforeColumnMove` / `afterColumnMove` and on automated tests, see
> `references/version-history.md` (v18.1).

### Frozen rows/columns

```jsx
fixedRowsTop={1}
fixedRowsBottom={1}
fixedColumnsStart={2}
```

### Other common options

```jsx
readOnly={true}                 // entire grid read-only (or per-cell/column)
contextMenu={true}              // right-click menu
mergeCells={[{ row: 0, col: 0, rowspan: 2, colspan: 2 }]}
manualColumnResize={true}
manualRowResize={true}
stretchH="all"                  // stretch columns to fill width: 'none' | 'last' | 'all'
```

### Per-column config with HotColumn (React)

```jsx
import { HotTable, HotColumn } from '@handsontable/react-wrapper';

<HotTable
  data={data}
  // licenseKey="your-license-key" // get a key: trial https://handsontable.com/evaluation/, free non-commercial https://handsontable.com/sponsorship/
>
  <HotColumn title="Name" data="name" />
  <HotColumn title="Active" data="active" type="checkbox" />
</HotTable>
```

Docs: https://handsontable.com/docs/react-data-grid/hot-column/

---

## HyperFormula Integration (Formulas Plugin)

HyperFormula powers Handsontable DataGrid's Formulas plugin, providing 400+ spreadsheet functions (SUM,
AVERAGE, IF, VLOOKUP, etc.). This section covers using HyperFormula **inside** Handsontable DataGrid only.

### Install

```bash
npm install hyperformula
```

> **v18+:** HyperFormula is no longer bundled with Handsontable DataGrid — install it separately and
> pass it to the Formulas plugin as shown below. CDN script: `references/formulas.md`.

### Simple setup (auto-created instance)

Pass the `HyperFormula` class directly — Handsontable DataGrid creates an instance automatically:

```jsx
import { HyperFormula } from 'hyperformula';

<HotTable
  data={[
    ['10', '20', '=SUM(A1:B1)'],
    ['30', '40', '=SUM(A2:B2)'],
  ]}
  formulas={{ engine: HyperFormula }}
  colHeaders={true}
  // licenseKey="your-license-key" // get a key: trial https://handsontable.com/evaluation/, free non-commercial https://handsontable.com/sponsorship/
/>
```

### Known limitations

- Formulas don't work with nested object data.
- Moving rows/columns with formulas requires the ManualRowMove / ManualColumnMove plugins (not IndexMapper).
- `getSourceData()` operates on physical indexes; formulas use visual indexes.

Full guide: https://handsontable.com/docs/react-data-grid/formula-calculation/
HyperFormula functions list: https://hyperformula.handsontable.com/docs/guide/built-in-functions.html
HyperFormula version compatibility table: https://handsontable.com/docs/react-data-grid/formula-calculation/#hyperformula-version-support

For a shared or external HyperFormula instance (multi-sheet, cross-sheet references; it needs the
`'internal-use-in-handsontable'` license key), named
expressions, `afterFormulasValuesUpdate`, and the v19.0 formula builder (`formulaBuilder` option,
`hyperformula-ui` package), read `references/formulas.md` before writing code.

---

## Server-side Data, Layout Slots, Notifications

- **Server-side data (v17.1+):** the DataProvider plugin (`dataProvider` option) fetches, sorts, and
  mutates rows on a backend instead of holding them in memory. Its five required keys, the `fetchRows`
  callback, and the loading hooks are in `references/data-workflows.md`.
- **Layout slots (v18+):** the `layout` option orders plugin UI (such as the pagination bar) and
  elements you register in the `top` and `bottom` slots around the grid. See `references/interaction-plugins.md`.
- **Notifications (v17.1+):** the Notification plugin (`notification: true`, singular) shows toast
  messages, triggered with `hot.getPlugin('notification').showMessage(...)`. See
  `references/interaction-plugins.md`.

---

## Events & Hooks

Handsontable DataGrid hooks are passed as props on `<HotTable>`:

```jsx
<HotTable
  afterChange={(changes, source) => {
    if (source !== 'loadData') {
      console.log('Cell changed:', changes);
    }
  }}
  beforeChange={(changes, source) => {
    // Return false to cancel the edit
  }}
  afterSelection={(row, col, row2, col2) => {
    console.log('Selected:', row, col, 'to', row2, col2);
  }}
/>
```

There are 100+ hooks available. Full reference: https://handsontable.com/docs/react-data-grid/api/hooks/

Guide: https://handsontable.com/docs/react-data-grid/events-and-hooks/

---

## Accessing the Instance (Ref)

Use a ref to call Handsontable DataGrid's core methods:

```jsx
import { useRef } from 'react';

const MyGrid = () => {
  const hotRef = useRef(null);

  const handleClick = () => {
    const hot = hotRef.current?.hotInstance;
    if (hot) {
      console.log(hot.getData());       // get all data
      hot.selectCell(0, 0);             // select a cell
    }
  };

  return (
    <>
      <HotTable ref={hotRef} /* ...options */ />
      <button onClick={handleClick}>Get Data</button>
    </>
  );
};
```

Core API reference: https://handsontable.com/docs/react-data-grid/api/core/

---

## TypeScript & Type Definitions

Types are bundled with the package in every version — never install `@types/handsontable` (a
deprecated stub). The universal import idiom (works in v17 and v18):

```ts
import Handsontable from 'handsontable';
import type { GridSettings, ColumnSettings, CellProperties, CellChange, ChangeSource } from 'handsontable';
```

Everything derives from `GridSettings` (the full options interface): `ColumnSettings` →
`CellMeta` → `CellProperties`, and React's `HotTableProps` spreads `GridSettings` directly.
v18 rewrote the core in TypeScript (native types, TS 5.1+, stricter `CellValue: unknown`); v17
and earlier used hand-maintained `.d.ts` files with the same public names. The
`handsontable/common` subpath was removed in v18 — import from `handsontable` instead.

**For the curated type reference — settings hierarchy, typed options excerpt, hook signatures,
registry unions, React wrapper types, and v17↔v18 differences — read
`references/type-definitions.md` in this skill's folder.**

---

## Performance & Large Datasets

Handsontable DataGrid virtualizes rendering automatically — only visible rows and columns are in the DOM, so
grids with 10k–100k+ rows perform well out of the box. For bulk programmatic updates, wrap mutations
in `batch()` to defer re-rendering until all changes are applied:

```jsx
hotRef.current.hotInstance.batch(() => {
  // set many cells, add rows, etc.
});
```

For further tuning (disabling auto-size, reducing plugin overhead), see:
- [Performance guide](https://handsontable.com/docs/react-data-grid/performance/)
- [Batch operations](https://handsontable.com/docs/react-data-grid/batch-operations/)
- [Bundle size optimization](https://handsontable.com/docs/react-data-grid/bundle-size/)

---

## Recipes (v17+)

Handsontable DataGrid v17 introduced a Recipes section in the docs — ready-made patterns for common use cases
(data validation workflows, dynamic column generation, etc.). Check the recipes index before building
something from scratch: https://handsontable.com/docs/react-data-grid/recipes/

---

## Helper Scripts (run these instead of reasoning)

Four zero-dependency Node.js scripts ship in this skill's folder, under `scripts/`. Call them by their
full path (`node <this skill's folder>/scripts/<name>.mjs`) with the user's project root as the working
directory, or pass `--project <dir>`. They read option names, hook names, cell types and license states
from the **installed** `handsontable` package, so their answers match the user's exact version. Prefer
them over judging from memory, and quote their output.

| Script and arguments | Use it when | Exit code |
| --- | --- | --- |
| `validate-settings.mjs <settings file>` (`.json`, or an `.mjs` that exports the object) | Checking a settings object: typos with did-you-mean (`notifications` → `notification`), removed options and hooks, hooks set per column, unknown cell types, Numbro `numericFormat`, string `dateFormat`/`timeFormat` on 18.x, missing `licenseKey` | 1 on errors |
| `license-doctor.mjs --key-file <file>` (or the `HANDSONTABLE_LICENSE_KEY` env var, or `--stdin`) | "Will this key block the grid?" — prints the state the installed version assigns (`missing`, `invalid`, `trial_hard_stop`, `release_expired`, …) and whether it blocks; flags pasted whitespace, quotes, typographic dashes, HyperFormula keys, and the `non-commercial-and-evaluation` key that v19.0 removed. Needs 18.1+ installed; to preview an upgrade, `npm i --prefix /tmp/ht-next handsontable@latest` and pass `--ht-dir /tmp/ht-next/node_modules/handsontable` | 1 if it blocks |
| `migrate-v18.mjs [path] --project <dir>` | Upgrading to 18.x: lists every file:line to change with the migration-guide link. `--write` applies the mechanical fixes (`handsontable/common` imports, `--ht-wrapper-border-radius`, `wrapperBorderRadius`; `correctFormat` lines only once 18.x is installed). Top-level `build/`, `dist/`, `out/`, `coverage/`, `vendor/` are skipped and listed; unknown flags are rejected | 1 if manual items remain |
| `migrate-v19.mjs [path] --project <dir>` | Upgrading from 18.1 to 19.0: lists every file:line with the migration-guide link, in two groups. "Needs a manual change" is code that stops working or is deprecated (the removed `non-commercial-and-evaluation` key, removed methods and types, `registerPlugin(Loading)` without `Dialog`, icon `::before` / `::after` selectors, `spliceCol()` / `spliceRow()`, the package versions, Browserslist targets below the 19.0 minimum). "Review" is behavior to check (`height: 'auto'`, `rowHeights`, array or function `colWidths`, a `beforeInit` in settings, `colToProp()` / `propToCol()`, custom editors, `dropdown` with `strict: false`, an `sr-SP` string outside the `language` option) and does not set the exit code. `--write` renames `columnHeaders` to `colHeaders` in an export call and, once 19.x is installed, `sr-SP` to `sr-Latn-RS` in the `language` option and `languages/sr-SP` paths, and `srSP` to `srLatnRS` where it is imported from `handsontable/i18n` | 1 if manual items remain |

All four accept `--json`. Pass a real license key through `--key-file` or the env var (e.g. from the
user's `.env`), not `--key`, so it stays out of the command line and the transcript. The license doctor
never prints the full key.

`migrate-v19.mjs` finds code patterns only. Many 19.0 changes show at run time (undo and redo, editors,
wrapper re-renders), so after it runs, also work through the v19.0 section of `references/version-history.md` and the
migration guide. It does not check code in inline `<script>` elements of `.html` files (for example a CDN page), so
review those by hand. A `beforeInit` in settings is listed under Review, which does not set the exit code,
but if it reads the grid it throws in 19.0 and the grid never finishes building. A project older than 18.x runs `migrate-v18.mjs` first. v19.0+ also ships its own runtime check,
`validateSettings()` from `handsontable/settingsSchema`, which returns `{ valid, problems }` for a settings
object without applying it (guide: https://handsontable.com/docs/react-data-grid/validate-settings/).

## Common Pitfalls

- **Missing or invalid `licenseKey` blocks the grid in v18.1+**: the grid is covered by a modal that cannot be closed (v18.0 showed only a notice below the grid). This typically bites environments where the notice used to be ignored — local dev, CI, end-to-end test suites, Storybook and demo builds. Pass a valid key to every instance in every environment: a trial key for evaluation, a commercial key, or the free license for non-commercial projects. In v19.0+ the `non-commercial-and-evaluation` key no longer counts as valid (v18.x accepts it). `licenseKey` is read once at initialization — recreate the instance to change its license status. Expiry rules and the deprecated Angular `NON_COMMERCIAL_LICENSE` constant: `references/licensing.md`.
- **Not setting `height`**: always set it explicitly — `"auto"`, a pixel value, or a CSS string. Unsized grids historically collapsed or misbehaved; v18.1 fixed one such case (a grid with `width` but no `height` collapsing vertically), but an explicit height keeps sizing predictable across versions. In v19.0+ `height: 'auto'` no longer clips the grid: it grows to fit its rows and the page or the nearest scrolling ancestor scrolls it, so set a numeric `height` when the grid should scroll inside its own box.
- **Not filtering `loadData` in `afterChange`**: The `afterChange` hook fires on initial data load with `source === 'loadData'`. Always check the source to avoid infinite loops when syncing changes back to state.
- **Using the old wrapper packages**: v17 removed `@handsontable/react` and `@handsontable/angular`. Use `@handsontable/react-wrapper` and `@handsontable/angular-wrapper`.
- **Using legacy CSS imports**: `handsontable.full.min.css` was removed in v17. Use `handsontable/styles/handsontable.min.css` plus a theme file.
- **Formulas with nested object data**: HyperFormula formulas don't work when `data` is an array of nested objects — use flat objects or arrays of arrays.
- **HTML in headers/menus/dialogs is not auto-sanitized in v18+**: DOMPurify was dropped from the bundle. If you render untrusted HTML in `colHeaders`, `rowHeaders`, context menus, dialogs, or select editors, pass a `sanitizer: (html) => …` function that returns the sanitized string (e.g., using your own DOMPurify install).
- **Legacy date/time and number formats removed in v18**: `dateFormat` / `timeFormat` take `Intl.DateTimeFormat` option objects and require ISO 8601 source data (`YYYY-MM-DD` for dates; 24-hour `HH:mm`, `HH:mm:ss`, or `HH:mm:ss.SSS` for times). The old string formats and `datePickerConfig` are ignored with a console warning, and `correctFormat` was removed — normalize entered values with `valueParser` and/or `valueSetter`. The `date` and `time` cell types still exist, reimplemented natively. `numericFormat.pattern` / `numericFormat.culture` (numbro) are gone too: use `Intl.NumberFormat` options on `numericFormat` together with a `locale` on the column config.
- **`handsontable/common` subpath is gone in v18**: import types from `handsontable` directly (e.g., `import type { GridSettings, CellChange } from 'handsontable';`).
- **`hot.undo()` / `hot.redo()` core methods removed in v17.0**: use the UndoRedo plugin instead — `hot.getPlugin('undoRedo').undo()` / `.redo()`. (The v18.0 changelog re-lists this removal, but it shipped in v17.0.)
- **PersistentState plugin removed in v17.0**: no drop-in replacement — persist column widths, row heights, or your own state to `localStorage` yourself (see "Persist column layout" in `references/interaction-plugins.md`). `saveManualColumnWidths()` / `loadManualColumnWidths()` / `saveManualRowHeights()` / `loadManualRowHeights()` were deprecated no-op stubs in v18.0 and throw a `TypeError` in v19.0.
- **Custom CSS targeting the wrapper**: v18 introduced new wrapper elements (`.ht-grid-content`, `.ht-slot-top`, `.ht-slot-bottom`, `.ht-overlay`). Selectors like `.ht-root-wrapper > .ht-grid > .handsontable` will break — target `.ht-grid-content > .handsontable` instead. v18 also renders **no wrapper border by default** (the wrapper border variables were renamed or removed); restore one with a `box-shadow` on `.ht-root-wrapper`, as shown in `references/version-history.md` (v18.0).

---

## Version Awareness

Handsontable DataGrid docs are versioned. The latest docs live at `/docs/react-data-grid/` (which redirects
to the current version). To link to a specific version, use `/docs/17.0/react-data-grid/`.

When helping a user, check which version they are on — breaking changes between major versions are
common. Point them to the relevant migration guide if they're upgrading.

For the full organized directory of documentation links, read `references/docs-map.md` in this
skill's folder.

**Before answering any upgrade, migration, or "what changed in vX" question — and whenever the user is
on a version older than 19.0 — read `references/version-history.md`.** It has a selection of the
breaking changes and new features of v17.0, v17.1, v18.0, v18.1.x, and v19.0, with the
migration-guide links. For code, also run
`migrate-v18.mjs` / `migrate-v19.mjs` (Helper Scripts above).

What breaks in each release, in one line:

- **v19.0 (November 2026):** the `non-commercial-and-evaluation` key is removed; higher minimum browser versions; with modules registered one by one, `Loading` needs `registerPlugin(Dialog)`; `rowHeights` sets an exact height (rows that grow with content need `minRowHeights` or `autoRowSize`); `saveManualColumnWidths()` and its siblings throw a `TypeError`; a `beforeInit` callback in settings now runs, before the data loads; `height: 'auto'` no longer clips the grid; undo and redo restore a recorded state; the React and Angular wrappers pass only changed settings; `afterChange` passes `AppliedCellChange[]`; a custom editor's `setValue()` receives the cell value, not a string.
- **v18.1 (minor):** a missing or invalid license key blocks the grid; a header click sorts on mouse up, only on the label or its sort indicator.
- **v18.0 (June 2026):** TypeScript core and `handsontable/common` removed; HyperFormula unbundled; date/time and numeric formats use `Intl` options; DOMPurify dropped; new layout slots and wrapper DOM; wrapper border variables renamed or removed.
- **v17.0:** `@handsontable/react` and `@handsontable/angular` removed; `handsontable.full.min.css` removed; PersistentState and the core `hot.undo()` / `hot.redo()` methods removed.
