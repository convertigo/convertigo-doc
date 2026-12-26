---
layout: page
title: PostDocument
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/fullsync/document-transactions/postdocument/
metadesc: Creates a new named document, or creates a new revision of the existing document.    POST /{db}   Response Headers     ETag – Quoted new document’s re
ObjGroup: FullSync
ObjCatName: document-transactions
ObjName: PostDocument
ObjClass: com.twinsoft.convertigo.beans.transactions.couchdb.PostDocumentTransaction
ObjIcon: /images/beans/transactions/couchdb/images/postdocument_color_32x32.png
topnav: topnavobj
---
##### Creates a new named document, or creates a new revision of the existing document.

POST /{db}

**Response Headers:**

- ETag – Quoted new document’s revision
- Location – Document’s URI

**Response JSON Object:**

- **id** (string) – Document ID
- **ok** (boolean) – Operation status
- **rev** (string) – Revision info

**Status Codes:**

- 201 Created – Document created and stored on disk
- 202 Accepted – Document data accepted, but not yet stored on disk
- 400 Bad Request – Invalid database name
- 401 Unauthorized – Write privileges required
- 404 Not Found – Database doesn’t exist
- 409 Conflict – A Conflicting Document with same ID already exists

Any other defined variable passed to this transaction will be used as data to be posted to the database. You can pass any number of variables as key/values or even complex variables. They will be automatically converted to jSON objects in the database. The variable's **XSD simple** type attribute will be used to convert the data to correct jSON type.

Every properties of the form "Param xyz" or "Query xyz" can be overridden dynamically by declaring and using a "_use_xyz" variable. Those variables can be added using the right-click menu "Add variables for dynamic properties" of this transaction.


Property | Type | Category | Description
--- | --- | --- | ---
Accessibility | Accessibility | standard | Controls external access and visibility for a sequence or transaction.<br/>- `Public` (default): External callers can invoke it if they meet its access requirements. It is listed in the Dashboard and exposed in the SOAP WSDL.<br/>- `Hidden`: External callers can invoke it if they know its address and meet its access requirements. The Dashboard lists it only for users who can view hidden or private requestables. The SOAP WSDL omits it.<br/>- `Private`: For internal or unfinished work. Run it from a *Call sequence* or *Call transaction* step, or in Studio. Over HTTP, the caller needs the private requestables role. The Dashboard lists it only for users with that role. The SOAP WSDL omits it.
Acl Policy | FullSyncAclPolicy | standard | Controls how a FullSync write sets the document owner.<br/>- **From authenticated user** (default): uses the current session user when one is set.<br/>- **Anonymous (public)**: removes the owner field (`~c8oAcl`). Everyone can then sync the document, unless its group (`c8oGrp`) or the replication rules prevent it.<br/>- **Don't modify existing ACL**: passes through the owner field without applying an ACL policy.<br/>- **From _c8oAcl key**: uses the nonblank `_c8oAcl` value as the owner and removes that input field from the stored document.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Param json_base | String | standard | (string) – JSON use as a base for the document (js object). Optional
Param merge | String | standard | (string) – JSON used to specify special behavior of the 'merge' Policy. Optional<br/>In this strict JSON string, you can:<br/><br/>- **delete**: delete the target key.<br/>- **override**: replace the value of the target key, don't merge this.<br/>- **prepend**: prepend the value or the array in the existing array or value of the target key.<br/>- **append**: append the value or the array in the existing array or value of the target key.<br/><br/>A target key is the path of the object to reach, separated by the "_separator" (default is dot). The target key is the same for the 2 documents to merge.<br/><br/>Samples:<br/><br/>{"a.b.c": "override", "a.b.d": "delete"}<br/><br/>{"_separator": "+", "a+b+c": "override"}
Policy | CouchPostDocumentPolicy | standard | Defines the post policy<br/>Policy can be :<br/><br/>- **none**: no policy. In this case you will have to provide by yourself the revision ID of the document you want to update. Providing a wrong revision number will cause an error as stated in the CouchDB protocol.<br/>- **create**: a new entry will be created for this document even if the document id or revision is specified.<br/>- **override**: the document with the specified id will be replaced by this post data. Revision Number management is handled automatically.<br/>- **merge**: the documents with this specified id will be merged by this post data. All fields with the same name will hold new values, all new fields will be added. No fields are deleted.
Query batch | String | standard | (string) – Stores document in batch mode Possible values: ok. Optional
Response timeout | long | standard | Sets the server execution timeout in seconds (default: 60).<br/>When the timeout is reached, the engine cancels the request and interrupts its worker. Code that ignores thread interrupts may still be running when the caller receives the timeout error. A SOAP caller receives it as a SOAP fault.<br/><br/>A value of 0 or less does not remove the limit: 60 seconds then apply. Studio waits up to 24 hours when the value is positive. On the server, progress from a row-streaming step renews the timeout. Time paused in the JavaScript debugger does not count toward the timeout.
Update if changed | boolean | standard | For FullSync, skips an update when the existing document has the same content hash. The default is `false`.
Add statistics to response | boolean | expert | Defines whether some statistics of execution of the transaction/sequence should be added as data in the transaction/sequence's response.<br/>If this property is set to `true`, the transaction/sequence response will be enhanced with the statistics data of its execution (total time for the request, time spent waiting for the mainframe, etc.).<br/><br/>**Note:** This property has nothing to do with the general property of the Convertigo engine **Insert statistics in the generated document** that can be edited in the *Configuration* page of the *Administration Console*.
Authenticated context required | boolean | expert | Requires an authenticated HTTP session to run the sequence or transaction.<br/>When set to `true`, the caller must have an authenticated user in the current HTTP session, for example after the *Set authenticated user* step. Other contexts that use the same session see the same authenticated user. The default is `false`.<br/><br/>Studio and administrators authorized to run private requestables can test a saved stub (`__stub` variable set to `true`) without authentication. A normal stub request follows the same authentication requirement as the target.
Authenticated user as cache key | boolean | expert | Defines whether the authenticated user should be used as cache key.<br/>When the cache is enabled (**Response lifetime** setting filled with a time-to-live), the **Authenticated user as cache key** property allows to specify to use the authenticated user ID from context/session as an additional key to the cache.<br/><br/>It would have as effect that two different identified users cannot retrieve the cached response of the other for the same request. Default value is `false`: the authenticated user is not used as cache key.
Call the biller | boolean | expert | Defines whether the billing management module should be called for each generated XML document.<br/>If this property is set to `true`, the applicable billing management module, defined thanks to the connector's billing class name property, is invoqued. **This parameter should never be changed** (Convertigo private use only).
Character set | String | expert | Defines the character set used for operations on the generated XML document (default: `UTF-8`).
Include certificate group | boolean | expert | Adds the HTTP connector's client certificate group to the cache key.<br/>Enable this if the remote server can return different responses for different client certificates. Convertigo uses the certificate store name if no group is configured. The default is `false`.
Response client cache | boolean | expert | Controls whether Convertigo sends HTTP headers that prevent client caching.<br/>When set to `false` (default), HTTP text responses include the `no-store` and `no-cache` cache directives. When set to `true`, Convertigo omits its default no-cache directives and the client applies its normal HTTP caching rules.<br/><br/>Use **Response lifetime** to configure the engine response cache separately.
Response lifetime | String | expert | Sets when a response in the engine cache expires.<br/>Leave this property empty (the default) to turn off response caching for this sequence or transaction. If caching is enabled on the engine, it can reuse an unexpired response for a request with the same cache key.<br/><br/>- `absolute,<seconds>`: Expires that many seconds after the response is generated.<br/>- `daily,hh:mm:ss`: Expires at the next occurrence of that time.<br/>- `weekly,hh:mm:ss,w`: Expires at the next occurrence of that time on weekday `w` (Sunday is 1, Saturday is 7).<br/>- `monthly,hh:mm:ss,d`: Expires at that time on day `d` of the month. Use a day from 1 through 28 if you need that day in every month.<br/>- `always`: Sets the expiry to 24 hours from the current time.<br/><br/>Calendar times use the server time zone. The response lifetime editor includes a generator. Use the **Cache key** property of request variables to choose the values that identify a cached response.
Secure connection required | boolean | expert | Defines whether the transaction/sequence should be called through a secured connection (e.g. HTTPS).<br/>Depending on the requester, if this property is set to `true`, the transaction/sequence must be accessed through a secure connection (e.g. HTTPS in case of HTTP access). Default value is `false` for a standard access to transactions/sequences.
Style sheet | int | expert | Defines how the XML returned by the transaction has to be processed by XSLT.<br/>This property can take the following values:<br/><br/>- `None`: Do not process with XSLT. Usual setting for web services (SOAP or REST) where plain XML data is to be returned.<br/>- `From transaction`: Use the XSL style sheet attached to the transaction. When used, make sure a style sheet object is added to the transaction.<br/>- `From last detected screen class`: Use XSL style sheet attached to the last detected screen class (in case of a transaction with screen classes).<br/><br/>Transactions using sheets from last detected screen class are mainly used in Web Clipping or Legacy Publishing projects.
