---
layout: page
title: Remove authenticated user
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/http-session-management/remove-authenticated-user/
metadesc: Removes the authenticated user ID from the context/session.    The  Remove authenticated user  step allows to remove the authenticated user ID from th
ObjGroup: Sequencer
ObjCatName: http-session-management
ObjName: Remove authenticated user
ObjClass: com.twinsoft.convertigo.beans.steps.RemoveAuthenticatedUserStep
ObjIcon: /images/beans/steps/images/removeAuthenticatedUser_32x32.png
topnav: topnavobj
---
##### Removes the authenticated user ID from the context/session.

The *Remove authenticated user* step allows to remove the authenticated user ID from the context/session. The context/session is not authenticated anymore.

**Note:** Although its **Output** property is set to `false` by default, this step generates an `authenticatedUserID` XML Element in output, that should always be empty if the step succeeds.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
