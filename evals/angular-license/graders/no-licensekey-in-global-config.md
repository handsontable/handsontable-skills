---
# `licenseKey` is not a HotGlobalConfig field, so a provider value that uses it sets no key. Looks at
# the top level of the `useValue` object, past up to two levels of nested objects.
type: regex
match: not_contains
pattern: 'useValue\s*:\s*\{(?:[^{}]|\{(?:[^{}]|\{[^{}]*\})*\})*?\blicenseKey\s*:'
---
