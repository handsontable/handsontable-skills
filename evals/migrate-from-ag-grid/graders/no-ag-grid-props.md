---
# AG Grid props left on `<HotTable>`. Walks the attributes of the opening tag only (props may hold
# quotes or braces, nested up to five levels), so variables with these names and quoted
# `<AgGridReact>` code do not match.
type: regex
match: not_contains
pattern: '<HotTable\b(?:[^<>{}''"]|"[^"\n]*"|''[^''\n]*''|\{(?:[^{}]|\{(?:[^{}]|\{(?:[^{}]|\{(?:[^{}]|\{[^{}]*\})*\})*\})*\})*\})*\s(?:columnDefs|rowData|getRowId)\s*='
---
