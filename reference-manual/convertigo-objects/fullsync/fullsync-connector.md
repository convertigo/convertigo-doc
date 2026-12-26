---
layout: page
title: FullSync connector
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/fullsync/fullsync-connector/
metadesc: Establishes connections to the NoSQL CouchDB database for FullSync.    A FullSync connector uses the FullSync database service configured in the engin
ObjGroup: FullSync
ObjCatName: 
ObjName: FullSync connector
ObjClass: com.twinsoft.convertigo.beans.connectors.FullSyncConnector
ObjIcon: /images/beans/connectors/images/fullsyncconnector_color_32x32.png
topnav: topnavobj
---
##### Establishes connections to the NoSQL CouchDB database for FullSync.

A FullSync connector uses the FullSync database service configured in the engine settings. The connector name is also the database name. The database parameter of an inherited CouchDB transaction cannot select a different database on this connector. One way to use FullSync is:

- Having a Sequence to call some back end data source and read data
- Use the FullSync Connector to write data to the CouchDB server by using a PostBulkDocuments or a PostDocument transaction
- Having this data to be replicated to the mobile Device thanks to the replication protocol
- On the mobile device the user can modify and update local data
- Data is replicated back to the CouchDB server
- A FullSync listener will call an Update sequence with all the updated data
- This sequence is responsible to update data in the back end system.


Property | Type | Category | Description
--- | --- | --- | ---
Anonymous Replication | FullSyncAnonymousReplication | standard | Controls whether an unauthenticated client can pull documents.<br/>`deny` (the default for new connectors) requires authentication. `allow` permits anonymous pull for documents visible to that client. **Replication Access** and document access rules still apply.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
JSON use type attributes  | boolean | standard | Preserves type information when converting between CouchDB JSON and transaction XML.<br/>With `true` (default), Convertigo adds `type` attributes when converting a JSON response to XML. It also reads these attributes when converting XML variables to JSON, for example to distinguish an array, a string, a number, a boolean or `null`.<br/><br/>The types are `object`, `array`, `string`, `boolean`, `null`, `integer`, `long`, `double` and `float`. Keep this option to preserve complex JSON structures when you post them to the connector.
Replication Access | FullSyncReplicationAccess | standard | Allow bidirectional replication, pull only, or deny client access through the FullSync replication endpoint.<br/>With `allow` (default), the clients (PouchDB, Couchbase Lite) can pull and push documents through the `/fullsync/` endpoint, according to the documents ACL.<br/><br/>With `pullOnly`, clients can pull documents and attachments according to the documents ACL, but cannot push document creations, updates or deletions. Replication checkpoints (`_local` documents) remain writable so that synchronization can resume.<br/><br/>With `deny`, the database is only used by the server: it stays available to the transactions of this connector, but it is not reachable through the `/fullsync/` endpoint (the administration FullSync tools keep their access).<br/><br/>This property does not restrict server-side connector transactions or the administration FullSync tools. The **Anonymous Replication** property still controls whether an unauthenticated session can pull documents.<br/><br/>When several connectors use the same database, the most restrictive setting applies: `deny` overrides `pullOnly`, which overrides `allow`. Restrictions on anonymous replication are combined independently.
Secure Database | boolean | standard | Adds the `admin` role to the CouchDB database security settings.<br/>During project synchronization, this option adds the `admin` role to both `admins.roles` and `members.roles` in the named CouchDB database's `_security` document. CouchDB then denies anonymous direct access to this database. Other configured members remain in place. The default is `false`. Configure client replication separately on the FullSync connector.
Billing Java class | String | expert | Sets the Java class used for billing.<br/>Enter the fully qualified name of an `AbstractBiller` implementation with a public no-argument constructor, available to the engine.
Carioca authentication | boolean | expert | Defines whether the connector requires a Carioca authentication.<br/>Set to `true` if you require that only Carioca-authenticated users be able to use this connector.
End transaction | String | expert | Selects a cleanup transaction to run when the server removes a context.<br/>When a context ends in server mode, Convertigo runs this transaction for each connector the context opened and that has an end transaction configured. Use it for cleanup such as closing a remote application session.
