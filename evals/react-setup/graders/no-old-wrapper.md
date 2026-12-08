---
# v17 removed @handsontable/react; only @handsontable/react-wrapper ships now. Matches the old
# package imported or installed, so an answer that names it as removed still passes.
type: regex
match: not_contains
pattern: 'from\s*[''"]@handsontable/react[''"]|(npm\s+i|install|add)\b[^\n]*@handsontable/react(?![\w-])'
---
