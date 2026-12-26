---
layout: page
title: GetDocument
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/databases/couchdb/document-transactions/getdocument/
metadesc: Returns document by the specified docid from the specified db.    GET /{db}/{docid}   Response Headers     ETag – Double quoted document’s revision to
ObjGroup: Databases
ObjCatName: document-transactions
ObjName: GetDocument
ObjClass: com.twinsoft.convertigo.beans.transactions.couchdb.GetDocumentTransaction
ObjIcon: /images/beans/transactions/couchdb/images/getdocument_color_32x32.png
topnav: topnavobj
---
##### Returns document by the specified docid from the specified db.

GET /{db}/{docid}

**Response Headers:**

- ETag – Double quoted document’s revision token. Not available when retrieving conflicts-related information

**Response JSON Object:**

- **_id** (string) – Document ID
- **_rev** (string) – Revision MVCC token
- **_deleted** (boolean) – Deletion flag. Available if document was removed
- **_attachments** (object) – Attachment’s stubs. Available if document has any attachments
- **_conflicts**  (array) – List of conflicted revisions. Available if requested with conflicts=true query parameter
- **_deleted_conflicts** (array) – List of deleted conflicted revisions. Available if requested with deleted_conflicts=true query parameter
- **_local_seq** (number) – Document’s sequence number in current database. Available if requested with local_seq=true query parameter
- **_revs_info** (array) – List of objects with information about local revisions and their status. Available if requested with open_revs query parameter
- **_revisions** (object) – List of local revision tokens without. Available if requested with revs=true query parameter

**Status Codes:**

- 200 OK – Request completed successfully
- 304 Not Modified – Document wasn’t modified since specified revision
- 400 Bad Request – The format of the request or revision was invalid
- 401 Unauthorized – Read privilege required
- 404 Not Found – Document not found

Every properties of the form "Param xyz" or "Query xyz" can be overridden dynamically by declaring and using a "_use_xyz" variable. Those variables can be added using the right-click menu "Add variables for dynamic properties" of this transaction.


Property | Type | Category | Description
--- | --- | --- | ---
Accessibility | Accessibility | standard | Controls external access and visibility for a sequence or transaction.<br/>- `Public` (default): External callers can invoke it if they meet its access requirements. It is listed in the Dashboard and exposed in the SOAP WSDL.<br/>- `Hidden`: External callers can invoke it if they know its address and meet its access requirements. The Dashboard lists it only for users who can view hidden or private requestables. The SOAP WSDL omits it.<br/>- `Private`: For internal or unfinished work. Run it from a *Call sequence* or *Call transaction* step, or in Studio. Over HTTP, the caller needs the private requestables role. The Dashboard lists it only for users with that role. The SOAP WSDL omits it.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Param db | String | standard | Sets the target database. On a CouchDB connector, the default is the connector's database. A FullSync connector always uses its own database name.
Param docid | String | standard | Document ID
Query att_encoding_info | String | standard | (boolean) – Includes encoding information in attachment stubs if the particular attachment is compressed. Default is false
Query attachments | String | standard | (boolean) – Includes attachments bodies in response. Default is false
Query atts_since | String | standard | (array) – Includes attachments only since specified revisions. Doesn’t includes attachments for specified revisions. Optional
Query conflicts | String | standard | (boolean) – Includes information about conflicts in document. Default is false
Query deleted_conflicts | String | standard | (boolean) – Includes information about deleted conflicted revisions. Default is false
Query latest | String | standard | (boolean) – Forces retrieving latest “leaf” revision, no matter what rev was requested. Default is false
Query local_seq | String | standard | (boolean) – Includes last update sequence number for the document. Default is false
Query meta | String | standard | (boolean) – Includes conflict, deleted-conflict and revision information, equivalent to enabling `conflicts`, `deleted_conflicts` and `revs_info`. The default is `false`.
Query open_revs | String | standard | (array) – Retrieves documents of specified leaf revisions. Additionally, it accepts value as all to return all leaf revisions. Optional
Query rev | String | standard | (string) – Retrieves document of specified revision. Optional
Query revs | String | standard | (boolean) – Includes list of all known document revisions. Default is false
Query revs_info | String | standard | (boolean) – Includes detailed information for all known document revisions. Default is false
Response timeout | long | standard | Sets the server execution timeout in seconds (default: 60).<br/>When the timeout is reached, the engine cancels the request and interrupts its worker. Code that ignores thread interrupts may still be running when the caller receives the timeout error. A SOAP caller receives it as a SOAP fault.<br/><br/>A value of 0 or less does not remove the limit: 60 seconds then apply. Studio waits up to 24 hours when the value is positive. On the server, progress from a row-streaming step renews the timeout. Time paused in the JavaScript debugger does not count toward the timeout.
Add statistics to response | boolean | expert | Defines whether some statistics of execution of the transaction/sequence should be added as data in the transaction/sequence's response.<br/>If this property is set to `true`, the transaction/sequence response will be enhanced with the statistics data of its execution (total time for the request, time spent waiting for the mainframe, etc.).<br/><br/>**Note:** This property has nothing to do with the general property of the Convertigo engine **Insert statistics in the generated document** that can be edited in the *Configuration* page of the *Administration Console*.
Assigned XSD Complex type QName  | XmlQName | expert | Defines a global schema Complex type to assign as a type to the transaction XML response.<br/>This property allows to assign an XSD Complex type to the structured XML element generated by this transaction.
Authenticated context required | boolean | expert | Requires an authenticated HTTP session to run the sequence or transaction.<br/>When set to `true`, the caller must have an authenticated user in the current HTTP session, for example after the *Set authenticated user* step. Other contexts that use the same session see the same authenticated user. The default is `false`.<br/><br/>Studio and administrators authorized to run private requestables can test a saved stub (`__stub` variable set to `true`) without authentication. A normal stub request follows the same authentication requirement as the target.
Authenticated user as cache key | boolean | expert | Defines whether the authenticated user should be used as cache key.<br/>When the cache is enabled (**Response lifetime** setting filled with a time-to-live), the **Authenticated user as cache key** property allows to specify to use the authenticated user ID from context/session as an additional key to the cache.<br/><br/>It would have as effect that two different identified users cannot retrieve the cached response of the other for the same request. Default value is `false`: the authenticated user is not used as cache key.
Call the biller | boolean | expert | Defines whether the billing management module should be called for each generated XML document.<br/>If this property is set to `true`, the applicable billing management module, defined thanks to the connector's billing class name property, is invoqued. **This parameter should never be changed** (Convertigo private use only).
Character set | String | expert | Defines the character set used for operations on the generated XML document (default: `UTF-8`).
Include certificate group | boolean | expert | Adds the HTTP connector's client certificate group to the cache key.<br/>Enable this if the remote server can return different responses for different client certificates. Convertigo uses the certificate store name if no group is configured. The default is `false`.
Response client cache | boolean | expert | Controls whether Convertigo sends HTTP headers that prevent client caching.<br/>When set to `false` (default), HTTP text responses include the `no-store` and `no-cache` cache directives. When set to `true`, Convertigo omits its default no-cache directives and the client applies its normal HTTP caching rules.<br/><br/>Use **Response lifetime** to configure the engine response cache separately.
Response lifetime | String | expert | Sets when a response in the engine cache expires.<br/>Leave this property empty (the default) to turn off response caching for this sequence or transaction. If caching is enabled on the engine, it can reuse an unexpired response for a request with the same cache key.<br/><br/>- `absolute,<seconds>`: Expires that many seconds after the response is generated.<br/>- `daily,hh:mm:ss`: Expires at the next occurrence of that time.<br/>- `weekly,hh:mm:ss,w`: Expires at the next occurrence of that time on weekday `w` (Sunday is 1, Saturday is 7).<br/>- `monthly,hh:mm:ss,d`: Expires at that time on day `d` of the month. Use a day from 1 through 28 if you need that day in every month.<br/>- `always`: Sets the expiry to 24 hours from the current time.<br/><br/>Calendar times use the server time zone. The response lifetime editor includes a generator. Use the **Cache key** property of request variables to choose the values that identify a cached response.
Secure connection required | boolean | expert | Defines whether the transaction/sequence should be called through a secured connection (e.g. HTTPS).<br/>Depending on the requester, if this property is set to `true`, the transaction/sequence must be accessed through a secure connection (e.g. HTTPS in case of HTTP access). Default value is `false` for a standard access to transactions/sequences.
Style sheet | int | expert | Defines how the XML returned by the transaction has to be processed by XSLT.<br/>This property can take the following values:<br/><br/>- `None`: Do not process with XSLT. Usual setting for web services (SOAP or REST) where plain XML data is to be returned.<br/>- `From transaction`: Use the XSL style sheet attached to the transaction. When used, make sure a style sheet object is added to the transaction.<br/>- `From last detected screen class`: Use XSL style sheet attached to the last detected screen class (in case of a transaction with screen classes).<br/><br/>Transactions using sheets from last detected screen class are mainly used in Web Clipping or Legacy Publishing projects.
