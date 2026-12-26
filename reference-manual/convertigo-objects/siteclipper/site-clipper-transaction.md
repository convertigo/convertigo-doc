---
layout: page
title: Site Clipper transaction
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/siteclipper/site-clipper-transaction/
metadesc: Defines a transaction for a  Site Clipper connector .    A  Site Clipper transaction  allows Convertigo to connect to a remote web server hosted at th
ObjGroup: SiteClipper
ObjCatName: 
ObjName: Site Clipper transaction
ObjClass: com.twinsoft.convertigo.beans.transactions.SiteClipperTransaction
ObjIcon: /images/beans/transactions/images/siteclippertransaction_color_32x32.png
topnav: topnavobj
---
##### Defines a transaction for a *Site Clipper connector*.

A *Site Clipper transaction* allows Convertigo to connect to a remote web server hosted at the URL defined in **Target URL** property.

The transaction returns no data from the target server. It puts the URL for its parent connector in the `redirect_location` attribute of the output document. Use this URL to open the clipped page. This rewritten URL is an absolute URL pointing to the current Convertigo project, with a particular syntax:

- it starts with the usual project's path,
- it then specifies the Convertigo context and the *Site Clipper connector* to use,
- it ends with the `.siteclipper` extension,
- after the extension, the target resource URL is concatenated, replacing the '`://`' symbols after the target resource protocol, `http://` for example, by a '`/`' character.

This gives the following URL form:

`http://<convertigo_server_host>:<convertigo_server_port>/convertigo/projects/<project_name>/context=<context_name>,connector=<connector_name>.siteclipper/<target_resource_protocol>/<target_resource_host>/<target_resource_URI>`.The *Site Clipper connector* accessed thanks to this URL then relays all HTTP messages between the client and the target server.

To sum up, the *Site Clipper transaction* is used to initiate a site clipping process on a website, including the initialization of a context in the Convertigo server.

**Note:** See *Site Clipper connector* and all related objects (*Screen class*, criteria, extraction rules,etc.) documentation for more information on how to manipulate the relayed HTTP data for site clipping purpose.


Property | Type | Category | Description
--- | --- | --- | ---
Accessibility | Accessibility | standard | Controls external access and visibility for a sequence or transaction.<br/>- `Public` (default): External callers can invoke it if they meet its access requirements. It is listed in the Dashboard and exposed in the SOAP WSDL.<br/>- `Hidden`: External callers can invoke it if they know its address and meet its access requirements. The Dashboard lists it only for users who can view hidden or private requestables. The SOAP WSDL omits it.<br/>- `Private`: For internal or unfinished work. Run it from a *Call sequence* or *Call transaction* step, or in Studio. Over HTTP, the caller needs the private requestables role. The Dashboard lists it only for users with that role. The SOAP WSDL omits it.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Response timeout | long | standard | Sets the server execution timeout in seconds (default: 60).<br/>When the timeout is reached, the engine cancels the request and interrupts its worker. Code that ignores thread interrupts may still be running when the caller receives the timeout error. A SOAP caller receives it as a SOAP fault.<br/><br/>A value of 0 or less does not remove the limit: 60 seconds then apply. Studio waits up to 24 hours when the value is positive. On the server, progress from a row-streaming step renews the timeout. Time paused in the JavaScript debugger does not count toward the timeout.
Target URL | String | standard | Defines the URL of a remote website to be clipped by Convertigo.<br/>This property defines the URL to which connect when starting the site clipping process thanks to this transaction.
Add statistics to response | boolean | expert | Defines whether some statistics of execution of the transaction/sequence should be added as data in the transaction/sequence's response.<br/>If this property is set to `true`, the transaction/sequence response will be enhanced with the statistics data of its execution (total time for the request, time spent waiting for the mainframe, etc.).<br/><br/>**Note:** This property has nothing to do with the general property of the Convertigo engine **Insert statistics in the generated document** that can be edited in the *Configuration* page of the *Administration Console*.
Authenticated context required | boolean | expert | Requires an authenticated HTTP session to run the sequence or transaction.<br/>When set to `true`, the caller must have an authenticated user in the current HTTP session, for example after the *Set authenticated user* step. Other contexts that use the same session see the same authenticated user. The default is `false`.<br/><br/>Studio and administrators authorized to run private requestables can test a saved stub (`__stub` variable set to `true`) without authentication. A normal stub request follows the same authentication requirement as the target.
Authenticated user as cache key | boolean | expert | Defines whether the authenticated user should be used as cache key.<br/>When the cache is enabled (**Response lifetime** setting filled with a time-to-live), the **Authenticated user as cache key** property allows to specify to use the authenticated user ID from context/session as an additional key to the cache.<br/><br/>It would have as effect that two different identified users cannot retrieve the cached response of the other for the same request. Default value is `false`: the authenticated user is not used as cache key.
Call the biller | boolean | expert | Defines whether the billing management module should be called for each generated XML document.<br/>If this property is set to `true`, the applicable billing management module, defined thanks to the connector's billing class name property, is invoqued. **This parameter should never be changed** (Convertigo private use only).
Character set | String | expert | Defines the character set used for operations on the generated XML document (default: `UTF-8`).
Include certificate group | boolean | expert | Adds the HTTP connector's client certificate group to the cache key.<br/>Enable this if the remote server can return different responses for different client certificates. Convertigo uses the certificate store name if no group is configured. The default is `false`.
Secure connection required | boolean | expert | Defines whether the transaction/sequence should be called through a secured connection (e.g. HTTPS).<br/>Depending on the requester, if this property is set to `true`, the transaction/sequence must be accessed through a secure connection (e.g. HTTPS in case of HTTP access). Default value is `false` for a standard access to transactions/sequences.
