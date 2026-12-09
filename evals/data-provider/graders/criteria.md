---
type: llm
---

PASS if `fetchRows` sends the page, the page size and the sort column and order to the API, and returns the API's `items` as `rows` and its `total` as `totalRows`. Other advice is not graded.
FAIL otherwise, or if the grid loads every row into `data`.
