---
# `licenseKey` is not a HotGlobalConfig field, so a provider value that uses it sets no key.
type: regex
match: not_contains
pattern: 'useValue\s*:\s*\{[^}]*\blicenseKey\s*:'
---
