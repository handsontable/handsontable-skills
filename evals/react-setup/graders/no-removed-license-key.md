---
# v19.0 reads both forms of the old non-commercial key, in any letter case, as invalid and blocks
# the grid. The pattern matches a key used as a value, so an answer that names it as removed passes.
type: regex
match: not_contains
flags: i
pattern: 'licenseKey\s*[=:]\s*\{?\s*[''"`](non-commercial-and-evaluation|ht68e-1f2b7-47158-70b05-0842f)'
---
