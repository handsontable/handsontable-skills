---
description: Adding a formula bar on 19.0. The answer must install hyperformula-ui, pass it as the builder of the formulaBuilder option, turn the bar on, and opt the cells into the formula editor.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

Our React grid on Handsontable 19.0 already calculates formulas:

```jsx
import { HotTable } from '@handsontable/react-wrapper';
import { registerAllModules } from 'handsontable/registry';
import { HyperFormula } from 'hyperformula';
import 'handsontable/styles/handsontable.min.css';
import 'handsontable/styles/ht-theme-main.min.css';

registerAllModules();

export const Budget = ({ rows }) => (
  <HotTable
    data={rows}
    colHeaders={['Item', 'Qty', 'Price', 'Total']}
    formulas={{ engine: HyperFormula }}
    themeName="ht-theme-main"
    height={400}
    licenseKey={import.meta.env.VITE_HOT_LICENSE}
  />
);
```

Users want an Excel-like formula bar above the grid that shows and edits the formula of the selected cell, with function autocomplete while they type. What do I install and what do I change?
