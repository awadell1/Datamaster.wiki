# Description #
`dm = Datamaster` Returns a handle to Datamaster and reports the current branch and remote via the console. The Datamaster object controls access to datasources stored in the datastore and information in the master directory.


# Related Classes #
|	Class 						|							Description									   |
|-------------------------------|--------------------------------------------------------------------------|
| [`DataReporter`](DataReporter)| Used to import MoTeC Log files stored on Google Drive into the datastore |
| [`datasource`](datasource)	| Used for accessing channel data and detail fields stored in a datasource |


# Access Methods #
Access methods are used to get information stored in the Master Directory

| 	Method 											|							Description 												|
|---------------------------------------------------|---------------------------------------------------------------------------------------|
| [`dm.getDatasource`](getDatasource)				| Returns datasources from the datastore meeting the search criteria 					|
| [`dm.getEntry`](getEntry)							| Returns entries in the master directory of datasource matching the search criteria 	|
| [`dm.allLogged`](allLogged)						| Returns a list of all of the channels/ details that have been logged by datasources	|

# Static Methods #
Static Methods are used to get information about Datamaster

| 	Method 											|							Description 												|
|---------------------------------------------------|---------------------------------------------------------------------------------------|
| [`Datamaster.colormap`](colormap) 				| Custom colormaps designed for use with Datamaster plots								|
| [`Datamaster.getPath`](getPath)					| Returns the path to the Datamaster source code folder									|
| [`Datamaster.getConfigSetting`](getConfigSetting)	| Function for extracting settings from configuration files 							|