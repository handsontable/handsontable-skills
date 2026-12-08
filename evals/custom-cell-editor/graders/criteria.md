---
type: llm
---

PASS if the editor is either a React component built on `useHotEditor` or `EditorComponent` imported from `@handsontable/react-wrapper`, or a class that extends `BaseEditor` or `TextEditor`; a swatch click saves the hex value (`setValue`) and then calls `finishEditing()`; and the editor is passed to the `editor` prop of `HotColumn` or a column config.
FAIL if it imports from the removed `@handsontable/react` package, or if a swatch click never closes the editor.
