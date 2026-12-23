---
type: llm
---

PASS if the answer says the `non-commercial-and-evaluation` key no longer works in 19.0, so a real key is needed; that `saveManualColumnWidths()` now throws, so the call must go; and that setting `afterSelection` to `null` through `updateSettings()` now removes the `showDetails` callback (in 18.1 it kept running). Other advice, including the app's own code to persist widths, is not graded.
FAIL otherwise.
