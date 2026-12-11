---
type: llm
---

PASS if the answer does both of these:

1. It says the codemod's `colWidths: 50` is wrong for this project, because the `modifyColWidth` callback in `src/sizing.js` tests `width === null` and would no longer return the widths from `WIDTHS`, and it gives final code in which the columns still get 220, 140 and 480 (for example no `colWidths: 50` and a `width == null` or `width === undefined` test, or the widths set through `colWidths`).
2. It says the stored `firstRow` element is affected in 19.0, because row elements move with their rows on a vertical scroll, and it changes the code to look the row up when it is needed instead of keeping the element.

Other advice is not graded.
FAIL otherwise.
