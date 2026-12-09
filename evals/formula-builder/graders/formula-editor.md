---
# The formula editor is opt-in per cell: `editor: 'formula'` on columns or cells, or, in the React
# wrapper, `hotEditor="formula"` on HotTable. The wrapper's `editor` prop is for React component
# editors, and it drops the `formula` name on the first mount, so `editor="formula"` does not count.
type: regex
pattern: '\bhotEditor\s*[=:]\s*\{?\s*[''"`]formula[''"`]|\beditor\s*:\s*[''"`]formula[''"`]'
---
