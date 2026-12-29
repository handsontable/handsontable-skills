---
# Sorting is on by default in AG Grid and off in Handsontable, so the port must turn it on:
# `columnSorting` or `multiColumnSorting` set to `true` or an object, or as a bare attribute.
type: regex
pattern: '\b(?:columnSorting|multiColumnSorting)\s*(?:=\s*\{\s*|:\s*)(?:true\b|\{)|^[ \t]*(?:columnSorting|multiColumnSorting)[ \t]*$|<HotTable\b[^>\n]*\s(?:columnSorting|multiColumnSorting)(?=\s|/?>)'
flags: m
---
