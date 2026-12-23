---
# The plugin runs only with all five keys of the `dataProvider` option: rowId, fetchRows and the
# three mutation callbacks (REQUIRED_CONFIG_KEYS in the plugin; the TypeScript type marks the
# callbacks optional). A read-only grid stubs them. Each name must be set as a key, a method or a
# shorthand property, at the start of a line (or an added `+` diff line) or after `{` or `,`, so a
# name in prose does not count. `dataProvider` must be set on a code line, not to `false`, `null` or
# `undefined`.
# Lines removed in a diff (`-`) and inline code do not count, and a `,` counts only after a `{` on the same
# line or before a `key:` or method, so a comma list in prose does not match.
type: regex
flags: m
pattern: '^(?=[\s\S]*^(?![ \t]*(?://|/?\*|#)|-)[^\n`]*\bdataProvider\s*[=:]\s*(?!\{?\s*(?:false|null|undefined)\b)[{A-Za-z_$])(?=[\s\S]*(?<!^-[^\n]*)(?<!^[^`\n]*(?:`[^`\n]*`[^`\n]*)*`[^`\n]*)(?:^\+?|\{|(?<=\{[^\n]*),|,(?=[ \t]*(?:async[ \t]+)?\w+\s*[:(]))[ \t]*(?:async[ \t]+)?onRowsCreate\s*[:(,}])(?=[\s\S]*(?<!^-[^\n]*)(?<!^[^`\n]*(?:`[^`\n]*`[^`\n]*)*`[^`\n]*)(?:^\+?|\{|(?<=\{[^\n]*),|,(?=[ \t]*(?:async[ \t]+)?\w+\s*[:(]))[ \t]*(?:async[ \t]+)?onRowsUpdate\s*[:(,}])(?=[\s\S]*(?<!^-[^\n]*)(?<!^[^`\n]*(?:`[^`\n]*`[^`\n]*)*`[^`\n]*)(?:^\+?|\{|(?<=\{[^\n]*),|,(?=[ \t]*(?:async[ \t]+)?\w+\s*[:(]))[ \t]*(?:async[ \t]+)?onRowsRemove\s*[:(,}])'
---
