---
layout: page
title: Set authenticated user
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/http-session-management/set-authenticated-user/
metadesc: Records an authenticated user ID in the current HTTP session.    Use this step after the application has verified the user's identity. The step record
ObjGroup: Sequencer
ObjCatName: http-session-management
ObjName: Set authenticated user
ObjClass: com.twinsoft.convertigo.beans.steps.SetAuthenticatedUserStep
ObjIcon: /images/beans/steps/images/setAuthenticatedUser_32x32.png
topnav: topnavobj
---
##### Records an authenticated user ID in the current HTTP session.

Use this step after the application has verified the user's identity. The step records the ID given in **User ID**. All the contexts of the session are then authenticated and can run the sequences and transactions that have **Authenticated context required** enabled.

The step also makes the ID available under `authenticatedUserID` to later steps. **Output** is `false` by default.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
User ID | SmartType | standard | Defines the user ID that has to be set as authenticated user.<br/>This property is a "smart type" property, that allows to define the user ID to set in authentication.<br/><br/>A "smart type" property can be of one of the following types:<br/><br/>- a **text**: the value is therefore a default text value,<br/>- a **JavaScript expression**: the value is therefore a JavaScript expression that is evaluated at sequence execution,<br/>- a **source**: the value is a source and can be picked using the source picker. A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>**Note:** If you use the **source** type for this property, the XPath application on target XML should give a text result. Otherwise, the first node's text content is taken.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
