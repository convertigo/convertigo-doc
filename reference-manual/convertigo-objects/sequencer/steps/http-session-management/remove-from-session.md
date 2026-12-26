---
layout: page
title: Remove from session
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/http-session-management/remove-from-session/
metadesc: Removes a variable/object from the session.    The  Remove from session  step allows to easily remove a value stored in the session using its key.   N
ObjGroup: Sequencer
ObjCatName: http-session-management
ObjName: Remove from session
ObjClass: com.twinsoft.convertigo.beans.steps.SessionRemoveStep
ObjIcon: /images/beans/steps/images/sessionRemove_32x32.png
topnav: topnavobj
---
##### Removes a variable/object from the session.

The *Remove from session* step allows to easily remove a value stored in the session using its key.

**Note:** The HTTP session is shared by all contexts that are executed for a same user's requests.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Key | String | standard | The key of the variable/object to remove from session, i.e. the variable name.<br/>This property allows to specify the name of the variable/object to remove from the session.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
