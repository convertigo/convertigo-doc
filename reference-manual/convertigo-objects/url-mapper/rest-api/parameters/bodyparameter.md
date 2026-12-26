---
layout: page
title: BodyParameter
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/url-mapper/rest-api/parameters/bodyparameter/
metadesc: Reads the full request body of a POST or PUT operation.    A request can have one body parameter. It can coexist with path and header parameters. Choo
ObjGroup: URL Mapper
ObjCatName: parameters
ObjName: BodyParameter
ObjClass: com.twinsoft.convertigo.beans.rest.BodyParameter
ObjIcon: /images/beans/rest/images/bodyparameter_color_32x32.png
topnav: topnavobj
---
##### Reads the full request body of a POST or PUT operation.

A request can have one body parameter. It can coexist with path and header parameters. Choose **Input content** to control decoding: **Json** (default), **Xml**, **Use header specific** or **Do not convert** for the raw text. Decoded nodes can be used as a source in a sequence.

Set **Model reference** to describe the body in the API definition.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Default value | Object | standard | Sets the fallback value used when the operation finds no supplied value.
Input content | DataContent | standard | Selects how to decode a body parameter.<br/>**Json** converts a JSON object to XML nodes, that the steps of a target sequence can use as a source. **Xml** parses the XML document, for the same use. **Use header specific** selects the decoder from `Content-Type` and attempts XML if that header is missing. **Do not convert** passes the body as UTF-8 text. Use a multipart form file parameter for binary uploads.
Input type | String | standard | Sets the parameter type for the generated API definition.<br/>For a body parameter the type is **Model**. Use **Model reference** to describe the body schema. For a multipart form upload, use **File**. The other types describe scalar values in the API definition.
Mapped variable name | String | standard | Sets the name of the variable that receives the value.<br/>Leave it empty to use the parameter name. Set it when the public parameter and the target variable have different names.
Model reference | String | standard | References a schema for the request body in the API definition.<br/>Use a schema from the URL Mapper **Models** property or a generated schema reference. This setting documents the body and does not change how it is decoded.
isArray | Boolean | standard | Describes the parameter as an array in the generated API definition.<br/>This setting does not split a comma-separated value into separate values in the target requestable.
isExposed | Boolean | standard | Controls whether query, header and form parameters appear in the generated API definition.<br/>The default is `true`. Turning this off does not prevent the operation from reading a supplied value. Path parameters always appear in the definition.
isRequired | Boolean | standard | Makes an exposed parameter mandatory when matching an operation.<br/>The default is `false`. A missing required query parameter, form field or header prevents that operation from matching, even if a default value is configured. Path parameters are always required. A file parameter marked required selects a multipart request, so check that the required file was supplied in the target requestable.
