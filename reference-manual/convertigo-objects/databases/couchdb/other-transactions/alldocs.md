---
layout: page
title: AllDocs
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/databases/couchdb/other-transactions/alldocs/
metadesc: Returns a JSON structure of all of the documents in a given database. The information is returned as a JSON structure containing meta information abou
ObjGroup: Databases
ObjCatName: other-transactions
ObjName: AllDocs
ObjClass: com.twinsoft.convertigo.beans.transactions.couchdb.AllDocsTransaction
ObjIcon: /images/beans/transactions/couchdb/images/alldocs_color_32x32.png
topnav: topnavobj
---
##### Returns a JSON structure of all of the documents in a given database. The information is returned as a JSON structure containing meta information about the return structure, including a list of all documents and basic contents, consisting the ID, revision and key.

GET /{db}/_all_docs

**Response Headers:**

- ETag – Response signature

**Response JSON Object:**

- **offset** (number) – Offset where the document list started
- **rows** (array) – Array of view row objects. By default the information returned contains only the document ID and revision
- **total_rows** (number) – Number of documents in the database/view
- **update_seq** (number) – Current update sequence for the database

**Status Codes:**

- 200 OK – Request completed successfully

Every properties of the form "Param xyz" or "Query xyz" can be overridden dynamically by declaring and using a "_use_xyz" variable. Those variables can be added using the right-click menu "Add variables for dynamic properties" of this transaction.


Property | Type | Category | Description
--- | --- | --- | ---
Accessibility | Accessibility | standard | Controls external access and visibility for a sequence or transaction.<br/>- `Public` (default): External callers can invoke it if they meet its access requirements. It is listed in the Dashboard and exposed in the SOAP WSDL.<br/>- `Hidden`: External callers can invoke it if they know its address and meet its access requirements. The Dashboard lists it only for users who can view hidden or private requestables. The SOAP WSDL omits it.<br/>- `Private`: For internal or unfinished work. Run it from a *Call sequence* or *Call transaction* step, or in Studio. Over HTTP, the caller needs the private requestables role. The Dashboard lists it only for users with that role. The SOAP WSDL omits it.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Param db | String | standard | Sets the target database. On a CouchDB connector, the default is the connector's database. A FullSync connector always uses its own database name.
Query conflicts | String | standard | (boolean) – Includes conflicts information in response. Ignored if include_docs isn’t true. Default is false
Query descending | String | standard | (boolean) – Return the documents in descending by key order. Default is false
Query endkey | String | standard | (string) – Stop returning records when the specified key is reached. Optional
Query endkey_docid | String | standard | (string) – Stop returning records when the specified document ID is reached. Optional
Query include_docs | String | standard | (boolean) – Include the associated document with each row. Default is false
Query inclusive_end | String | standard | (boolean) – Specifies whether the specified end key should be included in the result. Default is true
Query key | String | standard | (string) – Return only documents that match the specified key. Optional
Query keys | String | standard | (json-array) – Return only documents where the key matches one of the keys specified in the array. Optional
Query limit | String | standard | (number) – Limit the number of the returned documents to the specified number. Optional
Query skip | String | standard | (number) – Skip this number of records before starting to return the results. Default is 0
Query sorted | String | standard | (boolean) – Sort returned rows. Setting this to false offers a performance boost. The total_rows and offset fields are not available when this is set to false. Default is true
Query stable | String | standard | (boolean) – Whether or not the view results should be returned from a stable set of shards. Default is false
Query stale | String | standard | (string) – Allow the results from a stale view to be used. Supported values: ok and update_after. Optional
Query startkey | String | standard | (string) – Return records starting with the specified key. Optional
Query startkey_docid | String | standard | (string) – Return records starting with the specified document ID. Optional
Query update_seq | String | standard | (boolean) – Response includes an update_seq value indicating which sequence id of the database the view reflects. Default is false
Response timeout | long | standard | Sets the server execution timeout in seconds (default: 60).<br/>When the timeout is reached, the engine cancels the request and interrupts its worker. Code that ignores thread interrupts may still be running when the caller receives the timeout error. A SOAP caller receives it as a SOAP fault.<br/><br/>A value of 0 or less does not remove the limit: 60 seconds then apply. Studio waits up to 24 hours when the value is positive. On the server, progress from a row-streaming step renews the timeout. Time paused in the JavaScript debugger does not count toward the timeout.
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
