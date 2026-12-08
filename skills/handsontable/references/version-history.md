# Version History (v17.0 – v19.0)

Breaking changes, behavior changes, and new features for each Handsontable DataGrid release, newest
first. The latest version is 19.0.0 (November 2026). The lists are a selection: for anything not on
them, read the migration guide where one is linked. Docs for one version live under
`/docs/<version>/react-data-grid/` (for example `/docs/17.0/react-data-grid/`).

For code changes, also run the codemods described under Helper Scripts in `SKILL.md`:
`migrate-v18.mjs` for an upgrade to 18.x, then `migrate-v19.mjs` for 18.1 to 19.0.

## v19.0 Breaking Changes (November 2026)

A major release with a long migration guide. The first group stops a grid from working, so check it
before you upgrade.

**Blocks or breaks on upgrade:**

- **The `non-commercial-and-evaluation` key is removed.** It, and its second form `ht68e-1f2b7-47158-70b05-0842f`, read as invalid, so a lock screen covers the grid (v18.1 and older still accept both). Get a trial key, the free license for non-commercial projects, or a commercial key before upgrading. The Angular `NON_COMMERCIAL_LICENSE` constant still compiles but holds the removed key; it is deprecated and 20.0 removes it. See `references/licensing.md`.
- **Higher minimum browser versions:** Chrome and Edge 130, Firefox 132, Safari 18.2 on macOS and iOS (18.1 ran on Chrome 110, Firefox 110, Safari 14.1). Apps that must support older browsers stay on 18.1.
- **Entitlement license keys are checked more strictly.** Pass the whole key exactly as issued: the text and the bracketed block, with nothing after the block. Spaces and line breaks inside it are ignored.
- **Removed deprecated APIs:** `saveManualColumnWidths()`, `loadManualColumnWidths()`, `saveManualRowHeights()`, `loadManualRowHeights()` and `Handsontable.helper.sanitize()` now throw `TypeError: ... is not a function`; the `columnHeaders` export option is ignored with a console warning (use `colHeaders`); the `Settings` type of `handsontable/plugins/exportFile` is now `ExportFileSettings`, and `DataProviderOptions` of `handsontable/plugins/dataProvider` is now `DataProviderFetchOptions`.
- **`Loading` needs `Dialog`.** With modules registered one by one, `new Handsontable()` throws unless `registerPlugin(Dialog)` sits next to `registerPlugin(Loading)`. The full `handsontable` package and `registerAllModules()` register both.
- **A `beforeInit` callback in the settings object now runs** (in 18.1 it never ran). The data is not loaded yet, so `countRows()` and `getData()` throw there. Move code that reads the grid to `afterInit`.

**Behaves differently in every grid:**

- **`height: 'auto'` no longer clips the grid.** The grid grows to fit its rows, the page or the nearest scrolling ancestor scrolls it, and off-screen rows stay virtualized. To keep an inner vertical scrollbar, set a numeric `height`, or place the grid in a parent with a fixed height and `overflow: auto`.
- **`rowHeights` sets an exact row height** (it was a minimum). A row can be shorter than the default, and content that doesn't fit is clipped. To keep rows that grow with their content, rename the option to `minRowHeights` (no longer an alias of `rowHeights`) or enable `autoRowSize`.
- **Array and function `colWidths`, `rowHeights` and `minRowHeights` use the physical index** (they used the visual one), so a size follows its column or row through a move, sort or filter. List sizes in data order and remove code that re-synced them.
- **Undo and redo restore a recorded state** instead of running a reverse action. With `undo: false` nothing is recorded, so the plugin's `undo()` and `redo()` do nothing. Call `hot.getPlugin('undoRedo').clear()` after setup calls that should not be undoable.
- **Confirming an editor without typing writes nothing**, and neither `beforeChange` nor `afterChange` fires. To detect an opened editor, use `afterBeginEditing`.
- **The React and Angular wrappers pass only the settings that changed** to `updateSettings()`, so a re-render no longer resets a sort, a filter or the page. Reset state through the plugin, e.g. `hot.getPlugin('columnSorting').clearSort()`.
- **A hook set to `null` is removed.** `updateSettings()` with a hook set to `null`, or a wrapper hook prop set to `null` / `undefined` or no longer passed (`afterChange={isTracking ? logChange : null}`), stops the callback. In 18.1 it kept running.
- **`editor: false` is honored by typed and checkbox columns.** A column `type` no longer re-enables editing, and a `checkbox` cell renders disabled. To keep such a column editable, set `editor: true` on it, at the same configuration level as its `type`.
- **List cell types:** `autocomplete`, `dropdown` and `handsontable` cells default `textEllipsis` to `true` (one line, set `false` to wrap), auto-sized columns of these types grow by the width of the arrow, and the editor lists of these types and of `multiselect` are positioned against the viewport, no longer clipped by the grid.
- **An auto-sized column is no longer capped at the width of the grid.** Cap it in the `modifyColWidth` hook or set a column `width`.

**Changed APIs:**

- **`colToProp()` and `propToCol()` return `null`** for a column that does not exist (they returned the argument). Check the result before using it as an index; for `propToCol()` use `Number.isInteger()`.
- **`afterChange` and `beforeChangeRender` pass `AppliedCellChange[]`.** The row of a change is `null` when the change waited for its validator and a filter or `trimRows` took the record out of the visual space meanwhile. Inside the hook, `hot.getPhysicalRowOfChange(change)` returns the physical row it was written to. In TypeScript, typed settings with a `CellChange[]` annotation on these hooks no longer compile; annotate with `AppliedCellChange`.
- **`loadData()` drops a change that still waits for its validator** (the built-in `numeric` and `date` validators included). Call `loadData()` from `afterChange`, or use `updateData()`, which keeps the change.
- **A custom editor's `setValue()` receives the cell value** (a number, an object, `null`), not a string. This reaches editors that extend `BaseEditor`, `editorFactory` editors, React `useHotEditor` / `EditorComponent` and Angular `HotCellEditorComponent`. Convert to a string yourself.
- **A `dropdown` column with `strict: false` validates strictly on every path.** To accept values outside the list, use an `autocomplete` column with `strict: false`.
- **`getCopyableData()` returns a string.** Read the stored value with `getDataAtCell()`.
- **Icons are `<i class="ht-icon ht-icon-<name>">` elements**, not `::before` / `::after` pseudo-elements. Target `.ht-icon-<name>` in CSS and tests, or override the `--ht-icon-<name>` variable.
- **`dataProvider`:** `updateSettings()` no longer empties or refetches a server-backed grid. Reload with `hot.getPlugin('dataProvider').fetchData()`.
- **TypeScript:** more options and the `filters` object are type-checked, the Vue 3 wrapper type-checks its props, and React `HotColumn` no longer types hook props (pass hooks to `HotTable`).
- **Wrappers** peer-require `handsontable@^19.0.0`; React 18+ and Angular 16–22 are unchanged.

**Deprecated, removed in 20.0:** `spliceCol()` and `spliceRow()` (use `populateFromArray()` or `alter()`), writing past the last column of an object data source, the `sr-SP` language code (use `sr-Latn-RS`), the Formulas plugin's `registerShortcuts()` and `unregisterShortcuts()` (no-ops since 19.0; remove the calls, nothing replaces them), four `MergedCellsCollection` methods, `getStartMostColumnIndex()`, `getEndMostColumnIndex()`, `getTopMostRowIndex()` and `getBottomMostRowIndex()` (remove the calls; there is no replacement), the `iconsMap` theme helper (use `iconStyles()`), and the Angular `NON_COMMERCIAL_LICENSE` constant.

**New in 19.0** (no migration needed): a built-in XLSX engine and the `ImportFile` plugin (see `references/data-workflows.md`), the `FormulaBuilder` plugin (see `references/formulas.md`), `SheetsBar`, `ViewState` and `AsyncValues` plugins, row selection checkboxes (`rowSelection`), row ids (`rowId`), `fixedColumnsEnd`, `autoLink`, `maxLength`, `emptyValue`, `renderMode`, and `validateSettings()` from `handsontable/settingsSchema`. Guides are listed in `references/docs-map.md`.

This list is a selection. For anything not on it, read the migration guide: https://handsontable.com/docs/react-data-grid/migration-from-18.1-to-19.0/

## v18.1.x changes (latest patch: 18.1.3, November 2026)

A minor release: **no public API removals** (only leftover Pikaday styles were deleted), one
behavior change that can block an unconfigured grid, and a large performance batch.

- **License enforcement:** a missing or invalid `licenseKey` now **blocks the grid** with a modal
  that cannot be closed (18.0 only showed a notice below the grid). An expired commercial key or
  lapsed subscription never blocks (notice + console error only), but an expired **trial** blocks
  once the key's grace period passes. Entitlement license keys are supported. 18.1 also detects
  expired keys again — 18.0's detection silently never ran, so expired-key notices reappear after
  upgrading. See `references/licensing.md`.
- **New `intl-datetime` cell type:** combined date-and-time values — ISO 8601 source data,
  `dateTimeFormat` (`Intl.DateTimeFormat` options object), native date-time picker, and sorting /
  filtering / Excel-export support. See "Dates, times and numbers in detail" under v18.0 below.
- **New selection interactions:** the `selectionHandles` option shows draggable handles at each
  edge midpoint of a selected range for resizing the selection, and the `moveCells` option moves a
  cell selection to a new location by dragging its border. New hooks that ship with them:
  `afterOnSelectionEdgeMouseDown`, `afterOnSelectionHandleMouseDown`, `beforeMoveCells`,
  `afterMoveCells`.
- **NestedRows gained a public collapse/expand API and two bugfixes:** `collapseAll()`,
  `expandAll()`, `collapseParent(row)`, `expandParent(row)`, `toggleParent(row)`,
  `getCollapsedParents()`, `isParentCollapsed(row)`, `isParent(row)`, `getRowLevel(row)`,
  `getRowParent(row)`, `countChildren(row)`, `expandToRow(row)`, `expandToLevel(level)`. These
  methods take visual row indexes, except `getCollapsedParents()` / `expandToRow()`, which use
  physical (a collapsed row has no visual index); the
  `beforeRowCollapse` / `afterRowCollapse` / `beforeRowExpand` / `afterRowExpand` hooks also carry
  physical row indexes. Two behavior fixes ship alongside: (1) `updateSettings()` no longer discards
  collapsed-row state — it now survives, without re-firing the collapse/expand hooks for the
  replay; (2) looking up the index/parent/level of a row object held from before a `loadData()`,
  `updateData()`, `addChild()`, or a row move no longer throws — it returns `null` instead.
- **Column-header click sorts on mouse up**, and only on the header label / sort indicator;
  `beforeColumnMove` / `afterColumnMove` no longer fire on a plain header click (they previously
  fired even though no column moved). See "Header-click sorting in detail" below.
- **Single-pass rendering:** the grid now predicts scrollbar presence from cached row heights and
  column widths instead of rendering, measuring, and re-rendering. MergeCells opts out
  automatically. If custom code changes a cell's box after measurement (symptoms: a spurious or
  missing scrollbar, or a viewport short by a row/column), return `false` from the new
  `modifySinglePassLayout` hook to restore the previous measure-then-render path for that
  instance — it is read on every layout pass, so it works through `updateSettings()` too.
- **Performance batch across large datasets:** faster sorting, filtering, hiding, scrolling,
  bulk alterations, and initial render; cell metadata for scrolled-away rows is released
  (memory), and bulk operations no longer permanently cache settings for every visited cell.
  New `getCellMetaTransient()` method reads effective cell configuration without caching it.
- **Shadow DOM / Salesforce Lightning fixes:** inside Shadow DOM and sandboxed hosts, the cell
  editor no longer closes when clicked, copy/paste works, focus is released when it leaves the
  grid, outside clicks clear the selection, and internal z-index values no longer paint above the
  host page UI.
- **`preserveNumericLiteral`** option (numeric cells): keeps the exact typed value — trailing
  decimal zeros and large-number precision survive the editor.
- **Security hardening:** pasted HTML can no longer run scripts, and the `sanitizer` option is now
  applied to surfaces that previously skipped it (a sanitizer that branches on its `source`
  argument sees new values; the new `SanitizerContext` type lists them). The `loading` plugin's
  `title` / `description` options now render as **text** — use `icon` for markup.
- **Touch:** on devices reporting both touch and mouse (e.g. iPad), a double-tap opens the cell
  editor; a single tap on a selected cell no longer opens it as in 18.0. Persian RTL support added.

Migration guide: https://handsontable.com/docs/react-data-grid/migration-from-18.0-to-18.1/
Release blog post: https://handsontable.com/blog/handsontable-18.1.0-shadow-dom-support-for-salesforce-and-web-components-a-faster-grid-and-a-new-demo-playground

**18.1.2 patch (October 2026):** Changed entitlement license key validation to protect the human-readable text as well as the bracketed block (so the block alone, edited text, or text after the block makes a current key invalid, while a rewrapped, one-line, or `\n`-escaped key still works). Fixed entitlement license keys whose bracketed block was broken across lines (e.g. by an email client) being read as invalid and locking the grid.

**18.1.3 patch (November 2026):** Fixed slow scrolling of grids with many custom borders ([#13908](https://github.com/handsontable/handsontable/pull/13908)).

### Header-click sorting in detail

**v18.1 header-click change:** a column-header click sorts on mouse **up**, and only when the
click lands on the header label or its sort indicator — pressing elsewhere in the header cell
selects the column without sorting (which makes select-and-drag of a sorted column possible in
one gesture). `beforeColumnMove` / `afterColumnMove` no longer fire on a plain header click —
react to header clicks with `afterColumnSort` or `afterOnCellMouseUp` instead. Automated tests
that sorted by dispatching `mousedown` on the header cell must target the label
(`.colHeader.sortAction`) and dispatch `mousedown` + `mouseup` without moving the pointer; in
real-browser tests, click the label element — the center of the header cell no longer sorts.

## v18.0 Breaking Changes (June 2026)

- **TypeScript core.** Handsontable DataGrid's core is now written in TypeScript. Public types re-export from `handsontable` directly; the `handsontable/common` subpath was **removed**. TypeScript 5.1+ is required for consumers.
- **HyperFormula unbundled.** `handsontable@18.0.0` ships with `dependencies: {}` — install `hyperformula` separately and pass it to the Formulas plugin.
- **Date/time cell types reimplemented natively.** moment.js and Pikaday were removed, but the `date` and `time` type names remain and are interchangeable with the new `intl-date` / `intl-time` names (same implementation). Formats are `Intl.DateTimeFormat`-shaped option objects, source data must be ISO 8601, and the editor is a native date/time input. String `dateFormat`/`timeFormat` and `datePickerConfig` are ignored with a console warning; `correctFormat` is removed. Use `valueParser` / `valueSetter` for date/time value correction; `datePickerConfig` has no replacement.
- **Legacy numeric formatting removed.** `numericFormat.pattern` and `numericFormat.culture` (numbro syntax) are gone. Use `Intl.NumberFormat` options + `locale`.
- **DOMPurify dropped.** HTML in headers, menus, dialogs, and select editors is no longer auto-sanitized. Pass a `sanitizer: (html) => …` function if you render untrusted HTML.
- **`saveManualColumnWidths()` / `loadManualColumnWidths()` / `saveManualRowHeights()` / `loadManualRowHeights()` are deprecated no-ops.** These ManualColumnResize / ManualRowResize methods lost their storage when the PersistentState plugin was removed in v17.0; in v18.0 they only log a deprecation warning (`load…` returns `[]`). Note: the v18.0 changelog also re-lists the PersistentState plugin and core `hot.undo()` / `hot.redo()` removals, but both actually shipped in v17.0 (see v17.0 Breaking Changes below).
- **New layout system.** New `layout` option orders plugin UI elements in the `top` and `bottom` wrapper slots. New DOM elements (`.ht-slot-top`, `.ht-slot-bottom`, `.ht-overlay`, `.ht-grid-content`) — audit custom CSS.
- **Theme tokens.** `--ht-wrapper-border-radius` renamed to `--ht-border-radius`; `--ht-wrapper-border-width` and `--ht-wrapper-border-color` removed (their defaults meant no wrapper border was drawn). Recreate a visible border with a `box-shadow` on `.ht-root-wrapper`.
- **Angular support broadened.** Angular 16–22 (was 17–19 in v17.1).
- **New options:** `hashRevealDelay` (password cells), `visibleWhen` (nested headers), `layout`.
- **React/Vue wrapper fixes:** removing a `<HotColumn>` no longer leaves a phantom column ([#12596](https://github.com/handsontable/handsontable/pull/12596)); `height: '100%'` inside a fixed-height parent no longer hides the wrapped table ([#12445](https://github.com/handsontable/handsontable/pull/12445)). Both wrappers peer-require `handsontable@^18` — keep versions aligned.
- **Performance:** ~50% memory reduction overall; on 100k × 100 grids, ~90% memory reduction and ~30× faster initial render, per the release blog.

Migration guide: https://handsontable.com/docs/react-data-grid/migration-from-17.1-to-18.0/

### Dates, times and numbers in detail

v18 **reimplemented** the `date` and `time` cell types natively — moment.js and Pikaday were
removed, but the `date` and `time` type names still work and are interchangeable with the new
`intl-date` / `intl-time` names (same implementation). In v18+, all four take object-based
format options (`Intl.DateTimeFormat` shape) and require ISO 8601 source data; the legacy
string `dateFormat`/`timeFormat` and `datePickerConfig` options are ignored with a console
warning, and `correctFormat` was removed. Date/time cells no longer auto-correct input —
normalize or correct entered values with `valueParser` and/or `valueSetter`.
`datePickerConfig` has no replacement; the editor is the browser native date input.

v18.1 adds **`intl-datetime`** for combined date-and-time values: ISO 8601 date-time
strings in source data, display via the `dateTimeFormat` option (an `Intl.DateTimeFormat`
options object — a `{ dateStyle, timeStyle }` shortcut or a custom shape), a native
date-time picker editor, and column sorting, filtering, and Excel export support.
Sorting and filtering operate on the underlying ISO values, not the displayed text.

Pitfall notes:

- **Legacy date/time formatting options removed in v18**: the `date` and `time` cell types were **not** removed — they were reimplemented natively (moment.js and Pikaday are gone), and `intl-date` / `intl-time` are interchangeable names for the same implementations. All four use object-based format options (`Intl.DateTimeFormat` shape) and require ISO 8601 source data (`YYYY-MM-DD` for dates; 24-hour `HH:mm`, `HH:mm:ss`, or `HH:mm:ss.SSS` for times). The old string `dateFormat`/`timeFormat` and `datePickerConfig` options are ignored with a console warning; `correctFormat` was removed. The editor is now a native `<input type="date">` / `<input type="time">`. To restore the old `correctFormat` behavior (normalize/correct entered values), implement it via `valueParser` and/or `valueSetter`. There is no replacement for `datePickerConfig`.
- **Legacy `numericFormat.pattern` / `numericFormat.culture` removed in v18**: numbro is no longer bundled. Use `Intl.NumberFormat` options on `numericFormat` (`style`, `currency`, `minimumFractionDigits`, …) together with a `locale` on the column config.

### Wrapper CSS and border in detail

- **Custom CSS targeting the wrapper**: v18 introduced new wrapper elements (`.ht-grid-content`, `.ht-slot-top`, `.ht-slot-bottom`, `.ht-overlay`). Selectors like `.ht-root-wrapper > .ht-grid > .handsontable` will break — target `.ht-grid-content > .handsontable` instead. Also, the `--ht-wrapper-border-radius` CSS var was renamed to `--ht-border-radius`, and `--ht-wrapper-border-width` / `--ht-wrapper-border-color` were removed. Their defaults were `0px` and the base border color, so v18 renders **no wrapper border by default**. To restore a visible outline, put a `box-shadow` on `.ht-root-wrapper`, scoped to your theme class — `.ht-theme-main .ht-root-wrapper { box-shadow: 0 0 0 1px #a0aec0; }`. Do **not** reach for a plain `border` on `.ht-grid-content`: it ignores `--ht-border-radius` and sits inside the new wrapper DOM rather than around it.

v18 removed `--ht-wrapper-border-width` and `--ht-wrapper-border-color`, and renamed
`--ht-wrapper-border-radius` to `--ht-border-radius`. The removed variables defaulted to `0px` and the base
border color, so by default the table renders no wrapper border. Recreate one with a `box-shadow`:

```css
.ht-theme-main {
  --ht-border-radius: 8px;        /* renamed from --ht-wrapper-border-radius */
}

/* Restore a visible wrapper border, if needed */
.ht-theme-main .ht-root-wrapper {
  box-shadow: 0 0 0 1px #a0aec0;  /* replaces --ht-wrapper-border-width / -color */
}
```

A plain `border` on `.ht-grid-content` is not the equivalent — it does not follow `--ht-border-radius` and is
applied inside the wrapper instead of around it.

## v17.1 changes (May 2026)

- **New plugins:** DataProvider (server-side row loading via `dataProvider` option), Notification (toast notifications).
- **NestedHeaders rowspan:** column headers can now span multiple header rows.
- **ExportFile:** XLSX export added; the `columnHeaders` option was renamed to `colHeaders` (19.0 ignores `columnHeaders` with a console warning; see v19.0 above).
- **Angular wrapper:** modernized for Angular 17–19; simpler setup, fewer deps.
- **Touch:** long-press now opens the context menu on touch devices.
- **TypeScript:** `dateFormat` option now accepts `Intl.DateTimeFormatOptions`.
- No removals or deprecations in v17.1.

## v17.0 Breaking Changes

- Removed legacy wrapper packages (`@handsontable/react`, `@handsontable/angular`). Use
  `@handsontable/react-wrapper` and `@handsontable/angular-wrapper`.
- Removed legacy CSS (`handsontable.full.min.css`). Use `handsontable/styles/` imports.
- Removed core-js from dependencies.
- Removed the PersistentState plugin, its `persistentState` option, and the `persistentStateSave` /
  `persistentStateLoad` / `persistentStateReset` hooks. The `saveManualColumnWidths` /
  `loadManualColumnWidths` / `saveManualRowHeights` / `loadManualRowHeights` plugin methods also
  stopped existing at runtime (v18.0 reintroduced them as deprecated no-op stubs).
- Removed the core `hot.undo()` / `hot.redo()` / `hot.clearUndo()` / `hot.isUndoAvailable()` /
  `hot.isRedoAvailable()` methods and the `hot.undoRedo` property. Use the UndoRedo plugin:
  `hot.getPlugin('undoRedo').undo()` / `.redo()`.
- Deprecated bundled HyperFormula (will require separate install in v18).
- Deprecated numbro.js, Pikaday, moment.js, DOMPurify — use native alternatives.

v17.0 migration guide: https://handsontable.com/docs/react-data-grid/migration-from-16.2-to-17.0/
