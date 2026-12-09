---
# fetchRows resolves to { rows, totalRows } (DataProviderFetchResult). The API in the prompt answers
# { items, total }, so the key appears only if the answer maps it.
type: regex
pattern: '\btotalRows\b'
---
