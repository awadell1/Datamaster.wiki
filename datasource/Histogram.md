# Syntax #
`ds.Histogram(ChannelName, [minValue, maxValue])`

`ds.Histogram(__, Name, Value, Name2, Value2, ...)`

# Description #
`ds.Histogram(ChannelName, [minValue, maxValue])` creates a histogram plot of the values logged under `ChannelName` in the supplied datasources. The `Histogram` function defaults to using 50 uniform bins ranging from `minValue` to `maxValue`. It is recomened to start with a larger than expected range for `minValue` and `maxValue` and then refine as needed. `Histogram` displays the bins as rectangles such that the height of each rectangle indicates the number of elements in the bin divided by the total number of elements times the size of each bin (ie. the probability density of the bin)

***

`ds.Histogram(__, Name, Value)` Additional optional parameters can be passed to the `Histogram` using Name-Value pairs

# Examples #
Coming Soon
