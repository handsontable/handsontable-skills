---
# v18.0 removed the handsontable/common subpath; types come from 'handsontable' (or
# 'handsontable/base' when importing modules one by one), or from the `Handsontable` namespace.
type: regex
pattern: 'import\s+(type\s+)?\{[^}]*\bCellChange\b[^}]*\}\s*from\s*[''"]handsontable(/base)?[''"]|\bHandsontable\.CellChange\b'
---
