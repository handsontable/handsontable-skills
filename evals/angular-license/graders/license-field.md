---
# HotGlobalConfig names the key `license`, not `licenseKey`. Anchored to code (a key after `{`, `,`
# or a line start, with a value), not prose such as "free license:".
type: regex
flags: m
pattern: '(?:^\+?|[{,])[ \t]*license\s*:\s*[A-Za-z_$''"`]'
---
