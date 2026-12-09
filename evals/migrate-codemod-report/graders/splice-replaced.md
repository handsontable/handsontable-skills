---
# v19.0 deprecates spliceCol() and spliceRow(); for a shift inside one column the migration guide
# reads the column and writes the tail back with populateFromArray(). Writing the cells one by one
# with setDataAtCell() is as good. The call must be on the instance and have arguments, so prose
# that names the method does not match. alter() does not count: the guide gives it for whole rows
# and columns, and this call shifts the cells of one column.
type: regex
pattern: '\bhot\.(populateFromArray|setDataAtCell)\(\s*[^)\s]'
---
