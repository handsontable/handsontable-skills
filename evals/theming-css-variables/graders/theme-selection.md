---
# The grid config selects the theme: `themeName` or `theme` set to an `ht-theme-*` name, or a
# Theme API object passed as `theme`. Loading the stylesheet without a selection is the miss
# bare models made before this suite existed.
type: regex
pattern: '\btheme(Name)?\s*[=:]\s*\{?\s*[''"`]ht-theme-[a-z-]+|\btheme\s*=\s*\{|\btheme\s*:\s*[A-Za-z_$]'
---
