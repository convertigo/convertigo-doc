---
layout: page
title: FullSync Update Listener View
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/fullsync/fullsync-update-listener-view/
metadesc: Runs a sequence for documents selected by a view after a FullSync push.    The listener queries the view with the IDs of newly created or updated docu
ObjGroup: FullSync
ObjCatName: 
ObjName: FullSync Update Listener View
ObjClass: com.twinsoft.convertigo.beans.couchdb.FullSyncListener
ObjIcon: /images/beans/couchdb/images/fullsynclistener_color_32x32.png
topnav: topnavobj
---
##### Runs a sequence for documents selected by a view after a FullSync push.

The listener queries the view with the IDs of newly created or updated documents. The view must emit `doc._id` as the key: `emit(doc._id, ...)`. It is queried with reduction disabled.

Declare a multi-valued input variable named `doc` in the sequence. Each item is an XML node for one matching document. The sequence runs asynchronously and can be called several times for one push.

Use it to apply the changes made on devices in your back-end applications. The view chooses the documents, for example those of one type. In the sequence, iterate on `doc` to handle each document.


Property | Type | Category | Description
--- | --- | --- | ---
Chunk size | int | standard | Sets the number of input documents processed per batch. The default is 10. Large pushes can invoke the sequence several times. A value of zero or less disables the listener.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the listener is active.
Sequence | String | standard | Selects the sequence to run for matching pushed documents. Give the sequence a multi-valued variable named `doc` to receive the documents as XML nodes.
View | String | standard | Selects the CouchDB view to query with the pushed document IDs. The view must emit `doc._id` as its key, for example `emit(doc._id, null)`.
