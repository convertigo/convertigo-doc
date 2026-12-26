---
layout: page
title: FormParameter
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/url-mapper/rest-api/parameters/formparameter/
metadesc: Reads a form field from the body of a POST or PUT operation.    Use  application/x-www-form-urlencoded  for ordinary fields or  multipart/form-data  f
ObjGroup: URL Mapper
ObjCatName: parameters
ObjName: FormParameter
ObjClass: com.twinsoft.convertigo.beans.rest.FormParameter
ObjIcon: /images/beans/rest/images/formparameter_color_32x32.png
topnav: topnavobj
---
##### Reads a form field from the body of a POST or PUT operation.

Use `application/x-www-form-urlencoded` for ordinary fields or `multipart/form-data` for uploads. When an uploaded file is supplied, the mapped value is its temporary path on the server. Copy the file during the request if you need to keep it.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Default value | Object | standard | Sets the fallback value used when the operation finds no supplied value.
Input type | String | standard | Sets the parameter type for the generated API definition.<br/>For a body parameter the type is **Model**. Use **Model reference** to describe the body schema. For a multipart form upload, use **File**. The other types describe scalar values in the API definition.
Mapped variable name | String | standard | Sets the name of the variable that receives the value.<br/>Leave it empty to use the parameter name. Set it when the public parameter and the target variable have different names.
isArray | Boolean | standard | Describes the parameter as an array in the generated API definition.<br/>This setting does not split a comma-separated value into separate values in the target requestable.
isExposed | Boolean | standard | Controls whether query, header and form parameters appear in the generated API definition.<br/>The default is `true`. Turning this off does not prevent the operation from reading a supplied value. Path parameters always appear in the definition.
isMultivalued | Boolean | standard | Declares that the parameter can have several values.<br/>You can then set several default values. The generated API describes this parameter as an array. In Swagger 2, this setting describes repeated values, while **isArray** alone describes comma-separated values.
isRequired | Boolean | standard | Makes an exposed parameter mandatory when matching an operation.<br/>The default is `false`. A missing required query parameter, form field or header prevents that operation from matching, even if a default value is configured. Path parameters are always required. A file parameter marked required selects a multipart request, so check that the required file was supplied in the target requestable.
