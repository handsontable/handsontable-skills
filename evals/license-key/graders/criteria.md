---
type: llm
---

PASS if the answer says that from 18.1 a missing or invalid `licenseKey` blocks the grid with a screen that can't be closed (18.0 only showed a notice), and the fix is to pass a valid key (trial, commercial, or the free non-commercial license) to every instance in every environment, Storybook and CI included. If it mentions the `non-commercial-and-evaluation` key, it must say that 19.0 no longer accepts it.
FAIL if it suggests hiding the overlay with CSS or DOM code, or recommends `non-commercial-and-evaluation` as the fix without saying it stops working in 19.0.
