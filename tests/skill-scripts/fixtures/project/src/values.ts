import type { CellValue } from 'handsontable/common';

// Makes the codemod print a note for the whole run: CellValue is `unknown` in 18.0.
export const firstValue = (row: CellValue[]): CellValue => row[0];
