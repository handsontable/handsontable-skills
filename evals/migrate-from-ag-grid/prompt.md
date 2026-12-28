---
description: Porting an AG Grid React grid to Handsontable 19. The answer must keep the non-editable columns read-only, port the params-style getter and setter to Handsontable's contract, and keep the row ids.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

We're replacing AG Grid with Handsontable 19 in our React app. Port this component and show me the full code. It has to behave the same for our users.

```jsx
import { AgGridReact } from 'ag-grid-react';
import { AllCommunityModule, ModuleRegistry } from 'ag-grid-community';

ModuleRegistry.registerModules([AllCommunityModule]);

const columnDefs = [
  { field: 'badge', headerName: 'Badge no.', pinned: 'left' },
  {
    headerName: 'Name',
    editable: true,
    valueGetter: (params) => `${params.data.firstName} ${params.data.lastName}`,
    valueSetter: (params) => {
      const [firstName, ...rest] = params.newValue.split(' ');
      params.data.firstName = firstName;
      params.data.lastName = rest.join(' ');
      return true;
    },
  },
  { field: 'department', headerName: 'Department' },
  { field: 'hiredAt', headerName: 'Hired' },
];

export function Employees({ employees }) {
  return (
    <div style={{ height: 500 }}>
      <AgGridReact rowData={employees} columnDefs={columnDefs} getRowId={(params) => params.data.badge} />
    </div>
  );
}
```
