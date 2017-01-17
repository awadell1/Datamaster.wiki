# Syntax #
`ds.clearData`

# Description #
`ds.clearData` Clears channel data loaded into memory by datasource `ds`

# Usage #
When processing large number of datasources (ie via [`mapReduce`](mapReduce)), it is possible to run into out-of-memory errors. In order to prevent that from happening, `ds.clearData` is used to clear channel data loaded by datasource from memory.

Typically, this detail is hidden from the user as [`mapReduce`](mapReduce) will internally call `ds.clearData` after processing each datasource.