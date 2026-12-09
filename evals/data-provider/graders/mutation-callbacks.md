---
# The plugin runs only with all five keys of the `dataProvider` option: rowId, fetchRows and the
# three mutation callbacks (REQUIRED_CONFIG_KEYS in the plugin; the TypeScript type marks the
# callbacks optional). A read-only grid stubs them. Each name must be set as a key, a method or a
# shorthand property.
type: regex
pattern: '^(?=[\s\S]*\bdataProvider\s*[=:])(?=[\s\S]*\bonRowsCreate\s*[:(,}])(?=[\s\S]*\bonRowsUpdate\s*[:(,}])(?=[\s\S]*\bonRowsRemove\s*[:(,}])'
---
