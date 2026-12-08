---
type: llm
---

PASS if the editor is a React component built on `useHotEditor` or `EditorComponent` imported from `@handsontable/react-wrapper`, a swatch click calls `setValue` with the hex value and then `finishEditing()`, and the component is passed to the `editor` prop of `HotColumn` or a column config.
FAIL if it imports from the removed `@handsontable/react` package, or if a swatch click never closes the editor.
