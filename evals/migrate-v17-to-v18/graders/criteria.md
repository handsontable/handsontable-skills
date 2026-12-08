---
type: llm
---

PASS if the answer does all of these: imports `CellChange` from `handsontable` because `handsontable/common` is gone; replaces the string `dateFormat` with an `Intl.DateTimeFormat` options object and says the source dates must be ISO 8601 (`YYYY-MM-DD`); drops `correctFormat`; replaces `numericFormat.pattern` / `culture` with `Intl.NumberFormat` options (such as `style: 'currency'`, `currency`) plus a `locale`.
FAIL if any of these is missing, or if it keeps moment.js or numbro format strings.
