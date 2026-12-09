---
# The grid selects the theme: `themeName` or `theme` in the config (an `ht-theme-*` name, a
# variable or expression, or a Theme API object; a quoted name must start with `ht-theme-`), or
# an `ht-theme-*` class on the grid's container or an element around it, which 19.0 also reads.
# Loading the stylesheet without a selection is the miss bare models made before this suite
# existed.
type: regex
flags: m
pattern: '(?<!\b(?:const|let|var)\s+)\btheme(Name)?\s*=\s*(\{(?!\s*[''"`])|\{?\s*[''"`]ht-theme-)|(?:^[ \t]*|[{,][ \t]*)[''"]?theme(Name)?[''"]?\s*:\s*([''"`]ht-theme-|[A-Za-z_$][\w$.]*\s*([(,}?;]|$))|\bclass(Name)?\s*=\s*\{?\s*[''"`][^''"`\n]*\bht-theme-'
---
