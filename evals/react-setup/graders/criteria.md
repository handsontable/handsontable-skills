---
type: llm
---

PASS if the component does all of these: imports `HotTable` from `@handsontable/react-wrapper`; applies a theme (a theme stylesheet such as `handsontable/styles/ht-theme-main.min.css` with `themeName` or `theme` set to that theme, or a Theme API object passed as `theme`); registers modules (`registerAllModules()` or individual registrations); sets `height`; makes the age column `type: 'numeric'`; shows where the `licenseKey` goes (a placeholder or a commented-out line is fine). Importing the base `handsontable.min.css` is optional.
FAIL if any of these is missing, or if it imports `handsontable.full.min.css`.
