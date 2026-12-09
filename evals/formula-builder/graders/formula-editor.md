---
# The formula editor is opt-in per cell: `editor: 'formula'` on columns or cells (a key in code, not
# prose), or, in the React wrapper, `hotEditor="formula"` on HotTable. The wrapper's `editor` prop is
# for React component editors, and it drops the `formula` name on the first mount, so
# `editor="formula"` does not count.
# Lines removed in a diff (`-`) and inline code do not count, and a `,` counts only after a `{` on the same
# line or before a `key:` or method, so a comma list in prose does not match.
type: regex
flags: m
pattern: '(?<!^-[^\n]*)(?<!^[ \t]*(?://|/?\*)[^\n]*)(?<!^[^`\n]*(?:`[^`\n]*`[^`\n]*)*`[^`\n]*)\bhotEditor\s*[=:]\s*\{?\s*[''"`]formula[''"`]|(?<!^-[^\n]*)(?<!^[^`\n]*(?:`[^`\n]*`[^`\n]*)*`[^`\n]*)(?:^\+?|\{|(?<=\{[^\n]*),|,(?=[ \t]*(?:async[ \t]+)?\w+\s*[:(]))[ \t]*editor\s*:\s*[''"`]formula[''"`]'
---
