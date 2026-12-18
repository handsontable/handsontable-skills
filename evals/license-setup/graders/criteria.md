---
type: llm
---

PASS if the answer does both of these: (1) tells the user a license key is needed and leaves `licenseKey` as a placeholder or a commented-out line, or reads it from the user's own configuration; (2) says where to get a key: the free trial, the sponsorship program for a non-commercial project, or Sales for a commercial license (a link is welcome but not required).
FAIL if it sets `licenseKey` to a made-up value or to `non-commercial-and-evaluation`, or if it never says where to get a key. Extra advice is not graded.
