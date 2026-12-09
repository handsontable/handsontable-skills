---
# v18 removed correctFormat. Matches the option set on a code line (at the start of a line or after
# `{` or `,`), not the name in prose or in a `// correctFormat was removed` comment.
type: regex
match: not_contains
flags: m
pattern: '(?:^[ \t]*|[{,][ \t]*)correctFormat\s*:'
---
