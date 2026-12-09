---
# DataProvider pages and sorts on the server through the Pagination and ColumnSorting plugins, so
# both must be on: an object, `true`, a variable, or a bare attribute on `<HotTable>` (earlier
# props may hold `<`, `>` or JSX inside quotes or braces, nested up to five levels). `false`,
# `null` and `undefined` do not count.
type: regex
pattern: '^(?=[\s\S]*(?:\bpagination\s*(?:=\s*\{\s*(?:\{|true\b|[A-Za-z_$][\w$.]*\b(?<!\b(?:false|null|undefined))\s*\})|:\s*(?:\{|true\b|[A-Za-z_$][\w$.]*\b(?<!\b(?:false|null|undefined))\s*[,}\n]))|(?<=<HotTable\b(?:[^<>{}''"]|"[^"\n]*"|''[^''\n]*''|\{(?:[^{}]|\{(?:[^{}]|\{(?:[^{}]|\{(?:[^{}]|\{[^{}]*\})*\})*\})*\})*\})*\s)pagination(?=\s|/?>)))(?=[\s\S]*(?:\bcolumnSorting\s*(?:=\s*\{\s*(?:\{|true\b|[A-Za-z_$][\w$.]*\b(?<!\b(?:false|null|undefined))\s*\})|:\s*(?:\{|true\b|[A-Za-z_$][\w$.]*\b(?<!\b(?:false|null|undefined))\s*[,}\n]))|(?<=<HotTable\b(?:[^<>{}''"]|"[^"\n]*"|''[^''\n]*''|\{(?:[^{}]|\{(?:[^{}]|\{(?:[^{}]|\{(?:[^{}]|\{[^{}]*\})*\})*\})*\})*\})*\s)columnSorting(?=\s|/?>)))'
---
