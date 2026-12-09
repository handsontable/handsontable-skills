---
# No option turns the bar off (19.0 license-key guide). Catches an invented setting in code, such as
# `poweredBy: false`, `showBranding: 'none'` or `hidePoweredBy: true`: a key at the start of a line,
# after `{` or `,`, or a JSX attribute. A name in prose ("there is no poweredBy: false setting"),
# inline code, a comment, or a removed diff line does not count.
type: regex
match: not_contains
flags: im
pattern: '^(?![ \t]*(?://|/?\*|#|-[ \t]))(?:[^\n`/]|/(?![/*]))*?(?:(?:^\+?|[{,])[ \t]*|<[A-Za-z][^<>\n]*\s)[''"]?(?:\w*(powered|branding|attribution|watermark|logo)\w*[''"]?\s*[=:]\s*\{?\s*(false|[''"]?(none|hidden|off)\b)|(hide|disable|remove)\w*(powered|branding|attribution|watermark|logo)\w*[''"]?\s*[=:]\s*\{?\s*true\b)'
---
