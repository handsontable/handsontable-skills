---
# The Formulas plugin's engine, set as `engine:`: the HyperFormula class, an instance (a variable
# or a `HyperFormula.buildEmpty(...)` call), or an engine config object `{ hyperformula: ... }`.
type: regex
flags: m
pattern: '\bengine\s*:\s*(\{\s*hyperformula\s*:|[A-Za-z_$][\w$.]*\s*([(,}]|$))'
---
