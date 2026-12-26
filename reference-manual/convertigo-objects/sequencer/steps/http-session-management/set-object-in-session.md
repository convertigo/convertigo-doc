---
layout: page
title: Set object in session
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/http-session-management/set-object-in-session/
metadesc: Stores an object in the current HTTP session.    Set a nonempty  Key  and a  Value . When no value is provided, the step leaves the session entry unch
ObjGroup: Sequencer
ObjCatName: http-session-management
ObjName: Set object in session
ObjClass: com.twinsoft.convertigo.beans.steps.SessionSetObjectStep
ObjIcon: /images/beans/steps/images/sessionSetObject_32x32.png
topnav: topnavobj
---
##### Stores an object in the current HTTP session.

Set a nonempty **Key** and a **Value**. When no value is provided, the step leaves the session entry unchanged. Use *Get object from session* with the same key to retrieve the stored object. The HTTP session is shared by all the contexts of the same user.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Key | String | standard | The key of the variable/object to store in session, i.e. the variable name.<br/>The variable/object to store in session is identified by a key, also called name. This property allows to specify the name of the variable/object to store (in order to be recoverable later using the same key, for example using the *Get from session* step).
Value | SmartType | standard | The variable/object to store in session, i.e. the value.<br/>This property is a "smart type" property, that allows to specify the variable/object to store in session.<br/><br/>A "smart type" property can be of one of the following types:<br/><br/>- a **text**: the value is therefore a default text value,<br/>- a **JavaScript expression**: the value is therefore a JavaScript expression that is evaluated at sequence execution,<br/>- a **source**: the value is a source and can be picked using the source picker. A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
