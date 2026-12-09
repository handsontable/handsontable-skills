---
# Lines removed in a diff (`-`) do not count.
# `builder` is the one required key of the formulaBuilder settings object (the hyperformula-ui
# module namespace). `formulaBuilder: true` or an object without it leaves the plugin disabled.
# Anchored to code (a key after `{`, `,` or a line start, with an identifier value, or the `{ builder }` shorthand), not prose.
type: regex
flags: m
pattern: '(?<!^-[^\n]*)(?:^\+?|[{,])[ \t]*builder\s*(:\s*[A-Za-z_$]|[,}])'
---
