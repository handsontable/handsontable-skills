---
# AG Grid props left on `<HotTable>`. Matches inside the opening tag only, so an answer that quotes
# the old `<AgGridReact>` code passes.
type: regex
match: not_contains
pattern: '<HotTable\b(?:(?!/>|</HotTable>|<AgGridReact)[\s\S])*?\s(?:columnDefs|rowData|getRowId)\s*='
---
