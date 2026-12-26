---
layout: page
title: PostOperation
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/url-mapper/rest-api/operations/postoperation/
metadesc: Runs the target requestable for an HTTP POST request matching the path.    Choose a body parameter to pass the entire payload, or use form and query p
ObjGroup: URL Mapper
ObjCatName: operations
ObjName: PostOperation
ObjClass: com.twinsoft.convertigo.beans.rest.PostOperation
ObjIcon: /images/beans/rest/images/postoperation_color_32x32.png
topnav: topnavobj
---
##### Runs the target requestable for an HTTP POST request matching the path.

Choose a body parameter to pass the entire payload, or use form and query parameters for individual values. Both styles can use path and header parameters.

- To choose the requestable, drag and drop a sequence or a transaction on the operation, or edit **Target requestable**.
- To pass a request value to one of its variables, right-click the operation, choose **New** and a parameter type.
- To choose an HTTP status code, add a response in the same way.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Output content | OutputContent | standard | Sets the response format. The default is **Json**.<br/>Choose **Xml** for the XML response, **Binary** to stream a top-level attachment, or **Convertigo Xml (XSL)** to use the XSL transformation of the target requestable. **Use header specific** returns JSON when the `Accept` header is absent or matches JSON, and XML otherwise.
Target requestable | String | standard | Sets the sequence or transaction that the operation runs.<br/>Use `Project.Sequence` for a sequence or `Project.Connector.Transaction` for a transaction.
Terminate session | boolean | expert | Uses a request-scoped session when enabled. The default is `true`.<br/>By default each call has an in-memory session that ends with the request. Set this property to `false` to use the ordinary HTTP session and retain state across calls.
