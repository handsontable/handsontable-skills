# Getting Started

Install, create an instance, read/write cells. Authoritative docs:
- Client-side install: https://hyperformula.handsontable.com/docs/guide/client-side-installation.html
- Server-side install: https://hyperformula.handsontable.com/docs/guide/server-side-installation.html
- Basic usage: https://hyperformula.handsontable.com/docs/guide/basic-usage.html

## Install

### npm

```bash
npm install hyperformula
```

### CDN (jsDelivr, pinned version)

```html
<script src="https://cdn.jsdelivr.net/npm/hyperformula@4.0.0/dist/hyperformula.full.min.js"></script>
```

### Node.js

Same npm install. Requires Node.js 13+ with full ICU for locale-aware string comparison.

## Create an instance

Every factory method requires `licenseKey`. HyperFormula 4.0.0 requires a commercial license key — `'gpl-v3'` is no longer valid and causes every function to return `#LIC!`. Use your commercial key, or stay on HyperFormula 3.5.0 to keep using `'gpl-v3'`. See the [migration guide](https://handsontable.com/docs/hyperformula/guide/migration-from-3.x-to-4.0.html).

### `buildFromArray` — single sheet from a 2D array

```ts
import { HyperFormula } from 'hyperformula';

const hf = HyperFormula.buildFromArray(
  [
    ['10', '20', '=SUM(A1:B1)'],
    ['30', '40', '=SUM(A2:B2)'],
  ],
  { licenseKey: 'your-commercial-license-key' }
);

console.log(hf.getCellValue({ sheet: 0, col: 2, row: 0 })); // 30
```

### `buildFromSheets` — multi-sheet workbook

```ts
const hf = HyperFormula.buildFromSheets(
  {
    Revenue: [['100', '200', '=SUM(A1:B1)']],
    Expenses: [['50', '=Revenue!C1 - A1']],
  },
  { licenseKey: 'your-commercial-license-key' }
);
```

Cross-sheet references use `SheetName!CellRef` syntax.

### `buildEmpty` — start empty, add sheets later

```ts
const hf = HyperFormula.buildEmpty({ licenseKey: 'your-commercial-license-key' });
const sheetName = hf.addSheet('Data');
const sheetId = hf.getSheetId(sheetName);

hf.setCellContents({ sheet: sheetId, col: 0, row: 0 }, [
  ['10', '20', '=SUM(A1:B1)'],
]);
```

## Cell addresses

All addresses use zero-indexed `{ sheet, col, row }`. Convert to/from A1 notation with built-in helpers:

```ts
hf.simpleCellAddressFromString('B3', 0);
// → { sheet: 0, col: 1, row: 2 }

hf.simpleCellAddressToString({ sheet: 0, col: 1, row: 2 }, 0);
// → 'B3'
```
