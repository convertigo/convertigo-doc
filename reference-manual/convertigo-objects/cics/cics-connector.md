---
layout: page
title: CICS connector
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/cics/cics-connector/
metadesc: Establishes connections with a CICS application.    A CICS Transaction Gateway can host several servers running different applications. In a CICS appl
ObjGroup: CICS
ObjCatName: 
ObjName: CICS connector
ObjClass: com.twinsoft.convertigo.beans.connectors.CicsConnector
ObjIcon: /images/beans/connectors/images/cicsconnector_color_32x32.png
topnav: topnavobj
---
##### Establishes connections with a CICS application.

A CICS Transaction Gateway can host several servers running different applications. In a CICS application, the display and business logics are usually managed in distinct programs.

Programs exchange input and output data through a memory pool called COMMAREA (COMMON AREA). The COMMAREA is usually mapped by a definition of COBOL data included in communicating programs. This definition can be stored in two ways:

- built in the source code of the CICS program,
- stored in a separate file, called `copybook`, that is copied when compiling.

From a Convertigo point of view, a *CICS connector* represents a gateway server.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Mainframe | String | standard | Sets the hostname or IP address of the CICS Transaction Gateway. An empty value uses `localhost`.
Port | int | standard | Sets the CICS Transaction Gateway port. The default is `2006`.
Server | String | standard | Sets the CICS server name passed to the gateway in the ECI request.
User id | String | standard | Defines the user identification for connecting to the CICS server.
User password | String | standard | Defines the user password for connecting to the CICS server.
Billing Java class | String | expert | Sets the Java class used for billing.<br/>Enter the fully qualified name of an `AbstractBiller` implementation with a public no-argument constructor, available to the engine.
Carioca authentication | boolean | expert | Defines whether the connector requires a Carioca authentication.<br/>Set to `true` if you require that only Carioca-authenticated users be able to use this connector.
End transaction | String | expert | Selects a cleanup transaction to run when the server removes a context.<br/>When a context ends in server mode, Convertigo runs this transaction for each connector the context opened and that has an end transaction configured. Use it for cleanup such as closing a remote application session.
