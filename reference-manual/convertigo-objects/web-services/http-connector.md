---
layout: page
title: HTTP connector
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/web-services/http-connector/
metadesc: Establishes HTTP connections.    HTTP connections are needed by Convertigo for connecting to and communicating with required HTTP servers. The  HTTP c
ObjGroup: Web services
ObjCatName: 
ObjName: HTTP connector
ObjClass: com.twinsoft.convertigo.beans.connectors.HttpConnector
ObjIcon: /images/beans/connectors/images/httpconnector_color_32x32.png
topnav: topnavobj
---
##### Establishes HTTP connections.

HTTP connections are needed by Convertigo for connecting to and communicating with required HTTP servers. The *HTTP connector* is used to consume web services such as REST, SOAP or JSON, as well as getting data using HTTP protocol.

Choose the transaction by response format: *XML HTTP transaction* parses XML, including SOAP. *JSON HTTP transaction* parses JSON. *HTTP transaction* returns text or Base64, and *Download HTTP transaction* writes the body to a file.

**Note:** *HTTP connector* supports OAuth authentication. To enable OAuth, you simply need to provide four variables to any kind of *HTTP transaction*: `__header_oAuthKey`, `__header_oAuthSecret`, `__header_oAuthToken` and `__header_oAuthTokenSecret`. For more information about OAuth in *HTTP connector*, refer to the following article in our Technical Blog: *http://www.convertigo.com/en/how-to/technical-blog/entry/using-oauth-with-convertigo-http-connector.html*


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is HTTPS | boolean | standard | Defines whether the connection is secured (HTTPS).<br/>If set to `true`, the connection is SSL-based. Make sure the target SSL port (usually 443) is correctly set.
Port | int | standard | Defines the server port.
Root path | String | standard | Defines the root path.<br/>Convertigo adds this path after the configured host and port, then appends the transaction sub path. An absolute URL in the transaction sub path replaces that base.<br/><br/>The root path and the transaction sub path are joined as they are: when the root path ends with `/`, which is the default value, the sub paths of the transactions must not start with `/`.
Server | String | standard | Defines the server name (or its IP address).<br/>This property defines the DNS name or IP address of the target application server.
Trust all certificates | boolean | standard | Controls server certificate validation for HTTPS.<br/>With `false`, Convertigo checks the server certificate against its trust store. With `true`, it accepts all server certificates. The default is `true`. Use `false` for production and configure the required certificate authorities.
Authentication type | AuthenticationMode | expert | Selects the HTTP authentication mode.<br/>The default is `None`. `Basic` responds to a server challenge. `BasicPreemptive` sends Basic credentials without waiting for a challenge. `NTLM` uses the configured domain. `Anonymous` uses anonymous credentials.<br/><br/>With both **Basic/NTLM authentication user** and **Basic/NTLM authentication password** empty, no authentication is performed, whatever the mode. With `NTLM`, also fill **NTLM authentication domain**.
Basic/NTLM authentication password | String | expert | Defines the user's password for basic or NTLM authentication.<br/>This property value is used as user password for basic or NTLM authentication.<br/><br/>**Note:**<br/><br/>- The type of authentication is chosen using the **Authentication type** property.<br/>- If you are using basic authentication setting, the target application should accept `WWW-Authenticate` header.<br/>- If you are using NTLM authentication setting, do not forget to also fill the **NTLM authentication domain** property.
Basic/NTLM authentication user | String | expert | Defines the user name for basic or NTLM authentication.<br/>This property value is used as user name for basic or NTLM authentication.<br/><br/>**Note:**<br/><br/>- The type of authentication is chosen using the **Authentication type** property.<br/>- If you are using basic authentication setting, the target application should accept `WWW-Authenticate` header.<br/>- If you are using NTLM authentication setting, do not forget to also fill the **NTLM authentication domain** property.
Billing Java class | String | expert | Sets the Java class used for billing.<br/>Enter the fully qualified name of an `AbstractBiller` implementation with a public no-argument constructor, available to the engine.
Carioca authentication | boolean | expert | Defines whether the connector requires a Carioca authentication.<br/>Set to `true` if you require that only Carioca-authenticated users be able to use this connector.
Default URL charset encoding | String | expert | Defines the default charset encoding to use for the transactions variable values sent as parameters in HTTP requests.<br/>This property allows to define the charset encoding used to URL-encode the parameter values:<br/><br/>- GET parameters for the query string,<br/>- POST parameters in case of `application/x-www-form-urlencoded` content-type.<br/><br/>Default value is `UTF-8`.
End transaction | String | expert | Selects a cleanup transaction to run when the server removes a context.<br/>When a context ends in server mode, Convertigo runs this transaction for each connector the context opened and that has an end transaction configured. Use it for cleanup such as closing a remote application session.
HTTP headers forwarding policy | XMLVector | expert | Defines the HTTP headers to forward and the policy to use to forward them.<br/>This property allows forwarding HTTP headers from the client browser to the target application.<br/><br/>This property allows to define a list of HTTP headers to forward and, for each header, the forwarding policy to use. For each header, two columns have to be set:<br/><br/>- **Header name**: defines the name of the header to forward,<br/>- **Forwarding policy**: defines how to replace the header value when forwarding it.<br/><br/>This second property can take the following values:<br/><br/>- `Merge`: If the forwarded header exists, its value is merged with existing one. If the forwarded header doesn't exist, it is added.<br/>- `Ignore`: If the forwarded header exists, its value is not replaced, it is ignored. If the forwarded header doesn't exist, it is added.<br/>- `Replace`: Replaces all headers without any condition by forwarded values.<br/><br/>**Note:** A new HTTP header can be added to the list using the blue keyboard icon. The HTTP headers defined in the list can be ordered using the arrow up and arrow down buttons, or deleted using the red cross icon.
NTLM authentication domain | String | expert | Defines the NTLM authentication domain in case of NTLM authentication.<br/>This property value is used as user domain for NTLM authentication.<br/><br/>**Note:**<br/><br/>- The type of authentication is chosen using the **Authentication type** property.<br/>- If you are using basic authentication setting, this property does not need to be filled.
