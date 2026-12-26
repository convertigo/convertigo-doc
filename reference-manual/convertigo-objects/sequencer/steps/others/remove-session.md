---
layout: page
title: Remove session
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/others/remove-session/
metadesc: Requests termination of the current HTTP session on a server.    The engine schedules the removal of an anonymous session and its contexts. It does no
ObjGroup: Sequencer
ObjCatName: others
ObjName: Remove session
ObjClass: com.twinsoft.convertigo.beans.steps.RemoveSessionStep
ObjIcon: /images/beans/steps/images/remove_session_32x32.png
topnav: topnavobj
---
##### Requests termination of the current HTTP session on a server.

The engine schedules the removal of an anonymous session and its contexts. It does not expire a session authenticated in the Administration Console.

Place this step after work that needs the session. The step does not act as a *Return* for the sequence.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
