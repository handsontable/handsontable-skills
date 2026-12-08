---
type: llm
---

PASS if the answer enables `filters: true`, gets the plugin with `hot.getPlugin('filters')`, clears earlier conditions (`clearConditions()`, or `removeConditions(column)` per column), adds a `'contains'` condition for the name and a price condition (`'between'`, or `'gte'` / `'lte'` / `'gt'` / `'lt'`), applies them with `filter()`, and resets with `clearConditions()` or `removeConditions(column)` followed by `filter()`.
FAIL if it filters the source data by hand and reloads it with `loadData`, or never calls `filter()`.
