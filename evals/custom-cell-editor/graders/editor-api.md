---
# The editor: the React wrapper's editor API (the useHotEditor hook or the EditorComponent render
# prop) imported from the wrapper, or a class that extends BaseEditor or TextEditor. The 19.0
# docs show both.
type: regex
pattern: 'import\s*\{[^}]*\b(useHotEditor|EditorComponent)\b[^}]*\}\s*from\s*[''"]@handsontable/react-wrapper[''"]|\bclass\s+\w+\s+extends\s+[\w.]*\b(BaseEditor|TextEditor)\b'
---
