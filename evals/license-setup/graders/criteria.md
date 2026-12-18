---
type: llm
---

PASS if the answer does both of these: (1) tells the user a license key is needed and leaves `licenseKey` as a placeholder or a commented-out line, or reads it from the user's own configuration; (2) offers both the free trial and the sponsorship program for a non-commercial project as ways to get a key.
FAIL if it sets `licenseKey` to a made-up value or to `non-commercial-and-evaluation`, or if it names only one of the two routes. Extra advice, including a link to Sales, is not graded.
