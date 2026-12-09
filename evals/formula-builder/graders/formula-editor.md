---
# Lines removed in a diff (`-`) do not count.
# The formula editor is opt-in per cell: `editor: 'formula'` on columns or cells (a key in code, not
# prose), or, in the React wrapper, `hotEditor="formula"` on HotTable. The wrapper's `editor` prop is
# for React component editors, and it drops the `formula` name on the first mount, so
# `editor="formula"` does not count.
type: regex
flags: m
pattern: '\bhotEditor\s*[=:]\s*\{?\s*[''"`]formula[''"`]|(?<!^-[^\n]*)(?:^\+?|[{,])[ \t]*editor\s*:\s*[''"`]formula[''"`]'
---
