---
layout: page
title: OperationResponse
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/url-mapper/rest-api/responses/operationresponse/
metadesc: Selects an HTTP status code from the XML output of a sequence or transaction.    The first response whose XPath selects at least one node supplies the
ObjGroup: URL Mapper
ObjCatName: responses
ObjName: OperationResponse
ObjClass: com.twinsoft.convertigo.beans.rest.OperationResponse
ObjIcon: /images/beans/rest/images/operationresponse_color_32x32.png
topnav: topnavobj
---
##### Selects an HTTP status code from the XML output of a sequence or transaction.

The first response whose XPath selects at least one node supplies the status code, such as `401`. An empty XPath does not match. If no rule matches, normal output uses status `200` unless the requestable sets a custom status.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Model reference | String | standard | References a schema for the response body in the API definition.<br/>The response body still comes from the target requestable and the operation output format.
Status code | String | standard | Sets the numeric HTTP status for a matching response and its code in the API definition. The default is `200`.
Status text | String | standard | Describes this response in the generated API definition.
XPath condition | String | standard | Tests for nodes in the XML output of the target requestable.<br/>Enter an XPath that selects nodes, such as `//businessError`. Use a predicate to filter nodes by value. For example, `//item[@state="missing"]` matches a missing item.
