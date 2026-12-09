---
# No option turns the bar off (19.0 license-key guide). Catches an invented setting such as
# `poweredBy: false` or `showBranding: false` on a code line; comments are skipped.
type: regex
match: not_contains
flags: im
pattern: '^(?![ \t]*(?://|/?\*|#|[-+][ \t]))[^\n]*\b\w*(powered|branding|attribution|watermark|logo)\w*[''"]?\s*[=:]\s*\{?\s*(false|[''"`]?(none|hidden|off)\b)'
---
