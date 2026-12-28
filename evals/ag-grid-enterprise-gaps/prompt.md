---
description: Moving AG Grid Enterprise features that Handsontable does not have. The answer must name the gaps instead of inventing options.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

We want to drop AG Grid Enterprise and move this report to Handsontable 19. Users group sales by region with subtotals, switch on pivot mode to compare years, and create charts from a selected range. What does the Handsontable version look like?

```js
const gridOptions = {
  rowData: sales, // [{ region, year, product, amount }]
  columnDefs: [
    { field: 'region', rowGroup: true, hide: true },
    { field: 'year', pivot: true },
    { field: 'product' },
    { field: 'amount', aggFunc: 'sum' },
  ],
  pivotMode: false,
  sideBar: 'columns',
  cellSelection: true,
  enableCharts: true,
};
```
