---
type: llm
---

PASS if the answer sets the brand color through `--ht-*` CSS variables scoped to the theme class (for example `.ht-theme-main { --ht-... }`) or through the Theme API's `params()`.
FAIL if it imports `handsontable.full.min.css` (removed in v17), tells the user to edit Handsontable's own CSS files, or applies the theme only through a `className` with no `themeName`.
