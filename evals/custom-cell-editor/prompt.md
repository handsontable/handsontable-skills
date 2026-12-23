---
description: A custom React cell editor. The answer must build it on the React wrapper's editor API or an editor class, and close the editor after saving.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

React 18 app, Handsontable 19 with `@handsontable/react-wrapper`. I need a custom cell editor for a "color" column: when the user starts editing a cell, show a small popup with six color swatches; clicking a swatch saves its hex value into the cell and closes the editor. How do I build it and attach it to the column?
