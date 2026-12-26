---
layout: page
title: Json Index
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/databases/couchdb/json-index/
metadesc: Defines a CouchDB Mango index for queries such as PostFind.    Project synchronization registers the index in CouchDB under a design document named  i
ObjGroup: Databases
ObjCatName: 
ObjName: Json Index
ObjClass: com.twinsoft.convertigo.beans.couchdb.JsonIndex
ObjIcon: /images/beans/couchdb/images/jsonindex_color_32x32.png
topnav: topnavobj
---
##### Defines a CouchDB Mango index for queries such as PostFind.

Project synchronization registers the index in CouchDB under a design document named `index_` followed by the project name. Use the same design document and index name to suggest it in *PostFind*.


Property | Type | Category | Description
--- | --- | --- | ---
Ascending | boolean | standard | Sets the sort direction of every index field. The default is ascending.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Fields | XMLVector | standard | Lists the field names in the index, in order. A nested field is written with dots, such as `person.name`.
