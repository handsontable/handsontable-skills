---
description: Server-side paging and sorting on 19.0. The answer must use the DataProvider plugin with a row id, a fetchRows that returns rows and totalRows, and the three mutation callbacks.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

We have about 2 million orders in Postgres and want to show them in a read-only Handsontable 19.0 grid in React, 50 rows per page, sortable by column. We can't load them all into the browser. Our API is:

```
GET /api/orders?page=1&pageSize=50&sortBy=createdAt&order=desc
→ { "items": [{ "orderId": "A-1001", "customer": "Acme", "total": 129.5, "createdAt": "2026-11-02" }, ...], "total": 2000000 }
```

`page` starts at 1, and `orderId` is unique. How do I wire the grid to this API so paging and sorting happen on the server? Show the grid config.
