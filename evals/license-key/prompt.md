---
description: The v18.1 blocking license screen in dev and CI. The answer must name the cause and a fix that still holds on v19.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

We upgraded Handsontable from 18.0 to 18.1.3. Production looks fine, but in Storybook and in our Playwright CI runs the grid is now covered by an overlay that can't be closed, so the tests fail. With 18.0 there was only a small message under the grid. What changed, and how do we fix it? We plan to move to 19 next quarter, so the fix should still work there.
