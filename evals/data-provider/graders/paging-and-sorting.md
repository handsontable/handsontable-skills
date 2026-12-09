---
# DataProvider pages and sorts on the server through the Pagination and ColumnSorting plugins, so
# both must be on: an object, `true`, a variable, or (JSX) a bare attribute. `false` does not count.
type: regex
pattern: '^(?=[\s\S]*\bpagination\s*(?:=\s*\{\s*(?:\{|true\b|[A-Za-z_$][\w$.]*\b(?<!\bfalse)\s*\})|:\s*(?:\{|true\b|[A-Za-z_$][\w$.]*\b(?<!\bfalse)\s*[,}\n])|(?=[ \t]*(?:/?>|\n[ \t]*[A-Za-z]+[=\s/>]))))(?=[\s\S]*\bcolumnSorting\s*(?:=\s*\{\s*(?:\{|true\b|[A-Za-z_$][\w$.]*\b(?<!\bfalse)\s*\})|:\s*(?:\{|true\b|[A-Za-z_$][\w$.]*\b(?<!\bfalse)\s*[,}\n])|(?=[ \t]*(?:/?>|\n[ \t]*[A-Za-z]+[=\s/>]))))'
---
