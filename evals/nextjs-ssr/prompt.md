---
description: Handsontable in a Next.js App Router page. The answer must render the grid on the client only.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

I'm adding a Handsontable 19 grid to a Next.js 15 App Router project with `@handsontable/react-wrapper`. My page `app/orders/page.tsx` is a server component that loads the orders from our database. How should I set up the grid so it works with server rendering?
