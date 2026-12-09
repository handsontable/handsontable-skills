---
# Lines removed in a diff (`-`) do not count.
# HotGlobalConfig names the key `license`, not `licenseKey`. Anchored to code (a key after `{`, `,`
# or a line start, with a value), not prose such as "free license:".
type: regex
flags: m
pattern: '(?<!^-[^\n]*)(?:^\+?|[{,])[ \t]*license\s*:\s*[A-Za-z_$''"`]'
---
