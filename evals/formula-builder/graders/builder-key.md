---
# `builder` is the one required key of the formulaBuilder settings object (the hyperformula-ui
# module namespace). `formulaBuilder: true` or an object without it leaves the plugin disabled.
# Anchored to code (a key after `{`, `,` or a line start, with an identifier value, or the `{ builder }` shorthand), not prose.
# Lines removed in a diff (`-`) and inline code do not count, and a `,` counts only after a `{` on the same
# line or before a `key:` or method, so a comma list in prose does not match.
type: regex
flags: m
pattern: '(?<!^-[^\n]*)(?<!^[^`\n]*(?:`[^`\n]*`[^`\n]*)*`[^`\n]*)(?:^\+?|\{|(?<=\{[^\n]*),|,(?=[ \t]*(?:async[ \t]+)?\w+\s*[:(]))[ \t]*builder\s*(:\s*[A-Za-z_$]|[,}])'
---
