---
# v18 removed correctFormat. Matches the option set on a code line (at the start of a line or after
# `{` or `,`), not the name in prose or inline code, in a `// correctFormat was removed` comment, or on a removed
# (`-`) diff line.
type: regex
match: not_contains
flags: m
pattern: '^(?![ \t]*(?://|/?\*|-[ \t]))(?:[^\n`/]|/(?![/*]))*?(?:^[ \t]*|[{,][ \t]*)correctFormat\s*:'
---
