---
layout: page
title: Return
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/return/
metadesc: Stops the current sequence or returns a value from the enclosing Function step.    Inside a Function step, Return evaluates its JavaScript expression 
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: Return
ObjClass: com.twinsoft.convertigo.beans.steps.ReturnStep
ObjIcon: /images/beans/steps/images/return_32x32.png
topnav: topnavobj
---
##### Stops the current sequence or returns a value from the enclosing Function step.

Inside a Function step, Return evaluates its JavaScript expression and stores the result for that function. Outside a Function step, it ends the remaining sequence steps and keeps the response built by previous steps.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
