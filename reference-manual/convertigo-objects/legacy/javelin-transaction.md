---
layout: page
title: Javelin transaction
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/legacy/javelin-transaction/
metadesc: Defines an emulator-based transaction.    As regards legacy applications, Convertigo's basic principle is to    navigate through legacy screens,  dete
ObjGroup: Legacy
ObjCatName: 
ObjName: Javelin transaction
ObjClass: com.twinsoft.convertigo.beans.transactions.JavelinTransaction
ObjIcon: /images/beans/transactions/images/javelintransaction_color_32x32.png
topnav: topnavobj
---
##### Defines an emulator-based transaction.

As regards legacy applications, Convertigo's basic principle is to:

- navigate through legacy screens,
- detect defined screen classes,
- extract legacy screen data in accordance with screen class-specific extraction rules,
- treat extracted data in order to generate an XML document structured as required.

This process defines the notion of transaction. A transaction can be defined as a series of steps called statements. Statements are signaled by events. In other words, a transaction is made up of a set of event handlers, also called screen class handlers.

Screen transactions are written by the Convertigo programmer in plain JavaScript language. The programmer can therefore leverage the full power of the language while manipulating specific Convertigo objects, like `javelin` for accessing legacy screen funtionnality, `context` for accessing Convertigo useful information, `dom` for extended use and XML generation customization.


Property | Type | Category | Description
--- | --- | --- | ---
Accessibility | Accessibility | standard | Controls external access and visibility for a sequence or transaction.<br/>- `Public` (default): External callers can invoke it if they meet its access requirements. It is listed in the Dashboard and exposed in the SOAP WSDL.<br/>- `Hidden`: External callers can invoke it if they know its address and meet its access requirements. The Dashboard lists it only for users who can view hidden or private requestables. The SOAP WSDL omits it.<br/>- `Private`: For internal or unfinished work. Run it from a *Call sequence* or *Call transaction* step, or in Studio. Over HTTP, the caller needs the private requestables role. The Dashboard lists it only for users with that role. The SOAP WSDL omits it.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Response timeout | long | standard | Sets the server execution timeout in seconds (default: 60).<br/>When the timeout is reached, the engine cancels the request and interrupts its worker. Code that ignores thread interrupts may still be running when the caller receives the timeout error. A SOAP caller receives it as a SOAP fault.<br/><br/>A value of 0 or less does not remove the limit: 60 seconds then apply. Studio waits up to 24 hours when the value is positive. On the server, progress from a row-streaming step renews the timeout. Time paused in the JavaScript debugger does not count toward the timeout.
XML attributes to include | boolean[] | standard | Defines, when applicable, the XML attributes to be included in the generated XML document.<br/>These attributes are:<br/><br/>- Definition attributes: `name`, `type`;<br/>- Position attributes: `line`, `column`;<br/>- Color attributes: `foreground`, `background`;<br/>- Decoration attributes: `bold`, `underline`, `reverse`, `blink`;<br/>- Optional attributes.
Add statistics to response | boolean | expert | Defines whether some statistics of execution of the transaction/sequence should be added as data in the transaction/sequence's response.<br/>If this property is set to `true`, the transaction/sequence response will be enhanced with the statistics data of its execution (total time for the request, time spent waiting for the mainframe, etc.).<br/><br/>**Note:** This property has nothing to do with the general property of the Convertigo engine **Insert statistics in the generated document** that can be edited in the *Configuration* page of the *Administration Console*.
Authenticated context required | boolean | expert | Requires an authenticated HTTP session to run the sequence or transaction.<br/>When set to `true`, the caller must have an authenticated user in the current HTTP session, for example after the *Set authenticated user* step. Other contexts that use the same session see the same authenticated user. The default is `false`.<br/><br/>Studio and administrators authorized to run private requestables can test a saved stub (`__stub` variable set to `true`) without authentication. A normal stub request follows the same authentication requirement as the target.
Authenticated user as cache key | boolean | expert | Defines whether the authenticated user should be used as cache key.<br/>When the cache is enabled (**Response lifetime** setting filled with a time-to-live), the **Authenticated user as cache key** property allows to specify to use the authenticated user ID from context/session as an additional key to the cache.<br/><br/>It would have as effect that two different identified users cannot retrieve the cached response of the other for the same request. Default value is `false`: the authenticated user is not used as cache key.
Call the biller | boolean | expert | Defines whether the billing management module should be called for each generated XML document.<br/>If this property is set to `true`, the applicable billing management module, defined thanks to the connector's billing class name property, is invoqued. **This parameter should never be changed** (Convertigo private use only).
Character set | String | expert | Defines the character set used for operations on the generated XML document (default: `UTF-8`).
Connection timeout | int | expert | Sets the host connection timeout in milliseconds. The default is 20,000.
Data stable timeout | int | expert | Sets how long the emulator waits for a stable screen, in milliseconds. The default is 10,000.
Datastable threshold | int | expert | Sets the inactivity in milliseconds that indicates a stable screen. The default is 300.<br/>The datastable threshold is therefore lower than the stable screen waiting time (Videotex emulator: duration of net inactivity; SNA emulator: inactivity timeout for OIA indicator).
Execute extraction rules in panels | boolean | expert | Defines whether extraction rules should be executed in panels.
Include certificate group | boolean | expert | Adds the HTTP connector's client certificate group to the cache key.<br/>Enable this if the remote server can return different responses for different client certificates. Convertigo uses the certificate store name if no group is configured. The default is `false`.
Only one page | boolean | expert | Groups extracted blocks under one `blocks` element. By default, each page gets its own `blocks` element with a `page-number` attribute.
Remove 'blocks' nodes | boolean | expert | Defines whether encompassing "blocks" node should be removed (useful in web services context).
Response client cache | boolean | expert | Controls whether Convertigo sends HTTP headers that prevent client caching.<br/>When set to `false` (default), HTTP text responses include the `no-store` and `no-cache` cache directives. When set to `true`, Convertigo omits its default no-cache directives and the client applies its normal HTTP caching rules.<br/><br/>Use **Response lifetime** to configure the engine response cache separately.
Response lifetime | String | expert | Sets when a response in the engine cache expires.<br/>Leave this property empty (the default) to turn off response caching for this sequence or transaction. If caching is enabled on the engine, it can reuse an unexpired response for a request with the same cache key.<br/><br/>- `absolute,<seconds>`: Expires that many seconds after the response is generated.<br/>- `daily,hh:mm:ss`: Expires at the next occurrence of that time.<br/>- `weekly,hh:mm:ss,w`: Expires at the next occurrence of that time on weekday `w` (Sunday is 1, Saturday is 7).<br/>- `monthly,hh:mm:ss,d`: Expires at that time on day `d` of the month. Use a day from 1 through 28 if you need that day in every month.<br/>- `always`: Sets the expiry to 24 hours from the current time.<br/><br/>Calendar times use the server time zone. The response lifetime editor includes a generator. Use the **Cache key** property of request variables to choose the values that identify a cached response.
Secure connection required | boolean | expert | Defines whether the transaction/sequence should be called through a secured connection (e.g. HTTPS).<br/>Depending on the requester, if this property is set to `true`, the transaction/sequence must be accessed through a secure connection (e.g. HTTPS in case of HTTP access). Default value is `false` for a standard access to transactions/sequences.
Style sheet | int | expert | Defines how the XML returned by the transaction has to be processed by XSLT.<br/>This property can take the following values:<br/><br/>- `None`: Do not process with XSLT. Usual setting for web services (SOAP or REST) where plain XML data is to be returned.<br/>- `From transaction`: Use the XSL style sheet attached to the transaction. When used, make sure a style sheet object is added to the transaction.<br/>- `From last detected screen class`: Use XSL style sheet attached to the last detected screen class (in case of a transaction with screen classes).<br/><br/>Transactions using sheets from last detected screen class are mainly used in Web Clipping or Legacy Publishing projects.
