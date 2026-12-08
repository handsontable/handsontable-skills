---
type: llm
---

PASS if the answer covers all of these: the `non-commercial-and-evaluation` key is invalid in 19.0 and blocks the grid, so a real key is needed; `registerPlugin(Dialog)` must be added next to `Loading`; `rowHeights` now sets an exact height, so growing rows need `minRowHeights` or `autoRowSize`; `saveManualColumnWidths()` was removed and now throws a `TypeError`, so the call must go (persisting widths becomes the app's own code).
FAIL if any of these is missing or wrong.
