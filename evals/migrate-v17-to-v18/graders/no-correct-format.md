---
# v18 removed correctFormat. Matches the option set on a code line (at the start of a line or after
# `{` or `,`), not the name in prose or inline code, in a `// correctFormat was removed` comment, or
# on a removed (`-`) diff line. A line inside a fenced block whose label (the line above the fence) says Before, Old, Current,
# Previous or names the old version is quoted old code, and does not count either: a label that starts with
# one of those words always counts as old; elsewhere in the label it counts unless the label also
# says After, New, Updated, Fixed or 19.x.
type: regex
match: not_contains
flags: im
pattern: '^(?<!^(?:[ \t#*_>\d.)-]*(?:before|old|original|previous|current|in[ \t]+(?:v?18\.1|v?17)|v?18\.1|v?17(?:\.\d)?)\b|(?![^\n]*\b(?:after|new|updated|fixed|19\.\d)\b)[^\n]*\b(?:before|old|original|previous|current|18\.1|17\.\d|v1[78])\b)[^\n]*\n(?:[ \t]*\n)*[ \t]*(?:```|~~~)[^\n]*\n(?:(?![ \t]*(?:```|~~~))[^\n]*\n)*)(?![ \t]*(?://|/?\*|-[ \t]))(?:[^\n`/]|/(?![/*]))*?(?:^\+?[ \t]*|[{,][ \t]*)correctFormat\s*:'
---
