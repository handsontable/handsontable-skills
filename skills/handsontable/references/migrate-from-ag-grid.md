# Migrating from AG Grid

How to move a grid from AG Grid to Handsontable DataGrid. Checked against the AG Grid 37.0 docs and
Handsontable 19.0.0; the patterns below were run on 19.0.0. The project may use an older AG Grid: names
differ between its majors, so check them in the AG Grid docs of that version (add `.md` to a docs page URL to
get it as Markdown).

"Since" is the first Handsontable version that has the option. No version means v16.0 or earlier.

## Workflow

1. **Inventory.** List every AG Grid option, column property, event, `api` call and custom component the
   project uses. Note the installed `ag-grid-*` packages and the Handsontable version you will install.
2. **Name the gaps first.** Compare the list with "Gaps" below. If the grid depends on one, tell the user and
   agree on a solution before you write code.
3. **License key.** AG Grid Community is MIT and needs no key. Handsontable does: v18.1+ blocks the grid
   without a valid one. Ask the user for theirs (`references/licensing.md`).
4. **Port the options** with the mapping tables, then **the callbacks** with "Same name, different behavior".
   Do not paste an AG Grid callback into Handsontable unchanged.
5. **Set a `type`** on every column that holds numbers, dates or booleans. Handsontable does not infer it from
   the data. A `date` column needs `YYYY-MM-DD` strings (v18.0+). For a date with a time, use
   `type: 'intl-datetime'` (v18.1+) with `YYYY-MM-DDTHH:mm:ss` strings, without `Z` or an offset. Convert `Date`
   objects and other formats before every load and update. Take the date parts the way the `Date` was made, or
   the day can shift:
   - Midnight UTC, such as `new Date('2026-01-05')`: use the UTC parts (`getUTCFullYear()`, `getUTCMonth()`,
     `getUTCDate()`), or the date part of the original ISO string.
   - Local time, such as `new Date(2026, 0, 5)`: use the local parts (`getFullYear()`, `getMonth()`,
     `getDate()`), not `toISOString()`.
6. **Check the settings** with `scripts/validate-settings.mjs`, then test in the running app: which cells
   can be edited, sorting, filtering, paste, and what is saved after an edit.
7. **Remove the `ag-grid-*` packages**, their CSS and module registration once no import is left.

## Before and after (React)

```jsx
// Before: AG Grid
import { AgGridReact } from 'ag-grid-react';
import { AllCommunityModule, ModuleRegistry } from 'ag-grid-community';

ModuleRegistry.registerModules([AllCommunityModule]);

const columnDefs = [
  { field: 'sku', headerName: 'SKU', pinned: 'left' },
  { field: 'name', headerName: 'Product', editable: true },
  { field: 'price', headerName: 'Price', editable: true, valueFormatter: (p) => `$${p.value.toFixed(2)}` },
  { field: 'quantity', headerName: 'Quantity', editable: true },
  { headerName: 'Total', valueGetter: (p) => p.data.price * p.data.quantity },
];

export const Products = ({ products, onSave }) => (
  <div style={{ height: 400 }}>
    <AgGridReact
      rowData={products}
      columnDefs={columnDefs}
      getRowId={(p) => p.data.sku}
      onCellValueChanged={(e) => onSave(e.data.sku, e.colDef.field, e.newValue)}
    />
  </div>
);
```

```jsx
// After: Handsontable 19.0
import { useRef } from 'react';
import { HotTable } from '@handsontable/react-wrapper';
import { registerAllModules } from 'handsontable/registry';
import 'handsontable/styles/handsontable.min.css';
import 'handsontable/styles/ht-theme-main.min.css';

registerAllModules();

// Keep the columns and the rowId function outside the component, so their identity is stable.
const columns = [
  { data: 'sku', title: 'SKU' },
  { data: 'name', title: 'Product', readOnly: false },
  {
    data: 'price',
    title: 'Price',
    readOnly: false,
    type: 'numeric',
    locale: 'en-US',
    numericFormat: { style: 'currency', currency: 'USD' },
  },
  { data: 'quantity', title: 'Quantity', readOnly: false, type: 'numeric' },
  // Computed column: the function gets the row. The row can be missing, so check it.
  { data: (row) => (row ? row.price * row.quantity : null), title: 'Total', type: 'numeric' },
];
const getRowId = (row) => row.sku;

export const Products = ({ products, onSave }) => {
  const hotRef = useRef(null);

  return (
    <HotTable
      ref={hotRef}
      // licenseKey="your-license-key"
      themeName="ht-theme-main"
      data={products}
      columns={columns}
      rowId={getRowId}
      readOnly={true} // AG Grid default: a cell is read-only unless its column is editable
      multiColumnSorting={true} // on by default in AG Grid; the key to add a column is Ctrl/Cmd here, not Shift
      manualColumnResize={true} // on by default in AG Grid
      manualColumnMove={true} // on by default in AG Grid
      fixedColumnsStart={1}
      allowInsertRow={false} // otherwise a paste past the last row adds rows without a SKU
      allowInvalid={false} // rejects text in a number column
      height={400}
      afterChange={(changes, source) => {
        if (!changes || source === 'loadData' || source === 'updateData') {
          return;
        }
        const hot = hotRef.current.hotInstance;

        changes.forEach((change) => {
          const [, prop, oldValue, newValue] = change;

          if (oldValue !== newValue) {
            // The visual row in `change[0]` can be null (v19.0), so go through the physical row.
            onSave(hot.getRowIdAtPhysicalRow(hot.getPhysicalRowOfChange(change)), prop, newValue);
          }
        });
      }}
    />
  );
};
```

## Same name, different behavior

These port without an error message, or fail only at run time.

| | AG Grid | Handsontable |
| --- | --- | --- |
| Editing | Off unless the column sets `editable` | **On** unless `readOnly` is set. Set `readOnly: true` on the grid and `readOnly: false` on the editable columns |
| Cell data type | Inferred from the data: numbers stay numbers, and booleans get a checkbox | **Text** unless the column sets `type`. Without `type: 'numeric'`, an edit saves `100` as the string `'100'` |
| Invalid values | The number editor accepts only numbers | A `numeric` or `date` column marks an invalid value but **still saves it**. Set `allowInvalid: false` to reject it. **Convert dates first:** with `allowInvalid: false`, a date or time column replaces every non-empty value in another format with `null` in your data. This happens on load and on `updateData()`, also when the column is read-only. It affects `date` and `time` since v18.0, and the `intl-*` types in every version that has them. Since v19.0 this applies to rows stored as arrays and as objects. Before v19.0, an array row loses the value, but if `columns[].data` reorders the row, the `null` can overwrite a different cell instead; an object row keeps the value, but gets an extra key, the column index, set to `null` |
| Sorting, column resize, column move | On | Off. Set `multiColumnSorting` (or `columnSorting` for one column at a time), `manualColumnResize`, `manualColumnMove` |
| Paste past the last row | Drops the extra rows | **Adds rows**, and they have no row id. Set `allowInsertRow: false` on the grid. If you set `fillHandle`, also set its `autoInsertRow: false`, because dragging the handle ignores `allowInsertRow` |
| `valueGetter` | `(params)`: reads any field from `params.data` | `(value, visualRow, visualColumn, cellMeta)`: gets the value of this cell only (since v16.1) |
| `valueSetter` | `(params)`: changes `params.data`, returns `true` or `false` | `(value, visualRow, visualColumn, cellMeta)`: **returns the value to store** (since v16.1) |
| `valueFormatter` | `(params)` | `(value, cellProperties)` (since v17.0) |
| `valueParser` | `(params)`: also runs on paste and fill | `(value, cellProperties)`: runs only for a value from the cell editor (since v17.0) |
| Sort comparator | `comparator(a, b, ...)`: the grid inverts the result for descending order | `compareFunctionFactory(sortOrder, columnMeta)` returns `(a, b) => number`: **you invert it** |
| Row address | Row node, or the string id from `getRowId` | Visual index in most methods and hooks, physical index in the source data, or `rowId` (since v19.0) |

- **A setter that returns `true` corrupts the data.** Handsontable stores the returned value, so an AG Grid
  setter pasted as it is writes `true` into the cell. One that returns `false` to reject an edit writes `false`.
- **Reject an edit** with a `validator` and `allowInvalid: false`, or set that change to `null` in
  `beforeChange`.
- **Parse pasted values** in `valueSetter`. It runs for the editor, paste, fill and API writes.
- **Port a comparator** as
  `compareFunctionFactory: (sortOrder) => (a, b) => (sortOrder === 'asc' ? 1 : -1) * compare(a, b)`. Without
  `sortOrder`, ascending and descending give the same order. It gets the two values only, no row nodes.
- AG Grid also accepts the four value callbacks as string expressions. Handsontable takes functions only.

### Getter and setter pairs: use a `data` function

A `data` function receives the row itself, so it is the closest match when an AG Grid column reads or writes
other fields. It is called with one argument to read and with two to write:

```js
// AG Grid
{
  headerName: 'Name',
  editable: true,
  valueGetter: (p) => `${p.data.first} ${p.data.last}`,
  valueSetter: (p) => {
    const [first, ...rest] = p.newValue.split(' ');
    p.data.first = first;
    p.data.last = rest.join(' ');
    return true;
  },
}

// Handsontable: a regular function, because an arrow function has no `arguments`
{
  title: 'Name',
  readOnly: false,
  data: function(row, value) {
    if (arguments.length === 1) {
      return row ? `${row.first} ${row.last}` : null;
    }
    if (row) {
      const [first, ...rest] = String(value ?? '').split(' ');
      row.first = first;
      row.last = rest.join(' ');
    }
  },
}
```

Sorting, filtering and undo work on such a column. In `beforeChange` and `afterChange`, `prop` is then the
function, not a string.

## Mapping

### Data and rows

| AG Grid | Handsontable | Note |
| --- | --- | --- |
| `rowData` | `data` | Both grids write edits into the objects you pass |
| `getRowId: (params) => id` | `rowId: 'id'` or `(row) => id` | Since v19.0. Keep the function identity stable in React |
| `api.getRowNode(id)` | `hot.getVisualRowById(id)`, `hot.getPhysicalRowById(id)` | Since v19.0 |
| `api.applyTransaction({ add, update, remove })` | No single call: `hot.alter()`, `hot.setDataAtRowIdProp(id, prop, value)` (v19.0), or `hot.updateData(rows)` | Wrap several calls in `hot.batch()` |
| `api.setGridOption('rowData', rows)` | `hot.updateData(rows)` keeps the view state, `hot.loadData(rows)` resets it | The wrappers call `updateData()` when `data` changes |
| `rowSelection: { mode: 'multiRow' }` | `rowSelection: true` or `{ mode: 'multiRow' }` | Since v19.0. `getPlugin('rowSelection').getSelectedRowsData()` replaces `api.getSelectedRows()` |
| `pagination`, `paginationPageSize` | `pagination: { pageSize: 100 }` | Since v16.1. Stays off, with a console warning, while `fixedRowsTop`, `fixedRowsBottom`, `nestedRows` or `mergeCells` is on |
| `pinnedTopRowData`, `pinnedBottomRowData` | `fixedRowsTop`, `fixedRowsBottom` | Not the same: these freeze the first or last rows of `data`. They keep their place on sort (since v18.0). A filter can remove them unless you set `filters: { filterFixedRows: false }` (since v19.0) |
| `rowDrag`, `rowDragManaged` | `manualRowMove: true` and `rowHeaders: true` | The user drags the row header |
| `quickFilterText` | No direct option | The `search` plugin only highlights matches. To hide the other rows, filter the data yourself |
| `rowModelType: 'infinite'` with `datasource`, or `rowModelType: 'serverSide'` with `serverSideDatasource` | `dataProvider` | Since v17.1. Loads pages, not blocks on scroll. Stays off, with a console warning, while `multiColumnSorting`, `manualColumnMove`, `manualRowMove` or `trimRows` is on, so remove the first two from the sample above and use `columnSorting`. `references/data-workflows.md` |

### Columns

| AG Grid | Handsontable | Note |
| --- | --- | --- |
| `columnDefs` | `columns` | `HotColumn` children also work in React |
| `defaultColDef` | The same option at the grid level | Column options override grid options |
| `field` | `data` | Dot notation works in both |
| `headerName` | `title` | |
| `cellDataType` | `type` | Never inferred. Set it on each column. The names differ: `'number'` is `'numeric'`, `'boolean'` is `'checkbox'`, `'dateString'` is `'date'`. An unknown name throws an error |
| `width` | `width` in the column, or grid-level `colWidths` | |
| `flex` | `stretchH: 'all'` | Fills the width, but has no per-column proportions |
| `hide: true` | `hiddenColumns: { columns: [2] }` | Grid level, by column index |
| `pinned: 'left'` / `'right'` | `fixedColumnsStart: n` / `fixedColumnsEnd: n` | A count, not a flag: move the pinned columns to the start or end of `columns`. `fixedColumnsEnd` since v19.0 |
| `children` (column groups) | `nestedHeaders` | Header rows with `colspan`, separate from `columns` |
| Multi-column sort (Shift+click, on by default) | `multiColumnSorting: true` instead of `columnSorting` | Ctrl/Cmd+click. Only one of the two can be on |
| `sortable: false` | `multiColumnSorting: { headerAction: false }` in the column | The column key must match the plugin that is on: with `columnSorting`, use `columnSorting: { ... }`. The other key is ignored without an error |
| `comparator` | `multiColumnSorting: { compareFunctionFactory }` in the column | Same key rule. Must handle `sortOrder` itself, see above |
| `filter: true` | `filters: true` and `dropdownMenu` with the filter items | Both on the grid. The filter UI is in the column menu. `dropdownMenu: true` also lets users make read-only cells editable, see below |

#### Show only the filters in the column menu

The default column menu (`dropdownMenu: true`) and the default context menu (`contextMenu: true`) have a
**Read only** command. It makes a read-only cell editable. To keep the editing commands out of the column
menu, list the filter items:

```js
const settings = {
  filters: true,
  dropdownMenu: [
    'filter_by_condition',
    'filter_operators',
    'filter_by_condition2',
    'filter_by_value',
    'filter_action_bar',
  ],
};
```

For the context menu, list the items you want in `contextMenu` and leave out `make_read_only`. If users
must not add or delete rows, leave out `row_above`, `row_below` and `remove_row` too.

### Editing and display

| AG Grid | Handsontable | Note |
| --- | --- | --- |
| `editable: (params) => boolean` | `cells(row, column, prop) { return { readOnly } }` | `row` is a physical index |
| `cellEditor` | `type` (`'numeric'`, `'date'`, `'checkbox'`, `'dropdown'`, ...) or `editor` | A `type` sets the editor, renderer and validator together. `references/custom-cells.md` |
| `cellRenderer` | `renderer` | See below |
| `cellClass`, `cellClassRules` | `className`, or `cells` that returns `{ className }` | |
| `valueFormatter` for money or dates | `numericFormat`, `dateFormat` | `Intl` options: `numericFormat` since v17.0, `dateFormat` on the `date` type since v18.0. Set `type: 'numeric'` or `type: 'date'` too. Dates must be strings in the format of step 5, not `Date` objects |
| `theme` | `themeName`, or `theme` (since v17.0) | The CSS variables differ; restyle instead of porting CSS |

**React cell components:** pass the component to the `renderer` prop of `HotColumn` or `HotTable`. In a
`columns` array it renders an empty cell, because only those props wrap components. Set
`autoRowSize={false}` and `autoColumnSize={false}` with it. The component receives `value`, `row`, `col`,
`prop`, `TD` and `cellProperties`, not `params`.

### Events, state and export

| AG Grid | Handsontable | Note |
| --- | --- | --- |
| `onCellValueChanged` | `afterChange(changes, source)` | One call for many cells. `changes` is `null` when data loads. It also reports writes that did not change the value |
| `onGridReady` | `afterInit`, or the ref's `hotInstance` | |
| `onSelectionChanged` | `afterRowSelectionChange` | Since v19.0, with `rowSelection` on |
| `onSortChanged`, `onFilterChanged` | `afterColumnSort`, `afterFilter` | |
| `api.getState()` / `api.setState()` | `hot.getPlugin('viewState').getViewState()` / `.setViewState()` | Since v19.0. The shapes differ: saved AG Grid states cannot be loaded |
| `api.exportDataAsCsv()` | `hot.getPlugin('exportFile').downloadFile('csv')` | |
| `api.exportDataAsExcel()` | `hot.getPlugin('exportFile').downloadFileAsync('xlsx')` | Built in since v19.0; v17.1 to v18.x need ExcelJS |
| `api.undoCellEditing()` | `hot.getPlugin('undoRedo').undo()` | On by default |

## Gaps

Say these openly. Do not invent an option for them.

**Not built in:** pivoting (`pivot`, `pivotMode`), integrated charts, master/detail with a separate grid in
the detail row, and the side bar with tool panels. Options: keep that screen on AG Grid, prepare the data
before it reaches the grid (pivoting), or build it next to the grid with another library (charts).

**Partial: row grouping with aggregation** (`rowGroup`, `aggFunc`). Handsontable does not group rows by a
column. Build the groups in your code, then show them with `nestedRows` and add subtotals with `columnSummary`:

```js
// Rows such as { team: 'North', member: 'Ann', amount: 20 }
const groups = new Map();

rows.forEach((row) => {
  if (!groups.has(row.team)) {
    groups.set(row.team, { team: row.team, member: null, amount: null, __children: [] });
  }
  groups.get(row.team).__children.push({ ...row });
});

const data = [...groups.values()];

// One subtotal per group. Rows are physical indexes: each parent is followed by its children.
const columnSummary = () => {
  let nextRow = 0;

  return data.map((group) => {
    const parentRow = nextRow;

    nextRow += group.__children.length + 1;

    return {
      type: 'sum',
      sourceColumn: 2,
      destinationColumn: 2,
      destinationRow: parentRow,
      ranges: [[parentRow + 1, nextRow - 1]],
    };
  });
};

const settings = {
  data,
  columns: [{ data: 'team' }, { data: 'member' }, { data: 'amount', type: 'numeric' }],
  columnSummary,
  nestedRows: true,
  rowHeaders: true, // holds the expand and collapse buttons
};
```

`nestedRows` does not support sorting: leave `columnSorting` and `multiColumnSorting` off on this grid and
sort the rows before you build the groups. `pagination` stays off while `nestedRows` is on. Filtering works. The
user cannot regroup by dragging a column, and the subtotal is written into the parent row's data, so leave parent
rows out when you save.

## Enterprise features in AG Grid that Handsontable includes

These need AG Grid Enterprise, so they are often why a Community project moves: cell range selection,
clipboard, context menu, column menu, Excel export, and formulas. In Handsontable they are part of the
product, and formulas use HyperFormula as the engine (`references/formulas.md`). Do not call formulas unique to
Handsontable: AG Grid Enterprise has them too. Do not quote prices; send the user to
https://handsontable.com/pricing.
