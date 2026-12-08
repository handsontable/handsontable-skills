---
description: Formulas in a React grid. The answer must wire HyperFormula as the Formulas engine and flag the nested-object data limit.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

I want spreadsheet formulas like `=SUM(B1:B10)` and `=B2*C2` in my Handsontable 19 grid in React. What do I install and how do I configure it? The rows come from our API as objects shaped like `{ product: { name, price }, qty }`.
