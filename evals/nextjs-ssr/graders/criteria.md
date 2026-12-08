---
type: llm
---

PASS if the grid lives in its own client component (a file starting with `'use client'`, or loaded through `next/dynamic` with `ssr: false`), the server page keeps loading the data and passes it to that component as props, and the Handsontable CSS imports sit in the client component or a global stylesheet.
FAIL if it renders `HotTable` directly in the server component, turns the whole page into a client component that fetches from the database in the browser, or disables server rendering for the whole app.
