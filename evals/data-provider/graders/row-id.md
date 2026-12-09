---
# rowId is required: a property name or a function that returns a row's id. The rows in the prompt
# carry `orderId`, so the docs' `rowId: 'id'` would leave every id undefined.
type: regex
pattern: '\browId\s*:[^\n]*\borderId\b'
---
