---
# Handsontable touches `window`, so the grid renders on the client only: a 'use client'
# file in the App Router, or a client-only dynamic import (next/dynamic with ssr: false).
type: regex
pattern: '[''"]use client[''"]|ssr\s*:\s*false'
---
