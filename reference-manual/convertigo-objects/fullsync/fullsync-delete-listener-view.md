---
layout: page
title: FullSync Delete Listener View
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/fullsync/fullsync-delete-listener-view/
metadesc: Runs a sequence for deleted documents selected by a view during a FullSync push.    Before forwarding the deletion batch, the listener queries the vie
ObjGroup: FullSync
ObjCatName: 
ObjName: FullSync Delete Listener View
ObjClass: com.twinsoft.convertigo.beans.couchdb.FullSyncDeleteViewListener
ObjIcon: /images/beans/couchdb/images/fullsynclistener_color_32x32.png
topnav: topnavobj
---
##### Runs a sequence for deleted documents selected by a view during a FullSync push.

Before forwarding the deletion batch, the listener queries the view for the current documents. The view must emit `doc._id` as the key: `emit(doc._id, ...)`.

The sequence runs asynchronously. It receives the matched pre-deletion content with the deletion revision in a multi-valued variable named `doc`, one XML node per document.

Use it to repeat the deletions made on devices in your back-end applications. The view chooses the documents, for example those of one type. In the sequence, iterate on `doc` to handle each document.


Property | Type | Category | Description
--- | --- | --- | ---
Chunk size | int | standard | Sets the number of input documents processed per batch. The default is 10. Large pushes can invoke the sequence several times. A value of zero or less disables the listener.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the listener is active.
Sequence | String | standard | Selects the sequence to run for matching pushed documents. Give the sequence a multi-valued variable named `doc` to receive the documents as XML nodes.
View | String | standard | Selects the CouchDB view to query with the pushed document IDs. The view must emit `doc._id` as its key, for example `emit(doc._id, null)`.
