---
layout: page
title: UrlMapper
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/url-mapper/urlmapper/
metadesc: Maps REST URLs and HTTP methods to Convertigo requestables.    A project can have one URL Mapper. Each operation can run a sequence or a transaction i
ObjGroup: URL Mapper
ObjCatName: 
ObjName: UrlMapper
ObjClass: com.twinsoft.convertigo.beans.core.UrlMapper
ObjIcon: /images/beans/core/images/urlmapper_color_32x32.png
topnav: topnavobj
---
##### Maps REST URLs and HTTP methods to Convertigo requestables.

A project can have one URL Mapper. Each operation can run a sequence or a transaction in this project or in another project deployed on the server.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Models | String | standard | Defines named schemas for the API description.<br/>Enter a JSON object whose keys are model names and whose values are schema definitions in JSON Schema syntax. Reference a model from a body parameter or response to describe its structure in the API definition, from which the API console shows sample data. These schemas do not validate or transform the actual payload.
Path prefix  | String | standard | Sets an optional prefix for every path mapping in this mapper.<br/>It can hold the version of the API, so that a single change moves every path. Leave it empty to use the mapping paths as written. For example, with prefix `/v1` and mapping path `/accounts/{accountid}`, the resulting path under the REST endpoint is `/v1/accounts/{accountid}`.
