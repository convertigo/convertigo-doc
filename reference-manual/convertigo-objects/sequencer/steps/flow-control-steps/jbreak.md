---
layout: page
title: jBreak
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/jbreak/
metadesc: Exits the nearest enclosing loop after evaluating the optional JavaScript expression.    Use this step inside a loop, such as while or Iterator. Outsi
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: jBreak
ObjClass: com.twinsoft.convertigo.beans.steps.BreakStep
ObjIcon: /images/beans/steps/images/break_32x32.png
topnav: topnavobj
---
##### Exits the nearest enclosing loop after evaluating the optional JavaScript expression.

Use this step inside a loop, such as while or Iterator. Outside a loop, it does not stop the sequence.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Expression | JS expression | standard | Defines the expression evaluated to give the step value.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the step's result.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
