---
layout: page
title: jIf
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/jif/
metadesc: Defines an  IF  conditional step based on a JavaScript condition.    The  jIf  step is one of Convertigo Sequencer conditional steps. This step is bas
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: jIf
ObjClass: com.twinsoft.convertigo.beans.steps.IfStep
ObjIcon: /images/beans/steps/images/jif_32x32.png
topnav: topnavobj
---
##### Defines an `IF` conditional step based on a JavaScript condition.

The *jIf* step is one of Convertigo Sequencer conditional steps. This step is based on a JavaScript condition and contains other steps executed only if the condition is fulfilled.

The condition, defined in the **Condition** property, is a JavaScript expression that is evaluated during the sequence execution as `true` or `false`. If the condition is considered `true`, then steps under the parent *jIf* step are executed. If the condition is considered `false`, the steps under the parent *jIf* step are not executed.

**Note:** In Convertigo Studio, when an *jIf* step is created in a sequence, it can be easily replaced by an *jIfThenElse*, using the right-click menu on the step and choosing the option **Change to** > **jIfThenElse**. The **Condition** property remains the same and the steps present in the *jIf* are moved to the *Then* sub-step.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Condition | JS expression | standard | Defines the block condition expression.<br/>This property is a JavaScript expression that will be evaluated as condition (`true` or `false`) in order to decide whether to execute or not the child steps.<br/><br/>JavaScript variables and code are supported in this property.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
