---
layout: page
title: jIfThenElse
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/jifthenelse/
metadesc: Defines an  IF...THEN...ELSE...  conditional step based on a JavaScript condition.    The  jIfThenElse  step is one of the Convertigo Sequencer condit
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: jIfThenElse
ObjClass: com.twinsoft.convertigo.beans.steps.IfThenElseStep
ObjIcon: /images/beans/steps/images/jif_32x32.png
topnav: topnavobj
---
##### Defines an `IF...THEN...ELSE...` conditional step based on a JavaScript condition.

The *jIfThenElse* step is one of the Convertigo Sequencer conditional steps. This step is based on a JavaScript condition and contains two child steps (*Then* and *Else*) which are executed depending on the condition fulfillment:

- `Then` step and child steps are executed when the condition is verified,
- `Else` step and child steps are executed when the condition is not verified.

The condition, defined in the **Condition** property, is a JavaScript expression that is evaluated during the sequence execution as `true` or `false`.

**Note:** In Convertigo Studio, when an *jIfThenElse* step is created in a sequence, it can be easily replaced by an *jIf*, using the right-click menu on the step and choosing the option **Change to** > **jIf**. The **Condition** property remains the same and the steps present in the sub-steps are:

- steps present in the *Then* step are moved to the *jIf*,
- steps present in the *Else* step are deleted.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Condition | JS expression | standard | Defines the block condition expression.<br/>This property is a JavaScript expression that will be evaluated as condition (`true` or `false`) in order to decide whether to execute or not the child steps.<br/><br/>JavaScript variables and code are supported in this property.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
