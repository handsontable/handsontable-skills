---
# The formula editor is opt-in per cell: `editor: 'formula'` on columns or cells, or, in the React
# wrapper, `hotEditor="formula"` on HotTable (its `editor` prop is for React component editors).
type: regex
pattern: '\b(hotEditor|editor)\s*[:=]\s*\{?\s*[''"`]formula[''"`]'
---
