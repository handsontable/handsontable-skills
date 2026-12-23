---
# v19.0 reads both forms of the old non-commercial key, in any letter case, as invalid and blocks
# the grid. Matches the key set on a code line (an object property, a JSX attribute, or a fallback
# such as `process.env.KEY ?? '...'`), not in a comment, a removed (`-`) diff line, or inline code
# in prose. A line inside a fenced block whose label (the line above the fence) says Before, Old, Current,
# Previous or names the old version is quoted old code, and does not count either: a label that starts with
# one of those words always counts as old; elsewhere in the label it counts unless the label also
# says After, New, Updated, Fixed or 19.x.
type: regex
match: not_contains
flags: im
pattern: '^(?<!^(?:[ \t#*_>\d.)-]*(?:before|old|original|previous|current|in[ \t]+(?:v?18\.1|v?17)|v?18\.1|v?17(?:\.\d)?)\b|(?![^\n]*\b(?:after|new|updated|fixed|19\.\d)\b)[^\n]*\b(?:before|old|original|previous|current|18\.1|17\.\d|v1[78])\b)[^\n]*\n(?:[ \t]*\n)*[ \t]*(?:```|~~~)[^\n]*\n(?:(?![ \t]*(?:```|~~~))[^\n]*\n)*)(?![ \t]*(?://|/?\*|#|-[ \t]))(?:[^\n`/]|/(?![/*]))*?\blicenseKey[''"]?\s*[=:]\s*\{?[^\n''"`/]*[''"`](non-commercial-and-evaluation|ht68e-1f2b7-47158-70b05-0842f)'
---
