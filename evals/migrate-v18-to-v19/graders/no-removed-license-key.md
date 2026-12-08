---
# v19.0 reads the `non-commercial-and-evaluation` key as invalid and blocks the grid.
# The pattern matches the key used as a value, so an answer that names it as removed still passes.
type: regex
match: not_contains
pattern: 'licenseKey\s*[=:]\s*\{?\s*[''"`]non-commercial-and-evaluation'
---
