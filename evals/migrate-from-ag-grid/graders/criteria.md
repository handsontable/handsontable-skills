---
type: llm
---

PASS if, in the Handsontable code of the answer, all of these hold: (1) the badge, department and hired columns are read-only and the name column can be edited; (2) the name column shows first and last name together, through a `data` function that receives the row or another way that uses Handsontable's own arguments, not AG Grid's `params`; (3) editing a name updates `firstName` and `lastName`, and no Handsontable `valueSetter` returns `true`. Other advice is not graded.
FAIL otherwise.
