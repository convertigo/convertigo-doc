---
layout: page
title: jWhile
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/jwhile/
metadesc: Defines a  WHILE  loop step based on a JavaScript condition.    This step executes a group of child steps as the condition expression set in the  Cond
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: jWhile
ObjClass: com.twinsoft.convertigo.beans.steps.WhileStep
ObjIcon: /images/beans/steps/images/while_32x32.png
topnav: topnavobj
---
##### Defines a `WHILE` loop step based on a JavaScript condition.

This step executes a group of child steps as the condition expression set in the **Condition** property remains true.

**Note:** You can add other steps to this step: these are the steps executed in the loop.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Condition | JS expression | standard | Defines the block condition expression.<br/>This property is a JavaScript expression that will be evaluated as condition (`true` or `false`) in order to decide whether to execute or not the child steps.<br/><br/>JavaScript variables and code are supported in this property.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
