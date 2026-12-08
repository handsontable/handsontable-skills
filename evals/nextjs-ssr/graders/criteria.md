---
type: llm
---

PASS if the server page keeps loading the orders on the server and passes them to the grid as props, and any grid code that needs functions (hooks such as `afterChange`, renderers, editors) lives in a client component: a file that starts with `'use client'`, or one loaded through `next/dynamic` from a `'use client'` file. Rendering `HotTable` straight from the server component with serializable props only is also a pass (the 19.0 React wrapper ships with the `'use client'` directive).
FAIL if it passes functions from the server component to `HotTable`, moves the database query into the browser, or calls `dynamic(..., { ssr: false })` in the server component (Next.js rejects `ssr: false` there).
