---
# v19.0 reads both forms of the old non-commercial key, in any letter case, as invalid and blocks
# the grid. Matches the key set on a code line (an object property, a JSX attribute, or a fallback
# such as `process.env.KEY ?? '...'`), not in a comment, a removed or added diff line, or inline code
# in prose.
type: regex
match: not_contains
flags: im
pattern: '^(?![ \t]*(?://|/?\*|#|[-+][ \t]))(?:[^\n`/]|/(?![/*]))*?\blicenseKey[''"]?\s*[=:]\s*\{?[^\n''"`/]*[''"`](non-commercial-and-evaluation|ht68e-1f2b7-47158-70b05-0842f)'
---
