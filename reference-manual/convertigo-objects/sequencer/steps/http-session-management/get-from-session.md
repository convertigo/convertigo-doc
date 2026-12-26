---
layout: page
title: Get from session
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/http-session-management/get-from-session/
metadesc: Reads a value from the current HTTP session as text.    Set in  Key  the key given to the  Set in session  step. The HTTP session is shared by all the
ObjGroup: Sequencer
ObjCatName: http-session-management
ObjName: Get from session
ObjClass: com.twinsoft.convertigo.beans.steps.SessionGetStep
ObjIcon: /images/beans/steps/images/sessionGet_32x32.png
topnav: topnavobj
---
##### Reads a value from the current HTTP session as text.

Set in **Key** the key given to the *Set in session* step. The HTTP session is shared by all the contexts of the same user. The step writes a `session/key` element and, if the key exists, a `session/expression` element with the value converted to text.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Key | String | standard | The key of the variable/object to retrieve, i.e. the stored variable name.<br/>The variable/object was stored in session using a key, also called name. This property allows to specify the name of the variable/object to retrieve.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
