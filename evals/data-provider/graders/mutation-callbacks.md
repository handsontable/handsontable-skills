---
# The plugin runs only with all five keys: rowId, fetchRows and the three mutation callbacks
# (REQUIRED_CONFIG_KEYS in the plugin; the TypeScript type marks the callbacks optional). A
# read-only grid stubs them.
type: regex
pattern: '^(?=[\s\S]*\bonRowsCreate\b)(?=[\s\S]*\bonRowsUpdate\b)(?=[\s\S]*\bonRowsRemove\b)'
---
