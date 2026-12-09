---
type: llm
---

PASS if the answer says `NON_COMMERCIAL_LICENSE` holds the `non-commercial-and-evaluation` key, which 19.0 reads as invalid, and its fix removes `licenseKey: NON_COMMERCIAL_LICENSE` from the components (a grid's own `licenseKey` takes precedence over the global one). Other advice is not graded.
FAIL otherwise, or if the fix still uses `NON_COMMERCIAL_LICENSE`.
