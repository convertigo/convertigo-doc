---
layout: page
title: PathMapping
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/url-mapper/rest-api/mappings/pathmapping/
metadesc: Groups the HTTP operations for one path pattern.    Add at most one operation for each HTTP method. The mapper prepends its prefix before matching the
ObjGroup: URL Mapper
ObjCatName: mappings
ObjName: PathMapping
ObjClass: com.twinsoft.convertigo.beans.rest.PathMapping
ObjIcon: /images/beans/rest/images/pathmapping_color_32x32.png
topnav: topnavobj
---
##### Groups the HTTP operations for one path pattern.

Add at most one operation for each HTTP method. The mapper prepends its prefix before matching the request: with prefix `/v1`, the path `/accounts/{accountid}` is called at `/v1/accounts/{accountid}`.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Mapping path | String | standard | Sets the path pattern under the mapper prefix.<br/>The default is `/`. Use braces for a named segment, for example `/accounts/{accountid}`. A named segment matches one nonempty part of the path and its value is passed to the target requestable.
