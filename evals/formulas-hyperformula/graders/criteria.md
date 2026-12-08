---
type: llm
---

PASS if the answer installs `hyperformula`, enables formulas with `formulas={{ engine: HyperFormula }}` (or an instance passed as `engine`), and says formulas don't support nested object data, so the rows must be flattened (for example `{ name, price, qty }`) or turned into arrays.
FAIL if it binds the nested objects as they are and expects formulas to work, or if it skips the nested-data limitation.
