---
layout: page
title: CouchDB connector
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/databases/couchdb/couchdb-connector/
metadesc: Establishes connections to a database of a CouchDB server.
ObjGroup: Databases
ObjCatName: 
ObjName: CouchDB connector
ObjClass: com.twinsoft.convertigo.beans.connectors.CouchDbConnector
ObjIcon: /images/beans/connectors/images/couchdbconnector_color_32x32.png
topnav: topnavobj
---
##### Establishes connections to a database of a CouchDB server.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Couch Password | String | standard | Sets the CouchDB password used by this connector.<br/>*PostSession* can select different CouchDB credentials for the current connector context. *GetSession* reads the current CouchDB user information.
Couch Username | String | standard | Sets the CouchDB user name used by this connector.<br/>*PostSession* can select different CouchDB credentials for the current connector context. *GetSession* reads the current CouchDB user information.
Database name | String | standard | Defines the name of the default database to use, if one.
Is HTTPS | boolean | standard | Uses HTTPS when enabled. The default is off. Set **Port** to the port where your CouchDB server or proxy accepts HTTPS.
JSON use type attributes  | boolean | standard | Preserves type information when converting between CouchDB JSON and transaction XML.<br/>With `true` (default), Convertigo adds `type` attributes when converting a JSON response to XML. It also reads these attributes when converting XML variables to JSON, for example to distinguish an array, a string, a number, a boolean or `null`.<br/><br/>The types are `object`, `array`, `string`, `boolean`, `null`, `integer`, `long`, `double` and `float`. Keep this option to preserve complex JSON structures when you post them to the connector.
Port | int | standard | Sets the CouchDB port. The default is `5984`.
Secure Database | boolean | standard | Adds the `admin` role to the CouchDB database security settings.<br/>During project synchronization, this option adds the `admin` role to both `admins.roles` and `members.roles` in the named CouchDB database's `_security` document. CouchDB then denies anonymous direct access to this database. Other configured members remain in place. The default is `false`. Configure client replication separately on the FullSync connector.
Server | String | standard | Sets the CouchDB host name or IP address. The default is `127.0.0.1`.
Billing Java class | String | expert | Sets the Java class used for billing.<br/>Enter the fully qualified name of an `AbstractBiller` implementation with a public no-argument constructor, available to the engine.
Carioca authentication | boolean | expert | Defines whether the connector requires a Carioca authentication.<br/>Set to `true` if you require that only Carioca-authenticated users be able to use this connector.
End transaction | String | expert | Selects a cleanup transaction to run when the server removes a context.<br/>When a context ends in server mode, Convertigo runs this transaction for each connector the context opened and that has an end transaction configured. Use it for cleanup such as closing a remote application session.
