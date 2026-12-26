---
layout: page
title: Set in session
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/http-session-management/set-in-session/
metadesc: Stores a string in the current HTTP session.    Other contexts in the same HTTP session can retrieve the string using the same key, with the  Get from
ObjGroup: Sequencer
ObjCatName: http-session-management
ObjName: Set in session
ObjClass: com.twinsoft.convertigo.beans.steps.SessionSetStep
ObjIcon: /images/beans/steps/images/sessionSet_32x32.png
topnav: topnavobj
---
##### Stores a string in the current HTTP session.

Other contexts in the same HTTP session can retrieve the string using the same key, with the *Get from session* step. Use *Set object in session* when the application needs to keep the value as an object.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Key | String | standard | The key of the variable/object to store in session, i.e. the variable name.<br/>The variable/object to store in session is identified by a key, also called name. This property allows to specify the name of the variable/object to store (in order to be recoverable later using the same key, for example using the *Get from session* step).
Value | SmartType | standard | Sets the text stored under the session key.<br/>Use literal text, a JavaScript expression or a source from an earlier step. The step takes a string even when the input is an object.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
