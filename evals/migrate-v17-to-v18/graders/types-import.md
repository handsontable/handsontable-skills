---
# v18.0 removed the handsontable/common subpath; types come from 'handsontable' (or
# 'handsontable/base' when importing modules one by one).
type: regex
pattern: 'CellChange[\s\S]{0,60}?from\s*[''"]handsontable(/base)?[''"]'
---
