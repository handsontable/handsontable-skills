---
description: An Angular app on 19.0 behind the lock screen. The answer must say NON_COMMERCIAL_LICENSE holds the removed key, drop it from the components, and set one key for every grid through the license field of HOT_GLOBAL_CONFIG.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

We upgraded our Angular app to Handsontable 19.0 and `@handsontable/angular-wrapper` 19.0. Now every grid is covered by a lock screen. Each of our ~20 grid components does this:

```ts
import { GridSettings, NON_COMMERCIAL_LICENSE } from '@handsontable/angular-wrapper';

export class OrdersGridComponent {
  readonly gridSettings: GridSettings = {
    licenseKey: NON_COMMERCIAL_LICENSE,
    colHeaders: true,
    height: 400,
  };
}
```

Why did this break, and how do we set our key once for the whole app instead of in every component? Sales gave us a key; it's in `environment.handsontableLicenseKey`.
