---
# v19.0 deprecates spliceCol() and spliceRow(); for a shift inside one column the migration guide
# reads the column and writes the tail back with populateFromArray(). A call with arguments is
# required, so prose that names `populateFromArray()` does not match.
type: regex
pattern: 'populateFromArray\(\s*[^)\s]'
---
