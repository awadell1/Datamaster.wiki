# Syntax #
` [R1, R2, ..] = ds.mapReduce(mapFun, reduceFun) `

` [R1, R2, ..] = ds.mapReduce(mapFun, reduceFun, channels) `

# Description #
` [R1, R2, ..] = ds.mapReduce(mapFun, reduceFun) `
Applies `mapFun` to each datasource contained in `ds` and then applies `reduceFun` to the combined results from `mapFun`

***
` [R1, R2, ..] = ds.mapReduce(___, channels) `
Required channels can be passed as using a single string (For one channel) or a cell array of strings (for multiple channels). `mapReduce` will then only process the datasources in `ds` with all of the required channels.

# Input Arguments #
## `mapFun` ##
Function handle to map function. `mapFun` receives a single datasource from the input set `ds` and returns one or more results. 

An example template for a map function is
```matlab
function [R1, R2] = mapFun(ds)

%Do some calculations on the supplied datasource 
R1 = SomeFunction(Channel Data from ds);
R2 = SomeOtherFunction(Channel Data from ds);

end
``` 

## `reduceFun` ##
Function handle to reduce function. `reduceFun` takes a number of cell array inputs equal to the number of outputs of `mapFun` and returns one or more outputs.

An example template for a reduce function is
```matlab
function [R1_Out, R2_Out, R3_Out] = reduceFun(R1, R2)

%Do some calculations on the supplied datasource 
R1_Out = SomeFunction(R1);
R2_Out = SomeOtherFunction(R2);
R3_Out = AnotherFunction(R1, R2);

end
```

# Output Arguments #
`mapReduce` will return the one or more arguments (`[R1, R2, ...]`) returned by `reduceFun` exactly.

