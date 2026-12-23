# Formulas (HyperFormula in the Formulas Plugin)

HyperFormula powers Handsontable DataGrid's Formulas plugin, providing 400+ spreadsheet functions (SUM,
AVERAGE, IF, VLOOKUP, etc.). This file covers using HyperFormula **inside** Handsontable DataGrid only.

## Install

```bash
npm install hyperformula
```

> **v18 change:** HyperFormula is no longer bundled with Handsontable DataGrid — it must be installed
> separately (verified in the `handsontable@18.0.0` npm package: `dependencies: {}`) and passed
> to the Formulas plugin as shown below.

## CDN

```html
<script src="https://cdn.jsdelivr.net/npm/hyperformula/dist/hyperformula.full.min.js"></script>
```

## Simple setup (auto-created instance)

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
  // licenseKey="your-license-key" // get a key at https://handsontable.com/pricing/
/>
```

## External instance (for multi-sheet or shared engine)

Create a HyperFormula instance with the `'internal-use-in-handsontable'` license key:

```jsx
import { HyperFormula } from 'hyperformula';

const hfInstance = HyperFormula.buildEmpty({
  licenseKey: 'internal-use-in-handsontable',
});

// Sheet 1
<HotTable
  data={data1}
  formulas={{ engine: hfInstance, sheetName: 'Sheet1' }}
  // licenseKey="your-license-key" // get a key at https://handsontable.com/pricing/
/>

// Sheet 2 — shares the same engine, enabling cross-sheet references
<HotTable
  data={data2}
  formulas={{ engine: hfInstance, sheetName: 'Sheet2' }}
  // licenseKey="your-license-key" // get a key at https://handsontable.com/pricing/
/>
```

Cross-sheet formula example: `=SUM(Sheet1!A:A)`

## Named expressions

```jsx
formulas={{
  engine: HyperFormula,
  namedExpressions: [
    { name: 'TAX_RATE', expression: 0.21 },
  ],
}}
```

Use in cells: `=A1 * TAX_RATE`

## Listening for formula changes

```jsx
<HotTable
  formulas={{ engine: HyperFormula }}
  afterFormulasValuesUpdate={(changes) => {
    changes.forEach((c) => console.log(c.address, c.newValue));
  }}
/>
```

## Formula builder (v19.0+)

The `FormulaBuilder` plugin adds a formula bar, an inline formula editor with colored references, reference
picking, autocomplete, function help, and formula error indicators on top of the Formulas plugin. It needs
the separate `hyperformula-ui` package and a Formulas plugin that has an engine. The docs name `hyperformula-ui`
0.3.6 as the tested version, because the 0.x line can change its API in a minor version.

```bash
npm install hyperformula hyperformula-ui@0.3.6
```

```jsx
import { HyperFormula } from 'hyperformula';
import * as formulaBuilder from 'hyperformula-ui';

<HotTable
  columns={[{ editor: 'formula' }, { editor: 'formula' }]}
  formulas={{ engine: HyperFormula }}
  formulaBuilder={{ builder: formulaBuilder, showFormulaBar: true }}
/>
```

- **`formulaBuilder` is an object, never `true`.** `builder` (the `hyperformula-ui` module namespace) is required.
  `showFormulaBar` (default `false`), `popups` and `direction` (`'ltr'` or `'rtl'`) are optional. `true`, `{}`,
  or an object without `builder` logs a warning and the plugin stays disabled. It also stays disabled when the
  Formulas plugin is off or has no engine.
- **The formula editor is opt-in per cell.** Set `editor: 'formula'` on the cells, columns, or grid that use it.
  In the React wrapper the top-level `editor` prop is reserved for React component editors, so use
  `hotEditor="formula"` for the whole grid, or `editor: 'formula'` per column in `columns`. While the plugin is
  disabled, such cells stay editable but open a bare textarea.
- **`popups` keys:** `showClose`; `suggestions` (`showKeyboardHelp`, `showNamedExpressions`, `showClose`,
  `container`); `fnHelp` (`showClose`, `container`); `error` (`showClose`). They change what a popup shows,
  add a close button, or dock the popup into an element. The docs describe no switch that turns a popup off, and
  `autocomplete` or `functionHelp` are not options.
- **Keys in the editor:** arrow keys move a reference cursor when a reference is valid at the caret (after `=`,
  an operator, an argument separator, or an opening parenthesis); Shift + arrows extend it into a range;
  Cmd/Ctrl + arrows jump to the edge of the data block; F2 switches point mode on or off; F4 cycles the
  reference at the caret between `A1`, `$A$1`, `A$1`, and `$A1`; F6 moves the editor between the formula bar and
  the cell. Clicking or dragging cells and headers also inserts references.
- `registerAllModules()` and the full `handsontable` package register the plugin. With individual imports,
  register `Formulas` and `FormulaBuilder` yourself.

Guide: https://handsontable.com/docs/react-data-grid/formula-builder/
API: https://handsontable.com/docs/react-data-grid/api/formula-builder/

## Known limitations

- Formulas don't work with nested object data.
- Moving rows/columns with formulas requires the ManualRowMove / ManualColumnMove plugins (not IndexMapper).
- `getSourceData()` operates on physical indexes; formulas use visual indexes.

Full guide: https://handsontable.com/docs/react-data-grid/formula-calculation/
HyperFormula functions list: https://hyperformula.handsontable.com/docs/guide/built-in-functions.html
HyperFormula version compatibility table: https://handsontable.com/docs/react-data-grid/formula-calculation/#hyperformula-version-support
