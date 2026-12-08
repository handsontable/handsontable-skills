---
type: llm
---

PASS if the component does all of these: imports `HotTable` from `@handsontable/react-wrapper`; imports `handsontable/styles/handsontable.min.css` and a theme stylesheet and sets `themeName`; registers modules (`registerAllModules()` or individual registrations); sets `height`; makes the age column `type: 'numeric'`.
FAIL if any of these is missing, or if it imports `handsontable.full.min.css`.
