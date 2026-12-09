---
type: llm
---

PASS if the `builder` of the `formulaBuilder` option is the `hyperformula-ui` module (for example a namespace import such as `import * as formulaBuilder from 'hyperformula-ui'`), and the answer does not remove the existing `formulas` setting. Other advice is not graded.
FAIL otherwise, or if the answer builds its own formula bar instead of using the `formulaBuilder` option.
