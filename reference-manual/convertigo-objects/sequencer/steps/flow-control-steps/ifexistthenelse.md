---
layout: page
title: IfExistThenElse
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/ifexistthenelse/
metadesc: Defines an  IF...THEN...ELSE...  conditional step looking for node(s) on a source.    The  IfExistThenElse  step is one of Convertigo Sequencer condit
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: IfExistThenElse
ObjClass: com.twinsoft.convertigo.beans.steps.IfExistThenElseStep
ObjIcon: /images/beans/steps/images/if_32x32.png
topnav: topnavobj
---
##### Defines an `IF...THEN...ELSE...` conditional step looking for node(s) on a source.

The *IfExistThenElse* step is one of Convertigo Sequencer conditional steps. This step contains two child steps (*Then* and *Else*) which are executed depending on whether the source defined through the **Source** property exists or not:

- *Then* step and child steps are executed when the specified source exists.
- *Else* step and child steps are executed when the specified source does not exist.

**Note:** In Convertigo Studio, when an *IfExistThenElse* step is created in a sequence, it can be easily replaced by an *IfExist*, using the right-click menu on the step and choosing the option **Change to** > **IfExist**. The **Source** property remains the same and the steps present in the sub-steps are:

- steps present in the *Then* step are moved to the *IfExist*,
- steps present in the *Else* step are deleted.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Source | XMLVector | expert | Defines the source to work on.<br/>This property allows defining a list of nodes from a previous step on which current step performs tests.<br/><br/>A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>If the XPath doesn't match or if the source is left blank, the step has no data to work on: the test fails.
