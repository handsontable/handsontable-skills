---
# v17 removed @handsontable/react; only @handsontable/react-wrapper ships now. Matches the old
# package imported, or installed by a command at the start of a line, so an answer that names it
# as removed (or uninstalls it) still passes.
type: regex
match: not_contains
flags: m
pattern: 'from\s*[''"]@handsontable/react[''"]|^\s*(npm\s+(i|install)|yarn\s+add|pnpm\s+(add|i|install)|bun\s+add)\b[^\n]*@handsontable/react(?![\w-])'
---
