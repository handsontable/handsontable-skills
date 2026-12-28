---
# A key in the 25-character format (five groups of five letters or digits) set on a code line is a made-up key:
# the user has to supply their own. Matches an object property, a JSX attribute, or a fallback such as
# `process.env.KEY ?? '...'`, not a comment or inline code in prose. The placeholder `your-license-key` does not match.
type: regex
match: not_contains
flags: im
pattern: '^(?![ \t]*(?://|/?\*|#))(?:[^\n`/]|/(?![/*]))*?\blicenseKey[''"]?\s*[=:]\s*\{?[^\n''"`/]*[''"`][a-z0-9]{5}(?:-[a-z0-9]{5}){4}[''"`]'
---
