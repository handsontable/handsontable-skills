---
# No option turns the bar off (19.0 license-key guide). Catches an invented setting on a code line,
# such as `poweredBy: false`, `showBranding: 'none'` or `hidePoweredBy: true`. Comments, removed diff
# lines and inline code in prose ("there is no `poweredBy: false` option") are skipped.
type: regex
match: not_contains
flags: im
pattern: '^(?![ \t]*(?://|/?\*|#|-[ \t]))(?:[^\n`/]|/(?![/*]))*?\b(\w*(powered|branding|attribution|watermark|logo)\w*[''"]?\s*[=:]\s*\{?\s*(false|[''"]?(none|hidden|off)\b)|(hide|disable|remove)\w*(powered|branding|attribution|watermark|logo)\w*[''"]?\s*[=:]\s*\{?\s*true\b)'
---
