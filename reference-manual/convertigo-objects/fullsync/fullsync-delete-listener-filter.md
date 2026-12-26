---
layout: page
title: FullSync Delete Listener Filter
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/fullsync/fullsync-delete-listener-filter/
metadesc: Runs a sequence for deleted documents selected by a changes filter during a FullSync push.    Before forwarding the deletion batch, the listener queri
ObjGroup: FullSync
ObjCatName: 
ObjName: FullSync Delete Listener Filter
ObjClass: com.twinsoft.convertigo.beans.couchdb.FullSyncDeleteFilterListener
ObjIcon: /images/beans/couchdb/images/fullsynclistener_color_32x32.png
topnav: topnavobj
---
##### Runs a sequence for deleted documents selected by a changes filter during a FullSync push.

Before forwarding the deletion batch, the listener queries the changes filter for the current documents. The built-in `_doc_ids` filter limits the result to the pending deletion IDs.

The sequence runs asynchronously. It receives the matched pre-deletion content with the deletion revision in a multi-valued variable named `doc`, one XML node per document.

Use it to repeat the deletions made on devices in your back-end applications. The filter chooses the documents, for example those of one type. In the sequence, iterate on `doc` to handle each document.


Property | Type | Category | Description
--- | --- | --- | ---
Chunk size | int | standard | Sets the number of input documents processed per batch. The default is 10. Large pushes can invoke the sequence several times. A value of zero or less disables the listener.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Filter | String | standard | Selects a CouchDB changes filter.<br/>The default `_doc_ids` filter matches all the documents of the current batch. A custom filter must first check that `doc._id` is among the `doc_ids` of the request body, then apply its own condition. For example:<br/><br/>`function (doc, req) { var doc_ids = JSON.parse(req.body)["doc_ids"]; return doc_ids.indexOf(doc._id) != -1 && doc.type == "order"; }`
Is active | boolean | standard | Defines whether the listener is active.
Sequence | String | standard | Selects the sequence to run for matching pushed documents. Give the sequence a multi-valued variable named `doc` to receive the documents as XML nodes.
