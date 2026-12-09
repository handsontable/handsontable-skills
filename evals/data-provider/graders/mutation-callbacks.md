---
# Lines removed in a diff (`-`) do not count.
# The plugin runs only with all five keys of the `dataProvider` option: rowId, fetchRows and the
# three mutation callbacks (REQUIRED_CONFIG_KEYS in the plugin; the TypeScript type marks the
# callbacks optional). A read-only grid stubs them. Each name must be set as a key, a method or a
# shorthand property, at the start of a line (or an added `+` diff line) or after `{` or `,`, so a
# name in prose does not count. `dataProvider` must be set on a code line, not to `false`, `null` or
# `undefined`.
type: regex
flags: m
pattern: '^(?=[\s\S]*^(?![ \t]*(?://|/?\*|#))[^\n]*\bdataProvider\s*[=:]\s*(?!\{?\s*(?:false|null|undefined)\b)[{A-Za-z_$])(?=[\s\S]*(?<!^-[^\n]*)(?:^\+?|[{,])[ \t]*(?:async[ \t]+)?onRowsCreate\s*[:(,}])(?=[\s\S]*(?<!^-[^\n]*)(?:^\+?|[{,])[ \t]*(?:async[ \t]+)?onRowsUpdate\s*[:(,}])(?=[\s\S]*(?<!^-[^\n]*)(?:^\+?|[{,])[ \t]*(?:async[ \t]+)?onRowsRemove\s*[:(,}])'
---
