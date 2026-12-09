---
description: Upgrading an 18.1 setup to 19.0. The answer must catch the removed license key, the Loading/Dialog registration, the rowHeights change, the removed save method and the hook set to null.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

We're moving from Handsontable 18.1 to 19.0. Is anything in this setup going to break or behave differently? Show me what to change.

```js
import Handsontable from 'handsontable/base';
import { registerPlugin, Loading, ManualColumnResize } from 'handsontable/plugins';
import { registerCellType, TextCellType } from 'handsontable/cellTypes';
import 'handsontable/styles/handsontable.min.css';
import 'handsontable/styles/ht-theme-main.min.css';

registerPlugin(Loading);
registerPlugin(ManualColumnResize);
registerCellType(TextCellType);

const hot = new Handsontable(container, {
  data: notes,
  themeName: 'ht-theme-main',
  colHeaders: true,
  rowHeights: 28, // rows must still grow when a note wraps onto several lines
  manualColumnResize: true,
  loading: true,
  height: 500,
  licenseKey: 'non-commercial-and-evaluation',
});

// The side panel shows the selected note while it is open.
document.querySelector('#toggle-details').addEventListener('click', () => {
  const open = document.querySelector('#details').toggleAttribute('open');
  hot.updateSettings({ afterSelection: open ? showDetails : null });
});

window.addEventListener('beforeunload', () => {
  hot.getPlugin('manualColumnResize').saveManualColumnWidths();
});
```
