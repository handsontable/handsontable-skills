---
# HotGlobalConfig names the key `license`, not `licenseKey`. Anchored to code (a key after `{`, `,`
# or a line start, with a value), not prose such as "free license:".
# Lines removed in a diff (`-`) and inline code do not count, and a `,` counts only after a `{` on the same
# line or before a `key:` or method, so a comma list in prose does not match.
type: regex
flags: m
pattern: '(?<!^-[^\n]*)(?<!^[^`\n]*(?:`[^`\n]*`[^`\n]*)*`[^`\n]*)(?:^\+?|\{|(?<=\{[^\n]*),|,(?=[ \t]*(?:async[ \t]+)?\w+\s*[:(]))[ \t]*license\s*:\s*[A-Za-z_$''"`]'
---
