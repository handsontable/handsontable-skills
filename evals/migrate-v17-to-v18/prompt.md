---
description: Upgrading a 17.x config to 18.x. The answer must replace the removed subpath import and the legacy date and number formats.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

We're upgrading Handsontable from 17.1 to 18.1. What in this setup has to change? Show me the updated code.

```ts
import Handsontable from 'handsontable';
import type { CellChange } from 'handsontable/common';
import 'handsontable/styles/handsontable.min.css';
import 'handsontable/styles/ht-theme-main.min.css';

const hot = new Handsontable(container, {
  data: orders, // orderedAt values look like "31/12/2025"
  themeName: 'ht-theme-main',
  columns: [
    { data: 'orderedAt', type: 'date', dateFormat: 'DD/MM/YYYY', correctFormat: true },
    { data: 'price', type: 'numeric', numericFormat: { pattern: '0,0.00 $', culture: 'en-US' } },
  ],
  height: 400,
  afterChange(changes: CellChange[] | null, source) {
    if (source === 'loadData' || !changes) return;
    save(changes);
  },
});
```
