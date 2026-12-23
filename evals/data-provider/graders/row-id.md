---
# rowId is required: a property name or a function that returns a row's id. The rows in the prompt
# carry `orderId`, so the docs' `rowId: 'id'` would leave every id undefined. Accepts `rowId:
# 'orderId'`, or a function (arrow, `function`, or method, over several lines) that reads `orderId`.
type: regex
pattern: '\browId\s*:\s*[''"`]orderId[''"`]|\browId\s*(?::\s*(?:async\s*)?(?:function\b[^{]*\{|\([^)]*\)\s*=>|[A-Za-z_$][\w$]*\s*=>)|\([^)]*\)\s*\{)[^;]{0,120}?\borderId\b'
---
