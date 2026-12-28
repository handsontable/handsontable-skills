---
# `rowId` (v19.0+) replaces `getRowId`, set as a prop, an option or a method: 'badge', a function or a
# variable. The rows carry `badge`, so another property name fails. So does an unported AG Grid
# callback, whose argument is `params`.
type: regex
pattern: '\browId\s*(?:=\s*\{?\s*|:\s*)[''"`]badge[''"`]|\browId\s*=\s*\{\s*(?!(?:undefined|null|false|true)\b|\(?\s*params\b)[A-Za-z_$(]|\browId\s*:\s*(?!(?:undefined|null|false|true)\b|\(?\s*params\b)(?:\(|function\b|[A-Za-z_$][\w$]*\s*(?:=>|[,}\n]))|\browId\s*\([^)]*\)\s*\{'
---
