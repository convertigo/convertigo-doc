---
layout: page
title: Design document
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/databases/couchdb/design-document/
metadesc: Defines a CouchDB design document.    A  Design document  is a special CouchDB document which helps querying a CouchDB database.  Store views, filters
ObjGroup: Databases
ObjCatName: 
ObjName: Design document
ObjClass: com.twinsoft.convertigo.beans.couchdb.DesignDocument
ObjIcon: /images/beans/couchdb/images/designdocument_color_32x32.png
topnav: topnavobj
---
##### Defines a CouchDB design document.

A **Design document** is a special CouchDB document which helps querying a CouchDB database.

Store views, filters, update functions and a document validation function here. Project synchronization publishes the design document to the connector database. For FullSync, supported clients can query a local view after its design document has been pulled.

Views can also be queried on the server side by using  the **GetView** transaction.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
_id | String | standard | The document's identifier in the CouchDB database.
_rev | String | standard | The document's revision in the CouchDB database.
