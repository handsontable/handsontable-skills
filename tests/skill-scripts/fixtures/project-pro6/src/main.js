import Handsontable from 'handsontable-pro';
import 'handsontable-pro/dist/handsontable.full.css';

// Makes the codemod rename the Pro package (7.0) and report the missing license key.
const hot = new Handsontable(document.getElementById('grid'), {
  data: [{ name: 'A', qty: 1 }],
  colHeaders: true,
});

hot.selectCellByProp(0, 'name');
