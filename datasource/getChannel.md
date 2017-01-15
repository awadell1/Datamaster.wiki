# Syntax #
`channel = ds.getChannel(ChannelName)`

`channel = ds.getChannel(__, 'unit', unitString)`

`channel = ds.getChannel(__, 'filter', filterType)`

# Description #
`channel = ds.getChannel(ChannelName)` Returns a channel struct for the channel given by `ChannelName`. Channel data will be reported using base SI units.

`channel = ds.getChannel(__, 'unit', unitString)` Instead of base SI units channel data is reported using the units given by `unitString` provided they are compatible with the current units.

`channel = ds.getChannel(__, 'filter', filterType)` Applies a filter to the channel data to remove outliers from the channel data.

# Input Arguments #

## ChannelName ##
String indicating one of the channels logged by the datasource. For a list of all channels logged by the datasource run: `ds.getEntry.Channel`

## unitString ##
Datamaster uses the python module [Pint](http://pint.readthedocs.io) for unit conversion which can convert between all standard SI units and most imperial units. Additionally base units can be combined using division, multiplication or exponents. For example both `W` or `J/s` can be used to indicate watts. A full list of the available unit can be found [here](https://github.com/hgrecco/pint/blob/master/pint/default_en.txt)

### Example ###
```matlab
%Get Engine RPM in RPM
ds.getChannel('Engine_RPM', 'unit', 'rpm')

%In rad/s
ds.getChannel('Engine_RPM', 'unit', 'rad/s')

%In rad/hr
ds.getChannel('Engine_RPM', 'unit', 'rad/hr')
```

## filterType ##
By default `ds.getChannel` applies no filter to the channel data, however filters can be applied to remove spikes from recorded data in a non-destructive manner.

| filterType| Description | More Information 	|
|---|---|---|
| `none`	| No filter is applied	||
| `median`  | Replaces values with the median of the surrounding values | [medfilt1](https://www.mathworks.com/help/signal/ref/medfilt1.html)	|
| `hampel`	| Replaces values with the median of the surrounding values, if the value is more than 3 standard deviations away from the median  | [hampel](https://www.mathworks.com/help/signal/ref/hampel.html) |

# Channel Structure #
Each Channel structure contains the following fields:

| Field | Description 																	|
|-------|-------------------------------------------------------------------------------|
| Value | Numerical array of sensor readings recorded by the data logger 				|
| Time 	| Time in seconds since the start of logging when each sensor reading was taken	|
| Unit 	| Units used for the values stored in Value 									|