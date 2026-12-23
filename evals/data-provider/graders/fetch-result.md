---
# fetchRows resolves to { rows, totalRows } (DataProviderFetchResult). The API in the prompt answers
# { items, total }, so a correct answer maps it in code: `totalRows: <value>`, a `total: totalRows`
# rename, or a `totalRows` variable. The key named in prose ("return { rows, totalRows }") does not
# count.
type: regex
pattern: '\btotalRows\s*:\s*[A-Za-z_$(]|\btotal\s*:\s*totalRows\b|\b(?:const|let|var)\s+totalRows\s*='
---
