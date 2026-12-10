---
description: Finishing an 18.1 to 19.0 upgrade from the codemod's JSON report. The answer must replace a rewrite that is wrong for this project (colWidths 50 against a modifyColWidth null check in another file), decide the two spots to review, finish the manual steps without inventing a license key, and find the one change no rule covers that applies (a kept row element).
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

I ran the Handsontable codemod on our notes board to go from 18.1 to 19.0, and committed nothing yet. Below are our two source files as they are after the run, and the `--json` report (I cut `notAutomated` down to 4 of its 29 entries to keep this short). Finish the migration: show me the final code for both files, and tell me what you decided for each entry and what is left for me.

`src/grid.js`

```js
import Handsontable from 'handsontable';
import 'handsontable/styles/handsontable.min.css';
import 'handsontable/styles/ht-theme-main.min.css';
import './sizing.js';
import { notes } from './notes.js';

const hot = new Handsontable(document.querySelector('#notes'), {
  data: notes,
  themeName: 'ht-theme-main',
  colHeaders: ['Title', 'Owner', 'Note'],
  colWidths: 50,
  // A long note wraps, and its row must grow to show all of it.
  // TODO(handsontable-codemod 19.0.0/row-heights-exact): Check that the content of every row fits this rowHeights value. See https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#rowheights-sets-an-exact-row-height
  rowHeights: 28,
  height: 400,
  // TODO(handsontable-codemod 19.0.0/before-init-option): Check what this beforeInit callback does, because 19.0 runs it. See https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#a-beforeinit-callback-in-your-settings-now-runs
  beforeInit() {
    console.time('grid');
  },
  // TODO(handsontable-codemod 19.0.0/non-commercial-license-key): Replace this license key with your own before you upgrade. See https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#the-non-commercial-and-evaluation-license-key-no-longer-works
  licenseKey: 'non-commercial-and-evaluation',
});

// Keep the first row marked while the user scrolls.
const firstRow = hot.rootElement.querySelector('tbody tr');

hot.addHook('afterScrollVertically', () => firstRow.classList.add('pinned'));

document.querySelector('#shift').addEventListener('click', () => {
  // TODO(handsontable-codemod 19.0.0/splice-methods): Replace this call before 20.0 removes it. See https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#splicecol-and-splicerow-are-deprecated
  hot.spliceCol(2, 0, 1);
});
```

`src/sizing.js` (the codemod did not change it)

```js
import Handsontable from 'handsontable';

const WIDTHS = [220, 140, 480];

// The grid sets no width of its own, so every column takes its width from this list.
Handsontable.hooks.add('modifyColWidth', (width, column) => (width === null ? WIDTHS[column] : width));
```

The report:

```json
{
  "schemaVersion": 1,
  "tool": {
    "name": "@handsontable/codemod",
    "version": "0.1.0"
  },
  "mode": "run",
  "from": "18.1.0",
  "to": "19.0.0",
  "dryRun": false,
  "exitCode": 0,
  "interrupted": false,
  "counts": {
    "changed": 2,
    "manual": 2,
    "review": 2,
    "warning": 0,
    "notes": 0,
    "marked": 2,
    "markedReview": 2,
    "filesChanged": 2
  },
  "changedFiles": [
    "package.json",
    "src/grid.js"
  ],
  "entries": [
    {
      "ruleId": "19.0.0/before-init-option",
      "severity": "review",
      "file": "src/grid.js",
      "line": 15,
      "lines": [],
      "lineAfter": 17,
      "linesAfter": [],
      "message": "Check what this beforeInit callback does, because 19.0 runs it. It was ignored when you passed it in the settings. It fires before the data loads, so countRows(), getData(), and the methods of hot.view are not available yet and throw. Move any code that touches the grid to afterInit.",
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#a-beforeinit-callback-in-your-settings-now-runs",
      "marker": true
    },
    {
      "ruleId": "19.0.0/col-widths-null",
      "severity": "changed",
      "file": "src/grid.js",
      "line": 11,
      "lines": [],
      "lineAfter": 11,
      "linesAfter": [],
      "message": "Changed colWidths from null to 50, the width Handsontable 18.1 drew for null. Handsontable 19.0 treats colWidths: null like undefined, so AutoColumnSize sizes the columns, and colWidths: 50 keeps fixed 50px columns. Check a modifyColWidth callback or a getColWidth() read in another file: 18.1 gave them null for these columns, and they get 50 now.",
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#colwidths-null-sizes-columns-like-undefined",
      "marker": false
    },
    {
      "ruleId": "19.0.0/dependencies",
      "severity": "changed",
      "file": "package.json",
      "line": null,
      "lines": [],
      "lineAfter": null,
      "linesAfter": [],
      "message": "Updated handsontable in dependencies from \"^18.1.0\" to \"^19.0.0\".",
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0",
      "marker": false
    },
    {
      "ruleId": "19.0.0/non-commercial-license-key",
      "severity": "manual",
      "file": "src/grid.js",
      "line": 18,
      "lines": [],
      "lineAfter": 21,
      "linesAfter": [],
      "message": "Replace this license key with your own before you upgrade. Handsontable 19.0 reads the non-commercial-and-evaluation key, in any letter case, and the second key of the same kind as invalid, so a lock screen covers the grid. The Angular NON_COMMERCIAL_LICENSE constant holds the first key and is deprecated. To evaluate Handsontable, get a trial key. For a non-commercial project, such as teaching or academic research, you may qualify for a free license: contact the sales team and tell them about your project. For commercial use, buy a commercial license. The codemod never inserts or changes a license key.",
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#the-non-commercial-and-evaluation-license-key-no-longer-works",
      "marker": true
    },
    {
      "ruleId": "19.0.0/row-heights-exact",
      "severity": "review",
      "file": "src/grid.js",
      "line": 13,
      "lines": [],
      "lineAfter": 14,
      "linesAfter": [],
      "message": "Check that the content of every row fits this rowHeights value. Handsontable 19.0 sets the exact height of a row: a value below the default row height is no longer raised, and content taller than the value is clipped. To keep rows that grow to fit their content, rename the option to minRowHeights, or turn on autoRowSize, where rowHeights stays a minimum.",
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#rowheights-sets-an-exact-row-height",
      "marker": true
    },
    {
      "ruleId": "19.0.0/splice-methods",
      "severity": "manual",
      "file": "src/grid.js",
      "line": 27,
      "lines": [],
      "lineAfter": 31,
      "linesAfter": [],
      "message": "Replace this call before 20.0 removes it. spliceCol() and spliceRow() are deprecated since 19.0, still work, and log a warning once. Read the column or row, run Array.prototype.splice() on it, and write the shifted tail back with populateFromArray(), or use alter() to add or remove whole rows and columns.",
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#splicecol-and-splicerow-are-deprecated",
      "marker": true,
      "example": {
        "before": "// Remove the cell in column 1 at row 1, shifting the cells below it up.\nhot.spliceCol(1, 1, 1);",
        "after": "const column = hot.getDataAtCol(1);\nconst shifted = column.slice(2);\nshifted.push(null);\nhot.populateFromArray(1, 1, shifted.map(value => [value]));"
      }
    }
  ],
  "notAutomated": [
    {
      "version": "19.0.0",
      "guide": "confirming-an-editor-without-typing-writes-nothing",
      "title": null,
      "heading": "Confirming an editor without typing writes nothing",
      "partial": false,
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#confirming-an-editor-without-typing-writes-nothing",
      "kind": "behavior",
      "reason": "It changes what an editor writes on a confirm without typing, for every grid, and no pattern in your code marks it."
    },
    {
      "version": "19.0.0",
      "guide": "row-elements-move-with-their-rows-on-a-vertical-scroll",
      "title": null,
      "heading": "Row elements move with their rows on a vertical scroll",
      "partial": false,
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#row-elements-move-with-their-rows-on-a-vertical-scroll",
      "kind": "behavior",
      "reason": "It changes which DOM element a row uses during a scroll, and only code that keeps element references is affected."
    },
    {
      "version": "19.0.0",
      "guide": "sheet-keeps-a-sheets-number-after-an-earlier-sheet-is-removed",
      "title": null,
      "heading": "SHEET() keeps a sheet's number after an earlier sheet is removed",
      "partial": false,
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#sheet-keeps-a-sheets-number-after-an-earlier-sheet-is-removed",
      "kind": "behavior",
      "reason": "It changes what SHEET() returns after a sheet is removed, which depends on the formulas in your workbook."
    },
    {
      "version": "19.0.0",
      "guide": "the-react-and-angular-wrappers-pass-only-the-settings-that-changed",
      "title": null,
      "heading": "The React and Angular wrappers pass only the settings that changed",
      "partial": false,
      "guideUrl": "https://handsontable.com/docs/javascript-data-grid/migration-from-18.1-to-19.0#the-react-and-angular-wrappers-pass-only-the-settings-that-changed",
      "kind": "behavior",
      "reason": "It changes which settings the React and Angular wrappers pass on a render, and no pattern in your code marks a reliance on the old reset."
    }
  ],
  "skipped": [],
  "notes": [
    "Detected --from 18.1.0 (package.json dependencies)."
  ],
  "changes": [],
  "error": null
}
```
