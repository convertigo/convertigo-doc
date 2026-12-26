---
layout: page
title: Remove context
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/others/remove-context/
metadesc: Defines a step which removes a named Convertigo context.    The  Remove context  step removes a Convertigo context that was created by    a previous  
ObjGroup: Sequencer
ObjCatName: others
ObjName: Remove context
ObjClass: com.twinsoft.convertigo.beans.steps.RemoveContextStep
ObjIcon: /images/beans/steps/images/remove_context_32x32.png
topnav: topnavobj
---
##### Defines a step which removes a named Convertigo context.

The *Remove context* step removes a Convertigo context that was created by:

- a previous *Call Transaction* or *Call Sequence* step for which a specific context name was defined,
- an `__context` parameter sent to Convertigo while previously calling a transaction/sequence.

The name of the context to remove is specified through the **Context name** property.

**Note:** The creation or the destruction of a named context is effective in server mode only.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Context name | JS expression | expert | Defines the name of the context to remove.<br/>This property is a JavaScript expression that is evaluated at sequence execution. The computed context name is appended to the current session `JSessionID` to define the context ID that is removed.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
