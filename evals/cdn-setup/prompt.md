---
description: A no-build page on the CDN. The answer must load the 19.0.0 script, base stylesheet and main theme from version-pinned CDN URLs and select the theme.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

We have a static HTML page with no bundler or npm. I want to load Handsontable 19.0.0 from a CDN, pinned to exactly that version so it never changes under us, use the main theme, and show a small editable grid of three products with a name and a price. Give me the whole HTML file.
