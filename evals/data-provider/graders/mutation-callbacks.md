---
# The plugin runs only with all five keys of the `dataProvider` option: rowId, fetchRows and the
# three mutation callbacks (REQUIRED_CONFIG_KEYS in the plugin; the TypeScript type marks the
# callbacks optional). A read-only grid stubs them. Each name must be set as a key, a method or a
# shorthand property, at the start of a line (or an added `+` diff line) or after `{` or `,`, so a
# name in prose does not count.
type: regex
flags: m
pattern: '^(?=[\s\S]*\bdataProvider\s*[=:]\s*[{A-Za-z_$])(?=[\s\S]*(?:^\+?|[{,])[ \t]*(?:async[ \t]+)?onRowsCreate\s*[:(,}])(?=[\s\S]*(?:^\+?|[{,])[ \t]*(?:async[ \t]+)?onRowsUpdate\s*[:(,}])(?=[\s\S]*(?:^\+?|[{,])[ \t]*(?:async[ \t]+)?onRowsRemove\s*[:(,}])'
---
